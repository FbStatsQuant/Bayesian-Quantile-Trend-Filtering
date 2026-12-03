# E-T21 prototype teams (OWNER_RULES E26, 1548c5a): coordination

Owner: the Engineering head. There are five leads (SF-G and SF-RP added 12-03, Felipe's order via HQ), each an Opus 5.5 on Claude Work at high effort. Each lead works only in its own folder.

| Lead | Prior | Repo folder | NOTS run folder (`~/BQTF/runs/`) | Slurm job-name prefix | Slot cap (queued + running) |
|---|---|---|---|---|---|
| P2 | floored rescaled Gamma (prototype 1); also runs the **shared G arm** (σ learned) and G5 | `engineering/E_T21_Proto/P2/` | `E-T21-P2-20261203/` | `bqtf-t21-p2` | 120 |
| P3 | two-level Gamma, joint law floored | `engineering/E_T21_Proto/P3/` | `E-T21-P3-20261203/` | `bqtf-t21-p3` | 120 |
| P4 | capped Gamma on K(λ), headline only | `engineering/E_T21_Proto/P4/` | `E-T21-P4-20261203/` | `bqtf-t21-p4` | 120 |
| SF-G | soft floor: growing-shape Gamma (no truncation); **σ fixed only**; also runs the **shared fixed-σ G and P2 arms** and owns the common soft-floor spec `SF/SF_SPEC.md` | `engineering/E_T21_Proto/SF/` | `E-T21-SF-20261203/` | `bqtf-t21-sf` | 120 |
| SF-RP | soft floor: ramp-Pareto (α = 1, knee 2ℓ_n, ramp n·log(en)); **σ fixed only**; reads SF-G's fixed-σ G/P2 files | `engineering/E_T21_Proto/SF_RP/` | `E-T21-SFRP-20261203/` | `bqtf-t21-sfrp` | 120 |

**Combined cap: 600 tasks, Slurm arrays and jobs together (E23).** The per-lead caps add up to exactly that (rebalanced 12-03 for five leads: 5 × 120; every lead was far below 120 at the time). A lead that needs more asks the Engineering head, who reallocates.

## Shared rules

**Compute**
- All compute runs on NOTS compute nodes through Slurm. Nothing runs on the PC or on a login node.
- A lead does no R execution on the PC beyond parse checks. A post-processing read of real results is the exception, once the Engineering head says so.
- No aggressive polling: check `squeue` or `sacct` at most once every 10 minutes, from one background loop. No odd network use.

**Code and files**
- The shared sampler `engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` (9f2476f) is **not edited in place**.
  - A lead that needs a sampler change makes a patched copy in its own folder, under a new file name.
  - The patched copy goes into the lead's own NOTS snapshot only.
  - The Engineering head reviews the diff before it is merged into the shared sampler.
- Every lead copies the code snapshot from `~/BQTF/runs/E21-E1-20261202/code/` (sampler 9f2476f) into its own run folder.
  - Check it against `SHA256SUMS` after copying.
  - Never write into another lead's run folder, or into the E1 folder.

**Pilot design and pass rule**
- The common design is `engineering/E_T21_Audit/PROTOTYPE1_SPEC.md`: VS and S designs; n = 1000 and 4000; 4 chains; Block B with data seeds 2 and 3 at n = 1000.
- Chain seeds are paired: chain_seed = 30001 + 10·cell + 100000·chain, the same for every arm. This is the `proto1_tasks()` grid in `engineering/E_T21_Audit/proto1/proto1_run.R`.
- The pass rule is frozen (HQ 12-03): MSE ≤ 1.05 × MSE(G); split-R̂ ≤ 1.01; pooled ESS ≥ 400; coverage is exploratory.

**The G arm is run once, by lead P2.** Its outputs go to `~/BQTF/runs/E-T21-P2-20261203/out/G_*.rds`. Leads P3 and P4 read them, read-only, for their comparisons. They do not rerun G.

**Git**
- Commit only your own folder, always with an explicit path list (`git commit -- <paths>`).
- Never `git add -A`. Never push; HQ pushes. Leave every other untracked file alone.
- No absolute paths in repo files.

**Pause point.** A lead stops after its smoke test and reports to the Engineering head:
- measured core-h;
- any sampler diff.

The Engineering head reports to HQ before the lead scales up (E2). HQ approves with no ceiling (E23).

## Defaults (pending the Theory R1 judge; HQ routes rulings)

- Raw λ (prior_scale "none"), κ = 1e-4, σ learned (a type-1 gap).
- P2: a0 = 1, b0 = 1.
- P3: (a, α, β) = (1, 1, 1000).
- P4: v = 1, fixed β = 1. Claim the headline rate only; there are no faster-row claims, so there is no type-2 gap.

## HQ rulings on the alignment register (P8, 12-03; register df42734)

- **R13, the comparator.**
  - The frozen rule keeps G = Gamma(1, 1e-3) on both designs.
  - A **secondary, reported, non-gating arm, G5 = Gamma(1, 5e-4)**, the paper's S rate, runs on S only:
    - n1000 seed 1 with 4 chains, n4000 seed 1 with 4 chains, and n1000 seeds 2–3 with 2 chains each;
    - the same paired seeds; about 11.5 core-h;
    - run by lead P2 and read by all three.
  - Each S cell reports its MSE ratio against both G and G5.
- **G1 (P4).** The clean v2 powered test and a sampler-level P4 test are approved as one tiny job. Until they pass and TD signs off, P4's numbers are pilot evidence only.
- **G2 (P3).** The test-14 write-up goes to the TD head for a statement-level check against prop:tlg / merged item 2.
- **Every cell's reading** adds the MSE ratio with its spread:
  - at n = 1000, across seeds 1–3 (Block A + B);
  - at n = 4000, across chains only, labelled as such.
- **Next spec (after these pilots), from R12.** The final prototype runs use **dispersed chain starts**, so that split-R̂ is meaningful. This is not applied to the current pilots.

## Slot ledger (Engineering head)

| Time (CT) | Lead | Job | Tasks | Running total |
|---|---|---|---|---|
| | | | | 0 |
