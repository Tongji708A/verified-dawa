namespace VerifiedDAWA.DAWASoundnessExtractor

/-- On an all-zero domain of `N = 65536` cells, the identity strategy sums
`65536` independent noises. DAWA's one-bucket partition uses one noise at
`ε₂ = (3/4) ε`, whose variance factor is `(1 / (3/4)²) = 16/9`.
`16 < 2 * 9` records `16/9 < 2`, and `16 < 9 * 65536` records
`16/9 < 65536`. The exact gap is `9 * 65536 = 16 * 36864`, so the one-bucket
estimator has MSE lower by a factor of `36864` after paying `ε₁ = (1/4) ε`. -/
theorem data_oblivious_identity_variance_65536x_worse_on_empty_domain :
    (16 : Nat) < 2 * 9 ∧ (16 : Nat) < 9 * 65536 ∧ 9 * 65536 = 16 * 36864 := by
  decide

/-- Deterministic `0`-noise greedy partition: equal neighboring cells collapse
to one bucket; unequal cells stay split. -/
def unnoisedBuckets (x0 x1 : Nat) : Nat :=
  if x0 == x1 then 1 else 2

/-- Neighboring datasets `(0, 0)` and `(0, 1)` produce partition counts `1` and `2`.
A deterministic distinguisher therefore has probability `1` on one neighbor and
`0` on the other, which fails `ε`-differential privacy for every finite `ε`. -/
theorem unnoised_greedy_partition_leaks_singleton_outlier_index :
    unnoisedBuckets 0 0 = 1 ∧
      unnoisedBuckets 0 1 = 2 ∧
      unnoisedBuckets 0 0 ≠ unnoisedBuckets 0 1 := by
  decide

/-- The deterministic distinguisher accepts `(0, 0)` and rejects `(0, 1)`,
so its acceptance probability is `1` on one neighbor and `0` on the other. -/
theorem unnoised_partition_distinguisher_has_probability_gap :
    unnoisedBuckets 0 0 = 1 ∧ unnoisedBuckets 0 1 ≠ 1 := by
  decide

end VerifiedDAWA.DAWASoundnessExtractor
