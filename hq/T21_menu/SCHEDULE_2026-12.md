# BQTF schedule, Dec 2026 (Felipe's plan of 12-03; dates provisional)

**Dates.** Cycle days 1–9 start when SMC BVS sends "NOTS released" at the end of its Phase A, expected about Wed 12-09. If the release slips, every cycle date slips by the same amount.

**Rules.** Each day starts only on Felipe's greenlight (O15). Everything runs on NOTS, in batches of at most 500 tasks (E29), each announced to SMC BVS HQ beforehand (E28).

| Date | Day | NOTS | Plan |
|---|---|---|---|
| Fri 12-04 | — | SMC deploys Phase A (~midday) | All samplers up and running (P1–P4, priors 5 and 6). Compliance matrix. Small batches only. |
| Sat 12-05 | — | SMC | Small experiments to pick the running horse: one for everything, or one for VS/S and one for the air data |
| Sun 12-06 – Tue 12-08 | — | SMC | BQTF small work only. Prep: freeze the data, ADMM conformance to Brantley (2020), set up the Onizuka runs, pre-register the air horse |
| Wed 12-09 | 1 | BQTF | VS/S inner: Onizuka MCMC, Laplace and HS. The joint lead starts (days 1–3). |
| Thu 12-10 | 2 | BQTF | VS/S inner: ADMM |
| Fri 12-11 | 3 | BQTF | VS/S inner: our candidate. The joint horse is settled. |
| Sat 12-12 | 4 | BQTF | Air simulation: Onizuka MCMC, Laplace and HS |
| Sun 12-13 | 5 | BQTF | Air simulation: ADMM |
| Mon 12-14 | 6 | BQTF | Air simulation: our pre-registered candidate |
| Tue 12-15 | 7 | BQTF | **All three in one day (Felipe, 12-03):** extremes at n = 500 (refit our individual and joint rows; the rest of the table stays), plus real air-quality data (SPod d) and Dutch growth centiles, both with our method. The long fits (real air n = 8,640, growth) go into the first batch; the short extreme-quantile batches follow. If ED's quote overflows the day, the remainder runs into the next morning. |
| Wed 12-16 | — | BQTF releases → SMC Phase B | |

**Settings for days 1–6:** τ ∈ {0.05, 0.25, 0.50, 0.75, 0.95}; n ∈ {500, 1000, 2000}; k = 2; individual sampler.
