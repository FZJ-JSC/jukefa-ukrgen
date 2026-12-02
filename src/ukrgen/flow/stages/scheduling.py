"""
Scheduling the specialized LSC IR
"""

import logging

from ...models.lsc.operations import lsc_loop
from ..stage_param import stage_param
from ..ukr_context import ukr_context
from .stage import stage, early_exit, stage_error
from ...models.lsc.reg import lsc_reg_type
from ...schedulers.distance import distance_specification
from asmgen.asmblocks.op import register_type as rgt

from ...models.lsc import liveness
from ...models.lsc import classes
from ...models.lsc.rename import bounded, rename_straight, rename_temporaries, ways_of
from ...schedulers.list_scheduler import list_scheduler, register_budget, _key

SECTIONS = ("prologue", "body", "epilogue", "tail", "subtail")


def _flexible(context, groups):
    """
    Whether a data register's value may move to another register: its
    component's registers not fixed by the user (--COMP-data-regs), and a
    register group's renamed as a unit - its ways taken together, aligned -
    where the group is a plain one (a structure's parts, each its own set,
    are not)
    """
    def flexible(key):
        comp = key[0]
        fixed = context.params.get(f"{comp}-data-regs")
        if fixed is not None and fixed.value:
            return False
        group = groups.get(comp)
        # only a group one instruction names whole (VEC_GROUP) is renamed as a
        # unit; a split group's parts (fmlal's, fmlalb's) each its own register
        # of an interleaved whole, and pinned by its stores
        return group is None or (2 == len(group) and "VEC_GROUP" == group[1])
    return flexible


def _scheduler_key(groups=None):
    """
    The scheduler's register key for the liveness: the IR's register class, a
    group's members its first (what touches a member touches the group) -
    data registers only
    """
    return lambda op, p: _key(op, p, groups) if lsc_reg_type.data == op.reg_types[p] else None


def _read_before_written(blocks) -> set:
    """
    Data registers the blocks read before writing them: alive into them
    (models.lsc.liveness)
    """
    return liveness.read_before_written(blocks, _scheduler_key())


def _across(order: list, pos: int, live_out: set, groups) -> dict:
    """
    The data registers live across order[pos] (a loop) it neither reads nor
    writes - read after it, in its section or the blocks after - per register
    tag: held while it runs, not its iterations' (models.lsc.liveness)
    """
    counts = {}
    for k in liveness.across(order, pos, live_out, _scheduler_key(groups)):
        tag = classes.TAGS.get(k[-1])
        if tag is not None:
            counts[tag] = counts.get(tag, 0) + 1
    return counts


def _index_vectors(block) -> int:
    """
    Index vectors a block's gathers and scatters take (the emitter builds one
    per component and stride - a vector register held besides the tiles)
    """
    from ...specializers.signature import _sigs
    from ...models.lsc.operations import lsc_load, lsc_store
    keys = set()
    for section in SECTIONS:
        for op in getattr(block, section) or []:
            if isinstance(op, (lsc_load, lsc_store)) and op.sigs is not None \
                    and any("vidxreg" in s.operands for s in _sigs(op.sigs)):
                keys.add((op.indices[0].component, (op.properties or {}).get("stride_index")))
    return len(keys)


class schedule_stage(stage):
    """
    Schedules every section of every part's program under dependency distances
    (--distances, dep:regt:rtag:op1:op2:dist), loop bodies as loops. It never
    fails: distances it cannot reach are reported as warnings.

    --mru schedules straight-line blocks within the registers there are, which
    lets values reuse registers as others die - C taking AB's registers in the
    epilogue - while loading ahead as far as free registers allow.
    --mru-inflight limits how many values are loaded ahead at once (0: just in
    time); --mru-reserve keeps registers out of the budget.

    --print-schedule prints the scheduled IR and what each distance reached.
    """

    def __init__(self, context : ukr_context):
        super().__init__(context)
        self.log = logging.getLogger("SCHED")
        self.params["distances"] = stage_param(
                value=[], default=[], multi=True, required=False,
                description="Dependency distances, dep:regt:rtag:op1:op2:dist")
        self.params["mru"] = stage_param(
                value=False, default=False, flag=True, required=False,
                description="Schedule straight-line blocks within the registers there are - "
                            "the default; kept for older command lines")
        self.params["sched-cycle-slots"] = stage_param(
                value=None, required=False,
                description="An issue model: what a core issues a cycle - \"[N:]slot,...\", "
                            "each slot a class or classes joined by | (one of them a cycle), "
                            "N the most a cycle; classes vl vs sl ss vf vi vp t f i addr br. "
                            "\"2:vl|vs|vf,sl,i\": a vector load, store or FP operation, a "
                            "scalar load and an integer one, two a cycle. Instructions placed "
                            "cycle by cycle, the distances in cycles")
        self.params["sched-buckets"] = stage_param(
                value=None, required=False,
                description="With an issue model: per class a bucket - \"vf:5,vl:2\" - a cycle "
                            "issuing one of the class fills it by one, a cycle without drains it; "
                            "the class preferred while it isn't full, waiting while it is (a "
                            "vector unit's queue kept fed, not overfed)")
        self.params["mru-window"] = stage_param(
                value=None, required=False,
                description="With MRU: how far ahead of the first instruction not yet placed one "
                            "may move, in the order the cluster irmod pulled together "
                            "(default 12)")
        self.params["no-mru"] = stage_param(
                value=False, default=False, flag=True, required=False,
                description="Don't schedule straight-line blocks within the registers there "
                            "are: a gemm whose accumulators fill the register file then can't "
                            "stream C through its epilogue")
        self.params["rename"] = stage_param(
                value=False, default=False, flag=True, required=False,
                description="Rename straight-line sections' values onto dead registers - the "
                            "default; kept for older command lines")
        self.params["no-rename"] = stage_param(
                value=False, default=False, flag=True, required=False,
                description="Don't rename a straight-line section's flexible values (components "
                            "no data-regs fixes) onto dead registers within the registers there "
                            "are - C's in the accumulators' after their stores - nor schedule it "
                            "by dependencies alone where its names then bound what's live "
                            "(docs/REGISTER_ALLOCATION.md step 3)")
        self.params["rename-from"] = stage_param(
                value="new", default="new", required=False,
                description="With --rename: where a value looks first for a register - new "
                            "(its own while there's room under the budget, then the dead "
                            "one free longest), dead (the dead one freed last: the fewest "
                            "registers), distance (the dead one free longest: the most room "
                            "to load ahead)")
        self.params["schedule-partials-independently"] = stage_param(
                value=False, default=False, flag=True, required=False,
                description="A register written part by part - a lane, a block, a slice - "
                            "ordered only: a part needn't wait for the part written before "
                            "(the microarchitecture's; by default it reads the rest, waiting)")
        self.params["mru-inflight"] = stage_param(
                value=None, required=False,
                description="With --mru: values loaded ahead of their use at most at once")
        self.params["mru-reserve"] = stage_param(
                value="0", default="0", required=False,
                description="With --mru: registers kept out of the budget")
        self.params["print-schedule"] = stage_param(
                value=False, default=False, flag=True, required=False,
                description="Print the scheduled IR and the distances reached, and exit")

    def _rename(self, ops: list, block, after_sections, budget, program) -> bool:
        """
        A straight-line section's flexible values renamed onto dead registers
        within the vector file's registers there are (models.lsc.rename): what's
        live after it - the block's later sections', the blocks after's - its
        end, those held through it untouched taken off the limit. Whether its
        names then bound what's live at once (rename.bounded): the register
        model left out only then
        """
        rt = self.context.gen.get_reg_tracker()
        tags = rt.pool("vreg")
        rest = [op for section in after_sections for op in getattr(block, section) or []]
        end = liveness.live_in(rest, budget.live_out) if rest else set(budget.live_out)
        mine = lambda k: classes.TAGS.get(k[2]) in tags
        touched = {k for op in ops for p in range(len(op.indices))
                   for k in [liveness.data_key(op, p)] if k is not None}
        held = {k for k in liveness.live_in(ops, end) & end if mine(k) and k not in touched}
        limit = max(1, budget.registers.get("vreg", 0)
                    - sum(ways_of(k, program.groups) for k in held))
        prefer = str(self.params["rename-from"].value or "new")
        if prefer not in ("new", "dead", "distance"):
            raise ValueError(f"--rename-from {prefer}: new, dead or distance")
        rename_straight(ops, end, limit, _flexible(self.context, program.groups), tags, prefer,
                        groups=program.groups)
        # the register model left out only where the names bound what's live
        return bounded(ops, limit, tags, program.groups)

    def progress(self):
        try:
            specs = [distance_specification.from_string(s)
                     for s in self.params["distances"].value or []]
        except (ValueError, KeyError) as err:
            raise stage_error(f"--distances: {err}") from err
        # on unless turned off: the epilogue's C streams through the registers
        # the accumulators free only when scheduled so
        mru = not bool(self.params["no-mru"].value)
        rename = not bool(self.params["no-rename"].value)
        if not specs and not mru:
            self.context.params.update(self.params)
            return []
        inflight = self.params["mru-inflight"].value
        reserve = int(self.params["mru-reserve"].value)
        gen = self.context.gen
        slots = self.params["sched-cycle-slots"].value
        if slots:
            from ...schedulers.issue import issue_model
            try:
                model = issue_model(slots)
            except ValueError as err:
                raise stage_error(str(err)) from err
        else:
            model = None
        buckets = {}
        for item in filter(None, (self.params["sched-buckets"].value or "").replace(" ", "").split(",")):
            cls, _, size = item.partition(":")
            buckets[cls] = int(size or 1)
        scheduler = list_scheduler(specs, model, buckets)
        scheduler.partials_independent = bool(self.params["schedule-partials-independently"].value)
        lines = []

        for program in self.context.programs:
            paths = [(None, program.blocks)] + [(c, program.blocks + c.blocks)
                                                for c in program.cases]
            done = set()
            for case, blocks in paths:
                for pos, block in enumerate(blocks):
                    if id(block) in done:
                        continue
                    done.add(id(block))
                    budget = None
                    if mru and block.loop_index is None:
                        later = blocks[pos + 1:] + ([] if case is not None else
                                                    [b for c in program.cases for b in c.blocks])
                        # a gather's or scatter's index vector (the emitter's
                        # index_vector: one per component and stride, held for
                        # the region) takes a vector register the tiles don't:
                        # SVE's vindex 2vx14 loaded C ahead into alpha's
                        indexes = _index_vectors(block)
                        budget = register_budget(
                            # the files as the kernel may use them (--max-vregs)
                            registers={"vreg": self.context.rt.max_regs["vreg"] - reserve - indexes,
                                       "freg": self.context.rt.max_regs["freg"] - reserve},
                            inflight=None if inflight is None else int(inflight),
                            live_out=_read_before_written(later))
                    for si, section in enumerate(SECTIONS):
                        ops = getattr(block, section)
                        loop = block.loop_index is not None and "body" == section
                        renamed = 0
                        if rename and budget is not None and block.loop_index is None and ops:
                            renamed = self._rename(ops, block, SECTIONS[si + 1:], budget, program)
                        # MRU: chains pulled together before addresses were
                        # fixed (the cluster irmod), spread within a window
                        window = None
                        if budget is not None:
                            window = int(self.params["mru-window"].value or 12)
                        # renamed: the names bound what's live at once - no
                        # register model, dependencies and distances alone
                        order, report = scheduler(ops, loop=loop, budget=None if renamed else budget,
                                                  window=None if renamed else window,
                                                  groups=program.groups)
                        setattr(block, section, order)
                        # a loop's own block, as a loop body: a fused loop's
                        # tiles' chains, an unrolled one's copies, interleaved
                        for i, op in enumerate(order):
                            if isinstance(op, lsc_loop) and op.block:
                                # within the registers the block left it: those
                                # live across the loop - read after it, untouched
                                # by it (gemm's other accumulators) - not its
                                # iterations'; its own reads it counts itself
                                inner_budget = None
                                if budget is not None:
                                    taken = _across(order, i, budget.live_out, program.groups)
                                    inner_budget = register_budget(
                                        registers={t: n - taken.get(t, 0) for t, n in budget.registers.items()},
                                        inflight=budget.inflight)
                                # (no window: apart as far as those registers allow)
                                if inner_budget is not None and "vreg" in inner_budget.registers:
                                    # its own temporaries under as many names as
                                    # vector registers there are for them (the
                                    # renamer): no order of the scheduler's holds
                                    # more - those it reads without writing
                                    # first held all along
                                    held = {k for k in liveness.exposed(op.block) if rgt.VEC == k[2]}
                                    limit = max(1, inner_budget.registers["vreg"]
                                                - sum(ways_of(k, program.groups) for k in held))
                                    if rename_temporaries(op.block, limit):
                                        op.refresh()
                                    # the body's names bound what's live at once:
                                    # the emitter frees nothing by hand within it
                                    # and checks no peak (ADDRESSING_PLAN 6.6.7)
                                    op.info["renamed"] = bounded(
                                        op.block, inner_budget.registers["vreg"], frozenset((rgt.VEC,)),
                                        program.groups)
                                inner, _ = scheduler(list(op.block), loop=True, budget=inner_budget,
                                                     groups=program.groups)
                                op.block = inner
                                op.refresh()
                        where = f"{(case.label + ': ') if case else ''}{block.name} {section}"
                        # what fell short is expected where registers are few
                        # (straight-line code): --debug or --print-schedule
                        for warning in report.warnings():
                            self.log.debug(f"{where}: {warning}")
                            lines.append(f"// {where}: {warning}")
                        if report.cycles:
                            lines.append(f"// {where}: {report.cycles} cycles as the issue model "
                                         f"issues them")
                        if ops and specs:
                            lines.append(f"// {where}: " + ", ".join(
                                f"{s} reached {a}" for s, a in zip(report.specs, report.achieved)
                                if a != float("inf")))

        if self.params["print-schedule"].value:
            raise early_exit("\n".join(lines) + "\n\n" +
                             "\n\n".join(p.render() for p in self.context.programs))
        self.context.params.update(self.params)
        return []
