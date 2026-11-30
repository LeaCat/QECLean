import QECLight

/-!
# Exercise E2: the [[4, 2, 2]] code

Slide "Your Turn: The [[4,2,2]] Code".

1. Replace each `sorry`.
2. Replace `σ[XIII]` by a nontrivial logical operator of weight 2.
3. Package the result as a term of type `Code[[4, 2, 2]]`.

Models: the bit-flip code (`QEC/Stabilizer/Codes/Repetition/Three.lean`) and the
five-qubit code (`QEC/Stabilizer/Codes/Small/FiveQubit_5_1_3.lean`).

Hint: a logical operator commutes with XXXX and ZZZZ. Which weight-2 strings
meet ZZZZ on an even number of qubits?

Needs QECLean: open this file in a checkout of QECLean after
`lake build QECLight`, or paste it over the whole contents of `Playground.lean`
in a Codespace.
-/

open Quantum Quantum.StabilizerGroup
open Quantum.NQubitPauliGroupElement
open scoped Pauli

namespace Code422

def presentation : StabilizerCode.Presentation 4 2 where
  hk := by decide
  generatorsList := [σ[XXXX], σ[ZZZZ]]
  generators_length := sorry
  generators_phaseZero := sorry
  generators_independent := sorry
  generators_commute := sorry

noncomputable def code : Code[[4, 2]] := presentation.toCode

theorem distance_two : HasCodeDistance code 2 :=
  presentation.hasCodeDistance_of_decide σ[XIII]  -- wrong
    (by decide +kernel) (by decide +kernel)

end Code422
