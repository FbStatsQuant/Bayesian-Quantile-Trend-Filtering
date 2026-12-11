# E44 — BQTF traces on Owls outside `~/BQTF-owls`

- **Date:** 2026-12-11. **Survey:** Sonnet worker, read-only; **decisions, copies and checks:** E44 lead.
- **Rule:** P18 (`hq/OWNER_RULES.md`). Felipe 12-11: "there cannot be more than 1 bqtf folder when done". For BQTF content, "when in doubt, keep" means keep it inside `~/BQTF-owls/_local/`, copied and sha-verified, with the original on the removal list.
- **Classes:** (a) BQTF content: copied under `_local/outside_20261211/` now, original on the removal list; (b) tool-fixed exception, pointer only; (c) another project or unclear owner: listed, left alone.
- **Copy:** `~/BQTF-owls/_local/outside_20261211/` mirrors each origin path without the leading `/` (e.g. `/tmp/RtmpAL0C6C` → `_local/outside_20261211/tmp/RtmpAL0C6C`). 713 M, 1,761 files (1,758 copied + 2 extracts + README.md), 47 symlinks kept as symlinks (not hashed). `SHA256SUMS` there: 1,761 lines, `sha256sum -c` OK. Source sha of the 41 items: 1,758 / 1,758 OK against the copy.

## 1. Result in one table

| Class | Count | What |
|---|---|---|
| (a) copied, original to remove | 41 `/tmp` items | 2 Claude session-scratch dirs with content, 9 empty Claude session dirs of old worktrees, 24 `/tmp/bqtf-*` dirs (23 empty + 1 with 1 file), 6 `/tmp/Rtmp*` Rcpp caches of BQTF code |
| (a) extract copied, original left | 2 files | BQTF lines of the shared BVS-HQ guard logs (`~/.config/bvs-hq/owls/{jobs.log,guard.log.1}`; 1,317 + 67 lines) → `_local/outside_20261211/extracts/`. The logs belong to the BVS HQ guard; never edited. |
| old clone (E44 main work) | 1 + 12 worktrees | `~/Bayesian-Quantile-Trend-Filtering`, `~/bqtf-wt-e21`, 11 under `~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/`; see `INVENTORY.md` §10 |
| (b) pointer only | see §4 | Claude memory/project dirs, Claude CLI caches, `~/.t3` state, ssh/gh/git config |
| (c) left, for Felipe | 5 | see §3 |
| not found | — | no `~/lean-build`, no `/tmp/e39code*`, nothing in crontab or user timers, nothing BQTF in `~/_hq_leancheck` (BVS worktree), `~/lean` (BNP), `~/repo_backups` (BNP), `~/data` (literature pilot), `~/tools`, `~/envs` |

## 2. Removal list (class a) — **removed 12-11 13:02 CT (A2–A41); A1 kept. See `REMOVAL_LOG.md`.**

Remove only after HQ's go, after `cd ~/BQTF-owls/_local/outside_20261211 && sha256sum -c --quiet SHA256SUMS` exits 0, A1 is not removed (HQ ruling 12-11: tool-fixed exception, see §4).

| # | Path | Size (B) | Files | Note |
|---|---|---|---|---|
| A1 | `/tmp/claude-71711/-home-fb31-BQTF-owls` | 72375651 | 169 | **NOT REMOVED** (HQ ruling 12-11): live harness scratch, tool-fixed exception (class b, §4); snapshot copied 12-11 |
| A2 | `/tmp/claude-71711/-home-fb31-Bayesian-Quantile-Trend-Filtering` | 573822192 | 1476 | copied |
| A3 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-2c33514b-20126978170fcaf4` | 4986 | 0 | empty dirs only |
| A4 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-2c836f33-b16c041b33b9c68c` | 254 | 0 | empty dirs only |
| A5 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-2f03b5af-0643efcc18b799d6` | 194 | 0 | empty dirs only |
| A6 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-66a030ad-eb3cfa2704fd6a94` | 268 | 0 | empty dirs only |
| A7 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-b3b73c7a-6004dfd5089759dc` | 194 | 0 | empty dirs only |
| A8 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-b6a12cf9-d63ff9fff074d09a` | 194 | 0 | empty dirs only |
| A9 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-ba3f1680-43b7e55c6c173787` | 194 | 0 | empty dirs only |
| A10 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-da0b68b4-e89f2403687c5c0a` | 194 | 0 | empty dirs only |
| A11 | `/tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-f6098f88-e31dc35cc235f122` | 474 | 0 | empty dirs only |
| A12 | `/tmp/bqtf-checkloss-review.QaEJAoSL` | 6 | 0 | empty dirs only |
| A13 | `/tmp/bqtf-concentration-api.pxt781` | 6 | 0 | empty dirs only |
| A14 | `/tmp/bqtf-concentration-api.VUm6h7` | 6 | 0 | empty dirs only |
| A15 | `/tmp/bqtf-concentration-review.EHU0Vo` | 6 | 0 | empty dirs only |
| A16 | `/tmp/bqtf-coord-mathlib.b8K0xsNG` | 6 | 0 | empty dirs only |
| A17 | `/tmp/bqtf-coord-review.yG3itpZV` | 6 | 0 | empty dirs only |
| A18 | `/tmp/bqtf-falling-review.gIEt4cEU` | 6 | 0 | empty dirs only |
| A19 | `/tmp/bqtf-final-sjqwbvN5` | 6 | 0 | empty dirs only |
| A20 | `/tmp/bqtf-gram-helpers.3O3r8GVl` | 6 | 0 | empty dirs only |
| A21 | `/tmp/bqtf-gram-review.GppEVzfJ` | 6 | 0 | empty dirs only |
| A22 | `/tmp/bqtf-j5.1RF7rq` | 6 | 0 | empty dirs only |
| A23 | `/tmp/bqtf-j67-review.706ntn` | 6 | 0 | empty dirs only |
| A24 | `/tmp/bqtf-owls-measure.aYncPUl4` | 1283 | 1 | copied |
| A25 | `/tmp/bqtf-polish-review.AShY9c2N` | 6 | 0 | empty dirs only |
| A26 | `/tmp/bqtf-prekopa-review.xn4MJ0b7` | 6 | 0 | empty dirs only |
| A27 | `/tmp/bqtf-prior-review.iBiM6mBS` | 6 | 0 | empty dirs only |
| A28 | `/tmp/bqtf-reduction-review.Y6OZkuMM` | 6 | 0 | empty dirs only |
| A29 | `/tmp/bqtf-review` | 4695 | 0 | empty dirs only |
| A30 | `/tmp/bqtf-score-review.i1e4m3` | 6 | 0 | empty dirs only |
| A31 | `/tmp/bqtf-shell-review.Jmah96` | 6 | 0 | empty dirs only |
| A32 | `/tmp/bqtf-smallball-axioms.6k4eLV` | 6 | 0 | empty dirs only |
| A33 | `/tmp/bqtf-smoothinterp-review.1dMolB` | 6 | 0 | empty dirs only |
| A34 | `/tmp/bqtf-sol-j45.T6kWtJ` | 6 | 0 | empty dirs only |
| A35 | `/tmp/bqtf-solP2-j7.P1XhjN` | 6 | 0 | empty dirs only |
| A36 | `/tmp/RtmpAL0C6C` | 46070 | 4 | copied |
| A37 | `/tmp/Rtmpf4zsZI` | 4283584 | 10 | copied |
| A38 | `/tmp/RtmpoNZlqW` | 18571009 | 16 | copied |
| A39 | `/tmp/RtmpTgZsTa` | 23010066 | 22 | copied |
| A40 | `/tmp/Rtmpys8YMM` | 23010055 | 22 | copied |
| A41 | `/tmp/RtmpzZXDco` | 23010011 | 22 | copied |

```bash
# after the go (A1 is not removed: HQ ruling 12-11)
rm -rf /tmp/claude-71711/-home-fb31-Bayesian-Quantile-Trend-Filtering \
       /tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-* \
       /tmp/bqtf-* \
       /tmp/RtmpAL0C6C /tmp/Rtmpf4zsZI /tmp/RtmpoNZlqW /tmp/RtmpTgZsTa /tmp/Rtmpys8YMM /tmp/RtmpzZXDco
```

- `/tmp/bqtf-*` matches exactly the 24 dirs A12–A35 today (22 `*.<random>` + `bqtf-owls-measure.*` + `bqtf-review`). Re-list before removing.
- The copy keeps 47 symlinks as they were. 21 point into Claude project dirs (`~/.claude*/projects/...`, class b: task-output links) and 1 to `~/Bayesian-Quantile-Trend-Filtering/paper`; these 22 will dangle after removal. The other 25 are relative links inside a scratch Python env (`pwshenv/lib`), already broken at the source. None is data.

## 3. Class (c): left in place, listed for Felipe

| Path | Owner | BQTF link | Action |
|---|---|---|---|
| `~/fbstatsquant.github.io` | Felipe's public website repo (GitHub) | holds a BQTF paper PDF and 3 BQTF code files (Nov 5), tracked there | Felipe decides; E44 does not touch it |
| `~/SMC_private/JRSSB_style_refs/Quantile_Trend_Filtering_Bayesian_P_MALA.pdf` | SMC (style reference) | a BQTF paper PDF (differs from `paper/main.pdf`) | SMC's folder; never write there |
| `~/R/library/glmgen`, `~/R/x86_64-redhat-linux-gnu-library/4.6` | shared R libraries | BQTF scripts use `glmgen` (third-party) | shared tool; leave |
| `~/texmf` | shared TeX packages (apacite, algorithmicx, bbm, bbold) | `paper/main.tex` uses them | shared tool; leave |
| `~/.config/bvs-hq/owls/` | BVS HQ shared compute guard | job history of BQTF E02 runs; `POLICY.md` says BQTF and SMC/BVS share the budget | leave; BQTF lines extracted (class a extract) |

## 4. Class (b): tool-fixed pointers (not removed by E44)

| Path | Size | Note |
|---|---|---|
| `~/.claude-personal/projects/-home-fb31-BQTF-owls/` | 11 M | the memory folder named in P18 |
| `~/.claude-personal/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering/` | 163 M | old-clone session history and memory |
| `~/.claude-personal/projects/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-*` (8) | 35 M | old worktree session history |
| `~/.claude/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering/`, `…-t3-2c33514b…` | 220 M, 4.8 M | old session history |
| `~/.claude-third/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering/`, `…-BQTF-ops/` | 154 M, 0.5 M | old session history (`~/BQTF-ops` no longer exists) |
| `~/.cache/claude-cli-nodejs/-home-fb31-{Bayesian-Quantile-Trend-Filtering,BQTF-ops,BQTF-owls}`, 9 `…-t3-worktrees-…` | ~22 M | Claude CLI logs |
| `~/.t3/` (`state-persist` 52 G, `userdata`, `ssh-launch` logs, `scratch`, `runtime`) | — | T3 state; `runtime` never touched. T3 project "BQTF" `64b2c562…` points at the old clone (see `INVENTORY.md` §8, §10 flag) |
| `/tmp/claude-71711/-home-fb31-BQTF-owls/` (A1) | 72 M (12-11) | **tool-fixed exception (HQ ruling 12-11):** live Claude harness scratch (tool results, task outputs) of every session run from `~/BQTF-owls`; the harness recreates it. Not removed. Under P18 no BQTF content may be kept there; durable files go in `_local/tmp/<task>/`. `check_single_folder.sh` reports it as INFO, not FAIL |
| T3 project "BQTF" `64b2c562-abed-43cf-b2eb-7ec189b5ba57` (T3 metadata, not a folder) | — | **HQ ruling 12-11:** archive in T3, do not delete; threads stay as a read-only record; HQ archives it after removal. Its scheduled tasks (incl. watchdog `5ba6ed1d…`) stay paused/disabled |
| `~/.elan` | — | shared Lean toolchain, not ours |
| `~/.ssh/config`, `~/.gitconfig`, `~/.config/gh/` | — | 0 BQTF matches |

- **Done 12-11 (R20):** the old-path Claude `projects/` dirs were copied to `_local/claude_state_oldpaths_20261211/` and removed, together with their `.cache/claude-cli-nodejs` entries (see `REMOVAL_LOG.md`). The `-home-fb31-BQTF-ops` dirs in `.claude-third/projects` and `.cache/claude-cli-nodejs` followed as R21 (same way). Only `-home-fb31-BQTF-owls*` remains.
- (Old note) HQ decides on the old-path Claude dirs. They are not BQTF data folders, but their names keep the old path alive.

## 5. Open questions

1. **Claude session scratch in `/tmp`.** Every Claude session started from `~/BQTF-owls` gets `/tmp/claude-71711/-home-fb31-BQTF-owls/<session>/`, made by the harness. It returns after any cleanup. `check_single_folder.sh` reports it as WARN, not FAIL. Agents must keep durable files out of it (`_local/tmp/<task>/`). **Resolved (HQ 12-11): accepted as a tool-fixed (b) exception; not removed.**
2. **Not exhaustive:** content greps of `~/.codex` sessions (3.3 G) and `~/.cache/claude-cli-nodejs` timed out; `~/.t3/state-persist` (52 G) was not inspected. All three are tool state (b).
3. **`/tmp/claude-71711/bash-edit-diff/`** is harness temp; 2 of its git dirs use `~/BQTF-owls/.git/objects` as alternates. Not BQTF data; left (b).

## 6. Survey detail (worker report, destinations corrected to `_local/outside_20261211/`)

### 1. Home top level (`ls -la ~`)

| path | size | files | newest mtime | class | evidence | proposed destination or action |
|---|---|---|---|---|---|---|
| ~/BQTF-owls | n/a | n/a | live | keep | the one allowed folder | none |
| ~/Bayesian-Quantile-Trend-Filtering | 17G | n/a | 2026-11-26 (dir) | old clone | old clone, handled by E44 bundle/copy | E44 handles; rsync of copy list was finishing during this survey |
| ~/bqtf-wt-e21 | 437M | n/a | 2026-12-01 (dir) | old clone | worktree of old clone, branch e21-hier-lambda; `git status` shows 18 entries (1 modified FIT_DESIGN.md, 17 untracked: PASS_RULE_ADVICE.md, advisers/fable/out/*.rds, quicklook/*.R) | handled by E44; note the untracked E21 outputs must be in the copy before removal |
| ~/_hq_leancheck | 317M excluding .lake (159567 files incl .lake) | 159567 | 2026-11-30 (dir) | c | `.git` file says `gitdir: ~/Bayesian-Variable-Selection/.git/worktrees/_hq_leancheck`; README is "Bayesian Variable Selection (SMC-BVS)"; no BQTF hit | leave (BVS worktree) |
| ~/lean | 17G | 184900 | 2026-10-29 (dir) | c | BNPLib, MATHLIB_NOTES.md, audit_C01, frozen/BNPLib; all dates Oct 29 to Nov 4, before BQTF Lean work; zero BQTF keyword hits in text files | leave (BNP Lean) |
| ~/repo_backups | 55M | 1 | 2026-11-05 | c | one file `bnp-pre-unification-20261105.bundle` | leave (BNP) |
| ~/data | 176M | 592 | 2026-10-28 (dir) | c | `data/review/pilot_B_20261028`: literature-review pilot (OpenAlex JSON). Only keyword hit is a cited paper title "Posterior Consistency of Bayesian Quantile Regression" | leave (literature pilot, not BQTF) |
| ~/tools | 238M | 5833 | 2026-11-08 (dir) | c | poppler2404, xpdf-4.00, conda.log; shared PDF tooling; no BQTF hit | leave (shared tooling) |
| ~/R | 349M | 17660 | 2026-11-25 (dir) | c | user R library (4.6 + `R/library`). See section 7 for glmgen | leave; see open question 1 |
| ~/texmf | 1.7M | 127 | 2026-11-27 (dir) | c | CTAN packages only: apacite, algorithmicx, bbm, bbold. `paper/main.tex` of BQTF uses algpseudocode, bbm, bbold, but so are generic | leave; see open question 2 |
| ~/envs | 6.7G | 51648 | 2026-10-17 (dir) | c | `envs/dl` Python venv (pandas etc.) | leave (deep learning env) |
| ~/Misc | 4.7G | 20968 | 2026-11-25 (dir) | c | bnp-lean-clone bundle, bnp_offgit, campaign_*, recordings_martes; no BQTF hit | leave (BNP) |
| ~/phaseB_inbox | 163M | 5765 | 2026-11-28 (hq_watch) | c | PhaseB paper reproductions (READY_* markers, protocol/); hit was `normal_quantile_check.py` only | leave (BNP Phase B) |
| ~/variety_inbox | 9.1M | 684 | 2026-11-07 (dir) | c | variety/extra paper batches; no BQTF hit | leave (BNP) |
| ~/variety_transfer | 419M | 130 | 2026-11-07 | c | papers_136.tar, texts_136.tar.gz, Papers/; no BQTF hit | leave (BNP) |
| ~/lean-build | missing | 0 | n/a | n/a | does not exist | none |
| ~/Bayesian-Nonparametric-Lean-Library, ~/bnp, ~/bnp_tmp, ~/bnp_* links | not opened | n/a | live | c | BNP Lean project | leave |
| ~/Bayesian-Variable-Selection, ~/BVS-wt | not opened | n/a | 2026-11-27 | c | BVS project | leave |
| ~/SMC-owls, ~/SMC_*, ~/Large-Prior-*, ~/Large_Prior_Unofficial, ~/Open_Project, ~/Bayesian_Lin_Reg_GH_Owls | not opened | n/a | live | c | other projects named in the brief | leave |
| ~/fbstatsquant.github.io | 3.6M | n/a | 2026-11-05 | c | public GitHub Pages repo (remote FbStatsQuant). Holds a BQTF paper PDF (345725 B, Quantile_Trend_Filtering_Bayesian_P_MALA.pdf), `Individual_Sampler_Scale.R`, `Sequential_Joint_Quantiles_Scale.R`, `prox_admm_optimized_fixed.cpp` (Nov 5 copies, tracked in that repo) | leave; see open question 3 |
| ~/SMC_private/JRSSB_style_refs/Quantile_Trend_Filtering_Bayesian_P_MALA.pdf | 2.3M | 1 | 2026-12-11 10:58 | c | style reference PDF placed by SMC (md5 differs from `paper/main.pdf` and from the website PDF) | leave (SMC private folder; never write there) |
| ~/Skills_and_Agents, ~/Stats-Learning-, ~/Linear-*, ~/Pandas, ~/CNN, ~/Topology, ~/C-Learning-and-Study, ~/Python-General, ~/Feedforward-Neural-Networks, ~/scikit_learn_data | not opened | n/a | various | c | learning repos and personal skills; no BQTF keyword hit in Skills_and_Agents | leave |
| ~/.bash_history, ~/.history | small | 2 | 2026-12-06 | b | zero BQTF mentions | none |

### 2. Old clone and worktree (record only)

| path | size | files | newest mtime | class | evidence | proposed destination or action |
|---|---|---|---|---|---|---|
| ~/Bayesian-Quantile-Trend-Filtering | 17G (`du -sh`) | not counted | 2026-11-26 (dir) | old clone | `git worktree list`: main at e7effe3 | handled by E44 bundle/copy |
| ~/bqtf-wt-e21 | 437M | not counted | 2026-12-01 (dir) | old clone | worktree e21-hier-lambda at 73dd7d4; 18 uncommitted entries | handled by E44 bundle/copy |

### 3. `~/.t3/worktrees/`

Four project folders: `Bayesian-Nonparametric-Lean-Library` (not opened), `Bayesian-Quantile-Trend-Filtering` (BQTF, 11 worktrees), `Bayesian-Variable-Selection` (not opened), `SMC-owls` (not opened).
All 11 BQTF worktrees are registered in `git -C ~/Bayesian-Quantile-Trend-Filtering worktree list`, so they are old-clone worktrees. Removal list, not "pointer only". Sizes exclude `.lake`.

| path (under ~/.t3/worktrees/Bayesian-Quantile-Trend-Filtering/) | size | files | branch | dirty entries | class | action |
|---|---|---|---|---|---|---|
| t3-2c33514b-20126978170fcaf4 | 346M | 1825 | t3/e01-watchdog-alert | 0 | old-clone worktree | removal list |
| t3-2c836f33-b16c041b33b9c68c | 346M | 1815 | t3/rewrite-air-quality-application | 0 | old-clone worktree | removal list |
| t3-2fb7a876-f88e88f7d6310cd5 | 339M | 1761 | t3/w08-independent-recheck | 0 | old-clone worktree | removal list |
| t3-358c100d-f93a06a259855aa7 | 338M | 1738 | t3/paper-appendix-reaudit | 0 | old-clone worktree | removal list |
| t3-3f80a225-baeac462d53c1a23 | 339M | 1766 | t3/review-w08-proposal | 0 | old-clone worktree | removal list |
| t3-78b08b74-b5945b81dfc4bf25 | 338M | 1718 | t3/rewrite-appendix-d-e | 1 (M paper/main.pdf) | old-clone worktree | removal list |
| t3-90cd5233-8cd17d8f9175b09d | 338M | 1752 | t3/audit-warmup-claims | 0 | old-clone worktree | removal list |
| t3-ab3bf680-f1e4d23f937dfc09 | 346M | 1815 | t3/review-readme-hero | 0 | old-clone worktree | removal list |
| t3-c160b4ec-3a4c9df3fa5a1a82 | 339M | 1762 | t3/confirm-w08-revision | 0 | old-clone worktree | removal list |
| t3-f6098f88-e31dc35cc235f122 | 338M | 1719 | t3/rewrite-pmala-appendix | 1 (M paper/main.pdf) | old-clone worktree | removal list |
| w07-integration | 338M | 1736 | w07-integration | 1 (M paper/main.pdf) | old-clone worktree | removal list |

Total about 3.7 GB. Newest dir mtime is 2026-11-30 21:00 (t3-2c33514b). Commits live in the old clone `.git`, so the E44 bundle must be made before `git worktree remove`. The only dirty file in the three dirty ones is the rebuilt `paper/main.pdf`.

Other `~/.t3` content (class b, pointer only, not opened beyond names and sizes): `userdata` 1.7G, `state-persist` 52G, `ssh-launch` 208K (its `f046e70c2976574a/server.log` mentions BQTF paths), `scratch` (empty), `maintenance`, `repair-*`, `tools`, `bin`, `caches`, `runtime` (not touched). The `~/.t3/scratch/2026-12-03-act-as-the-research-sub-...` dir is empty.

### 4. `/tmp`

`/tmp` has 1396 entries. fb31 owns about 1000, mostly `absrows-*` (empty), `claude-skill-*.zip`, `t3-token-*`, `mcp-*`, `effect-proxy-*`, `pyright-*`, `tmp.*`, and other-project scratch (`bnp_*`, `census_*`, `b7/b8/b9-*`, `govbench_*`, `site_*`, `sol-*`, `lean_export_*`, `errata-*`). A keyword grep (BQTF, Bayesian-Quantile, quantile trend, qtf) over every fb31 entry found BQTF content only in the items below. Other fb31 `/tmp` dirs with files are BNP or SMC scratch (c): `errata-work-*`, `errata-fixture-*` (BNP lean-* names), `c5-b5fix-*`, `govbench_*`, `toolb8_review_*`, `snap_*.lock` (BVS dept locks). `/tmp/claude-6954-cwd` and `/tmp/claude-7de1-cwd` are 5 and 47 byte cwd marker files (cwd `/tmp`, and the BNP repo): c.

Processes: `ps -u fb31` plus `/proc/<pid>/cwd` shows 5 processes with cwd in `~/BQTF-owls`, 2 with cwd in the old clone (an E44 rsync and its shell), none with cwd in any `/tmp` BQTF item. Live Claude sessions with cwd `~/BQTF-owls` write to `/tmp/claude-71711/-home-fb31-BQTF-owls`.

### 4a. `/tmp/claude-71711` (Claude Code session scratch, 743 MB total)

| path | size (bytes) | files | newest mtime | class | evidence | proposed destination or action |
|---|---|---|---|---|---|---|
| /tmp/claude-71711/-home-fb31-BQTF-owls | 72375651 | 169 | 2026-12-11 11:51 | a (in use) | 38 session dirs. `29c52345-...` (E44 lead) scratchpad 69M with e39test, e43, e44, reader; `ad4d7926-...` is this worker; live Claude processes have cwd `~/BQTF-owls` | copy last, after sessions end: `$B/tmp/claude-71711/-home-fb31-BQTF-owls`. The harness recreates this dir for any new session from `~/BQTF-owls`, see open question 4 |
| /tmp/claude-71711/-home-fb31-Bayesian-Quantile-Trend-Filtering | 573822192 | 1476 | 2026-12-07 13:52 | a | 1191 session dirs. `615cf8dc-...` 450M (scratchpad/e21 961 files, w07view 317, snap_capfix* etc.), `e4514d3c-...` 65M, `b686b353-...` 32M | copy: `$B/tmp/claude-71711/-home-fb31-Bayesian-Quantile-Trend-Filtering`; no live process uses it |
| /tmp/claude-71711/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-* (9 dirs: 2c33514b 4986 B/19 sessions, 2c836f33, 2f03b5af, 66a030ad, b3b73c7a, b6a12cf9, ba3f1680, da0b68b4, f6098f88) | 194 to 4986 each | 0 | 2026-12-10 21:00 newest (2c33514b) | a (empty) | only empty session dirs, zero regular files | nothing to copy; remove empty dirs |
| /tmp/claude-71711/bash-edit-diff | 3.7M | not counted | 2026-12-11 | c | tool temp git dirs; `objects/info/alternates` point to `~/BQTF-owls/.git/objects` (2) and `~/SMC-owls/.git/objects` (1); not a BQTF store | leave (harness temp) |
| other /tmp/claude-71711/-home-fb31-* dirs | not opened | n/a | various | c | grep for BQTF keywords across them returned zero hits | leave |

### 4b. `/tmp/bqtf-*` (24 dirs, all by fb31, Nov 25 to Nov 26)

23 are empty directories (`du -sb` 6 bytes, 0 files): bqtf-checkloss-review.QaEJAoSL, bqtf-concentration-api.pxt781, bqtf-concentration-api.VUm6h7, bqtf-concentration-review.EHU0Vo, bqtf-coord-mathlib.b8K0xsNG, bqtf-coord-review.yG3itpZV, bqtf-falling-review.gIEt4cEU, bqtf-final-sjqwbvN5, bqtf-gram-helpers.3O3r8GVl, bqtf-gram-review.GppEVzfJ, bqtf-j5.1RF7rq, bqtf-j67-review.706ntn, bqtf-polish-review.AShY9c2N, bqtf-prekopa-review.xn4MJ0b7, bqtf-prior-review.iBiM6mBS, bqtf-reduction-review.Y6OZkuMM, bqtf-score-review.i1e4m3, bqtf-shell-review.Jmah96, bqtf-smallball-axioms.6k4eLV, bqtf-smoothinterp-review.1dMolB, bqtf-sol-j45.T6kWtJ, bqtf-solP2-j7.P1XhjN. No process uses them.

| path | size (bytes) | files | newest mtime | class | evidence | proposed destination or action |
|---|---|---|---|---|---|---|
| /tmp/bqtf-owls-measure.aYncPUl4 | 1283 | 1 | 2026-11-26 17:11 | a | one file `old-defaults/.gitignore` plus empty `method/{admm_qtf,individual,joint/results_joint}` skeleton | copy to `$B/tmp/bqtf-owls-measure.aYncPUl4` |
| /tmp/bqtf-review | 4695 | 0 | 2026-11-26 15:34 | a (empty) | 38 empty directories (`libs/PIL`, `libs/yaml`, ...), zero files, zero symlinks | nothing to copy; remove |
| the 22 empty dirs above | 6 each | 0 | 2026-11-25 to 2026-11-26 | a (empty) | empty | nothing to copy; remove |

### 4c. R temp dirs (`/tmp/Rtmp*`)

fb31 owns 373 `Rtmp*` dirs (117 from Oct, 199 from Nov, 57 from Dec). Almost all are empty or hold `callr`, `libloc_*.rds`, or `v3cpp_*` (SMC-BVS v3 Rcpp cache, class c). Six hold BQTF Rcpp sources (keyword hit "Bayesian quantile trend filtering" in `prox_fable_qr.cpp`, plus `prox_box_metric.cpp`, `prox_admm_metric.cpp`, folders `fable_cpp`, `fable_line`). The live R sessions use `/tmp/RtmpLGYNhj` (not BQTF). None of the six is in use.

| path | size (bytes) | files | newest mtime | class | evidence | proposed destination or action |
|---|---|---|---|---|---|---|
| /tmp/RtmpAL0C6C | 46070 | 4 | 2026-12-01 16:50 | a | sourceCpp prox_box_metric.cpp | `$B/tmp/RtmpAL0C6C` |
| /tmp/Rtmpf4zsZI | 4283584 | 10 | 2026-12-03 13:03 | a | sourceCpp prox_box_metric.cpp | `$B/tmp/Rtmpf4zsZI` |
| /tmp/RtmpoNZlqW | 18571009 | 16 | 2026-12-01 17:50 | a | prox_fable.cpp, prox_box_metric.cpp, prox_admm_metric.cpp | `$B/tmp/RtmpoNZlqW` |
| /tmp/RtmpTgZsTa | 23010066 | 22 | 2026-12-01 20:11 | a | prox_fable_qr.cpp (header "Bayesian quantile trend filtering"), prox_*_metric.cpp | `$B/tmp/RtmpTgZsTa` |
| /tmp/Rtmpys8YMM | 23010055 | 22 | 2026-12-01 20:17 | a | same set as RtmpTgZsTa | `$B/tmp/Rtmpys8YMM` |
| /tmp/RtmpzZXDco | 23010011 | 22 | 2026-12-02 09:29 | a | same set as RtmpTgZsTa | `$B/tmp/RtmpzZXDco` |

These are compile caches (.o, .so). The sources are likely already in the repo (E21 Fable adviser code). Copying only the `.cpp` files would be enough, but the TSV lists the whole dirs.

### 5. `~/.config`, `~/.local`, `~/.cache`

| path | size | files | newest mtime | class | evidence | proposed destination or action |
|---|---|---|---|---|---|---|
| ~/.config/bvs-hq/owls | 7.3M | n/a | 2026-12-11 12:08 | c | shared compute guard (`owls_run`, `lake_slot`, `owls_tool.py`), BVS HQ tool. `jobs.log` has 1317 lines naming `~/Bayesian-Quantile-Trend-Filtering/...` (BQTF E02 runs), `guard.log.1` 68 lines, `POLICY.md` 1 line ("BQTF and SMC/BVS share this budget") | leave; see open question 5 |
| ~/.config/bnp, ~/.config/bnp-eng | small | n/a | 2026-12 | c | BNP hooks and guard; no BQTF hit | leave |
| ~/.config/systemd/user | small | 12 | 2026-12-11 | c | `bnp-lh-nightly`, `t3code`, `t3-state-backup` units; no BQTF hit | leave |
| ~/.config/Code, environment.d, uv, gh, abrt | small | n/a | n/a | b/c | no BQTF hit | leave |
| ~/.local/bin, ~/.local/lib, ~/.local/share, ~/.local/state | 2.2G | n/a | n/a | b/c | tool binaries (claude, codex, gh, t3, uv, latexmk), no BQTF hit in names or small text | leave |
| ~/.cache (17G: uv 9.5G, huggingface 5.8G, mathlib 455M, pip 363M, claude-cli-nodejs 271M, t3code 253M) | 17G | n/a | 2026-12-11 | b | tool caches. Grep for BQTF was done on t3code, gh, copilot, mathlib, cloud-code, tombi: no hit. The grep over claude-cli-nodejs timed out | leave |
| ~/.cache/claude-cli-nodejs/-home-fb31-Bayesian-Quantile-Trend-Filtering, -home-fb31-BQTF-ops, -home-fb31-BQTF-owls, and 9 `-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-*` | about 22 MB total | n/a | 2026-12 | b | Claude CLI MCP and error logs named after BQTF cwds | pointer only |

### 6. Claude, Codex and other tool dirs by name (class b, pointer only, contents not read)

| path | size | class | note |
|---|---|---|---|
| ~/.claude-personal/projects/-home-fb31-BQTF-owls | 11M | b | the memory folder named in P18 |
| ~/.claude-personal/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering | 163M | b | old clone cwd history |
| ~/.claude-personal/projects/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-* (8 dirs) | 35M total | b | worktree cwd history |
| ~/.claude/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering | 220M | b | old clone cwd history |
| ~/.claude/projects/-home-fb31--t3-worktrees-Bayesian-Quantile-Trend-Filtering-t3-2c33514b-20126978170fcaf4 | 4.8M | b | worktree cwd history |
| ~/.claude-third/projects/-home-fb31-Bayesian-Quantile-Trend-Filtering | 154M | b | old clone cwd history |
| ~/.claude-third/projects/-home-fb31-BQTF-ops | 532K | b | cwd `~/BQTF-ops` no longer exists on disk |
| ~/.codex (sessions 1.3G, archived_sessions 2.0G) | 3.3G | b | no dir named BQTF. Content grep of sessions found no BQTF-owls or Bayesian-Quantile-Trend hit but was not exhaustive |
| ~/.gemini, ~/.copilot, ~/.cursor, ~/.cursor-server, ~/.agents, ~/.claude-science-scratch | n/a | b | no BQTF-named dirs, no hit in `.agents` |
| ~/.claude.json | 194K | b | zero BQTF or Bayesian-Quantile mentions |
| ~/.vscode-server workspaceStorage (2 entries) | small | b | zero BQTF hits |

### 7. `~/R` libraries and `~/texmf`

| path | size | files | newest mtime | class | evidence | proposed destination or action |
|---|---|---|---|---|---|---|
| ~/R/library/glmgen | small | n/a | 2026-11-25 | c | third-party GitHub package `glmgen/glmgen` v0.0.3 (RemoteSha 9e60615, R_pkg/glmgen). Installed also in `~/R/x86_64-redhat-linux-gnu-library/4.6/glmgen`. BQTF scripts call `library(glmgen)` (README, applications/Growth, archive/munich_rent). Not built from this repo | leave; see open question 1 |
| ~/R/library/remotes | small | n/a | n/a | c | generic installer | leave |
| ~/R/x86_64-redhat-linux-gnu-library/4.6 | about 349M | 17660 total | 2026-11-25 | c | shared CRAN libraries (dplyr, Rcpp, osqp, piqp, highs, ...). No `bqtf`-named package | leave |
| ~/texmf | 1.7M | 127 | 2026-11-27 | c | apacite (bst), algorithmicx, bbm, bbold. No BQTF-specific `.sty` | leave; see open question 2 |
| ~/.texlive2020 | small | n/a | n/a | c | TeX Live user data | leave |

### 8. Git, ssh, gh, cron, timers

| item | result | class |
|---|---|---|
| ~/.ssh/config | 0 matches for bqtf or quantile | b |
| ~/.gitconfig | 0 matches; only user, pull and gh credential helper | b |
| ~/.config/gh/hosts.yml, config.yml | 0 matches | b |
| crontab -l | 0 matches. Entries: `@reboot` owls-guard, two retired BVS lines | none |
| systemctl --user list-timers --all | 4 timers (t3-state-backup, bnp-lh-nightly, systemd-tmpfiles-clean, grub-boot-success); 0 BQTF. Unit files in `~/.config/systemd/user`: 0 BQTF | none |

### Open questions for the lead

1. `glmgen` is a third-party package in `~/R/library` and the 4.6 user library. BQTF scripts depend on it. Not BQTF content, so left. If the lead wants the BQTF folder to be self-contained, it would need a project-local R library under `_local/`.
2. `~/texmf` supplies algorithmicx, bbm, bbold, apacite that `paper/main.tex` uses. Generic and shared; left. A copy under `_local/` would be 1.7 MB if wanted.
3. `~/fbstatsquant.github.io` is Felipe's public website repo. It contains BQTF paper PDF and three BQTF code files (Nov 5). Not on Owls-only storage (public GitHub). Needs Felipe's decision; I would leave it.
4. `/tmp/claude-71711/-home-fb31-BQTF-owls` is created by the Claude Code harness for every session started from `~/BQTF-owls`, so it comes back after cleanup. A new BQTF session will always recreate it. Treat as class (b) in steady state. **Resolved (HQ 12-11): tool-fixed exception, not removed.**
5. `~/.config/bvs-hq/owls/jobs.log` and `guard.log.1` hold BQTF job history (E02 runs, Nov 22). They belong to the shared BVS HQ guard. Left. If wanted, a filtered extract (grep BQTF) could be copied into `_local/`.
6. `~/.t3/state-persist` is 52G of tool state; not inspected.
