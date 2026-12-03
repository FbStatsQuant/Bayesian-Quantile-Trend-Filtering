# T21 Round 1 proposal task: the assumption round (Theory head, Thu 2026-12-03)

Paths are relative to the repo root (git, branch main).

You are one of the two standing T21 proposers, Fable or Astra. Write your **own** proposal, **blind to the other**:
- never open the other adviser's files under `theory/T21_Natural_Prior/rounds/R1/`;
- never open the other adviser's menu memo or plan feedback under `hq/T21_menu/`.

`PLAN_FINAL.md` and `ASSUMPTION_TRACKER.md` quote both advisers' draft forms of Λ3S and (T). You may read them; HQ intends that.

After you finish, a fresh Sol rates how far the two proposals diverge. Then the original Fable adviser merges them, or a fresh Fable rules between them (it may discard either proposal). A blind council (Fable, Astra, Neon) and an independent judge follow (OWNER_RULES T23).

## Read first
1. `hq/T21_menu/PLAN_FINAL.md` (commit 7a953b8). This is the CEO plan. §0–§2 define this round, and **D1–D8 bind you**.
2. `hq/T21_menu/ASSUMPTION_TRACKER.md`: the current status board.
3. `hq/OWNER_RULES.md` rows T21, T23–T26, and §0 (the project goal).
4. **The frozen T-11 text.** Run `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`. The working copy is identical today, but cite cf5d81e. You need:
   - thm:A, cor:A1, prop:P12, prop:tlg, cor:A2P4;
   - prop:B, prop:C, prop:D, prop:L2nn;
   - lem:den, lem:local, lem:under, lem:lr;
   - sec:setting (the mixture identity eq:mix and the null-space integral);
   - cor:A1L and its (M) paragraph.
5. **Templates** (structure only): `literature/Large Prior.pdf` §§2–3 and `literature/Wei_Ghosal_2020_ShrinkagePriorsLogistic.pdf`, with conditions (3)–(6), Thm 2.1 and §3. Copy their **structure**: general prior conditions, one theorem, then a verification per prior. Do not copy their priors.

## Fixed scope (do not change)
- **σ fixed** at σ₀. The prior is stated on the unit-scale penalty σ₀λ, or on K(λ) = nλ^{−1/r}.
- **Order and class.** Working order k, r = k + 1, class V* ≤ V̄.
- **Noise.** General noise A/B, as in T-11. **Never assume the data are ALD-generated**, not even in a remark. The ALD is only the working likelihood.
- **Targets and floors.**
  - Round 1 targets the **headline rate** n^{−1+1/(2r)} only (D2).
  - Faster rows and KP, learned σ, O5, O4 and O1 are out of scope.
  - Any hard floor must be **tuning-free** in the sense of D4. The floor constant is Theorem 1's c, accepted as a fixed default.
- **Necessity** follows D3. Deliver the sub-floor statement from prop:C (a), (b) and (c), and prop:B for the upper tail. State each one's class, quantifiers and τ = ½ scope. Do not claim that every assumption is individually necessary, and make no window-necessity claim under A/B.
- **Labels.** Use PROVED / COND / OPEN / FALSE, marked PRE-REVIEW. Mark every result **EXISTING** (restated from T-11) or **NEW**.
  - Every EXISTING item must give its T-11 label.
  - It must also say that you checked its statement against cf5d81e. Do not paraphrase it into something stronger (D8).
- Never cite Padilla Lemma 19 or Lemma 24 as valid.

## What your proposal must contain (PLAN_FINAL §2)
1. **Ledger.** One section: which property of the prior each step of thm:A uses (lem:den, lem:local, the shell bound, lem:under, lem:lr). No separate review cycle.
2. **Assumption set.** Λ0, Λ1, Λ3H, Λ3S and (T), each stated precisely: quantifiers, constants, events, units (σ₀λ).
3. **Theorem I (hard floor).** Assumption form, uniform over A/B. This is thm:A / cor:A1 restated: EXISTING, with labels.
4. **Theorem II (soft floor), the NEW result.** Uniform over A/B ∩ (T), with a **full proof**.
   - The core is the evidence lemma sup_λ N_λ(ℝⁿ) ≤ C e^{Q*} (constants and events explicit), combined with lem:den on the denominator event.
   - Theorem II must contain the material of item 4a and item 4b below.
5. **Necessity** (D3), as above.
6. **Verification.**
   - Menu items 1–5 of PLAN_FINAL D5. Item 6 (ramp-Pareto) is optional.
   - The negative controls (prop:C (a), (b) and (c)), with labels.
   - For each prior: which of Λ0, Λ1, Λ3H/Λ3S it meets, with the explicit masses; whether it is tuning-free and natural in the D4 sense; and its label.
7. **Decision sheet for Felipe**, one page: the theorem(s), the classes, and one row per prior with its label.

**4a. The critical item (T26): give the sub-floor condition Λ3S precisely.**
- **The exact rate.** State the exact sub-floor rate on p_n = G_n((0, ℓ_n)) that your proof needs.
- **The two drafts.** The tracker records two: p_n ≤ e^{−(H+η)n}, and −log p_n / n → ∞. Say which one you prove, or give a third. Explain why it suffices.
- **Head's flag, which you must answer explicitly.** If the rate involves the constant H from (T), and H depends on the noise law, then a prior that meets Λ3S has a constant that depends on the noise. That would violate D4.
  - Say whether your Λ3S can be met by a tuning-free prior uniformly over A/B ∩ (T).
  - Alternatively, say for which fixed, universal H it can be met, for example under bounded errors.
  - Say how the answer affects each soft-floor prior on the menu.
- **Stretch goal (D6, not required).** How far is your sufficient rate from the lower bound in prop:C(c)?

**4b. (T) and (M).**
- **(T).** State (T) exactly, as a check-loss tail condition at fixed σ₀ with explicit quantifiers.
- **(M) ⇒ (T).** Prove it, with (M) as stated in cor:A1L: sup_{i,n} E|y_i − θ*_i|^{1+1/(2r)} < ∞, used at fixed scale. That way the later learned-σ extension needs no new noise condition.
- **Bounded errors.** Show that uniformly bounded non-ALD errors satisfy (T).

## Rules
- **No R or Python of any kind**, not even a version check. LaTeX only: `pdflatex`, run twice.
- Write ONLY your own files, listed below. Do not edit anything else.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all; the Theory head commits.
- Effort high. On a usage limit, wait for the reset; never switch provider.

## Output
- `theory/T21_Natural_Prior/rounds/R1/proposal_<you>.tex`: a complete document that compiles. Also its PDF. `<you>` is `fable` or `astra`.
- Finish your final message with:
  - your Λ3S and (T), stated exactly;
  - the label of each theorem and each menu prior;
  - your answer to the head's flag in 4a.
