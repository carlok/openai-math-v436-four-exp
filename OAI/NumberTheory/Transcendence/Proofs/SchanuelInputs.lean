module
-- Added by Claude (Anthropic): two theorems of openai/math 0a7d702, moved here unchanged from `Proofs/JointPeriods` and
-- `Proofs/ExponentialPi`. `Schanuel/Proof` uses nothing else from those two files, and does not need the 3,906 modules that only they bring in.

public import OAI.NumberTheory.Transcendence.MixedTate.Obstruction.RelaySpec
public import OAI.NumberTheory.Transcendence.Curves.Paths.Sheets
import OAI.NumberTheory.Transcendence.Curves.Paths.SheetBounds
import OAI.NumberTheory.Transcendence.MixedTate.Obstruction.RelayFinal
import OAI.NumberTheory.Transcendence.Proofs.CurvePeriodFoundations

/-! # The two theorems that the proof of Schanuel's conjecture takes from the assembly files -/

public section

theorem OAI.NumberTheory.Transcendence.MixedTate.Obstruction.Relay.Principle.assembled :
    OAI.NumberTheory.Transcendence.MixedTate.Obstruction.Relay.Principle :=
  @OAI.NumberTheory.Transcendence.MixedTate.Obstruction.Relay.assemblyStep

theorem OAI.NumberTheory.Transcendence.Curves.Line.PathSheets.assembled :
    OAI.NumberTheory.Transcendence.Curves.Line.PathSheets :=
  @OAI.NumberTheory.Transcendence.Curves.Line.PathSheets.assemblyStep
    (@OAI.NumberTheory.Transcendence.Curves.CurveComponents.assembled)
    (@OAI.NumberTheory.Transcendence.Curves.ProGalois.assembled)
