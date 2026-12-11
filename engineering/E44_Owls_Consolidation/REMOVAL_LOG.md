# E44 — Removal log (Owls, 2026-12-11)

- **Authority:** HQ "go E44 removal: R1–R18 only, never R19" plus the R20 addition, after Neon gate 1 = CLEAR FOR REMOVAL (`hq/E44_oversight/GATE1_NEON.md`, 4269287).
- **Done by:** ED (Owls). Raw run log, size list and check output: `_local/tmp/e44_ed/removal/`.

## Pre-checks (12:56 CT)

| Check | Result |
|---|---|
| live processes with cwd in the old paths (`/proc/*/cwd`) | none |
| open fds in the old paths (`/proc/*/fd`) | none |
| `/tmp/bqtf-*` re-listed | 24 dirs, the same as A12–A35 |
| `sha256sum -c` of `_local/old_clone_20261211/SHA256SUMS` | rc 0 (30,675 files) |
| `sha256sum -c` of `_local/outside_20261211/SHA256SUMS` | rc 0 (1,761 entries) |
| old clone worktrees (`git worktree list`) | main plus the 12 expected |

## Removed (all rc 0)

Sizes are `du -sb` taken just before removal.

| # | Path | Size (B) | Time (CT) | How |
|---|---|---|---|---|
| R1 | `~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/t3-2c33514b-20126978170fcaf4` | 358,244,552 | 13:00:27 | `git worktree remove --force` |
| R2 | `…/t3-2c836f33-b16c041b33b9c68c` | 357,582,663 | 13:00:29 | same |
| R3 | `…/t3-2fb7a876-f88e88f7d6310cd5` | 350,878,882 | 13:00:32 | same |
| R4 | `…/t3-358c100d-f93a06a259855aa7` | 349,627,540 | 13:00:35 | same |
| R5 | `…/t3-3f80a225-baeac462d53c1a23` | 351,009,523 | 13:00:36 | same |
| R6 | `…/t3-78b08b74-b5945b81dfc4bf25` | 349,534,058 | 13:00:38 | same |
| R7 | `…/t3-90cd5233-8cd17d8f9175b09d` | 350,188,068 | 13:00:40 | same |
| R8 | `…/t3-ab3bf680-f1e4d23f937dfc09` | 357,687,876 | 13:00:49 | same |
| R9 | `…/t3-c160b4ec-3a4c9df3fa5a1a82` | 350,888,059 | 13:00:51 | same |
| R10 | `…/t3-f6098f88-e31dc35cc235f122` | 349,495,388 | 13:00:52 | same |
| R11 | `…/w07-integration` | 349,630,786 | 13:00:54 | same |
| R12 | `~/bqtf-wt-e21` | 453,392,567 | 13:00:56 | same |
| R13 | `~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/` (empty parent) | 0 | 13:00:56 | `rmdir` |
| R14 | `~/Bayesian-Quantile-Trend-Filtering` (old clone, incl. `lean/.lake`) | 17,025,724,653 | 13:02:44 | `rm -rf` |
| R15 | `/tmp/claude-71711/-home-fb31-Bayesian-Quantile-Trend-Filtering` (A2) | 573,822,192 | 13:02:45 | `rm -rf` |
| R16 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-*` (A3–A11, 9 empty dirs) | 6,952 | 13:02:45 | `rm -rf` |
| R17 | `/tmp/bqtf-*` (A12–A35, 24 dirs) | 6,110 | 13:02:45 | `rm -rf` |
| R18 | `/tmp/Rtmp{AL0C6C,f4zsZI,oNZlqW,TgZsTa,ys8YMM,zZXDco}` (A36–A41) | 91,930,795 | 13:02:45 | `rm -rf` |

**R19** `/tmp/claude-71711/-home-fb31-BQTF-owls`: **not removed** (HQ ruling 12-11: tool-fixed exception).

### R20: old-path Claude CLI state (HQ addition)

1. After R14, no process had a cwd or open fd in these dirs.
2. The 12 `projects/` entries were copied with `cp -a` to `_local/claude_state_oldpaths_20261211/<config-dir>/projects/`. That is 601,242,538 B in 480 files, with `SHA256SUMS`.
3. Verification: per-dir sha256 lists equal source vs copy, 12/12 SAME, entry counts equal, and `sha256sum -c` OK.
4. The originals were then removed (about 13:04).
5. The cache entries (CLI logs) were not copied, per HQ. The 22 removals all returned rc 0.

| Path (under `~`) | Size (B) | Copied |
|---|---|---|
| `.claude/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering` | 230,030,864 | yes |
| `.claude/projects/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-2c33514b-…` | 4,962,588 | yes |
| `.claude-personal/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering` | 169,827,451 | yes |
| `.claude-personal/projects/-home-fb31--t3-worktrees-…-t3-2c836f33-…` | 14,290,826 | yes |
| `.claude-personal/projects/-home-fb31--t3-worktrees-…-t3-2f03b5af-…` | 668,442 | yes |
| `.claude-personal/projects/-home-fb31--t3-worktrees-…-t3-66a030ad-…` | 1,665,059 | yes |
| `.claude-personal/projects/-home-fb31--t3-worktrees-…-t3-b3b73c7a-…` | 1,255,023 | yes |
| `.claude-personal/projects/-home-fb31--t3-worktrees-…-t3-b6a12cf9-…` | 2,371,515 | yes |
| `.claude-personal/projects/-home-fb31--t3-worktrees-…-t3-ba3f1680-…` | 779,668 | yes |
| `.claude-personal/projects/-home-fb31--t3-worktrees-…-t3-da0b68b4-…` | 942,346 | yes |
| `.claude-personal/projects/-home-fb31--t3-worktrees-…-t3-f6098f88-…` | 14,223,743 | yes |
| `.claude-third/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering` | 160,127,516 | yes |
| `.cache/claude-cli-nodejs/-home-fb31-Bayesian-Quantile-Trend-Filtering` | 14,845,480 | no (logs) |
| `.cache/claude-cli-nodejs/-home-fb31--t3-worktrees-…-t3-{2c33514b,2c836f33,2f03b5af,66a030ad,b3b73c7a,b6a12cf9,ba3f1680,da0b68b4,f6098f88}-…` (9) | 362,233 total | no (logs) |

- **Protected, untouched:** `~/.claude-personal/projects/-home-fb31-BQTF-owls` (listing identical before and after).
- `~/.cache/claude-cli-nodejs/-home-fb31-BQTF-owls` is the live CLI log of the current path; kept.

### R21: `-home-fb31-BQTF-ops` dirs (HQ ruling 12-11)

Both dirs are named after the retired `~/BQTF-ops`. Before removal, no process had an fd or cwd in them.

| Path (under `~`) | Size (B) | Copied | Removed (CT) |
|---|---|---|---|
| `.claude-third/projects/-home-fb31-BQTF-ops` | 541,594 | yes, to `_local/claude_state_oldpaths_20261211/.claude-third/projects/` (3/3 entries; sha256 list equal; `SHA256SUMS` regenerated, now 481 files, `-c` OK) | 13:06:16, rc 0 |
| `.cache/claude-cli-nodejs/-home-fb31-BQTF-ops` | 23,000 (7 files) | no (logs; listing in `_local/tmp/e44_ed/removal/r21_cache_listing.txt`) | 13:06:16, rc 0 |

`check_single_folder.sh` now also scans `~/.claude*/projects` and `~/.cache/claude-cli-nodejs`; only `-home-fb31-BQTF-owls*` may match (Evidence 2b).
- **Left in place, for Felipe:** `~/fbstatsquant.github.io` (his website) and `~/.config/bvs-hq/owls/` (SMC's).

**Total removed:** 22,636,003,418 B (R1–R18 22,019,650,664 B; R20 616,352,754 B, of which 601,242,538 B is kept as a copy in `_local`).

## After removal

`check_single_folder.sh` (output in `_local/tmp/e44_ed/removal/check_after.txt`; after R21 and the widened script: `check_after_r21.txt`): **ITEM ZERO: PASS**, 0 FAIL both times. The archive sha256 checks were re-run inside it: old clone 30,675 files and outside 1,761 entries, both OK.

`ls -d ~/*` (13:05 CT): `Bayesian_Lin_Reg_GH_Owls Bayesian-Nonparametric-Lean-Library bnp bnp_analysis bnp_backups bnp_evidence bnp_gold bnp-graph-data bnp_quality bnp_stage1 bnp_tmp bnp_usage bnp_worktrees BQTF-owls C-Learning-and-Study CNN data envs fbstatsquant.github.io Feedforward-Neural-Networks Large-Prior-Official-Repo Large_Prior_Unofficial lean Linear-Algebra Linear-Regression Misc Open_Project Pandas phaseB_inbox Python-General R repo_backups scikit_learn_data Skills_and_Agents SMC-owls Stats-Learning- texmf tools Topology variety_inbox variety_transfer`. The only BQTF folder is `BQTF-owls`. `~/.t3/worktrees` holds `Bayesian-Nonparametric-Lean-Library` and `SMC-owls` only.
