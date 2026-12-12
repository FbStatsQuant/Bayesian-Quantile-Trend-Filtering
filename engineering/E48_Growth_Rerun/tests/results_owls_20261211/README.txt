E48 local test results on Owls (2026-12-11; Xeon Gold 6148, loaded; R 4.x single-threaded). Produced by tests/*.R in this folder's parent.
t1_result.csv   T1: grp_fit(g = 1:n) vs H air_fit on simulate_data n = 200, 2000/1000 sweeps, 3 cases; identical() on every field.
t2_runs.txt     T2 runs: grouped port with kappa = 0 (unfloored Gamma(1, G^-3)), cm, 20000/4000, vs the frozen joint growth copy
t2_result.csv   (applications/Growth/Growth_Joint_PMALA_k2.R) at J = 1, 60000/10000; z = difference / combined batch-means SE.
t3_results.txt  T3: fraction below the posterior-mean curve, 2000/1000 sweeps, kappa 1e-3, n = G, scales cm and std.
lms_meta.csv, vs_paper_lms.csv, lms_local/   e48_lms.R run locally with gamlss 5.5.5 / gamlss.dist 6.1.11 (private library; NOTS uses
                gamlss 5.4-12 under R/4.2.2), compared with the LMS curves recovered from the paper figures (../../reference/).
