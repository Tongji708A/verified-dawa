import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace VerifiedDAWA.WorkloadBucketReformulation

/-- On a uniform bucket of `b` cells each equal to `c`, a query that overlaps
`a` of those cells has true answer `(a / b) * B_sum`, which equals `a * c`. -/
theorem proportional_overlap_exact_on_uniform_bucket (a b c : ℝ) (hb : b ≠ 0) :
    let B_sum := b * c
    (a / b) * B_sum = a * c := by
  dsimp
  field_simp [hb]

/-- Full overlap of a uniform bucket recovers the bucket sum exactly. -/
theorem full_overlap_recovers_bucket_sum (b c : ℝ) (hb : b ≠ 0) :
    (b / b) * (b * c) = b * c := by
  field_simp [hb]

/-- Compressing `4096` domain cells into `32` uniform buckets drops cubic
strategy optimization from `4096 ^ 3` to `32 ^ 3`, a factor of `2097152`. -/
theorem partition_compression_collapses_matrix_mechanism_cubic_cost :
    (4096 : ℕ) ^ 3 = 68719476736 ∧
      (32 : ℕ) ^ 3 = 32768 ∧
        (4096 : ℕ) ^ 3 / (32 : ℕ) ^ 3 = 2097152 := by
  decide

end VerifiedDAWA.WorkloadBucketReformulation
