# W23 — Coverage of Sections 1–3 implementation details by Appendix C

Scope: every implementation or computational detail in `abstract.tex`, `introduction.tex`, `methodology.tex`, `theory.tex` (baseline copies in `writing/W23_Sections1_3_Style/work/baseline/`; "file:line" below refers to those copies) checked against `paper/sections/appendix_pmala.tex` (Appendix C, labels `app:pmala:*`; "App:line" below refers to that file). Read-only check; nothing run, nothing edited except this file.

Legend: YES = appendix states it (same content); PARTIAL = appendix states the ingredients or a weaker/different form; NO = not in the appendix.

Appendix line map: conditionals 5–20 (exact truncated λ draw 16–20); ADMM 22–35; box solver 37–57; interweaving 59–86; init/warm-up/adaptation/line draws/safeguards 88–136 (`app:pmala:init`, `:adapt`, `:safeguards` all at 89–91; `:linedraws` at 112); settings 138–167; earlier versions 169–187 (`app:pmala:interior`); tests 189–202.

## A. Per-sweep cost, methodology.tex:178, piece by piece

| # | detail | where in Sections 1–3 | in appendix_pmala.tex? | appendix line(s) + short quote | note |
|---|---|---|---|---|---|
| A1 | ADMM runs a fixed 150 iterations | methodology:178 ("I = 2×150"); methodology:175 ("fixed number of iterations") | YES | App:31 "return $\theta^{150}$, with no data-dependent stopping rule"; App:141 "$150$ ADMM iterations" | The number 150 appears nowhere else in Sections 1–3. |
| A2 | two proximal maps per move (forward T(θ) and reverse T(θ^prop)) | methodology:178 ("the two proximal maps"); methodology:175; Alg. 1 line 123 | YES (in words) | App:33 "serves the forward map $T(\theta)$ and the reverse map $T(\theta^{\mathrm{prop}})$"; App:35 "used for the forward and the reverse map" | "Two maps per move" is stated as forward + reverse, never as the count 2. |
| A3 | I = 2 × 150 total ADMM iterations per sweep, cost O(I n) | methodology:178 | PARTIAL | App:33 "an ADMM iteration $O(n(k+1))$" | The product I = 2×150 and the O(In) term are not stated. Appendix gives per-iteration cost O(n(k+1)) only. Warm-up uses up to 300 iterations (App:107); not in main text. |
| A4 | n_dir line-draw directions per sweep | methodology:178; methodology:84; Alg. 1 line 125 | YES | App:112 "along a fixed set of $n_{\mathrm{dir}}$ directions"; App:119–123 (40 in burn-in; rule at end of burn-in) | — |
| A5 | each direction sorts n + m breakpoints at O(n log n) | methodology:178; introduction:24 ("$O(n\log n)$ operations per direction") | YES | App:117 "A direction costs $O(n\log n)$ operations, for sorting its $n + m$ breakpoints." | The total n_dir·n log n is not written, but follows. App:116 explains breakpoints ($n$ from the check loss, $m$ from the penalty). |
| A6 | S = number of density evaluations of the slice sampler in the interweaving step; term S n | methodology:178 | NO (cost); PARTIAL (the sampler) | App:77 "slice sampling … initial width $1$, at most $30$ stepping-out steps … shrinkage, leaving the state unchanged if the interval shrinks below width $10^{-10}$" | Nowhere does the appendix say that S counts density evaluations, that one evaluation of $f(\eta)$ in (asis_density) costs O(n) (it needs $\theta(e^\eta)$, $\norm{e^\eta Dp+\lambda Dv}_1$, $\sum w_i\{\cdot\}^2$), or that S is bounded (stepping-out ≤ 30, shrinkage count unbounded in the text). Also not stated: cost of forming $P_q\theta$ (App:65). |
| A7 | dense eigendecomposition of DᵀD, O(n³) operations, O(n²) memory, once per fit | methodology:178; introduction:24 ("dense eigendecomposition", "each fit computes these directions once") | YES | App:117 "computed once per fit, by a dense eigendecomposition of $D^\top D$ that takes $O(n^3)$ operations and $O(n^2)$ memory"; App:112 "computed once, before sampling" | Introduction gives no exponent; methodology:178 does. |
| A8 | cost of the other steps (z draw, σ draw, λ draw, metric factorization) | not stated in Sections 1–3 | (n/a) | App:33 "A factorization costs $O(n(k+1)^2)$" for the metric | The methodology:178 formula omits the metric factorization and the O(n) block draws; it is only an upper-level summary. HQ ruling in comment methodology:177: no "linear per sweep" claim. |
| A9 | cost of the joint sampler's sweep | not stated for a sweep; methodology:283 only per map | PARTIAL | App:52 "each factorize it by banded Cholesky, in $O(n(k+1)^2)$ operations"; App:54 "after $100$ iterations" | No joint per-sweep formula exists anywhere. |

## B. Introduction and abstract

| # | detail | where | in appendix? | appendix line(s) + quote | note |
|---|---|---|---|---|---|
| B1 | "the cost of a P-MALA move grows linearly with n" | introduction:24; abstract:2 ("linear in the sample size n") ; methodology:175 ("linear in n") | PARTIAL | App:33 "A factorization costs $O(n(k+1)^2)$ operations and an ADMM iteration $O(n(k+1))$." | Ingredients are there (fixed k, fixed 150 iterations, two maps, one factorization of $A$ and one of $M$ per move) but the word "linear in n" and the sum are not. If the claim is kept in the abstract or introduction, the appendix gives the support; no loss of fact if the sentence in methodology:175 is kept in one clause. |
| B2 | O(n log n) per direction | introduction:24 | YES | App:117 (see A5) | — |
| B3 | dense eigendecomposition, once per fit | introduction:24 | YES | App:112, 117 | Cubic cost only in appendix and methodology:178. |
| B4 | P-MALA applies to the whole conditional, proximal map is a weighted trend filtering problem | introduction:24; abstract:2; methodology:175 | YES | App:25 "Problem \eqref{eq:prox} is the minimization over $(\theta,v)$ of $\frac12\sum_i w_i(\theta_i-r_i)^2+\lambda\norm{v}_1+\dots$" | Method statement, not an implementation detail. |
| B5 | "the numerical results … earlier versions of the samplers, prior of λ not truncated" | introduction:26; abstract:2 | YES | App:175 "two earlier versions of the sampler, which have the prior $\lambda\sim\mathrm{Gamma}(a_0,b_0)$ without the restriction to $[\ell_n,\infty)$ and an older trend update" | The appendix lists more differences (cap $10^8$ on the metric, no line draws, whole-run adaptation: App:175; extreme fits: App:185). The introduction mentions only the prior. |
| B6 | simulation results: levels 0.05…0.95, factor 1.22 vs horseshoe, ADMM best on smooth signal | introduction:26; abstract:2 | NO (not an Appendix C topic) | — | Result of Section 5, not computational detail. Out of scope of this check; do not trim without checking the numerical section. |
| B7 | Onizuka et al. Gibbs draw "costly for long series" | introduction:18 | NO | — | Statement about a competitor, not about our implementation. |

## C. methodology.tex:175 (ADMM details)

| # | detail | where | in appendix? | appendix line(s) + quote | note |
|---|---|---|---|---|---|
| C1 | ADMM with fixed number of iterations | methodology:175 | YES | App:31, 35 "the fixed iteration rule" | — |
| C2 | cold start | methodology:175 | YES | App:25 "Starting from $v^0 = Dx$ and $\nu^0 = 0$"; App:35 "The cold start from $(Dx, 0)$ … a warm start from the previous sweep would not [guarantee this]" | — |
| C3 | T deterministic function of its input | methodology:175; methodology:166, 173 | YES | App:35 "requires only that $T$ be a deterministic function of its input, given $(z,\lambda,\sigma,\delta)$" | — |
| C4 | every linear system banded, half-bandwidth k+1 | methodology:175 | YES | App:33 "symmetric positive definite and banded with half-bandwidth $k+1$" | Appendix says this for A and M; the ADMM linear system is A. |
| C5 | one factorization serves forward and reverse maps | methodology:175 | YES | App:33 "one banded Cholesky factor serves the forward map … and the reverse map" | — |
| C6 | work of a P-MALA move is linear in n | methodology:175 | PARTIAL | see B1 | — |
| C7 | accuracy of the proximal solve affects only efficiency | methodology:166 | PARTIAL | App:35 (determinism is all that is required); App:54 "These are stopping criteria, not error bounds"; App:108 (warm-up) | The sentence itself is not in the appendix; it is the consequence of App:35. Keep in Section 2 (it is the validity argument). |
| C8 | ADMM penalty ϱ, form of θ-update, noise added after the prox map | not in Sections 1–3 | YES | App:31, 35 | Appendix-only, listed for completeness. |

## D. Line draws (methodology:84, 107; Alg. 1 lines 125, 131; Alg. 2; introduction:24)

| # | detail | where | in appendix? | appendix line(s) + quote | note |
|---|---|---|---|---|---|
| D1 | exact draws of θ along fixed directions | methodology:84 | YES | App:112 "updates θ along a fixed set of $n_{\mathrm{dir}}$ directions" | — |
| D2 | directions: polynomials of degree ≤ k plus smooth directions, computed once before sampling | methodology:84 | YES | App:112 "an orthonormal basis of the null space of $D$, then smooth directions taken from a dense eigendecomposition of $D^\top D$ … computed once, before sampling"; null space = polynomials of degree ≤ k at App:65 | App:112 does not itself say "polynomials of degree at most k"; App:65 does. Main text says it at methodology:21 too. |
| D3 | z integrated out; draw at current (λ, σ) | methodology:84; Alg. 1 line 125 | YES | App:112 "draws $t$ exactly from the conditional … with $z$ integrated out"; App:113–116 the log density and piecewise exponential draw | — |
| D4 | n_dir set once, at end of burn-in, from burn-in draws of λ; no tuning constant changes in retained sweeps | methodology:107; methodology:229; Alg. 1 line 131; Alg. 2 line 255 | YES | App:119–123 "During the burn-in $n_{\mathrm{dir}}=40$. At the end of the burn-in it is set once to $\min\{n-k-2,\max(k+2,\lceil 1.1\,n\tilde\lambda^{-1/(k+1)}\rceil)\}$", "$\tilde\lambda$ is the median of the draws of $\lambda$ over the second half of the burn-in sweeps that follow the warm-up"; "This is the only tuning constant that depends on the draws of $\lambda$" | Constants 40, 1.1, "second half after warm-up" appear only in the appendix. |
| D5 | joint: line draws restricted to B_j; n_dir,j per level | methodology:225, 229; Alg. 2 line 248 | YES | App:123 "restricted to the interval $[t_-,t_+]$ on which $\theta+tu$ stays in the box"; App:128 "Level $j$ uses the first $n_{\mathrm{dir},j}$ directions … $n_{\mathrm{dir},j}=40$ during the burn-in … with the median $\tilde\lambda_j$" | — |
| D6 | heuristic behind the n_dir rule: posterior averages over windows of order λ^{1/(k+1)} | (theory.tex:85, Remark on the rate) | n/a — appendix depends on it | App:123 "Heuristically, the posterior at a penalty $\lambda$ averages over windows of order $\lambda^{1/(k+1)}$ points (Section~\ref{sec:main-result})" | The Appendix C sentence cites `sec:main-result`, i.e. the Remark in theory.tex:85. If the Remark is rewritten or the label moved, this pointer loses its source. |

## E. Interweaving (methodology:96–100, 285–290)

| # | detail | where | in appendix? | appendix line(s) + quote | note |
|---|---|---|---|---|---|
| E1 | q cycles through 10, 20, 40, one value per sweep | methodology:100 | YES | App:75 "the dimension $q$ cycles through $10$, $20$ and $40$, one value per sweep, with values above $\lfloor n/4\rfloor$ replaced by $\lfloor n/4\rfloor$"; App:141 | The cap ⌊n/4⌋ is appendix-only. |
| E2 | P_q = orthogonal projection onto q splines containing the null space of D | methodology:96, 285 | YES | App:65 "orthogonal projection onto the span of $q$ B-splines of degree $\max(3,k)$, cubic for the default $k=2$, with equally spaced knots on the design points $i/n$; this space contains the polynomials of degree at most $k$" | Main text gives no spline degree or knots. |
| E3 | holds P_qθ fixed, moves along the curve, θ ↦ P_qθ + (λ/λ')(θ − P_qθ) | methodology:96–100; (joint_asis_curve) 285–290 | YES | App:65 "$(\lambda,\theta)\mapsto(e^t\lambda,\ p+e^{-t}v)$ … $\theta(\lambda')=p+(\lambda/\lambda')v$" | — |
| E4 | λ' drawn from its conditional density along the curve, restricted to λ' ≥ ℓ_n | methodology:100 | YES | App:66–73 density (asis_density) "$\eta\ge\log\ell_n$" | — |
| E5 | slice sampling | not in Sections 1–3 (only "drawn from its conditional density") | YES | App:77 | Only in appendix; see A6 for the missing cost statement. |
| E6 | rationale: "posterior draws satisfy ‖Dθ‖₁ ≈ m/λ, so the exact λ update moves λ slowly" | methodology:96 | NO | App:65 only says the move "plays the role of the ancillary draw of an interweaving strategy" | Motivation sentence, not code. If trimmed, the reason for the interweaving step is lost. |
| E7 | joint: same q at every level of a sweep | methodology:285 | YES | App:86 "$q$ … is the same at every level of a sweep" | — |
| E8 | joint: interweaving restricted to θ_j ∈ B_j and λ_j ≥ ℓ_n | methodology:227, 290; Alg. 2 line 252 | YES | App:81–86, eq. (joint_asis_interval) | — |

## F. Initialization, warm-up, adaptation (methodology:107, 109, 231; Alg. 1–2)

| # | detail | where | in appendix? | appendix line(s) + quote | note |
|---|---|---|---|---|---|
| F1 | warm-up of H = 200 sweeps, part of the burn-in | methodology:109 | YES | App:107 "The first $H=200$ sweeps of the burn-in replace the P-MALA move by the proximal-point step"; App:108 "The warm-up is part of the burn-in" | — |
| F2 | warm-up step is an optimization step | methodology:109; Alg. 1 line 120; Alg. 2 line 243 | YES | App:107 "$\theta\leftarrow\arg\min_\vartheta\{U(\vartheta)+\norm{\vartheta-\theta}_W^2/(2\gamma_{\mathrm w})\}$, $\gamma_{\mathrm w}=10^4$", ADMM ≤ 300 iterations else interior point ≤ 200 | Main text gives none of γ_w, 300, 200, 1e-6. |
| F3 | draws of λ, interweaving, line draws, step-size updates start at sweep H + 1 | methodology:109, 231; Alg. 1 lines 119–130 | YES | App:108 "the draws of $\lambda$, the interweaving step, the line draws and the step-size adaptation start at sweep $H+1$" | — |
| F4 | λ held at λ^(0) during warm-up; z and σ drawn as usual | methodology:109, 231 | YES | App:108 "$\lambda$ is held fixed, at $\lambda^{(0)}$, until exact sampling starts. The blocks $z$ and $\sigma$ are drawn as usual" | Rationale (warm-up mode sparse in Dθ, drawing λ inflates it) is in App:108 and removed from the main text; fine. For the joint sampler the paragraph is shared; no joint-specific line. |
| F5 | pilot fit = running median of y shifted to level τ | methodology:109 | YES | App:102 "window length $\max(5,2\lfloor n/40\rfloor+1)$ … $\theta^{(0)}=\theta^{\mathrm{rm}}+\hat q_\tau\mathbf 1$" | Window rule only in appendix. |
| F6 | λ^(0) = μ_c ℓ_n with μ_c > 1 differing across chains | methodology:109, 231 | YES | App:102 "$\lambda^{(0)}=\mu_c\ell_n$ … $\mu_c\in\{1.01,10,100,1000\}$, so that every chain starts in the support of the prior"; App:142 four chains | — |
| F7 | joint: levels start at their own pilot fits so trends start ordered; λ_j^(0) = μ_c ℓ_n | methodology:231; Alg. 2 line 238 | YES | App:102 "$\theta_j^{(0)}=\theta^{\mathrm{rm}}+\hat q_{\tau_j}\mathbf 1$, so that the levels start ordered … $\lambda_j^{(0)}=\mu_c\ell_n$ at every level, and … $\delta_j^{(0)}=0.2$" | — |
| F8 | joint warm-up: constrained optimization step in box | methodology:231; Alg. 2 line 243 | YES | App:107 "In the joint sampler the step is restricted to the current box … ADMM output … if it has converged and lies in the box, and the interior-point method otherwise" | — |
| F9 | step size updated by Robbins–Monro toward acceptance 0.5 during burn-in; fixed afterwards | methodology:107; Alg. 1 line 130 | YES | App:110 "$\log\delta_{t+1}=\log\delta_t+t^{-0.6}\{\min(1,\alpha_t)-0.5\}$ … $\delta$ confined to $[10^{-8},10^2]$ … After the burn-in $\delta$ is held fixed" | The name "Robbins–Monro" does not occur in Appendix C; gain t^{-0.6}, clamp, and δ^(0) = 0.2 (App:102, 141) are appendix-only. |
| F10 | joint: each level has its own δ_j; proposal outside B_j counts as α = 0 in adaptation | methodology:229 | YES | App:110 "each level has its own $\delta_j$, and a proposal outside $B_j$ counts as $\alpha_t=0$" | — |
| F11 | posterior mean as point estimate; 2.5% and 97.5% quantiles of retained draws give pointwise 95% intervals | methodology:109 (also methodology:72 "posterior means and pointwise intervals") | PARTIAL | App:142 "Posterior means and intervals use all retained draws, without thinning." | "2.5% and 97.5%" / "95%" occur only at methodology:109 in all of `paper/sections/*.tex` (grep). Would be lost if trimmed. |
| F12 | T_gibbs, T_burn values | Alg. 1 line 115 (symbols only) | YES | App:142 "four chains … of $30{,}000$ sweeps each: a burn-in of $10{,}000$ … and $20{,}000$ retained sweeps" | Values appear only in the appendix. |

## G. Joint sampler (methodology:183–231, 283)

| # | detail | where | in appendix? | appendix line(s) + quote | note |
|---|---|---|---|---|---|
| G1 | when no bound binds T_j is the unconstrained map computed by the same ADMM; otherwise primal–dual interior-point method with banded Newton systems | methodology:283 | YES | App:42 "returns this iterate … whenever it is feasible … $\widehat T_B$ coincides bitwise with the individual map for a free box ($J=1$) and whenever the computed $\tilde\theta$ lies in $B$"; App:44–52 Mehrotra predictor–corrector, "banded with half-bandwidth $k+1$" | Main text says "when no bound binds"; appendix rule is the feasibility of the computed unbounded iterate (App:42). Slightly different criterion: the appendix one is the exact rule. |
| G2 | interior-point solver costs O(n) per iteration | methodology:283 | PARTIAL | App:52 "In each iteration the predictor and the corrector each factorize it by banded Cholesky, in $O(n(k+1)^2)$ operations, and solve with it"; App:54 "after $100$ iterations" | "O(n) per iteration" holds for fixed k; the appendix states the O(n(k+1)²) per factorization, two factorizations per iteration, cap 100 iterations. |
| G3 | proposal outside B_j is rejected | methodology:225, 276; Alg. 2 line 246 | PARTIAL | App:110 "a proposal outside $B_j$ counts as $\alpha_t=0$" | The rejection itself is a consequence of target density zero (methodology:276) and belongs to the definition; the appendix only mentions it for adaptation. Keep in Section 2. |
| G4 | per-level step sizes δ_j | methodology:229 | YES | App:110 | — |
| G5 | per-level n_dir,j, set once at end of burn-in from burn-in draws of λ_j | methodology:229; Alg. 2 line 255 | YES | App:128 (see D5) | — |
| G6 | common q across levels in a sweep | methodology:285 | YES | App:86 | — |
| G7 | levels visited in increasing order; box uses θ_{j−1}^{(t)} and θ_{j+1}^{(t−1)} | methodology:204–212 | n/a (definition) | App:40 refers to (joint_box) | Definition; stays in Section 2. |
| G8 | "For J = 1 the joint sampler reduces to the individual sampler, except for one numerical safeguard on the latent draws" | methodology:231 | YES (the safeguard); PARTIAL (the "reduces to" claim) | App:130 (i) "In the individual sampler each draw $z_i$ is restricted to $[10^{-8},10^4]$ … The joint sampler uses the same floor on $|y_i-\theta_{ij}|$ and the same form of the inverse Gaussian draw, but it does not restrict the draws $z_{ij}$ to an interval; instead, the run stops with an error if a draw $z_{ij}$ is not a finite positive number or if its weight $w_{ij}$ is not finite."; App:136 "The joint sampler does not clip the latent draws: of (i), only the floor on the residual applies to it"; App:42 bitwise equality of the maps at J = 1 | **What exactly the safeguard is:** the individual sampler clips each z_i to [10⁻⁸, 10⁴] (App:130(i)); the joint sampler does not clip and instead stops with an error on a non-finite or non-positive z or non-finite w. It is in `app:pmala:safeguards` (the label sits at App:91, over the whole subsection). Other J = 1 differences that the appendix states and the main-text sentence does not: ridge rules (App:130(iii): joint IPM ridge only on failure, but at J = 1 stage 1 is used, App:42); the joint run-stopping checks on box and λ_j ≥ ℓ_n (App:134) that "never trigger" (App:136). The exactness claim "reproduces the individual sampler exactly" with a common seed is stated only for the *earlier* version (App:202). |
| G9 | joint: levels coupled only through the ordering; penalties independent; conditionals unchanged | methodology:185–202 | YES | App:13 last sentence "the same three conditionals hold at every level … given $\Theta$ the penalties … are independent" | Model statement. |

## H. Constants and code-level facts

| # | detail | where | in appendix? | appendix line(s) + quote | note |
|---|---|---|---|---|---|
| H1 | κ_M = 3, metric M = W + κ_M λ²/2 DᵀD | methodology:170 | YES | App:25 "$M=\mathrm{diag}(d)+cD^\top D$, with $d=w$ and $c=\kappa_M\lambda^2/2$, used without a cap"; App:141 "$\kappa_M=3$" | Definition (eq. metric) stays in Section 2. |
| H2 | a_0 = b_0 = 1 | methodology:28; theory:66 | **NO** | App:150 mentions only the old "a_0 = n" (SPod/air). App:141 lists a_σ = b_σ = 0.1 but no a_0, b_0 | Model constants of the current prior: they appear only in Section 2 and theory:66 (Appendix A:880 uses a_0 = b_0 = 1 in a proof). Do not trim. |
| H3 | κ = 10⁻⁴; ℓ_n = κ n^{(2k+1)/2} | methodology:28; theory:66 | **NO** | Appendix C writes ℓ_n only symbolically (App:16, 20, 73) | Model constant; keep in Section 2. |
| H4 | k = 2 (Brantley et al.); prior is Gamma(1, n⁻³) restricted to [10⁻⁴ n^{5/2}, ∞) | methodology:28; theory:66, 80 (rate n^{-5/6}) | PARTIAL | App:65 "cubic for the default $k=2$" | The default k = 2 is mentioned in the appendix only in passing. |
| H5 | a_σ = b_σ = 0.1 | symbols only (methodology:25, Alg. 1 line 115) | YES | App:141 "$a_\sigma=b_\sigma=0.1$" | Section 2 never states the values; appendix is the only place. |
| H6 | δ^(0) = 0.2 | not in Sections 1–3 | YES | App:102, 141 | — |
| H7 | z-draw implementation: exact inverse Gaussian, floor on \|y_i − θ_i\| (10⁻¹⁰⁰), clip to [10⁻⁸, 10⁴] | methodology:85–90 ("The draw is exact") | YES | App:13 (GIG → IG), App:130 (i) | Main text says "exact" and omits the clipping; appendix says the clipping makes the individual sampler target (posterior) only up to the clipping of the latent draws (App:136). Section 2 "The draw is exact" is therefore a simplification that Appendix C qualifies. |
| H8 | exact λ draw (truncated Gamma): rejection when ℓ_n well above the mode, otherwise inversion | methodology:96 ("drawn from it exactly") | YES | App:16–20 | — |
| H9 | σ draw: IG(a_σ + 3n/2, …); reset of σ above 10σ^(0) during burn-in | methodology:101–106 | YES | App:13 ("factors σ^{-n/2} and σ^{-n} … give \eqref{eq:sigmaupdate}"), App:134 "(v) During the burn-in only, a draw of σ larger than $10\sigma^{(0)}$ is replaced by $\sigma^{(0)}$" | Reset is not mentioned in Sections 1–3. |
| H10 | order of the four block updates (θ, z, λ, σ), interweaving after exact λ draw | methodology:77; Alg. 1 | PARTIAL | App:65 "The exact draw \eqref{eq:lambdaupdate} is followed by a joint move"; App:116 "After the P-MALA step and before $z$ is redrawn" | Full order is stated only in methodology:77 and Alg. 1. |
| H11 | γ = δ/2 (proximal parameter), proposal N(T(θ), δM⁻¹) | methodology:156, 122, 241 | NO | App:25 uses γ symbolically; γ = δ/2 appears nowhere in Appendix C | Method definition (Pereyra et al.); keep. |
| H12 | metric factorization M = LLᵀ and its use for noise and norms | methodology:156, Alg. 1 line 123 | YES | App:33, App:130(ii) "one square-root factor $M=LL^\top$, obtained by Givens rotations of the stacked matrix" | — |
| H13 | non-finite log α treated as rejection; non-finite state stops the run | not in Sections 1–3 | YES | App:134 | — |
| H14 | numerical constants of the experiments (30,000 sweeps, 10,000 burn-in, four chains) | not in Sections 1–3 | YES | App:142 | — |
| H15 | theory.tex: any implementation detail? | theory.tex:1–153 | n/a | — | None. Only numeric constants are theory:66 (a_0 = b_0 = 1, κ = 10⁻⁴, k = 2 → see H2–H4) and theory:80 (rate n^{-5/6} at k = 2). Theory:151–153 are statements about the target posteriors (HQ ruling comment theory:150). |

## I. Mid-line `%` comments in appendix_pmala.tex (report only)

A `%` that follows text on the same line comments out the rest of that line, including its newline and the next line's leading blank. All five below are *end-of-line* comments (no body text after the `%` on the same line, so no text is swallowed), but each sits between two sentences of one paragraph, so the line break that would have supplied a space is removed:

| line | text before `%` (end) | next line begins | consequence |
|---|---|---|---|
| App:56 | "…start from its own input alone." `% W21: confirmed against …` | App:57 "As in the individual sampler" | "alone.As" unless a space is inserted; check the PDF |
| App:107 | "…which keeps the levels ordered." `% W20: the reason for the hold …` | App:108 "During the warm-up the trend…" | "ordered.During" |
| App:116 | "…immediately afterwards." `% W20: cost statement …` | App:117 "A direction costs …" | "afterwards.A" |
| App:141 | "…during the burn-in." `% W20: run settings …` | App:142 "It is run with four chains…" | "burn-in.It" |
| App:142 | "…without thinning." `% W21: joint production settings …` | App:143 "The joint sampler uses…" | "thinning.The" |

(The build stays clean either way; this matches the pattern in memory note `latex-comment-swallow`. Whether the missing space shows in `main.pdf` was not checked: no build was run. The full-line comment blocks at App:15, 62–64, 79–80, 93–101, 104–106, 131–133, 145–146, 172–174, 183–184, 194–195, 197–201 are harmless.) No `%` comment in the file has body text after it on the same line.

## Cross-references the appendix makes into Sections 1–3 (labels to preserve in the rewrite)

Equations: `eq:posterior`, `eq:zupdate`, `eq:lambdaupdate`, `eq:sigmaupdate`, `eq:hyperpriors`, `eq:metric`, `eq:prox`, `eq:pmala_proposal`, `eq:pmala_accept`, `eq:ald_mixture`, `eq:prior_theta`, `eq:joint_target`, `eq:joint_box`, `eq:joint_prox`, `eq:joint_proposal`, `eq:joint_accept`, `eq:joint_asis_curve`. Sections: `sec:methodology`, `subsec:individual`, `subsec:pmala`, `sec:main-result` (used at App:123 for the window heuristic), `sec:numerical`. Appendix labels used by Sections 1–3: `app:pmala`, `:conditionals`, `:admm`, `:linedraws`, `:asis`, `:adapt`, `:init`, `:safeguards`, `:boxsolver`, `:interior` (all present).

## MISSING OR PARTIAL in Appendix C

What text would be lost if the detail were trimmed from Sections 1–3 without first adding it to Appendix C:

1. **S, the slice-sampler cost (methodology:178), NO.** The definition "S is the number of density evaluations of the slice sampler in the interweaving step", the cost O(n) of one evaluation of $f(\eta)$, and the term $Sn$ are in no other place. App:77 gives only the sampler settings (width 1, ≤ 30 stepping-out steps, shrinkage, width $10^{-10}$). If the cost sentence is trimmed, add to App:77: one evaluation of (asis_density) costs O(n); S per sweep is the number of evaluations (stepping-out plus shrinkage). Also unstated: the cost of $P_q\theta$.
2. **I = 2×150 and the O(In) term (methodology:178), PARTIAL.** App:31 has "150", App:33/35 have forward + reverse maps and O(n(k+1)) per iteration, but nothing sums them into "two maps × 150 iterations per move" or an O(n) cost per move. Lost: the explicit count 2×150 and the linear-per-move conclusion (methodology:175, introduction:24, abstract:2).
3. **"Linear in n" for a P-MALA move (abstract:2, introduction:24, methodology:175), PARTIAL.** Appendix states per-factorization O(n(k+1)²) and per-iteration O(n(k+1)); the linear-in-n statement is not. Also the cost of the *other* steps of a sweep (A8) and any per-sweep cost of the *joint* sampler (A9) are in no place.
4. **Interior-point "O(n) per iteration" (methodology:283), PARTIAL.** App:52 has O(n(k+1)²) per banded factorization, two factorizations per iteration, cap of 100 iterations (App:54); the sentence "each map still costs O(n) per iteration" is not there.
5. **2.5% and 97.5% quantiles / pointwise 95% intervals (methodology:109), PARTIAL.** App:142 says only "posterior means and intervals use all retained draws, without thinning". The quantile levels occur nowhere else in `paper/sections/*.tex` (grep), so trimming methodology:109 loses them.
6. **Robbins–Monro name (methodology:107, Alg. 1 line 130), PARTIAL.** The recursion is at App:110 but without that name or a citation; trimming the label loses only the name.
7. **Rationale of the interweaving step (methodology:96: "posterior draws satisfy ‖Dθ‖₁ ≈ m/λ, so the exact update moves λ slowly"), NO.** App:65 states what the step is, not why it is needed.
8. **Proposal outside B_j is rejected (methodology:225, 276, Alg. 2 line 246), PARTIAL.** App:110 mentions it only for the adaptation (α_t = 0). It is part of the kernel's definition and should stay in Section 2.
9. **Joint "when no bound binds" (methodology:283), PARTIAL.** The appendix rule is different and exact: stage 1 is returned whenever the computed ADMM iterate is feasible (App:42). Trimming loses nothing, but the wording in Section 2 is looser than the appendix.
10. **"For J = 1 the joint sampler reduces to the individual sampler, except for one numerical safeguard on the latent draws" (methodology:231), YES for the safeguard, PARTIAL for the reduction claim.** The safeguard is exactly: individual sampler clips $z_i$ to $[10^{-8},10^4]$; joint sampler does not clip and stops with an error if $z_{ij}$ is not finite positive or $w_{ij}$ not finite (App:130(i), App:136). The appendix states bitwise equality of the *maps* at J = 1 (App:42), but exact reproduction of the individual sampler at J = 1 is stated only for the earlier version (App:202). Other J = 1 differences exist (error-stop checks, App:134; ridge rules, App:130(iii)) and are listed as non-triggering or inactive in App:136, App:42.
11. **Constants a_0 = b_0 = 1, κ = 10⁻⁴, k = 2 (methodology:28; theory:66) NO / PARTIAL.** Not in Appendix C (only "default k = 2" at App:65). These are model specification, not implementation detail: keep them in Section 2 and theory:66.
12. **γ = δ/2 (methodology:122, 156, 241), NO.** Appendix uses γ symbolically. Method definition; keep.
13. **Order of block updates and the interweaving position (methodology:77), PARTIAL.** Only Alg. 1 and methodology:77 give the full order.
14. **"The draw is exact" for z (methodology:90) is qualified by App:130(i), App:136** (clipping in the individual sampler): if the main text keeps "exact", it stands in tension with the appendix statement that the individual sampler targets the posterior only up to the clipping. Not a trimming problem; a consistency point for the rewrite.
15. **Pointer from Appendix C into theory.tex (App:123 → `sec:main-result`).** The "windows of order λ^{1/(k+1)}" heuristic is in the Remark at theory:85; if the Remark is shortened, App:123's citation loses its source.
16. **Not an Appendix C topic:** results in introduction:26 and abstract:2 (levels 0.05–0.95, factor 1.22, ADMM best on smooth signal); only the numerical section can support them.

Fully covered (safe to trim from Sections 1–3, with the wording above): 150 ADMM iterations and cold start (A1, C1–C3); forward/reverse maps and one banded factorization (A2, C4–C5); O(n log n) per direction and sorting of n + m breakpoints (A5, B2); dense eigendecomposition, O(n³) operations and O(n²) memory, once per fit (A7, B3); line-draw directions, z integrated out, n_dir rule and its end-of-burn-in timing (D1–D5); q ∈ {10, 20, 40}, P_q, slice sampling (E1–E5, E7–E8); H = 200, warm-up step and its start at sweep H + 1, held λ, pilot fit, λ^(0) = μ_c ℓ_n (F1–F8); Robbins–Monro recursion and target 0.5 (F9–F10); κ_M = 3 and a_σ = b_σ = 0.1 (H1, H5); per-level δ_j, n_dir,j, common q (G4–G6).
