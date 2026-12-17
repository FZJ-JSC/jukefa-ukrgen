"""
The operations generated for every path: the allocation takes a decision, and
`decide` keeps the branch it took (docs/REGISTER_ALLOCATION.md: decisions)
"""

import unittest

from ukrgen.components.tile import vla_vector_tile as vtile
from ukrgen.models.lsc import allocation
from ukrgen.models.lsc.decision import decision
from ukrgen.models.lsc.allocator_decisions import decide, plan
from ukrgen.models.lsc.addressing import offset_db
from ukrgen.models.lsc.ir import ir_block, ir_program
from ukrgen.models.lsc.offset_polynomial import offset_polynomial as offpoly
from ukrgen.models.lsc.operations import lsc_load, lsc_loop


def program(*ops, section="body") -> ir_program:
    """A program of one block holding the operations"""
    block = ir_block("A")
    block.sections[section] = list(ops)
    return ir_program(blocks=[block], offsets=offset_db(), strides={}, addr_setup={}, registers={})


def load(branch: decision | None = None) -> lsc_load:
    """
    A load, its presence depending on the branch where it has one
    :param branch: the decision it is emitted for, None where unconditional
    :return: the load
    """
    op = lsc_load("C", 0, 1, vtile, set())
    op.decision = branch
    return op


def offset(comp: str = "C", index: int = 0) -> decision:
    """
    An offset's register being taken
    :param comp: the component
    :param index: the index its value goes by, `Coff0`
    :return: the branch
    """
    return decision("offset", (comp, index))


class test_decide(unittest.TestCase):

    def test_an_unconditional_operation_is_kept(self):
        # most operations: the instruction is emitted whatever was decided
        op = load()
        ir = program(op)
        self.assertEqual(0, decide(ir, set()))
        self.assertEqual([op], ir.blocks[0].sections["body"])

    def test_a_decision_taken_keeps_its_operation(self):
        op = load(offset("G", 0))
        ir = program(op)
        self.assertEqual(0, decide(ir, {offset("G", 0)}))
        self.assertEqual([op], ir.blocks[0].sections["body"])

    def test_a_decision_left_drops_its_operation(self):
        # the question answered the other way: its operations go
        kept, dropped = load(), load(offset("G", 1))
        ir = program(kept, dropped)
        self.assertEqual(1, decide(ir, {offset("G", 1).alternative}))
        self.assertEqual([kept], ir.blocks[0].sections["body"])

    def test_a_question_with_no_answer_is_an_error(self):
        # dropping both branches would be a kernel that silently does less
        with self.assertRaises(ValueError):
            decide(program(load(offset("G", 0))), set())

    def test_the_offsets_plan_is_the_decisions_taken(self):
        # the candidates are the speller's, by component and index; the plan
        # the emitter reserves registers by is the ones taken, by the
        # polynomial they compute
        ir = program(load(offset()))
        ir.offset_values = {("C", "2*cs"): 0, ("A", "rs"): 1}
        ir.offset_candidates = {offset(): 0, offset("A", 1): 1}
        decide(ir, {offset(), offset("A", 1).alternative})
        self.assertEqual({("2*cs", "C"): 0}, plan(ir, ir.decisions))
        self.assertEqual({}, plan(ir, {offset().alternative, offset("A", 1).alternative}))

    def test_the_program_records_what_was_taken(self):
        ir = program(load(offset("G", 0)))
        decide(ir, {offset("G", 0), decision("tail", ("m",), "mask")})
        self.assertEqual(frozenset({offset("G", 0), decision("tail", ("m",), "mask")}), ir.decisions)

    def test_every_section_is_pruned(self):
        block = ir_block("A")
        block.sections["prologue"] = [load(offset("G", 0))]
        block.sections["body"] = [load(offset("G", 0))]
        block.sections["subtail"] = [load(offset("G", 0))]
        ir = ir_program(blocks=[block], offsets=offset_db(), strides={}, addr_setup={},
                        registers={})
        self.assertEqual(3, decide(ir, {offset("G", 0).alternative}))
        self.assertEqual([], block.ops())

    def test_a_loops_operations_are_pruned_too(self):
        # a loop's body is where most of them are; what it reads follows
        kept, dropped = load(), load(offset("G", 0))
        loop = lsc_loop(block=[kept, dropped], subtiling=None, walks=[])
        reads = len(loop.reads)
        ir = program(loop)
        self.assertEqual(1, decide(ir, {offset("G", 0).alternative}))
        self.assertEqual([kept], loop.block)
        self.assertLess(len(loop.reads), reads)


class test_addrplan_decisions(unittest.TestCase):
    """The optimizer's bureaucratic budget branches prune to one plan"""

    def test_a_multi_branch_question_keeps_one_branch(self):
        for k in (0, 1, 2):
            kept, dropped = load(), load(decision("addrplan", ("program",), "k1"))
            ir = program(kept, dropped)
            self.assertEqual(0 if 1 == k else 1,
                             decide(ir, {decision("addrplan", ("program",), f"k{k}")}))
            self.assertEqual([kept, dropped] if 1 == k else [kept],
                             ir.blocks[0].sections["body"])

    def test_choose_addrplan_prunes_the_branches(self):
        from ukrgen.irmod.lsc.addrmerge import choose_addrplan
        acc = load()
        b0 = load(decision("addrplan", ("program",), "k0"))
        b1 = load(decision("addrplan", ("program",), "k1"))
        ir = program(acc, b0, b1)
        ir.addr_plans = {0: {"offsets": set(), "access": [(acc, False)], "cost": 10},
                         1: {"offsets": {("2*VL + 2", "A")}, "access": [(acc, True)], "cost": 8}}
        ir.offset_registers = 1
        self.assertEqual(1, choose_addrplan(ir))
        self.assertEqual([acc, b1], ir.blocks[0].sections["body"])
        self.assertIsNone(b1.decision)
        self.assertEqual({("2*VL + 2", "A")}, ir.addr_plan_offsets)
        self.assertTrue(acc.properties.get("at_register"))
        self.assertEqual(1, ir.addr_plan)

    def test_choose_addrplan_budget_zero_takes_plain(self):
        from ukrgen.irmod.lsc.addrmerge import choose_addrplan
        acc = load()
        b0 = load(decision("addrplan", ("program",), "k0"))
        b1 = load(decision("addrplan", ("program",), "k1"))
        ir = program(acc, b0, b1)
        ir.addr_plans = {0: {"offsets": set(), "access": [], "cost": 10},
                         1: {"offsets": {("2*VL + 2", "A")}, "access": [], "cost": 8}}
        ir.offset_registers = 0
        self.assertEqual(0, choose_addrplan(ir))
        self.assertEqual([acc, b0], ir.blocks[0].sections["body"])
        self.assertEqual(set(), ir.addr_plan_offsets)


class test_offsets(unittest.TestCase):
    """What the allocation takes of the offsets' two spellings"""

    def program(self, budget: int) -> ir_program:
        ir = program()
        ir.offset_candidates = {offset(): 0, offset("A", 1): 1}
        ir.offset_registers = budget
        return ir

    def test_the_budget_takes_the_best(self):
        # the rank's first, the rest spelled plain - one name of each pair,
        # so exactly one of the two survives `decide`
        self.assertEqual({offset(), offset("A", 1).alternative},
                         allocation.offsets(self.program(1)))

    def test_no_budget_takes_none(self):
        self.assertEqual({offset().alternative, offset("A", 1).alternative},
                         allocation.offsets(self.program(0)))

    def test_a_budget_past_the_candidates_takes_them_all(self):
        self.assertEqual({offset(), offset("A", 1)}, allocation.offsets(self.program(9)))


if __name__ == "__main__":
    unittest.main()
