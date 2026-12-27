import Mathlib
import OAI.NumberTheory.Transcendence.Exponential.Headline
import OAI.NumberTheory.Transcendence.Proofs.ExponentialAndLogarithmIndependence
/-! Diaz's modulus conjecture from the algebraic independence of logarithms of algebraic numbers (`LogAI`,
OpenAI's theorem; openai/math @ 0a7d702, Apache-2.0, ported to Lean/Mathlib v4.36).

If `exp u` were algebraic, so would be `exp ū`. Either `u` and `ū` are linearly independent over `ℚ`, hence
algebraically independent, against `u ū = |u|²`; or `u` is algebraic, against `LogAI` for `u` alone.

This file does not import the Diaz library. It needs 800 of the 5,984 OAI modules, because it goes to `LogAI`
directly and not through `Proofs/JointPeriods`. Oscar Bartra (GitHub: obartra) noticed that shortcut, for four exponentials:
https://gist.github.com/obartra/a2bdf4de217270dd7434cbbea6e8fea7
Written by Claude (Anthropic). -/

namespace OAIDiazBridge

open OAI.NumberTheory.Transcendence OAI.NumberTheory.Transcendence.Exponential ComplexConjugate

/-- Diaz's modulus conjecture from the algebraic independence of logarithms. -/
theorem diaz_of_logAI (h : LogAI.{0}) (u : ℂ) (hu : u ≠ 0) (hn : IsAlgebraic ℚ ((‖u‖ : ℝ) : ℂ)) :
    Transcendental ℚ (Complex.exp u) := by
  intro (he : IsAlgebraic ℚ (Complex.exp u))
  have hq : ∀ {z : ℂ}, IsAlgebraic ℚ z → z ∈ qbar := fun hz => mem_algebraicClosure_iff.2 hz
  have hcj : IsAlgebraic ℚ (Complex.exp (conj u)) := by
    rw [Complex.exp_conj]
    exact he.algHom (Complex.conjAe.toAlgHom.restrictScalars ℚ)
  have hmul : u * conj u = ((‖u‖ : ℝ) : ℂ) ^ 2 := by rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]; push_cast; rfl
  have htr : ¬ IsAlgebraic ℚ u := by
    intro hal
    have := h Unit (fun _ => u) (fun _ => hq he) (LinearIndependent.of_subsingleton () hu)
    exact this.transcendental () (isAlgebraic_algebraMap (⟨u, hq hal⟩ : qbar))
  by_cases hli : LinearIndependent ℚ ![u, conj u]
  · have := h (Fin 2) ![u, conj u] (fun i => by fin_cases i; exacts [hq he, hq hcj]) hli
    have h0 := (algebraicIndependent_iff.1 this)
      (MvPolynomial.X 0 * MvPolynomial.X 1 - MvPolynomial.C (⟨_, hq (hn.pow 2)⟩ : qbar)) (by
        simp only [map_sub, map_mul, MvPolynomial.aeval_X, MvPolynomial.aeval_C]
        exact sub_eq_zero.2 hmul)
    have h1 := congrArg (MvPolynomial.eval (fun _ => (0 : qbar))) h0
    simp only [map_sub, map_mul, MvPolynomial.eval_X, MvPolynomial.eval_C, map_zero, zero_mul, zero_sub, neg_eq_zero] at h1
    have h2 : ((‖u‖ : ℝ) : ℂ) ^ 2 = 0 := congrArg Subtype.val h1
    exact hu (by simpa using h2)
  · rw [LinearIndependent.pair_iff' hu] at hli
    push Not at hli
    obtain ⟨r, hr⟩ := hli
    have hr0 : (r : ℂ) ≠ 0 := by
      rintro h0
      rw [Rat.smul_def, h0, zero_mul] at hr
      exact hu (by simpa using hr.symm)
    refine htr (IsAlgebraic.of_pow (n := 2) two_pos ?_)
    have : u ^ 2 = ((r⁻¹ : ℚ) : ℂ) * ((‖u‖ : ℝ) : ℂ) ^ 2 := by
      rw [← hmul, ← hr, Rat.smul_def]; push_cast; field_simp
    rw [this]
    exact (isAlgebraic_algebraMap (R := ℚ) (A := ℂ) r⁻¹).mul (hn.pow 2)

/-- **Diaz's modulus conjecture**, with no hypothesis: if `u ≠ 0` and `|u|` is algebraic, then `exp u` is transcendental. -/
theorem diaz (u : ℂ) (hu : u ≠ 0) (hn : IsAlgebraic ℚ ((‖u‖ : ℝ) : ℂ)) : Transcendental ℚ (Complex.exp u) :=
  diaz_of_logAI LogAI.assembled u hu hn

end OAIDiazBridge

#print axioms OAIDiazBridge.diaz
