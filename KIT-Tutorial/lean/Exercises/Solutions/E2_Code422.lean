import QECLight

/-!
# Exercise E2: the [[4, 2, 2]] code (solution)

Needs QECLean (`import QECLight`).
-/

open Quantum Quantum.StabilizerGroup
open Quantum.NQubitPauliGroupElement
open scoped Pauli

namespace Code422

def presentation : StabilizerCode.Presentation 4 2 where
  hk := by decide
  generatorsList := [σ[XXXX], σ[ZZZZ]]
  generators_length := rfl
  generators_phaseZero := by decide
  generators_independent := by decide
  generators_commute := by decide

noncomputable def code : Code[[4, 2]] := presentation.toCode

-- XXII meets ZZZZ on two qubits, so it commutes with both checks, and it is not in
-- {IIII, XXXX, YYYY, ZZZZ} up to phase. Every weight-1 Pauli anticommutes with XXXX
-- or with ZZZZ, so no lighter logical operator exists.
theorem distance_two : HasCodeDistance code 2 :=
  presentation.hasCodeDistance_of_decide σ[XXII]
    (by decide +kernel) (by decide +kernel)

noncomputable def codeWithDistance : Code[[4, 2, 2]] where
  toStabilizerCode := code
  hasDistance := distance_two

-- other witnesses of weight 2
example : HasCodeDistance code 2 :=
  presentation.hasCodeDistance_of_decide σ[ZZII] (by decide +kernel) (by decide +kernel)

example : HasCodeDistance code 2 :=
  presentation.hasCodeDistance_of_decide σ[YYII] (by decide +kernel) (by decide +kernel)

example : HasCodeDistance code 2 :=
  presentation.hasCodeDistance_of_decide σ[IXIX] (by decide +kernel) (by decide +kernel)

end Code422

-- the library version of the same code: QEC/Stabilizer/Codes/Small/FourQubit_4_2_2.lean
#check FourQubit_4_2_2.stabilizerCodeWithDistance
