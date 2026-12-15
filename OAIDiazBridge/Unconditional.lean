import Diaz.SFE
import OAI.NumberTheory.Transcendence.MixedTate.FourSpec
import OAI.NumberTheory.Transcendence.Proofs.JointPeriods
/-! Diaz's modulus conjecture, unconditionally, from OpenAI's proof of the four exponentials
conjecture (openai/math @ 0a7d702, Apache-2.0, ported to Lean/Mathlib v4.36).
The bridge lemmas are those of `Bridge.lean`, repeated here so this file stands alone.
Written by Claude (Anthropic). -/
namespace OAIDiazBridge

open OAI.NumberTheory.Transcendence

theorem mem_qbar_iff_mem_Qbar {a : ℂ} : a ∈ qbar ↔ a ∈ Diaz.Qbar := Iff.rfl

theorem mem_qbar_iff_isAlgebraic {a : ℂ} : a ∈ qbar ↔ IsAlgebraic ℚ a :=
  Diaz.mem_Qbar_iff

theorem linearIndependent_qbar_of_Qbar {a b : ℂ}
    (h : LinearIndependent (↥Diaz.Qbar) ![a, b]) : LinearIndependent (↥qbar) ![a, b] := by
  rw [LinearIndependent.pair_iff] at h ⊢
  intro s t hst
  have := h ⟨(s : ℂ), mem_qbar_iff_mem_Qbar.mp s.2⟩ ⟨(t : ℂ), mem_qbar_iff_mem_Qbar.mp t.2⟩ hst
  obtain ⟨h1, h2⟩ := this
  refine ⟨Subtype.ext ?_, Subtype.ext ?_⟩
  · exact congrArg Subtype.val h1
  · exact congrArg Subtype.val h2

theorem mem_span_of_mem_LogAlgTilde {z : ℂ} (hz : z ∈ Diaz.LogAlgTilde) :
    z ∈ Submodule.span qbar (insert 1 {z | Complex.exp z ∈ qbar}) := by
  induction hz using Submodule.span_induction with
  | mem x hx =>
    apply Submodule.subset_span
    rcases hx with rfl | hx
    · exact Set.mem_insert _ _
    · exact Set.mem_insert_of_mem _ (mem_qbar_iff_isAlgebraic.mpr hx)
  | zero => exact Submodule.zero_mem _
  | add x y _ _ hx hy => exact Submodule.add_mem _ hx hy
  | smul c x _ hx =>
    have := Submodule.smul_mem _ (⟨(c : ℂ), mem_qbar_iff_mem_Qbar.mpr c.2⟩ : qbar) hx
    exact this

theorem sfe_of_fourExponentials (h : OAI.NumberTheory.Transcendence.MixedTate.FourExponentials) :
    Diaz.StrongFourExponentials := by
  intro x₁ x₂ y₁ y₂ hx hy hall
  obtain ⟨i, j, hij⟩ := h.2 ![x₁, x₂] ![y₁, y₂]
    (linearIndependent_qbar_of_Qbar hx) (linearIndependent_qbar_of_Qbar hy)
  obtain ⟨h11, h12, h21, h22⟩ := hall
  apply hij
  fin_cases i <;> fin_cases j
  · exact mem_span_of_mem_LogAlgTilde h11
  · exact mem_span_of_mem_LogAlgTilde h12
  · exact mem_span_of_mem_LogAlgTilde h21
  · exact mem_span_of_mem_LogAlgTilde h22

/-- The strong four exponentials statement Diaz uses, with no hypothesis. -/
theorem strongFourExponentials : Diaz.StrongFourExponentials :=
  sfe_of_fourExponentials OAI.NumberTheory.Transcendence.MixedTate.FourExponentials.assembled

/-- Diaz's modulus conjecture, with no hypothesis. -/
theorem diazModulusConjecture : Diaz.DiazModulusConjecture :=
  Diaz.diaz_of_sfe strongFourExponentials

end OAIDiazBridge

#print axioms OAIDiazBridge.diazModulusConjecture
