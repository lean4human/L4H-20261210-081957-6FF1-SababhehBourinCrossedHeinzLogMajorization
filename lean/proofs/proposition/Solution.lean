-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Schatten.CrossedHeinzLogMajorization

open Matrix D5.S3.Quantum.Schatten
open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator

private theorem sortedSingularValue_eq_leftGram {n : ℕ}
    (M : Matrix (Fin n) (Fin n) ℂ) (i : Fin (Fintype.card (Fin n))) :
    singularValuesSorted M i =
      Real.sqrt ((isHermitian_mul_conjTranspose_self M).eigenvalues₀ i) := by
  calc
    singularValuesSorted M i = singularValuesSorted Mᴴ i :=
      (singularValuesSorted_conjTranspose M i).symm
    _ = _ := by
      simpa only [Matrix.conjTranspose_conjTranspose] using
        singularValuesSorted_eq_sqrt_eigenvalues_zero Mᴴ i

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn t ht ht1
  have classification :=
    D5.S3.Quantum.Schatten.CrossedHeinzLogMajorization.classify n hn t ht ht1
  change
    (∀ (A B : Matrix (Fin n) (Fin n) ℂ), A.PosSemidef → B.PosSemidef →
      ∀ (k : ℕ) (_ : 1 ≤ k) (hk : k ≤ n),
        (∏ i : Fin k,
          singularValuesSorted (SababhehBourinQ25.crossedHeinz t A B)
            ⟨i.val, by simpa using i.isLt.trans_le hk⟩) ≤
        (∏ i : Fin k, singularValuesSorted (A + B)
          ⟨i.val, by simpa using i.isLt.trans_le hk⟩)) ↔ n = 2 ∨ t = 1 / 2 at classification
  simpa only [SababhehBourinQ25.UniversalWeakLog, SababhehBourinQ25.prefixProduct,
    sortedSingularValue_eq_leftGram] using classification
