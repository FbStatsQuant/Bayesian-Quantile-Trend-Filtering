# RUNS_INDEX: what is in `~/BQTF/runs/` on NOTS (2026-12-03)

Written by the NOTS clean-up lead after the E-27 moves. `runs/` stays **flat**, one folder per `RUN_ID`, because the E-01 sealer (`ops/seal_run.sh`), the PC puller (`ops/pc/bqtf_pull.ps1`, which lists `runs/` and looks for `runs/<RUN_ID>/MANIFEST.sha256`) and the verified-delete all use that layout. This index does the grouping without moving anything. This file is in the repo only (decision D6): a file inside `runs/` could confuse the puller's `ls -l` listing.

**Snapshot.** 49 run folders, about 6.5 GB, taken between 08:27 and 08:36 NOTS time (CST) on 2026-12-03. Sizes are `du -sh` from the inventory, except the four E17 rows (`du -sb` after the move). "Files" counts files down to depth 3 (a rough measure, not a manifest). "Seal" says which integrity file the folder carries: **MANIFEST** = a sealed package (`MANIFEST.sha256`, the file the puller looks for); **SHA256SUMS** = a checksum file of code or results but no MANIFEST; none = neither. Whether the PC has pulled a sealed folder (a signed receipt) was **not checked here**: the receipt ledger lived on Owls, which is down. "Cites" is the number of tracked repo files that name the run (`git grep -F`, 2026-12-03). Campaign and purpose are read from the folder name and the matching `engineering/E<nn>_*` folder, not from the run contents.

**Protected for the whole task** (never touched): the three `E-T21-P*` folders (live) and `E21-E1-20261202` (the leads copy code from it). Folder modes: all `E17-*`, `E18-*` and `E19-*` folders are `drwx--S---` (no group access); the others are `drwxr-sr-x`.

## E10 to E15 (Nov 25): sampler studies

| Run | Purpose | Size | Files | Seal | Cites | Note |
|---|---|---|---|---|---|---|
| `E10-lambdamix-20261125` | E10 lambda mixing | 416 MB | 708 | MANIFEST | 2 | results |
| `E13-joint-b0-20261125` | E13 joint sampler, b0 | 281 MB | 101 | MANIFEST | 7 | results |
| `E13b-joint-b0-fix-20261125` | E13 b0 fix rerun | 227 MB | 140 | MANIFEST | 4 | results |
| `E14-inner-rerun-20261125-pilot` | E14 inner rerun, pilot | 464 KB | 14 | none | 1 | 6 RDS |
| `E14b-inner-S-b1e3-20261125-pilot` | E14b inner (S design, b = 1e3), pilot | 332 KB | 7 | SHA256SUMS | 0 | 2 RDS |
| `E15-extreme-indiv-20261125-pilot` | E15 extreme individual, pilot | 444 KB | 15 | SHA256SUMS | 0 | 6 RDS |
| `E15-extreme-indiv-20261125-pilot-b1e3` | same, b = 1e3 | 604 KB | 19 | SHA256SUMS | 0 | 8 RDS |
| `E15-extreme-indiv-20261125-cancelled-2894375` | E15 production, **cancelled** job 2894375 | 35 MB | 2,040 | SHA256SUMS | 1 | 747 partial RDS and 1,290 logs; kept (results). Its Rcpp caches were the junk in `tmp/` (see the manifest) |

## E17 (Nov 25): b0 = 1e5 production, moved here from `tmp/` on 2026-12-03 (M1)

These four sat in `tmp/e17-results/`, outside the E-01 pickup and in a scratch folder. They were renamed (same filesystem) into `runs/`, and each old path `tmp/e17-results/<name>` is now a symlink to `../../runs/<name>`, so the E17 scripts (`collect.sh`, `assess_pilots.sh`, `submit.sh`, `stage_bundle.sh`) still resolve. File counts, byte counts, modes and sorted name and mode hashes were identical before and after, at both paths. They carry `E17_RESULTS.sha256` (the E17 collector's check file). **Sealed on 2026-12-03 at 08:41 to 08:43 (E-01 sealer, job 3051634, details in `E17_SEAL.md`): each now has `MANIFEST.sha256`, so the puller takes them at its next daily pull.** They were the only NOTS copy; whether the PC has pulled them is not known from NOTS.

| Run | Purpose | Size | Files | Seal | Cites |
|---|---|---|---|---|---|
| `E17-interior-20261125` | E17 interior quantiles, production (3,000 RDS) | 116,463,539 B | 6,020 | MANIFEST (08:43) | 6 |
| `E17-extreme-20261125` | E17 extreme quantiles, production (3,600 RDS) | 139,670,070 B | 7,220 | MANIFEST (08:43) | 3 |
| `E17-interior-pilot-20261125` | E17 interior, pilot | 432,757 B | 29 | MANIFEST (08:43) | 2 |
| `E17-extreme-pilot-20261125` | E17 extreme, pilot | 432,796 B | 29 | MANIFEST (08:43) | 2 |

## E18 (Nov 26): air-quality refit

| Run | Purpose | Size | Files | Seal | Cites | Note |
|---|---|---|---|---|---|---|
| `archive-owls-runs-E18-20261130` | Archive of the Owls E18 run folders (3,068 RDS) | 3.9 GB | 3,214 | MANIFEST | 0 | the largest folder; results |
| `E18-prime-real-20261126` | prime prior, real data | 1.2 GB | 69 | MANIFEST | 1 | results |
| `E18-prime-real-pilot-20261126` | same, pilot | 120 MB | 15 | SHA256SUMS | 0 | |
| `E18-prime-sim-20261126` | prime prior, simulation (1,500 RDS) | 45 MB | 3,007 | SHA256SUMS | 2 | |
| `E18-prime-sim-pilot-20261126` | same, pilot | 3.3 MB | 19 | SHA256SUMS | 0 | |
| `E18-sim-20261126` | baseline simulation (1,200 RDS) | 36 MB | 2,407 | SHA256SUMS | 2 | |
| `E18-sim-pilot-20261126` | same, pilot | 2.7 MB | 18 | SHA256SUMS | 0 | |
| `E18-sim-repilot-20261126` | same, second pilot | 2.8 MB | 19 | SHA256SUMS | 0 | |
| `E18-admm-sim-20261126` | ADMM simulation (300 RDS) | 5.0 MB | 606 | MANIFEST | 0 | |
| `E18-admm-sim-glpk-20261126` | ADMM with GLPK | 6.2 MB | 606 | MANIFEST | 0 | |
| `E18-admm-sim-glpk-rerun161-20261202` | rerun of task 161 | 2.6 MB | 4 | SHA256SUMS | 0 | Dec 2 |
| `E18-admm-glpk-preflight-20261126` | GLPK preflight (1 RDS) | 2.6 MB | 8 | MANIFEST | 0 | a sealed package; kept |
| `E18-onizuka-hs-20261126` | Onizuka horseshoe | 2.6 MB | 6 | MANIFEST | 0 | no logs, no RDS, but a sealed package; kept |
| `E18-onizuka-hs-retry-20261126` | its retry | 3.8 MB | 306 | MANIFEST | 0 | |

## E19 (Nov 26): default prior

| Run | Purpose | Size | Files | Seal | Cites | Note |
|---|---|---|---|---|---|---|
| `E19-default-prior-20261126` | E19 production (3,000 RDS) | 131 MB | 6,010 | MANIFEST | 0 | results |
| `E19-default-prior-20261126-pilot` | pilot | 576 KB | 14 | none | 0 | 6 RDS |
| `E19-default-prior-20261126-test` | test (1 RDS) | 348 KB | 4 | none | 0 | kept (has an RDS) |

(`…-preflight` and `…-preflight-retry` were here until 2026-12-03; they are in `_to_delete/runs/`, see `TO_DELETE_MANIFEST.md`.)

## E21 and E22 (Dec 1 to 2): hierarchical lambda, method tests

| Run | Purpose | Size | Files | Seal | Cites | Note |
|---|---|---|---|---|---|---|
| `E21-E1-20261202` | E21 stage E1 (sampler 9f2476f code snapshot, E1 jobs) | 22 MB | 108 | SHA256SUMS | 3 | **protected: the P2 to P4 leads copy code from it** |
| `E21-pilot1-20261202` | pilot 1 (101 RDS) | 2.9 MB | 203 | SHA256SUMS | 1 | |
| `E21-capdiag-20261202` | cap diagnostics | 1.3 MB | 42 | SHA256SUMS | 0 | 12 RDS |
| `E21-capfixlam-20261202` | cap, fixed lambda | 464 KB | 16 | SHA256SUMS | 0 | 6 RDS |
| `E21-cf-20261202` | cf runs | 5.8 MB | 20 | SHA256SUMS | 2 | 8 RDS, code snapshot `.tgz` |
| `E21-cost-20261201` | cost measurement | 260 KB | 22 | SHA256SUMS | 1 | `.tgz` |
| `E21-cost2-20261201` | cost measurement 2 | 5.4 MB | 32 | SHA256SUMS | 2 | 10 RDS, `.tgz` |
| `E21-lamscale-20261202` | lambda scale | 516 KB | 21 | SHA256SUMS | 0 | 8 RDS |
| `E21-linerule-20261202` | line rule | 3.7 MB | 20 | SHA256SUMS | 1 | 7 RDS |
| `E21-units-20261202` | unit checks | 272 KB | 4 | SHA256SUMS | 1 | `.tgz` |
| `E22-method-tests-20261202` | E22 method tests | 68 KB | 8 | none | 0 | 7 logs, 1 Slurm file |
| `E21-test12-20261202` | test log | 200 KB | 3 | SHA256SUMS | 0 | **test logs, kept** (decision D4) |
| `E21-test13-20261202` | test log | 232 KB | 6 | SHA256SUMS | 0 | test logs, kept |
| `E21-tests-20261202` | test logs | 232 KB | 7 | SHA256SUMS | 0 | test logs, kept |
| `E21-floortests-20261202` | floor tests | 204 KB | 5 | SHA256SUMS | 0 | test logs, kept |
| `E21-followup-tests-20261202` | follow-up tests | 224 KB | 7 | SHA256SUMS | 0 | test logs, kept |
| `E21-suite-final-20261202` | final test suite | 208 KB | 4 | SHA256SUMS | 0 | test logs, kept |

## E-T21 prototype teams (Dec 3): live, protected

| Run | Team | Size | Note |
|---|---|---|---|
| `E-T21-P2-20261203` | P2 (also runs the shared G arm) | 15 MB at 08:27 and growing | live; owns the Slurm jobs `bqtf-t21-p2-*`; its `out/` holds the `.rds` results |
| `E-T21-P3-20261203` | P3 | 484 KB at 08:27 and growing | live |
| `E-T21-P4-20261203` | P4 | 340 KB at 08:27 and growing | live |

Sizes for these three are as measured early on 2026-12-03 and change every minute. They were never opened for writing by E-27.
