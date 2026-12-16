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
| con-ron `--verified` on the same export | accepted |
| lean4lean | no verdict: stops with "deep recursion detected" at `EngineScales.assemblyStep` (OpenAI's text, unpatched; a large `scl` arithmetic proof that Lean accepts) |
| Lean `leanchecker --paranoid` | no verdict: killed for memory after 2 h 35 min, alone on a 256 GB machine |

The export is from `lean4export` 3.1.0, run on the bridge module, so it covers Mathlib, Diaz and every OpenAI module
the proof uses.

## What changed from OpenAI's text

[`PATCHES.md`](PATCHES.md) lists the 441 files that differ, each with its own "Modified by Claude (Anthropic)" line.
The other 4,365 are byte for byte OpenAI's. The statement files at the top of the chain (`MixedTate/FourSpec`,
`MixedTate/Four`, `Proofs/JointPeriods`) are unchanged.

One patch is not about the version: in `Geo/QC/DirectImage.lean`, one proof line in `IsSlice.homeo` reads
`(comm p _).trans rfl`. Lean accepts the original. The con-leche and con-ron binaries shipped with the v4.36.0
toolchain reject it, because they type a `have` by its value
([leanprover/con-leche#25](https://github.com/leanprover/con-leche/issues/25)); con-leche master (`61dd3ab`,
15 December 2026) accepts it.

## Building

```bash
lake exe cache get
lake build
```

Two modules need a large machine: `Deep/Absolute/PPOmegaAction` peaks at about 167 GB of memory (52 minutes) and
`Deep/Absolute/PPProjective` at about 116 GB. Everything else builds in a few GB per job. Our clean build of this repository, from a fresh clone, ran on
a rented 32-core, 256 GB machine on 16 December 2026: PPProjective 17 min, PPOmegaAction 44 min, the rest 19 min, all
with return code 0 ([`logs/build/`](logs/build/)). The kernel logs are in [`logs/kernels/`](logs/kernels/).

## Who did this

The port, the bridge and the checks were done by Claude agents (Anthropic) through Claude Code, directed and
reviewed by Carlo Perassi. How the work was organised is written up in
[lab-output-engineering](https://github.com/carlok/lab-output-engineering).

## Licence

Apache 2.0, as OpenAI's original: see [`LICENSE`](LICENSE). Copyright in the original files is OpenAI's.
