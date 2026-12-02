# T-11 adviser brief (Theory head, 2026-12-01)

You are one of two **advisers** on T-11. Two advisers work this problem: Adviser 1 is Fable 5.2 and Adviser 2 is Astra 6.2. You do the mathematics. The Theory head manages the work and does no proving for you; you get no conclusions from the head.

## 0. Hard rules (read first)

- **Compute (PC rule, 2026-12-02).** The project now runs on Felipe's PC; the old Owls compute policy no longer applies. Run **no** R or Python (no `python`, `python3`, `R`, `Rscript`) without Felipe's OK through HQ. LaTeX (MiKTeX: `latexmk -pdf`, or `pdflatex` twice) is fine. No simulations. If a computation would settle a question, write it down as a request in your output.
- **No interpreters at all (HQ, 2026-12-03, after two python3 slips).** Do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only.
- **Git (HQ, 2026-12-03).** Never run git push; commit nothing to origin; send changes to the Theory head. HQ is the only pusher (OWNER_RULES §1).
- **Files.** Do not edit anything under `paper/`, `lean/` or `writing/`. Write only inside `theory/T11_Random_Lambda/` and only in the files named below. **Do not commit**; the Theory head commits.
- **Padilla.** Do not cite Madrid Padilla & Chatterjee (2022) Lemma 19 or Lemma 24. They are known to fail as stated; see `theory/T07_Bayes_Thm3/PADILLA_THM3_BREAKDOWN.md` §8 ("Lemma 24 (and Lemma 19) do not hold as stated"). If you rely on any other Padilla lemma, check its proof yourself.
- **Usage limits.** If you hit one, stop and wait for the reset. Say so in your draft. Never switch provider or account.
- **Honesty.** Label every claim with one of:
  - **PROVED**: a complete proof is written out;
  - **FALSE**: a proof or counterexample is written out;
  - **CONDITIONAL**: proved under an extra assumption, stated explicitly;
  - **OPEN**: with what is missing.

  A heuristic is never PROVED. A proved negative result is a result.

## 1. Read, in this order

1. `theory/T11_Random_Lambda/ADVISER_CHAT_2026-12-01.md`. This is the central message: the owner (Felipe) and his adviser (Meng) talking about this question. From 13:38 on it concerns BQTF. Where the brief and the chat disagree, the chat wins.
2. `theory/T11_Random_Lambda/BRIEF.md`, HQ's task statement, and `padilla_thm3_statement.png`.
3. `paper/sections/theory.tex`: Theorems 1–2 and the remarks after them, including the fixed-versus-random λ remark and the misspecification remark.
4. `paper/sections/appendix_theory.tex`: full proofs. All of it is audited and Lean-verified.
5. `paper/sections/appendix_assumptions.tex`: Assumptions A/B, the condition V* ≤ V̄, and the values for the simulated signals.
6. `paper/sections/methodology.tex`: the model, the priors on λ and σ, and the Gibbs updates.
7. `writing/W09_Thm1_Guide/thm1_guide.pdf` (source `content.tex`): a lemma-by-lemma map of the Theorem 1 proof and of where the rate comes from.
8. `theory/THEOREM_INDEX.md`, `theory/T05_Proofs/`, `theory/T07_Bayes_Thm3/` (the full folder; the PADILLA breakdown is in it) and `theory/T09_Joint_Theorem/`.
9. `lean/BQTF/Spec.lean`: the exact machine-checked statement of Theorem 1.
10. **Re-read the whole of** `literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf`: Thm 3, §3, and Appendices A–C, proofs included. Do not rely only on the T07 breakdown.
11. Optional: the other files in `literature/` (for example Agapiou 2021/2024, Castillo 2015, Giordano 2023, Ghosal 2007, Atchadé 2017, Syring–Martin 2023) and `literature/READING_LIST.md`.

## 2. The task

The owner's main target (option (b) in the chat) is to extend Theorem 1 from a deterministic λ to a **learned λ: a prior on λ, as the method actually runs it**. The template is Madrid Padilla & Chatterjee (2022) Theorem 3. The owner says: "this is the theorem they have to break down bit by bit, we want to accomplish this by putting a prior on lambda." You choose and justify the prior or hyperprior class to analyse. Start from the method's own prior (see methodology.tex) and say clearly if you need to change it. Keep σ handled exactly as Theorem 1 handles it, unless you also treat σ, and then say so.

Answer Meng's questions, each with a labelled result:

- **Q1. Oracle information.** Does the deterministic-λ Theorem 1 rely on oracle information? Consider k through V* ≤ V̄, the constant c, and anything else you find. Say precisely what a user must know, and what happens to the guarantee when it is not known.
- **Q2. Misspecified k.** Suppose the working order k differs from the "true" smoothness of θ*, either larger or smaller. Make "true smoothness" precise in a natural way. What do the deterministic-λ posterior and the random-λ posterior then guarantee?
- **Q3. Adaptivity.** Does the random-λ posterior achieve adaptivity without the oracle information of Q1? Prove what holds. If it fails, or holds only partly, prove where it breaks.

The owner noted two empirical leads. Both are **unverified**: treat them as hypotheses to examine, not facts.
- Posterior λ draws are of order n^2.5 when k = 2.
- The posterior mean of λ is about n/‖Dθ‖₁, which "could adapt".

**Naturality first, correctness second.** The paper's style is clean statements of the form "λ ≍ n^c (+ conditions) ⇒ rate", in the manner of Tibshirani (2014) and Madrid Padilla–Chatterjee. Use the paper's notation: k, r = k+1, D^{(k+1)}, Δ²_n, λ_TV, V*. Reviewers will veto weird or contrived statements. Theorem statements give upper bounds; lower or negative results are separate propositions.

The story Meng wants:

> deterministic λ relies on oracle information (via k as encoded in the V* condition); random λ achieves adaptivity without it.

Your write-up must say plainly whether that story is **true, partly true, or false** under what you proved.

## 3. How the two advisers work together

**Phase 1, independent.** Each adviser works alone and writes a self-contained draft:
- Adviser 1 (Fable): `theory/T11_Random_Lambda/drafts/A1_fable.tex`
- Adviser 2 (Astra): `theory/T11_Random_Lambda/drafts/A2_astra.tex`

Compile each with `latexmk -pdf` in `drafts/`. Each draft has:
1. a one-page summary: the claim table with labels;
2. statements;
3. full proofs;
4. the false and open items, with what is missing.

Finish with a short status line in your final message.

**Phase 2, joint.** The Theory head then gives each adviser the other's draft.
- Fable merges both drafts into the single joint write-up `theory/T11_Random_Lambda/WRITEUP.tex`. Where the drafts disagree, Fable resolves it with a proof, or records the disagreement as OPEN.
- Astra audits the merge line by line.
- Fable finalises.

Only `WRITEUP.tex` goes to the reviewers.

## 4. Timing

The owner wants this as soon as possible. The hard cap is Thursday 12-03 evening (US Central). Do not wait for perfection. A clearly labelled partial result beats a silent full attempt.

## 5. Owner constraints added during Phase 1 (2026-12-01, via HQ)

- **The n^2.5 lead is dropped.** Felipe: "forget about the 2.5 if needed". The stored values in `STORED_LAMBDA_FACTS.md` are the record. Keep any reconciliation with them short.
- **Samplability (hard constraint).** Felipe: "Fine by me as long as the proof works and as long as we can keep the same fast Gibbs sampler where theta is sampled via Proximal step and the rest is conjugate or at least samplable." For every candidate prior:
  - the θ block stays the P-MALA proximal step, unchanged;
  - every new hyperparameter block is conjugate or directly samplable inside the same Gibbs sweep, with no extra MH tuning. **HQ ruling, 2026-12-02:** an exact draw from a log-concave conditional by adaptive rejection sampling (ARS) qualifies as "samplable": it has no tuning and no MH step. This covers P4's log-λ conditional.
  - the write-up states all full conditionals;
  - the write-up states whether the λ conditional given θ keeps the form the ASIS rescaling relies on, or says what changes.

## 6. Required first-class section: conditions on the λ prior (owner, 2026-12-01)

Felipe: "I wanna know what conditions on lambda do we need and whether the beta-prime prior meets them." The merged write-up and every round report must contain:

1. **An assumption block on the λ prior G_n, stated in general form** (not tied to one family). Each condition gets a label (L1, L2, …) and names the proof step(s) where it is used. HQ's provisional reading of A2:
   - (L1) proper and data-free;
   - (L2) window mass, −log G_n([c₋h^r, c₊h^r]) ≤ B·n·e², for every scale h the claim needs;
   - (L3) small-λ control, via either a support floor or the likelihood condition of Claim 7 or 7b.

   Correct or replace these as the mathematics requires.
2. **A check table.** One row per candidate prior, one column per condition, and each cell met / not met with a one-line reason. Rows:
   - the current Gamma(a0, b0) with fixed b0;
   - the two-level Gamma (beta-prime) at (a, α, β) = (1, 1, 1000) and (1, 1, 1);
   - λ/n^r ~ Gamma;
   - the floor prior (λ ≥ c₀n^{(2k+1)/2}, any law above it);
   - Gamma(n, b0), the air application.
3. **Necessity.** Say which conditions are proved necessary (for example via Claims 5 and 6) and which are only sufficient.

## 7. Reasoning effort (owner standing order, 2026-12-01)

Felipe: "all agents in Theory at high reasoning, nothing above it."

- **New spawns and continuations.** Every new spawn and every continuation runs at effort (Claude) or reasoningEffort (Codex) **high**, never xhigh, max or ultrathink. This covers the Phase 2 merge (Fable), Astra's audit and any new Astra task, all reviewers (Fable CP, Neon at thought_level high, Astra), and the judge.
- **Astra A2's thread.** Reconfigured to reasoningEffort high on 2026-12-01 with `t3_thread_configure`, so continuations sent to it inherit high.
- **Fable A1.** Launched at max before this order. It is left running untouched while HQ asks Felipe whether to let it finish or restart it at high. Before any later task is sent to Fable's thread, set its effort to high with `t3_thread_configure`, or spawn a new task at high.
- **The Theory manager session** stays at high.

## 8. Owner priority order (2026-12-01 ~23:40Z, via HQ, verbatim)

Felipe: "all results will be re run top to bottom but i need the theorem worked out first, even if the sampler were dogshit, the clear circularity of Padilla wrt oracle means the problem of quantiles has not been properly solved, not even for the frequentist part, let alone the Bayesian approach, so that is a glaring open theoretical problem, without that theorem perfectly worked out makes little difference if the sampler is MCMC correct or not"

What it means for T-11 (the head's reading, confirmed with HQ):
1. **The theorem is the priority of the whole project.** Sampler and simulations wait for it.
2. **The target is the oracle circularity.** It is Padilla's c > c_{1,ε}, where λ carries V*^{-(2r-1)/(2r+1)}. It is unresolved even for the frequentist estimator.
3. **The main theorem is the general quantile problem**, under Assumptions A/B, not exact ALD noise.
   - The WRITEUP leads with the oracle-free general-noise statement: A1 Thm A, Cor A1–A3, with σ fixed and a floor ℓ_n = κn^{r−1/2} for any constant κ > 0.
   - It then states what is proved necessary: some condition beyond L1–L2 (A1 Props C, D; A2 Claim 5).
   - Then what is open: the weakest sufficient condition; σ learned under A/B with a floor; rates on the full BV class beyond the posterior's n^{−(2r−1)/(2r)} (A2 Claim 8b, A1 C3).
   - Version 1 (exact ALD, σ learned, no floor) becomes the well-specified special case.
4. **The frequentist side gets its own section.**
   - Does the Bayesian theorem give an oracle-free frequentist estimator? For example the posterior ball-center estimator, the posterior mode, or the λ the hierarchy selects.
   - Each item is labelled PROVED, OPEN or FALSE.
5. **"Perfectly worked out"** means complete proofs, with zero substantiated claims from a clean review round (three blind reviewers and a judge). Rigour comes before speed.

Assignments:
- **Fable:** the merge, restructured as in item 3, plus the frequentist section as an outline.
- **Astra (Phase 2b, now):** σ learned under A/B with a floor, and the frequentist corollaries. Output `drafts/A2b_astra.tex` and `.pdf`.
- **Cross-audit:** Astra audits Fable's merge, and Fable audits Astra's 2b. Then round 1.

## 9. Standing protocol for the adviser phase between rounds (Felipe, via HQ, 2026-12-02)

It applies to every round, starting with the fixes after R1, and replaces the earlier "Fable primary + fresh Astra cross-check" ruling.

1. **Two independent proposals.** After the Fable judge rules round R<n>, the base is the current WRITEUP plus `rounds/R<n>/rulings.md`.
   - The **original Fable adviser**, continued on its own thread on `claudeAgent` (CW) at high, and **the standing Astra adviser** (`codex` / `gpt-6.2-astra`, reasoningEffort high) each write their **own** full proposal.
   - Each proposal contains the fixes for every substantiated claim, the changed statements and proofs, and the labels.
   - The two work **blind to each other**.
   - Outputs: `rounds/R<n>/proposal_fable.tex` and `rounds/R<n>/proposal_astra.tex` (or a diff/patch plus a change list), each with a one-page change summary.
2. **Divergence judge.** The standing **Sol 6.2** (created once, then kept; `codex` / `gpt-6.2-sol`, reasoningEffort high) compares the two proposals.
   - It does **not** rule on correctness. It measures **how much** they diverge, in statements, hypotheses, labels (PROVED, CONDITIONAL, FALSE, OPEN), proof strategy and conclusions.
   - It rules item by item, then gives one overall verdict: **LOW**, **COMPATIBLE** (somewhat divergent but reconcilable) or **EXTREME**.
   - Output: `rounds/R<n>/divergence_sol.md`.
3. **Unification.**
   - **LOW or COMPATIBLE:** the original Fable adviser unifies both proposals into one.
   - **EXTREME:** the **standing Fable unifier** (`claudeAgent` (CW) / `claude-fable-5-2`, high; created the first time EXTREME happens, then kept) unifies. It may disregard one proposal entirely if that proposal is much worse or flatly incorrect, and it must say why in writing.
   - Output in either case: the updated `WRITEUP.tex` plus `rounds/R<n>/unification.md`, which says what was taken from each proposal, what was dropped, and why.
4. **Verify and review.** The Theory head verifies, commits and reports to HQ. Then the next round runs, with the three standing blind reviewers and the standing Fable judge.

**Standing rules.**
- Every Claude agent runs on `claudeAgent` (CW).
- Effort is high for all agents.
- The judge is always Fable.
- Sol's role is divergence only: it never rules on correctness, and it never replaces the Fable judge.

## 10. Standing agents (owner rule R0, 2026-12-02; `hq/OWNER_RULES.md` wins over this file)

The same agents are kept for the whole process. Each agent is created once, the first time its role is needed on the PC, and is then continued on its own thread every round with a new message in mode "queue". No new judges or advisers are spawned. An agent is replaced only if its thread is unreachable, and only after HQ approves. Wherever an older line in this folder says "fresh", read it as "the standing agent for that role". The roster, with thread ids, is in HANDOFF_STATE §10.

## 11. Required section in every adviser proposal: "G1/G2 candidate prior" (owner goal, `hq/OWNER_RULES.md` §0, 2026-12-02)

The target is a contraction theorem, with σ **learned**, under stated conditions on the λ prior, plus a **specific prior**, close to the current Gamma / two-level Gamma Gibbs structure, **proved** to meet those conditions. Constraining hyperparameters (for example an n-dependent shape or rate, as in Felipe's Large Prior paper) is acceptable. Adaptivity is a bonus, not the gate.

For each candidate, the proposal states:
- which L-conditions it meets;
- under which hyperparameter constraints;
- whether σ learned is covered under A/B with (M), or only under exact ALD;
- the sampler structure: conjugate, truncated Gamma (an exact draw), or ARS.

The candidates must include at least:
- the current Gamma(a0, b0);
- an n-scaled Gamma(a_n, b_n);
- a truncated or floored Gamma (P1, P2);
- beta-prime and floored beta-prime (B0, P3);
- P4.

Start from the Theory head's reading in `G1G2_CANDIDATES.md`, and confirm or correct each row with a proof reference.

**§11 addendum (Felipe's clarification of the goal, OWNER_RULES §0, 059df2c).** Felipe's words: "what I want is an algorithm that is represented by the theorem for the most part". The paper's method must, for the most part, BE the theorem's model. That means the same λ prior with the same constraints (floor, n-scaling), σ learned, and the same likelihood. The remaining gaps must be small and stated: MCMC approximation, diminishing adaptation (C1′ in `ENG_THEORY_PLAN.md`), and the moment condition (M).

For each candidate prior, the "G1/G2 candidate prior" section must state:
1. **The exact sampler it implies:** which Gibbs blocks change, and how. Compare it with the current sampler in `method/individual/Individual_Sampler_PMALA_Augmented.R` and with `WRITEUP.tex` `tab:sampler`.
2. **The gaps that remain between that sampler and the theorem.**
3. **Whether the paper's VS and S designs satisfy every hypothesis.** This covers A/B (paper App. B, `tab:ass:margins`); (M); V* ≤ V̄ at k = 2 (`tab:ass:tv`); and whether the floor κn^{r−1/2} sits below the λ window that the truth's rate needs, so the floor does not bind that window.
   - Any κ calibration based on the stored posterior λ is PROVISIONAL, because those values may be a mixing artefact.

## 12. Required restructure of the WRITEUP in the R1 proposals (Felipe, OWNER_RULES §0, c9c43d5)

Felipe: "I don't want a fucking theorem that lives in a bubble and has no empirical, working algorithm."

1. **Headline = the theorem for a prior that is IMPLEMENTED and RUNS.** Engineering is implementing P1 and P2 (floored, with a truncated-Gamma λ draw) in the cap-fix sampler.
   - The headline becomes cor:A1L, with σ learned, for P2 and P1, together with whatever else is proved for them.
   - thm:AL, cor:A2L, P4 and the "oracle-free" corollary move to a secondary section, **"Results for priors not implemented"**. They are not deleted, and they are not headlines.
   - The Summary, the claim-table order, the owner paragraph and the Meng paragraph follow this order.
2. **Every claim in the "G1/G2 candidate prior" section is paired with its empirical check** in `ENG_THEORY_PLAN.md` §F: which arm, which slope, and its status (pending, consistent, inconsistent, or "proof only, by owner rule E0").
3. **"Not yet tested" is an honest status.** Never imply an empirical confirmation that has not run.

## 13. CORRECTION to §11 and §12.1: the Large Prior template (Felipe, OWNER_RULES §0, a2ea5b1). This supersedes the σ-learned headline.

The template is Felipe's Large Prior paper (`literature/Large Prior.pdf` §§2–3).
- Its THEOREM holds σ known/fixed, and puts a Horseshoe with a deterministic global scale τ_n under strong prior conditions (WG3–WG5).
- Its ALGORITHM is a plain Gibbs sampler in which σ, and even τ, are sampled. The numerics "use practical implementations and are interpreted separately from these guarantees".
- Felipe: "is it 100% identical to the theorem? no. is it arguable it accurately represents my whole theorem? yes it is."

**Required structure of the WRITEUP, in the R1 proposals and onward:**
1. **Headline theorem: σ FIXED, A/B alone, no moment condition.** It has two parts:
   - conditions on the λ prior: L1, the floor L3, and the floor-order window (plus L4 for any adaptive rows);
   - ONE SPECIFIC PRIOR proved to meet them: **P1 or P2** (floored Gamma, P2 with rate b0·n^{−r}).

   The natural statements are thm:A and cor:A1 (the Theorem 1 rate) for P1 and P2. Add the adaptive rows that hold at fixed σ, with their R1-ruled labels: P2 and P3 are CONDITIONAL on (L4b), σ₀f̲ > τ(1−τ); P4 is PROVED via (L4a). Add the R1 advisory A2a: at a polynomial truth, the floor-order bound holds for every prior on [ℓ_n, ∞). Hyperparameter constraints (the floor, n-scaling) play the role of τ_n's constraints in Large Prior.
2. **The algorithm and its stated deviations** (as in Large Prior §3). This is the Gibbs sampler with σ SAMPLED (IG) and λ drawn from the same prior family (the truncated-Gamma draw and the ASIS move with the floor). State explicitly which theorem constraints the practical sampler relaxes, if any (for example the value of κ), and that σ is sampled although the theorem fixes it.
3. **Supporting results, secondary.** cor:A1L (σ learned under (M), the Theorem 1 rate) is the bridge between the fixed-σ theorem and the σ-sampled algorithm. thm:AL, cor:A2L, P4, (M) and the "oracle-free" material go in a secondary section. None is a headline.
4. **The empirical checks on VS/S** (ENG_THEORY_PLAN §F), each paired with the claim it bears on, with an honest status.

§12 items 2 and 3 (claim–check pairing; "not yet tested" is honest) stand. §12 item 1 (headline = cor:A1L, σ learned) is **replaced** by item 1 above.
