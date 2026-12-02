# theory/

**Status:** ACTIVE (T-11); T01–T10 are DONE. **Owner:** Theory. **Frozen for moves and renames** until T-11 closes (HQ, 2026-12-02), because running agents and the Lean notes cite these paths. Indexes and READMEs may be added. The map of the whole repository is `hq/REPO_MAP.md`.

The Theory department's proofs, audits, feasibility notes and the T-11 random-λ programme. One folder per task (`T-xx`). The paper's theorems are in `paper/`; the status of each theorem is in `THEOREM_INDEX.md`; the Lean proofs are in `lean/`.

## Start here

| I want | File |
|---|---|
| Which theorem is audited, Lean-verified, pre-review or open, and where its proof is | `THEOREM_INDEX.md` |
| The current random-λ work: the write-up, the round log, the hand-off | `T11_Random_Lambda/WRITEUP.tex`, `ROUND_LOG.md`, `HANDOFF_STATE.md` |
| The T-11 candidate priors against the owner's goals G1 and G2 | `T11_Random_Lambda/G1G2_CANDIDATES.md` |
| The plan that ties T-11 to the E-21 sampler pilot | `T11_Random_Lambda/ENG_THEORY_PLAN.md` |
| The owner's rules and goals | `hq/OWNER_RULES.md` |

## Tasks

| Folder | What | Status |
|---|---|---|
| `T01_Prior_Art/` | Prior-art search: nobody proves a contraction rate for our model | DONE |
| `T02_Syring_Martin/` | Feasibility read of Syring and Martin (2023) | DONE |
| `T03_Feasibility/` | Week-1 feasibility memo, statement drafts, numerical checks in `scratch/` | SUPERSEDED by T07 |
| `T04_Template_Sweep/` | Search for a proof template to copy | DONE |
| `T05_Proofs/` | Theorem B (oracle contraction under a global MGF condition), lemmas L2–L10 | DONE, fallback theorem, not in the paper |
| `T06_Alignment/` | The learned-σ and learned-λ programme (C, C*, V0T*, LB, J, H, …) | DONE, mostly AUDITED, not in the paper (scope rule W2) |
| `T07_Bayes_Thm3/` | Bayesian version of Padilla and Chatterjee's Theorem 3 = the paper's **Theorem 1** | DONE, AUDITED, Lean-verified |
| `T08_Joint_Feasibility/` | Can the rate extend to the joint non-crossing sampler? Yes | DONE |
| `T09_Joint_Theorem/` | The joint theorem = the paper's **Theorem 2** | DONE, AUDITED, Lean-verified |
| `T10_gr_positivity/` | Proof that the appendix constant g_r is positive | DONE |
| `T11_Random_Lambda/` | Random λ: oracle information, adaptivity, the prior on λ | ACTIVE, PRE-REVIEW (round R1 done, finalised text running) |

## Loose files

| File | What |
|---|---|
| `THEOREM_INDEX.md` | The theorem status reference. Other departments cite it |
| `ALIGNMENT_MEMO.md` | The 2026-11-23 memo asking whether the theorem's σ and λ match the method (the base of T06) |
| `TUESDAY_PLAN.md` | The 2026-11-24 attack plan (historical) |

## Made by

First commits: `1d40e99` (the E-03 move of `Theory/` to `theory/`), then one folder per task. T-11 started at `5efa1e9` (2026-12-01).
