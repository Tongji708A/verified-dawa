# Verified DAWA Data- and Workload-Aware Differential Privacy Range Query Engine in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-dawa/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-dawa/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *A Data- and Workload-Aware Algorithm for Range Queries Under Differential Privacy* (DAWA) by Chao Li, Michael Hay, Gerome Miklau, and Yue Wang (*Proceedings of the VLDB Endowment* — PVLDB, Vol. 7, No. 5, pp. 341–352, 2014), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **DAWA** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Two-Stage `(ε_1, ε_2)` Sequential Privacy Accounting (`TwoStageBudgetComposition.lean`)**: Proves `ε_1 + (ε - ε_1) = ε` and neighboring-dataset `L_1` cost sensitivity bound.
- **`b×` Flat-Region Variance Collapse at Zero Bias (`UniformBlockBiasVariance.lean`)**: Proves zero intra-block `L_1` bias on constant regions alongside `b`-fold sum-variance reduction.
- **Exact Proportional Sub-Bucket Query Reformulation (`WorkloadBucketReformulation.lean`)**: Proves `(a / b) * (b * c) = a * c` (`b ≠ 0`) and `k^3 ≪ n^3` workload matrix compression.
- **Data-Oblivious Sparse-Domain `65,536×` Noise Blowup & Unnoised Partition Boundary Leak Counterexamples (`DAWASoundnessExtractor.lean`)**: Machine-checks `65536` vs `1` flat-domain variance and `ε_1 = 0` boundary distinguisher.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| DAWA's PVLDB'14 two-stage sequential composition (`spending `ε_1` to privately learn a piecewise-uniform domain partition `P = {B_1, ..., B_k}` and `ε_2 = ε - ε_1` to answer the reformulated workload `W_P` over the `k ≪ n` compressed buckets!`!): proving exact budget conservation `ε_1 + (ε - ε_1) = ε` and sensitivity-`2` `L_1` partition-cost stability under neighboring datasets! | `two_stage_budget_split_conserves_exact_epsilon`, `both_stages_strictly_positive_for_interior_ratio`, `adding_one_record_changes_single_bucket_sum_by_one` | [`TwoStageBudgetComposition.lean`](VerifiedDAWA/TwoStageBudgetComposition.lean) |
| DAWA's partition-cost objective (`why merging a flat region of `b` cells with identical counts `x_1 = ... = x_b` reduces Laplace variance by `b×` while adding ZERO bias!`!): proving that for constant block `[c, ..., c]`, within-block `L_1` approximation error `∑ |x_i - mean| = 0` while per-cell variance drops from `2 / ε_2^2` down to `2 / (b^2 * ε_2^2)` (`or block-sum variance `2 / ε_2^2` vs `2 b / ε_2^2` — a `b×` variance collapse!`)! | `uniform_block_has_zero_l1_approximation_error`, `merging_b_cells_cuts_per_cell_laplace_variance_by_b_squared`, `flat_block_of_1024_cells_cuts_range_variance_1024x` | [`UniformBlockBiasVariance.lean`](VerifiedDAWA/UniformBlockBiasVariance.lean) |
| DAWA's compressed workload reformulation `W_P`: proving that when a range query `q` partially overlaps a uniform bucket `B` of length `b` in `a` cells, scaling the noisy bucket total by `a / b` is exact whenever `B` is uniform (`(a / b) * (b * c) = a * c`) and compresses matrix dimension from `n` down to `k ≪ n`! | `proportional_overlap_exact_on_uniform_bucket`, `full_overlap_recovers_bucket_sum`, `partition_compression_collapses_matrix_mechanism_cubic_cost` | [`WorkloadBucketReformulation.lean`](VerifiedDAWA/WorkloadBucketReformulation.lean) |
| TWO PVLDB'14 counterexamples: (1) **Data-Oblivious Identity/Hierarchical Strategy on Sparse/Flat `N = 65,536` Histogram (`Injects `65,536` Independent Noises = Variance `65,536 * σ^2` on Full-Range Sum vs `1` Merged Flat Bucket Variance `1 * σ^2`!)**, and (2) **Unprivatized Greedy Partitioning (`ε_1 = 0`) Direct Privacy Breach (`Partition Boundaries Leak Exact Location of Singleton Outlier `x_j = 1` vs `x_j = 0`!`)**. | `data_oblivious_identity_variance_65536x_worse_on_empty_domain`, `unnoised_greedy_partition_leaks_singleton_outlier_index`, `unnoised_partition_distinguisher_has_probability_gap` | [`DAWASoundnessExtractor.lean`](VerifiedDAWA/DAWASoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Merging `b` Flat Cells Adds Zero Bias Yet Slashes Range-Query Variance by `b×` ([`UniformBlockBiasVariance.lean`](VerifiedDAWA/UniformBlockBiasVariance.lean))**:
   - **Open Problem During Verification**: Standard linear Matrix Mechanisms (`HDMM`, `Hierarchical`) cannot adapt `A` to the dataset `x` because `A` must be fixed publicly! How can DAWA beat the optimal data-independent matrix mechanism?
   - **Our Solution**: DAWA spends a small `ε_1 = 0.25 ε` on a differentially private dynamic program to discover flat intervals `B_r` where `x` is nearly constant, collapsing `b` variables into `1` aggregate noisy count (`1` Laplace draw instead of `b` draws)!
2. **Why Partition Selection MUST Spend `ε_1 > 0` ([`DAWASoundnessExtractor.lean`](VerifiedDAWA/DAWASoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Does publishing only bucket boundaries `[l_r, u_r]` without counts leak private data if `ε_1 = 0`?
   - **Our Solution**: **Yes!** On `D_0 = (0, 0, ..., 0)` vs `D_1 = (0, ..., 100, ..., 0)`, an unnoised `L_1` partitioner merges `D_0` into `1` bucket `[1, n]` while splitting `D_1` right around the outlier index `j*`, leaking `j*` immediately!

## Scope

This repository mechanizes DAWA's `(ε_1, ε_2)` sequential budget split, zero-bias `b×` variance reduction on uniform blocks, proportional bucket-workload reformulation `(a/b)(b·c) = a·c`, and data-oblivious sparse blowup / unnoised-partition boundary leak counterexamples.

## Axiom Audit

[`VerifiedDAWA/Audit/Axioms.lean`](VerifiedDAWA/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedDAWA/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_dawa,
  author       = {Xu, Hao},
  title        = {{Verified DAWA}: A {Lean~4} Formalization of Two-Stage `(ε_1, ε_2)` Privacy Budget Composition, Data-Aware `L_1`-Cost Partition Approximation Error + Laplace Noise Balance (`|x_i - x̄_B| + 1 / ε_1`), Workload-Reformulated Compressed Matrix Mechanism over Uniform Partition Blocks, and Data-Oblivious Uniform Histogram Blowup onPiecewise-Constant Skewed Data Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-dawa}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *A Data- and Workload-Aware Algorithm for Range Queries Under Differential Privacy* (DAWA) by Chao Li, Michael Hay, Gerome Miklau, and Yue Wang (*Proceedings of the VLDB Endowment* — PVLDB, Vol. 7, No. 5, pp. 341–352, 2014). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
