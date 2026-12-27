# Patches

560 of the 5,984 files differ from openai/math `0a7d702`, 557 for the new version and three for the split below. Each one has a comment line under `module` that
starts "Modified by Claude (Anthropic)". The column "lines" counts the lines changed or added, not including that
comment line (1736 in all, without the split). Module names are relative to `OAI.NumberTheory.Transcendence`. The other 5,424 files
are OpenAI's text byte for byte.

**The split of 27 December 2026.** `Proofs/SchanuelInputs.lean` is new. It holds two theorems, moved word for word:
`MixedTate.Obstruction.Relay.Principle.assembled` from `Proofs/JointPeriods` and `Curves.Line.PathSheets.assembled` from
`Proofs/ExponentialPi`. Those two files now import it, and `Schanuel/Proof` imports it instead of them. With that,
`Schanuel` needs 2,077 modules instead of 5,984. The idea of looking for such an import is
[Oscar Bartra](https://github.com/obartra)'s ([gist](https://gist.github.com/obartra/a2bdf4de217270dd7434cbbea6e8fea7)).

The statement files at the top of the chain are OpenAI's text unchanged: `MixedTate/FourSpec` and
`MixedTate/Four`, and `Proofs/JointPeriods` apart from the theorem that moved. Below them, some statements had to change spelling, because Mathlib
changed between v4.34 and v4.36:
- `CategoryTheory.End` and `Aut` became structures, so an endomorphism used as a morphism is written `f.asHom`
  (or `.asIso`, `End.of`, `.toPath` for fundamental groups);
- `MultilinearMap R M N` is now semilinear and is written `MultilinearMap (RingHom.id R) M N`;
- some names moved (`IsLattice` → `IsFullLattice`, `Polynomial.coeff` → `AddMonoidAlgebra.coeff`).

These changes are coercions or renames; none changes what a statement says. The note column says which statements
each file touches. Every other change is inside a proof, or is an import or an attribute.

"Part" says whether the file is on the path of the four exponentials theorem (the first 4,806 modules, built from a fresh clone) or only on the path of Schanuel (the other 1,178, ported on 16 December).

| module | part | lines | note |
|:--|:--|--:|:--|
| `Weak` | four exp. | 7 | for Lean/Mathlib v4.36.0: K no longer coerces into the (structure) completion; use algebraMap, Completion.denseRange_coe/continuous_coe |
| `Arc.Arithmetic` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arc.Basic` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arc.Defs` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arc.RouteHol` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arc.SlotGate` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arcs.Blocks` | Schanuel | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arith.Adele.Ray` | four exp. | 6 | for Lean/Mathlib v4.36.0: proofs adapted to Set being a structure |
| `Arith.AlgHeight.Roots` | four exp. | 5 | for Lean/Mathlib v4.36.0: `IsRoot.map` takes the ring hom explicitly; `finite_range_coeff` → `Finsupp.finite_range` |
| `Arith.CFT.Compactness` | four exp. | 2 | for Lean/Mathlib v4.36.0: imports for the ZeroDimensionalSpace instance (now required by ProfiniteGrp lemmas) |
| `Arith.CFT.Existence` | four exp. | 2 | for Lean/Mathlib v4.36.0: `padicValNat` lemmas now in `multiplicity` form; bridge with `Nat.padicValNat_def` |
| `Arith.FunctionCocycle` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Normal.conj_mem instance argument) |
| `Arith.Gauge.Exact` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Arith.Gauge.Minkowski` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Arith.Geometry.ClipBoth` | four exp. | 2 | for Lean/Mathlib v4.36.0: protected `Matrix.{mul,one}_apply` qualified (two simp sets) |
| `Arith.Geometry.Count` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arith.Geometry.Lattice` | four exp. | 2 | for Lean/Mathlib v4.36.0: name the subset in `discreteCost_lattice` (metavariable-set projection) |
| `Arith.Local.Adic` | four exp. | 3 | for Lean/Mathlib v4.36.0: jacobson ⊥ → Ring.jacobson in henselianRing |
| `Arith.Local.Ax` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Arith.Local.Basic` | four exp. | 2 | for Lean/Mathlib v4.36.0: cp_norm_eq_valuation proof adapted to RankOne.hom now unfolding to RankLeOne.hom' |
| `Arith.Local.Degree` | four exp. | 3 | for Lean/Mathlib v4.36.0: IsMulTorsionFree.pow_left_injective -> HasUniqueRoots pow_left_injective; exists_primitiveRoot -> exists_isPrimitiveRoot |
| `Arith.Local.Frob` | four exp. | 1 | for Lean/Mathlib v4.36.0: FiniteField.X_pow_card_sub_X_ne_zero -> Polynomial.X_pow_sub_X_ne_zero |
| `Arith.Local.KW` | four exp. | 2 | for Lean/Mathlib v4.36.0: strong-induction case `h` -> `ind`; `PadicInt.mem_subring_iff` before a norm rewrite. |
| `Arith.Local.StdEmb` | four exp. | 2 | for Lean/Mathlib v4.36.0: import the Algebraic/MvPolynomial cardinality modules no longer pulled in transitively |
| `Arith.LocalCoh.Kummer` | four exp. | 1 | for Lean/Mathlib v4.36.0: padicValNat_self → Nat.padicValNat_def + Nat.Prime.multiplicity_self |
| `Arith.Place.Defs` | four exp. | 23 | for Lean/Mathlib v4.36.0: AddGroup.fg_iff_addMonoid_fg; AbsoluteValue.Completion is now a structure, so go through AbsoluteValue.Completion.{equiv, toCompletion |
| `Arith.Place.Infinity` | four exp. | 5 | for Lean/Mathlib v4.36.0: `embedding_algebraMap` proof goes through `AbsoluteValue.Completion.algebraMap_def`. |
| `Arith.Place.Log` | four exp. | 1 | for Lean/Mathlib v4.36.0: bridge Padic.valuation_natCast (now multiplicity) to padicValNat via Nat.padicValNat_def |
| `Arith.Place.Residue` | four exp. | 1 | for Lean/Mathlib v4.36.0: absNorm is no longer defeq to Nat.card of the quotient; use Ideal.absNorm_eq_natCard |
| `Arith.Place.Unramified` | four exp. | 4 | for Lean/Mathlib v4.36.0: absNorm is no longer defeq to Nat.card of the quotient; bridge with Ideal.absNorm_eq_natCard |
| `Arith.Place.Value` | four exp. | 1 | for Lean/Mathlib v4.36.0: one proof fix in toNNReal_exp (use WithZero.log_exp) |
| `Arith.SUnitDirichlet` | four exp. | 2 | for Lean/Mathlib v4.36.0: import Mathlib.LinearAlgebra.TensorProduct.Prod explicitly; qualify TensorProduct.prodRight. |
| `Arith.Scale.Algebraic` | four exp. | 2 | for Lean/Mathlib v4.36.0: `coeff_monomial` now gives `Finsupp.single`; `finite_range_coeff` → `Finsupp.finite_range` |
| `Arith.Scale.Quotient` | four exp. | 2 | for Lean/Mathlib v4.36.0: import Mathlib.RingTheory.Algebraic.Cardinality; finite_range_coeff -> Finsupp.finite_range |
| `Arith.Thesis.LocalHaar` | four exp. | 1 | for Lean/Mathlib v4.36.0: absNorm no longer reduces to Nat.card; use Ideal.absNorm_eq_natCard |
| `CurvePeriods.Approx.Height` | four exp. | 2 | for Lean/Mathlib v4.36.0: Polynomial.coeff_smul (now protected, deprecated) -> AddMonoidAlgebra.coeff_smul_apply |
| `CurvePeriods.Armory.Assembly` | four exp. | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Coefficient.Compare` | four exp. | 14 | for Lean/Mathlib v4.36.0: `.toPath`/`fromPath` between `FundamentalGroup` and `πpath` (End is a structure) |
| `CurvePeriods.Coefficient.Spec` | four exp. | 1 | for Lean/Mathlib v4.36.0: wrap the loop class in `FundamentalGroup.fromPath` in `Correct` (End is a structure). |
| `CurvePeriods.Frames.Algebraic` | four exp. | 8 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Frames.Polynomial` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Frames.Proof` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Loop.Endpoint` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Loop.Inflate` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Loop.Representation` | four exp. | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Swap.Jump` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Swap.Restriction` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Curves.Cobar.Rank` | four exp. | 3 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure); insert .fromPath in charBridge |
| `Curves.Continuation.Display` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Curves.Cover.Descent` | four exp. | 2 | for Lean/Mathlib v4.36.0: wrap path-basis loops in FundamentalGroup.fromPath (End is a structure) |
| `Curves.Integrals.Straight` | four exp. | 2 | for Lean/Mathlib v4.36.0: qualify ambiguous Series.one_apply/Series.mul_apply |
| `Curves.Integrals.Words` | four exp. | 2 | for Lean/Mathlib v4.36.0: qualify `Series.mul_apply`, `Series.one_apply` (clash with root `mul_apply`/`one_apply`) |
| `Curves.Localization.CarrierSpec` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Curves.Localization.Cauchy` | four exp. | 4 | for Lean/Mathlib v4.36.0: typed a binder whose set was left as a metavariable (cauchy_diff); FiniteDimensional.complete → completeSpace |
| `Curves.Localization.Uniformization` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Curves.Localization.Weight` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Curves.Paths.BasisSpec` | four exp. | 3 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure); insert .toPath/.fromPath |
| `Curves.Paths.Graph` | four exp. | 5 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure); wrap loops with FundamentalGroup.fromPath/toPath in exists_faithful |
| `Curves.Paths.PathBasis` | four exp. | 36 | for Lean/Mathlib v4.36.0: FundamentalGroup is now `End` (a structure); insert `.toPath`/`.fromPath` between loops and path classes |
| `Curves.Paths.ProPath` | four exp. | 21 | for Lean/Mathlib v4.36.0: FundamentalGroup is now `End` (a structure); insert `.of`/`.asHom` between loops and `πpath` |
| `Curves.Paths.Quotient` | four exp. | 13 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure): .toPath/.fromPath inserted, toLoopAlgebra via Finsupp.domLCongr |
| `Curves.RCost.Height` | four exp. | 2 | for Lean/Mathlib v4.36.0: raise synthInstance.maxHeartbeats on edge_cost/image_cost (quotient-of-submodule instance search times out) |
| `Curves.RCost.StandardTrace` | four exp. | 1 | for Lean/Mathlib v4.36.0: pow_padicValNat_dvd -> pow_multiplicity_dvd. |
| `Curves.Recognition` | four exp. | 0 | for Lean/Mathlib v4.36.0: removed a `rfl` after a `simp` that now closes the goal |
| `Curves.Taylor.StepProof` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Curves.Taylor.TransferChart` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Curves.Taylor.TransferProof` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Curves.Taylor.UltraLift` | four exp. | 2 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Deep.CDGA.Ideal` | four exp. | 1 | for Lean/Mathlib v4.36.0: `PartialOrder.ofSetLike` now takes one explicit argument |
| `Deep.Et.EtO` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.CategoryTheory.Sites.EffectiveEpimorphic (no longer transitive) |
| `Deep.Et.FiniteProof` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.Et.TuftGlobal` | four exp. | 4 | for Lean/Mathlib v4.36.0: name the set in `open_eq` (Set is a structure, metavariable set in `Set.ext`) |
| `Deep.Explicit.PDRel` | four exp. | 4 | for Lean/Mathlib v4.36.0: Set is now a structure, so predicates built from Set.range use membership. |
| `Deep.Fontaine.Embed` | four exp. | 2 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.Fontaine.Invert` | four exp. | 1 | for Lean/Mathlib v4.36.0: rw PadicInt.mem_subring_iff before building a ℤ_[p] element |
| `Deep.Fontaine.Norm` | four exp. | 1 | for Lean/Mathlib v4.36.0: ℤ_[p] anonymous constructor needs PadicInt.mem_subring_iff |
| `Deep.Frob.Model` | four exp. | 8 | for Lean/Mathlib v4.36.0: HasUniqueDiv via IsAddTorsionFree.hasUniqueDiv, padicValNat -> multiplicity in fact_dvd, torsionFree proof |
| `Deep.Frob.Purity` | four exp. | 1 | for Lean/Mathlib v4.36.0: public import Mathlib.Algebra.Algebra.ZMod (ZMod.algebra must be visible in public statements) |
| `Deep.Frob.Slope` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.Gauss.Overfield` | four exp. | 3 | for Lean/Mathlib v4.36.0: coeff_monomial now gives Finsupp.single (add single_apply), explicit arg of natDegree_X_pow_sub_C, deprecated closed_of_finiteDimensio |
| `Deep.Integral.PDTools` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.Integral.Tate` | four exp. | 1 | for Lean/Mathlib v4.36.0: dropped a trailing `rfl` that `rw` now makes redundant |
| `Deep.Lisse.ArithKit` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.RingTheory.Polynomial.IsIntegral (instance IsIntegrallyClosed R[X]) |
| `Deep.Lisse.CellArch` | four exp. | 1 | for Lean/Mathlib v4.36.0: limit `ext` depth in `rho_arch` (ℤ_[p] now has an @[ext] lemma) |
| `Deep.Lisse.CellMatrices` | four exp. | 1 | for Lean/Mathlib v4.36.0: `open Polynomial hiding coeff` -> `open Polynomial` (Polynomial.coeff is now AddMonoidAlgebra.coeff) |
| `Deep.N.Depth` | four exp. | 1 | for Lean/Mathlib v4.36.0: pow_padicValNat_dvd -> pow_multiplicity_dvd p n (valuation_natCast now gives multiplicity) |
| `Deep.N.Kummer` | four exp. | 1 | for Lean/Mathlib v4.36.0: natDegree_X_pow_sub_C now takes its constant explicitly |
| `Deep.N.Triangular` | four exp. | 5 | for Lean/Mathlib v4.36.0: replaced a failing `grind` in `exists_map` with explicit steps |
| `Deep.PBC.Band` | four exp. | 4 | for Lean/Mathlib v4.36.0: wrote out two band_mono sets (Set is a structure); imported the PID/Int instances for IsNoetherianRing ℤ |
| `Deep.PBC.SpecialVanishing` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Deep.PBC.Stone` | four exp. | 1 | for Lean/Mathlib v4.36.0: `ULift.ext` now takes its elements implicitly. |
| `Deep.ProjectiveLine.Hirsch` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.RZ.Acyclic` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Deep.RZ.Plane` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Deep.Tray.Gr` | four exp. | 3 | for Lean/Mathlib v4.36.0: `End X` is now a structure; use `.asHom` and `End.ext` |
| `Deep.Tray.PDFil` | four exp. | 1 | for Lean/Mathlib v4.36.0: give the ring explicitly to `Ideal.mul_mem_right` (IsTwoSided instance) |
| `Deep.Weil.Base` | four exp. | 16 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom`/`End.of` at SpecEnd boundaries, `End.{one,mul}_asHom` |
| `Deep.Weil.CohSpectrum` | four exp. | 4 | for Lean/Mathlib v4.36.0: `End` is a structure; `(End.of f ^ m)` → `(End.of f ^ m).asHom` in four statements |
| `Deep.Weil.Coordinate` | four exp. | 13 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` where a `SpecEnd` acts as a morphism, `End.ext` for equality, `End.{one,mul}_asHom`. |
| `Deep.Weil.CurveTrace` | four exp. | 5 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` where a `SpecEnd` acts as a morphism |
| `Deep.Weil.CurveTracePP` | four exp. | 2 | for Lean/Mathlib v4.36.0: `End` is a structure; wrap the Frobenius lift as `.of f` where a `SpecEnd` is expected |
| `Deep.Weil.CurveTraceProof` | four exp. | 4 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` where a `SpecEnd` acts as a morphism |
| `Deep.Weil.Moments` | four exp. | 1 | for Lean/Mathlib v4.36.0: AddMonoidAlgebra.coeff dot notation for polynomial coefficients |
| `Deep.Weil.PencilProfile` | four exp. | 27 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom`/`End.of` where a `SpecEnd` meets `T.sp`/`act`/`FrobForm`/`spec_lift` (statements listed in port  |
| `Deep.Weil.PointCount` | four exp. | 2 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` where a `SpecEnd` acts as a morphism (two statements). |
| `Deep.Weil.Simultaneous` | four exp. | 1 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` in the statement of `syn_nat`. |
| `Deep.Weil.SquareCount` | four exp. | 8 | for Lean/Mathlib v4.36.0: `End` is a structure; `.asHom` in `CommF` (statement) and `act`/`T.sp` calls, `End.{one,mul}_asHom` |
| `Deep.Weil.Theory` | four exp. | 17 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom`/`End.of` where a `SpecEnd` meets `sp`/`act`/`specProd` (statements listed in port report), `End. |
| `Deep.Weil.TraceGraph` | four exp. | 38 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom`/`End.of` where a `SpecEnd` meets `specPair`/`act`/`FlatJet`/`T.sp` (statements listed in port re |
| `Drive.Algebra` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Drive.Operations` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Drive.Step` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Eff.Polynomial` | four exp. | 42 | for Lean/Mathlib v4.36.0: R[X] is now AddMonoidAlgebra R ℕ; bridge rules between repPolynomial and repAddMonoidAlgebra, coeff/erase restated via AddMonoidAlgebr |
| `Eff.Rules` | four exp. | 5 | for Lean/Mathlib v4.36.0: handle the new `DiscrTree.Trie.chain` constructor in `lookup.visit` |
| `Exponential.CM.InertiaAction` | Schanuel | 2 | for Lean/Mathlib v4.36.0: cap `ext` depth on ℤ_[p]-vectors (new `PadicInt.ext`). |
| `Exponential.CM.Torus` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `Exponential.Displacement.Amp` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Displacement.Character` | four exp. | 3 | for Lean/Mathlib v4.36.0: name the sets fed to `of_isRationalPoint`/`zClosure_minimal` (Set is a structure). |
| `Exponential.Displacement.Code` | four exp. | 2 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `Exponential.Displacement.Interpolation` | four exp. | 2 | for Lean/Mathlib v4.36.0: `Polynomial.coeff` to field notation, `Finsupp.single_apply` in one simp set. |
| `Exponential.Fields.BetaTaylor` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Calculus.Deriv.Prod (for `hasDerivAt_pi`). |
| `Exponential.Fields.PeriodPoint` | four exp. | 1 | for Lean/Mathlib v4.36.0: `Set` is a structure; give `zClosure_minimal` its set explicitly |
| `Exponential.Lens.Generate` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Budget` | four exp. | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Close` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Completion` | four exp. | 14 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Grid` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Letters` | four exp. | 2 | for Lean/Mathlib v4.36.0: qualify the protected Matrix.mul_apply under open Matrix |
| `Exponential.Lift.Raw` | four exp. | 1 | for Lean/Mathlib v4.36.0: protected `Matrix.one_apply` under `open Matrix` |
| `Exponential.Lift.Save` | four exp. | 1 | for Lean/Mathlib v4.36.0: protected `Matrix.one_apply` qualified in one simp set |
| `Exponential.Lift.Signals` | four exp. | 3 | for Lean/Mathlib v4.36.0: prefix protected `Matrix.mul_apply`/`Matrix.one_apply` |
| `Exponential.Lift.Tile` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Weyl` | four exp. | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.ME.Arc` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Exponential.ME.Fees` | Schanuel | 5 | for Lean/Mathlib v4.36.0: Legendre lemmas padicValNat_* -> multiplicity_*, bridged with Nat.padicValNat_def. |
| `Exponential.ME.Hecke` | four exp. | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `Exponential.ME.Hermite` | four exp. | 1 | for Lean/Mathlib v4.36.0: bare `coeff p n` to field notation `p.coeff n`. |
| `Exponential.ME.Invariant` | Schanuel | 4 | for Lean/Mathlib v4.36.0: p.differentiable on ℂ[X] (now an AddMonoidAlgebra abbrev) written as Polynomial.differentiable p; import Mathlib.Analysis.Calculus.Der |
| `Exponential.ME.Level` | four exp. | 2 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Exponential.ME.PairDen` | Schanuel | 6 | for Lean/Mathlib v4.36.0: `pow_padicValNat_dvd`/`pow_succ_padicValNat_not_dvd` → `multiplicity` forms via `Nat.padicValNat_def`. |
| `Exponential.ME.Propagate` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Exponential.ME.Test` | four exp. | 1 | for Lean/Mathlib v4.36.0: bare Polynomial.coeff (now the AddMonoidAlgebra.coeff field) -> p.coeff with a typed binder |
| `Exponential.Peak.Link` | Schanuel | 1 | for Lean/Mathlib v4.36.0: PadicInt now has @[ext], so a matrix `ext` over ℤ_[p] is replaced by Matrix.ext. |
| `Exponential.Peak.Menu` | Schanuel | 1 | for Lean/Mathlib v4.36.0: marked the Set-valued def `opens` noncomputable (Set is a structure now). |
| `Exponential.Peak.Recursion` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Exponential.Probe.Primes` | four exp. | 1 | for Lean/Mathlib v4.36.0: `Q` of `div_tendsto_atTop_zero_of_degree_lt` is now implicit |
| `Exponential.RR.FArch` | Schanuel | 1 | for Lean/Mathlib v4.36.0: `shadow γ` → `shadow γ.toPath` in a proof (`FundamentalGroup` is `End`). |
| `Exponential.RR.FParallel` | Schanuel | 13 | for Lean/Mathlib v4.36.0: loops (FundamentalGroup, now End) used as paths via .toPath; Matrix.one_apply/mul_apply; Subgroup.FG via fg_iff |
| `Exponential.RR.FPorts` | Schanuel | 2 | for Lean/Mathlib v4.36.0: loop passed to shadow via .toPath (statement target); Matrix.one_apply qualified |
| `Exponential.RR.FScene` | Schanuel | 15 | for Lean/Mathlib v4.36.0: loops (FundamentalGroup, now End) via fromPath/toPath; Matrix.one_apply/mul_apply |
| `Exponential.RR.FShrinking` | Schanuel | 6 | for Lean/Mathlib v4.36.0: loops (FundamentalGroup, now End) passed to covering monodromy via .toPath |
| `Exponential.RR.FSpec` | Schanuel | 2 | for Lean/Mathlib v4.36.0: loops in FundamentalGroup (now End, a structure) passed as paths via .toPath |
| `Exponential.RR.KGlue` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Exponential.RR.KLocal` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Exponential.RR.KMask` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Exponential.RR.SAccuracy` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.RR.SArithmetic` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.RR.SPascal` | Schanuel | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.RR.SPolynomial` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.RR.SProgram` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.RR.SResponse` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.RR.SSections` | Schanuel | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.RR.SShift` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Siegel.Darboux` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Siegel.Inversion` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Siegel.NormalSeries` | four exp. | 1 | for Lean/Mathlib v4.36.0: `ContinuousLinearMap.apply` implicit renamed `E` → `E'` |
| `Exponential.Siegel.Polar` | four exp. | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Siegel.Rational` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Siegel.RectPeriod` | Schanuel | 2 | for Lean/Mathlib v4.36.0: projecting lambdas into a metavariable set replaced by Set.sep_subset |
| `Exponential.Siegel.Tensor` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Transfer.BackingProof` | Schanuel | 1 | for Lean/Mathlib v4.36.0: `Polynomial.IsRoot.map` takes the hom explicitly. |
| `Exponential.Transfer.Sheets` | Schanuel | 1 | for Lean/Mathlib v4.36.0: Polynomial.IsRoot.map now takes the ring hom explicitly |
| `Exponential.Transport.GridApprox` | Schanuel | 4 | for Lean/Mathlib v4.36.0: neighbourhood of a set-builder `∧` set built with `filter_upwards` instead of `inter_mem` (`Set` is a structure). |
| `Exponential.Transport.RelayData` | Schanuel | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Transport.RelayForge` | Schanuel | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Geo.Affine.MarkedProof` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.An.ChowCuts` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.An.ChowExtend` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.An.Hadamard` | four exp. | 2 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Analytic.{Linear,Constructions} (no longer transitive) |
| `Geo.An.IFT` | four exp. | 4 | for Lean/Mathlib v4.36.0: ContDiffAt.hasStrictFDerivAt → hasStrictFDerivAt_fderiv; FiniteDimensional.complete → completeSpace |
| `Geo.An.StalkFlat` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.Analytic.Bump` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Geo.Analytic.Conjugate` | four exp. | 12 | for Lean/Mathlib v4.36.0: qualify `up` as `Conjugate.up` (clash with deprecated `Set.up` under `open Set`) |
| `Geo.Analytic.DbarPDE` | four exp. | 1 | for Lean/Mathlib v4.36.0: contDiff_apply now takes a dependent family (fun _ => ℂ). |
| `Geo.Betti.KunB` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.RingTheory.Flat.Basic (needed for TensorProduct.map_injective_of_flat_flat) |
| `Geo.Betti.Lattice` | four exp. | 24 | for Lean/Mathlib v4.36.0: old `IsLattice` (fg + spanning) is now `IsFullLattice`; split imports; proofs adapted |
| `Geo.Betti.Normal` | four exp. | 1 | for Lean/Mathlib v4.36.0: set `=ᶠ` now yields an `Iff` (drop `Iff.of_eq`) |
| `Geo.Betti.Path` | four exp. | 7 | for Lean/Mathlib v4.36.0: FundamentalGroup is a structure (End), so reach loop equalities via toMul.injective and End.ext |
| `Geo.Betti.ProjectiveProof` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.Betti.Turn` | four exp. | 2 | for Lean/Mathlib v4.36.0: wrap Quotient.sound in FundamentalGroup.fromPath (End is a structure) |
| `Geo.Betti.Zone` | four exp. | 1 | for Lean/Mathlib v4.36.0: vanCx carrier written as a set-builder (`Set` is a structure) |
| `Geo.Betti.ZonePurity` | four exp. | 1 | for Lean/Mathlib v4.36.0: delete a `tauto_set` left over after `simp` (simp now closes the goal) |
| `Geo.Betti.ZoneStd` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Topology.Algebra.Module.Equiv.Prod (for ContinuousLinearEquiv.prodCongr) |
| `Geo.Cx.Actions` | four exp. | 8 | for Lean/Mathlib v4.36.0: `End X` is now a structure; use `.asHom`/`End.of`/`End.ext` |
| `Geo.Deligne.MixedLog` | four exp. | 36 | for Lean/Mathlib v4.36.0: kernel timeouts; outcome_hyper via hyper_nat/Hom.hyper_eval + outcome_congr, outcome via abstract outcome_hyper' and outcome_raw |
| `Geo.Ideal.Decompose` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.Kahler.GlobalDirac` | four exp. | 2 | for Lean/Mathlib v4.36.0: explicit set in ContDiffOn.comp (Set is a structure) |
| `Geo.Kahler.LefFurther` | four exp. | 4 | for Lean/Mathlib v4.36.0: Module.End.mul_apply -> mul_apply_eq_comp; import Mathlib.Tactic.FieldSimp. |
| `Geo.Kahler.LefTriple` | four exp. | 16 | for Lean/Mathlib v4.36.0: qualify the now-protected Module.End.{one,mul}_apply. |
| `Geo.Kahler.Parametrix` | four exp. | 8 | for Lean/Mathlib v4.36.0: mechanical renames (Module.End.*_apply) |
| `Geo.Log.Diff` | four exp. | 5 | for Lean/Mathlib v4.36.0: Set is now a structure, so predicates built from Set.range use membership. |
| `Geo.Log.DiffSh` | four exp. | 2 | for Lean/Mathlib v4.36.0: Set is now a structure, so predicates built from Set.range use membership. |
| `Geo.Log.Hol` | four exp. | 2 | for Lean/Mathlib v4.36.0: Set is now a structure, so the `const` predicate uses membership in Set.range. |
| `Geo.ModSh.Multi` | four exp. | 7 | for Lean/Mathlib v4.36.0: MultilinearMap R → MultilinearMap (RingHom.id R) (semilinear in v4.36), 9 statements |
| `Geo.PD.Tensor` | four exp. | 1 | for Lean/Mathlib v4.36.0: qualify `inv_zpow` as `_root_.inv_zpow` (clash with `Matrix.inv_zpow`) |
| `Geo.Point.ACRange` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Geo.Point.Aff` | four exp. | 2 | for Lean/Mathlib v4.36.0: import FiniteStability for the base-change FiniteType instance; deprecated rename |
| `Geo.Point.ExtGeom` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Geo.Point.Section` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Geo.QC.Defs` | four exp. | 2 | for Lean/Mathlib v4.36.0: explicit subset lemmas where `Set` membership no longer unfolds |
| `Geo.QC.DirectImage` | four exp. | 1 | one proof line in `IsSlice.homeo` (`.trans rfl`) so that con-leche/con-ron, which type a `have` by its value, accept it; statement unchanged. |
| `Geo.QC.Free` | four exp. | 6 | for Lean/Mathlib v4.36.0: named Set.inter_subset_* lemmas instead of anonymous projections on Set-metavariable membership (Set is a structure) |
| `Geo.QC.Push` | four exp. | 4 | for Lean/Mathlib v4.36.0: split a refine and state a set-builder subset explicitly (Set is a structure) |
| `Geo.RET.Propagation` | four exp. | 2 | for Lean/Mathlib v4.36.0: name the set in a `ContinuousOn.mono` subset proof (`Set` is a structure). |
| `Geo.RET.Universal` | four exp. | 2 | for Lean/Mathlib v4.36.0: `FundamentalGroup` is `End`; insert `FundamentalGroup.fromPath` on loops |
| `Geo.Resolution.Border` | four exp. | 1 | for Lean/Mathlib v4.36.0: drop a `tauto` after a `simp` that now closes the goal |
| `Geo.SA.Cut` | four exp. | 3 | for Lean/Mathlib v4.36.0: reproved `mass_insert` (simp no longer splits the filtered sum) |
| `Geo.Simplicial.Components` | four exp. | 4 | for Lean/Mathlib v4.36.0: `Aut X` is now a structure (`Aut.of`, `.asIso`); proofs adjusted |
| `Geo.Simplicial.Shuffle` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Geo.Smooth.PD` | four exp. | 4 | for Lean/Mathlib v4.36.0: Jacobson lemma for Ring.jacobson, strong_induction case name, one import |
| `Geo.Smooth.Regular` | four exp. | 14 | for Lean/Mathlib v4.36.0: added Mathlib imports no longer re-exported; renamed deprecated lemmas |
| `Geo.Smooth.RegularSmooth` | four exp. | 4 | for Lean/Mathlib v4.36.0: import KrullDimension.{Polynomial,Field} explicitly; simp needs ringKrullDim_eq_zero_of_field; local_hom_TFAE -> local_hom_tfae |
| `Geo.Spectral.Basic` | four exp. | 2 | for Lean/Mathlib v4.36.0: import Mathlib.Topology.WithTopology (WithTopology lemmas moved there) |
| `Geo.Theta.Pencil` | four exp. | 1 | for Lean/Mathlib v4.36.0: HasUniqueDiv instance from IsAddTorsionFree in Alg.simple |
| `Groups.Affine.CartierTestMatrix` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.Affine.Descent` | four exp. | 5 | for Lean/Mathlib v4.36.0: name or type the sets fed to `of_isRationalPoint`/`zClosure_mono` (Set is a structure). |
| `Groups.Affine.Fiber` | four exp. | 2 | for Lean/Mathlib v4.36.0: name the fiber set in a `Set.Subsingleton` proof (Set is a structure). |
| `Groups.Affine.Rational` | four exp. | 1 | for Lean/Mathlib v4.36.0: pass the target set of zClosureOver_minimal explicitly (Set is a structure) |
| `Groups.Affine.Units` | four exp. | 1 | for Lean/Mathlib v4.36.0: write `_root_.zpow_neg` (ambiguous with `Matrix.zpow_neg` under `open Matrix`) |
| `Groups.Group.Basic` | four exp. | 2 | for Lean/Mathlib v4.36.0: explicit membership proof where Set is now a structure |
| `Groups.Group.Commutator` | four exp. | 2 | for Lean/Mathlib v4.36.0: name the metavariable set in image_subset_iff (Set is a structure) |
| `Groups.Group.Relations` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.Hodge.BoundsProj` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.Block` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.Entry` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.ISum` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Groups.RSys.Pairing` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.Rational` | four exp. | 2 | for Lean/Mathlib v4.36.0: name the set fed to `of_isRationalPoint` (Set is a structure). |
| `Groups.RSys.Rep` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.TranslationFibers` | four exp. | 2 | for Lean/Mathlib v4.36.0: name metavariable sets (Set is a structure) in projecting lambdas |
| `Groups.RSys.Weights` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Groups.Representation.Basic` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Groups.Representation.CharacterRational` | four exp. | 3 | for Lean/Mathlib v4.36.0: give zClosure_subtype_preimage its set and type the rewrite at Set ↥G |
| `Groups.Root.Descent` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.Structure.SSDiagonal` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.Torus.Split` | four exp. | 3 | for Lean/Mathlib v4.36.0: Subgroup.FG via fg_iff, IsMulTorsionFree Commute binder, explicit HasUniqueDiv for free_characters |
| `Groups.Velocity.Weight` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `Lefschetz.IntegralBasis` | four exp. | 2 | for Lean/Mathlib v4.36.0: old `IsLattice` instance is now `IsFullLattice` (built via `IsLattice.of_fg`) |
| `Lefschetz.MoveFlow` | four exp. | 1 | for Lean/Mathlib v4.36.0: `IsInducing.subtypeVal` (now `Set`-only) → `IsEmbedding.subtypeVal.isInducing` for a `Subtype`. |
| `MatrixApprox.Basic` | four exp. | 1 | for Lean/Mathlib v4.36.0: `Matrix.one_apply` is now protected, so qualify it |
| `MatrixApprox.Coords` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MatrixApprox.DFT` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MatrixApprox.Factor` | four exp. | 10 | for Lean/Mathlib v4.36.0: Matrix.*_apply lemmas are protected, use qualified names |
| `MatrixApprox.PiKronecker` | four exp. | 6 | for Lean/Mathlib v4.36.0: MultilinearMap now takes a ring hom (R -> RingHom.id R); RingHom.id_apply in map_update_smul' proofs. |
| `MatrixApprox.Route` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MatrixApprox.Tensor` | four exp. | 1 | for Lean/Mathlib v4.36.0: MultilinearMap K → MultilinearMap (RingHom.id K) (MultilinearMap is semilinear now) |
| `MixedTate.AV.AV` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.LinearAlgebra.FreeModule.PID for the Module.Free instance (no longer transitive) |
| `MixedTate.AV.Basic` | four exp. | 11 | for Lean/Mathlib v4.36.0: endRing built directly on `G ⟶ G` (CategoryTheory.End is now a structure) |
| `MixedTate.AV.Compare` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.AV.CoverageGroupObj` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp (group structure on Hom, GrpObj.comp_div) |
| `MixedTate.AV.RAbelian` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `MixedTate.AV.XBetti` | four exp. | 2 | for Lean/Mathlib v4.36.0: loop-class equality in `fundamentalLog.left_inv` goes through `FundamentalGroup.fromPath` |
| `MixedTate.Actor.Proof` | four exp. | 1 | for Lean/Mathlib v4.36.0: `FundamentalGroup` is `End` (a structure); feed a loop as `FundamentalGroup.fromPath p` |
| `MixedTate.Actor.Reflection` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Actor.Series` | four exp. | 5 | for Lean/Mathlib v4.36.0: qualified ambiguous `one_apply` as `Series.one_apply` (5 sites). |
| `MixedTate.Actor.Transfer` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Series.*_apply) |
| `MixedTate.Andre.Cup` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (MultilinearMap K -> MultilinearMap (RingHom.id K)); RingHom.id_apply in a simp set |
| `MixedTate.Andre.Operations` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `MixedTate.BG.Ordered` | four exp. | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `MixedTate.DAK.Lines` | four exp. | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.DAK.Splitting` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `MixedTate.DAK.Words` | four exp. | 4 | for Lean/Mathlib v4.36.0: CategoryTheory.End is a structure; SingleObj.toEnd elements passed as morphisms take .asHom (statements of write_one, vec_one). |
| `MixedTate.EDS.Descend` | four exp. | 3 | for Lean/Mathlib v4.36.0: HasUniqueDiv instance from IsAddTorsionFree, strong induction case name |
| `MixedTate.EDS.Ly` | four exp. | 2 | for Lean/Mathlib v4.36.0: nsmul_right_injective via IsAddTorsionFree.hasUniqueDiv, Nat.strong_induction_on case name. |
| `MixedTate.EDS.Regularize` | four exp. | 1 | for Lean/Mathlib v4.36.0: IsAddTorsionFree.of_isTorsionFree now yields HasUniqueDiv; the local instance is restated accordingly. |
| `MixedTate.EDS.Tensor` | four exp. | 11 | for Lean/Mathlib v4.36.0: FreeMonoid and MonoidAlgebra are structures now; equiv goes through FreeMonoid.toListEquiv, proofs adapted |
| `MixedTate.Elliptic.EllipticAlgebra` | four exp. | 9 | for Lean/Mathlib v4.36.0: Nat.strong_induction_on case name, Connected import, private eval_map_add for a map_add typeclass timeout. |
| `MixedTate.Elliptic.Family` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Calculus.Deriv.Prod (HasDerivAt.prodMk). |
| `MixedTate.Elliptic.MCurveTaylor` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.Elliptic.QuasiMatrices` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Elliptic.Quasis` | four exp. | 2 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Normed.Module.Connected explicitly; Matrix.mul_apply (protected) |
| `MixedTate.Elliptic.Theta` | four exp. | 3 | for Lean/Mathlib v4.36.0: explicit `HasDerivAt.prodMk` (+ import Deriv.Prod), `dslope_fslope` rename |
| `MixedTate.Elliptic.Unif` | four exp. | 5 | for Lean/Mathlib v4.36.0: explicit `HasDerivAt.prodMk` (+ import Deriv.Prod) |
| `MixedTate.Hoffman.Independence` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.Hoffman.Lyndon` | four exp. | 3 | for Lean/Mathlib v4.36.0: bridge the HWords subtype to the set coercion in card_hwords (Set is a structure); Nat.strong_induction_on case h → ind |
| `MixedTate.Hoffman.PolylogDeriv` | four exp. | 3 | for Lean/Mathlib v4.36.0: explicit set in `inv₀`, import UniformLimitsDeriv |
| `MixedTate.Hoffman.Spanning` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.Interpolation.Arithmetic` | four exp. | 1 | for Lean/Mathlib v4.36.0: explicit arguments to Finset.prod_apply in NonzeroRows.prod |
| `MixedTate.Interpolation.Residues` | four exp. | 1 | for Lean/Mathlib v4.36.0: `Nat.strong_induction_on` case `\| h` → `\| ind` |
| `MixedTate.Interpolation.Sampling` | four exp. | 8 | for Lean/Mathlib v4.36.0: explicit Finset.prod_apply arguments; explicit set in a Finite instance proof |
| `MixedTate.Interpolation.Transfer` | four exp. | 3 | for Lean/Mathlib v4.36.0: split an inter_mem on a set-builder into filter_upwards |
| `MixedTate.Jets.BorelHartogs` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `MixedTate.Jets.DatumCentral` | four exp. | 1 | for Lean/Mathlib v4.36.0: map_commutator_eq takes the group implicitly now. |
| `MixedTate.Jets.FlagsTaylor` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Jets.JetTaylor` | four exp. | 1 | for Lean/Mathlib v4.36.0: MultilinearMap ℂ → MultilinearMap (RingHom.id ℂ) (now semilinear) in diag_poly. |
| `MixedTate.Jets.JointBlocks` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Jets.LevelDatumProof` | four exp. | 4 | for Lean/Mathlib v4.36.0: Subgroup.mem_centralizer_singleton_iff now states Commute; unfold it around the rewrites |
| `MixedTate.Jets.PulseEngine` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (MultilinearMap K -> MultilinearMap (RingHom.id K)) |
| `MixedTate.Jets.PulseSamples` | four exp. | 1 | for Lean/Mathlib v4.36.0: Polynomial.algebraOfAlgebra -> AddMonoidAlgebra.algebra |
| `MixedTate.Jets.PulseVariation` | four exp. | 2 | for Lean/Mathlib v4.36.0: Nat.strong_induction_on case name, ContinuousLinearMap.apply argument name. |
| `MixedTate.Jets.ThetaAtlas` | four exp. | 1 | for Lean/Mathlib v4.36.0: name the compact set explicitly in `proper` (Set is a structure). |
| `MixedTate.Joint.KummerBasic` | four exp. | 9 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.KTheory.BorelInvariants` | four exp. | 3 | for Lean/Mathlib v4.36.0: import Analysis.Analytic.{Linear,Constructions}; expand Bool sum in grow_true_cell |
| `MixedTate.KTheory.BorelMoment` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.KTheory.BorelPartition` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Topology.Semicontinuity.Hemicontinuity |
| `MixedTate.KTheory.BorelShortest` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.KTheory.ConstructionDoubling` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.KTheory.ConstructionMonoid` | four exp. | 2 | for Lean/Mathlib v4.36.0: `Subgroup.FG` is now `IsMulFG`; build it with `Subgroup.fg_iff` |
| `MixedTate.KTheory.RingsFields` | four exp. | 2 | for Lean/Mathlib v4.36.0: CategoryTheory.End is a structure; SingleObj.toEnd elements passed as morphisms take .asHom |
| `MixedTate.KTheory.RingsModel` | four exp. | 4 | for Lean/Mathlib v4.36.0: CategoryTheory.End is a structure; SingleObj.toEnd elements passed as morphisms take .asHom |
| `MixedTate.KTheory.RingsPencil` | four exp. | 3 | for Lean/Mathlib v4.36.0: two `simp` calls on `Presented.map` carriers replaced by explicit `rw` chains |
| `MixedTate.KTheory.RingsProjective` | four exp. | 14 | for Lean/Mathlib v4.36.0: `Aut` is a structure (`.asIso`/`Aut.of`/`Aut.ext`) in automorphism defs and lemmas |
| `MixedTate.KTheory.RingsRegular` | four exp. | 6 | for Lean/Mathlib v4.36.0: rebuilt ShortExact by hand (ModuleCat.shortComplex_shortExact gone), added imports. |
| `MixedTate.KTheory.RingsTrace` | four exp. | 9 | for Lean/Mathlib v4.36.0: `Aut X` is now a structure; `.hom` → `.asIso.hom` in proofs, `.asHom` on `SingleObj.toEnd` (private `prism_mulNat`, `prism_tr_line`) |
| `MixedTate.KTheory.StableExtension` | four exp. | 21 | for Lean/Mathlib v4.36.0: `Aut X` is now a structure (`Aut.of`, `.asIso`); `.hom` → `.asIso.hom` in proofs and in `st_hom`/`actSum_hom` |
| `MixedTate.KTheory.StableStatement` | four exp. | 2 | for Lean/Mathlib v4.36.0: `Aut` is a structure (`.asIso`/`Aut.of`) in `iso_block` and `act` |
| `MixedTate.MT.EvaluationProof` | four exp. | 1 | for Lean/Mathlib v4.36.0: supply the Module.IsTorsionFree K qbar instance by hand (search timed out) |
| `MixedTate.MT.Ink` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `MixedTate.MT.Pane` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `MixedTate.MT.Score` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.Modular.Detection` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Modular.Exclusion` | four exp. | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `MixedTate.Modular.Galois` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Modular.Hecke` | four exp. | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `MixedTate.Modular.Integral` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Modular.Pairing` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Modular.SegreLocus` | four exp. | 1 | for Lean/Mathlib v4.36.0: `PartialOrder.ofSetLike _ _` -> `.ofSetLike _` (one explicit argument now) |
| `MixedTate.Modular.Slash` | four exp. | 2 | for Lean/Mathlib v4.36.0: added NormTrace import; `_root_.zpow_neg_one` (clash with `Matrix.zpow_neg_one`) |
| `MixedTate.Obstruction.EngineBook` | four exp. | 5 | for Lean/Mathlib v4.36.0: in `trim_tensor`, pass the classical DecidablePred instance to `Fintype.prod_boole` explicitly |
| `MixedTate.Obstruction.LiftProof` | four exp. | 2 | for Lean/Mathlib v4.36.0: give the spanning set explicitly where projecting lambdas met a metavariable set |
| `MixedTate.PathSpan.Continuation` | four exp. | 1 | for Lean/Mathlib v4.36.0: unfold Pi.star_apply before rewriting in Model.continuous |
| `MixedTate.Plane.Motion` | four exp. | 8 | for Lean/Mathlib v4.36.0: deprecated root `derivedSeries*` aliases → `Subgroup.derivedSeries*` (simp no longer sees through them) |
| `MixedTate.Plane.Theory` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Subgroup.derivedSeries) |
| `MixedTate.Rankin.Domain` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `MixedTate.TMatrix.Align` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.TMatrix.Solvable` | four exp. | 4 | for Lean/Mathlib v4.36.0: derivedSeries(_succ) -> Subgroup.derivedSeries(_succ). |
| `MixedTate.Twists.Plane` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Mobile.Algebra` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Mobile.Polynomial` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Aut.BridgeForms` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `Modularity.Aut.GAd` | four exp. | 5 | for Lean/Mathlib v4.36.0: `_root_.` on zpow names that clash under `open Matrix`; `Padic.norm_int_le_one` for the ℤ_[p] norm bound |
| `Modularity.Aut.GDecomp` | four exp. | 6 | for Lean/Mathlib v4.36.0: qualify protected `Matrix.mul_apply` in simp lists. |
| `Modularity.Aut.GFinite` | four exp. | 4 | for Lean/Mathlib v4.36.0: `_root_.`/`GLAd.` on names clashing under `open Matrix`; `Padic.norm_int_le_one` replaces the ℤ_[p] `.property` norm bound |
| `Modularity.Aut.GLocal` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Aut.GReduction` | four exp. | 2 | for Lean/Mathlib v4.36.0: qualified protected Matrix.mul_apply and GLAd.det_apply (clashes under open Matrix). |
| `Modularity.Aut.GUnits` | four exp. | 4 | for Lean/Mathlib v4.36.0: `_root_.` on zpow lemmas clashing with `Matrix.*` under `open Matrix`; `norm_nat` via `Padic.norm_int_le_one` |
| `Modularity.Aut.JLExpand` | four exp. | 5 | for Lean/Mathlib v4.36.0: bare Module.End mul_apply -> mul_apply_eq_comp; ℤ_[p] .property norm bound -> Padic.norm_int_le_one |
| `Modularity.Aut.JLLefschetz` | four exp. | 4 | for Lean/Mathlib v4.36.0: set `=ᶠ` is now an Iff; `change … = …`/`propext` → `change … ↔ …` |
| `Modularity.Aut.JLQuatBase` | four exp. | 1 | for Lean/Mathlib v4.36.0: Subgroup.Normal.conj_mem takes its instance implicitly |
| `Modularity.Aut.JLQuatCH` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Aut.LocalFourier` | four exp. | 1 | for Lean/Mathlib v4.36.0: PadicInt.mem_subring_iff before building ℤ_[q] elements |
| `Modularity.Aut.LocalJacquet` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Modularity.Base` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Modularity.CNL.Basic` | four exp. | 3 | for Lean/Mathlib v4.36.0: added imports for instances that no longer arrive transitively |
| `Modularity.CNL.Binary` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.LinearAlgebra.TensorProduct.Prod (TensorProduct.prodLeft) |
| `Modularity.CNL.ReducedBaseChange` | four exp. | 1 | for Lean/Mathlib v4.36.0: bridge Ideal.jacobson ⊥ to Ring.jacobson |
| `Modularity.CNL.Tangent` | four exp. | 1 | for Lean/Mathlib v4.36.0: added missing import Mathlib.RingTheory.HopkinsLevitzki |
| `Modularity.CNL.Trdeg` | four exp. | 1 | for Lean/Mathlib v4.36.0: Subfield.closure_induction named argument p renamed to motive. |
| `Modularity.Classicality.CriterionFinite` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Algebra.Polynomial.Derivation for derivative' |
| `Modularity.Classicality.CriterionRelation` | four exp. | 1 | for Lean/Mathlib v4.36.0: `coeff_monomial` now gives `Finsupp.single`; add `Finsupp.single_apply` to a `simpa` |
| `Modularity.Classicality.RecognizeCriterion` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Def.LocalFinish` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `Modularity.Def.LocalUpper` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (PadicInt.mem_subring_iff, h->ind) |
| `Modularity.Def.SelmerConstraint` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Modularity.Def.SelmerRay` | four exp. | 1 | for Lean/Mathlib v4.36.0: deprecated padicValNat.eq_zero_of_not_dvd -> Nat.padicValNat_def + multiplicity_eq_zero_of_not_dvd |
| `Modularity.Def.SieveInvolutions` | four exp. | 1 | for Lean/Mathlib v4.36.0: Subgroup.card_dvd_of_surjective takes the hom implicitly |
| `Modularity.Def.SieveLinearGroup` | four exp. | 2 | for Lean/Mathlib v4.36.0: card_dvd_of_surjective takes the hom implicitly; _root_.zpow_mul under open Matrix |
| `Modularity.Def.SieveUpgrade` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Modularity.Def.Tangent` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Def.WildBound` | four exp. | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Def.WildClassification` | four exp. | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Def.WildGeneric` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Descent.Jacquet` | four exp. | 4 | for Lean/Mathlib v4.36.0: `Subtype s` on a `Set` → `↥s` (Set is a structure) |
| `Modularity.Descent.Local` | four exp. | 2 | for Lean/Mathlib v4.36.0: qualify Matrix.mul_apply and _root_.zpow_add_one under open Matrix |
| `Modularity.EC.Divisor` | four exp. | 1 | for Lean/Mathlib v4.36.0: import OrderOfVanishing.DVR (module split) |
| `Modularity.EC.FiberwiseFlat` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Modularity.EC.LiftNil` | four exp. | 2 | for Lean/Mathlib v4.36.0: nsmul_right_injective via IsAddTorsionFree.hasUniqueDiv |
| `Modularity.EC.MapFiber` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Modularity.EC.Multiplication` | four exp. | 1 | for Lean/Mathlib v4.36.0: IsAddTorsionFree constructor now takes an AddCommute argument |
| `Modularity.EC.StalkTest` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Modularity.EC.TateEquation` | four exp. | 4 | for Lean/Mathlib v4.36.0: locally erase RingHomClass.toLinearMapClassNNRat (typeclass timeout on Module ℚ≥0 of a subalgebra) |
| `Modularity.EC.TateRing` | four exp. | 2 | for Lean/Mathlib v4.36.0: raised synthInstance.maxHeartbeats on two theorems (typeclass timeout on Module ℚ≥0 (D n)) |
| `Modularity.Euler` | four exp. | 2 | for Lean/Mathlib v4.36.0: protected ArithmeticFunction.mul_apply qualified; strong_induction_on case h → ind. |
| `Modularity.GalEC.Unram` | four exp. | 1 | for Lean/Mathlib v4.36.0: rewrite PadicInt.mem_subring_iff before a norm bound when building a ℤ_[q] element |
| `Modularity.Galois.AbsIrr` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Galois.Anti` | four exp. | 7 | for Lean/Mathlib v4.36.0: explicit pow coercion step in exists_smallAt (whnf timeout), PadicInt.mem_subring_iff, finrank_eq_one_iff_of_ne_zero |
| `Modularity.Galois.UnitParam` | four exp. | 1 | for Lean/Mathlib v4.36.0: PadicInt.mem_subring_iff before norm rewrites on ℤ_[p] subtype proofs |
| `Modularity.LLC.BOrdinary` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.LLC.CCusps` | four exp. | 3 | for Lean/Mathlib v4.36.0: `closure_mono` with a projecting lambda split so the set is known first |
| `Modularity.LLC.CDomLocal` | four exp. | 3 | for Lean/Mathlib v4.36.0: protected `Matrix.mul_apply` written in full (3 sites). |
| `Modularity.LLC.CExtension` | four exp. | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `Modularity.LLC.CMoveExtension` | four exp. | 3 | for Lean/Mathlib v4.36.0: state the subset passed to `Set.Countable.mono` in `good` (Set is a structure). |
| `Modularity.LLC.CPoints` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Topology.Algebra.Module.Cardinality (for `Set.Countable.dense_compl`) |
| `Modularity.LLC.CScaled` | four exp. | 2 | for Lean/Mathlib v4.36.0: cofinite set via eventually_cofinite; ext now reaches ℤ_[q] coercions (PadicInt.ext is @[ext]) |
| `Modularity.LLC.DPairCX` | four exp. | 0 | for Lean/Mathlib v4.36.0: drop one `ext` after `convert!` (it now does set extensionality itself) |
| `Modularity.LLC.ELines` | four exp. | 4 | for Lean/Mathlib v4.36.0: typed Set.Nonempty witness (Set is a structure) |
| `Modularity.LLC.ESpecialize` | four exp. | 2 | for Lean/Mathlib v4.36.0: first_away unfolds T with `show` instead of rw [Set.mem_ofPred_eq] (Set membership drift) |
| `Modularity.LLC.LgDiscrete` | four exp. | 2 | for Lean/Mathlib v4.36.0: qualify zpow_add and zpow_neg_one as _root_ (ambiguous with Matrix.*) |
| `Modularity.LLC.LgPrincipal` | four exp. | 4 | for Lean/Mathlib v4.36.0: _root_ prefixes for zpow lemmas that clash with Matrix.* |
| `Modularity.Lower.Generators` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Modularity.MatrixCentralizer` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Pat.BettiDivided` | four exp. | 1 | for Lean/Mathlib v4.36.0: AddMonoidAlgebra.coeff dot notation for polynomial coefficients |
| `Modularity.Pat.BettiUpper` | four exp. | 1 | for Lean/Mathlib v4.36.0: ℤ_[p] membership via Padic.norm_int_le_one |
| `Modularity.Pat.PulseSpot` | four exp. | 1 | for Lean/Mathlib v4.36.0: protected `Polynomial.coeff_one_zero` qualified |
| `Modularity.Seed.Mild` | four exp. | 1 | for Lean/Mathlib v4.36.0: drop explicit instance argument of Subgroup.Normal.conj_mem. |
| `Modularity.Switch.Descent` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Modularity.Switch.Off` | four exp. | 10 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Volume.Coeff` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Modularity.Volume.Det` | four exp. | 2 | for Lean/Mathlib v4.36.0: strong-induction case `h` → `ind`; `pow_padicValNat_dvd` → `pow_multiplicity_dvd` (`padicValInt` now unfolds to `multiplicity`) |
| `MumfordTate.B.Epsilon` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.DetectorEcho` | four exp. | 1 | for Lean/Mathlib v4.36.0: removed a trailing `tauto` that v4.36 `simp` makes redundant |
| `MumfordTate.CForms.DetectorReduction` | four exp. | 1 | for Lean/Mathlib v4.36.0: PadicInt.mem_subring_iff before norm rewrite |
| `MumfordTate.CForms.Eichler` | four exp. | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `MumfordTate.CForms.EichlerFourier` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MumfordTate.CForms.EichlerTransport` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MumfordTate.CForms.GroupGalois` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.GroupJoint` | four exp. | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.GroupLie` | four exp. | 9 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.GroupVelocity` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.Trace` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.D.Proof` | four exp. | 0 | for Lean/Mathlib v4.36.0: drop an `ext` after `convert` (convert now does set extensionality) |
| `MumfordTate.E.OrbitTheorem` | four exp. | 3 | for Lean/Mathlib v4.36.0: `_root_.one_div_pow` and `Duality.vec` to avoid clashes with new `Matrix.*` names under `open Matrix` |
| `MumfordTate.Example.Shape` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.F.SensorProof` | four exp. | 2 | for Lean/Mathlib v4.36.0: `_root_.` on `zpow_*` lemmas that clash with `Matrix.zpow_*` under `open Matrix` |
| `MumfordTate.F.Spectral` | four exp. | 1 | for Lean/Mathlib v4.36.0: Polynomial.coeff_smul (now protected, deprecated) -> AddMonoidAlgebra.coeff_smul_apply |
| `MumfordTate.G.CrPure` | four exp. | 4 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `MumfordTate.G.Torsor` | four exp. | 2 | for Lean/Mathlib v4.36.0: rewrite membership in connectedComponentIn_torsor via `show` (Set is a structure) |
| `MumfordTate.J.Common` | four exp. | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Normal.conj_mem instance argument); topology imports for CompactSpace (GL n R) |
| `MumfordTate.J.DepthBasic` | four exp. | 2 | for Lean/Mathlib v4.36.0: qualify `_root_.zpow_neg` (clash with `Matrix.zpow_neg`); unfold `PadicInt.mem_subring_iff`. |
| `MumfordTate.KZ.Jacobian` | Schanuel | 2 | for Lean/Mathlib v4.36.0: contDiff_apply now takes a family (fun _ => K). |
| `MumfordTate.L.ChartsAPI` | four exp. | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.L.Pert` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.L.SlotProof` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.L.Split` | four exp. | 8 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.L.StretchInterlace` | four exp. | 2 | for Lean/Mathlib v4.36.0: drop coeff_add already done by dsimp; Matrix.one_apply qualified |
| `MumfordTate.L.StretchProof` | four exp. | 10 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `MumfordTate.L.TapeAlgebra` | four exp. | 2 | for Lean/Mathlib v4.36.0: coeff_monomial now yields Finsupp.single; add Finsupp.single_apply to a simp set |
| `MumfordTate.L.WholeProof` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.M.CuspSeries` | four exp. | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `MumfordTate.M.MarkLineTrace` | four exp. | 2 | for Lean/Mathlib v4.36.0: import the UFD/integrally-closed instances for MvPolynomial explicitly |
| `MumfordTate.M.MonoFrame` | four exp. | 1 | for Lean/Mathlib v4.36.0: pass the source set to `subMap` explicitly in `Slice.point` (Set is a structure). |
| `MumfordTate.Refine.AllPull` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `MumfordTate.Refine.Cover` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MumfordTate.Refine.Free` | four exp. | 3 | for Lean/Mathlib v4.36.0: renamed coeff_of to coeff_of' (Mathlib now has coeff_of with the condition flipped) |
| `MumfordTate.Refine.Narrow` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `MumfordTate.Refine.Sign` | four exp. | 5 | for Lean/Mathlib v4.36.0: bridge DecidableEq instance mismatch on subtypes (LinearOrder vs Subtype) in erase_lower and δ_lower |
| `PadicLogarithms.Log.Exp` | four exp. | 3 | for Lean/Mathlib v4.36.0: padicValNat Legendre lemmas -> multiplicity versions via Nat.padicValNat_def |
| `PadicLogarithms.Log.Series` | four exp. | 3 | for Lean/Mathlib v4.36.0: padicValNat lemmas restated via multiplicity (Nat.padicValNat_def, pow_padicValNat_dvd → pow_multiplicity_dvd) |
| `PadicLogarithms.Obs.Balance` | four exp. | 3 | for Lean/Mathlib v4.36.0: bridge Ideal.absNorm and Nat.card with Ideal.absNorm_eq_natCard |
| `PadicLogarithms.Torus.Binom` | four exp. | 2 | for Lean/Mathlib v4.36.0: strong-induction case name, `Polynomial.coeff` to field notation. |
| `PadicLogarithms.Torus.Flow` | four exp. | 4 | for Lean/Mathlib v4.36.0: `Polynomial.coeff` to field notation, coeff_pref proof, import CharZero.Infinite. |
| `PadicLogarithms.Torus.Moves` | four exp. | 1 | for Lean/Mathlib v4.36.0: _root_.-qualified names clashing with Matrix (open Matrix) |
| `PeriodRelations.KugaSato.Siegel` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices (SL2Z_generators) |
| `PeriodRelations.Score.Volume` | Schanuel | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `PeriodRelations.Specialization.Polydisc.Bounds` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.RingTheory.Polynomial.UniqueFactorization (UFD instance on MvPolynomial) |
| `PeriodRelations.Specialization.Polydisc.Slice` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Schanuel.CAT.Glue` | Schanuel | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Schanuel.ComplexGL.Basic` | Schanuel | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.ComplexGL.Fourier` | Schanuel | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.ComplexGL.Transvection` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Cube.Geodesic` | Schanuel | 1 | for Lean/Mathlib v4.36.0: IsInducing.subtypeVal on a subtype -> IsEmbedding.subtypeVal.isInducing |
| `Schanuel.Cylinder.Veronese` | Schanuel | 0 | for Lean/Mathlib v4.36.0: removed a trailing `rfl` that `rw` now makes redundant. |
| `Schanuel.DiskReturn.Energy` | Schanuel | 1 | for Lean/Mathlib v4.36.0: inter_subset_left on a set-builder sep -> Set.sep_subset _ _ |
| `Schanuel.DiskReturn.Stopping` | Schanuel | 4 | for Lean/Mathlib v4.36.0: set-builder subset proofs use sep_subset (Set is a structure) |
| `Schanuel.EllipticReturn.HalfPeriod` | Schanuel | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Schanuel.EllipticReturn.Lifting` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Convex.Contractible (no longer transitive) |
| `Schanuel.EllipticTwist.Approximation` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.EllipticTwist.Kronecker` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices for SL2Z_generators |
| `Schanuel.EllipticTwist.ThetaNorm` | Schanuel | 6 | for Lean/Mathlib v4.36.0: protected Matrix.mul_apply qualified; AbsMax import added. |
| `Schanuel.ExteriorCost.Logistic` | Schanuel | 2 | for Lean/Mathlib v4.36.0: import Mathlib.MeasureTheory.Constructions.HaarToSphere and Mathlib.Analysis.SpecialFunctions.Sqrt (no longer transitive) |
| `Schanuel.ExteriorCost.Sphere` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Analytic.Uniqueness (no longer transitive) |
| `Schanuel.GHZ.EndpointControl` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.GHZ.Pairs` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.GHZ.Panels` | Schanuel | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.GHZ.Series` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.GHZ.SwitchBound` | Schanuel | 2 | for Lean/Mathlib v4.36.0: positivity on a let-bound exponent replaced by inv_nonneg |
| `Schanuel.GHZ.Walsh` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Holonomy.Comparison` | Schanuel | 12 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure); loops go through toPath/fromPath |
| `Schanuel.Holonomy.Differential` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Holonomy.Galois` | Schanuel | 3 | for Lean/Mathlib v4.36.0: loops fed to ProPath.of take .toPath (3 statements: amid_of, proBet_of, amid_unit) |
| `Schanuel.Holonomy.GaloisMoment` | Schanuel | 8 | for Lean/Mathlib v4.36.0: loops (FundamentalGroup, now End) fed to ProPath.of take .toPath (statements wind₂_of, profiniteTensor_of) |
| `Schanuel.Holonomy.Moment` | Schanuel | 11 | for Lean/Mathlib v4.36.0: Loop (an End) vs path: .toPath/FundamentalGroup.fromPath inserted (statements logPath_loop, wind_wordPath); Matrix.mul_apply qualified |
| `Schanuel.Holonomy.PathSpace` | Schanuel | 5 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure); use toPath/fromPath for loops |
| `Schanuel.Holonomy.Rigidity` | Schanuel | 19 | for Lean/Mathlib v4.36.0: Loop (an End) fed to hol takes .toPath (statements R_switch, L, S, L_empty, S_empty, span_hol); one/inv of loops via rfl toPath lemmas |
| `Schanuel.Interpolation.Estimate` | Schanuel | 2 | for Lean/Mathlib v4.36.0: name the target set in two ContinuousOn.comp calls (Set is a structure). |
| `Schanuel.Interpolation.Veronese` | Schanuel | 1 | for Lean/Mathlib v4.36.0: added import Mathlib.Analysis.Matrix.Normed (Matrix.Norms.Operator scope). |
| `Schanuel.JetBound.Rank` | Schanuel | 1 | for Lean/Mathlib v4.36.0: deprecated Derivation.coeFnAddMonoidHom_apply → FunLike.coeAddMonoidHom_apply. |
| `Schanuel.Leakage.Composition` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Leakage.ExceptionalRows` | Schanuel | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Schanuel.Leakage.Jets` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Leakage.Meromorphic` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Leakage.Radial` | Schanuel | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Leakage.Shear` | Schanuel | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Meromorphic.HeightClosure` | Schanuel | 1 | for Lean/Mathlib v4.36.0: Polynomial.IsRoot.map now takes the ring hom explicitly. |
| `Schanuel.ModeTests.Coordinates` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.ModeTests.HeightBounds` | Schanuel | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.ModeTests.RowTests` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.ModeTests.Traces` | Schanuel | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.MovingFlags.Disc` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Analytic.Constructions (analyticOnNhd_const). |
| `Schanuel.Orbit.Lehmer` | Schanuel | 1 | for Lean/Mathlib v4.36.0: Polynomial.IsRoot.map takes the ring hom explicitly. |
| `Schanuel.Osculation.IntegralDiagram` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.PathProfiles.Density` | Schanuel | 1 | for Lean/Mathlib v4.36.0: Matrix.mul_apply (protected) |
| `Schanuel.PathTransport.Itinerary` | Schanuel | 1 | for Lean/Mathlib v4.36.0: path family generalised as loops via FundamentalGroup.fromPath (posMany_eq now states it so) |
| `Schanuel.PathTransport.Permutations` | Schanuel | 1 | for Lean/Mathlib v4.36.0: `ext` on a matrix over ℤ_[2] capped with Matrix.ext (new PadicInt.ext) |
| `Schanuel.Places.HeightBound` | Schanuel | 2 | for Lean/Mathlib v4.36.0: `Polynomial.IsRoot.map` takes the hom explicitly; `finite_range_coeff` → `Finsupp.finite_range`. |
| `Schanuel.PolynomialGap.Branch` | Schanuel | 1 | for Lean/Mathlib v4.36.0: simp with eval₂_eq_sum/sum_def instead of the unexposed defs eval₂/Polynomial.sum. |
| `Schanuel.Presentation.ColumnCost` | Schanuel | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Presentation.DirectSum` | Schanuel | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Presentation.Holomorphic` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Convex.Deriv for ConvexOn.slope_mono |
| `Schanuel.Reduction` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Schanuel.Specialization.Blocks` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Specialization.Triangular` | Schanuel | 3 | for Lean/Mathlib v4.36.0: local norm topology on matrices in `analytic_fac` so `compL` finds IsNormableSpace |
| `Schanuel.TensorHeight.Boundary` | Schanuel | 6 | for Lean/Mathlib v4.36.0: split an inter_mem on a set-builder with ∧ into typed haves + filter_upwards |
| `Schanuel.TensorHeight.FiniteGeneration` | Schanuel | 1 | for Lean/Mathlib v4.36.0: destructure Submonoid.FG via Submonoid.isMulFG_iff |
| `Schanuel.TensorHeight.Weights` | Schanuel | 2 | for Lean/Mathlib v4.36.0: Submonoid.FG is now IsMulFG; build/destructure it via Submonoid.fg_iff / Submonoid.isMulFG_iff |
| `Schanuel.TensorPrice.Basic` | Schanuel | 1 | for Lean/Mathlib v4.36.0: IsInducing.subtypeVal -> IsEmbedding.subtypeVal.isInducing |
| `Schanuel.TensorPrice.Tensor` | Schanuel | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Schanuel.ThermalPrice.Envelope` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Algebra.Order.Group.Pointwise.Bounds (IsGLB.add) |
| `Schanuel.ThermalPrice.Operator` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Schanuel.Winding.Basic` | Schanuel | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Winding.Basis` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Winding.Error` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Winding.Local` | Schanuel | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Winding.Triangle` | Schanuel | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Window.Coordinates` | Schanuel | 11 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Window.DFT` | Schanuel | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Schanuel.Window.Translation` | Schanuel | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Shared.AGL.Tile` | four exp. | 4 | for Lean/Mathlib v4.36.0: qualified protected Matrix.mul_apply; Rare.mono via Nat.card_le_card_of_injective |
| `Shared.AffineDimension` | four exp. | 3 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Shared.AnalyticSard` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Shared.Batcher` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Shared.CohenMacaulay` | four exp. | 6 | for Lean/Mathlib v4.36.0: explicit imports, renamed induction case, Jacobson-form updates |
| `Shared.Compound` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Shared.Grid.Disk` | four exp. | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Shared.IsPoly` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Analytic.Linear |
| `Shared.Matrix.BlockUnitriangular` | four exp. | 17 | for Lean/Mathlib v4.36.0: qualify protected Matrix.*_apply lemmas (one, mul, zero, add, smul, sub, neg). |
| `Shared.Matrix.Exp` | Schanuel | 3 | for Lean/Mathlib v4.36.0: added imports (Matrix.Normed for the Matrix.Norms.Operator scope, Analytic.Linear, Calculus.Deriv.Comp). |
| `Shared.Matrix.UnitriangularGrowth` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Shared.ProdSwap` | four exp. | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Shared.SL2` | Schanuel | 7 | for Lean/Mathlib v4.36.0: IsInducing.subtypeVal -> IsEmbedding.subtypeVal.isInducing; `change` to entries before simp |
| `Shared.SchemeFrobenius` | four exp. | 1 | for Lean/Mathlib v4.36.0: wrap the right side of frobenius_pow in End.of (End is a structure now) |
| `Shared.Serre` | four exp. | 1 | for Lean/Mathlib v4.36.0: import Mathlib.RingTheory.KrullDimension.Field |
| `Shared.SpecCycle` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Shared.SpectralBooks.Kernel` | four exp. | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `Shared.SpectralBooks.Rigidity` | four exp. | 5 | for Lean/Mathlib v4.36.0: name the product set in crossingBound_closure_convexHull (Set is a structure) |
| `Shared.TaylorSeries` | four exp. | 1 | for Lean/Mathlib v4.36.0: renamed the case `h` to `ind` in a `Nat.strong_induction_on` induction. |
| `Shared.TensorPoly` | Schanuel | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.SpecialFunctions.Complex.Analytic (for AnalyticAt.log) |
| `Shared.TupleDiagram` | four exp. | 1 | for Lean/Mathlib v4.36.0: mark `options` noncomputable (it uses the noncomputable `fiber`) |
| `Shared.UnramExt` | four exp. | 2 | for Lean/Mathlib v4.36.0: import Ideal.IdempotentFG; Ring.mem_jacobson_iff via Ideal.jacobson_bot |
| `Shared.Wave` | four exp. | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Tensor.Diagonal.HostCargo` | four exp. | 2 | for Lean/Mathlib v4.36.0: explicit Mathlib imports (Finset.Max, Order.Prod.Lex.Basic) |
| `Tensor.Dual.Multiplicity` | four exp. | 3 | for Lean/Mathlib v4.36.0: name the metavariable set at two projecting lambdas (Set is a structure) |
| `Tensor.Flat.Laws` | Schanuel | 4 | for Lean/Mathlib v4.36.0: the cheapSpan generating set passed explicitly to SpanLaw/span_le_symmetricSpace (Set is a structure) |
| `Tensor.Robust.Twirl` | four exp. | 1 | for Lean/Mathlib v4.36.0: replaced one `positivity` call by `Nat.cast_pos.mpr Fintype.card_pos`. |
| `Tensor.Sensor.Game` | four exp. | 1 | for Lean/Mathlib v4.36.0: drop `ext` after `convert` on a set equality (convert now reaches membership itself) |
| `Tensor.Tropical.Object` | four exp. | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Torsion.Lattice` | four exp. | 4 | for Lean/Mathlib v4.36.0: old `IsLattice` (fg + spanning) is now `IsFullLattice`; `isLattice` proof rebuilt via `IsLattice.of_fg` |
