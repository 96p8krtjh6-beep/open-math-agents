import Mathlib

open Matrix

/-!
# Maximum dimension of a seven-qubit distance-two code

Formal statement of the problem `maximum-seven-qubit-distance-two-code`
(Open Quantum Problems A49).

The Hilbert space is `H = (ℂ^2)^{⊗7}`, represented by complex matrices of size
`128 × 128` whose rows and columns are indexed by `Fin 128`, the computational
basis states written as 7-bit strings. For each qubit `j` and each Pauli matrix
`A ∈ {X, Y, Z}`, the operator `A_j` acts as `A` on qubit `j` and as the identity
on the other six qubits. A code is the image of an orthogonal projector `P`
(`Pᴴ = P`, `P * P = P`); it detects every error acting on at most one qubit when
`P * A_j * P = c • P` for some scalar `c : ℂ`, for each of the 21 pairs `(j, A)`.
The scalars are unrestricted and the code may be impure or nonadditive.

Known bounds: Rains gives an upper bound `80/3` (hence rank at most `26`) and a
construction of dimension `24`. The maximum rank is therefore `24`, `25` or `26`;
Ganesan's dimension-`25` candidate has a nonzero compression residual and does
not settle the question.

The main theorem below is parameterized by the claimed rank `K`: proving it for
a given `K` means exhibiting an orthogonal projector of rank `K` satisfying all
21 scalar compression equations, and proving that every projector satisfying
those equations has rank at most `K`. Instantiating `K = 24`, `25` or `26`
thus gives the three possible resolutions of the problem. The existence proof
and the rank bound may use different arguments.
-/

noncomputable section

namespace MaximumSevenQubitDistanceTwoCode

/-- Complex matrices on the seven-qubit Hilbert space, indexed by `Fin 128`. -/
abbrev HilbertMatrix := Matrix (Fin 128) (Fin 128) ℂ

/-- The `j`-th bit of a computational basis state, as an element of `Fin 2`. -/
def bit (j : Fin 7) (s : Fin 128) : Fin 2 :=
  ⟨((s : ℕ) / 2 ^ (j : ℕ)) % 2, Nat.mod_lt _ (by decide)⟩

/-- Pauli `X` acting on qubit `j`: it flips the `j`-th bit of the basis state. -/
def pauliX (j : Fin 7) : HilbertMatrix :=
  fun s t => if (t : ℕ) = Nat.xor (s : ℕ) (2 ^ (j : ℕ)) then 1 else 0

/-- Pauli `Z` acting on qubit `j`: it is diagonal, with eigenvalue `(-1)^(bit j s)`. -/
def pauliZ (j : Fin 7) : HilbertMatrix :=
  fun s t => if s = t then (if bit j s = 0 then 1 else -1) else 0

/-- Pauli `Y` acting on qubit `j`: `Y = i * X * Z`. -/
def pauliY (j : Fin 7) : HilbertMatrix := I • (pauliX j * pauliZ j)

/-- `P` is an orthogonal projector: self-adjoint and idempotent. -/
def IsProjector (P : HilbertMatrix) : Prop :=
  Pᴴ = P ∧ P * P = P

/-- The scalar compression condition `P * A * P = c • P` for some `c : ℂ`. -/
def Compression (P A : HilbertMatrix) : Prop :=
  ∃ c : ℂ, P * A * P = c • P

/-- `P` detects every error acting on at most one qubit: the compression
condition holds for each of the 21 operators `X_j`, `Y_j`, `Z_j`. -/
def DetectsSingleQubitErrors (P : HilbertMatrix) : Prop :=
  (∀ j : Fin 7, Compression P (pauliX j)) ∧
    (∀ j : Fin 7, Compression P (pauliY j)) ∧
      (∀ j : Fin 7, Compression P (pauliZ j))

/-- The rank of a matrix, as the dimension of the range of its associated
linear map on `Fin 128 → ℂ`. For an orthogonal projector this equals its trace. -/
def rankOf (P : HilbertMatrix) : ℕ :=
  Module.finrank ℂ (LinearMap.range (Matrix.toLin' P))

/-- Claimed rank `K` of a seven-qubit distance-two code: there exists an
orthogonal projector of rank `K` detecting every single-qubit error, and every
orthogonal projector detecting every single-qubit error has rank at most `K`.
Proving this statement for `K = 24`, `25` or `26` settles the maximum-dimension
question of Open Quantum Problems A49. -/
theorem maximum_rank_claimed (K : ℕ) :
    (∃ P : HilbertMatrix, IsProjector P ∧ DetectsSingleQubitErrors P ∧ rankOf P = K) ∧
      ∀ P : HilbertMatrix, IsProjector P → DetectsSingleQubitErrors P → rankOf P ≤ K := by
  sorry

end MaximumSevenQubitDistanceTwoCode
