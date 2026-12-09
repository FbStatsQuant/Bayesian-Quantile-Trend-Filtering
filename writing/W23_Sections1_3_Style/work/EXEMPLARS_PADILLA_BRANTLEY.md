# Exemplar passages: Madrid Padilla & Chatterjee and Brantley, Guinness & Chi (Sections 1-3 only)

Purpose: give the W23 writer verbatim material to study cadence in two papers we build on. Read-only extraction; nothing in the paper was changed.

**Sources and conventions**

- **[P]** = `literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf`. The file is the arXiv v8 text (arXiv:2007.07472v8, 28 Aug 2021) of the Biometrika paper. Page numbers are this PDF's printed page numbers (1-12 for Sections 1-3), and the Biometrika pagination may differ. Structure of this version: 1 Introduction (1.1 Introduction, 1.2 Notation, 1.3 Summary of Our Results, 1.4 Some Related Literature), 2 Main Results (2.1 Assumption ... 2.5), 3 Proof Ideas, 4 Experiments, 5 Discussion.
- **[B]** = `literature/Brantley_2020.pdf` (AOAS 2020, vol. 14, no. 2, pp. 585-604). Page numbers are the journal's printed page numbers. Sections 1-3 are Introduction (585-586), Baseline trend estimation (587-593) and Model selection (593-594). **[B] has no theory section, no assumptions block and no theorems.** Its model section is where the algorithm lives, so for (e) the closest analogues are quoted.
- Quotes are verbatim, lightly cleaned (hyphenation and line breaks removed). Math symbols were lost in text extraction, so formulas are re-typed in LaTeX from the context. The surrounding words are exact. Ellipses `[...]` mark omissions.
- The 2.1.1 sub-subsection of [B] and Sections 2.3.1/2.3.2 are quoted where they matter. The simulation sections (Section 4 onward) are out of scope except where flagged "outside scope".

---

## 1. Padilla & Chatterjee [P]

### (a) How the introduction opens (first two paragraphs, verbatim)

p. 1, paragraph 1:

> In this paper we focus on the problem of nonparametric quantile regression for the quantile sequence model. Specifically, let $y \in \mathbb{R}^n$ be a vector of independent random variables and for a given quantile level $\tau \in (0,1)$, let $\theta^*$, a vector of $\tau$-quantiles of $y$, be given by $\theta^*_i = \arg\min_{a \in \mathbb{R}} E\{\rho_\tau(y_i - a)\}$ where $\rho_\tau(x) = \max\{\tau x, (\tau-1)x\}$ is the usual check function used for quantile regression. Upon observing $y$, the problem is to estimate the vector of quantiles $\theta^*$. We call this the quantile sequence model. This generalizes the usual Gaussian sequence model where the quantile $\tau$ is taken to be 0.5 and the distribution of $y$ is taken to be multivariate normal with the covariance matrix a multiple of identity.

p. 1-2, paragraph 2:

> Our main focus in this paper is on signals (quantile sequences) that have bounded $r$th order total variation. For a vector $\theta \in \mathbb{R}^n$, let us define $D^{(0)}(\theta) = \theta$, $D^{(1)}(\theta) = (\theta_2 - \theta_1, \ldots, \theta_n - \theta_{n-1})$ and $D^{(r)}(\theta)$, for $r \ge 2$, is recursively defined as $D^{(r)}(\theta) = D^{(1)}(D^{(r-1)}(\theta))$. Note that $D^{(r)}(\theta) \in \mathbb{R}^{n-r}$. For simplicity, we denote the operator $D^{(1)}$ by $D$. For any positive integer $r \ge 1$, let us now define the $r$th order total variation of a vector $\theta$ as follows: $TV^{(r)}(\theta) = n^{r-1}\|D^{(r)}(\theta)\|_1$ (1) where $\|\cdot\|_1$ denotes the usual $\ell_1$ norm of a vector.

Observations for the writer:

- There is no motivating application and no hook. The first sentence announces the object of study ("In this paper we focus on...") and the second defines it. The model is defined before any literature is mentioned.
- The abstract (before Section 1) carries the whole headline: "Corresponding results for the usual trend filtering estimators are known to hold only when the errors are sub-Gaussian. In contrast, our risk bounds are shown to hold under minimal assumptions on the error variables." (abstract, p. 1)
- Immediately after (p. 2) comes Remark 1, which gives the intuition for the scaling: "The $n^{r-1}$ term in the above definition is a normalizing factor and is written following the convention adopted in the trend filtering literature [...]. Thus, for natural instances of $\theta^*$, the reader can imagine that $TV^{(r)}(\theta^*) = O(1)$."

### (b) How literature is woven in (five examples)

1. p. 2, state of the art placed right after the estimators are defined:
   > The PQTF estimator has already been proposed in the literature. The PQTF estimator with $r = 1$ appeared in Li and Zhu (2007). When $r = 1$, we refer to the PQTF estimator as quantile fused lasso. More recently, Brantley et al. (2020) proposed the general quantile trend filtering estimator (PQTF) of order $r \ge 1$. However, to the best of our knowledge, not much is known about the theoretical properties (such as risk bounds) of the PQTF and the CQTF estimators.

2. p. 3, mean-regression history as setup for the gap:
   > A continuous version of these trend filtering estimators, where discrete derivatives are replaced by continuous derivatives, was proposed much earlier in the statistics literature by Mammen and van de Geer (1997) under the name locally adaptive regression splines. By now, there exists a body of literature studying the risk properties of trend filtering under squared error loss. There exists two strands of risk bounds for trend filtering in the literature focussing on two different aspects.

3. p. 3, the two "strands" then each pinned to citations:
   > Secondly, it is also known that an ideally tuned trend filtering (of order $r$) estimator can adapt to $\|D^{(r)}\theta^*\|_0$, the number of non zero elements in the $r$th order differences, under some assumptions on $\theta^*$. Such a result has been shown in Guntuboyina et al. (2020) and Ortelli and van de Geer (2019a).

4. p. 5, citing a rival approach and then setting it aside:
   > In the context of median regression in one dimension, the authors in Brown et al. (2008) showed that a wavelet-based quantile regression approach attains minimax rates for estimating the median function [...]. However, our focus in this paper is not on wavelet methods. Despite the optimality of wavelet methods, it is also known that total variation based methods can outperform wavelet methods in practice, see Tibshirani (2014); Wang et al. (2016).

5. p. 6 (Remark 3), citations as the anchor for a theorem's meaning:
   > Theorem 1 can be thought of as generalizing Theorem 2.1 from Guntuboyina et al. (2020) to the quantile regression setting. Aside from the different loss $\ell_n(\cdot)$ and our result being a $O_{pr}$ statement, our result also differs from Theorem 2.1 in Guntuboyina et al. (2020) in that our upper bound has an extra term.

Further pattern: literature appears in three places. (i) Section 1.1 gives short "who proposed what" sentences. (ii) Section 1.3 gives the mean-regression results as the template that is being extended. (iii) Section 1.4 "Some Related Literature" (pp. 4-5) is a separate sub-section that comes **after** the summary of results, and it begins: "In this section we mention some other existing works in the literature which are closely related to our work." The tone throughout is "X showed...; our result generalizes it to the quantile setting."

### (c) How the contributions are stated; roadmap paragraph?

There is no bulleted contribution list and **no roadmap paragraph** ("The rest of the paper..."). A search of the whole PDF for "rest of", "organized" and "outline" finds only proof-outline mentions. Navigation is done by inline cross-references such as "see Section 2 where this assumption is stated" (p. 3) and "See Section 5 where we state precisely in what sense this is minimax rate optimal" (p. 4). Contributions are stated in prose in Section 1.3 "Summary of Our Results" (pp. 3-4). Verbatim:

p. 3:
> Our goal in this paper is to extend these two types of results for quantile trend filtering estimators under minimal assumptions on the distribution of the components of the data vector $y$. We are able to do this to a large extent with two main differences from the existing results. To the best of our knowledge, the results for usual trend filtering all hold under sub-Gaussian noise and under mean squared error loss. Our results for quantile trend filtering estimators hold under an extremely mild assumption on the growth of the CDF's of the components of $y$ around the true quantiles; see Section 2 where this assumption is stated.

p. 4, headline results one at a time:
> In our first result in Theorem 1, we show that the CQTF estimator satisfies $\ell_n^2(\hat\theta^{(r)}_V - \theta^*) = O_{pr}(n^{-2r/(2r+1)})$, where the notation $O_{pr}(\cdot)$ is defined in Section D.1. Therefore, the CQTF estimator attains the minimax rate for estimating signals in $BV_n^{(r)}(V)$. [...] These results generalize the slow rate results for trend filtering to the quantile setting.

> Now let us consider the case when $\|D^{(r)}\theta^*\|_0 = s$ and the elements of $\{j : (D^{(r)}\theta^*)_j \neq 0\}$ satisfy a minimal spacing condition. In Theorem 2 we prove that, with an ideal tuning parameter $V = TV^{(r)}(\theta^*) = V^*$, the CQTF estimator satisfies [display (5)]. Our result generalizes the fast rate results of Guntuboyina et al. (2020) to the quantile setting.

p. 4, the extensions beyond the main estimator:
> In this paper we actually formulate a general quantile sequence problem under convex constraints. [...] We prove a general result bounding the risk of $\hat\theta_K$ in terms of the Rademacher width of $K$; see Theorem 7 in Section 3. Therefore our proof technique can potentially be used for other CQSE estimators with different constraint sets $K$.

p. 4, a plain statement of novelty:
> To the best of our knowledge, quantile total variation denoising has not been proposed and studied before in the literature.

Length of the "roadmap-like" material: none as a paragraph. Section 3's opening (p. 10) is a two-sentence signpost: "In this section, we provide an overview of the main ideas underlying our proofs. Full proofs (along with proof outlines for the major theorems) are given in the Appendix."

### (d) How the model and algorithm are introduced; computational cost in Sections 1-3

**Model.** Introduced in Section 1.1 (p. 1) as the "quantile sequence model" (verbatim in (a)). The estimators are then defined with a "Let us now define" lead-in and a one-line gloss after each display (p. 2):

> Let us now define the constrained quantile trend filtering (CQTF) estimator which is one of the main objects of study in this paper, and it is given as [display (2)]. Here $V$ is a tuning parameter.
>
> The other estimator we focus on in this paper is the penalized quantile trend filtering estimator (PQTF) defined as follows: [display (3)] for a tuning parameter $\lambda > 0$. This is the quantile regression version of the standard trend filtering estimator proposed first by Kim et al. (2009).

Then the structural fact the reader needs (p. 2): "Due to $\ell_1$ penalization both the CQTF and PQTF estimators enforce $D^{(r)}(\hat\theta^{(r)}_V)$ and $D^{(r)}(\hat\theta^{(r)}_\lambda)$ respectively to be sparse. [...] For this reason, just like the usual trend filtering estimators, the CQTF and the PQTF estimators both fit discrete splines."

**Algorithm.** **No algorithm is displayed or derived in Sections 1-3.** The paper has no algorithm box, no ADMM update and no per-iteration cost. The algorithm appears only as a pointer to others' work (below) and in Section 4 ("implemented in R via ADMM, similarly to Brantley et al. (2020), using the R package 'glmgen'", p. 12, outside scope).

**Every sentence about computational cost, complexity or scaling in Sections 1-3 (verbatim, exhaustive):**

1. p. 5 (Section 1.4): "It is known that both attain similar rates over appropriate bounded variation function classes but trend filtering is computationally more efficient; see Tibshirani (2014)."
2. p. 5 (Section 1.4, "On the computational front" paragraph, complete): "On the computational front, it is known that the usual trend filtering estimator with $r = 1$ can be solved in $O(n)$ time, see for instance Johnson (2013). More recently, Hochbaum and Lu (2017) showed that the corresponding quantile fused lasso estimator (PQTF) with $r = 1$, can be computed in $O(n \log n)$ time. For $r > 1$, Brantley et al. (2020) proposed an alternating direction method of multipliers (ADMM) based algorithm for computing PQTF estimators of order $r$."
3. p. 7 (opening of Section 2.3, before Theorem 3): "From a computational point of view the penalized quantile trend filtering seems to present a more appealing method than its constrained counterpart. The optimization problems corresponding to the CQTF and the PQTF estimators are both linear programs that can be solved using any generic linear programming software. However, the PQTF optimization problem has special structures that enable more efficient computation. Existing works (e.g Hochbaum and Lu (2017); Brantley et al. (2020)) have studied different types of algorithms that can efficiently solve the penalized quantile trend filtering problem. This is in contrast to the CQTF optimization problem that has not received similar attention from a computational perspective perhaps due to its inherent difficulty. This makes it important to also study the risk properties of the PQTF estimator."
4. p. 8 (Remark 8, tuning not cost, but the only other practical remark): "For our simulations, we have found that the BIC based approach suggested in Brantley et al. (2020) to choose the tuning parameter in a data driven way works well."

Section 3 (proof ideas) contains no computational sentences. Net: **about 4 sentences of citation-based computational remarks plus the 6-sentence paragraph in 2.3, all in prose, with no cost of their own algorithm.** The computational point is used as an argument for why the penalized estimator deserves theory ("This makes it important to also study...").

### (e) Assumptions, theorems, remarks

**How the assumption is introduced and motivated** (Section 2.1, pp. 5-6). It is a single named assumption, introduced by a conventions paragraph, then stated, then defended in four plain moves:

p. 5, lead-in:
> For all our theorems, unless stated otherwise, we consider any fixed quantile level $\tau \in (0,1)$, and any fixed integer $r \in \{1, 2, \ldots\}$. The quantities $\epsilon_i = y_i - \theta^*_i$, $i = 1,\ldots,n$ which are unobservable are referred to as the errors. [...] We state all of our results under the following assumption on the distribution of the components of $y$.

p. 5, the assumption: "Assumption A: There exist constants $L > 0$ and $f > 0$ such that for any positive integer $n$ and any $\|\delta\|_\infty \le L$ we have for all $i = 1,\ldots,n$, $|F_{y_i}(\theta^*_i + \delta_i) - F_{y_i}(\theta^*_i)| \ge f|\delta_i|$, where $F_{y_i}$ is the CDF of $y_i$."

p. 6, motivation (verbatim):
> If the cumulative distribution functions $F_{y_i}$ have probability density functions $f_{y_i}$ with respect to Lebesgue measure then Assumption A is a weaker assumption than requiring that for any positive integer $n$, [display] which appeared as Condition 2 in He and Shi (1994), and is related to condition D.1 in Belloni and Chernozhukov (2011). Such an assumption ensures that the quantile of $y_i$ is uniquely defined and there is a uniformly linear growth of the CDF around a neighbourhood of the quantile. An assumption of such a flavor (making the quantile uniquely defined) is clearly going to be necessary. We think this is a mild assumption on the distribution of $y_i$ as this should hold for most realistic sequences of distributions. For example, if the $y_i$'s are independent draws from any density with respect to the Lebesgue measure that is bounded away from zero on any compact interval then our assumption will hold. In particular, no moment assumptions are being made on the distribution of the components of $y$.

The sequence is: (1) the assumption is compared to the nearest literature assumption; (2) what it does mathematically; (3) why something like it is necessary; (4) a hedged "we think this is mild" plus a concrete sufficient example; (5) what it does *not* require.

**Sentence before a theorem** (single plain signposts, p. 6-7):
- p. 6: "We now state our first result which is the slow rate result for the CQTF estimator."
- p. 6: "We now state our fast rate result for the CQTF estimator."
- p. 7 (opening of 2.3, quoted in (d)); then "We now present our slow rate result for the PQTF estimator." and "We now present our fast rate result for the PQTF estimator."
- p. 9: "The following theorem extends this result to the quantile setting." (preceded by "These works show that a well tuned TVD estimator is nearly (up to log factors) minimax rate optimal over the class $\{\theta : TV(\theta) \le V\}$ of bounded variation signals in any dimension.")
- p. 10 (Theorem 7): "We first prove a general result about the CQSE estimator (defined in (6)) when the constraint set $K$ is convex."

**What follows a theorem.** Theorems are followed immediately by numbered Remarks; there is little free prose. The Remarks do four jobs: (i) say what the constant or dependence is and when it is harmless, (ii) place the result against the mean-regression theorem, (iii) concede a gap, (iv) say what is shown in the proof. Examples:

- Remark 2 (p. 6), interpretation of a constant: "The above theorem holds for any $\tau \in (0,1)$. The role of $\tau$ is not made explicit on the right hand side in Theorem 1. The proof of Theorem 1 reveals that the closer $\tau$ is to $\{0,1\}$, the larger the constants are in the upper bound in Theorem 1."
- Remark 3 (p. 6), concedes the extra term and then rescues it: "This is the factor [...] which can go to infinity if $V$ grows faster than $n^{r-1}$. However, under the natural scaling $V^* = O(1)$ one can choose $V = O(1)$ as well and thus the above term is also $O(1)$."
- Remark 4 (p. 7), reads the rate in words: "Theorem 2 shows that the constrained quantile trend filtering estimator attains, off by a logarithmic factor, the rate attained by an oracle estimator that knows the set $S$. Thus, Theorem 2 can be thought of as generalizing Theorem 2.2 of Guntuboyina et al. (2020) to the quantile setting."
- Remark 6 (p. 7), explains a presentational choice: "However, this dependence on $V^*$ is not simple to state and thus for clarity of presentation we state the above theorem only under the natural scaling $V^* = \Theta(1)$."
- Remark 7 (p. 8), concedes a limit and attributes it: "We rely on the proof machinery developed in Ortelli and van de Geer (2019a) which explains why we can only prove the above theorem for $r \le 4$."
- Remark 8 (p. 8), practical robustness claim with hedge: "In this sense, for attaining the fast rates the PQTF estimator seems to be more robust to the choice of tuning parameter."

Remarks are one to five sentences, always start by naming the theorem ("Theorem 1 can be thought of...", "Theorem 2 shows that...", "Theorem 4 shows that..."), and every Remark that benchmarks against the mean-regression result ends with "to the quantile setting."

### (f) Statements about misspecification, robustness, no distributional assumption (with count)

[P] does not discuss *misspecification* (it assumes the quantile model holds). It does repeatedly say that **no moment or distributional assumption is needed**. Counted in the abstract and Sections 1-3 (the Discussion and simulations repeat it and are outside scope):

1. Abstract (p. 1): "In contrast, our risk bounds are shown to hold under minimal assumptions on the error variables. In particular, no moment assumptions are needed and our results hold under heavy-tailed errors."
2. Section 1.3 (p. 3): "Our results for quantile trend filtering estimators hold under an extremely mild assumption on the growth of the CDF's of the components of $y$ around the true quantiles [...]. In particular, our results hold even when the distribution of $y$ is heavy-tailed (with no moments existing) such as the Cauchy distribution. In this sense, our results are stronger than the existing results for the usual trend filtering estimators. On the other hand, our results hold under a Huber type loss which is in general smaller than the mean squared error loss."
3. Section 2.1 (p. 6): "In particular, no moment assumptions are being made on the distribution of the components of $y$." (quoted in (e)).
4. Section 3.1, Remark 11 (p. 10): "Note that $|\hat M_i(\theta_i)| \le |\theta_i - \theta^*_i|$ for all $i \in [n]$. Therefore, $E\hat M_i(\theta_i)$ is always well defined even if $y_i$ does not have any moments."
5. Section 1.3 and Remark 10 (pp. 4, 9-10) make the same move for the design matrix: "which holds without any assumptions on the design matrix" (p. 4) and "It is well known that such a bound holds for the usual lasso without any assumptions on the design matrix $X$" (p. 10).

So: **three statements in Sections 1-2 plus one technical remark in Section 3, plus the abstract; about four to five mentions overall in the body.** Outside scope but flagged: the Discussion says "The main advantage of our results is that they hold under very general conditions without requiring moment conditions and allowing for heavy-tailed distributions" (Section 5), and the simulations call the quantile methods "robust" under Cauchy errors (Scenario 2, p. 13). The claim is stated with a mathematical condition each time ("Assumption A", "Huber loss") and always paired with the concession about the loss.

### (g) Rhythm and tone notes ([P])

1. **Define, then name, in two short sentences.** "Upon observing $y$, the problem is to estimate the vector of quantiles $\theta^*$. We call this the quantile sequence model." (p. 1). The same move recurs: "We call this the constrained quantile sequence problem" (p. 4).
2. **"Let us now define..." plus a tiny gloss.** "Let us now define the constrained quantile trend filtering (CQTF) estimator which is one of the main objects of study in this paper [...]. Here $V$ is a tuning parameter." (p. 2). Displays are followed by a 4-8 word gloss, not a paragraph.
3. **"To the best of our knowledge" as the standard novelty hedge,** used five times in Sections 1-3 (pp. 2, 3, 4, 5, 10). Example: "However, to the best of our knowledge, not much is known about the theoretical properties (such as risk bounds) of the PQTF and the CQTF estimators." (p. 2).
4. **Headline claim immediately followed by its price.** "In this sense, our results are stronger than the existing results for the usual trend filtering estimators. On the other hand, our results hold under a Huber type loss which is in general smaller than the mean squared error loss." (p. 3). Two short sentences, then the concession.
5. **"We now state/present our ... result" as the only lead-in to a theorem.** "We now state our fast rate result for the CQTF estimator." (p. 6). No paragraph of motivation sits between the statement and the theorem.
6. **"Therefore/Thus" to turn a displayed rate into a one-line meaning.** "Therefore, the CQTF estimator attains the minimax rate for estimating signals in $BV_n^{(r)}(V)$." (p. 4).
7. **Hedged opinion followed by a concrete test case.** "We think this is a mild assumption [...] as this should hold for most realistic sequences of distributions. For example, if the $y_i$'s are independent draws from any density with respect to the Lebesgue measure that is bounded away from zero on any compact interval then our assumption will hold." (p. 6).
8. **Remarks name the theorem in the first words and use "However" to concede.** "Theorem 3 [...]" / "However, under the natural scaling $V^* = O(1)$ one can choose $V = O(1)$ as well and thus the above term is also $O(1)$." (p. 6). The concession is always followed by a repair in the same remark.
9. **Reader-directed proof signposting in Section 3.** "For the convenience of the reader, we have included a proof outline (before the formal proof) for each of our Theorems 1 - 4 in the Appendix. We hope that these proof outlines convey the main ideas of our proofs and make reading our proofs easier." (p. 12). First person plural, courteous, no jargon.
10. **Plain statement of where the technical work is.** "The majority of our proof executes this conversion which constitutes one of the technical contributions of this work." (p. 12). Contribution claims are short and specific, never superlative.
11. **Mid-length sentences with a heavy, flat connector style.** Typical sentence is 20-35 words with "which", "where" and "such as" attached ("Remark 1 ... the Riemann approximation to the integral ... is precisely equal to $TV^{(r)}(\theta)$"). Paragraphs of 3-6 sentences; the same four connectives ("Thus", "Therefore", "However", "In particular") carry most transitions.
12. **Light colloquial openers.** "Now let us consider the case when..." (p. 4); "Notice that Theorem 2 provides an upper bound that depends on $V^*$." (p. 7). "We" is used throughout; the reader is addressed once ("the reader can imagine that...", p. 2).

---

## 2. Brantley, Guinness & Chi [B]

### (a) How the introduction opens (first two paragraphs, verbatim)

p. 585, paragraph 1:

> In the last decade, low cost and portable air quality sensors have enjoyed dramatically increased usage. These sensors can provide an uncalibrated measure of a variety of pollutants in near real time but deriving meaningful information from sensor data remains a challenge (Snyder et al. (2013)). For example, the "SPod" is a low-cost sensor currently being investigated by researchers at the U.S. Environmental Protection Agency to detect volatile organic compound (VOC) emissions from industrial facilities (Thoma et al. (2016)). Due to changes in temperature and relative humidity, the output signal exhibits a slowly varying baseline drift on the order of minutes to hours. Figure 1 provides an example of measurements from three SPod sensors colocated at the border of an industrial facility. All of the sensors respond to the pollutant signal which is illustrated by the three sharp transient spikes at 11:32, 14:10 and 16:03. However, the baseline drift varies from one sensor to another, obscuring the detection of the peaks that alert the intrusion of pollutants. We show later that by estimating the baseline drift in each sensor and removing it from the observed signals, peaks can be reliably detected from concordant residual signals from a collection of SPods using a simple data-driven thresholding strategy. Thus, accurately demixing a noisy observed time series into a slowly varying component and a transient component can lead to greatly improved and simplified downstream analysis.

p. 585-586, paragraph 2:

> While this work is motivated by the analysis of data from low-cost air quality sensors, the problem of demixing noisy time series into trends and transients is ubiquitous across many applications. This includes electrocardiogram data (Luo et al. (2013)), electrooculographic data (recording of eye movements) (Pettersson et al. (2013), Marandi and Sabzpoushan (2015)), mass spectrometry (Coombes, Baggerly and Morris (2007), Du, Kibbe and Lin (2006)), chromatography (Ning, Selesnick and Duval (2014)), macroeconomics (Yamada (2017)), environmental science (Brantley et al. (2014), Mecozzi (2014)), laser-induced breakdown spectroscopy (Franco, Milori and Boas (2018)) and astronomy (Oh et al. (2004)). In most instances, scalar functions of time $y(t)$ are observed and assumed to be a superposition of: (i) an underlying slowly varying baseline trend $\mu(t)$, (ii) other more rapidly varying components $s(t)$ and (iii) noise.

Observation: an applied hook (a concrete sensor, a time of day, a figure) comes first; the general problem is then widened to a long citation-supported list of fields; the model sentence comes third. The opposite order to [P].

### (b) How literature is woven in (five examples)

1. p. 586, in the first contribution bullet, a gap stated in one sentence:
   > Kim et al. (2009) proposed using the check function as a possible extension of $\ell_1$-trend filtering but did not investigate it further. Here, we develop the basic $\ell_1$-quantile-trend-filtering framework and extend it to model multiple quantiles simultaneously with non-crossing constraints to ensure validity and improve trend estimates.
2. p. 587, results of prior work used to motivate the new method:
   > Tibshirani (2014) proved that with a judicious choice of $\lambda$ the trend filtering estimate converges to the true underlying function at the minimax rate for functions whose $k$th derivative is of bounded variation and showed that trend filtering is locally adaptive when the time series consists of only the trend and random noise, which is illustrated in Figure 2(a). As noted earlier, in some applications, such as the air quality monitoring problem considered in this paper, the data contain a rapidly varying signal in addition to the slowly varying trend and noise.
3. p. 588 (Section 2.1.1, "Relationship to prior work"), a short chain of one-sentence contributions per citation:
   > Koenker and Bassett (1978) were the first to propose substituting the sum-of-squares term with the check function (2) to estimate a conditional quantile instead of the conditional mean. Later, Koenker, Ng and Portnoy (1994) proposed quantile trend filtering with $k = 1$ producing quantile trends that are piecewise linear, but they did not consider extensions to higher order differences. Rather than using the $\ell_1$-norm to penalize the discrete differences, Nychka et al. (1995) used the smoothing spline penalty based on the square of the $\ell_2$-norm [...].
4. p. 589, the gap in existing tools, then "we propose":
   > This number of observations is already too large to use with currently available R packages used for estimating quantile trends (Nychka et al. (2017), Koenker (2018)). To our knowledge, no one has addressed the problem of finding smooth quantile trends of series that are too large to be processed simultaneously. We propose a divide-and-conquer approach via an ADMM algorithm for solving large problems in a piecewise fashion.
5. p. 594, a tool borrowed with a statement of what it guarantees:
   > To address this issue, Chen and Chen (2008) modified the prior probabilities to dampen the prior weight on larger models, or in the context of this work, undersmoothed signals, and proposed the extended Bayesian information criteria (eBIC), specifically designed for large parameter spaces. [...] Chen and Chen (2008) prove that the eBIC is model selection consistent under mild regularity conditions.

Also (p. 590): "The ADMM algorithm (Gabay and Mercier (1975), Glowinski and Marrocco (1975)) is described in greater detail by Boyd et al. (2011), but we briefly review how it can be used to iteratively solve the following equality constrained optimization problem [...]." The pattern is one past tense verb per paper ("proposed", "used", "proved", "modified"), with the limitation that motivates the new work named in the same sentence or the next.

### (c) How the contributions are stated; roadmap?

p. 586, immediately after the model and the demixing explanation:

> To tackle demixing problems, we introduce a scalable baseline estimation framework by building on $\ell_1$-trend filtering, a relatively new nonparametric estimation framework. Our contributions are three-fold:
>
> - Kim et al. (2009) proposed using the check function as a possible extension of $\ell_1$-trend filtering but did not investigate it further. Here, we develop the basic $\ell_1$-quantile-trend-filtering framework and extend it to model multiple quantiles simultaneously with non-crossing constraints to ensure validity and improve trend estimates.
> - To reduce computation time and extend the method to long time series, we develop a parallelizable ADMM algorithm. The algorithm proceeds by splitting the time domain into overlapping windows, fitting the model separately for each of the windows and reconciling estimates from the overlapping intervals.
> - Finally, we propose a modified criterion for performing model selection.

Roadmap paragraph: **yes, directly after the bullets, one paragraph of four sentences (about 105 words)**:

> In the rest of the paper, we detail our quantile trend filtering algorithms (Section 2) and investigate how to choose the smoothing parameter (Section 3). We demonstrate through simulation studies that our proposed methods provide better or comparable estimates of nonparametric quantile trends than existing methods (Section 4). We further show that quantile trend filtering is a more effective method of drift removal for low-cost air quality sensors and results in improved signal classification compared to quantile smoothing splines (Section 5). Finally, we discuss potential extensions of quantile trend filtering (Section 6).

The contribution bullets are one to two sentences each, begin with a verb of action ("develop", "propose"), and are "three-fold" with the third bullet a single clause. The abstract (p. 585) repeats them in the same order.

### (d) Model and algorithm; computational cost in Sections 1-3

**Model** (p. 586, end of Introduction): "In practice, $y(t)$ is observed at discrete time points $t_1,\ldots,t_n$, and we model the vector of samples $y_i = y(t_i)$ as $y = \mu + s + \epsilon$, where $\mu_i = \mu(t_i)$, $s_i = s(t_i)$ and $\epsilon \in \mathbb{R}^n$ is a vector of uncorrelated noise. For notational simplicity, for the rest of the paper we assume that the time points take on the values $t_i = i$, but it is straightforward to generalize to an arbitrary grid of time points." The estimator is displayed as (1) on p. 588, right after "To estimate the trend in the $\tau$th quantile, we solve the convex optimization problem", with the check function as (2). The multi-quantile non-crossing problem is (3) on pp. 588-589.

**Algorithm.** The algorithm is **in the main text**: Section 2.3 "ADMM for big data" (pp. 589-593) comprises 2.3.1 Formulation (windows, consensus constraint, problem (4)), 2.3.2 Algorithm (augmented Lagrangian, updates (6)-(7), **Algorithm 1 as a boxed pseudocode on p. 592**), a plain-language gloss of the consensus update, and a practical paragraph on choosing the number of windows. Only convergence details and stopping criteria go to the supplement: "Additional details regarding the convergence properties and stopping criteria for Algorithm 1 are in Section 1 of the Supplementary Material (Brantley, Guinness and Chi (2020))." (p. 593).

**Every sentence about computational cost, complexity, scaling in Sections 1-3 (verbatim, exhaustive):**

1. Abstract, p. 585: "To handle the computational challenge posed by very long time series, we propose a parallelizable alternating direction method of multipliers (ADMM) algorithm. The ADMM algorithm enables the estimation of trends in a piecewise manner, both reducing the computation time and extending the limits of the method to larger data sizes."
2. p. 586 (contribution 2): "To reduce computation time and extend the method to long time series, we develop a parallelizable ADMM algorithm. The algorithm proceeds by splitting the time domain into overlapping windows, fitting the model separately for each of the windows and reconciling estimates from the overlapping intervals."
3. p. 588: "As with classic quantile regression, the quantile trend filtering problem is a linear program which can be solved by a number of methods."
4. p. 589: "The additional noncrossing constraints are linear inequalities involving the parameters; so the noncrossing quantile trends can still be estimated by a number of available linear programming solvers." And: "In the rest of this paper, we use $k = 2$ to produce piecewise quadratic polynomials and report numerical results using the commercial solver Gurobi (Gurobi Optimization (2018)) and its R package implementation. However, we could easily substitute a free solver such as the Rglpk package by Theussl and Hornik (2017)."
5. p. 589 (opening of Section 2.3): "As the size of the data increases, computation time becomes prohibitive. In our application to air quality sensor data, measurements are recorded every second resulting in 86,400 observations per day. This number of observations is already too large to use with currently available R packages used for estimating quantile trends (Nychka et al. (2017), Koenker (2018)). To our knowledge, no one has addressed the problem of finding smooth quantile trends of series that are too large to be processed simultaneously. We propose a divide-and-conquer approach via an ADMM algorithm for solving large problems in a piecewise fashion."
6. p. 589 (2.3.1): "To decrease computation time and extend our method to larger problems, we divide our observed series $y_i$ with $i = 1,\ldots,n$ into $W$ overlapping windows of observations [...]."
7. p. 592: "The use of the augmented Lagrangian converts the problem of solving a potentially large linear program into solving a collection of smaller quadratic programs. The gurobi R package (Gurobi Optimization (2018)) can solve quadratic programs in addition to linear programs, but we can also use the free R package quadprog (Weingessel and Turlach (2013))."
8. p. 592 (the one explicit complexity statement): "The windowed quantile trend filtering optimization problem (4) opens the door to significant computational gains over solving the original quantile trend filtering problem (3). The quantile trend filtering problem for a single window is a linear program with $N \times J$ parameters (number of observations by number of quantiles) which can be solved in computational time proportional to $(NJ)^3$. Consequently, solving a large problem using Algorithm 1 should require less computational time than solving (3), even if the subproblems are solved sequentially. We demonstrate the advantages of Algorithm 1 through timing experiments (Figure 5)."
9. pp. 592-593: "For each data size, 25 datasets were simulated using the peaks simulation design described below. [...] We use from one to four windows for each data size with an overlap of 500. Figure 5 shows that using four windows instead of one on data sizes of 55,000 provides a factor of 3 decrease in computation time. The timing experiments were conducted on an Intel Xeon based Linux cluster using two processor cores."
10. p. 593: "As the windowed and original quantile trend filtering problems provide nearly indistinguishable estimates, a simple rule of thumb for choosing $W$ is to choose as few windows as one's computational budget permits."
11. p. 593 (Section 3 opening): "A more thorough approach would involve fitting the model on a $J$ dimensional grid of values for $\lambda$, but this is computationally infeasible."
12. p. 593 (3.1): "[The MCAR validation problem] can be solved via Algorithm 1 with a trivial modification to the quadratic program subproblems."
13. p. 594: "Equivalently, $p$ can be substituted with the number of nonzero components in $D^{(k+1)}\hat\mu_{\tau_j}$, which we denote $\nu$ and have found to be more numerically stable."

So computation is a **first-class theme**: roughly 13 passages across pp. 585-594, one real cost formula (cubic in the window size times the number of quantiles), concrete numbers (86,000 observations a day, 55,000 points, a factor of 3), and the hardware stated in one sentence.

### (e) Assumptions, theorems and remarks

[B] has no theorem, no formal assumption and no "Remark" environment. The functions are carried by prose, as follows.

- **Assumptions are introduced inline with an immediate defence.** p. 593 (Validation): "The modified penalized negative log-likelihood in (9) corresponds to making a missing completely at random (MCAR) assumption and can be solved via Algorithm 1 with a trivial modification to the quadratic program subproblems. Although it is normally considered a strong assumption in general, the MCAR assumption does not present any disadvantages for model selection purposes as the validation subset can be selected by taking a completely random sample from among the observed entries $y_i$." The pattern is: name the assumption; admit it is usually strong; explain why it is harmless here.
- **Limitations stated, then repaired** (p. 594): "A limitation of the BIC, however, is that it may be inconsistent in the high-dimensional setting. This issue arises as a consequence of an implicit assumption in deriving the BIC that all models under consideration are equally likely. [...] In the context of this work, using the BIC may have a tendency to favor the selection of undersmoothed signals, [...]."
- **Result cited, not proved** (p. 594): "Chen and Chen (2008) prove that the eBIC is model selection consistent under mild regularity conditions." (the nearest to a theorem statement, one sentence, attributed.)
- **"Remark"-type statements are "We note" / "Note that" sentences** attached to the display they qualify: "Note that we do not explicitly model $s$. Rather, we focus on estimating $\mu_\tau$. We then estimate $s + \epsilon$ as the difference $y - \hat\mu_\tau$." (p. 588). "We note that the eBIC could be used to select not only $\lambda$ but also $k$ by plugging in for $\nu$ the expected degrees of freedom in the regular trend filtering model (Tibshirani (2014))." (p. 594).
- **Approximation honesty** (p. 590): "The solution to (4) is not identical to the solution to (3) because of double counting of the overlapping sections. The solutions are very close, however, and the differences are essentially immaterial concerning downstream analysis. Figure 4 provides an illustration of the trends estimated using multiple windows compared with the trends estimated using a single window; estimates using multiple and single windows are nearly indistinguishable."
- **Plain-language gloss after a display** (p. 591): "The consensus update (7) is rather intuitive. We essentially average the trend estimates in overlapping sections of the windows, subject to some adjustment by the Lagrange multipliers, and leave the trend estimates in nonoverlapping sections of the windows untouched."

For a theorem-laden paper the writer should take cadence from [P] in (e), and from [B] for how an assumption is *defended in one sentence* and how a display is *glossed in words*.

### (f) Misspecification, robustness, no distributional assumption (with count)

**Count in Sections 1-3: none uses the words "misspecification", "robust" or "no distributional assumption".** Closest passages, with the frame each one sets up:

1. p. 586: noise is only said to be "a vector of uncorrelated noise" (no distribution is assumed for $\epsilon$ in the model definition).
2. p. 588, a model that deliberately does not specify the nuisance component: "Note that we do not explicitly model $s$. Rather, we focus on estimating $\mu_\tau$. We then estimate $s + \epsilon$ as the difference $y - \hat\mu_\tau$."
3. p. 588 (2.1.1), the contrast with a method that does impose a distributional restriction: "Racine and Li (2017) propose a method for estimating quantile trends that does not employ the check function. In their method the response is constrained to follow a location scale model and the conditional quantiles are estimated by combining Gaussian quantile functions with a kernel smoother and solving a local-linear least squares problem."
4. p. 594, the working-likelihood stance (the closest to a "pseudo-likelihood" justification): "If we take the approach used in Bayesian quantile regression (Yu and Moyeed (2001)) and view minimizing the check function as maximizing the asymmetric Laplace likelihood [display] we can compute the BIC as [...]." The text then adds "We can choose any $\sigma > 0$ and have found empirically that $\sigma = \frac{1-|1-2\tau|}{2}$ produces stable estimates."

Outside scope but relevant (flagged): Section 4.1 says the competitor "performs particularly poorly on the mixed normal design due to the violation of the assumption that the data come from a scale-location model" (p. 596), and Section 6 says "quantile regression has often been used to perform robust estimation in the presence of outliers" (p. 602). So **inside Sections 1-3, the robustness theme is implied by contrast (count: 2 oblique mentions, items 2 and 3 above) and is never asserted as a theorem-level claim.** The paper is an applied-methods paper; the model-free stance is carried by the choice of the check loss itself.

### (g) Rhythm and tone notes ([B])

1. **A concrete scene and number before the general problem.** "For example, the "SPod" is a low-cost sensor currently being investigated by researchers at the U.S. Environmental Protection Agency to detect volatile organic compound (VOC) emissions from industrial facilities." (p. 585). Applied hook, one long sentence with a citation at the end.
2. **Forward promise instead of a long justification.** "We show later that by estimating the baseline drift in each sensor and removing it from the observed signals, peaks can be reliably detected [...]." (p. 585). "Later" and "below" are used constantly to keep the intro light.
3. **A summary sentence with "Thus" closes each paragraph.** "Thus, accurately demixing a noisy observed time series into a slowly varying component and a transient component can lead to greatly improved and simplified downstream analysis." (p. 585). Long, nominal, ends in a payoff.
4. **Short "Rather" pivots to say what the method does not do.** "Note that we do not explicitly model $s$. Rather, we focus on estimating $\mu_\tau$." (p. 588). Four-word sentence, then a positive restatement.
5. **Signposting before a technical block, announcing the order of the discussion.** "Before elaborating on how we compute our proposed $\ell_1$-quantile trend filtering estimator, we discuss similarities and differences between our proposed estimator and existing quantile trend estimators." (p. 588). And closing one: "We close the discussion of Algorithm 1 by addressing how to decide the number of windows and their degree of overlap." (p. 593).
6. **Plain-language reading of a display immediately afterwards.** "The consensus update (7) is rather intuitive. We essentially average the trend estimates in overlapping sections of the windows [...]." (p. 591). "Some algebra shows that, [...]" (p. 591) is the other device used to skip derivations.
7. **Concede, then reassure.** "The solution to (4) is not identical to the solution to (3) because of double counting of the overlapping sections. The solutions are very close, however, and the differences are essentially immaterial concerning downstream analysis." (p. 590).
8. **Practical advice in the first person, with a rule of thumb.** "A simple rule of thumb for choosing $W$ is to choose as few windows as one's computational budget permits." (p. 593). Prescriptive sentences are short and unhedged.
9. **Literature as one-sentence histories with a pivot.** "Koenker, Ng and Portnoy (1994) proposed quantile trend filtering with $k = 1$ [...], but they did not consider extensions to higher order differences." (p. 588). Pattern: "[Name (year)] [did X], but [limit]. [We do Y]."
10. **Sentences are mid-length (18-30 words), with "we" as the grammatical subject of almost every method sentence** ("We propose...", "We allow...", "We compare...", "We combine the ideas of quantile regression and trend filtering", p. 588). First sentences of subsections are often very short ("We combine the ideas of quantile regression and trend filtering." p. 588).
11. **Design choices are stated with a rejected-alternative clause.** "We want to estimate multiple quantiles simultaneously and to ensure that our quantile estimates are valid by enforcing the constraint [...]. Even if a single quantile is ultimately desired, ensuring noncrossing allows information from nearby quantiles to be used to improve the estimates, as we will see in the peak detection experiments in Section 4.2." (p. 588). The "Even if..." concession turns a design choice into a benefit.
12. **Honest scoping at the end of a section.** "A more thorough approach would involve fitting the model on a $J$ dimensional grid of values for $\lambda$, but this is computationally infeasible." (p. 593). Declarative, no apology.

---

## 3. Quick comparison for the writer

| | [P] Padilla & Chatterjee | [B] Brantley et al. |
|---|---|---|
| Opening | Defines the model in sentence 1-3; no hook | Applied hook (sensor, time of day), then general problem |
| Contribution statement | Prose, in Section 1.3, one paragraph per theorem group | "Three-fold" bullet list at the end of the Introduction |
| Roadmap paragraph | None (inline cross-references only) | Yes, 4 sentences, about 105 words, directly after the bullets |
| Literature placement | Short in 1.1, templated in 1.3, a dedicated 1.4 after the results | Woven into the contributions and into 2.1.1 "Relationship to prior work" |
| Algorithm in main text | No; cites Brantley et al., Hochbaum and Lu, Johnson | Yes: formulation, updates, Algorithm 1; convergence in supplement |
| Complexity statements | About 4 sentences, all about other people's algorithms | About 13 passages, one explicit cost formula $(NJ)^3$, timing numbers |
| Assumptions | One assumption, defended in 5 moves (p. 6) | One informal assumption (MCAR), defended in one sentence |
| Theorem lead-in | "We now state our ... result" | n/a (no theorems) |
| Remarks | Numbered, 1-5 sentences, always name the theorem; concession then repair | "Note that" / "We note" sentences attached to a display |
| Distributional-assumption statements | About 4-5 in Sections 1-3 plus abstract; always paired with the Huber-loss caveat | 0 explicit; 2 oblique (no explicit model for $s$; contrast with Racine-Li) |
