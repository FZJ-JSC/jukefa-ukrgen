# Address bump optimization plan (two-pass addrmerge)

Status: phase 1 and the first cut of phase 2 are done in the worktree (uncommitted);
phase 3 (multi-budget offset-register decisions) is next.

- Phase 1: shared address cost model (`specializers/addresses.py`: `DEFAULT_ADDRESS_COSTS`,
  `parse_address_costs`, `address_cost_model`; `address_speller.cost_model`, `offset_cost`
  delegates to it, `offset_cost_plain` legacy) and `addrmerge` `costs` parameter; tests
  `test_address_costs`.
- Phase 2 (first cut, SVE/SME): two-pass `_region` optimizer in `irmod/lsc/addrmerge.py`
  runs on loop bodies before spelling; DP over pointer bases = home + access targets,
  legal forms plain / pure-VL VOFFSET / immediate, shared cost model; rewrites in-place
  moves and final loop advance (`delta = step - walked`, same `advance` property), updates
  access `at_register`; `addrmerge-optimize` parameter (default on).
  `specializers/signature.py:adapt_access` on SVE/SME (`predication == EXPLICIT`) bumps
  the assigned address register by `const + VL*vl` instead of using `scratch[comp]`.
  Other ISAs (RVV) keep the old scratch path and are not optimized yet: removing scratch
  there regressed RVV goldens and `test_offset_registers_auto`.
- Verification: full suite **538 passed, 2 skipped, 372 subtests**; goldens re-recorded
  (all 30 same) for 4 SVE/SME files (3 split + sme fopa_bc opa); QEMU all 21 split
  symbols and sme fopa_bc opa at SVL 256/512 pass `81 runs, 0 wrong`.
- Split body counts with block-lane config + `max-offset-registers=auto` (FP64 split_m
  `2vx4v_2x4v`): default without optimizer 103 (scratch), optimizer with single
  shared A pointer (negative offsets) 101, with perpart A two pointers 102. Remaining
  address moves vs the ~97 floor: body access order has part0 k2..k5 then part1
  k4..k7 (preload-shifted), so the DP needs more than 4 row bases; access reordering
  and shared-cost/multi-budget decisions are phase 3 work.
- Fixed while debugging phase 2: replacement advance ops must be checked before
  `remove_ids` in `_region.run`; barriers must ignore accesses of other registers of
  the same component; body-start positions must be simulated through start blocks
  (BASE_REGISTER key `(comp, -1)` via `_ak`) and prologue, not read from `addr_setup`.
- Handoff/WIP patch from the earlier debugging session is superseded by the worktree.

## Goal

`addrmerge` currently runs POST_SPECIALIZE, before `speller.spell()`, and only merges
adjacent in-place `lsc_addr_compute`s whose deltas are pure constants or pure vector
lengths (`_constant`/`_vectors`); any access naming the component clears the pending
move, and mixed polynomials such as the split core's k-row stride `2*VL + 2` are never
merged.

The split SVE kernels rely on a per-component `scratch[comp]` address fallback in
`specializers/signature.py` whenever an access offset is `const + n*VL` (not a pure
VOFFSET) or the instruction form has no VOFFSET/GOFFSET (e.g. `ld1rq` only has
plain/IOFFSET). This produces per-access pointer moves and `decb` rewinds.

Replace the scratch-pointer fallback with walking the assigned address register, and
replace `addrmerge` with a two-pass region optimizer that uses the offset planner's cost
model and chooses the minimum-instruction sequence of pointer bumps and access forms.

## Placement and ordering

- Runs POST_SPECIALIZE, before `speller.spell()` / `value_setup()` / `decide()` in
  `flow/stages/irmods.py:post_specialize_irmod_stage.finish`.
- New bump polynomials emitted as ordinary `lsc_addr_compute` deltas are then seen by
  `address_speller.ranked()/spell()`; `value_setup` emits their `offset_value` setup
  IR and `allocation.offsets` chooses planned-vs-fallback via existing decisions.
- Must not mutate the planner after spelling/value_setup unless it also registers
  candidates and creates setup value IR.

## Shared cost model

- Extract the cost calculation from `address_speller` (`offset_cost`, `move_steps`,
  `scaled_steps`, `plannable`) into a reusable cost object used by the speller, the
  optimizer, and the planner.
- Default weights: every instruction/step costs 1 (pure instruction-count
  minimization). Overrides as an irmod parameter dict, parsed from e.g.
  `add=1,incb=1,imm=1,mul=3,...`; unknown keys rejected.
- Cost of a delta:
  - constant immediate: 1 (`imm`);
  - pure VL in range: 1 (`incb`/`decb`/`addvl`/`vectors`);
  - mixed `const + n*VL`: 3 if spelled `add imm` + `incb` (2 instructions, default
    model 2), or 1 when held in a planned offset register (`add reg,reg,xoff`) plus
    amortized setup cost;
  - scaled stride/vector-length terms: per `scaled_steps`, with inline calculation
    priced separately from a kept offset value.
- `ranked`/`offset_cost` default pricing must remain byte-identical unless overrides are
  given.

## Pass 1: analysis (read-only)

Per block/section region and address register `(comp, reg)`:

1. Partition into regions; barriers at loops (recurse), cases, section boundaries, and
   any operation naming the component's address registers other than an in-place
   bump (conservative alias rule).
2. Track symbolic position from `program.addr_setup` home and every in-place move;
   record each access's absolute offset (`offset_db.elements_offset`), usable signature
   forms (plain, VOFFSET `[-8,7]`, IOFFSET ranges, GOFFSET/scaled index,
   `at_register`), and `max_imm_offset`.
3. Candidate pointer states: home, access targets, plus useful bases such as the
   part1 block base at `2*VL` for split kernels. An access is valid at a state iff
   `target - base` is representable in an allowed form. Transition cost is the cost
   model's cheapest spelling of `base_next - base_prev`.
4. DP over the region's access sequence with:
   - instruction cost primary;
   - offset-register count secondary (plans computed for k = 0..K available offset
     registers; K = number of distinct new offset polynomials that could be held);
   - loop `advance` as the end-state constraint (net final position = start +
     iteration advance); one-shot sections have no carry; barriers reset state.
5. Planner coupling: call pure `cost(comp, poly)` / rank helpers; no IR mutation.
   Account for setup cost/amortization of newly planned offset polys. If an offset
   poly is later rejected by `allocation`, the fallback spelling must remain correct
   (or emit both branches as decisions).

## Pass 2: rewrite

- Emit chosen bumps before the accesses that need them; re-point access
  `indices[0]` and set form properties needed by emitter `_memory` (`voffset`,
  `goffset`, `at_register`, etc.); the emitter derives immediate/VL forms from
  `offset - position`.
- Drop bypassed/zero moves, cancel back-forward pairs, coalesce adjacent moves;
  preserve/transfer `advance` properties exactly.
- For multi-budget plans (`0..K`), tag each plan's operations with a decision (chain
  of binary decisions or a small enum extension to `decision`), let allocation choose
  based on available general registers/`allocation.budget`. Prune before
  `value_setup` (or drop dead setup values) so untaken branches leave no
  `offset_value` IR.

## Scratch-pointer removal

In `specializers/signature.py:adapt_access`, replace the `self.scratch[comp]`
fallback for the `vl` branch with a bump of the assigned `reg`:

- if pure VOFFSET accepted and `const == 0`: use `[reg, #vl, MUL VL]` directly;
- otherwise: emit `lsc_addr_compute(comp, reg, reg, const + VL*vl)`, update
  `positions[(comp, reg)]`, record in `walked_by` so section-end netting with loop
  advance is correct, access through `reg` (`at_register=True`).

This was tested in isolation: split SVE body 103 -> 102 (block-lane, auto), QEMU pass;
but it regressed RVV goldens and `test_offset_registers_auto` without the region
optimizer, so it must land together with, or after, the optimizer.

## Per-part / negative-offset outcomes expected

- `perpart` pattern implemented (`addr_pattern.select(..., part=...)`; part p uses
  register p % registers). Two per-part pointers: each bumped `2*VL+2` per k row;
  block-lane `ld1rq [reg2]` at part1 block base.
- Shared row-pointer variant with negative offsets allowed: ptr at part1 block base,
  `ld1rq [ptr]`, `ld1d` part0 at `[ptr,#-2,MUL VL]` and `[ptr,#-1,MUL VL]`, one
  pointer bumped per k row.
- Expected split body (block-lane FP64): compute/loads 92; two per-part pointers ~101
  body ops (8 bumps + 1 clean B), shared row pointer ~97 body ops (4 bumps + 1 B).

## Implementation order

1. Shared cost model object + `addrmerge` cost-dict parameter (no behavior change).
2. Two-pass optimizer, single budget; remove scratch fallback; tests for SGV split
   kernels and generic patterns; validate QEMU/goldens; handle loops/advance.
3. Multi-budget (`0..K`) plans + decision integration; full suite/golden/QEMU,
   preserving RVV/NEON `auto <= 0` invariant.
4. Documentation and golden re-records per changed kernel.

## Gotchas

- `ld1rq` has no VOFFSET/GOFFSET, only plain + IOFFSET (-128..112 bytes, 16-byte
  multiples); block at `m=2*VL` is 128 bytes for FP64/FP32.
- `VOFFSET` immediate range is -8..7 for one vector/struct; `addvl` immediate
  -32..31; `incb/decb` used for same-register 1..16 vector lengths.
- Existing `addrmerge` runs before spelling; `speller.merge` only merges adjacent
  spelled steps.
- Offset planner `auto` budget uses `allocation.budget` before spelling; new plans
  can change GPR pressure, so budget may need recomputation/iteration.
- `perpart` current behavior alone changes body 113->112 (auto off) and 107->107
  (auto on); requires optimizer/scratch removal to show savings.
