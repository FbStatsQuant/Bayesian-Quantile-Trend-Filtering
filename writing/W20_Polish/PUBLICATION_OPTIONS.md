# Publication options: title, keywords, MSC, first sentence of the abstract

*Draft for Felipe (a publication item, his decision). Nothing has been applied; no file in `paper/` was edited.*
*Basis: `paper/main.tex` (front matter), `sections/abstract.tex`, `introduction.tex`, `methodology.tex` §2.1–2.7, `theory.tex` §3.1–3.5 and `discussion.tex`, as of `abc2e7c3`.*

Current title: *Bayesian Joint Quantile Trend Filtering via Proximal MCMC with Sequential Gibbs Sampling.*
Problem: "Sequential Gibbs Sampling" no longer describes the samplers. The trend is updated by a P-MALA step on its whole conditional, followed by exact line draws and an interweaving step for $(\lambda,\theta)$ (§2.4–2.5, §2.7). The joint sampler restricts each trend to lie between the trends at the adjacent levels (§2.6–2.7). No word in the title needs to describe that sweep structure.

Rules followed throughout: no numerical performance claims (the numerical results come from earlier versions of the samplers); nothing stronger than the theorems give (no "optimal", "minimax" or "adaptive rate", since the contraction rate $n^{-(2k+1)/(2k+2)}$ is slower than the estimator's rate, per the remark after Theorem 1); no uncertainty-quantification or coverage claims (the misspecification remark in §3.3 makes no coverage statement).

---

## 1. Title options

| # | Title | What it emphasizes | Audience / venue fit |
|---|---|---|---|
| **T1 (recommended)** | **Bayesian Quantile Trend Filtering: Proximal MCMC, Non-Crossing Quantiles and Posterior Contraction** | All three contributions in the order the introduction lists them: the sampler, the joint non-crossing fit, and the two contraction theorems. | Methods with theory, e.g. JASA T&M, JRSS-B, Biometrika. The colon form reads as a complete program rather than a single trick. |
| T2 | Bayesian Joint Quantile Trend Filtering via Proximal MCMC | The smallest change from the current title: it drops only the outdated clause, so the name the coauthors already use is kept. | Methods. A safe default if the coauthors want continuity (talks, preprint). It leaves out the theory. |
| T3 | Non-Crossing Bayesian Quantile Trend Filtering with Proximal Langevin Sampling | Computation and the joint fit: P-MALA on the whole nonsmooth conditional (its proximal map is a weighted trend filtering problem) and draws that never cross. | Computational methods, e.g. JCGS, Statistics and Computing, Bayesian Analysis. |
| T4 | Posterior Contraction for Bayesian Quantile Trend Filtering with a Random Penalty | The theory: contraction at $n^{-(2k+1)/(2k+2)}$ at one level and jointly across ordered levels, under conditions on the prior of the penalty. The penalty is integrated, not tuned. | Theory, e.g. EJS, Bernoulli, AoS-style readers. It undersells the sampler. |
| T5 | Bayesian Quantile Trend Filtering for Non-Crossing Quantile Curves | Plain-language outcome: smooth-to-rough quantile curves at several levels that do not cross, with the penalty learned with the trend. | Applications (environmental baselines, growth charts), e.g. AoAS, JRSS-C. It names no algorithm and no theorem, so it promises nothing extra. |

Notes:
- "Joint" (T2) is accurate: the joint sampler (§2.6) and Theorem 2 (§3.4) both cover several levels with ordered trends.
- T4 says "with a Random Penalty" rather than "Misspecified Likelihood". It is accurate because both theorems put a prior $G_n$ on $\lambda$ at a fixed scale, and it avoids implying that the scale is random in the theory (§3.5: neither theorem covers a random $\sigma$). Robustness to the working likelihood could be added as "…under a Working Asymmetric Laplace Likelihood", at the cost of length.
- T3 uses "Proximal Langevin" for P-MALA (the proximal Metropolis-adjusted Langevin algorithm, §2.5). "Proximal MCMC" (T1, T2) is the broader and more recognizable term.

---

## 2. Keywords and classification

### Keywords (7)
1. quantile trend filtering
2. Bayesian quantile regression
3. proximal Markov chain Monte Carlo
4. non-crossing quantiles
5. posterior contraction
6. asymmetric Laplace working likelihood
7. random penalty parameter

Changes from the current list (`main.tex`, after the abstract):
- **Dropped "Gibbs sampling".** It is not distinctive; the novelty is the P-MALA trend update.
- **Dropped "ADMM".** ADMM is the comparator, not part of the method.
- **Dropped "extreme quantiles".** It rests on numerical results from the earlier samplers.
- **Kept:** quantile trend filtering, proximal MCMC and non-crossing quantiles.
- **Merged** "Bayesian inference" and "asymmetric Laplace distribution" into more specific terms.

Alternates, if the journal allows 8 or a swap is preferred:
- *trend filtering*;
- *Gibbs posterior*, which §3.3's misspecification remark uses for the posterior under misspecification (it can be confused with Gibbs sampling);
- *proximal MALA*.

### MSC 2020
Titles were checked against the official MSC2020 list (msc2020.org/MSC_2020.pdf; codes and titles copied verbatim).

**Primary:**
- **62G08**: Nonparametric regression and quantile regression.

**Secondary:**
- **62F15**: Bayesian inference
- **62G20**: Asymptotic properties of nonparametric inference (Theorems 1–2)
- **65C05**: Monte Carlo methods
- **65C40**: Numerical analysis or methods applied to Markov chains (the P-MALA sampler)
- **62P12**: Applications of statistics to environmental and related topics (air-quality application)
- **62P10**: Applications of statistics to biology and medical sciences; meta analysis (growth charts)

Optional:
- **62M10**: Time series, auto-correlation, regression, etc. in statistics (GARCH). Use it if the ordered domain is presented as time.
- **62J07**: Ridge regression; shrinkage estimators (Lasso). The $\ell_1$ penalty and Laplace prior are shrinkage, but 62G08 already covers trend filtering.

Venue notes:
- JASA, Biometrika and JRSS-B do not ask for MSC codes.
- EJS, Bernoulli and Bayesian Analysis (IMS/ISBA) ask for MSC 2020, usually 1–2 primary codes and a few secondary ones. If a second primary code is wanted, use **62F15**.

**JEL:** not relevant (no econometric application).

---

## 3. First sentence of the abstract

The current sentence defines quantile trend filtering ("Quantile trend filtering estimates a conditional quantile along an ordered domain by combining the check loss with an $\ell_1$ penalty on the differences of order $k+1$ of the trend."). Two alternatives:

**A1 (contribution first):**
> We develop a Bayesian version of quantile trend filtering, with an asymmetric Laplace working likelihood and a Laplace prior on the differences of order $k+1$ of the trend, whose posterior mode at a fixed penalty $\lambda$ and scale $\sigma$ is the quantile trend filtering estimate with penalty $\lambda\sigma$.

*Rationale:* it opens with what the paper does and ties it immediately to the estimator readers know. The second sentence would then define the check loss and penalty, or the abstract can rely on the reader knowing them.

**A2 (gap first):**
> Quantile trend filtering estimates a conditional quantile curve along an ordered domain, but its penalty must be tuned and it returns a single point estimate; we propose a Bayesian counterpart that places a prior on the penalty, updates it with the trend, and fits several quantile levels whose draws never cross.

*Rationale:* it states the motivation (tuning, point estimate only, crossing) and the answer in one sentence. It suits a broad methods readership. Unlike "quantifies uncertainty", it claims nothing about the calibration of credible sets.

---

## 4. Facts check

| Claim used above | Where the paper supports it |
|---|---|
| Asymmetric Laplace **working** likelihood; the data need not follow it | §2.2; §3.1 ("used as a working likelihood only"); misspecification remark in §3.3 |
| Laplace prior on the differences of order $k+1$, $p(\theta\mid\lambda)\propto\lambda^m e^{-\lambda\|D\theta\|_1}$ | §2.1, eq. (prior on $\theta$) |
| Truncated Gamma prior on $\lambda$, restricted to $[\ell_n,\infty)$ with $\ell_n=\kappa n^{(2k+1)/2}$; it satisfies $(\Lambda0)$, $(\Lambda1)$ and the support condition | §2.1, eq. (hyperpriors); §3.2 |
| At fixed $(\lambda,\sigma)$ the conditional posterior mode is the quantile trend filtering estimate with effective penalty $\lambda\sigma$ (A1) | Introduction, paragraph 5; §2.3 |
| P-MALA updates the trend on its whole conditional; the proximal map is a weighted trend filtering problem; the step's cost is linear in $n$ | §2.4–2.5; abstract; introduction (contributions) |
| Line draws and an interweaving step follow the P-MALA move, so "Sequential Gibbs Sampling" is no longer descriptive | §2.4 (line draws, interweaving step), §2.7 |
| Joint sampler for several levels; each trend lies between its neighbors and the draws never cross ("Joint", "Non-Crossing") | §2.6–2.7 |
| Penalty is random and updated with the trend, not selected by CV or an information criterion ("Random Penalty", "places a prior on the penalty, updates it with the trend") | §3.5, first paragraph |
| Theorem 1: single-level contraction at $n^{-(2k+1)/(2k+2)}$ in $\Delta_n^2$, fixed $\sigma_0$, $\lambda\sim G_n$ ("Posterior Contraction") | §3.3, Theorem 1 |
| Theorem 2: the joint posterior on ordered trends ($\mathcal C$) contracts at the same rate at all $J$ levels simultaneously, with independent penalties and fixed scales | §3.4, Theorem 2 |
| No "optimal"/"minimax" wording: the rate is slower than the estimator's $n^{-(2k+2)/(2k+3)}$ | §3.3, remark comparing with the estimator's rate |
| No coverage or uncertainty-calibration claim | §3.3, misspecification remark ("makes no statement about the frequentist coverage") |
| Theory is at a fixed scale, so titles do not say the scale is random | §3.5, second paragraph |
| No numerical claim in any option | Introduction, paragraph 7 and the note at the start of the numerical section: the results come from earlier versions of the samplers |
| MSC codes and titles | Official MSC2020 list (msc2020.org/MSC_2020.pdf), checked 2026-12-07 |
