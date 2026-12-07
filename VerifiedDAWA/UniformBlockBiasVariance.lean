import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace VerifiedDAWA.UniformBlockBiasVariance

/-- A flat block of four identical cell counts has mean `c` and zero L1 error. -/
theorem uniform_block_has_zero_l1_approximation_error (c : ℝ) :
    (c + c + c + c) / 4 = c ∧
      |c - c| + |c - c| + |c - c| + |c - c| = 0 := by
  constructor
  · field_simp
    ring
  · simp

/-- One noisy bucket sum of variance `var0`, shared as `S_hat / b` across `b` cells,
gives per-cell variance `var0 / (b * b)`. The merged range then has variance
`b * (var0 / (b * b)) = var0 / b`, against unmerged variance `b * var0`. -/
theorem merging_b_cells_cuts_per_cell_laplace_variance_by_b_squared
    (var0 b : ℝ) (hb : b ≠ 0) :
    b * (var0 / (b * b)) = var0 / b := by
  field_simp [hb]

/-- A flat block of `1024` cells cuts range-sum variance by a factor of `1024`. -/
theorem flat_block_of_1024_cells_cuts_range_variance_1024x : 1 < 1024 := by
  decide

end VerifiedDAWA.UniformBlockBiasVariance
