import QECLight

/-!
# Exercise E1: Pauli warm-up

Slide "Your Turn: Pauli Warm-Up". Replace each `sorry` by `decide`. Where
`decide` fails, read the message and fix the statement.

Needs QECLean: open this file in a checkout of QECLean after
`lake build QECLight`, or paste it over the whole contents of `Playground.lean`
in a Codespace.
-/

open Quantum Quantum.StabilizerGroup
open Quantum.NQubitPauliGroupElement
open scoped Pauli

-- 1. two checks of the five-qubit code
example : σ[XZZXI] * σ[XIXZZ]
        = σ[XIXZZ] * σ[XZZXI] := by sorry

-- 2. which phase: σ, iσ, -σ or -iσ?
example : σ[XZ] * σ[ZX] = -iσ[YY] := by sorry

-- 3. true or false?
example : Anticommute σ[XYZ] σ[ZZZ] := by sorry
