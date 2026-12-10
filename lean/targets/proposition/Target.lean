import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/-- The crossed-Heinz sum with real spectral powers. -/
noncomputable def SababhehBourinQ25.crossedHeinz {n : ℕ} (t : ℝ)
    (A B : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  CFC.rpow A t * CFC.rpow B (1 - t) + CFC.rpow B t * CFC.rpow A (1 - t)

/-- Multiply the first k singular values in decreasing order, with multiplicities. -/
noncomputable def SababhehBourinQ25.prefixProduct {n : ℕ}
    (M : Matrix (Fin n) (Fin n) ℂ) (k : ℕ) (hk : k ≤ n) : ℝ :=
  ∏ i : Fin k,
    Real.sqrt ((isHermitian_mul_conjTranspose_self M).eigenvalues₀
      ⟨i.val, by simpa using i.isLt.trans_le hk⟩)

/-- Weak log-majorization for every positive semidefinite pair at fixed n and t. -/
def SababhehBourinQ25.UniversalWeakLog (n : ℕ) (t : ℝ) : Prop :=
  ∀ (A B : Matrix (Fin n) (Fin n) ℂ), A.PosSemidef → B.PosSemidef →
    ∀ (k : ℕ) (_ : 1 ≤ k) (hk : k ≤ n),
      SababhehBourinQ25.prefixProduct (SababhehBourinQ25.crossedHeinz t A B) k hk ≤
        SababhehBourinQ25.prefixProduct (A + B) k hk

/-- The classification asked for in Sababheh and Bourin's Question 2.5. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 2 ≤ n → ∀ (t : ℝ), 0 < t → t < 1 →
    (SababhehBourinQ25.UniversalWeakLog n t ↔ n = 2 ∨ t = 1 / 2)
