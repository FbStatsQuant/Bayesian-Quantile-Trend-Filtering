# R1 adviser proposal task (owner rule R4; Theory head, 2026-12-03)

Paths are relative to the repo root (git, branch main).

You are one of the two standing T-11 advisers (Fable, Astra). Each of you writes your **own** full proposal, **blind to the other**. Never open the other adviser's proposal files under `rounds/R1/`. A standing Sol 6.2 then rates how far the two proposals diverge, and one proposal is unified from both.

## Base
- `theory/T11_Random_Lambda/WRITEUP.tex` at commit **e60a47d**. This is the finalised WRITEUP after R0: 93 pp, with all 18 R0 findings and the HQ audit's N1–N9 applied.
- `theory/T11_Random_Lambda/rounds/R1/rulings.md`: the standing Fable judge's rulings on R1 (8 substantiated = 7 fixes, 5 nitpick, 4 already known). R1 reviewed the frozen 82b7bb0, so its line numbers refer to `rounds/R1/base/WRITEUP_82b7bb0.tex`. Map them to e60a47d by label.
- The three R1 reviews (`rounds/R1/review_{fable,neon,astra}.md`), for detail.

## What your proposal must do

1. **Fix every SUBSTANTIATED item (Fixes 1–7 of rulings.md).** You may adopt the advisory items in §3 of rulings.md where they improve a statement. Say which ones you adopt.
   - **Fix 2, head's ruling:** "L2 is not necessary under exact ALD" enters as a **numbered proposition**, labelled PROVED, with a full proof. The judge verified the mixture-prior construction. O6 is relabelled accordingly, and what stays open (a relative evidence condition, or L2 within restricted hyperprior families) is stated.
   - **Fix 6:** the Padilla PDF is now in `literature/` (arXiv 2007.07472v8). The head confirmed against it that Prop. 3's proof (App. C.3) uses Lemma 24 for eqs. (37) and (40), and that Lemma 24's proof uses Lemma 19. Cite "arXiv v8" explicitly.
2. **Restructure the WRITEUP per ADVISER_BRIEF §13** (the Large Prior template; it supersedes §11's σ-learned target and §12 item 1). Read `literature/Large Prior.pdf` §§2–3 for the template.
   - **Headline theorem:** σ FIXED, A/B alone, no moment condition. This is thm:A / cor:A1 for the specific priors P1 and P2 (floored Gamma; P2 with rate b0·n^{−r}), with the adaptive rows that hold at fixed σ under their R1-ruled labels.
   - **The algorithm and its stated deviations,** as in Large Prior §3: σ sampled; the λ draw is a truncated Gamma plus the floored ASIS move; the cap fix; δ frozen after burn-in (HQ-adopted); κ chosen in practice.
   - **Supporting:** cor:A1L (σ learned, strengthened by Fix 4).
   - **Secondary section, "Results for priors not implemented":** thm:AL, cor:A2L, P4, (M) and the oracle-free material. Nothing is deleted.
   - The Summary, the claim-table order, the owner paragraph and the Meng paragraph follow this structure.
3. **Required section "G1/G2 candidate prior"** (ADVISER_BRIEF §11 with its addendum). For each candidate (the current Gamma, n-scaled Gamma, P1, P2, growing-shape Gamma, beta-prime B0, P3, P4), state:
   - the L-conditions met, and the hyperparameter constraints;
   - the exact sampler implied (which Gibbs blocks change, and how);
   - the remaining gaps to the theorem;
   - whether the paper's VS/S designs meet every hypothesis (A/B, (M), V* ≤ V̄ at k = 2, and whether the floor sits below the truth's λ window). κ calibrations based on stored λ are PROVISIONAL.

   Start from `G1G2_CANDIDATES.md`, which is the head's reading. Confirm or correct each row there, with proof references.
4. **Pair every claim of that section with its empirical check** in `ENG_THEORY_PLAN.md` §F (V-a, V-a′, V-b, F.3, V-c, V-d), with its status. Every status is "pending" today. prop:B's contrast is "proof only (owner rule E0)": VS and S cannot separate −0.833 from −0.857.
5. **Keep the HQ rulings in force:**
   - no n^{2.5} correction; the stored λ values are "under re-examination";
   - one quantile level only;
   - "partly true" for Meng's story;
   - "a deterministic λ is not proved to …" wherever no proof exists (the Fable adviser's correction).

**Scope.** No new positive claims beyond Fix 2's proposition and what the fixes require. Labels must be honest. Everything stays PRE-REVIEW.

## Rules
- Run no R or Python, not even a version check. LaTeX (`pdflatex`, twice) is fine.
- Write ONLY your own proposal files, listed below. Do NOT edit `WRITEUP.tex` or anything else, and do not commit.
- Never cite Padilla Lemma 19 or Lemma 24 as valid.
- On a usage limit, wait for the reset. Never switch provider.

## Output
- `rounds/R1/proposal_<you>.tex`: your full proposed WRITEUP, a complete document that compiles. Also its PDF.
- `rounds/R1/proposal_<you>_summary.md`: a change summary of at most one page. It covers the fixes (Fix 1–7 → location and how), the restructure, the G1/G2 section, every label you changed, and every statement you changed together with the reason.

`<you>` is `fable` or `astra`.

Finish your final message with the summary's headline points.
