# Patches

441 of the 4,806 files differ from openai/math `0a7d702`. Each one has a comment line under `module` that
starts "Modified by Claude (Anthropic)". The column "lines" counts the lines changed or added, not including that
comment line (1409 in all). Module names are relative to `OAI.NumberTheory.Transcendence`. The other 4,365 files
are OpenAI's text byte for byte.

The statement files at the top of the chain are OpenAI's text unchanged: `MixedTate/FourSpec`,
`MixedTate/Four` and `Proofs/JointPeriods`. Below them, some statements had to change spelling, because Mathlib
changed between v4.34 and v4.36:
- `CategoryTheory.End` and `Aut` became structures, so an endomorphism used as a morphism is written `f.asHom`
  (or `.asIso`, `End.of`, `.toPath` for fundamental groups);
- `MultilinearMap R M N` is now semilinear and is written `MultilinearMap (RingHom.id R) M N`;
- some names moved (`IsLattice` → `IsFullLattice`, `Polynomial.coeff` → `AddMonoidAlgebra.coeff`).

These changes are coercions or renames; none changes what a statement says. The note column says which statements
each file touches. Every other change is inside a proof, or is an import or an attribute.

| module | lines | note |
|:--|--:|:--|
| `Weak` | 7 | for Lean/Mathlib v4.36.0: K no longer coerces into the (structure) completion; use algebraMap, Completion.denseRange_coe/continuous_coe |
| `Arc.Arithmetic` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arc.Basic` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arc.Defs` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arc.RouteHol` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arc.SlotGate` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arith.Adele.Ray` | 6 | for Lean/Mathlib v4.36.0: proofs adapted to Set being a structure |
| `Arith.AlgHeight.Roots` | 5 | for Lean/Mathlib v4.36.0: `IsRoot.map` takes the ring hom explicitly; `finite_range_coeff` → `Finsupp.finite_range` |
| `Arith.CFT.Compactness` | 2 | for Lean/Mathlib v4.36.0: imports for the ZeroDimensionalSpace instance (now required by ProfiniteGrp lemmas) |
| `Arith.CFT.Existence` | 2 | for Lean/Mathlib v4.36.0: `padicValNat` lemmas now in `multiplicity` form; bridge with `Nat.padicValNat_def` |
| `Arith.FunctionCocycle` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Normal.conj_mem instance argument) |
| `Arith.Gauge.Exact` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Arith.Gauge.Minkowski` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Arith.Geometry.ClipBoth` | 2 | for Lean/Mathlib v4.36.0: protected `Matrix.{mul,one}_apply` qualified (two simp sets) |
| `Arith.Geometry.Count` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Arith.Geometry.Lattice` | 2 | for Lean/Mathlib v4.36.0: name the subset in `discreteCost_lattice` (metavariable-set projection) |
| `Arith.Local.Adic` | 3 | for Lean/Mathlib v4.36.0: jacobson ⊥ → Ring.jacobson in henselianRing |
| `Arith.Local.Ax` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Arith.Local.Basic` | 2 | for Lean/Mathlib v4.36.0: cp_norm_eq_valuation proof adapted to RankOne.hom now unfolding to RankLeOne.hom' |
| `Arith.Local.Degree` | 3 | for Lean/Mathlib v4.36.0: IsMulTorsionFree.pow_left_injective -> HasUniqueRoots pow_left_injective; exists_primitiveRoot -> exists_isPrimitiveRoot |
| `Arith.Local.Frob` | 1 | for Lean/Mathlib v4.36.0: FiniteField.X_pow_card_sub_X_ne_zero -> Polynomial.X_pow_sub_X_ne_zero |
| `Arith.Local.KW` | 2 | for Lean/Mathlib v4.36.0: strong-induction case `h` -> `ind`; `PadicInt.mem_subring_iff` before a norm rewrite. |
| `Arith.Local.StdEmb` | 2 | for Lean/Mathlib v4.36.0: import the Algebraic/MvPolynomial cardinality modules no longer pulled in transitively |
| `Arith.LocalCoh.Kummer` | 1 | for Lean/Mathlib v4.36.0: padicValNat_self → Nat.padicValNat_def + Nat.Prime.multiplicity_self |
| `Arith.Place.Defs` | 23 | for Lean/Mathlib v4.36.0: AddGroup.fg_iff_addMonoid_fg; AbsoluteValue.Completion is now a structure, so go through AbsoluteValue.Completion.{equiv, toCompletion |
| `Arith.Place.Infinity` | 5 | for Lean/Mathlib v4.36.0: `embedding_algebraMap` proof goes through `AbsoluteValue.Completion.algebraMap_def`. |
| `Arith.Place.Log` | 1 | for Lean/Mathlib v4.36.0: bridge Padic.valuation_natCast (now multiplicity) to padicValNat via Nat.padicValNat_def |
| `Arith.Place.Residue` | 1 | for Lean/Mathlib v4.36.0: absNorm is no longer defeq to Nat.card of the quotient; use Ideal.absNorm_eq_natCard |
| `Arith.Place.Unramified` | 4 | for Lean/Mathlib v4.36.0: absNorm is no longer defeq to Nat.card of the quotient; bridge with Ideal.absNorm_eq_natCard |
| `Arith.Place.Value` | 1 | for Lean/Mathlib v4.36.0: one proof fix in toNNReal_exp (use WithZero.log_exp) |
| `Arith.SUnitDirichlet` | 2 | for Lean/Mathlib v4.36.0: import Mathlib.LinearAlgebra.TensorProduct.Prod explicitly; qualify TensorProduct.prodRight. |
| `Arith.Scale.Algebraic` | 2 | for Lean/Mathlib v4.36.0: `coeff_monomial` now gives `Finsupp.single`; `finite_range_coeff` → `Finsupp.finite_range` |
| `Arith.Scale.Quotient` | 2 | for Lean/Mathlib v4.36.0: import Mathlib.RingTheory.Algebraic.Cardinality; finite_range_coeff -> Finsupp.finite_range |
| `Arith.Thesis.LocalHaar` | 1 | for Lean/Mathlib v4.36.0: absNorm no longer reduces to Nat.card; use Ideal.absNorm_eq_natCard |
| `CurvePeriods.Approx.Height` | 2 | for Lean/Mathlib v4.36.0: Polynomial.coeff_smul (now protected, deprecated) -> AddMonoidAlgebra.coeff_smul_apply |
| `CurvePeriods.Armory.Assembly` | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Coefficient.Compare` | 14 | for Lean/Mathlib v4.36.0: `.toPath`/`fromPath` between `FundamentalGroup` and `πpath` (End is a structure) |
| `CurvePeriods.Coefficient.Spec` | 1 | for Lean/Mathlib v4.36.0: wrap the loop class in `FundamentalGroup.fromPath` in `Correct` (End is a structure). |
| `CurvePeriods.Frames.Algebraic` | 8 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Frames.Polynomial` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Frames.Proof` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Loop.Endpoint` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Loop.Inflate` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Loop.Representation` | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Swap.Jump` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `CurvePeriods.Swap.Restriction` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Curves.Cobar.Rank` | 3 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure); insert .fromPath in charBridge |
| `Curves.Continuation.Display` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Curves.Cover.Descent` | 2 | for Lean/Mathlib v4.36.0: wrap path-basis loops in FundamentalGroup.fromPath (End is a structure) |
| `Curves.Integrals.Straight` | 2 | for Lean/Mathlib v4.36.0: qualify ambiguous Series.one_apply/Series.mul_apply |
| `Curves.Integrals.Words` | 2 | for Lean/Mathlib v4.36.0: qualify `Series.mul_apply`, `Series.one_apply` (clash with root `mul_apply`/`one_apply`) |
| `Curves.Localization.CarrierSpec` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Curves.Localization.Cauchy` | 4 | for Lean/Mathlib v4.36.0: typed a binder whose set was left as a metavariable (cauchy_diff); FiniteDimensional.complete → completeSpace |
| `Curves.Localization.Uniformization` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Curves.Localization.Weight` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Curves.Paths.BasisSpec` | 3 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure); insert .toPath/.fromPath |
| `Curves.Paths.Graph` | 5 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure); wrap loops with FundamentalGroup.fromPath/toPath in exists_faithful |
| `Curves.Paths.PathBasis` | 36 | for Lean/Mathlib v4.36.0: FundamentalGroup is now `End` (a structure); insert `.toPath`/`.fromPath` between loops and path classes |
| `Curves.Paths.ProPath` | 21 | for Lean/Mathlib v4.36.0: FundamentalGroup is now `End` (a structure); insert `.of`/`.asHom` between loops and `πpath` |
| `Curves.Paths.Quotient` | 13 | for Lean/Mathlib v4.36.0: FundamentalGroup is End (a structure): .toPath/.fromPath inserted, toLoopAlgebra via Finsupp.domLCongr |
| `Curves.RCost.Height` | 2 | for Lean/Mathlib v4.36.0: raise synthInstance.maxHeartbeats on edge_cost/image_cost (quotient-of-submodule instance search times out) |
| `Curves.RCost.StandardTrace` | 1 | for Lean/Mathlib v4.36.0: pow_padicValNat_dvd -> pow_multiplicity_dvd. |
| `Curves.Recognition` | 0 | for Lean/Mathlib v4.36.0: removed a `rfl` after a `simp` that now closes the goal |
| `Curves.Taylor.TransferChart` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Curves.Taylor.TransferProof` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Curves.Taylor.UltraLift` | 2 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Deep.CDGA.Ideal` | 1 | for Lean/Mathlib v4.36.0: `PartialOrder.ofSetLike` now takes one explicit argument |
| `Deep.Et.EtO` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.CategoryTheory.Sites.EffectiveEpimorphic (no longer transitive) |
| `Deep.Et.FiniteProof` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.Et.TuftGlobal` | 4 | for Lean/Mathlib v4.36.0: name the set in `open_eq` (Set is a structure, metavariable set in `Set.ext`) |
| `Deep.Explicit.PDRel` | 4 | for Lean/Mathlib v4.36.0: Set is now a structure, so predicates built from Set.range use membership. |
| `Deep.Fontaine.Embed` | 2 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.Fontaine.Invert` | 1 | for Lean/Mathlib v4.36.0: rw PadicInt.mem_subring_iff before building a ℤ_[p] element |
| `Deep.Fontaine.Norm` | 1 | for Lean/Mathlib v4.36.0: ℤ_[p] anonymous constructor needs PadicInt.mem_subring_iff |
| `Deep.Frob.Model` | 8 | for Lean/Mathlib v4.36.0: HasUniqueDiv via IsAddTorsionFree.hasUniqueDiv, padicValNat -> multiplicity in fact_dvd, torsionFree proof |
| `Deep.Frob.Purity` | 1 | for Lean/Mathlib v4.36.0: public import Mathlib.Algebra.Algebra.ZMod (ZMod.algebra must be visible in public statements) |
| `Deep.Frob.Slope` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.Gauss.Overfield` | 3 | for Lean/Mathlib v4.36.0: coeff_monomial now gives Finsupp.single (add single_apply), explicit arg of natDegree_X_pow_sub_C, deprecated closed_of_finiteDimensio |
| `Deep.Integral.PDTools` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.Integral.Tate` | 1 | for Lean/Mathlib v4.36.0: dropped a trailing `rfl` that `rw` now makes redundant |
| `Deep.Lisse.ArithKit` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.RingTheory.Polynomial.IsIntegral (instance IsIntegrallyClosed R[X]) |
| `Deep.Lisse.CellArch` | 1 | for Lean/Mathlib v4.36.0: limit `ext` depth in `rho_arch` (ℤ_[p] now has an @[ext] lemma) |
| `Deep.Lisse.CellMatrices` | 1 | for Lean/Mathlib v4.36.0: `open Polynomial hiding coeff` -> `open Polynomial` (Polynomial.coeff is now AddMonoidAlgebra.coeff) |
| `Deep.N.Depth` | 1 | for Lean/Mathlib v4.36.0: pow_padicValNat_dvd -> pow_multiplicity_dvd p n (valuation_natCast now gives multiplicity) |
| `Deep.N.Kummer` | 1 | for Lean/Mathlib v4.36.0: natDegree_X_pow_sub_C now takes its constant explicitly |
| `Deep.N.Triangular` | 5 | for Lean/Mathlib v4.36.0: replaced a failing `grind` in `exists_map` with explicit steps |
| `Deep.PBC.Band` | 4 | for Lean/Mathlib v4.36.0: wrote out two band_mono sets (Set is a structure); imported the PID/Int instances for IsNoetherianRing ℤ |
| `Deep.PBC.SpecialVanishing` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Deep.PBC.Stone` | 1 | for Lean/Mathlib v4.36.0: `ULift.ext` now takes its elements implicitly. |
| `Deep.ProjectiveLine.Hirsch` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Deep.RZ.Acyclic` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Deep.RZ.Plane` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Deep.Tray.Gr` | 3 | for Lean/Mathlib v4.36.0: `End X` is now a structure; use `.asHom` and `End.ext` |
| `Deep.Tray.PDFil` | 1 | for Lean/Mathlib v4.36.0: give the ring explicitly to `Ideal.mul_mem_right` (IsTwoSided instance) |
| `Deep.Weil.Base` | 16 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom`/`End.of` at SpecEnd boundaries, `End.{one,mul}_asHom` |
| `Deep.Weil.CohSpectrum` | 4 | for Lean/Mathlib v4.36.0: `End` is a structure; `(End.of f ^ m)` → `(End.of f ^ m).asHom` in four statements |
| `Deep.Weil.Coordinate` | 13 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` where a `SpecEnd` acts as a morphism, `End.ext` for equality, `End.{one,mul}_asHom`. |
| `Deep.Weil.CurveTrace` | 5 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` where a `SpecEnd` acts as a morphism |
| `Deep.Weil.CurveTracePP` | 2 | for Lean/Mathlib v4.36.0: `End` is a structure; wrap the Frobenius lift as `.of f` where a `SpecEnd` is expected |
| `Deep.Weil.CurveTraceProof` | 4 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` where a `SpecEnd` acts as a morphism |
| `Deep.Weil.Moments` | 1 | for Lean/Mathlib v4.36.0: AddMonoidAlgebra.coeff dot notation for polynomial coefficients |
| `Deep.Weil.PencilProfile` | 27 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom`/`End.of` where a `SpecEnd` meets `T.sp`/`act`/`FrobForm`/`spec_lift` (statements listed in port  |
| `Deep.Weil.PointCount` | 2 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` where a `SpecEnd` acts as a morphism (two statements). |
| `Deep.Weil.Simultaneous` | 1 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom` in the statement of `syn_nat`. |
| `Deep.Weil.SquareCount` | 8 | for Lean/Mathlib v4.36.0: `End` is a structure; `.asHom` in `CommF` (statement) and `act`/`T.sp` calls, `End.{one,mul}_asHom` |
| `Deep.Weil.Theory` | 17 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom`/`End.of` where a `SpecEnd` meets `sp`/`act`/`specProd` (statements listed in port report), `End. |
| `Deep.Weil.TraceGraph` | 38 | for Lean/Mathlib v4.36.0: `End` is a structure; insert `.asHom`/`End.of` where a `SpecEnd` meets `specPair`/`act`/`FlatJet`/`T.sp` (statements listed in port re |
| `Drive.Algebra` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Drive.Operations` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Drive.Step` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Eff.Polynomial` | 42 | for Lean/Mathlib v4.36.0: R[X] is now AddMonoidAlgebra R ℕ; bridge rules between repPolynomial and repAddMonoidAlgebra, coeff/erase restated via AddMonoidAlgebr |
| `Eff.Rules` | 5 | for Lean/Mathlib v4.36.0: handle the new `DiscrTree.Trie.chain` constructor in `lookup.visit` |
| `Exponential.Displacement.Amp` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Displacement.Character` | 3 | for Lean/Mathlib v4.36.0: name the sets fed to `of_isRationalPoint`/`zClosure_minimal` (Set is a structure). |
| `Exponential.Displacement.Code` | 2 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `Exponential.Displacement.Interpolation` | 2 | for Lean/Mathlib v4.36.0: `Polynomial.coeff` to field notation, `Finsupp.single_apply` in one simp set. |
| `Exponential.Fields.PeriodPoint` | 1 | for Lean/Mathlib v4.36.0: `Set` is a structure; give `zClosure_minimal` its set explicitly |
| `Exponential.Lens.Generate` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Budget` | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Close` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Completion` | 14 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Grid` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Letters` | 2 | for Lean/Mathlib v4.36.0: qualify the protected Matrix.mul_apply under open Matrix |
| `Exponential.Lift.Raw` | 1 | for Lean/Mathlib v4.36.0: protected `Matrix.one_apply` under `open Matrix` |
| `Exponential.Lift.Save` | 1 | for Lean/Mathlib v4.36.0: protected `Matrix.one_apply` qualified in one simp set |
| `Exponential.Lift.Signals` | 3 | for Lean/Mathlib v4.36.0: prefix protected `Matrix.mul_apply`/`Matrix.one_apply` |
| `Exponential.Lift.Tile` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Lift.Weyl` | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.ME.Arc` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Exponential.ME.Hecke` | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `Exponential.ME.Hermite` | 1 | for Lean/Mathlib v4.36.0: bare `coeff p n` to field notation `p.coeff n`. |
| `Exponential.ME.Level` | 2 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Exponential.ME.Test` | 1 | for Lean/Mathlib v4.36.0: bare Polynomial.coeff (now the AddMonoidAlgebra.coeff field) -> p.coeff with a typed binder |
| `Exponential.Probe.Primes` | 1 | for Lean/Mathlib v4.36.0: `Q` of `div_tendsto_atTop_zero_of_degree_lt` is now implicit |
| `Exponential.Siegel.Darboux` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Siegel.Inversion` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Siegel.NormalSeries` | 1 | for Lean/Mathlib v4.36.0: `ContinuousLinearMap.apply` implicit renamed `E` → `E'` |
| `Exponential.Siegel.Polar` | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Siegel.Rational` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Exponential.Siegel.Tensor` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Geo.Affine.MarkedProof` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.An.ChowCuts` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.An.ChowExtend` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.An.Hadamard` | 2 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Analytic.{Linear,Constructions} (no longer transitive) |
| `Geo.An.IFT` | 4 | for Lean/Mathlib v4.36.0: ContDiffAt.hasStrictFDerivAt → hasStrictFDerivAt_fderiv; FiniteDimensional.complete → completeSpace |
| `Geo.An.StalkFlat` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.Analytic.Bump` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Geo.Analytic.Conjugate` | 12 | for Lean/Mathlib v4.36.0: qualify `up` as `Conjugate.up` (clash with deprecated `Set.up` under `open Set`) |
| `Geo.Analytic.DbarPDE` | 1 | for Lean/Mathlib v4.36.0: contDiff_apply now takes a dependent family (fun _ => ℂ). |
| `Geo.Betti.KunB` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.RingTheory.Flat.Basic (needed for TensorProduct.map_injective_of_flat_flat) |
| `Geo.Betti.Lattice` | 24 | for Lean/Mathlib v4.36.0: old `IsLattice` (fg + spanning) is now `IsFullLattice`; split imports; proofs adapted |
| `Geo.Betti.Normal` | 1 | for Lean/Mathlib v4.36.0: set `=ᶠ` now yields an `Iff` (drop `Iff.of_eq`) |
| `Geo.Betti.Path` | 7 | for Lean/Mathlib v4.36.0: FundamentalGroup is a structure (End), so reach loop equalities via toMul.injective and End.ext |
| `Geo.Betti.ProjectiveProof` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.Betti.Turn` | 2 | for Lean/Mathlib v4.36.0: wrap Quotient.sound in FundamentalGroup.fromPath (End is a structure) |
| `Geo.Betti.Zone` | 1 | for Lean/Mathlib v4.36.0: vanCx carrier written as a set-builder (`Set` is a structure) |
| `Geo.Betti.ZonePurity` | 1 | for Lean/Mathlib v4.36.0: delete a `tauto_set` left over after `simp` (simp now closes the goal) |
| `Geo.Betti.ZoneStd` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Topology.Algebra.Module.Equiv.Prod (for ContinuousLinearEquiv.prodCongr) |
| `Geo.Cx.Actions` | 8 | for Lean/Mathlib v4.36.0: `End X` is now a structure; use `.asHom`/`End.of`/`End.ext` |
| `Geo.Deligne.MixedLog` | 36 | for Lean/Mathlib v4.36.0: kernel timeouts; outcome_hyper via hyper_nat/Hom.hyper_eval + outcome_congr, outcome via abstract outcome_hyper' and outcome_raw |
| `Geo.Ideal.Decompose` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Geo.Kahler.GlobalDirac` | 2 | for Lean/Mathlib v4.36.0: explicit set in ContDiffOn.comp (Set is a structure) |
| `Geo.Kahler.LefFurther` | 4 | for Lean/Mathlib v4.36.0: Module.End.mul_apply -> mul_apply_eq_comp; import Mathlib.Tactic.FieldSimp. |
| `Geo.Kahler.LefTriple` | 16 | for Lean/Mathlib v4.36.0: qualify the now-protected Module.End.{one,mul}_apply. |
| `Geo.Kahler.Parametrix` | 8 | for Lean/Mathlib v4.36.0: mechanical renames (Module.End.*_apply) |
| `Geo.Log.Diff` | 5 | for Lean/Mathlib v4.36.0: Set is now a structure, so predicates built from Set.range use membership. |
| `Geo.Log.DiffSh` | 2 | for Lean/Mathlib v4.36.0: Set is now a structure, so predicates built from Set.range use membership. |
| `Geo.Log.Hol` | 2 | for Lean/Mathlib v4.36.0: Set is now a structure, so the `const` predicate uses membership in Set.range. |
| `Geo.ModSh.Multi` | 7 | for Lean/Mathlib v4.36.0: MultilinearMap R → MultilinearMap (RingHom.id R) (semilinear in v4.36), 9 statements |
| `Geo.PD.Tensor` | 1 | for Lean/Mathlib v4.36.0: qualify `inv_zpow` as `_root_.inv_zpow` (clash with `Matrix.inv_zpow`) |
| `Geo.Point.ACRange` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Geo.Point.Aff` | 2 | for Lean/Mathlib v4.36.0: import FiniteStability for the base-change FiniteType instance; deprecated rename |
| `Geo.Point.ExtGeom` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Geo.Point.Section` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Geo.QC.Defs` | 2 | for Lean/Mathlib v4.36.0: explicit subset lemmas where `Set` membership no longer unfolds |
| `Geo.QC.DirectImage` | 1 | one proof line in `IsSlice.homeo` (`.trans rfl`) so that con-leche/con-ron, which type a `have` by its value, accept it; statement unchanged. |
| `Geo.QC.Free` | 6 | for Lean/Mathlib v4.36.0: named Set.inter_subset_* lemmas instead of anonymous projections on Set-metavariable membership (Set is a structure) |
| `Geo.QC.Push` | 4 | for Lean/Mathlib v4.36.0: split a refine and state a set-builder subset explicitly (Set is a structure) |
| `Geo.RET.Propagation` | 2 | for Lean/Mathlib v4.36.0: name the set in a `ContinuousOn.mono` subset proof (`Set` is a structure). |
| `Geo.RET.Universal` | 2 | for Lean/Mathlib v4.36.0: `FundamentalGroup` is `End`; insert `FundamentalGroup.fromPath` on loops |
| `Geo.Resolution.Border` | 1 | for Lean/Mathlib v4.36.0: drop a `tauto` after a `simp` that now closes the goal |
| `Geo.SA.Cut` | 3 | for Lean/Mathlib v4.36.0: reproved `mass_insert` (simp no longer splits the filtered sum) |
| `Geo.Simplicial.Components` | 4 | for Lean/Mathlib v4.36.0: `Aut X` is now a structure (`Aut.of`, `.asIso`); proofs adjusted |
| `Geo.Simplicial.Shuffle` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Geo.Smooth.PD` | 4 | for Lean/Mathlib v4.36.0: Jacobson lemma for Ring.jacobson, strong_induction case name, one import |
| `Geo.Smooth.Regular` | 14 | for Lean/Mathlib v4.36.0: added Mathlib imports no longer re-exported; renamed deprecated lemmas |
| `Geo.Smooth.RegularSmooth` | 4 | for Lean/Mathlib v4.36.0: import KrullDimension.{Polynomial,Field} explicitly; simp needs ringKrullDim_eq_zero_of_field; local_hom_TFAE -> local_hom_tfae |
| `Geo.Spectral.Basic` | 2 | for Lean/Mathlib v4.36.0: import Mathlib.Topology.WithTopology (WithTopology lemmas moved there) |
| `Geo.Theta.Pencil` | 1 | for Lean/Mathlib v4.36.0: HasUniqueDiv instance from IsAddTorsionFree in Alg.simple |
| `Groups.Affine.CartierTestMatrix` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.Affine.Descent` | 5 | for Lean/Mathlib v4.36.0: name or type the sets fed to `of_isRationalPoint`/`zClosure_mono` (Set is a structure). |
| `Groups.Affine.Fiber` | 2 | for Lean/Mathlib v4.36.0: name the fiber set in a `Set.Subsingleton` proof (Set is a structure). |
| `Groups.Affine.Rational` | 1 | for Lean/Mathlib v4.36.0: pass the target set of zClosureOver_minimal explicitly (Set is a structure) |
| `Groups.Affine.Units` | 1 | for Lean/Mathlib v4.36.0: write `_root_.zpow_neg` (ambiguous with `Matrix.zpow_neg` under `open Matrix`) |
| `Groups.Group.Basic` | 2 | for Lean/Mathlib v4.36.0: explicit membership proof where Set is now a structure |
| `Groups.Group.Commutator` | 2 | for Lean/Mathlib v4.36.0: name the metavariable set in image_subset_iff (Set is a structure) |
| `Groups.Group.Relations` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.Hodge.BoundsProj` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.Block` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.Entry` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.ISum` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Groups.RSys.Pairing` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.Rational` | 2 | for Lean/Mathlib v4.36.0: name the set fed to `of_isRationalPoint` (Set is a structure). |
| `Groups.RSys.Rep` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.RSys.TranslationFibers` | 2 | for Lean/Mathlib v4.36.0: name metavariable sets (Set is a structure) in projecting lambdas |
| `Groups.RSys.Weights` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Groups.Representation.Basic` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Groups.Representation.CharacterRational` | 3 | for Lean/Mathlib v4.36.0: give zClosure_subtype_preimage its set and type the rewrite at Set ↥G |
| `Groups.Root.Descent` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.Structure.SSDiagonal` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Groups.Torus.Split` | 3 | for Lean/Mathlib v4.36.0: Subgroup.FG via fg_iff, IsMulTorsionFree Commute binder, explicit HasUniqueDiv for free_characters |
| `Groups.Velocity.Weight` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `Lefschetz.IntegralBasis` | 2 | for Lean/Mathlib v4.36.0: old `IsLattice` instance is now `IsFullLattice` (built via `IsLattice.of_fg`) |
| `Lefschetz.MoveFlow` | 1 | for Lean/Mathlib v4.36.0: `IsInducing.subtypeVal` (now `Set`-only) → `IsEmbedding.subtypeVal.isInducing` for a `Subtype`. |
| `MatrixApprox.Basic` | 1 | for Lean/Mathlib v4.36.0: `Matrix.one_apply` is now protected, so qualify it |
| `MatrixApprox.Coords` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MatrixApprox.DFT` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MatrixApprox.Factor` | 10 | for Lean/Mathlib v4.36.0: Matrix.*_apply lemmas are protected, use qualified names |
| `MatrixApprox.PiKronecker` | 6 | for Lean/Mathlib v4.36.0: MultilinearMap now takes a ring hom (R -> RingHom.id R); RingHom.id_apply in map_update_smul' proofs. |
| `MatrixApprox.Route` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MatrixApprox.Tensor` | 1 | for Lean/Mathlib v4.36.0: MultilinearMap K → MultilinearMap (RingHom.id K) (MultilinearMap is semilinear now) |
| `MixedTate.AV.AV` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.LinearAlgebra.FreeModule.PID for the Module.Free instance (no longer transitive) |
| `MixedTate.AV.Basic` | 11 | for Lean/Mathlib v4.36.0: endRing built directly on `G ⟶ G` (CategoryTheory.End is now a structure) |
| `MixedTate.AV.Compare` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.AV.CoverageGroupObj` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp (group structure on Hom, GrpObj.comp_div) |
| `MixedTate.AV.RAbelian` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `MixedTate.AV.XBetti` | 2 | for Lean/Mathlib v4.36.0: loop-class equality in `fundamentalLog.left_inv` goes through `FundamentalGroup.fromPath` |
| `MixedTate.Actor.Proof` | 1 | for Lean/Mathlib v4.36.0: `FundamentalGroup` is `End` (a structure); feed a loop as `FundamentalGroup.fromPath p` |
| `MixedTate.Actor.Reflection` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Actor.Series` | 5 | for Lean/Mathlib v4.36.0: qualified ambiguous `one_apply` as `Series.one_apply` (5 sites). |
| `MixedTate.Actor.Transfer` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Series.*_apply) |
| `MixedTate.Andre.Cup` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (MultilinearMap K -> MultilinearMap (RingHom.id K)); RingHom.id_apply in a simp set |
| `MixedTate.Andre.Operations` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `MixedTate.BG.Ordered` | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `MixedTate.DAK.Lines` | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.DAK.Splitting` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `MixedTate.DAK.Words` | 4 | for Lean/Mathlib v4.36.0: CategoryTheory.End is a structure; SingleObj.toEnd elements passed as morphisms take .asHom (statements of write_one, vec_one). |
| `MixedTate.EDS.Descend` | 3 | for Lean/Mathlib v4.36.0: HasUniqueDiv instance from IsAddTorsionFree, strong induction case name |
| `MixedTate.EDS.Ly` | 2 | for Lean/Mathlib v4.36.0: nsmul_right_injective via IsAddTorsionFree.hasUniqueDiv, Nat.strong_induction_on case name. |
| `MixedTate.EDS.Regularize` | 1 | for Lean/Mathlib v4.36.0: IsAddTorsionFree.of_isTorsionFree now yields HasUniqueDiv; the local instance is restated accordingly. |
| `MixedTate.EDS.Tensor` | 11 | for Lean/Mathlib v4.36.0: FreeMonoid and MonoidAlgebra are structures now; equiv goes through FreeMonoid.toListEquiv, proofs adapted |
| `MixedTate.Elliptic.EllipticAlgebra` | 9 | for Lean/Mathlib v4.36.0: Nat.strong_induction_on case name, Connected import, private eval_map_add for a map_add typeclass timeout. |
| `MixedTate.Elliptic.Family` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Calculus.Deriv.Prod (HasDerivAt.prodMk). |
| `MixedTate.Elliptic.MCurveTaylor` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.Elliptic.QuasiMatrices` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Elliptic.Quasis` | 2 | for Lean/Mathlib v4.36.0: import Mathlib.Analysis.Normed.Module.Connected explicitly; Matrix.mul_apply (protected) |
| `MixedTate.Elliptic.Theta` | 3 | for Lean/Mathlib v4.36.0: explicit `HasDerivAt.prodMk` (+ import Deriv.Prod), `dslope_fslope` rename |
| `MixedTate.Elliptic.Unif` | 5 | for Lean/Mathlib v4.36.0: explicit `HasDerivAt.prodMk` (+ import Deriv.Prod) |
| `MixedTate.Hoffman.Independence` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.Hoffman.Lyndon` | 3 | for Lean/Mathlib v4.36.0: bridge the HWords subtype to the set coercion in card_hwords (Set is a structure); Nat.strong_induction_on case h → ind |
| `MixedTate.Hoffman.PolylogDeriv` | 3 | for Lean/Mathlib v4.36.0: explicit set in `inv₀`, import UniformLimitsDeriv |
| `MixedTate.Hoffman.Spanning` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.Interpolation.Arithmetic` | 1 | for Lean/Mathlib v4.36.0: explicit arguments to Finset.prod_apply in NonzeroRows.prod |
| `MixedTate.Interpolation.Residues` | 1 | for Lean/Mathlib v4.36.0: `Nat.strong_induction_on` case `\| h` → `\| ind` |
| `MixedTate.Interpolation.Sampling` | 8 | for Lean/Mathlib v4.36.0: explicit Finset.prod_apply arguments; explicit set in a Finite instance proof |
| `MixedTate.Interpolation.Transfer` | 3 | for Lean/Mathlib v4.36.0: split an inter_mem on a set-builder into filter_upwards |
| `MixedTate.Jets.BorelHartogs` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `MixedTate.Jets.DatumCentral` | 1 | for Lean/Mathlib v4.36.0: map_commutator_eq takes the group implicitly now. |
| `MixedTate.Jets.FlagsTaylor` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Jets.JetTaylor` | 1 | for Lean/Mathlib v4.36.0: MultilinearMap ℂ → MultilinearMap (RingHom.id ℂ) (now semilinear) in diag_poly. |
| `MixedTate.Jets.JointBlocks` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Jets.LevelDatumProof` | 4 | for Lean/Mathlib v4.36.0: Subgroup.mem_centralizer_singleton_iff now states Commute; unfold it around the rewrites |
| `MixedTate.Jets.PulseEngine` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (MultilinearMap K -> MultilinearMap (RingHom.id K)) |
| `MixedTate.Jets.PulseSamples` | 1 | for Lean/Mathlib v4.36.0: Polynomial.algebraOfAlgebra -> AddMonoidAlgebra.algebra |
| `MixedTate.Jets.PulseVariation` | 2 | for Lean/Mathlib v4.36.0: Nat.strong_induction_on case name, ContinuousLinearMap.apply argument name. |
| `MixedTate.Jets.ThetaAtlas` | 1 | for Lean/Mathlib v4.36.0: name the compact set explicitly in `proper` (Set is a structure). |
| `MixedTate.Joint.KummerBasic` | 9 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.KTheory.BorelInvariants` | 3 | for Lean/Mathlib v4.36.0: import Analysis.Analytic.{Linear,Constructions}; expand Bool sum in grow_true_cell |
| `MixedTate.KTheory.BorelMoment` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.KTheory.BorelPartition` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Topology.Semicontinuity.Hemicontinuity |
| `MixedTate.KTheory.BorelShortest` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.KTheory.ConstructionDoubling` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.KTheory.ConstructionMonoid` | 2 | for Lean/Mathlib v4.36.0: `Subgroup.FG` is now `IsMulFG`; build it with `Subgroup.fg_iff` |
| `MixedTate.KTheory.RingsFields` | 2 | for Lean/Mathlib v4.36.0: CategoryTheory.End is a structure; SingleObj.toEnd elements passed as morphisms take .asHom |
| `MixedTate.KTheory.RingsModel` | 4 | for Lean/Mathlib v4.36.0: CategoryTheory.End is a structure; SingleObj.toEnd elements passed as morphisms take .asHom |
| `MixedTate.KTheory.RingsPencil` | 3 | for Lean/Mathlib v4.36.0: two `simp` calls on `Presented.map` carriers replaced by explicit `rw` chains |
| `MixedTate.KTheory.RingsProjective` | 14 | for Lean/Mathlib v4.36.0: `Aut` is a structure (`.asIso`/`Aut.of`/`Aut.ext`) in automorphism defs and lemmas |
| `MixedTate.KTheory.RingsRegular` | 6 | for Lean/Mathlib v4.36.0: rebuilt ShortExact by hand (ModuleCat.shortComplex_shortExact gone), added imports. |
| `MixedTate.KTheory.RingsTrace` | 9 | for Lean/Mathlib v4.36.0: `Aut X` is now a structure; `.hom` → `.asIso.hom` in proofs, `.asHom` on `SingleObj.toEnd` (private `prism_mulNat`, `prism_tr_line`) |
| `MixedTate.KTheory.StableExtension` | 21 | for Lean/Mathlib v4.36.0: `Aut X` is now a structure (`Aut.of`, `.asIso`); `.hom` → `.asIso.hom` in proofs and in `st_hom`/`actSum_hom` |
| `MixedTate.KTheory.StableStatement` | 2 | for Lean/Mathlib v4.36.0: `Aut` is a structure (`.asIso`/`Aut.of`) in `iso_block` and `act` |
| `MixedTate.MT.EvaluationProof` | 1 | for Lean/Mathlib v4.36.0: supply the Module.IsTorsionFree K qbar instance by hand (search timed out) |
| `MixedTate.MT.Ink` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `MixedTate.MT.Pane` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `MixedTate.MT.Score` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MixedTate.Modular.Detection` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Modular.Exclusion` | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `MixedTate.Modular.Galois` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Modular.Hecke` | 6 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `MixedTate.Modular.Integral` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Modular.Pairing` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.Modular.SegreLocus` | 1 | for Lean/Mathlib v4.36.0: `PartialOrder.ofSetLike _ _` -> `.ofSetLike _` (one explicit argument now) |
| `MixedTate.Modular.Slash` | 2 | for Lean/Mathlib v4.36.0: added NormTrace import; `_root_.zpow_neg_one` (clash with `Matrix.zpow_neg_one`) |
| `MixedTate.Obstruction.EngineBook` | 5 | for Lean/Mathlib v4.36.0: in `trim_tensor`, pass the classical DecidablePred instance to `Fintype.prod_boole` explicitly |
| `MixedTate.Obstruction.LiftProof` | 2 | for Lean/Mathlib v4.36.0: give the spanning set explicitly where projecting lambdas met a metavariable set |
| `MixedTate.PathSpan.Continuation` | 1 | for Lean/Mathlib v4.36.0: unfold Pi.star_apply before rewriting in Model.continuous |
| `MixedTate.Plane.Motion` | 8 | for Lean/Mathlib v4.36.0: deprecated root `derivedSeries*` aliases → `Subgroup.derivedSeries*` (simp no longer sees through them) |
| `MixedTate.Plane.Theory` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Subgroup.derivedSeries) |
| `MixedTate.Rankin.Domain` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `MixedTate.TMatrix.Align` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MixedTate.TMatrix.Solvable` | 4 | for Lean/Mathlib v4.36.0: derivedSeries(_succ) -> Subgroup.derivedSeries(_succ). |
| `MixedTate.Twists.Plane` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Mobile.Algebra` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Mobile.Polynomial` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Aut.BridgeForms` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `Modularity.Aut.GAd` | 5 | for Lean/Mathlib v4.36.0: `_root_.` on zpow names that clash under `open Matrix`; `Padic.norm_int_le_one` for the ℤ_[p] norm bound |
| `Modularity.Aut.GDecomp` | 6 | for Lean/Mathlib v4.36.0: qualify protected `Matrix.mul_apply` in simp lists. |
| `Modularity.Aut.GFinite` | 4 | for Lean/Mathlib v4.36.0: `_root_.`/`GLAd.` on names clashing under `open Matrix`; `Padic.norm_int_le_one` replaces the ℤ_[p] `.property` norm bound |
| `Modularity.Aut.GLocal` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Aut.GReduction` | 2 | for Lean/Mathlib v4.36.0: qualified protected Matrix.mul_apply and GLAd.det_apply (clashes under open Matrix). |
| `Modularity.Aut.GUnits` | 4 | for Lean/Mathlib v4.36.0: `_root_.` on zpow lemmas clashing with `Matrix.*` under `open Matrix`; `norm_nat` via `Padic.norm_int_le_one` |
| `Modularity.Aut.JLExpand` | 5 | for Lean/Mathlib v4.36.0: bare Module.End mul_apply -> mul_apply_eq_comp; ℤ_[p] .property norm bound -> Padic.norm_int_le_one |
| `Modularity.Aut.JLLefschetz` | 4 | for Lean/Mathlib v4.36.0: set `=ᶠ` is now an Iff; `change … = …`/`propext` → `change … ↔ …` |
| `Modularity.Aut.JLQuatBase` | 1 | for Lean/Mathlib v4.36.0: Subgroup.Normal.conj_mem takes its instance implicitly |
| `Modularity.Aut.JLQuatCH` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Aut.LocalFourier` | 1 | for Lean/Mathlib v4.36.0: PadicInt.mem_subring_iff before building ℤ_[q] elements |
| `Modularity.Aut.LocalJacquet` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Modularity.Base` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Modularity.CNL.Basic` | 3 | for Lean/Mathlib v4.36.0: added imports for instances that no longer arrive transitively |
| `Modularity.CNL.Binary` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.LinearAlgebra.TensorProduct.Prod (TensorProduct.prodLeft) |
| `Modularity.CNL.ReducedBaseChange` | 1 | for Lean/Mathlib v4.36.0: bridge Ideal.jacobson ⊥ to Ring.jacobson |
| `Modularity.CNL.Tangent` | 1 | for Lean/Mathlib v4.36.0: added missing import Mathlib.RingTheory.HopkinsLevitzki |
| `Modularity.CNL.Trdeg` | 1 | for Lean/Mathlib v4.36.0: Subfield.closure_induction named argument p renamed to motive. |
| `Modularity.Classicality.CriterionFinite` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Algebra.Polynomial.Derivation for derivative' |
| `Modularity.Classicality.CriterionRelation` | 1 | for Lean/Mathlib v4.36.0: `coeff_monomial` now gives `Finsupp.single`; add `Finsupp.single_apply` to a `simpa` |
| `Modularity.Classicality.RecognizeCriterion` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Def.LocalFinish` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `Modularity.Def.LocalUpper` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (PadicInt.mem_subring_iff, h->ind) |
| `Modularity.Def.SelmerConstraint` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Modularity.Def.SelmerRay` | 1 | for Lean/Mathlib v4.36.0: deprecated padicValNat.eq_zero_of_not_dvd -> Nat.padicValNat_def + multiplicity_eq_zero_of_not_dvd |
| `Modularity.Def.SieveInvolutions` | 1 | for Lean/Mathlib v4.36.0: Subgroup.card_dvd_of_surjective takes the hom implicitly |
| `Modularity.Def.SieveLinearGroup` | 2 | for Lean/Mathlib v4.36.0: card_dvd_of_surjective takes the hom implicitly; _root_.zpow_mul under open Matrix |
| `Modularity.Def.SieveUpgrade` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Modularity.Def.Tangent` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Def.WildBound` | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Def.WildClassification` | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Def.WildGeneric` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Descent.Jacquet` | 4 | for Lean/Mathlib v4.36.0: `Subtype s` on a `Set` → `↥s` (Set is a structure) |
| `Modularity.Descent.Local` | 2 | for Lean/Mathlib v4.36.0: qualify Matrix.mul_apply and _root_.zpow_add_one under open Matrix |
| `Modularity.EC.Divisor` | 1 | for Lean/Mathlib v4.36.0: import OrderOfVanishing.DVR (module split) |
| `Modularity.EC.FiberwiseFlat` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Modularity.EC.LiftNil` | 2 | for Lean/Mathlib v4.36.0: nsmul_right_injective via IsAddTorsionFree.hasUniqueDiv |
| `Modularity.EC.MapFiber` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Modularity.EC.Multiplication` | 1 | for Lean/Mathlib v4.36.0: IsAddTorsionFree constructor now takes an AddCommute argument |
| `Modularity.EC.StalkTest` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Modularity.EC.TateEquation` | 4 | for Lean/Mathlib v4.36.0: locally erase RingHomClass.toLinearMapClassNNRat (typeclass timeout on Module ℚ≥0 of a subalgebra) |
| `Modularity.EC.TateRing` | 2 | for Lean/Mathlib v4.36.0: raised synthInstance.maxHeartbeats on two theorems (typeclass timeout on Module ℚ≥0 (D n)) |
| `Modularity.Euler` | 2 | for Lean/Mathlib v4.36.0: protected ArithmeticFunction.mul_apply qualified; strong_induction_on case h → ind. |
| `Modularity.GalEC.Unram` | 1 | for Lean/Mathlib v4.36.0: rewrite PadicInt.mem_subring_iff before a norm bound when building a ℤ_[q] element |
| `Modularity.Galois.AbsIrr` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Galois.Anti` | 7 | for Lean/Mathlib v4.36.0: explicit pow coercion step in exists_smallAt (whnf timeout), PadicInt.mem_subring_iff, finrank_eq_one_iff_of_ne_zero |
| `Modularity.Galois.UnitParam` | 1 | for Lean/Mathlib v4.36.0: PadicInt.mem_subring_iff before norm rewrites on ℤ_[p] subtype proofs |
| `Modularity.LLC.BOrdinary` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.LLC.CCusps` | 3 | for Lean/Mathlib v4.36.0: `closure_mono` with a projecting lambda split so the set is known first |
| `Modularity.LLC.CDomLocal` | 3 | for Lean/Mathlib v4.36.0: protected `Matrix.mul_apply` written in full (3 sites). |
| `Modularity.LLC.CExtension` | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `Modularity.LLC.CMoveExtension` | 3 | for Lean/Mathlib v4.36.0: state the subset passed to `Set.Countable.mono` in `good` (Set is a structure). |
| `Modularity.LLC.CPoints` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.Topology.Algebra.Module.Cardinality (for `Set.Countable.dense_compl`) |
| `Modularity.LLC.CScaled` | 2 | for Lean/Mathlib v4.36.0: cofinite set via eventually_cofinite; ext now reaches ℤ_[q] coercions (PadicInt.ext is @[ext]) |
| `Modularity.LLC.DPairCX` | 0 | for Lean/Mathlib v4.36.0: drop one `ext` after `convert!` (it now does set extensionality itself) |
| `Modularity.LLC.ELines` | 4 | for Lean/Mathlib v4.36.0: typed Set.Nonempty witness (Set is a structure) |
| `Modularity.LLC.ESpecialize` | 2 | for Lean/Mathlib v4.36.0: first_away unfolds T with `show` instead of rw [Set.mem_ofPred_eq] (Set membership drift) |
| `Modularity.LLC.LgDiscrete` | 2 | for Lean/Mathlib v4.36.0: qualify zpow_add and zpow_neg_one as _root_ (ambiguous with Matrix.*) |
| `Modularity.LLC.LgPrincipal` | 4 | for Lean/Mathlib v4.36.0: _root_ prefixes for zpow lemmas that clash with Matrix.* |
| `Modularity.Lower.Generators` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `Modularity.MatrixCentralizer` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Pat.BettiDivided` | 1 | for Lean/Mathlib v4.36.0: AddMonoidAlgebra.coeff dot notation for polynomial coefficients |
| `Modularity.Pat.BettiUpper` | 1 | for Lean/Mathlib v4.36.0: ℤ_[p] membership via Padic.norm_int_le_one |
| `Modularity.Pat.PulseSpot` | 1 | for Lean/Mathlib v4.36.0: protected `Polynomial.coeff_one_zero` qualified |
| `Modularity.Seed.Mild` | 1 | for Lean/Mathlib v4.36.0: drop explicit instance argument of Subgroup.Normal.conj_mem. |
| `Modularity.Switch.Descent` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Modularity.Switch.Off` | 10 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Modularity.Volume.Coeff` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Modularity.Volume.Det` | 2 | for Lean/Mathlib v4.36.0: strong-induction case `h` → `ind`; `pow_padicValNat_dvd` → `pow_multiplicity_dvd` (`padicValInt` now unfolds to `multiplicity`) |
| `MumfordTate.B.Epsilon` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.DetectorEcho` | 1 | for Lean/Mathlib v4.36.0: removed a trailing `tauto` that v4.36 `simp` makes redundant |
| `MumfordTate.CForms.DetectorReduction` | 1 | for Lean/Mathlib v4.36.0: PadicInt.mem_subring_iff before norm rewrite |
| `MumfordTate.CForms.Eichler` | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `MumfordTate.CForms.EichlerFourier` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MumfordTate.CForms.EichlerTransport` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MumfordTate.CForms.GroupGalois` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.GroupJoint` | 5 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.GroupLie` | 9 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.GroupVelocity` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.CForms.Trace` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.D.Proof` | 0 | for Lean/Mathlib v4.36.0: drop an `ext` after `convert` (convert now does set extensionality) |
| `MumfordTate.E.OrbitTheorem` | 3 | for Lean/Mathlib v4.36.0: `_root_.one_div_pow` and `Duality.vec` to avoid clashes with new `Matrix.*` names under `open Matrix` |
| `MumfordTate.Example.Shape` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.F.SensorProof` | 2 | for Lean/Mathlib v4.36.0: `_root_.` on `zpow_*` lemmas that clash with `Matrix.zpow_*` under `open Matrix` |
| `MumfordTate.F.Spectral` | 1 | for Lean/Mathlib v4.36.0: Polynomial.coeff_smul (now protected, deprecated) -> AddMonoidAlgebra.coeff_smul_apply |
| `MumfordTate.G.CrPure` | 4 | for Lean/Mathlib v4.36.0: mechanical renames (_root_.zpow) |
| `MumfordTate.G.Torsor` | 2 | for Lean/Mathlib v4.36.0: rewrite membership in connectedComponentIn_torsor via `show` (Set is a structure) |
| `MumfordTate.J.Common` | 4 | for Lean/Mathlib v4.36.0: mechanical renames (Normal.conj_mem instance argument); topology imports for CompactSpace (GL n R) |
| `MumfordTate.J.DepthBasic` | 2 | for Lean/Mathlib v4.36.0: qualify `_root_.zpow_neg` (clash with `Matrix.zpow_neg`); unfold `PadicInt.mem_subring_iff`. |
| `MumfordTate.L.ChartsAPI` | 3 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.L.Pert` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.L.SlotProof` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.L.Split` | 8 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.L.StretchInterlace` | 2 | for Lean/Mathlib v4.36.0: drop coeff_add already done by dsimp; Matrix.one_apply qualified |
| `MumfordTate.L.StretchProof` | 10 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply, h->ind) |
| `MumfordTate.L.TapeAlgebra` | 2 | for Lean/Mathlib v4.36.0: coeff_monomial now yields Finsupp.single; add Finsupp.single_apply to a simp set |
| `MumfordTate.L.WholeProof` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `MumfordTate.M.CuspSeries` | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `MumfordTate.M.MarkLineTrace` | 2 | for Lean/Mathlib v4.36.0: import the UFD/integrally-closed instances for MvPolynomial explicitly |
| `MumfordTate.M.MonoFrame` | 1 | for Lean/Mathlib v4.36.0: pass the source set to `subMap` explicitly in `Slice.point` (Set is a structure). |
| `MumfordTate.Refine.AllPull` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `MumfordTate.Refine.Cover` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (h->ind) |
| `MumfordTate.Refine.Free` | 3 | for Lean/Mathlib v4.36.0: renamed coeff_of to coeff_of' (Mathlib now has coeff_of with the condition flipped) |
| `MumfordTate.Refine.Narrow` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `MumfordTate.Refine.Sign` | 5 | for Lean/Mathlib v4.36.0: bridge DecidableEq instance mismatch on subtypes (LinearOrder vs Subtype) in erase_lower and δ_lower |
| `PadicLogarithms.Log.Exp` | 3 | for Lean/Mathlib v4.36.0: padicValNat Legendre lemmas -> multiplicity versions via Nat.padicValNat_def |
| `PadicLogarithms.Log.Series` | 3 | for Lean/Mathlib v4.36.0: padicValNat lemmas restated via multiplicity (Nat.padicValNat_def, pow_padicValNat_dvd → pow_multiplicity_dvd) |
| `PadicLogarithms.Obs.Balance` | 3 | for Lean/Mathlib v4.36.0: bridge Ideal.absNorm and Nat.card with Ideal.absNorm_eq_natCard |
| `PadicLogarithms.Torus.Binom` | 2 | for Lean/Mathlib v4.36.0: strong-induction case name, `Polynomial.coeff` to field notation. |
| `PadicLogarithms.Torus.Flow` | 4 | for Lean/Mathlib v4.36.0: `Polynomial.coeff` to field notation, coeff_pref proof, import CharZero.Infinite. |
| `PadicLogarithms.Torus.Moves` | 1 | for Lean/Mathlib v4.36.0: _root_.-qualified names clashing with Matrix (open Matrix) |
| `Shared.AGL.Tile` | 4 | for Lean/Mathlib v4.36.0: qualified protected Matrix.mul_apply; Rare.mono via Nat.card_le_card_of_injective |
| `Shared.AffineDimension` | 3 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Shared.AnalyticSard` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Shared.Batcher` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Shared.CohenMacaulay` | 6 | for Lean/Mathlib v4.36.0: explicit imports, renamed induction case, Jacobson-form updates |
| `Shared.Compound` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Shared.Grid.Disk` | 2 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Shared.Matrix.BlockUnitriangular` | 17 | for Lean/Mathlib v4.36.0: qualify protected Matrix.*_apply lemmas (one, mul, zero, add, smul, sub, neg). |
| `Shared.Matrix.UnitriangularGrowth` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Shared.ProdSwap` | 1 | for Lean/Mathlib v4.36.0: mechanical renames (Matrix.*_apply) |
| `Shared.SchemeFrobenius` | 1 | for Lean/Mathlib v4.36.0: wrap the right side of frobenius_pow in End.of (End is a structure now) |
| `Shared.Serre` | 1 | for Lean/Mathlib v4.36.0: import Mathlib.RingTheory.KrullDimension.Field |
| `Shared.SpecCycle` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Shared.SpectralBooks.Kernel` | 1 | for Lean/Mathlib v4.36.0: add Finsupp.single_apply next to coeff_monomial |
| `Shared.SpectralBooks.Rigidity` | 5 | for Lean/Mathlib v4.36.0: name the product set in crossingBound_closure_convexHull (Set is a structure) |
| `Shared.TaylorSeries` | 1 | for Lean/Mathlib v4.36.0: renamed the case `h` to `ind` in a `Nat.strong_induction_on` induction. |
| `Shared.TupleDiagram` | 1 | for Lean/Mathlib v4.36.0: mark `options` noncomputable (it uses the noncomputable `fiber`) |
| `Shared.UnramExt` | 2 | for Lean/Mathlib v4.36.0: import Ideal.IdempotentFG; Ring.mem_jacobson_iff via Ideal.jacobson_bot |
| `Shared.Wave` | 1 | for Lean/Mathlib v4.36.0: added Mathlib imports for moved declarations. |
| `Tensor.Diagonal.HostCargo` | 2 | for Lean/Mathlib v4.36.0: explicit Mathlib imports (Finset.Max, Order.Prod.Lex.Basic) |
| `Tensor.Dual.Multiplicity` | 3 | for Lean/Mathlib v4.36.0: name the metavariable set at two projecting lambdas (Set is a structure) |
| `Tensor.Robust.Twirl` | 1 | for Lean/Mathlib v4.36.0: replaced one `positivity` call by `Nat.cast_pos.mpr Fintype.card_pos`. |
| `Tensor.Sensor.Game` | 1 | for Lean/Mathlib v4.36.0: drop `ext` after `convert` on a set equality (convert now reaches membership itself) |
| `Tensor.Tropical.Object` | 1 | for Lean/Mathlib v4.36.0: induction case `h` renamed `ind` (Nat.strong_induction_on). |
| `Torsion.Lattice` | 4 | for Lean/Mathlib v4.36.0: old `IsLattice` (fg + spanning) is now `IsFullLattice`; `isLattice` proof rebuilt via `IsLattice.of_fg` |
