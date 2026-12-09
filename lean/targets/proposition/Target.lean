import Mathlib

open Matrix
open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

/-- The computational-basis coordinates of the hidden-matching state in Eq. (4). -/
noncomputable def AmiriArrazolaHiddenMatching.phi (n : ℕ) (x : Fin n → Fin 2) : Fin n → ℂ :=
  fun i => (Real.sqrt (n : ℝ) : ℂ)⁻¹ * (-1 : ℂ) ^ (x i).val

/-- The pure input density matrix of the state in Eq. (4). -/
noncomputable def AmiriArrazolaHiddenMatching.rho (n : ℕ) (x : Fin n → Fin 2) :
    CStarMatrix (Fin n) (Fin n) ℂ :=
  CStarMatrix.ofMatrix (Matrix.vecMulVec (AmiriArrazolaHiddenMatching.phi n x)
    (star (AmiriArrazolaHiddenMatching.phi n x)))

/-- Eq. (11) for a map with output factors ordered Y, Z. The two coordinate sums
are the partial traces over Z and Y, respectively. -/
noncomputable def AmiriArrazolaHiddenMatching.meanFidelity (n : ℕ)
    (Ψ : CompletelyPositiveMap (CStarMatrix (Fin n) (Fin n) ℂ)
      (CStarMatrix (Fin n × Fin n) (Fin n × Fin n) ℂ)) : ℝ :=
  (1 / (2 : ℝ) ^ n) * ∑ x : (Fin n → Fin 2),
    let φ := AmiriArrazolaHiddenMatching.phi n x
    let output := CStarMatrix.ofMatrix.symm (Ψ (AmiriArrazolaHiddenMatching.rho n x))
    let η : Matrix (Fin n) (Fin n) ℂ := fun a c => ∑ b, output (a, b) (c, b)
    let τ : Matrix (Fin n) (Fin n) ℂ := fun b d => ∑ a, output (a, b) (a, d)
    (((star φ ⬝ᵥ (η *ᵥ φ)).re + (star φ ⬝ᵥ (τ *ᵥ φ)).re) / 2)

/-- Amiri–Arrazola Eq. (21) for every physical channel and every positive even dimension. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 2 ≤ n → Even n →
    ∀ (Ψ : CompletelyPositiveMap (CStarMatrix (Fin n) (Fin n) ℂ)
        (CStarMatrix (Fin n × Fin n) (Fin n × Fin n) ℂ)),
      (∀ ρ : CStarMatrix (Fin n) (Fin n) ℂ, Matrix.trace (Ψ ρ) = Matrix.trace ρ) →
      AmiriArrazolaHiddenMatching.meanFidelity n Ψ ≤ (1 : ℝ) / 2 + 1 / (n : ℝ)
