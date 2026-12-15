- All 39 production fits finished on one Owls core at a time, with no memory-cap deferrals.
- H+P2 took 5.18 to 99.59 ms per retained sweep across n = 250 to 4,000.
- At 4,000, the original Laplace and horseshoe implementations took 213.9× and 216.0× the H median, each from one fit.
- All 300,000 retained H sweeps included line draws. Their median time share rose from 28.4% to 43.8%.
- The 4,000 timing uses κ = 0.001 outside P16. These are review drafts and the paper is unchanged.

## Proposed §4.2 comparison

Times are milliseconds per retained sweep, shown as median (minimum–maximum). Ratios are companion median divided by H median before rounding. Each replication uses one data vector shared across the methods run for that replication. The larger samples retain the historical imbalance in replication counts.

| n | PMALA, H+P2 | Laplace | Horseshoe | Laplace / H | HS / H |
|---:|---:|---:|---:|---:|---:|
| 250 | 5.18 (5.13–5.19) | 18.86 (18.85–21.84) | 20.91 (18.10–21.04) | 3.6 | 4.0 |
| 500 | 10.40 (10.33–10.43) | 80.32 (78.34–88.90) | 83.75 (77.70–85.01) | 7.7 | 8.1 |
| 1,000 | 21.43 (21.42–21.45) | 502.4 (463.6–506.7) | 437.9 (435.5–480.1) | 23.4 | 20.4 |
| 2,000 | 45.59 (45.15–45.89) | 2,794.4 (2,711.6–2,877.1) | 2,878.0 (2,724.0–3,032.0) | 61.3 | 63.1 |
| 4,000 | 99.59 (94.18–101.57) | 21,306.2 † | 21,513.4 † | 213.9 | 216.0 |

H has three fits per size. Each companion has three through 1,000, two at 2,000 and one at 4,000 (†). The last two companion medians each rest on **two timed sweeps from a single fit** after one excluded sweep. The displayed ratios compare implementations on Owls. They say nothing about relative accuracy or cost per effective draw.

[CSV](cost_scaling.csv) · [LaTeX rows](cost_scaling_body.tex) · [Table preview](table_preview.pdf) · [Timing plot](scal_time.png) · [Update shares](scal_breakdown.png)

## H sweep phases and setup

Each H fit uses 200 optimization sweeps, then 9,800 adaptive sweeps, then 20,000 retained sweeps. The first two together make the 10,000 excluded sweeps. The table gives medians. Setup includes the initial basis and pilot. Eigen time is part of basis time. Kernel load and the one-time end-of-burn refresh are separate. A cold compilation and load took 24.27 s in the first preflight process. Its fit was excluded. Production used cached kernels.

| n | Warm ms | Burn ms | Retained ms | Setup s | Basis s | Eigen s | Pilot s | Cached kernel s | Refresh s |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 250 | 7.53 | 5.91 | 5.18 | 0.755 | 0.027 | 0.0085 | 0.0175 | 0.211 | 0.0076 |
| 500 | 14.38 | 11.56 | 10.40 | 0.916 | 0.069 | 0.0364 | 0.0170 | 0.186 | 0.0197 |
| 1,000 | 29.93 | 22.49 | 21.43 | 1.270 | 0.342 | 0.2485 | 0.0175 | 0.173 | 0.0361 |
| 2,000 | 64.82 | 46.45 | 45.59 | 3.484 | 2.538 | 1.9698 | 0.0189 | 0.201 | 0.1174 |
| 4,000 | 111.37 | 92.76 | 99.59 | 17.460 | 16.099 | 13.8786 | 0.0210 | 0.182 | 0.8742 |

The H loop calls the line kernel on every sweep starting at iteration 201, immediately after the optimization phase. At the burn-in boundary the sampler selects and freezes the number of directions for the retained phase. The instrumented branch counted zero calls in 3,000 warm sweeps, 147,000 calls in 147,000 adaptive sweeps at 40 directions each, and 300,000 calls in 300,000 retained sweeps totaling 10,560,000 directions. At 4,000 the retained count exceeds 40, and retained sweeps are more expensive than adaptive sweeps. The old description of the P-MALA move taking almost all the time no longer fits this implementation.

| n | Retained directions | Burn line % | Retained P-MALA % | Lines % | z % | λ with ASIS % | σ % | Other % |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 250 | 27 | 36.90 | 63.77 | 28.42 | 2.13 | 5.01 | 0.32 | 0.32 |
| 500 | 31 | 38.84 | 62.00 | 33.06 | 1.45 | 3.07 | 0.19 | 0.20 |
| 1,000 | 35 | 40.79 | 59.06 | 37.62 | 1.09 | 1.96 | 0.11 | 0.16 |
| 2,000 | 39 | 40.95 | 57.01 | 40.58 | 0.85 | 1.32 | 0.07 | 0.13 |
| 4,000 | 44 | 41.30 | 54.33 | 43.76 | 0.71 | 1.00 | 0.05 | 0.14 |

Shares are medians of within-fit percentages, so their sum can differ slightly from 100%. For both companions at 4,000 the Gaussian draw block including symmetrization took about 82% of the sweep. The dense inverse took another 13%. See [all shares and ranges](shares_pct.csv), [sweep summaries](sweep_summary.csv), [setup summaries](setup_summary.csv), [H phase measurements](H_phases.csv) and [companion measurements](Onizuka_phases.csv). Optional [H effective sample sizes](optional_ess.csv) are single-chain diagnostics outside the timing windows and are excluded from the comparison.

## Reproduction and checks

On 2026-12-14 the persistent service `e46-owls-queue.service` ran serially through `owls_run -j 1` with nice 19, idle I/O and one BLAS thread. The final checkpoint was at 17:34:43 UTC. The service exited and was collected. All 37 earlier accepted fits used logical CPU 67. The last two H fits used CPU 61 after restart. This is the same Xeon Gold 6148 host. R 4.6.0 used FlexiBLAS with OpenBLAS OpenMP 0.3.29. The original laptop used different hardware and reference BLAS. [Historical values](laptop_reference.csv) are for reference only. No calibration, cross-host ratio or extrapolation enters the results.

The [protocol](PROTOCOL.md) describes source lines, timer boundaries, settings, historical departures and the schedule. The comparison uses VS with heteroscedastic Gaussian noise, τ = 0.5, k = 2 and data seeds 1000 + replication. H uses E39 H+P2 via E33 with historical timing seeds 2000 + replication. Both original companions use 3000 + replication, sparse = TRUE and sig.init = c(1,1). The first companion replication at n ≤ 2,000 uses the same counts as replication two because the recovered schedule lists those first runs as already complete. The old 600 / 300 individual schedule has been replaced by the production 30,000 / 10,000 schedule. The unchanged Onizuka source and CRLF October driver hashes match the laptop records (recovered by HQ). See [source hashes](sources.txt) and [environment and package provenance](environment.txt).

- Validation at n = 250 compared the timed and original fits for all three methods. All returned draws, the remaining fit object excluding elapsed seconds, the data and the final RNG state passed identical(). The three reference fits and three timed pilots are validation only. [Pilot metadata](pilot.csv), [H](pilot_H.csv), [companions](pilot_Onizuka.csv).
- Reconstructing every phase from monotone timestamps gave zero maximum per-sweep block sum error in the saved precision and at most 0.00204 s residual against H's own loop timer. A second implementation checked all 93 production phase rows, all 10 ratios, the ranges and all 15 distinct data hashes. [Checks](checks.txt), [fit measurements](fits.csv).
- Both systemd and cgroup files verified 3 GiB high, 4 GiB maximum and zero swap. A 160 MiB test was throttled at 64 MiB high. A separate 96 MiB maximum killed the allocation with exit 137 and one OOM kill. Neither test was a sampler run. The largest sampled production unit footprint was 1,941.4 MiB. No compute-unit cap event or swap occurred.
- PSI files were unavailable. The approved substitute recorded memory events, direct scans and reclaim, available memory, host stalls, load, swap, guard and CPU time. Across accepted fits the lowest host availability was 55.95 GiB, the maximum app.slice sample was 43.97 GiB, load ranged from 1.04 to 12.54 and CPU/wall was at least 99.30%. The v5 starts each had over 604 seconds of history with zero positive swap growth. [Per-attempt environment, wrapper IDs and timestamps](environment_fits.csv).

## Exclusions and rule history

Every rejected attempt appears below. The operational thresholds changed prospectively. All excluded attempts stayed excluded, including completed runs. Each retry started from the same seeds. No partial sweep series was used. The queue waited at the gate when shared headroom or swap was outside the allowed range. Those waits did not start fits.

| Start UTC | H fit | Rule | Reason excluded | Disposition |
|---|---|---|---|---|
| 09:59:02 | 250 r1 reference | v1 preflight, before ba27ef6 | 101 host allocation stalls exceeded the initial cumulative 100 limit | Repeated under v2 |
| 10:00:27 | 250 r1 | v2 ba27ef6 | 15,870 app.slice pages scanned directly under the zero-scan rule | Repeated under v3 |
| 10:13:15 | 250 r1 | v3 a8e9f94 | Shared swap rose 2.25 MiB under the zero-growth rule | Repeated and accepted under v4 |
| 12:22:42 | 2,000 r3 | v4 472a4fa | Swap step 186.82 MiB, total growth 207.82 MiB, app.slice 49.13 GiB and direct scans 241.89 MiB in one sample | Interrupted, repeated and accepted under v4 |
| 13:48:45 | 4,000 r2 | v4 472a4fa | Swap step and growth 353.18 MiB, peak 366.26 MiB, app.slice 48.10 GiB | Interrupted, repeated and accepted under v5 |
| 15:52:27 | 4,000 r3 | v5 3fde7a6 | Swap step 49.28 MiB and app.slice 48.71 GiB | Interrupted, repeated and accepted under v5 |

v2 replaced the cumulative stall limit with 100 per second. v3 set per-sample direct scan limits of 64 MiB in app.slice and 16 MiB in the unit. v4 raised the minimum CPU fraction from 95% to 97% and allowed shared swap below 256 MiB with positive increments up to 16 MiB per sample and 64 MiB total. v5 applied only to the remaining 4,000 H replications, replacing the shared ceiling with 512 MiB and requiring at most 4 MiB growth in the preceding ten minutes. The unit's own swap limit stayed zero. No three-strike pause was triggered. See the [run instructions](README.md).

## Decisions for ED and the owner

Confirm the timing-only extension of κ = 0.001 to n = 4,000 outside P16 and retain the single-replication caveat for its two companions. Review the change to all-Owls timing and the updated explanation of the ongoing line draws before any paper edit. There are no pending fits or deferred sizes.
