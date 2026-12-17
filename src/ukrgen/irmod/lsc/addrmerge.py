"""
addrmerge: an address register's moves with nothing between using it, one
"""
from __future__ import annotations

from ...models.lsc.addressing import offpoly
from ...models.lsc.decision import decision
from ...models.lsc.operations import lsc_addr_compute, lsc_loop, lsc_load, lsc_store
from .base import lsc_irmod, irmod_param, irmod_placement, blocks_and_sections
from ...models.lsc.offset_polynomial import offset_polynomial as offpoly
from ...specializers.addresses import (address_speller, address_cost_model,
                                      parse_address_costs, plannable)


def _key(idx) -> tuple:
    return idx.component, tuple(idx.indices)


def _ak(idx) -> tuple:
    return idx.component, idx.indices[0]


def _in_place(op) -> bool:
    """an address register moved by a delta: dest = src + delta, the same register"""
    return isinstance(op, lsc_addr_compute) and _key(op.indices[0]) == _key(op.indices[1])


def _sym(delta) -> offpoly:
    return offpoly.const(delta) if isinstance(delta, int) else delta


def _constant(delta) -> bool:
    """a number of elements: no vector lengths, no run-time strides"""
    return all(() == factors for factors, _ in _sym(delta).terms)


def _vectors(delta) -> bool:
    """a number of vector lengths: VL its only factor - no constant, no stride"""
    return all(("VL",) == factors for factors, _ in _sym(delta).terms)


def _zero(delta) -> bool:
    return not any(c for _, c in _sym(delta).terms)


def _addresses(op) -> set[str]:
    """
    The components whose address registers an operation names - its indices
    without a register type (a load's or store's address, an address
    computation's registers), not its data registers'
    """
    rtypes = op.rtypes or [None] * len(op.indices)
    return {idx.component for idx, rt in zip(op.indices, rtypes) if rt is None}


#: the family name of the optimizer's budget decisions
ADDR_PLAN = "addrplan"


def _plan_branch(k: int) -> decision:
    return decision(ADDR_PLAN, ("program",), f"k{k}")


class _reg_plan:
    """One component address register's analyzer output"""
    def __init__(self, comp, reg, home, access_ops, targets, moves, advance, step, options):
        self.comp = comp
        self.reg = reg
        self.home = home
        self.access_ops = access_ops
        self.targets = targets
        self.moves = moves
        self.advance = advance
        self.step = step
        self.options = options


class _region:
    """One block section's two-pass address optimizer"""

    def __init__(self, mod, program, block, section, ops, starts):
        self.mod = mod
        self.starts = starts
        self.program = program
        self.block = block
        self.section = section
        self.ops = list(ops)
        self.speller = mod.speller
        self.model = mod.model
        self.max_imm = mod.max_imm(program)
        self.strides = program.strides
        self.db = program.offsets
        self.scalar_tile = mod.scalar_tile

    def elements(self, comp: str, oid) -> offpoly:
        return self.db.elements_offset(oid, self.strides.get(comp, {}))

    def cost(self, comp: str, delta: offpoly) -> int:
        if _zero(delta):
            return 0
        return self.model.move_cost(self.speller.bytes_of(comp, delta), comp)

    def planned(self, comp: str, delta: offpoly):
        """
        A transition's planned register if one would make it shorter:
        (key, plain cost, planned cost), or None
        """
        if _zero(delta):
            return None
        amount = self.speller.bytes_of(comp, delta)
        plain = self.model.move_cost(amount, comp)
        planned = self.model.planned_cost(amount, comp)
        if planned >= plain or not all(plannable(f) for f, _ in amount.terms if f):
            return None
        return (str(amount), comp), plain, planned

    def legal(self, op, rel: offpoly) -> str | None:
        """the direct form an access at `rel` elements takes, or None"""
        terms = {f: c for f, c in _sym(rel).terms if c}
        if not terms:
            return "plain"
        sigs = op.properties.get("usable") or []
        from ...specializers.signature import _vl_form, _accepts, _takes
        from asmgen.registers import adt_size
        esize = adt_size(self.mod.ctx.component_dts[op.indices[0].component])
        if set(terms) == {()}:
            immediate = terms[()] * esize
            if any(_takes(s, immediate, self.max_imm) for s in sigs):
                return "immediate"
            return None
        if set(terms) == {("VL",)}:
            vl = terms[("VL",)]
            if any(_vl_form(s) and _accepts(s, "voffset", vl) for s in sigs):
                return "voffset"
        return None

    @staticmethod
    def _prune(states: dict) -> dict:
        """Drop states dominated by another at the same base with a subset of
        offsets at no higher cost"""
        groups = {}
        for (base, used), cost in states.items():
            groups.setdefault(base, []).append((used, cost))
        out = {}
        for base, items in groups.items():
            items.sort(key=lambda uc: (len(uc[0]), uc[1], sorted(str(k) for k in uc[0])))
            kept = []
            for used, cost in items:
                if any(c <= cost and s.issubset(used) for s, c in kept):
                    continue
                kept.append((used, cost))
            for used, cost in kept:
                out[(base, used)] = cost
        return out

    def analyze_reg(self, comp: str, reg: int):
        """
        Analyze and plan one component address register's body section:
        returns a _reg_plan with the Pareto options (used offset set, cost,
        access bases, final advance), or None to leave the register alone
        """
        body = self.ops
        home_key = (comp, reg)
        if home_key not in self.starts:
            return None
        home = self.starts[home_key]
        access_ops, targets, moves, advances = [], [], [], []
        for op in body:
            if isinstance(op, (lsc_load, lsc_store)):
                if op.indices[0].component == comp and op.indices[0].indices[0] == reg:
                    access_ops.append(op)
                    targets.append(self.elements(comp, op.offset))
                continue        # another register's access doesn't touch this one
            if isinstance(op, lsc_addr_compute) and op.indices[0].component == comp:
                src = op.indices[0].indices[0]
                dst = op.indices[1].indices[0]
                if src == dst == reg:
                    if "advance" in (op.properties or {}):
                        advances.append(op)
                    else:
                        moves.append(op)
                    continue
                if src == reg or dst == reg:
                    return None     # an out-of-place use: leave the region
                continue
            if comp in _addresses(op):
                return None         # unknown access to the component's addresses
        if not moves or not access_ops:
            return None             # only the loop advance / nothing to optimize
        advance = None
        if advances:
            if len(advances) != 1:
                return None
            advance = advances[0]
            idxs = [i for i, op in enumerate(body) if op in moves or op is advance]
            pos = body.index(advance)
            if pos < max(body.index(m) for m in moves) or \
                    any(body.index(a) > pos for a in access_ops):
                return None
            step = offpoly.of(advance.properties["advance"])
        else:
            step = None

        # candidate bases: home and every access target
        bases, by_key = [], {}
        for p in [home] + targets:
            k = str(p)
            if k not in by_key:
                by_key[k] = len(bases)
                bases.append(p)

        # DP: state (base index, used plotted offset keys) -> best cost
        states = {(by_key[str(home)], frozenset()): 0}
        parents = []
        for op, target in zip(access_ops, targets):
            nxt, par = {}, {}
            for (b_prev, used_prev), cost_prev in states.items():
                prev_poly = bases[b_prev]
                for b_new, base in enumerate(bases):
                    rel = target - base
                    if self.legal(op, rel) is None:
                        continue
                    delta = base - prev_poly
                    info = self.planned(comp, delta)
                    if info is None:
                        st = (b_new, used_prev)
                        c = cost_prev + self.cost(comp, delta)
                        if c < nxt.get(st, 1 << 30):
                            nxt[st] = c
                            par[st] = (b_prev, used_prev)
                    else:
                        key, plain, planned = info
                        if key in used_prev:
                            st = (b_new, used_prev)
                            c = cost_prev + planned
                            if c < nxt.get(st, 1 << 30):
                                nxt[st] = c
                                par[st] = (b_prev, used_prev)
                        else:
                            st = (b_new, used_prev)
                            c = cost_prev + plain
                            if c < nxt.get(st, 1 << 30):
                                nxt[st] = c
                                par[st] = (b_prev, used_prev)
                            st2 = (b_new, used_prev | {key})
                            c2 = cost_prev + planned
                            if c2 < nxt.get(st2, 1 << 30):
                                nxt[st2] = c2
                                par[st2] = (b_prev, used_prev)
            if not nxt:
                return None
            states = self._prune(nxt)
            parents.append({st: par[st] for st in states})

        # final advance transition and options by used offset set
        finals = {}
        for (b_end, used_end), cost_end in states.items():
            end_poly = bases[b_end]
            if step is not None:
                final = step - (end_poly - home)
            else:
                if not _zero(end_poly - home):
                    continue
                final = offpoly.const(0)
            info = self.planned(comp, final)
            candidates = []
            if info is None:
                candidates.append((used_end, cost_end + self.cost(comp, final)))
            else:
                key, plain, planned = info
                if key in used_end:
                    candidates.append((used_end, cost_end + planned))
                else:
                    candidates.append((used_end, cost_end + plain))
                    candidates.append((used_end | {key}, cost_end + planned))
            for used_final, cost_final in candidates:
                old = finals.get(used_final)
                if old is not None and old[0] <= cost_final:
                    continue
                # backtrace the access bases
                chosen = [None] * len(access_ops)
                st = (b_end, used_end)
                for i in range(len(access_ops) - 1, -1, -1):
                    chosen[i] = bases[st[0]]
                    st = parents[i][st]
                finals[used_final] = (cost_final, chosen, final)
        if not finals:
            return None

        # Pareto options: a higher cost with a superset of offsets is dominated
        items = sorted(finals.items(), key=lambda kv: (kv[1][0], len(kv[0]),
                                                       sorted(str(k) for k in kv[0])))
        options = []
        for used, entry in items:
            if any(o["used"].issubset(used) and o["cost"] <= entry[0] for o in options):
                continue
            options.append({"used": used, "cost": entry[0],
                            "bases": tuple(entry[1]), "final": entry[2]})
        return _reg_plan(comp, reg, home, access_ops, targets, moves, advance, step, options)

    def analyze(self):
        comps = []
        for op in self.ops:
            if isinstance(op, (lsc_load, lsc_store)):
                key = (op.indices[0].component, op.indices[0].indices[0])
                if key not in comps:
                    comps.append(key)
        plans = []
        for comp, reg in comps:
            plan = self.analyze_reg(comp, reg)
            if plan is not None:
                plans.append(plan)
        return plans


def _combine_regions(regions):
    """
    Whole-program cost curve: plans for each budget k = 0..Kmax from each
    region's Pareto options, sharing offset registers by their polynomial key
    """
    states = {frozenset(): (0, [])}
    for rp in regions:
        nxt = {}
        for used, (cost, choices) in states.items():
            for idx, opt in enumerate(rp.options):
                u2 = used | opt["used"]
                c2 = cost + opt["cost"]
                old = nxt.get(u2)
                if old is None or c2 < old[0]:
                    nxt[u2] = (c2, choices + [idx])
        # drop states dominated by a subset with no higher cost
        items = sorted(nxt.items(), key=lambda kv: (len(kv[0]), kv[1][0],
                                                     sorted(str(k) for k in kv[0])))
        states = {}
        for used, val in items:
            if any(s.issubset(used) and c <= val[0] for s, (c, _) in states.items()):
                continue
            states[used] = val
    if not states:
        return {}
    kmax = max(len(used) for used in states)
    plans = {}
    for k in range(kmax + 1):
        cand = [(cost, len(used), sorted(str(x) for x in used), used, choices)
                for used, (cost, choices) in states.items() if len(used) <= k]
        if not cand:
            continue
        cand.sort(key=lambda x: (x[0], x[1], x[2]))
        cost, _, _, used, choices = cand[0]
        plans[k] = {"cost": cost, "offsets": set(used), "choices": choices}
    return plans


def choose_addrplan(program):
    """
    Prune the address-plan branches to the one the offset-register budget
    reaches (after max-offset-registers auto has become a number), set the
    access at-register hints and the forced offsets for the speller

    :param program: the specialized IR
    :return: the chosen branch k, or None where the optimizer didn't run
    """
    plans = program.addr_plans
    if not plans:
        return None
    k = min(max(0, program.offset_registers or 0), max(plans))
    chosen = plans[k]
    branch = _plan_branch(k)
    kept = 0
    dropped = 0

    def prune(ops):
        nonlocal kept, dropped
        out = []
        for op in ops:
            d = op.decision
            if d is not None and ADDR_PLAN == d.family:
                if d == branch:
                    op.decision = None
                    out.append(op)
                    kept += 1
                else:
                    dropped += 1
                continue
            out.append(op)
        return out

    for block in program.blocks + [b for case in program.cases for b in case.blocks]:
        for section in ("init", "prologue", "body", "epilogue", "tail", "subtail"):
            ops = getattr(block, section) or []
            if not ops:
                continue
            new = prune(ops)
            if new != ops:
                setattr(block, section, new)
    for op, flag in chosen["access"]:
        if flag:
            op.properties["at_register"] = True
        else:
            op.properties.pop("at_register", None)
    program.addr_plan = k
    program.addr_plan_offsets = set(chosen["offsets"])
    return k


class addrmerge(lsc_irmod):
    """
    An address register moved twice by a number of elements with nothing
    between using the component's addresses - a loop's last iteration
    advancing as every iteration does, then moving back the step it
    preloads no more (add $128, then add $-32) - moves once, by the sum; a
    move that comes to nothing, and moves no iteration on, goes. The advances
    (a loop's move to its next iteration, which offsets within an iteration
    don't count) add up the same, so every access's offset stays.
    Conservative: any access through any of the component's address
    registers between - the emitter derives some from others (C's columns) -
    keeps the moves apart. Moves by vector lengths merge where the ISA adds
    them as immediates (SVE's, SME's incb, decb, addvl: a section's walk
    moved back and the loop's advance, -8 and +8 vector lengths, nothing);
    not RVV's (in registers, a sum perhaps one more), nor moves by strides,
    nor a constant with vector lengths (a polynomial: a register's). Nor
    anything across sections, loops or labels.

    Loop bodies additionally run the two-pass address optimizer: analysis
    computes the minimal plan for each number of offset registers available
    (shared cost model), tags each budget's moves with an addrplan decision,
    and allocation prunes to the one the offset-register budget reaches before
    spelling and offset planning.
    """
    name = "addrmerge"
    description = "an address register's moves with nothing between using it merged into one"
    placement = irmod_placement.POST_SPECIALIZE
    constraints = ("moves of one address register in place, in one section, nothing naming "
                   "the register between them")
    params = (irmod_param(name="costs", default={}, parse=parse_address_costs,
                          description="address move cost model overrides, name=cost pairs "
                                      f"comma separated (known: imm, vectors, reg, mul, offset), "
                                      f"default one instruction each"),
              irmod_param(name="optimize", default=True,
                          parse=lambda v: str(v).lower() not in ("0", "false", "no"),
                          description="run the two-pass minimal-bump optimization on loop bodies"))

    def __init__(self, ctx, **values):
        super().__init__(ctx, **values)
        self.speller = address_speller(ctx)
        self.model = address_cost_model(self.speller, self.values.get("costs") or {})
        from ...components.tile import scalar_tile
        self.scalar_tile = scalar_tile

    def max_imm(self, program):
        for sp in self.ctx.specializers or []:
            if sp.program is program:
                return sp.max_imm_offset
        return None

    def _legacy_section(self, ops, vectors):
        mergeable = lambda delta: _constant(delta) or (vectors and _vectors(delta))
        out, pending, merged = [], {}, 0
        for op in ops:
            if isinstance(op, lsc_loop):
                pending.clear()
                out.append(op)
                continue
            if _in_place(op) and mergeable(op.delta):
                key = _key(op.indices[0])
                if key in pending and _constant(out[pending[key]].delta) == _constant(op.delta):
                    first = out[pending[key]]
                    first.delta = _sym(first.delta) + _sym(op.delta)
                    advances = [a for a in (first.properties.get("advance"),
                                            op.properties.get("advance")) if a is not None]
                    if advances:
                        total = advances[0]
                        for a in advances[1:]:
                            total = total + a
                        first.properties["advance"] = total
                    merged += 1
                    continue
                pending[key] = len(out)
                out.append(op)
                continue
            if _in_place(op):
                pending.pop(_key(op.indices[0]), None)
            else:
                for comp in _addresses(op):
                    for key in [k for k in pending if comp == k[0]]:
                        del pending[key]
            out.append(op)
        kept = [op for op in out if not (_in_place(op) and _sym(op.delta).is_zero()
                                          and op.properties.get("advance") is None)]
        merged += len(out) - len(kept)
        return kept, merged

    def _start_positions(self, program) -> dict:
        """
        The address registers' positions at each block section's start, as the
        emitter's bookkeeping has them: setup moves from the base parameter,
        each section's moves (advance moves net to zero within an iteration)
        """
        from ...models.lsc.ir import BASE_REGISTER
        positions = {}
        for comp, _ in program.addr_setup:
            positions[(comp, BASE_REGISTER)] = offpoly.const(0)
        starts = {}
        for block in program.blocks:
            for section in ("init", "prologue", "body", "epilogue", "tail", "subtail"):
                starts[(id(block), section)] = dict(positions)
                for op in getattr(block, section) or []:
                    if isinstance(op, lsc_addr_compute):
                        src = _ak(op.indices[0])
                        dst = _ak(op.indices[1])
                        if src in positions:
                            advance = (op.properties or {}).get("advance")
                            positions[dst] = positions[src] + op.delta - (
                                offpoly.of(advance) if advance is not None else offpoly.const(0))
        return starts

    def apply(self, program) -> int:
        from ...emitters.asmops import adds_vectors
        vectors = adds_vectors(self.ctx.gen)
        # the two-pass optimizer walks assigned registers (SVE/SME's explicit
        # vector-length addressing); other ISAs keep their scratch walks
        explicit = "EXPLICIT" == self.ctx.gen.isa_setup().predication().name
        changed = 0
        starts = self._start_positions(program) if explicit else {}
        groups = []
        all_regions = []
        # first analyze every loop body that can be optimized; leave its
        # legacy merge for after if it has no plans
        for block, section in blocks_and_sections(program):
            ops = getattr(block, section) or []
            if not ops:
                continue
            if explicit and self.values.get("optimize") and isinstance(block.loop_index, str) \
                    and "body" == section:
                region = _region(self, program, block, section, ops,
                                 starts.get((id(block), section), {}))
                regs = region.analyze()
                if regs:
                    groups.append((block, section, region, regs))
                    all_regions.extend(regs)
                    continue
            kept, merged = self._legacy_section(ops, vectors)
            if merged:
                setattr(block, section, kept)
                changed += merged
        if not groups:
            return changed

        plans = _combine_regions(all_regions)
        if not plans:
            return changed
        kmax = max(plans)
        plan_access = {}
        for k in plans:
            access_flags = []
            for idx, rp in enumerate(all_regions):
                opt = rp.options[plans[k]["choices"][idx]]
                for op, target, base in zip(rp.access_ops, rp.targets, opt["bases"]):
                    access_flags.append((op, _zero(target - base)))
            plan_access[k] = access_flags

        # rewrite each optimized section with all budget branches; decide later
        # keeps one branch per program question
        cursor = 0
        for block, section, region, regs in groups:
            inserts, replace = {}, {}
            remove_ids = set()
            for idx, rp in enumerate(regs):
                remove_ids |= {id(m) for m in rp.moves}
                if rp.advance is not None:
                    remove_ids.add(id(rp.advance))
                for k in range(kmax + 1):
                    opt = rp.options[plans[k]["choices"][cursor + idx]]
                    branch = _plan_branch(k)
                    prev = rp.home
                    for op, target, base in zip(rp.access_ops, rp.targets, opt["bases"]):
                        delta = base - prev
                        if not _zero(delta):
                            m = lsc_addr_compute(rp.comp, rp.reg, rp.reg, delta, self.scalar_tile)
                            m.decision = branch
                            inserts.setdefault(id(op), []).append(m)
                        prev = base
                    if rp.advance is not None:
                        new = lsc_addr_compute(rp.comp, rp.reg, rp.reg, opt["final"],
                                               self.scalar_tile)
                        new.properties = dict(rp.advance.properties or {})
                        new.decision = branch
                        replace.setdefault(id(rp.advance), []).append(new)
            out = []
            for op in region.ops:
                if id(op) in replace:
                    out.extend(replace[id(op)])
                    continue
                if id(op) in remove_ids:
                    continue
                out.extend(inserts.get(id(op), []))
                out.append(op)
            setattr(block, section, out)
            cursor += len(regs)
            changed += sum(len(rp.moves) + (1 if rp.advance is not None else 0) for rp in regs)

        program.addr_plans = {
            k: {"offsets": plans[k]["offsets"], "access": plan_access[k], "cost": plans[k]["cost"]}
            for k in plans
        }
        return changed
