# BQTF OFFICIAL schedule, Dec 2026 (Felipe, 12-03 night)

**Status:** OFFICIAL, per Felipe ("this is the official schedule save it"; he confirmed "BQTF first").
**NOTS order:** **BQTF first** (SMC BVS HQ confirmed 12-03; during 12-04 to 12-12 BQTF batch notices to SMC are FYI only; an SMC dry run before 12-13, about 20 tasks and 40 core-h, needs a notice and BQTF HQ's go). This reverses the earlier "SMC first" decision of 12-03. SMC BVS Phase A starts when BQTF sends "NOTS released", planned for Sun 12-13.
**Rules:**
- Each day starts only on Felipe's greenlight (O15).
- Everything runs on NOTS (item 12).
- Batches are at most 500 tasks, written into the Slurm files (E29).
- Each batch is announced to SMC BVS HQ (E28).
- During days 1–3, two independent Opus leads run: inner-quantile and joint (E30).

| Date | Day | NOTS | Plan |
|---|---|---|---|
| Fri 12-04 | — | BQTF | All samplers up and running (P1–P4, priors 5–6). Compliance matrix. Prep: freeze the data, check ADMM conformance to Brantley (2020), set up Onizuka. |
| Sat 12-05 | — | BQTF | Small experiments to pick the running horse: one for all, or one for VS/S and one for air. Pre-register the air horse. |
| Sun 12-06 | 1 | BQTF | VS/S inner: Onizuka MCMC, Laplace and HS. *The joint lead starts.* |
| Mon 12-07 | 2 | BQTF | VS/S inner: ADMM (Brantley 2020) |
| Tue 12-08 | 3 | BQTF | VS/S inner: our candidate. *The joint horse is settled.* |
| Wed 12-09 | 4 | BQTF | Air simulation: Onizuka MCMC, Laplace and HS |
| Thu 12-10 | 5 | BQTF | Air simulation: ADMM |
| Fri 12-11 | 6 | BQTF | Air simulation: our pre-registered candidate |
| Sat 12-12 | 7 | BQTF | Three jobs in one day, all with our method: extremes at n = 500 (refit our individual and joint rows; the rest of the table stays), real air-quality data (SPod d, n = 8,640, τ ∈ {0.01, 0.05, 0.10}) and Dutch growth centiles (τ ∈ {0.1, 0.3, 0.5, 0.7, 0.9}). The long fits go in the first batch. If the day overflows, the rest runs the next morning. |
| Sun 12-13 | — | SMC | BQTF releases NOTS. SMC Phase A starts (~5 days). |
| ~Fri 12-18 onward | — | SMC | SMC Phase B (~3 days) |

**Settings for days 1–6:** τ ∈ {0.05, 0.25, 0.50, 0.75, 0.95}; n ∈ {500, 1000, 2000}; k = 2; individual sampler. The data are frozen before each cycle, so every method fits the same replications.
