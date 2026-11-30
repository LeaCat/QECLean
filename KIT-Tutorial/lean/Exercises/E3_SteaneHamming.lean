import QECLight

/-!
# Exercise E3: the Steane code via the Hamming code

Slide "Your Turn: Steane Code via Hamming Code". Replace `σ[XXXIIII]` by a
logical operator of weight 3. Lean then checks all 210 lighter Pauli strings.

The Steane code has X-checks and Z-checks on the rows of the Hamming
parity-check matrix

```
H = 1 1 1 0 1 0 0      (row 1: qubits 0, 1, 2, 4)
    1 1 0 1 0 1 0      (row 2: qubits 0, 1, 3, 5)
    1 0 1 1 0 0 1      (row 3: qubits 0, 2, 3, 6)
```

Hint: X on a set A of qubits commutes with all Z-checks iff every row of H meets
A evenly. So: find a codeword c with H c = 0 and weight 3.

Needs QECLean: open this file in a checkout of QECLean after
`lake build QECLight`, or paste it over the whole contents of `Playground.lean`
in a Codespace.
-/

open Quantum Quantum.StabilizerGroup
open Quantum.NQubitPauliGroupElement
open scoped Pauli

open Steane7 in
example : HasCodeDistance stabilizerCode 3 :=
  presentation.hasCodeDistance_of_decide σ[XXXIIII]
    (by decide +kernel) (by decide +kernel)
