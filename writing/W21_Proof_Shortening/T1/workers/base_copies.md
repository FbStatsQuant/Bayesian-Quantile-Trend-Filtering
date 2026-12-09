# Baseline copies of base-library lemmas in `RandLam/` (for round four)

Made by the T1 lead on 2026-12-09 with a script that compares declaration statements as text (comments removed, whitespace collapsed, `rl_` prefixes removed). "Baseline" is commit `d8e7adc8` (before W21). "Statement at baseline" compares the baseline copy with the base lemma; "now" says what the copy is in the lead folder today.

| RandLam file | Copy (baseline name) | Base lemma | Base file | Statement at baseline | Lines of the copy at baseline | Now |
|---|---|---|---|---|---|---|
| `Denominator.lean` | `rl_Smul_sub_evidence` | `Smul_sub_evidence` | `BQTF/Denominator.lean` | identical | 5 | gone (merged or inlined by an earlier round, or moved) |
| `Denominator.lean` | `rl_l2norm_Asb_evidence` | `l2norm_Asb_evidence` | `BQTF/Denominator.lean` | identical | 12 | gone (merged or inlined by an earlier round, or moved) |
| `Denominator.lean` | `rl_empNorm_sub_evidence` | `empNorm_sub_evidence` | `BQTF/Denominator.lean` | identical | 8 | gone (merged or inlined by an earlier round, or moved) |
| `Denominator.lean` | `rl_evidence_set_data` | `evidence_set_data` | `BQTF/Denominator.lean` | identical | 87 | still there, 67 lines, statement changed in form by an earlier round |
| `Denominator.lean` | `rl_evidence_ell_abs` | `evidence_ell_abs` | `BQTF/Denominator.lean` | differs (adapted, or re-typeset) | 5 | still there, 4 lines, statement changed in form by an earlier round |
| `Denominator.lean` | `rl_evidence_average_bounds` | `evidence_average_bounds` | `BQTF/Denominator.lean` | identical | 124 | still there, 89 lines, statement changed in form by an earlier round |
| `Localization.lean` | `rl_lossHat_abs_le` | `lossHat_abs_le` | `BQTF/Localization.lean` | identical | 10 | gone (merged or inlined by an earlier round, or moved) |
| `Localization.lean` | `rl_lossExp_abs_le` | `lossExp_abs_le` | `BQTF/Localization.lean` | identical | 9 | gone (merged or inlined by an earlier round, or moved) |
| `Localization.lean` | `rl_local_sup_bdd` | `local_sup_bdd` | `BQTF/Localization.lean` | identical | 13 | gone (merged or inlined by an earlier round, or moved) |
| `Localization.lean` | `rl_local_ray_bound` | `local_ray_bound` | `BQTF/Localization.lean` | identical | 69 | still there, 65 lines, statement changed in form by an earlier round |
| `Localization.lean` | `rl_local_gamma_tail` | `local_gamma_tail` | `BQTF/Localization.lean` | identical | 65 | still there, 39 lines, statement changed in form by an earlier round |
| `Localization.lean` | `rl_norm_NT_le_empNorm` | `norm_NT_le_empNorm` | `BQTF/Localization.lean` | identical | 14 | still there, 9 lines, statement identical to base |
| `Localization.lean` | `rl_local_mass_emp` | `local_mass_emp` | `BQTF/Localization.lean` | identical | 45 | gone (merged or inlined by an earlier round, or moved) |
| `Localization.lean` | `rl_local_mass_tv` | `local_mass_tv` | `BQTF/Localization.lean` | identical | 82 | gone (merged or inlined by an earlier round, or moved) |
| `Main.lean` | `measurable_eval` | `measurable_eval` | `BQTF/Main.lean` | identical | 4 | gone (merged or inlined by an earlier round, or moved) |
| `Main.lean` | `measurableSet_farSet` | `measurableSet_farSet` | `BQTF/Main.lean` | identical | 7 | gone (merged or inlined by an earlier round, or moved) |
| `Main.lean` | `measurableSet_Eshell` | `measurableSet_Eshell` | `BQTF/Main.lean` | identical | 11 | gone (merged or inlined by an earlier round, or moved) |
| `Main.lean` | `farSet_subset_shells` | `farSet_subset_shells` | `BQTF/Main.lean` | identical | 42 | still there, 28 lines, statement identical to base |
| `Main.lean` | `shell_ratio_bound` | `shell_ratio_bound` | `BQTF/Main.lean` | differs (adapted, or re-typeset) | 118 | still there, 63 lines, statement changed in form by an earlier round |
| `Main.lean` | `dyadic_decay` | `dyadic_decay` | `BQTF/Main.lean` | identical | 34 | still there, 26 lines, statement identical to base |
| `Main.lean` | `score_constant_bound` | `score_constant_bound` | `BQTF/Main.lean` | identical | 20 | gone (merged or inlined by an earlier round, or moved) |
| `PriorWindow.lean` | `rl_smallBall_rate_bound` | `smallBall_rate_bound` | `BQTF/PriorMass.lean` | differs (adapted, or re-typeset) | 42 | gone (merged or inlined by an earlier round, or moved) |
| `PriorWindow.lean` | `rl_neg_log_toReal_le` | `neg_log_toReal_le` | `BQTF/PriorMass.lean` | identical | 11 | gone (merged or inlined by an earlier round, or moved) |
| `Reduction.lean` | `rl_checkLoss_mul` | `checkLoss_mul` | `BQTF/Scale/Posterior.lean` | identical | 7 | still there, 6 lines, statement identical to base |
| `Reduction.lean` | `rl_postWeight_scale` | `postWeight_scale` | `BQTF/Scale/Posterior.lean` | identical | 26 | still there, 11 lines, statement identical to base |
| `Reduction.lean` | `rl_lossΔ_smul_le` | `lossΔ_smul_le` | `BQTF/Reduction.lean` | identical | 15 | still there, 13 lines, statement identical to base |
| `Reduction.lean` | `rl_measurableSet_farSet` | `measurableSet_farSet` | `BQTF/Main.lean` | identical | 10 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `shell_size` | `shell_size` | `BQTF/Shells.lean` | identical | 69 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `shell_score_decomp` | `shell_score_decomp` | `BQTF/Shells.lean` | identical | 33 | still there, 22 lines, statement identical to base |
| `Shells.lean` | `l2sq_nonneg_shell` | `l2sq_nonneg_shell` | `BQTF/Shells.lean` | identical | 3 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `measurableSet_shell` | `measurableSet_shell` | `BQTF/Shells.lean` | identical | 11 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `measurable_score_vector` | `measurable_score_vector` | `BQTF/Shells.lean` | identical | 6 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `measurableSet_shell_score` | `measurableSet_shell_score` | `BQTF/Shells.lean` | identical | 15 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `inv_one_sub_le_exp` | `inv_one_sub_le_exp` | `BQTF/Shells.lean` | identical | 10 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `Qlam_score_bound` | `Qlam_score_bound` | `BQTF/Shells.lean` | identical | 23 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `shell_score_integral` | `shell_score_integral` | `BQTF/Shells.lean` | identical | 102 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `shell_score_sizes` | `shell_score_sizes` | `BQTF/Shells.lean` | differs (adapted, or re-typeset) | 172 | gone (merged or inlined by an earlier round, or moved) |
| `Shells.lean` | `shell_average` | `shell_average` | `BQTF/Shells.lean` | identical | 140 | gone (merged or inlined by an earlier round, or moved) |

Baseline lines of the copies with an identical statement: 1142.

Notes.

- `measurableSet_farSet`, `measurableSet_Eshell`, `measurable_score_sub` and `measurableSet_OmegaZeta` are now public lemmas at the end of `RandLam/Interfaces.lean` (the Theorem 2 files use them). Leave those four where they are.
- "differs" does not always mean a different lemma: check by reading both. `rl_evidence_ell_abs` differs only because `RandLam` has its own `ell`, so the copy writes `BQTF.ell`.
- Base lemmas that have no copy in `RandLam/` may still be useful; list the private lemmas of a base file with `grep -n "^private theorem" BQTF/<File>.lean`.
