# Address bump optimization plan (two-pass addrmerge)

Status: phases 1-3 implemented in the worktree (uncommitted). Access reordering
remains future work.

- Phase 1: shared address cost model (`specializers/addresses.py`:
  `DEFAULT_ADDRESS_COSTS`, `parse_address_costs`, `address_cost_model`;
  `address_speller.cost_model`, `offset_cost` delegates to it, `offset_cost_plain`
  legacy) and `addrmerge` `costs` parameter.
- Phase 2: two-pass optimizer in `irmod/lsc/addrmerge.py` for SVE/SME loop bodies,
  before spelling; SVE/SME `specializers/signature.py:adapt_access` bumps the assigned
  register by `const + VL*vl` instead of using `scratch[comp]` (RVV keeps the old path).
- Phase 3: multi-budget plans and decisions. `_region` DP tracks the set of offset
  polynomials used by planned transitions (`used`, cost Pareto options); `_combine_regions`
  builds a whole-program cost curve for budgets 0..Kmax, sharing offset registers by
  polynomial key; `addrmerge.apply` emits one branch per budget, tagged
  `decision("addrplan", ("program",), "k<n>")`; `choose_addrplan` runs in
  `post_specialize_irmod_stage.finish` before spelling (even when SPELL_ADDRESSES is
  off), prunes to branch min(offset_registers, Kmax), applies access `at_register`
  flags, and sets `program.addr_plan_offsets`; `address_speller.ranked` gives those
  forced polynomials first claim on the offset-register budget.
- Verification: full suite 541 passed, 2 skipped, 372 subtests; QEMU all 21 split
  symbols at SVL 256/512 `81 runs, 0 wrong`; default configs still re-use the same
  goldens (no golden re-record needed in phase 3).
- Configs: `max-offset-registers: auto` added to `smesve/fopa_fma_split` and
  `smesve/fopa_fma_split_n` gemm YAMLs (current `gemm_fma_bc` preset: body 106).
  Block-lane variants are separate config dirs `smesve/fopa_fma_split_blocklane` and
  `smesve/fopa_fma_split_n_blocklane` (same packm files copied): FMA part preset
  `gemm_fma_blocklane_vindex`, `max-offset-registers: auto`, and loop `order: knm`
  for m-split / `order: kmn` for n-split. FP64 default body is 100 for both split
  directions (the mirrored order is one instruction worse: 101); perpart two A
  pointers is 102. Current split goldens re-recorded for auto, all 40 block-lane
  kernels and 21 current split symbols QEMU-verified at SVL 256/512.
- Access reordering (part0 k2..k5 then part1 k4..k7) is future work.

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
