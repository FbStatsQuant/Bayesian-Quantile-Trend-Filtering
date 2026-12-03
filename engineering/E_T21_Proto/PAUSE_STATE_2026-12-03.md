# ED pause state, 2026-12-03 (wind-down at 11:00 CT; Felipe's order via HQ)

From about 10:00 CT, nothing new goes in. From 11:00 ED does results only: it fetches and reads already-submitted NOTS jobs under the frozen rules, commits those results and reports them to HQ. NOTS has refused SSH since about 09:50 CT. Only the ED head probes it, at most once every 15 minutes, with a 30-minute back-off after 3 consecutive failures, and tells HQ if it is still down at 12:00. Every lead and reviewer loop is stopped. All commits are local; HQ pushes.

## 1. What has run (v1 pilots, frozen rule; reads use the Astra-fixed readers)

| Arm | Block A cells passed | VS n1000 | VS n4000 | S n1000 | S n4000 | Read job | Kernel status |
|---|---|---|---|---|---|---|---|
| P2 (prototype 1) | **1 of 4: FAIL** | 1.125, FAIL (accuracy) | 0.655, FAIL (R̂ 1.22 on U, 1.25 on λ; λ ESS 299) | 0.511, PASS | 0.251, FAIL (R̂ 1.012) | 3051834 | statement-level (H3); test 11 signed off |
| P3 (two-level Gamma, joint floor) | **1 of 4: FAIL** | 1.095, FAIL (accuracy) | 0.659, FAIL (R̂ 1.25, ESS 270) | 0.557, PASS | 0.259, FAIL (R̂ 1.012) | 3051901 | G2 signed off (c711fcc); H02 rerun pending |
| P4 (capped Gamma on K, headline only) | **2 of 4: FAIL** | 1.383, FAIL (accuracy) | 0.654, FAIL (R̂ 1.21, ESS 278) | 0.450, PASS | 0.245, PASS | 3051864 | G1 signed off (0743d44); H03 rerun pending |

Numbers are MSE ratios to G = Gamma(1, 1e-3). Spreads, the G5 comparisons, q, σ̃ and core-h are in each lead's `LOG.md`.

- **VS n1000:** the accuracy loss holds across seeds (P3 mean 1.055, P4 mean 1.21). It is a property of the priors, and the chains mix cleanly.
- **n4000 failures:** all of them come from a burn-in transient. λ was still drifting when q froze; the burn-in λ̃ over retained λ is 1.6–1.7 on VS and 0.83–0.93 on S for P3. G does not drift (0.95–1.07).
- **Floor:** it never binds; the floor share is 0 everywhere.
- **Compute:** about 6.3–6.7 core-h per test arm. P2 ran the shared G and G5 arms.

**Other completed work:**
- the clean-up and E17 seal (E-27);
- the alignment register v1–v4 (CW Fable), the Astra-H and Astra-SF reviews, and the Fable/Astra-H reconciliation (8255184);
- the H01 line_core fix in the repo (73256b9);
- M3, the p4beta pin in e21_run.R (6fbea38).

## 2. Submitted and pending on NOTS (results to read after the all-clear)

| Job | Owner | What |
|---|---|---|
| 3051868 | ED head | H01 check: test 10, far-breakpoint regression (WRONG = old formula), v1 paired-draw impact |
| 3051908 | P2 | I4 diagnostic: ASIS grid 25/50/100, P2 VS n4000, chains 0–1 (2 tasks). Its read job is committed (3da6d53) but not submitted |
| 3051907 | P3 | H02 rerun: test 14(b,c) with the accept–reject reference, on the H01-patched snapshot |
| 3051904 | P4 | H03 rerun: sampler-level G1 test with the accept–reject reference, on the H01-patched snapshot |
| 3051821 | SF-G | soft-floor smoke, 3 tasks (Gg, G, P2 at VS n1000, chain 0); old kernel; timing only |

## 3. Drafted, NOT launched (stays unlaunched)

- **`P2/PILOT_V2_SPEC.md`:** pilot v2, n4000, VS + S, arms G/P2/P3/P4. It has dispersed starts, a pre-stated burn-in criterion and the H01-patched kernel. It is a DRAFT (44c8443), and it is held for I4 and the outage. Requote: 35.2 core-h for G + P2, 60.4 for all four arms. The committed P2 v2 runner and reader still match the earlier VS-only draft; the patched-kernel v2 snapshot and the P3/P4 v2 runners are not built.
- **SF-G:** an 84-task fixed-σ pilot (Gg, plus the shared fixed-σ G, P2 and G5), on runner v2 with the patched kernel. It is staged on NOTS in `code_v2/`; the spec is in `SF/SF_SPEC.md`.
- **SF-RP:** the patched sampler (hyper "rp"), test 15, the repro and test scripts, the runner, the reader and `SF_RP/SF_RP_SPEC.md` (2e38c44). Nothing has been submitted or staged; the outage hit before staging. The ED diff review gate is still open.
- **P4:** the H28 re-read (b31d5a1) and test 9 v2i (8d6c5d5, independent reference weights) were never submitted.
- **Merge, ED head:**
  - the M1–M5 defaults to the ruled values;
  - `test_ruled_defaults`;
  - k ≥ 1 parity rows for P3 and P4;
  - I5 to I9, with I9 being one parameterised runner and reader;
  - p4eff stays reachable and labelled "exploratory, no theorem".

## 4. Next steps (after the pause, on HQ's word)

1. NOTS back: give the all-clear to the leads, read the jobs in §2, commit the results and report.
   - Send the H02/H03 results to TD for G2 and G1.
   - Send TD the H01 check result.
2. Read I4, then finalise PILOT_V2_SPEC and launch v2 (1.5× standing approval).
3. SF-G pilot and SF-RP: staging, tests, smoke, then the ED diff review, then the pilots.
4. Reconcile the CT Fable's SF register with Astra-SF.
5. Merge the T21 priors into the shared sampler per the checklist.

## 5. Threads (all idle after their current turn)

- **Leads:** P2, P3, P4, SF-G and SF-RP. All are Opus 5.5 on Claude Work.
- **Reviewers:**
  - the CW Fable, on P2, P3 and P4;
  - the CT Fable, on SF;
  - Astra-H;
  - Astra-SF.
