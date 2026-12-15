# OpenAI's four exponentials proof on Lean v4.36, and Diaz's modulus conjecture

[openai/math](https://github.com/openai/math) (commit `0a7d702`, Lean v4.34.1) contains a Lean proof of the strong
four exponentials theorem, as part of its route to Schanuel's conjecture. This repository holds the 4,806 modules
that this proof imports, ported to Lean and Mathlib **v4.36.0**, and one file that joins it to
[diaz-modulus-lean](https://github.com/carlok/diaz-modulus-lean):

```lean
theorem OAIDiazBridge.diazModulusConjecture : Diaz.DiazModulusConjecture
-- ∀ u : ℂ, u ≠ 0 → IsAlgebraic ℚ ((‖u‖ : ℝ) : ℂ) → Transcendental ℚ (Complex.exp u)
```

`#print axioms` gives `[propext, Classical.choice, Quot.sound]`. The route does not go through Schanuel.

The mathematics is OpenAI's. Nothing here reviews their paper.

## What was checked

| Check | Outcome |
|---|---|
| Build of the 4,806 modules on v4.36.0 | return code 0, 0 errors |
| Source scan | no `sorry`, `axiom`, `native_decide` or `maxHeartbeats` beyond OpenAI's own counts, file by file |
| [`OAIDiazBridge/Unconditional.lean`](OAIDiazBridge/Unconditional.lean) | compiles; standard axioms only |
| con-leche `--verified` on the full export (952,366 declarations) | accepted |
| con-ron, lean4lean, Lean `--paranoid` | RESULTS_PENDING |

The export is from `lean4export` 3.1.0, run on the bridge module, so it covers Mathlib, Diaz and every OpenAI module
the proof uses.

## What changed from OpenAI's text

[`PATCHES.md`](PATCHES.md) lists the 441 files that differ, each with its own "Modified by Claude (Anthropic)" line.
The other 4,365 are byte for byte OpenAI's. The statement files at the top of the chain (`MixedTate/FourSpec`,
`MixedTate/Four`, `Proofs/JointPeriods`) are unchanged.

One patch is not about the version: in `Geo/QC/DirectImage.lean`, one proof line in `IsSlice.homeo` reads
`(comm p _).trans rfl`. Lean accepts the original; con-leche and con-ron reject it, because they type a `have` by its
value ([leanprover/con-leche#25](https://github.com/leanprover/con-leche/issues/25)).

## Building

```bash
lake exe cache get
lake build
```

Two modules need a large machine: `Deep/Weil/PPOmegaAction` peaks at about 167 GB of memory (52 minutes) and
`Deep/Weil/PPProjective` at about 116 GB. Everything else builds in a few GB per job. Our build ran on a rented
32-core, 256 GB machine.

## Who did this

The port, the bridge and the checks were done by Claude agents (Anthropic) through Claude Code, directed and
reviewed by Carlo Perassi. How the work was organised is written up in
[lab-output-engineering](https://github.com/carlok/lab-output-engineering).

## Licence

Apache 2.0, as OpenAI's original: see [`LICENSE`](LICENSE). Copyright in the original files is OpenAI's.
