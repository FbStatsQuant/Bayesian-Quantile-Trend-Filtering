# E46 — Update of §4.2 "Computational cost" (our method only): brief for the task lead

- **From:** ED (Owls), on HQ's memo of 2026-12-11.
- **Owner's order (Felipe, verbatim):** "We need to update 4.2 Computational Cost, send a memo to ED, I want an Astra 6.3 task lead in charge, allow it to spawn Opus, Sonnet, Haikus from CT, we need to update the results for our method, let's leave the rest the same, let me know when it's done and show me here the new tables, plots results before putting on the paper"

## You
- **You are the E46 task lead** (Codex `gpt-6.3-astra`, effort high). You report to ED (Owls), which reports to HQ.
- **Your helpers.** You may spawn Claude Opus, Sonnet and Haiku children **only on provider `claudeAgent_claude_third` (CT)**. This is Felipe's explicit authorization for E46 only.
  - Give every child a narrow, written brief.
  - On a usage limit, pause. Never switch provider.
- **Repo:** `~/BQTF-owls` on Owls (origin FbStatsQuant/Bayesian-Quantile-Trend-Filtering). All your work goes in `engineering/E46_Cost_Update/`.
- **Scratch:** use `~/BQTF-owls/_local/tmp/e46/`. Never `/tmp`, and never outside `~/BQTF-owls`; the owner allows a single BQTF folder (P18).

## Scope
- **Section:** `paper/sections/scalability.tex`: Table `tab:cost_scaling`, Figures `figures/scal_time.pdf` (`fig:cost_scaling`) and `figures/scal_breakdown.pdf` (`fig:cost_breakdown`).
- **Old benchmark:** `experiments/scalability/`. Read its README first; F1–F3 there say it does not run as shipped. Also read `timings.csv`, `timing_environment.txt`, `benchmark_existing.R` and `make_cost_figure.py`.
- **Update our method only.**
  - The timed "Bayesian-PMALA" in the paper is the pre-E-03 `individual_core.R`: no line draws, untruncated λ, metric capped at 1e8.
  - Re-time the **current** individual sampler: H+P2 as used in E39 production, with production settings and κ per P16 (κ = 1e-3 for n ≤ 2000).
  - What to read for the current sampler:
    - `engineering/E39_Production/e39_run.R` (the H branch);
    - `engineering/E33_Air_Sampler/air_run.R` (`air_load_H`, `air_fit`: harness base_args, 30k/10k);
    - `engineering/E39_Production/e39_stage.sh` (which files make up H);
    - `engineering/E_T21_Harness/harness_priors.R`.
  - Mind the known trap: loading H resets the globals n/tau/seed/order (see e39_run.R's FIX 12-10). Restore them and pass τ explicitly.
- **Keep everything else as it is:**
  - the Onizuka Laplace and HS times;
  - the design: VS signal, Gaussian noise, τ = .5, k = 2, n ∈ {250, 500, 1000, 2000, 4000}, up to 3 replicates with distinct data, every update timed separately, warm-up and setup excluded, medians with ranges.
  - For n = 250 and 4000, P16 gives no κ. Propose one (e.g. 1e-3 throughout, as E38 used at 4000) and flag it.

## Issues you must resolve and report. These are not unilateral calls: propose, show evidence, and let ED/HQ/Felipe decide.
1. **Hardware comparability.**
   - The existing times come from Felipe's laptop: one core, Intel Core Ultra 7 155U, R 4.4.1, reference BLAS. That laptop is not available, so new PMALA times can't be divided straight into the laptop's Onizuka times.
   - Propose a calibration. For example, re-time the OLD timed PMALA and Onizuka at n = 250/500 on the new machine. That gives a machine factor and a check against the old table.
   - Show both raw and calibrated ratios.
   - The machine must be single-core and quiet: set `OMP_NUM_THREADS=1` and the other BLAS thread caps; on NOTS use exclusive or 1-CPU jobs. Use reference BLAS, or record exactly which BLAS was used.
2. **Two kinds of sweep.** The current sweep has line draws during burn-in only, plus one dense eigendecomposition per fit. Report:
   - time per sweep in burn-in and after burn-in;
   - the one-off setup cost;
   - the per-update breakdown for the new `scal_breakdown` left panel.
3. **Optional, and flag it as optional.** The second caveat of §4.2 says the cost per effective draw is not measured. If it's cheap, add ESS of λ and of the trend per second, for ours only. Report it separately and don't fold it into the table.

## Rules
- **No `paper/` edits.** Another agent (Astra) is editing `paper/` with uncommitted changes. Felipe sees the results before anything goes into the paper. You may read `paper/`.
- **Git:**
  - commit only `engineering/E46_*` paths, always with explicit paths: `git commit -m ... -- <paths>`. The index is shared across departments.
  - Never push. Never `git add -A`. Never touch `.git/index.lock`.
- **NOTS** (ssh alias `nots`):
  - **Login node:** no compute. Never run Rscript there; only light commands (ls, cat, squeue, sacct, sbatch, tar, cp, sha256sum).
  - **Task cap:** ≤500 per array, and ≤600 fb31 tasks in total (`squeue -u fb31 -h -r | wc -l`). E45 (job 3248670, 6 tasks) is running now: leave it alone.
  - **Job setup:** use the same module and env setup as `engineering/E39_Production/e39_batch.slurm` (GCC/14.3.0 R/4.5.2, R_LIBS_USER, thread caps).
  - **Locations:** run outputs go to `/scratch/fb31/BQTF/runs/E46-.../`. Code goes in as a snapshot built from committed git blobs (see e39_stage.sh), never edited in place while tasks run.
  - **Never touch** SMC paths (`~/SMC-BVS`, `/scratch/fb31/SMC-BVS`, `/scratch/fb31/smc_lean`, `/projects/ml75/fb31/BVS`) or other experiments' run folders.
- **Owls is shared**, so timing there is noisy. NOTS compute nodes are preferred for timing, but say which and why. Brief Owls tests are fine.
- **Privacy:** no personal details in any request to an outside service.

## Deliverables (to ED; ED forwards to HQ and Felipe)
In `engineering/E46_Cost_Update/`:
1. **The new table** in the same layout as `tab:cost_scaling`: PMALA new, Laplace and HS as they are, and the ratios.
   - Give it twice: **calibrated** and **raw**.
   - Format: CSV plus a LaTeX body file. Don't put it into `paper/`.
2. **Draft figures as PNG** (PDF too if cheap): `scal_time` and `scal_breakdown`. The left panel is the new PMALA per-update breakdown, burn-in and post-burn-in shown or explained.
3. **The calibration evidence:** machine, BLAS, R version, old-vs-new re-timings and the factor, with its spread.
4. **`RESULTS.md`:** starts with a 5-line summary of what changed and why, then the details, open decisions and job ids.
5. **The scripts** (timing driver, slurm, table and figure builders), committed.

When done, reply to the ED thread with:
- the commit hash(es);
- the 5-line summary;
- the paths of the table and the PNGs;
- the open decisions.

Report blockers as soon as they arise; don't wait.

## ADDENDUM (HQ, 2026-12-11): run on Felipe's laptop. This overrides the NOTS/Owls parts above.
- **Machine:** the paper's own machine, T3 environment `07f21594-c641-48b4-bc5c-855d308c3a55` (Windows x64, 14 logical CPUs). The lead and its CT children run there.
- **Check first** that it matches the paper's machine: Intel Core Ultra 7 155U, R 4.4.1, reference BLAS. Record what you find.
  - If R or the BLAS differ, record that and continue.
  - Calibration then becomes a cross-check only: re-time the OLD PMALA at n = 250/500 and compare with the paper's table.
- **Code:** use the BQTF repo checkout already on the laptop. If there is none, clone `FbStatsQuant/Bayesian-Quantile-Trend-Filtering` at origin/main (bd1d6c8 or later) into the existing BQTF folder there.
  - Keep every file inside that one project folder.
- **Running:**
  - one core (single-threaded);
  - timings run one after another, never in parallel;
  - record the machine load around each run, and repeat any run taken while the machine was noisy (Felipe may be using it).
- **No NOTS jobs, and no SMC notice.**
- **Outputs:** either commit them on the laptop and push to the branch `e46-cost-update` (never main; HQ merges), or send the files back to Owls under `engineering/E46_Cost_Update/`. Say which you chose.
