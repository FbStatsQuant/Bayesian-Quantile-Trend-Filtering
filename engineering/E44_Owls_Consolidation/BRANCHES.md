# E44 — Archive branches of the old clone

2026-12-11. Pushed by ED (Engineering head) on 2026-12-11; listed by E44.

- **Where:** on origin, as `refs/heads/archive/oldclone-*-20261211` (24 branches), plus `archive/owls-old-clone-T11-20261211` (the old `main`).
- **Restore one:** `git fetch origin archive/oldclone-X-20261211 && git switch -c X FETCH_HEAD`, where X is the source branch name.
- **Full history:** the git bundle `_local/old_clone_20261211/git/old_clone_all_20261211.bundle` holds all 34 local heads and 475 `refs/t3/*` checkpoints.

## Table 1 — Archived branches (24 oldclone + T11 = 25 rows)

Checked in the old clone: source `refs/heads/<src>` tip equals the origin archive tip for all 25 rows. N = `git rev-list --count <tip> ^origin/main`. For the last five rows, the push log showed 0 unpushed commits (they were already in other archives). N here is against origin main, so it is larger.

| # | archive branch | source branch | tip | date | commits not on origin/main | match | what it held |
|---|---|---|---|---|---|---|---|
| 1 | archive/oldclone-backup-sol-w1-assembly-before-rebase-20261211 | backup/sol-w1-assembly-before-rebase | 8dca542 | 2026-11-25 | 4 | MATCH | Sol W1 Lean assembly saved before a rebase: posterior evidence, localization, shell bounds (lean/BQTF/Asym/). |
| 2 | archive/oldclone-e21-hier-lambda-20261211 | e21-hier-lambda | 73dd7d4 | 2026-12-02 | 16 | MATCH | E-21 hierarchical lambda: P4 and Effective P4 priors, fit() prototype, cap fix, null-space Gibbs block (engineering/E21_Hier_Lambda/). |
| 3 | archive/oldclone-t3-confirm-w08-revision-20261211 | t3/confirm-w08-revision | fe3da6f | 2026-11-26 | 1 | MATCH | W-08 second-revision confirmation note (writing/W08_Repo/CONFIRM_SOL.md). |
| 4 | archive/oldclone-t3-efron-stein-inequality-20261211 | t3/efron-stein-inequality | 41c19dd | 2026-11-26 | 1 | MATCH | Lean one-sided Efron–Stein (BQTF.Prob.EfronStein) and progress log. |
| 5 | archive/oldclone-t3-efron-stein-inequality-1-20261211 | t3/efron-stein-inequality-1 | 532ef3c | 2026-11-25 | 1 | MATCH | Earlier Lean one-sided Efron–Stein attempt (efronStein_oneSided) and progress log. |
| 6 | archive/oldclone-t3-formalize-lean-proofs-20261211 | t3/formalize-lean-proofs | 60af238 | 2026-11-26 | 24 | MATCH | Lean Theorem 2 J1/J2 (Joint.Product, Joint.Conditioning), skeleton merges, Neon-A prep notes (lean/BQTF/Joint/). |
| 7 | archive/oldclone-t3-prove-checkloss-score-lemmas-20261211 | t3/prove-checkloss-score-lemmas | d6e621c | 2026-11-26 | 16 | MATCH | Lean Theorem 2 J3 (Gap) and J4 (SupNorm), with Efron–Stein and contraction wiring (lean/BQTF/Joint/). |
| 8 | archive/oldclone-t3-prove-contraction-principle-20261211 | t3/prove-contraction-principle | 1aba014 | 2026-11-25 | 1 | MATCH | Lean Ledoux–Talagrand contraction_abs (BQTF.Prob.Contraction). |
| 9 | archive/oldclone-t3-prove-eckart-young-bound-20261211 | t3/prove-eckart-young-bound | 84f23e3 | 2026-11-25 | 1 | MATCH | Lean Eckart–Young–Mirsky Frobenius tail bound (BQTF.Lin.EckartYoung). |
| 10 | archive/oldclone-t3-prove-prekopa-laplace-20261211 | t3/prove-prekopa-laplace | cfff45c | 2026-11-25 | 2 | MATCH | Lean 1-D Brunn–Minkowski, Prekopa–Leindler, and prekopa_laplace (lean/BQTF/Shift/PrekopaLaplace/). |
| 11 | archive/oldclone-t3-prove-reduction-prior-mass-20261211 | t3/prove-reduction-prior-mass | 7265e3e | 2026-11-25 | 2 | MATCH | Lean contraction reduction to unit scale and prior mass bound (BQTF/Prior/, BQTF/Scale/). |
| 12 | archive/oldclone-t3-review-w08-proposal-20261211 | t3/review-w08-proposal | 96ca838 | 2026-11-26 | 1 | MATCH | W-08 repository proposal review note (writing/W08_Repo/REVIEW_SOL.md). |
| 13 | archive/oldclone-t3-rewrite-appendix-d-e-20261211 | t3/rewrite-appendix-d-e | 96ec612 | 2026-11-26 | 4 | MATCH | W-07 paper Appendix D and E rebuild, with rounding script (paper/sections/). |
| 14 | archive/oldclone-t3-rewrite-pmala-appendix-20261211 | t3/rewrite-pmala-appendix | deb1276 | 2026-11-26 | 2 | MATCH | W-07 Appendix C (Bayesian-PMALA computational details) rebuild and worker report. |
| 15 | archive/oldclone-t3-sol-w1-assembly-20261211 | t3/sol-w1-assembly | b250ada | 2026-11-26 | 5 | MATCH | Sol W1 Lean assembly: posterior evidence, localization, shell bounds, Theorem 1 deps (lean/BQTF/Asym/). |
| 16 | archive/oldclone-t3-sol-w2-shift-width-20261211 | t3/sol-w2-shift-width | e9477b2 | 2026-11-26 | 8 | MATCH | Sol W2 Lean shift width: Rademacher width bound, quadratic shift, prior mass and contraction reduction (lean/BQTF/Shift/). |
| 17 | archive/oldclone-t3-thm2-integration-20261211 | t3/thm2-integration | 41244d8 | 2026-11-26 | 49 | MATCH | Theorem 2 integration branch: Lean J5–J7 (lean/BQTF/Joint/) and merges of the solP1, solP2 and neonC branches. |
| 18 | archive/oldclone-t3-w08-independent-recheck-20261211 | t3/w08-independent-recheck | f169457 | 2026-11-26 | 1 | MATCH | W-08 independent re-check of the repository proposal (writing/W08_Repo/RECHECK_SOL.md). |
| 19 | archive/oldclone-w07-integration-20261211 | w07-integration | 973890f | 2026-11-26 | 7 | MATCH | W-07 integration: App C, D, E fixes after Sol audit (paper/sections/, writing/W07_Appendix/). |
| 20 | archive/oldclone-t3-thm2-solP2-j7-20261211 | t3/thm2-solP2-j7 | f83c67f | 2026-11-26 | 41 | MATCH | Theorem 2 Sol P2 branch: J1–J4 and J7 assembly, build audit (lean/BQTF/Joint/). Pushed after the batch. |
| 21 | archive/oldclone-t3-thm2-solP1-j5-20261211 | t3/thm2-solP1-j5 | dbefa63 | 2026-11-26 | 41 | MATCH | Theorem 2 Sol P1 branch: J5 sup-norm scale reduction, build audit (lean/BQTF/Joint/). Pushed after the batch. |
| 22 | archive/oldclone-t3-thm2-neonC-j6-20261211 | t3/thm2-neonC-j6 | 2f292e6 | 2026-11-26 | 40 | MATCH | Theorem 2 Neon-C branch: J6 Joint/Transfer and progress log (lean/BQTF/Joint/). Pushed after the batch. |
| 23 | archive/oldclone-t3-theorem-two-skeleton-20261211 | t3/theorem-two-skeleton | d9d189e | 2026-11-26 | 3 | MATCH | Theorem 2 Lean skeleton: statements, sorry stubs, Astra audit doc fixes (lean/docs/statements.md). Pushed after the batch. |
| 24 | archive/oldclone-t3-prove-main-theorem-20261211 | t3/prove-main-theorem | 8b10d87 | 2026-11-25 | 1 | MATCH | Lean single-quantile posterior contraction theorem (lean/BQTF/Asym/). Pushed after the batch. |
| 25 | archive/owls-old-clone-T11-20261211 | main (old clone) | e7effe3 | 2026-12-02 | 34 | MATCH | T11 random-lambda paper work: WRITEUP fold-ins, PAPER_STATEMENT, Astra verify and audit rounds, ledger (theory/T11_Random_Lambda/). |

## Table 2 — Local branches not archived (10)

Each of these has N = 0 (already on origin main), except `main`. Its commits are archived as row 25 (T11).

| local branch | tip | N | where its commits already are |
|---|---|---|---|
| main | e7effe3 | 34 | origin/archive/owls-old-clone-T11-20261211 (row 25) |
| t3/audit-warmup-claims | 5c9627f | 0 | origin/main |
| t3/e01-watchdog-alert | 72f8d05 | 0 | origin/main |
| t3/general-scale-supnorm | 28ef92d | 0 | origin/main |
| t3/joint-theorem-final-assembly | 28ef92d | 0 | origin/main |
| t3/joint-transfer-bound | 28ef92d | 0 | origin/main |
| t3/lean-formalization-polish | f64025a | 0 | origin/main |
| t3/paper-appendix-reaudit | 33064bc | 0 | origin/main |
| t3/review-readme-hero | 1711261 | 0 | origin/main |
| t3/rewrite-air-quality-application | d0676fd | 0 | origin/main |

Counts: 24 source branches + `main` = 25 archived; 34 local − 24 = 10 not archived (including `main`, which is archived as T11).

## Commands

Run in the old clone (`OLD=~/Bayesian-Quantile-Trend-Filtering`). All read-only.

```
git -C $OLD rev-parse refs/heads/<src> refs/remotes/origin/archive/oldclone-<src with / as ->-20261211
git -C $OLD log -1 --format=%cs <tip>
git -C $OLD rev-list --count <tip> ^refs/remotes/origin/main
git -C $OLD log --oneline <tip> ^refs/remotes/origin/main
git -C $OLD diff --stat --dirstat=files,10 $(git -C $OLD merge-base <tip> refs/remotes/origin/main) <tip> | tail -5
git -C $OLD branch -r --contains <tip>          # then keep the origin/ refs
git -C $OLD for-each-ref --format='%(refname:strip=2)' refs/heads   # local list (34)
git bundle list-heads _local/old_clone_20261211/git/old_clone_all_20261211.bundle   # bundle refs (565 lines)
```

## Reflog-only commits (16), pinned in the old clone and bundled

- 16 commits were reachable only from reflogs (no branch, tag or `refs/t3` ref pointed at them).
- E44 pinned each as `refs/oldclone-reflog/01` … `/16` in the old clone on 2026-12-11. This added refs only.
- The bundle `old_clone_all_20261211.bundle` carries them. The list with SHA, date and subject is `_local/old_clone_20261211/git/reflog_pins.tsv`.
- 15 are pre-rebase E-18 paper commits of 2026-11-26 (`5d8aa60`, `83d57b8`, …); they appear in pairs (each rebase left two copies). 1 is `2f04ff7` "Review W-08 repository proposal".
- They are not pushed to origin. Restore one: `git fetch <bundle> refs/oldclone-reflog/NN && git switch -c tmp FETCH_HEAD`.
