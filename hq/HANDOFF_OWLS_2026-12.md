# BQTF handoff: Desktop 955 → Owls (12-11-2026 to late January 2027)

**Owner:** Felipe. He is out of the office from 12-11 for about a month, and Desktop 955 (DESKTOP-955G53S) is off.
**Written by:** BQTF HQ, 12-11. **Read this first** if you are a new BQTF thread on Owls or on the laptop.

## 1. Hosts
- **Primary host:** Owls (`owls.stat.rice.edu`, T3 environment `b18966a3-98dd-4510-a488-d5dfb1650daa`).
- **Fallback:** Felipe's laptop (T3 environment `Felipe_Bedoya`). Use it only if Owls fails.
- **Return:** in late January everything moves back to Desktop-hosted threads. Before resuming there, sync the Desktop clone from GitHub.
- **Repo on Owls:** `~/BQTF-owls`, a fresh clone of `origin/main`.
  - Leave the old clone `~/Bayesian-Quantile-Trend-Filtering` alone. Its 34 unpushed T-11 commits are backed up as branch `archive/owls-old-clone-T11-20261211`.
- **Tools checked 12-11:**
  - NOTS via the ssh alias `nots` (key `~/.ssh/id_ed25519_nots`); read-only checks pass;
  - GitHub via `gh` (FbStatsQuant); pushing works;
  - R 4.6.0 and latexmk; the paper builds (80 pp).
  - **Lean is not installed** (see `lean/STATE_OWLS_HANDOFF.md`).
- **Providers on Owls:**
  - Claude Personal is `claudeAgent_personal`. "CP" in every rule means this instance.
  - Codex: Astra and Sol.
  - Antigravity: Neon.
  - Claude Third and Claude Work.
- **HQ memory:** copied to `~/.claude-personal/projects/-home-fb31-BQTF-owls/memory/`.
- **Link expiry, for Felipe:** the Owls T3 link expires **2027-01-08** and the laptop link **2026-12-16**. Renew both.

## 2. Threads on Owls (all new; the PC threads stay as a read-only archive)
| Thread | Role | Model | State file |
|---|---|---|---|
| BQTF HQ (Owls) | Felipe's relay. Routes all work to departments, rules within its delegations, and is the only one that pushes to origin. Does no math. | CP Opus 5.5 | this file |
| BQTF - Engineering Department (Owls) | Runs NOTS, samplers, readers and tables | CP Opus 5.5 | `engineering/STATE_OWLS_HANDOFF.md` |
| BQTF - Theory Department (Owls) | Proofs and theory checks | CP Opus 5.5 | `theory/STATE_OWLS_HANDOFF.md` |
| BQTF - Writing Department (Owls) | The only department that edits `paper/` (W1) | CP Opus 5.5 | `writing/STATE_OWLS_HANDOFF.md` |
| BQTF - Lean (Owls) | Lean proofs (idle) | CP Opus 5.5 | `lean/STATE_OWLS_HANDOFF.md` |
| BQTF - Communications Department (Owls) | Public-facing text | Neon (antigravity) | `communications/STATE_OWLS_HANDOFF.md` |

Every task goes to a department. HQ does not run department work through its own workers (memory: all-tasks-to-departments).

## 3. Rules in force
The rules live in `hq/OWNER_RULES.md`. The ones that matter most day to day:
- **Delegations:**
  - O17 (HQ acts as CEO on operational matters);
  - P9 (HQ is in charge of the final paper and the joint sampler);
  - P11 (BQTF has NOTS priority over SMC; SMC Lean is capped at 4 jobs / 64 cores);
  - P16 with amendments 12-11, 12-11b and 12-11c. The default κ = 1e-3 for n ≤ 2000. The Section 4 grid is n ∈ {500, 1000, 2000}. The rule κ = 1e-4 at n = 4000 is on record for a later n = 4000 fit, with T35 wording.
- **Paper:**
  - only Writing edits `paper/` (W1);
  - `abstract.tex` is strictly read-only (P15; Felipe edits it on Overleaf);
  - no asymptotic caveats in the paper.
- **Overleaf:** push only after Felipe confirms each push. The token comes per use through `request_secret`; see memory overleaf-project-git.
- **NOTS:**
  - no compute on the login node, not even read-only Rscript;
  - batches ≤ 500 tasks per array; fb31's queued + running ≤ 600, counting SMC's tasks;
  - announce each batch to SMC (E28);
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
- **Held until Felipe returns:**
  - Overleaf pushes;
  - theorem statement changes;
  - prior or κ changes beyond P16;
  - anything that publishes or submits (arXiv, journal, public repo text).
- **Weekly brief:** every Monday at 08:00 CT in the HQ (Owls) thread. It covers what finished, what waits on Felipe, and what went wrong. Nothing blocks on him except the held items.

## 5. Open work at handoff (details in the department STATE files)
1. **E39: production simulations for Section 4.**
   - Scope: VS and S interior τ plus Air; n ∈ {500, 1000, 2000}; 100 seeds; all 4 methods; ours at κ = 1e-3; ADMM is the fixed engine (R1 + R2 + A2).
   - Status: running on NOTS since 08:34 CT 12-11. It is driven by refill job 3205078, which is itself a Slurm job and survives the PC shutdown.
   - ETA: about 14:30–15:30 CT 12-11.
   - Then: readers and tables (Engineering), Section 4 text and tables (Writing, in the repo only), and the ADMM footnote.
   - **The footnote:** its text is generated by `engineering/E31_Engines/cycle_tables_read.R:183-208` (`grid_txt`, "the 25-point grid"). It must now say:
     - the grid is extended upward by 0.5 in log λ while the pick is the top solved point with df > 0 (R2), stopping after 2 consecutive failed extension points (A2);
     - failed points get a cost-scaled PIQP rescue (R1);
     - the counts of extended cells and residual failures (from E39's diag fields: `grid_ext`, `n_failed_points`, `failed_adjacent_to_pick`).
     - Rules: `engineering/E42_n4000_confirm/ADMM_FIX_RULE.md`. Engineering changes the generator; Writing checks the wording.
   - Tell SMC when NOTS is released.
2. **E43: NOTS housekeeping.** Inventory first, then safe cleanup as approved; everything is logged in `engineering/E43_NOTS_Housekeeping/`.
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

## 6. Contacts
- **SMC BVS HQ:** its threads were hosted on Desktop 955 too and stop with it. On startup, BQTF HQ (Owls) finds SMC's current HQ thread, sends it the new BQTF HQ thread id, and keeps E28 notices going.
- **NOTS ownership:** fb31 is shared with SMC. SMC's paths (`~/SMC-BVS`, `/scratch/fb31/SMC-BVS`, `/scratch/fb31/smc_lean`, `/projects/ml75/fb31/BVS`) are never touched.

## 7. Startup checklist for each new Owls thread
1. Read this file, then your department's `STATE_OWLS_HANDOFF.md`.
2. `cd ~/BQTF-owls && git pull`.
3. Engineering only: run `ssh nots 'squeue -u fb31 | head'`. This is a read-only check.
4. Report to HQ (Owls): "ready". Include anything missing.
