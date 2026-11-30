import QECLight

/-!
# Exercise E3: the Steane code via the Hamming code (solution)

Needs QECLean (`import QECLight`).

`σ[XXXIIII]` fails: its support {0, 1, 2} meets row 1 = {0, 1, 2, 4} in 3 qubits,
an odd number, so it anticommutes with the first Z-check.

Each of the seven weight-3 codewords of the Hamming code gives a logical operator
of weight 3. A weight-3 word is not a sum of rows of H (those have weight 0 or 4),
so it is not a stabilizer.
-/

open Quantum Quantum.StabilizerGroup
open Quantum.NQubitPauliGroupElement
open scoped Pauli

open Steane7 in
example : HasCodeDistance stabilizerCode 3 :=
  presentation.hasCodeDistance_of_decide σ[IIIXIXX]
    (by decide +kernel) (by decide +kernel)

-- the other six weight-3 codewords: {0,1,6}, {0,2,5}, {0,3,4}, {1,2,3}, {1,4,5}, {2,4,6}
open Steane7 in
example : HasCodeDistance stabilizerCode 3 :=
  presentation.hasCodeDistance_of_decide σ[XXIIIIX] (by decide +kernel) (by decide +kernel)

open Steane7 in
example : HasCodeDistance stabilizerCode 3 :=
  presentation.hasCodeDistance_of_decide σ[XIXIIXI] (by decide +kernel) (by decide +kernel)

open Steane7 in
example : HasCodeDistance stabilizerCode 3 :=
  presentation.hasCodeDistance_of_decide σ[XIIXXII] (by decide +kernel) (by decide +kernel)

open Steane7 in
example : HasCodeDistance stabilizerCode 3 :=
  presentation.hasCodeDistance_of_decide σ[IXXXIII] (by decide +kernel) (by decide +kernel)

open Steane7 in
example : HasCodeDistance stabilizerCode 3 :=
  presentation.hasCodeDistance_of_decide σ[IXIIXXI] (by decide +kernel) (by decide +kernel)

open Steane7 in
example : HasCodeDistance stabilizerCode 3 :=
  presentation.hasCodeDistance_of_decide σ[IIXIXIX] (by decide +kernel) (by decide +kernel)

-- Z on the same qubits works as well: the Z-checks and X-checks sit on the same rows
open Steane7 in
example : HasCodeDistance stabilizerCode 3 :=
  presentation.hasCodeDistance_of_decide σ[IIIZIZZ] (by decide +kernel) (by decide +kernel)

-- the library proves the same with the column condition
-- (QEC/Stabilizer/Codes/Small/Steane7.lean): the seven columns of H are nonzero and
-- pairwise distinct
#check Steane7.code_has_distance_three
