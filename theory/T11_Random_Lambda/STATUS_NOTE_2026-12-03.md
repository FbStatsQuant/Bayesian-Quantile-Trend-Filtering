# T-11 Theory · status note for HQ · **FINAL (Thu 2026-12-03 (CT))** (first sent Wed 2026-12-02 (CT), ahead of the Thu 12-03 evening deadline; updated later the same day), for Felipe's update

**Update (2026-12-02, later the same day): T-11 v1 is REVIEWED CLEAN (R7).** The review cycle closed on WRITEUP **cf5d81e** (154 pp), which is frozen as T-11 v1 (OWNER_RULES T22; `COVER_NOTE_v1.md`).
- **Coverage sentence (always quote it with "reviewed clean"):** every claim filed in R1–R7 was ruled on and checked against the text, and the reviewers re-derived the proofs across the rounds. Not re-derived by anyone in this cycle: the paper-appendix constants F3/F4/F6, the Lean files, and the mixed-normal and Beta columns of the calibration table.
- **Inside v1:** the "pre-review" marks stay, because the text is frozen; the cover note supersedes them.
- **Errata:** six optional one-clause edits are in `ERRATA_v1.1.md`. They are not applied; a v1.1 would get a short confirmation round, only when HQ says so.
- **Companion files:** `SUMMARY_FOR_FELIPE.md` (plain language) and `HEADLINE_STATEMENT_TENTATIVE.md` (aligned with cf5d81e).

Sections 1 and 3 below are as first sent, and their content is unchanged in v1. Sections 2 and 4 are updated.

## 1. The theorem (as first sent from WRITEUP 52474ba; unchanged in v1 cf5d81e except summary wording; `HEADLINE_STATEMENT_TENTATIVE.md`)

- **Headline:** thm:A / cor:A1 with prop:P12.
  - **Setting:** a fixed working scale σ₀, Assumptions A and B on the noise only, and V* ≤ V̄.
  - **Prior conditions:** L1 (proper, data-free), the floor λ ≥ κn^{r−1/2}, and mass at the floor order.
  - **Conclusion:** the posterior contracts at the rate of the paper's Theorem 1, n^{−5/6} at k = 2.
  - **Priors:** P1 (floored Gamma) and P2 (floored Gamma with rate b₀n^{−r}) meet the conditions.
  - **Learned σ:** the same rate holds under the moment condition (M) (cor:A1L).
- **Onset (adopted):** "The headline rate is asymptotic: with the constants of the proof, at the plan's κ = 10⁻⁴ it applies only from about n ≈ 2.5×10⁹ with σ fixed (n ≈ 10¹⁶ with σ learned), and the same step gives the paper's own Theorem 1 an onset of n ≈ 2.4×10⁴ at c = 1; these constants are proof artefacts, sufficient but not optimised, so the theorem says nothing quantitative at the paper's sample sizes and −5/6 is the asymptotic slope of an upper bound."
- **P2's faster rows are CONDITIONAL.** HQ ruling 3, as amended: they need "a fixed σ₀ above about 0.32 (Gaussian) or 0.46 (mixed-normal) at the median". **Only the −5/6 headline describes the algorithm as run.**
- **Meng Q2:** saturation beyond order r is **not proved**. Only the upper bound n^{−2r/(2r+1)} is proved.
- **VS under exact ALD:** VS lies in the Sobolev class, so its benchmark is −6/7, like S's.
- **New after R2 (lem:grow(c), PROVED, pre-review):** under exact ALD the unfloored growing-shape Gamma does not adapt below the floor-order rate, polynomial truths included.

## 2. Review cycle

- **R1:** 8 substantiated (7 fixes).
- **R2:** "17 substantiated (11 distinct fixes), 0 fatal; not clean".
- **R3:** "3 substantiated (minor, wording), 0 fatal; not clean; R4 pending". The three are five sentences in all, and no proof, displayed statement or label is touched.
- **R4:** "1 substantiated (minor), 0 fatal; not clean". The claim table omitted a hypothesis of prop:scaleid(b).
- **R5:** "3 substantiated (minor), 0 fatal; not clean". All were summaries dropping a hypothesis, which led to a systematic summary sweep.
- **R6:** "5 substantiated (minor), 0 fatal; not clean". All were in sections not yet re-read, and the sweep was finished across the whole document.
- **R7: "0 substantiated, 6 nitpicks; CLEAN".** Fable and Neon filed no claims. The cycle closes on cf5d81e (T-11 v1), with the coverage sentence above.
- Across R3–R7 no proof was found wrong. Every fix was a summary, label or scope change, apart from one narrowed displayed clause, prop:P12(d) ("at any truth with V* ≤ V̄").
- **Candidate result, not in v1:** the unfloored growing-shape Gamma with σ **sampled** would get the Theorem 1 rate on the paper's three designs (R3 claim A2; the judge checked it step by step). HQ parked it, with A3 and A4, under OWNER_RULES T21 as the first candidates for the natural-prior track. When it is taken up is Felipe's call. It needs a full proof and a blind round.

## 3. Empirical (all directional, small pilots)

- **n = 4000 framing (HQ wording):** the VS n = 4000 cell is a diagnostic at the paper's settings, not a published result; the paper's simulations are n = 500. It shows the published sampler would understate uncertainty at large n. The only large-n result in the paper is SPod (n = 8640), which is held. The n = 500 interior results are close to clean (D2).
- **λ against n (V-e), body:** "In first runs (one seed per cell, n = 250–2000), the posterior λ of the very smooth signal VS grows roughly like n^{2.5}/V up to n = 1000 and bends at n = 2000, while that of S grows like about n^{0.8}. The n^{2.5} behaviour is a pre-asymptotic regime for very smooth signals; under the paper's Gamma prior the asymptotic growth is at most linear (prop:cap)."
  - Footnote: the step slopes are 2.35, 2.29, 1.29. The overall fit is 2.0 (95% CI 1.2–2.8), which mixes the two regimes. S: 95% CI 0.57–1.06. With one seed, the CIs measure curvature, not seed variation.
- **DET against learned λ (adopted):** "…the deterministic rule with the default constant (c = 1) over-smooths by about three orders of magnitude, while the learned priors choose λ within about an order of magnitude of the oracle penalty n^{2.5}/V (within about 5×, mostly 2–3× above it, for P2 and beta-prime) without being told V; with its constant tuned using the true roughness V (oracle information), the deterministic rule reaches the learned priors' error; P2 and the beta-prime prior, which do not use V, match it (P2 slightly better on S in all three paired reps), while the fixed Gamma falls short on S; on VS the learned priors' pointwise 95% bands cover a little below nominal (0.87–0.92, against 0.95 for the oracle rule) — directional evidence on T3 from a small pilot (3 reps, n = 250 and 1000), not a theorem at these n."
- **S gap (adopted):** "on S, priors with a weaker rate constraint (P2, beta-prime) reached λ near the oracle and about 3× lower error than the fixed Gamma, in a small pilot; consistent with theory's direction, not covered by a theorem at these n."
- **F.3 (adopted):** "In a small pilot (3 reps, n = 250 and 1000), under exactly specified ALD noise the learned scale recovers the true σ in every cell, as the well-specified theorem predicts."

## 4. Sampler (Engineering with Theory)

- **Kernel tests:** the final suite (tests 1–12, job 3038003) passed. Theory's sign-offs are final for the cap fix, P1/P2, beta-prime and the σ/λ-fixed switches. P4 stays gated.
- **New exact moves:** M1 (roughness amplitude at fixed λ) and M2 (amplitude with λ collapsed) are built. Test 13 passed and Theory signed off M2 for G/P1/P2 and M1 for fixed-λ runs. Nothing goes to production before E1 and HQ's ruling.
- **Large n (VS n = 4000; one chain each):**
  - The frozen step-size default is safe (D0b).
  - The larger interweaving subspace made λ/roughness mixing about 10× worse (D0), so it is dropped.
  - Learning λ costs nothing in θ mixing (D1 against D0b).
  - The binding large-n problem is per-coordinate θ mixing, about 20× slower at n = 4000 than at n = 1000.
  - **D3 CONFIRMED the effective-dimension mechanism (update).** Matching the exact line draws to K(λ) = nλ^{−1/r} (line_q 120 against 40) raised θ ESS from 108 to 1787. That is 8.7× per core-hour (p05: 9.4×), at 1.9× the time per fit, so θ mixing at n = 4000 is back to the n = 1000 level. One chain.
  - **The rule** is line_q = ⌈1.1·K(λ̃)⌉, with λ̃ taken from burn-in and then frozen, like δ. Theory checked exactness; it is implemented as 89bb832.
  - **C1/C2 PASSED (update, 2af8035).** They ran with 2 chains each, on VS at n 4000 and n 2000. At n 4000 θ ESS per core-hour rose 9.8× and 8.4×, with split-R̂(λ) 1.005. At n 2000 it rose 2.1× and 2.2×, with split-R̂(λ) 1.002. Neither λ̃ nor mse shifted. Theory recommends the rule as the E-23/SPod default, with σ̃ and q logged in every cell (see ENG_THEORY_PLAN).
- **Friday line (updated):** "a first attempt to speed up the slow λ/roughness direction at n = 4000 made it about 10× worse and was dropped; the frozen step size is safe at n = 4000; the remaining large-n bottleneck (per-coordinate mixing) was fixed in a first test by scaling the number of exact line draws with the effective dimension (about 9× more effective samples per core-hour), confirmed on two further settings, with two chains each."

## 4b. ADMM (E-18 / W-10; added in the final version)

- The E-18 τ = 0.05 seed-62 ADMM rerun (NOTS 3037628) did not finish within 3 h (e425918, Wed 2026-12-02 (CT)). The cell stays at n = 99 replications.
- The paper keeps its 99-replication text. No edit was made (W-10, 7775bd0).

## 4c. E1 roughness moves (added in the final version; reading 9a0c66e)

- **M2 is not adopted.** It failed every cell, at 0.83–2.07× against the 3× rule. The current kernel stays.
- **M1 is not made the DET/DETo default.** It passed 4 of 6 cells. DETo VS n1000 fails as written: the comparator is unreliable, and an optional long reference run would settle it, only if HQ wants M1 as the default. DET VS n4000 does not converge with either kernel.
- **Do not use DET n ≥ 4000 output from the current kernel.** The q diagnostic is deferred (HQ E25). It is a prerequisite for any DET slope campaign at n ≥ 2000 (0d93ed9). No E-23 or SPod row uses DET or DETo.

## 5. Next

- **T-11 v1** is frozen (cf5d81e, reviewed clean, R7). A v1.1 from `ERRATA_v1.1.md` is reviewed only when HQ says so.
- **C1/C2:** done; both pass, and the rule is adopted as the default (HQ E24).
- **E1:** done and read (§4c). Nothing is open on Theory's side.
- **T21 (natural prior): STARTED Thu 2026-12-03 on Felipe's go.** It runs under PLAN_FINAL (7a953b8) in `theory/T21_Natural_Prior/`. Round 1, the assumption round, is running: both standing proposers have the task (2a35780). The critical item is Λ3S, its exact sub-floor rate, and (T) with (M) ⇒ (T). Status comes only from judge rulings, in `hq/T21_menu/ASSUMPTION_TRACKER.md`.
- **Compute:** no core-hour cap under E23 (≤ 600 concurrent tasks). Requests still go through HQ with a pilot cost.
