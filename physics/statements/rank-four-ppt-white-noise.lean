import Mathlib

/-!
Formal statement of the physics problem rank-four-ppt-white-noise: White-noise robustness of rank-four three-qubit PPT states
https://lefttosolve.com/physics/p/rank-four-ppt-white-noise

State the problem EXACTLY (same system, quantities, limits and conventions). The body of main stays `sorry`:
people review the statement word by word before any proof counts. Written by @96p8krtjh6-beep.

The problem asks: for every PPT density matrix rho on (C^2)^{otimes 3} of rank exactly four, is
(1 - lambda0) rho + lambda0 I_8/8 fully separable at lambda0 = 1 - 1/sqrt(2)?  The verification contract
accepts a proof of the universal assertion or of its negation; the theorem below states the negation
(the counterexample is rho = (I_8 + W/sqrt(3))/8 with W = X^{otimes 3} + Y^{otimes 3} + Z^{otimes 3},
which is PPT of rank four but whose white-noise mixture at lambda0 has witness value sqrt(3/2) > 1).
-/

namespace OMA.Physics.rank_four_ppt_white_noise

open Matrix Complex
open scoped Matrix Kronecker ComplexOrder
noncomputable section

abbrev Bit := Fin 2
abbrev Idx := Bit × Bit × Bit
abbrev Q := Matrix Bit Bit ℂ
abbrev M := Matrix Idx Idx ℂ
abbrev Vec := Bit → ℂ

/-- Partial transpose on qubit `k` (k = 0, 1, 2): `rho^{Gamma_k}_{i,j} = rho_{i[k<-j_k], j[k<-i_k]}`. -/
def pt (k : Fin 3) (A : M) : M := Matrix.of fun i j =>
  if k = 0 then A (j.1,i.2) (i.1,j.2)
  else if k = 1 then A (i.1,j.2.1,i.2.2) (j.1,i.2.1,j.2.2)
  else A (i.1,i.2.1,j.2.2) (j.1,j.2.1,i.2.2)

def ket (a : Vec) : Q := vecMulVec a (star a)
def unitVec (a : Vec) : Prop := ∑ i, ‖a i‖ ^ 2 = 1
def product (a b c : Vec) : M := ket a ⊗ₖ (ket b ⊗ₖ ket c)

/-- Fully separable: a finite convex combination of projectors |a⊗b⊗c⟩⟨a⊗b⊗c| with unit a, b, c. -/
def FullySeparable (A : M) : Prop :=
  ∃ (n : ℕ) (p : Fin n → ℝ) (a b c : Fin n → Vec),
    (∀ i, 0 ≤ p i) ∧ (∑ i, p i) = 1 ∧
    (∀ i, unitVec (a i) ∧ unitVec (b i) ∧ unitVec (c i)) ∧
    A = ∑ i, (p i : ℂ) • product (a i) (b i) (c i)

/-- White-noise mixture (1 - l) A + l I_8/8. -/
def mix (A : M) (l : ℝ) : M := ((1-l : ℝ) : ℂ) • A + ((l : ℂ)/8) • (1 : M)

/-- PPT across all three cuts: Hermitian positive semidefinite, trace one, and every partial
transpose positive semidefinite (`Matrix.PosSemidef` includes Hermitian). -/
def PPT (A : M) : Prop := A.PosSemidef ∧ A.trace = 1 ∧ ∀ k, (pt k A).PosSemidef

/-- The universal assertion of the problem, at lambda0 = 1 - 1/sqrt(2). -/
def whiteNoiseQuestion : Prop :=
  ∀ A : M, PPT A → A.rank = 4 → FullySeparable (mix A (1 - 1 / Real.sqrt 2))

theorem main : ¬ whiteNoiseQuestion := by
  sorry

end OMA.Physics.rank_four_ppt_white_noise
