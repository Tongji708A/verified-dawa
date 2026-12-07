import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace VerifiedDAWA.TwoStageBudgetComposition

/-- DAWA two-stage `(ε₁, ε₂)` split: `ratio · ε` for partitioning and `(1 - ratio) · ε` for answering. -/
theorem two_stage_budget_split_conserves_exact_epsilon (eps ratio : ℝ) :
    (ratio * eps) + ((1 - ratio) * eps) = eps := by
  ring

/-- An interior split ratio leaves a strictly positive privacy budget for both stages. -/
theorem both_stages_strictly_positive_for_interior_ratio
    {eps ratio : ℝ} (heps : 0 < eps) (hratio : 0 < ratio) (hratio_lt : ratio < 1) :
    0 < ratio * eps ∧ 0 < (1 - ratio) * eps := by
  exact ⟨mul_pos hratio heps, mul_pos (by linarith) heps⟩

/-- Adding one record changes a single histogram bucket sum by exactly one. -/
theorem adding_one_record_changes_single_bucket_sum_by_one (s : ℤ) :
    |(s + 1 : ℤ) - s| = 1 := by
  simp

end VerifiedDAWA.TwoStageBudgetComposition
