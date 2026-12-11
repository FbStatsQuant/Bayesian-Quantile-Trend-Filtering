# BQTF handoff: Desktop 955 → Owls (12-11-2026 to late January 2027)

**Owner:** Felipe. He is out of the office from 12-11 for about a month, and Desktop 955 (DESKTOP-955G53S) is off.
**Written by:** BQTF HQ, 12-11. **Read this first** if you are a new BQTF thread on Owls or on the laptop.

## 1. Hosts
- **Primary host:** Owls (`owls.stat.rice.edu`, T3 environment `b18966a3-98dd-4510-a488-d5dfb1650daa`).
- **Fallback:** Felipe's laptop (T3 environment `Felipe_Bedoya`). Use it only if Owls fails.
- **Return:** in late January everything moves back to Desktop-hosted threads. Follow §8 (the return checklist).
- **Repo on Owls:** `~/BQTF-owls`, a fresh clone of `origin/main`.
  - Leave the old clone `~/Bayesian-Quantile-Trend-Filtering` alone. Its 34 unpushed T-11 commits are backed up as branch `archive/owls-old-clone-T11-20261211`.
  - Its old T3 project "BQTF" (`64b2c562-abed-43cf-b2eb-7ec189b5ba57`) and its threads are superseded. Its 21:00 CT E-01 watchdog (`scheduled-task:5ba6ed1d-cb15-4319-89b4-4132fcc70d48`) was **paused** 12-11 by HQ. Do not re-enable it.
  - `~/BQTF-owls` has `core.hooksPath .githooks` (the 5 MB guard, E5) and git identity "Felipe Bedoya", both set 12-11.
  - Owls crontab and user timers hold only SMC/BNP entries; leave them alone.
- **Tools checked 12-11:**
  - NOTS via the ssh alias `nots` (key `~/.ssh/id_ed25519_nots`, ServerAliveInterval 60); read-only checks pass. If ssh times out, retry with `-o ConnectTimeout=15` for a few minutes. NOTS port 22 dropped for about 15 min on 12-11.
  - GitHub via `gh` (FbStatsQuant); pushing works;
  - R 4.6.0 and latexmk; the paper builds (80 pp).
  - **Lean toolchain present** (LD Owls, 12-11): `~/.elan` with elan 4.2.4 and `leanprover/lean4:v4.35.0-rc2` (BQTF's pin), plus a `~/.cache/mathlib`.
    - There is no `~/lean-build/` yet, so no BQTF packages and no build output.
    - A check build needs HQ's OK: about 7 GB, `lake exe cache get`, then `lake build` and AxiomCheck.
    - Never touch `~/.elan`; it is shared with other projects.
- **Providers on Owls:**
  - Claude Personal is `claudeAgent_personal`. "CP" in every rule means this instance.
  - Codex: Astra and Sol.
  - Antigravity: Neon.
  - Claude Third and Claude Work.
- **Memory:** HQ's memory is copied to `~/.claude-personal/projects/-home-fb31-BQTF-owls/memory/`.
  - All five CP threads on `~/BQTF-owls` load that same directory.
  - **It belongs to HQ.** Departments read it and never write or delete there. They put notes in their own `STATE_OWLS_HANDOFF.md`.
  - Rules written for HQ (e.g. "HQ does no math", "only HQ pushes") bind HQ only.
  - The few memories that carry procedure are restated in this file (§3), so the laptop fallback works without them.
- **Link expiry, for Felipe:** the Owls T3 link expires **2027-01-08** and the laptop link **2026-12-16**. Renew both.
  - HQ puts a reminder in every weekly brief until both are renewed.
  - From 7 days before an expiry, it flags it at the top of the brief.

## 2. Threads on Owls (all new; the PC threads stay as a read-only archive)
| Thread | Role | Model | State file |
|---|---|---|---|
| BQTF HQ (Owls) | Felipe's relay. Routes all work to departments, rules within its delegations, and is the only one that pushes to origin. Does no math. | CP Opus 5.5 | this file |
| BQTF - Engineering Department (Owls) | Runs NOTS, samplers, readers and tables | CP Opus 5.5 | `engineering/STATE_OWLS_HANDOFF.md` |
| BQTF - Theory Department (Owls) | Proofs and theory checks | CP Opus 5.5 | `theory/STATE_OWLS_HANDOFF.md` |
| BQTF - Writing Department (Owls) | The only department that edits `paper/` (W1) | CP Opus 5.5 | `writing/STATE_OWLS_HANDOFF.md` |
| BQTF - Lean (Owls) | Lean proofs (idle) | CP Opus 5.5 | `lean/STATE_OWLS_HANDOFF.md` |
| BQTF - Communications Department (Owls) | Discusses the T21 proof and results with Felipe only (O14). Writes only to `communications/`. No public text while P17 holds. | Neon (antigravity) | `communications/STATE_OWLS_HANDOFF.md` |

**Thread ids:** HQ (Owls) records the six new thread ids here after creating them (§9).

Every task goes to a department. HQ does not run department work through its own workers (memory: all-tasks-to-departments).

## 3. Rules in force
The rules live in `hq/OWNER_RULES.md`. The ones that matter most day to day:
- **P18, one folder (Felipe 12-11):** every BQTF file on Owls lives under `~/BQTF-owls`; local-only or large content goes in the gitignored `~/BQTF-owls/_local/` (Lean build folders: `_local/lean-build/`; temp/staging: `_local/tmp/`). Nothing in `~`, `/tmp` or another project's folder. Tool-fixed exceptions (Claude memory dir, `~/.t3/`, `~/.elan`, ssh/gh config) hold pointers only.
- **Delegations:**
  - O17 (HQ acts as CEO on operational matters);
  - P9 (HQ is in charge of the final paper and the joint sampler);
  - P11 (BQTF has NOTS priority over SMC; SMC Lean is capped at 4 jobs / 64 cores);
  - P16 with amendments 12-11, 12-11b and 12-11c. The default κ = 1e-3 for n ≤ 2000. The Section 4 grid is n ∈ {500, 1000, 2000}. The rule κ = 1e-4 at n = 4000 is on record for a later n = 4000 fit, with T35 wording.
- **Paper:**
  - only Writing edits `paper/` (W1);
  - `abstract.tex` is strictly read-only (P15; Felipe edits it on Overleaf);
  - no asymptotic caveats in the paper.
- **Overleaf:** held while Felipe is away (P17). On his return, push only after he confirms each push.
  - Procedure: Overleaf is a git remote at `git.overleaf.com` (project id in memory overleaf-project-git).
  - The token is asked for each time through `request_secret` (delivery file) and passed through a GIT_ASKPASS script with username `git`.
  - Never put the token in a URL, in `.git/config` or in a task.
- **NOTS:**
  - no compute on the login node, not even read-only Rscript;
  - batches ≤ 500 tasks per array; fb31's queued + running ≤ 600, counting SMC's tasks. Several arrays may be in flight for E39 (P17 override of E29);
  - E28/E28a: before a large BQTF workload, get SMC BVS HQ's go. Afterwards, tell it when NOTS is released. No per-batch FYIs (E28a).
    - Fallback: if no live SMC HQ thread answers within a few hours, check `squeue -u fb31` first. Submit only if SMC has no large workload in flight, and stay ≤ 600 in total. Then record that in the weekly brief.
  - never touch files on /scratch to dodge the purge.
- **Git:**
  - commit with explicit paths (`git commit -- <paths>`), because departments share one git index;
  - departments never push; HQ pushes;
  - never delete `.git/index.lock`.
- **Models:** Claude children run on CP. Felipe names other models when he wants them.
- **Privacy:** never put Felipe's e-mail or other personal details in requests to outside services.

## 4. While Felipe is away (P17, recorded 12-11)
- **HQ goes ahead on:**
  - day-to-day operations: E39 readers, tables and Section 4 drafts in the repo;
  - NOTS scheduling with SMC;
  - E43 NOTS cleanup. Felipe 12-11: "clean as much as you can safely do". When in doubt, KEEP.
    - Deletions follow the approved rules in `engineering/STATE_OWLS_HANDOFF.md` §2. Anything else needs HQ's written go.
    - Never delete `~/.t3/runtime/versions/*` without proof, from loginx2 itself, that no live process uses that version.
    - Never touch `.vscode-server`, `/projects/ml75/fb31/BVS`, or any run output that has no copy elsewhere.
  - **P17 overrides** older rules that assume the PC: O1 ("Owls threads are superseded") now refers to the pre-12-02 Owls threads only, and the new Owls threads are current. Standing agents (R0) are replaced by the threads in §2. Any scribe or helper runs on CP (P8 of 12-06; there are two rows numbered P8, and the other, of 12-03, is "HQ takes all engineering decisions"). The full override list is in the P17 row of OWNER_RULES.
- **Held until Felipe returns:**
  - Overleaf pushes;
  - theorem statement changes;
  - prior or κ changes beyond P16;
  - anything that publishes or submits (arXiv, journal, public repo text).
- **Weekly brief:** every Monday at 08:00 CT in the HQ (Owls) thread. HQ (Owls) registers it on startup as a T3 scheduled task (fixed_time 08:00, weekday 1, bound to its thread). It covers what finished, what waits on Felipe, what went wrong, and link expiries. Nothing blocks on him except the held items.

## 5. Open work at handoff (details in the department STATE files)
1. **E39: production simulations for Section 4.**
   - Scope: VS and S interior τ plus Air; n ∈ {500, 1000, 2000}; 100 seeds; all 4 methods; ours at κ = 1e-3; ADMM is the fixed engine (R1 + R2 + A2).
   - Status: running on NOTS since 08:34 CT 12-11. It is driven by refill job 3205078, which is itself a Slurm job and survives the PC shutdown.
   - **The runner must have the est fix before the air chunks run** (URGENT 1 in `engineering/STATE_OWLS_HANDOFF.md`).
     - The `e2ced038` runner stores est/lo/hi, which the air check loss and CAA need.
     - Restage by replacing only the changed files atomically (`cp -a code code_pre_est_<t>`, then write `*.new` and `mv -f` into `code/`). Never do the two-step `mv code` swap while tasks run.
     - If any air task ran without est, rerun those same manifest rows (same seeds) with the new runner afterwards.
   - **The refill driver has a 24 h limit** (dies about 10:10 CT 12-12). If chunks remain unsubmitted, restart it with `cd RUN && sbatch --export=ALL,POLL=20 e39_refill.slurm`; it resumes from `submitted.tsv`.
   - **Outputs live on /scratch only.** The /projects group quota (ml75) is nearly full.
     - Run the readers on a compute node the day E39 ends, and commit the summary CSVs and tables to git.
     - Copy any raw output that must outlive the month to Owls disk, not to /projects.
   - ETA: about 14:30–15:30 CT 12-11.
   - Then: readers and tables (Engineering), Section 4 text and tables (Writing, in the repo only), and the ADMM footnote.
   - **The footnote:** its text is generated by `engineering/E31_Engines/cycle_tables_read.R:183-208` (`grid_txt`, "the 25-point grid"). It must now say:
     - the grid is extended upward by 0.5 in log λ while the pick is the top solved point with df > 0 (R2), stopping after 2 consecutive failed extension points (A2);
     - failed points get a cost-scaled PIQP rescue (R1);
     - the counts of extended cells and residual failures (from E39's diag fields: `grid_ext`, `n_failed_points`, `failed_adjacent_to_pick`).
     - Rules: `engineering/E42_n4000_confirm/ADMM_FIX_RULE.md`. Engineering changes the generator; Writing checks the wording.
   - Tell SMC when NOTS is released.
2. **E43: NOTS housekeeping.** Inventory first, then safe cleanup as approved; everything is logged in `engineering/E43_NOTS_Housekeeping/`.
   - Scan jobs 3212883 (projects) and 3212884 (scratch) were left running when the PC lost NOTS on 12-11.
     - Cancel 3212884 if it is still active, because it scans the excluded active E39 roots. Drop its rows for those roots.
     - Harvest the output of 3212883.
   - Provenance files under `/scratch/fb31` (Quant_Reg) reach 60 days about **12-20**. Copy the small ones to git or Owls before then. Copying is not touching them to dodge the purge.
3. **The joint sampler (E30).**
   - Correctness: acceptance check passed (0.48–0.51 in E41).
   - E41, seed 1 at κ = 1e-3: beats the published joint in 22 of 24 cells on the same seed.
   - Felipe 12-10: ignore mixing for the joint case for now.
   - Production of the extreme-level tables is not yet planned; it needs Felipe's go.
4. **Real data (SPod, growth):** a refit under the truncated prior is pending. The E33 pilot results were never read. This needs Felipe's go.
5. **Writing items waiting on E39:**
   - the "earlier version / untruncated prior" notes in Sections 4–5 and Appendix C;
   - the T35 κ remark in Sections 2–3 (exact sentence in `theory/T35_Kappa_Rule/NOTE.md`), when n = 4000 is used.
6. **Lean:** Theorems 1 and 2 are proved and shortened (W21). No open work.
7. **Older open items** (in `hq/STATUS.md`): the J6 coverage, the $HOME cleanup (now E43), the publication items (title, keywords, licence, provenance strip before arXiv), and BIB_CHECK's 3 doubtful entries.
8. **The per-seed archive `legacy-quant-reg-20261122`** was not found on the PC; ask Felipe on his return.
9. **T34:** the c = 2.2 air pilot arm waits on HQ approval (`theory/STATE_OWLS_HANDOFF.md`). It is parked, and HQ (Owls) decides after E39.
10. **E30 Validation B:** its state on NOTS is unknown, and reader fixes (1)–(5) are not done. ED (Owls) checks it after E39.
11. **CD's `communications/TODO.md`** is stale for R01 and R03. CD updates it.
12. **URGENT 1 is done** (10:56 CT 12-11, atomic swap to e2ced038, before any air chunk ran; log in `engineering/E39_Production/README.md`, commit 658f5dd2).

## 6. Contacts
- **SMC BVS HQ:** its threads were hosted on Desktop 955 too and stop with it.
  - It is moving to Owls (project "SMC - BVS", `/home/fb31/Bayesian-Variable-Selection`); BQTF HQ sent it a transition memo 12-11.
  - On startup, BQTF HQ (Owls) finds SMC's current HQ thread and sends it the new BQTF HQ thread id. It keeps the E28 notices going, using the E28 fallback in §3 if needed.
  - Desktop 955 also ran two Windows tasks that now stop: "SMC Engineering offload pull" (daily 04:20) and "BNP Owls nightly backup" (02:30). SMC was told about the first.
  - **12-11 ~11:15 CT (BQTF HQ (Owls)):** no SMC HQ thread on Owls yet. Asked SMC BVS HQ v2 (PC, `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, env `1fde6176-4453-43b0-82cc-70fda5110037`) for its new Owls HQ thread id; also asked about `/scratch/fb31/{transcribe,.claude-science}`. **SMC BVS HQ (Owls): `mcp:launch:533279545e912071070b6179d1ef6639fa25271b9c28fc104a925c5db5e6c01a`** (env `b18966a3-…`; received 12-11). All notices, "NOTS released" included, go there. **Standing E28 go (SMC 12-11):** SMC has no NOTS work in flight or planned while Felipe is away; BQTF may run any workload within fb31's ≤ 600 total without asking first. The go lapses when SMC HQ (Owls) announces NOTS work. SMC replied: its Owls HQ goes up after its consultant check and Lean note; SMC HQ (PC) stays up until then. Send "NOTS released" to SMC HQ (Owls), or to SMC HQ (PC) if the Owls thread does not exist yet. Neither `transcribe` nor `.claude-science` is SMC's (KEEP; for Felipe).
- **Weekly brief:** registered 12-11 as `scheduled-task:ddb7a17d-d595-40af-b186-9c9a801439fa` (Mon 08:00 CT, bound to the HQ (Owls) thread; first run 12-14, which leads with "renew the laptop link by 12-16").
- **NOTS ownership:** fb31 is shared with SMC. SMC's paths (`~/SMC-BVS`, `/scratch/fb31/SMC-BVS`, `/scratch/fb31/smc_lean`, `/projects/ml75/fb31/BVS`) are never touched.

## 7. Startup checklist for each new Owls thread
1. Read this file, then your department's `STATE_OWLS_HANDOFF.md`.
2. `cd ~/BQTF-owls && git pull`.
3. Engineering only: run `ssh nots 'squeue -u fb31 | head'`. This is a read-only check.
4. Report to HQ (Owls): "ready". Include anything missing.

**HQ (Owls) only, on startup:**
1. Register the Monday 08:00 CT brief (§4).
2. Check the thread ids in §9 (filled in by HQ (PC)).
3. Send SMC HQ the new thread id.
4. Check the URGENT 1 result with Engineering.

## 8. Return to Desktop (late January)
1. Freeze: Owls HQ cancels the weekly brief and any temporary polling tasks, and asks each department to commit.
2. Push everything from `~/BQTF-owls` and confirm 0 unpushed commits (`git status -sb`).
3. On Desktop:
   - run `git pull --ff-only`;
   - clear the old untracked clutter (W17/W18 drafts, T32 FINAL.aux/log/out; TH1_B_ref.rds after checking; that 31 MB file also sits untracked in `~/BQTF-owls`, kept out of git under E5);
   - confirm that Lean builds.
4. Start the Desktop threads from an updated pack. Send the new HQ thread id to SMC HQ. Stand down the Owls threads.
5. Re-enable the Desktop Windows tasks if SMC/BNP still need them.
6. Felipe reviews the held items: Overleaf pushes of the month's `paper/` commits, publication items, and the `legacy-quant-reg-20261122` archive.

## 9. Owls thread ids (created 12-11 by HQ (PC); environment `b18966a3-98dd-4510-a488-d5dfb1650daa`, project "BQTF (Owls)" `mcp:cfecef7b-40e6-4509-842f-fe8a0909e1f9`)
| Thread | Thread id | Provider / model |
|---|---|---|
| BQTF HQ (Owls) | `mcp:launch:4b6c3cd2cab16cb58e98e1995665c7b025d8591f36855f1a8977a9aaa5a81a53` | claudeAgent_personal / claude-opus-5-5 |
| Engineering (Owls) | `mcp:launch:07212a72e291c3ebac996964f477e190a939912c3a33e9fac7c9a99abe2e7ac5` | claudeAgent_personal / claude-opus-5-5 |
| Theory (Owls) | `mcp:launch:e3f1f89a9e36cd302e22d57a8d78d44430b3f117aa645d08ff8067040dd0730b` | claudeAgent_personal / claude-opus-5-5 |
| Writing (Owls) | `mcp:launch:995c08b48ab0527853de02e3005e81511a536bc6256569ee95d15977ef247cdb` | claudeAgent_personal / claude-opus-5-5 |
| Lean (Owls) | `mcp:launch:993bdcd6abb2ce86c1d4be9261a0e298e86a6cdde28c29609524b9d08fd990c3` | claudeAgent_personal / claude-opus-5-5 |
| Communications (Owls) | `mcp:launch:5c3fae5b012787467ad4bb58c4c984d4641ec7e1ef98a853392bf2bd70940d29` | antigravity / gemini-pro-orchestrator-neon (O14) |

Other Owls ids: Codex `codex` (gpt-6.2-astra, gpt-6.2-sol); Claude Third `claudeAgent_claude_third`; Claude Work `claudeAgent`.
