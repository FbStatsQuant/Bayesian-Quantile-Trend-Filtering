# W23 Stage 1: comparative style audit of the abstract and Sections 1–3

Writer: W23 (Fable), 2026-12-09. Baseline: `work/baseline/{abstract,introduction,methodology,theory}.tex` (identical to `paper/sections/` at 855ccecc; all `file:line` references below are to these copies). Exemplar quotes are from `work/EXEMPLARS_PADILLA_BRANTLEY.md` and `work/EXEMPLARS_KOWAL_LARGEPRIOR.md`; the page numbers are those of the PDFs in `literature/`. Appendix C coverage is from `work/APPC_COVERAGE.md` ("App:line" = `paper/sections/appendix_pmala.tex`).

Short names: **[P]** Madrid Padilla & Chatterjee; **[B]** Brantley, Guinness & Chi; **[K]** Kowal, Matteson & Ruppert; **[LP]** Bedoya & Li.

---

## Part 1. What the exemplars do

### 1.1 Introduction

**E1. The object of study is on the page in the first two sentences.** No warm-up paragraph.
- [P] p. 1: "In this paper we focus on the problem of nonparametric quantile regression for the quantile sequence model. Specifically, let $y \in \mathbb{R}^n$ be a vector of independent random variables and for a given quantile level $\tau \in (0,1)$ ..."
- [LP] p. 2: "Random series priors are among the most popular choices to construct nonparametric priors in Bayesian inference. Consider the regression model given by ..."

Our introduction already opens this way (`introduction:5–14`). Keep it.

**E2. Each cited paper gets one verb and, where it matters, one limitation.** The review is a chain of short histories that ends in the gap.
- [B] p. 588: "Koenker, Ng and Portnoy (1994) proposed quantile trend filtering with $k = 1$ producing quantile trends that are piecewise linear, but they did not consider extensions to higher order differences."
- [K] pp. 6–7: "Nakajima and West (2013) provide a procedure for local thresholding of dynamic coefficients, but the computational challenges of model implementation are significant."
- [LP] p. 2: "Random series priors of this type attain adaptive near-minimax contraction rates (...). Posterior sampling, however, must then move between spaces of different dimension."

Our paragraphs 2–4 follow this pattern and need only light smoothing.

**E3. Contributions are stated in prose, counted, and each is one long sentence plus a short scope sentence.**
- [LP] pp. 2–3: "The contributions are twofold. First, we establish posterior contraction rates for product shrinkage priors on large dictionaries under prior-mass conditions adapted from Wei and Ghosal (2020). The rates are stated in the empirical prediction norm, so no compatibility condition on the design is needed and the dictionary may be redundant. Second, ..."
- [B] p. 586: "Our contributions are three-fold: ... To reduce computation time and extend the method to long time series, we develop a parallelizable ADMM algorithm."

Ours is "threefold" but sits in a single paragraph of about 330 words (`introduction:24`) that also carries operation counts. The exemplars keep counts out of the contribution statement.

**E4. The roadmap is short.** Two sentences in [LP], four or five in [B] and [K], none in [P].
- [LP] p. 3: "Section 2 introduces the large series prior and its assumptions, presents the posterior contraction theorem, and derives adaptive near-minimax rates for Hölder-type classes; all proofs are in the Appendix. Section 3 reports simulations and three real-data applications, and Section 4 concludes."

**E5. The separation between guarantees and numerics is said once, plainly, in the introduction.**
- [LP] p. 3: "The numerical illustrations use practical implementations and are interpreted separately from these guarantees."

Our paragraph on the earlier samplers (`introduction:26`) is the same kind of sentence. It stays, as it is accurate and required.

### 1.2 Model and algorithm section

**E6. Computational cost is stated at the altitude of a reason, not of a count.** One clause says what is linear and why.
- [K] p. 4: "Importantly, the proposed Gibbs sampler for the parameters in (4) is linear in the number of time points, $T$, and therefore scalable."
- [K] p. 16: "... the full conditional posterior precision matrices for $\beta$ and $h$ are $D$-banded and tridiagonal, respectively, which admit highly efficient $O(T)$ back-band substitution sampling algorithms (see the supplement for empirical evidence)."
- [B] p. 592: "The quantile trend filtering problem for a single window is a linear program with $N \times J$ parameters ... which can be solved in computational time proportional to $(NJ)^3$."

None of the four papers gives an iteration count, a number of density evaluations, or a memory order in Sections 1–3. [B] has one cost formula; [K] has four "$O(T)$" clauses, each with its reason; [LP] has none.

**E7. Implementation goes to the appendix or supplement, with a one-sentence pointer.**
- [B] p. 593: "Additional details regarding the convergence properties and stopping criteria for Algorithm 1 are in Section 1 of the Supplementary Material."
- [K] p. 29: "We provide details of the dynamic shrinkage process sampling algorithm in Section 5.1 and include the details for sampling steps (ii) and (iii) in the supplement."

**E8. A display is followed by a plain reading of it.**
- [B] p. 591: "The consensus update (7) is rather intuitive. We essentially average the trend estimates in overlapping sections of the windows ..."
- [K] p. 2: "... $\tau$ determines the global level of sparsity ..., while large $\lambda_t$ allows large absolute deviations of $\theta_t$ from its prior mean (zero) and small $\lambda_t$ provides extreme shrinkage to zero."

Our Section 2 already does this for the prior, the $\lambda$ update and the interweaving curve (`methodology:21, 96, 100`).

**E9. A section opens with its content, not with a table of contents.** Where a mini-roadmap exists it names the ideas.
- [K] p. 8: "The proposed dynamic shrinkage process contains three prominent features: (i) a dependent model for the local scale parameters ...; (ii) a log-scale representation ...; and (iii) a Gaussian scale-mixture representation ..."
- [B] p. 588: "We combine the ideas of quantile regression and trend filtering."

### 1.3 Assumptions, theorems, remarks

**E10. Assumptions are announced in one sentence, stated, then defended in plain moves:** what the condition does, a sufficient example, what it does not require.
- [LP] p. 5: "We can now state the three assumptions: one on the dictionary, one on the truth, and one on the prior."
- [P] p. 6: "Such an assumption ensures that the quantile of $y_i$ is uniquely defined and there is a uniformly linear growth of the CDF around a neighbourhood of the quantile. ... In particular, no moment assumptions are being made on the distribution of the components of $y$."

Our Section 3.1 follows this closely (`theory:30, 39, 48`).

**E11. Conditions get a role sentence each.**
- [LP] p. 6: "The three conditions play distinct roles. Condition (WG3) requires each individual coordinate to be negligible ..."

Ours: `theory:64`. Keep.

**E12. The lead-in to a theorem is one short sentence; the meaning comes after the theorem.**
- [P] p. 6: "We now state our first result which is the slow rate result for the CQTF estimator."
- [K] p. 12: "The proof of Theorem 2 is in the Appendix. Importantly, Theorem 2 demonstrates that the mass of the conditional prior distribution ... concentrates near zero ..."
- [LP] pp. 7–8: "Theorem 1 makes two assertions. The first ... concerns recovery of the function: apart from posterior mass that is exponentially small in expectation, posterior draws lie within $M_n\varepsilon_n$ of $f_0$ in the empirical prediction norm. ... It is not a statement of support recovery, since the dictionary may be redundant."

In ours the rate is stated before Theorem 1 (`theory:70`), in the theorem, and again right after it (`theory:80`); the same happens around Theorem 2 (`theory:118, 137`).

**E13. Remarks name their theorem and say one thing: a comparison, a limit, or a scope.** A concession is followed by its explanation in the same remark.
- [P] p. 6, Remark 3: "Theorem 1 can be thought of as generalizing Theorem 2.1 from Guntuboyina et al. (2020) to the quantile regression setting."
- [LP] p. 11: "The adaptation is pointwise: for each fixed truth and smoothness vector the rate is attained, in the empirical prediction norm, and no uniformity over smoothness vectors is asserted."

**E14. Generality in the data distribution is claimed as a strength, with its condition attached, and not as a disclaimer about the model.**
- [P] abstract: "In contrast, our risk bounds are shown to hold under minimal assumptions on the error variables. In particular, no moment assumptions are needed and our results hold under heavy-tailed errors."
- [P] p. 3: "Our results for quantile trend filtering estimators hold under an extremely mild assumption on the growth of the CDF's of the components of $y$ around the true quantiles."

Counts in Sections 1–3: [K] never discusses a wrong likelihood (0); [B] never does (0; it invokes the asymmetric Laplace likelihood once, p. 594, without comment); [LP] says "working model" once, in the data section (p. 16). [P] repeats "no moment assumption" about four times, each time as a positive claim tied to Assumption A. No exemplar says that the data "need not follow" its likelihood.

### 1.4 Sentence-level habits

**E15. No intensifiers and no defensive hedges; hedges are exact and attached to the mathematical scope.**
- [LP] p. 8: "It is not a statement of support recovery, since the dictionary may be redundant."
- [LP] p. 12: "The computations illustrate the method; they do not verify Theorem 1, for three reasons."

**E16. Two-clause sentences joined by a semicolon or a colon: the claim, then its limit or its content.**
- [LP] p. 6: "Assumption 1 is a normalization requirement: every dictionary element has empirical norm bounded by a fixed constant."

**E17. Navigation by inline pointers at the point of need.**
- [P] p. 3: "... see Section 2 where this assumption is stated."
- [LP] p. 6: "Corollary 1 verifies this assumption for Hölder-type $f_0$ with the Fourier and multiresolution B-spline dictionaries."

### 1.5 Where our baseline already matches

The baseline was written close to [LP]: the opening, the "threefold" contributions, the "play distinct roles" paragraph, the "We can now state the two assumptions" sentence, and the proof sketches after both theorems. The problems are concentrated in four places: the cost paragraph of Section 2.5 and its echo in the introduction; the section-opening roadmaps; the repeated statement about the working likelihood; and repetition of the contraction statement and of the prior's numerical form.

---

## Part 2. Inventory of passages to change

Dispositions: **REWRITE** = rewrite naturally; **TRIM** = remove; **VERIFY-TRIM** = trim only because Appendix C states it (location given); **KEEP** = examined and kept, with the reason.

### 2.1 The four statements about the working likelihood (Felipe's flag 3)

| # | where | quote | problem | disposition |
|---|---|---|---|---|
| L1 | `abstract:2` | "The data need not follow the working likelihood: the results require two conditions on their distribution functions near the quantiles and a bound $\bar V$ ..." | Disclaimer, first of four. | REWRITE: one positive clause on the conditions on the data; no "need not". |
| L2 | `introduction:24` | "The data are not assumed to follow the asymmetric Laplace distribution; both results require two conditions on their distribution functions near the quantiles, adapted from ..., and a bound $\bar V$ ..., and no moment condition." | Disclaimer, second of four. | REWRITE: "Both results hold under two conditions on the distribution functions of the data ...; no moment condition is required." (E14) |
| L3 | `theory:16` | "... and the asymmetric Laplace density \eqref{eq:ald} is used as a working likelihood only: the data are not assumed to follow it." | Disclaimer, third of four, in the setting. | TRIM here; the point moves into the single remark (L4). The setting keeps "Under the working likelihood \eqref{eq:ald} ..." at `theory:23`. |
| L4 | `theory:92–94` | Remark (Misspecification): "Every probability statement in Theorem 1 is under the true distribution of the data, which need not be asymmetric Laplace. ... Misspecification does affect the spread of the posterior ..." | Fourth statement; title and last sentence read defensively. | REWRITE as the one statement of Section 3, as a strength: the theorem holds for every distribution of the data that satisfies its hypotheses, with no requirement that the working likelihood be correct; then the Gibbs-posterior reading, the reason the quantile is the target, and the coverage scope, all kept. |

Related, not disclaimers: `methodology:33` ("The working likelihood is ...") and `methodology:61` ("is the posterior under the ALD likelihood") are natural uses and stay. Outside W23's files, `discussion.tex:6` ends with "and the data need not follow the working likelihood": a fifth statement, reported to the task lead in `drafts/CHANGES.md`.

### 2.2 Abstract

| # | where | quote | problem | disposition |
|---|---|---|---|---|
| A1 | `abstract:2` | see L1 | | REWRITE |
| A2 | `abstract:2` | "the mean squared error of the single-level sampler is within a factor of $1.22$ of that of a horseshoe Gibbs sampler" | Reads like a tolerance check. In `simulations.tex:23` and its Table, the ratio of Bayesian-PMALA to the horseshoe on the VS signal runs from $0.90$ to $1.219$ (largest: Beta noise, $\tau=0.95$, $0.007913/0.006493$). | REWRITE: "at most $22\%$ larger than", the same fact in plain form. |
| A3 | `abstract:2` | "We establish that, for a fixed scale and a prior on the penalty that has no mass below ... simultaneously; a truncated Gamma prior satisfies these conditions." | Long, but it is the one complete statement of the result in the abstract. | KEEP |
| A4 | `abstract:2` | "The numerical results were obtained with earlier versions of the samplers, in which the prior on the penalty is not truncated." | Required honesty statement. | KEEP verbatim |

### 2.3 Introduction

| # | where | quote | problem | disposition |
|---|---|---|---|---|
| I1 | `introduction:14` | "Optimization and posterior sampling have both been proposed for this problem; we describe them next." | Announcement sentence. It is the device of [LP] p. 2 ("we describe them next"). | KEEP |
| I2 | `introduction:16` | "Quantile trend filtering was developed by ... . \citet{madrid2022risk} established risk bounds for the estimator. The method, however, returns ..." | Four short sentences in a row; the risk-bound sentence interrupts the description of the method. | REWRITE lightly (join with a semicolon). |
| I3 | `introduction:18` | "\citet{onizuka2024fast} use horseshoe shrinkage on each difference. Their Gibbs sampler draws the trend ...; in their implementation this draw is costly for long series." | Fine; "in their implementation" is an exact hedge (the cost belongs to the code, `scalability.tex:48`). | KEEP, light smoothing |
| I4 | `introduction:22–24` | one paragraph of about 330 words: sampler, joint sampler, three prior conditions, two rates, data conditions | Contributions are hard to find; exemplars use one to two sentences per contribution (E3). | REWRITE: split into the computational contributions (first, second) and the theoretical one (third). |
| I5 | `introduction:24` | "A sweep also draws the trend exactly along a fixed set of directions, at $O(n\log n)$ operations per direction, and each fit computes these directions once by a dense eigendecomposition (Section 2.5)." | Felipe's flag 1: code-audit detail in the contribution statement; repeats `methodology:178`. | VERIFY-TRIM: line draws at App:112; $O(n\log n)$ per direction and the dense eigendecomposition at App:117. Replaced by a pointer to Section 2.5 for the cost of a full sweep, so that "linear in $n$" is claimed for the P-MALA move only. |
| I6 | `introduction:24` | see L2 | | REWRITE |
| I7 | `introduction:26` | "is within a factor of $1.22$ of that of the horseshoe sampler on a signal with varying smoothness" | Felipe's flag 2. Same facts as A2. | REWRITE: "close to that of the horseshoe sampler, at most $22\%$ larger". |
| I8 | `introduction:26` | "The numerical results of Section 4 were obtained with earlier versions of the samplers, in which the prior of $\lambda$ is a Gamma distribution without the truncation (Appendix C.7)." | Required honesty statement. | KEEP verbatim |
| I9 | `introduction:28` | "Section 2 presents the model and the two samplers; computational details are in Appendix C. Section 3 states the assumptions on the data, the conditions on the prior of the penalty, and the contraction theorems for one quantile level and for several ordered levels; the proofs are in Appendix A, and Appendix B analyzes the assumptions. Section 4 reports ..." | About 75 words with nested semicolons; longer than [LP]'s. | REWRITE: shorter, same pointers. |
| I10 | `introduction:30` | Notation paragraph | Definitions used by the whole paper. | KEEP verbatim |

### 2.4 Section 2

| # | where | quote | problem | disposition |
|---|---|---|---|---|
| M1 | `methodology:5` | "This section presents the model and the two samplers. Section 2.1 states ... Section 2.2 introduces ..., and Section 2.3 gives ... Section 2.4 lists ..., and Section 2.5 describes ... Section 2.6 extends ..., and Section 2.7 gives ..." | Felipe's flag 2: a table of contents in prose (seven clauses). | REWRITE: two sentences that name the ingredients of the model and group the subsections (E9). |
| M2 | `methodology:14` | "Until Section 2.6, $\theta$, $z$, $\lambda$, and $\sigma$ refer to a single level $\tau$; Section 2.6 attaches the level index." | Lists symbols not yet defined ($z$, $\sigma$). | REWRITE |
| M3 | `methodology:16` | "when $n \le k+1$, $D$ has no rows and the penalty vanishes" | Edge case of interest to the code only; Section 3 assumes $n>k+1$, and $m=\max(n-k-1,0)$ stays in the text and in the Notation paragraph. | TRIM (not an implementation detail, so not an Appendix C item; listed in CHANGES.md). |
| M4 | `methodology:28` | "The prior of $\lambda$ is thus a truncated Gamma distribution, that is, a Gamma distribution conditioned on ..." | Double gloss ("thus ..., that is, ..."). | REWRITE |
| M5 | `methodology:28` | "We use $a_0=b_0=1$ and $\kappa=10^{-4}$; Section 3.2 states the conditions ... Following ..., we use $k=2$, ...; the prior of the penalty is then ..." | Two "we use" sentences split by a pointer. | REWRITE: one sentence for the pointer, one for the values. All values stay (they are not in Appendix C: coverage H2–H4). |
| M6 | `methodology:77` | "A sweep updates the blocks ... in this order ...; the three conjugate conditionals are derived in ... One sweep has five steps: the four block updates and, during the burn-in, an update of the P-MALA step size." | Counting sentences. | REWRITE: one sentence for order and adaptation, one for the pointer. The order and "five steps" stay (the joint section refers to them). |
| M7 | `methodology:84` | "This conditional is not a standard distribution: $U$ is a weighted quadratic plus the $\ell_1$ penalty, convex but not differentiable wherever ..." | Fine in content; slightly inverted. | REWRITE lightly |
| M8 | `methodology:90` | "The draw is exact, and it refreshes the weights ..." | "Exact" for $z$ is qualified by Appendix C: the individual sampler restricts each $z_i$ to $[10^{-8},10^{4}]$ (App:130(i), App:136). | REWRITE: drop "exact" for the $z$ draw; the restriction is stated where the two samplers are compared (M19). No hedge added. |
| M9 | `methodology:100` | "$q$ cycles through $10$, $20$ and $40$, one value per sweep" | Run setting. | VERIFY-TRIM the three values: App:75 ("cycles through $10$, $20$ and $40$, one value per sweep") and App:141. Section 2 keeps "cycles through three values, one per sweep". |
| M10 | `methodology:107` | "... so no tuning constant changes in the retained sweeps." | Needed for validity of the retained kernel. | KEEP |
| M11 | `methodology:109` | "The first $H = 200$ sweeps of the burn-in are a warm-up ..." | Run setting; Algorithm 1 uses the symbol $H$. | VERIFY-TRIM the value $200$: App:107 ("The first $H = 200$ sweeps") and App:141. |
| M12 | `methodology:109` | "One run is stated in Algorithm 1. ... Initialization, warm-up, and numerical safeguards are given in Appendix C.5." | Two bare pointer sentences around the interval rule. | REWRITE: one pointer sentence. The $2.5\%$/$97.5\%$ rule stays (it is nowhere else: coverage F11). |
| M13 | `methodology:166, 173` | "The move leaves the conditional \eqref{eq:Utheta} invariant: ..." and "...; the move is therefore a valid Metropolis–Hastings kernel." | Validity argued in two places. | REWRITE lightly; both facts stay ($T$ deterministic; $M$ free of $\theta$). |
| M14 | `methodology:175` | "Every linear system is banded with half-bandwidth $k+1$, and one factorization serves the forward and reverse maps; the work of a P-MALA move is therefore linear in $n$." | Right altitude; the fixed iteration count, which the conclusion needs, is in the previous sentence only. | REWRITE lightly: tie "linear in $n$" to the fixed number of iterations and the banded systems. |
| M15 | `methodology:178` | "A sweep takes $O(I n + n_{\mathrm{dir}}\, n\log n + S n)$ operations, where $I = 2\times150$ is the number of ADMM iterations of the two proximal maps, $n_{\mathrm{dir}}$ is the number of line-draw directions, each of which sorts $n + m$ breakpoints, and $S$ is the number of density evaluations of the slice sampler in the interweaving step. In addition, each fit computes the directions once, by a dense eigendecomposition of $D^\top D$ that takes $O(n^3)$ operations and $O(n^2)$ memory (Appendix C.5)." | Felipe's flag 1: reads like an internal cost audit. | REWRITE at the altitude of E6, piece by piece: (a) $150$ iterations: VERIFY-TRIM, App:31 and App:141; (b) the product $I=2\times150$ and the term $O(In)$: not in Appendix C (coverage A3); replaced by "fixed number of iterations" and "linear in $n$" for the move, which keep the content; (c) sorting of $n+m$ breakpoints: VERIFY-TRIM, App:117; $O(n\log n)$ per direction stays; (d) $S$ and the term $Sn$: not in Appendix C (coverage A6); kept as "each density evaluation of the slice sampler is linear in $n$", without the symbol; (e) dense eigendecomposition, $O(n^3)$ operations, $O(n^2)$ memory: VERIFY-TRIM, App:117; Section 2 keeps "computed once per fit ... not linear in $n$" with the pointer. No sentence says or implies that a sweep is linear in $n$. |
| M16 | `methodology:183` | "We first define the joint target and the bounds, then list the steps that differ from the individual sampler; Section 2.7 gives the constrained trend and interweaving updates." | Roadmap sentence. | TRIM |
| M17 | `methodology:198` | "In \eqref{eq:joint_target} the penalties ... are independent under the prior, each with ..., because the levels share $n$; each level has its own scale ..." | Fine in content; opens on the label. | REWRITE lightly |
| M18 | `methodology:202` | "...; the sampler draws each $\sigma_j$, a case that the theorem does not cover (Section 3.5)." | Exact scope statement (E15). | KEEP, tightened |
| M19 | `methodology:226, 228` | "\emph{Latent variables $z_j$.} Unchanged: \eqref{eq:zupdate} at $\tau=\tau_j$." / "\emph{Likelihood scale $\sigma_j$.} Unchanged: ..." | A five-item list in which two items say "Unchanged". | REWRITE: one sentence for what is unchanged, then a list of the three steps that change. Every fact kept. |
| M20 | `methodology:231` | "For $J=1$ the joint sampler reduces to the individual sampler, except for one numerical safeguard on the latent draws (Appendix C.5)." | Felipe's flag 2: says there is an exception without saying what it is. | REWRITE: state it. The individual sampler restricts each latent draw $z_i$ to a bounded interval and the joint sampler does not (App:130(i), App:136); the interval itself stays in Appendix C. |
| M21 | `methodology:231` | "Algorithm 2 summarizes one run. Every retained draw satisfies \eqref{eq:joint_order}; consequently, neither the draws nor the pointwise posterior means cross at the observed indices." | Fine. | KEEP |
| M22 | `methodology:283` | "...; otherwise it is computed by a primal–dual interior-point method with banded Newton systems, so each map still costs $O(n)$ per iteration (Appendix C.3)." | Right altitude; the statement is only partly in Appendix C (coverage G2), so it must stay. | KEEP |
| M23 | `methodology:22–23, 177, 220–222` | provenance comments | Not rendered. | KEEP, each on its own line; the comment at 177 is extended with the W23 note. |

### 2.5 Section 3

| # | where | quote | problem | disposition |
|---|---|---|---|---|
| T1 | `theory:12` | "This section studies ... Section 3.1 describes ... Section 3.2 states ... Section 3.3 presents ... Section 3.4 extends ... Section 3.5 relates ... All proofs are in Appendix A." | Felipe's flag 2: table of contents in prose. | REWRITE: name the two theorems and what they rest on; keep the pointer to the proofs. |
| T2 | `theory:16` | see L3 | | TRIM |
| T3 | `theory:66` | "At the values $a_0=b_0=1$, $\kappa=10^{-4}$, and $k=2$ of Section 2.1, the prior is the $\mathrm{Gamma}(1,n^{-3})$ distribution restricted to $[10^{-4}n^{5/2},\infty)$." | Repeats `methodology:28` word for word. | TRIM the repeated form; keep a clause saying that the default values of Section 2.1 are covered. |
| T4 | `theory:70` | "The theorem below states that, when the prior of the penalty satisfies the three conditions, the posterior \eqref{eq:post-random} concentrates around $\thetas$ at the rate $n^{-(2k+1)/(2k+2)}$ in the loss $\Delta_n^2$." | Restates the theorem before it is stated; the paragraph after the theorem restates it again (E12). | REWRITE: one-line lead-in; the reading in words goes after the theorem. |
| T5 | `theory:80` | "Posterior draws lie within ... apart from posterior mass that vanishes in expectation; the rate has no logarithmic factor. For the default $k=2$, the rate is $n^{-5/6}$. ..." | Good content; three clipped sentences. | REWRITE lightly; every claim kept. |
| T6 | `theory:82` | proof sketch of Theorem 1 | Good ([LP] p. 8 pattern). | KEEP, minimal smoothing |
| T7 | `theory:84–90` | Remark (Comparison with the rate of the estimator) | Mathematically dense but each sentence carries a claim; Appendix C cites this section for the window heuristic (App:123). | KEEP all claims; minimal smoothing. |
| T8 | `theory:92–94` | see L4 | | REWRITE |
| T9 | `theory:105` | "Theorem 1 concerns a single quantile level, and curves fitted one level at a time can cross. ... This section extends the theorem to that posterior." | Fine. | KEEP, light smoothing |
| T10 | `theory:118` | "Theorem 2 below states that, under the assumptions and the conditions of Theorem 1 imposed at every level, the joint posterior concentrates around the $J$ true quantile curves simultaneously, at the rate of Theorem 1. Three requirements are added ..." | The first sentence restates the theorem; the reading after the theorem says the same (`theory:137`). | REWRITE: keep the three added requirements as the lead-in; the reading stays after the theorem. |
| T11 | `theory:139` | "... $M$ is the largest of the $M_{(j)}$, and $C$ is twice the sum of the $C_{(j)}$ plus the sum of the $c_{(j)}$, where $c_{(j)}\,n^{-1/(2k+2)}$ bounds the probability of an exceptional event of the data at level $j$." | Reads the display back in words. | REWRITE: keep what the words add (dependence on $J$; the meaning of $c_{(j)}$; the role of $\underline\kappa$); the display carries the rest. |
| T12 | `theory:139` | `... separation of the true curves. % W18, TD ruling ...` | A comment after text on the same line, in the middle of a paragraph. | REWRITE: comment moved to its own line. |
| T13 | `theory:137, 151` | "The prior \eqref{eq:hyperpriors} satisfies the conditions of the theorem, as in Section 3.2 ..." / "The prior \eqref{eq:hyperpriors} of the model satisfies the three conditions." | Third and fourth statements of the same fact (after `theory:66`). | REWRITE: `theory:137` kept (it states what Theorem 2 covers); `theory:151` folded into the sentence that uses it. |
| T14 | `theory:153` | "This is a modeling choice, and neither theorem covers the posterior with a random $\sigma$." | Exact scope statement (E15). | KEEP |
| T15 | `theory:144–146` | Remark (Scope) | Exact scope statement. | KEEP |

### 2.6 Repetition across sections

| # | what | where it appears | disposition |
|---|---|---|---|
| R1 | Contraction at the rate $n^{-(2k+1)/(2k+2)}$ | `abstract:2`; `introduction:24`; `theory:70`; Theorem 1; `theory:80`; `theory:118`; Theorem 2; `theory:137` | Stated in full in the abstract, once in the introduction, and in Section 3 in the theorems and in the reading after each; the two pre-theorem restatements (T4, T10) go. |
| R2 | Numerical form of the default prior | `methodology:28`; `theory:66` | Once, in Section 2.1 (T3). |
| R3 | The sweep's line draws and the eigendecomposition | `introduction:24`; `methodology:84`; `methodology:178` | Described once in Section 2.4; cost once in Section 2.5 (I5, M15). |
| R4 | Working likelihood | L1–L4 | One statement, in Section 3. |
| R5 | "curves fitted one level at a time can cross" | `methodology:183`; `theory:105` | KEEP both: each opens the topic in its own section. |
