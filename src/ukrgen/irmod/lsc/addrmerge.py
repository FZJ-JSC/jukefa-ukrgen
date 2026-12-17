"""
addrmerge: an address register's moves with nothing between using it, one
"""
from __future__ import annotations

from ...models.lsc.addressing import offpoly
from ...models.lsc.operations import lsc_addr_compute, lsc_loop, lsc_load, lsc_store
from .base import lsc_irmod, irmod_param, irmod_placement, blocks_and_sections
from ...models.lsc.offset_polynomial import offset_polynomial as offpoly
from ...specializers.addresses import (address_speller, address_cost_model,
                                      parse_address_costs)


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

    def optimize_reg(self, comp: str, reg: int):
        """
        Analyze and plan one component address register's body section:
        returns (remove ids, inserts by op id, replacements, sites changed) or
        None to leave the register to the legacy merge
        """
        body = self.ops
        home_key = (comp, reg)
        if home_key not in self.starts:
            return None
        home = self.starts[home_key]
        access_ops, targets, moves, advances = [], [], [], []
        for pos, op in enumerate(body):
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
                        advances.append(pos)
                    else:
                        moves.append(pos)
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
            advance = body[advances[0]]
            if advances[0] < max(moves + [i for i, op in enumerate(body) if op in access_ops]):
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

        # DP: after access i, minimum cost to be at base b
        inf = 1 << 30
        states = {by_key[str(home)]: 0}
        parents = []
        for op, target in zip(access_ops, targets):
            nxt, par = {}, {}
            for b_prev, cost_prev in states.items():
                prev_poly = bases[b_prev]
                for b_new, base in enumerate(bases):
                    rel = target - base
                    if self.legal(op, rel) is None:
                        continue
                    delta = base - prev_poly
                    c = cost_prev + self.cost(comp, delta)
                    if c < nxt.get(b_new, inf):
                        nxt[b_new] = c
                        par[b_new] = (b_prev, rel, delta)
            if not nxt:
                return None
            states = nxt
            parents.append(par)

        best = None
        for b_end, cost_end in states.items():
            end_poly = bases[b_end]
            if step is not None:
                final = step - (end_poly - home)
            else:
                if not _zero(end_poly - home):
                    continue
                final = offpoly.const(0)
            total = cost_end + self.cost(comp, final)
            if best is None or total < best[0]:
                best = (total, b_end, final)
        if best is None:
            return None
        _, b_end, final = best

        chosen = [None] * len(access_ops)
        b = b_end
        for i in range(len(access_ops) - 1, -1, -1):
            chosen[i] = bases[b]
            b = parents[i][b][0]

        inserts, replace = {}, {}
        prev = home
        for op, target, base in zip(access_ops, targets, chosen):
            delta = base - prev
            if not _zero(delta):
                m = lsc_addr_compute(comp, reg, reg, delta, self.scalar_tile)
                inserts.setdefault(id(op), []).append(m)
            if _zero(target - base):
                op.properties["at_register"] = True
            else:
                op.properties.pop("at_register", None)
            prev = base
        if advance is not None:
            new = lsc_addr_compute(comp, reg, reg, final, self.scalar_tile)
            new.properties = dict(advance.properties or {})
            new.properties["advance"] = advance.properties["advance"]
            replace[id(advance)] = new
        remove_ids = {id(body[p]) for p in moves}
        if advance is not None:
            remove_ids.add(id(advance))
        created = len(moves) + (1 if advance is not None else 0)
        return remove_ids, inserts, replace, created

    def run(self) -> int:
        comps = set()
        for op in self.ops:
            if isinstance(op, (lsc_load, lsc_store)):
                comps.add((op.indices[0].component, op.indices[0].indices[0]))
        plans = []
        for comp, reg in comps:
            plan = self.optimize_reg(comp, reg)
            if plan is not None:
                plans.append(plan)
        if not plans:
            return 0
        remove_ids, inserts, replace = set(), {}, {}
        for rem, ins, rep, created in plans:
            remove_ids |= rem
            for k, v in ins.items():
                inserts.setdefault(k, []).extend(v)
            replace.update(rep)
        out = []
        for op in self.ops:
            if id(op) in replace:
                out.append(replace[id(op)])
                continue
            if id(op) in remove_ids:
                continue
            out.extend(inserts.get(id(op), []))
            out.append(op)
        self.ops[:] = out
        return sum(created for _, _, _, created in plans)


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
    chooses the minimal sequence of in-place bumps and direct access forms per
    component register, then the rewrite replaces the moves and access forms
    before spelling and offset planning (shared cost model).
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
        for block, section in blocks_and_sections(program):
            ops = getattr(block, section) or []
            if not ops:
                continue
            if explicit and self.values.get("optimize") and isinstance(block.loop_index, str) and "body" == section:
                region = _region(self, program, block, section, ops,
                                 starts.get((id(block), section), {}))
                sites = region.run()
                if sites:
                    setattr(block, section, region.ops)
                    changed += sites
                    continue
            kept, merged = self._legacy_section(ops, vectors)
            if merged:
                setattr(block, section, kept)
                changed += merged
        return changed
