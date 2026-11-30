import QECLight

/-!
# Exercise E1: Pauli warm-up (solution)

Needs QECLean (`import QECLight`).
-/

open Quantum Quantum.StabilizerGroup
open Quantum.NQubitPauliGroupElement
open scoped Pauli

-- 1. XZZXI and XIXZZ anticommute on qubits 2 and 3: an even number, so they commute
example : σ[XZZXI] * σ[XIXZZ]
        = σ[XIXZZ] * σ[XZZXI] := by decide

-- 2. (X ⊗ Z)(Z ⊗ X) = (XZ) ⊗ (ZX) = (-iY) ⊗ (iY) = YY: the phase is +1
example : σ[XZ] * σ[ZX] = σ[YY] := by decide

-- 3. is false: XYZ and ZZZ anticommute on qubits 0 and 1, an even number,
--    so they commute
example : σ[XYZ] * σ[ZZZ]
        = σ[ZZZ] * σ[XYZ] := by decide

-- `decide` also proves that the original statement 3 is false
example : ¬ Anticommute σ[XYZ] σ[ZZZ] := by decide
