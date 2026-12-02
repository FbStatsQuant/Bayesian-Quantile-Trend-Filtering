# W-04 inconsistencies (log for a later pass; do not fix during W-04)

Format: file:line — what. Append only.

- paper/sections/simulations.tex — after the restructure, the demoted headings "Varying smoothness" and "Smooth signal" are \paragraph, the same level as the existing \paragraph{Data}, \paragraph{Methods}, etc. Section 4 drafting should resolve the hierarchy.
- paper/sections/{discussion,data_application,appendix_*}.tex — "Section~\ref{sec:simulations|sec:scalability|sec:air_simulation}" now renders as a subsection number (e.g. "Section 4.1"). Check the wording.
- paper/sections/data_application.tex:~21 — "$S_{D}(\btheta)$" is used in the SPod settings but defined nowhere else in the paper (grep finds only this occurrence).
- paper/sections/data_application.tex:~21 — the original text promised "we return to this point below" after the claim that the Gamma rate pins the posterior of $\lambda$ near 864; the Results never return to it. I dropped the dangling sentence; the claim itself is unchanged.
- paper/sections/data_application.tex:~31 — "posterior medians ... remain ordered and essentially parallel throughout the day": Figure~\ref{fig:spod_quantiles_pmala} shows gaps between the $\tau = 0.01$ and $\tau = 0.1$ curves ranging from about 0 to about 90 counts (e.g., near 02:30 and 22:00), so "parallel" looks too strong. Left as is.
- paper/sections/data_application.tex:~45 — "The linear-in-$n$ prior of Section~\ref{subsec:individual}" and "the $\sqrt{n}$ rule": Section 2 (methodology.tex) states no linear-in-$n$ rate (appendix_pmala.tex uses $b_0 = 10^{-2}$; the SPod run uses rate 10), and the growth prior is written $\mathrm{Gamma}(1,\sqrt{G})$, with $G$ rather than $n$. Left as is.
- paper/sections/appendix_data_application_plots.tex (ADMM caption (a), old) — said the $\tau = 0.01$ curve crosses above the others at the 05:00 plume; I replaced the caption with a description of marks and settings (claim stays in data_application.tex). Not verified against spod_quantiles_admm.png.
- paper/sections/appendix_assumptions.tex — the paper's simulations use two signals (VS, S) so the verification covers 66 signal×noise×level combinations; the source analysis (T07b) also covers a third signal (PC), 99 combinations. Appendix follows the paper; check whether PC belongs in Section 4.
- paper/sections/simulations.tex (joint-sampler paragraph, S-signal paragraph) — prose says the joint sampler improves on individual Bayesian-PMALA in every configuration except VS/Gaussian/τ=0.90; Table tab:vs_ext_upper_mse also shows a tie (0.0132 vs 0.0132) for VS/Beta/τ=0.99, which is not an improvement. Prose left as is; the 0.0135 vs 0.0134 pair at VS/Gaussian/τ=0.90 is now stated with its values (the original called it "equal within Monte Carlo error", but no Monte Carlo error is reported).
- paper/sections/simulations.tex (interior quantiles) — ADMM is not the worst in every configuration of tab:vs_int_mse: mixed-normal τ=0.95 (0.068415 vs 0.074781 PMALA); original prose said "almost every", now "14 of 15". The mechanism (extended BIC picks too heavy a penalty) is not supported by any reported number; softened to "consistent with".
- paper/sections/simulations.tex — Bayesian-PMALA setting is called "interweaving step" here but "ASIS step" in appendix_simulations.tex:78; unify.
- paper/sections/discussion.tex:14 — says the pointwise intervals are below nominal coverage at the outer levels (citing sec:sim:ind:smooth); no coverage is reported in simulations.tex or appendix_simulations.tex (only MCIW widths).
- paper/sections/air_simulation.tex (tab:air_n500) — footnote reports ADMM at τ=0.05 averaged over 99 replications, but no prose explains why (the interior-quantile section discards replications where an ADMM grid candidate fails to converge); original prose "almost equally well at every level" for detection is not what the table shows at τ=0.01 (ADMM CAA higher by 0.069 at h=0.5, 0.068 at h=0.75); rewritten with the numbers.
- paper/sections/scalability.tex:51 and Table tab:cost_scaling — original said the gap grows "from about one order of magnitude at the smallest n to nearly four"; the table ratios are 25/24 at n=250 (1.4 orders) and 7035/6593 at n=4000 (3.8 orders). Now stated as ratios.
- paper/sections/scalability.tex, header comments (lines 5-13) — development log in the TeX source (not rendered); remove before submission.
- paper/sections/air_simulation.tex:6 vs simulations.tex — "Onizuka (HS)"/"Onizuka (Laplace)" in the air table versus "Onizuka (Horseshoe)" in the simulation tables; unify labels.
- paper/sections/data_application.tex:33 — "the linear-in-$n$ prior of Section~\ref{subsec:individual}": \label{subsec:individual} now heads the sampler subsection (2.4); the Gamma prior is in subsec:model (2.1), and methodology.tex states no hyperparameter values (a_0, b_0, a_sigma, b_sigma); the "linear-in-n" rule for b_0 is nowhere in Section 2.
- paper/sections/data_application.tex:10 — "step size adapted during burn-in" and "proximal parameter gamma = 0.1, smoothing parameter epsilon = 0.01" vs appendix_pmala.tex (app:pmala:adapt): adaptation continues after burn-in, gamma = delta/2, no smoothing of the check loss.
- paper/sections/methodology.tex (Algorithm 1) vs appendix_pmala.tex:132 (app:pmala:init) — Algorithm 1 has no H = 200 warm-up and adapts delta from t = 1, whereas the appendix says the first H sweeps of the single-level chain replace P-MALA by a proximal-point step and adaptation starts after them; Algorithm 2 shows the warm-up.
- paper/sections/methodology.tex and appendix_pmala.tex — notation clashes: u_i ~ N(0,1) (eq:ald_mixture) vs the upper bound u_j (eq:joint_box); Q = null-space basis (interweaving) vs Q = W + M/gamma and the QP matrix (app:pmala:boxsolver); nu = shape of InvGauss (eq:zupdate) vs scaled dual variable nu (ADMM); pi_j posterior (eq:joint_target) vs multipliers pi_1..pi_4 (interior point); r_i pseudo-response vs residuals r_theta, r_1..r_4; s = lambda/lambda' (constrained interweaving) vs slacks s_k and s_theta.
- paper/sections/scalability.tex:16 — "Section~\ref{subsec:pmala}" for the two proximal maps; the label now sits on subsection 2.5 "Sampling the trend by P-MALA" (unchanged meaning, but the "supplied Onizuka code" there is development-log register).
- paper/sections/appendix_theory.tex:20,47 — two top-level \section's ("Proofs of the theoretical results", "Proof"), so the appendix letters shift: app:assumptions prints as Appendix C and app:pmala as D. The second should be a \subsection.
- paper/main.tex (theorem environments) — `remark` is declared in the plain style, so Remarks 1-2 of Section 3 print with italic bodies; SBSS has an italic head and upright body (\theoremstyle{remark}).
- paper/sections/theory.tex vs appendix_theory.tex — the main text conditions on bold \by and writes TV(θ); the appendix uses plain y and TV^{(r)}. Assumptions are lettered A/B through \renewcommand{\theassumption} at the top of theory.tex.
- paper/sections/theory.tex (Section 3.3) vs appendix_pmala.tex:176 ("Rate of the Gamma prior") and simulations.tex — Section 3.3 says b_0 matters only when ‖Dθ‖₁ is of the order of b_0 or smaller; the appendix reports sensitivity to b_0 (default 10^{-2}; 10^{-3} for VS and 5×10^{-4} for S in the interior-quantile runs).
- paper/sections/theory.tex (Section 3.3) vs methodology.tex (eq:sigmaupdate) — Section 3.3 gives the conditional of σ with z integrated out, IG(n + a_σ, S(θ) + b_σ); Section 2 gives the augmented one, IG(a_σ + 3n/2, ...). Both are correct; a reader may want one sentence linking them in Section 2.
- paper/sections/numerical.tex (opening) vs air_simulation.tex — the opening says k = 2 in every example; air_simulation.tex does not state k.
- paper/sections/introduction.tex (eq:intro_model) vs methodology.tex (eq:datamodel) — the data model is displayed twice.
- paper/main.tex (title, keywords, \tableofcontents) — title and keywords predate the theory section (no "posterior contraction"; "Sequential Gibbs Sampling"); SBSS has no table of contents.
- paper/sections/abstract.tex — about 230 words; SBSS abstract is about 170.
- paper/sections/appendix_data_application_plots.tex — one remaining bold `\btheta`; data_application.tex now writes plain $\theta$, as Section 2 does (lead restyle pass). Unify the appendix caption.
- paper/sections/data_application.tex:26 — "the smoothed check-loss gradient is nearly flat" explains the low effective sample size at $\tau = 0.01$ through a smoothed check loss; the sampler of Section 2 does not smooth the check loss (same origin as the $\gamma = 0.1$, $\epsilon = 0.01$ item above).
- paper/sections/data_application.tex (SPod) vs methodology.tex (Section 2.4) — the SPod curves are posterior medians; Section 2.4 and the growth application report the posterior mean as the point estimate.
- paper/sections/data_application.tex vs simulations.tex, scalability.tex — number formats differ: $8{,}640$ and $6{,}000$ here, $30000$ and $4000$ in the simulations, $7\,035$ in the cost table and its prose; "Gibbs iterations" here versus "sweeps" elsewhere.
- paper/sections/abstract.tex — the length item above is resolved: the abstract is now about 175 words (manager request); it no longer mentions the conjugate priors, the unsmoothed check loss or the peak-detection design, which stay in the Introduction.
- paper/sections/appendix_pmala.tex (Run length) vs data_application.tex (SPod) — the appendix says the SPod application "therefore uses longer chains" than the default $30000$ sweeps; data_application.tex reports $6{,}000$ sweeps with $1{,}000$ burn-in at $n = 8{,}640$.
- paper/sections/appendix_pmala.tex ("Rate of the Gamma prior") — reports that the median coverage of the $95\%$ intervals fell from $0.91$ to $0.84$ in a sensitivity run; this is the only coverage figure in the paper, with no definition or table behind it.
- paper/sections/methodology.tex (Sections 2.1, 2.3) — after the phase (c) unification $\lambda$ is called "the penalty" throughout (step names, Appendix C.4 title, theory, abstract); Section 2.3 also calls the product $\lambda\sigma$ the penalty of the quantile trend filtering problem. Decide whether $\lambda\sigma$ needs its own name.
- paper/sections/appendix_pmala.tex (Table tab:pmala_variants, "Previous default", "Adopted") and appendix_data_application_plots.tex (\iffalse block with Nile figures, not rendered) — development-history material; decide whether it stays.
- paper/sections/data_application.tex:16 — the undefined $S_{D}(\theta)$ logged above is now written $\norm{D\theta}_1$, the quantity in the conditional of $\lambda$ (eq:lambdaupdate); with $b_0 = 10$ and $m = 8637$ the conditional mean $(a_0+m)/(b_0+\norm{D\theta}_1)$ is about $864$ when $\norm{D\theta}_1$ is small, as the sentence says. Revert if $S_D$ meant something else.
- paper/sections/theory.tex (Section 3.3) vs data_application.tex:16 — Section 3.3 says that under a weak prior the roughness of the trend sets the penalty and that $b_0$ matters only for nearly polynomial trends; in the air-quality fit the prior rate $b_0 = 10$ dominates and the posterior of $\lambda$ concentrates near $864$. The word "unrealistically" was removed from Section 3.3 in the voice pass; the two messages still need one sentence that reconciles them (voice review T-13, D-4).
- paper/sections/theory.tex (Section 3.3, last sentence) vs simulations.tex, data_application.tex, appendix_pmala.tex — "no penalty has to be selected by cross-validation or by an information criterion", but the prior rate $b_0$ is set per signal and per data set ($10^{-3}$ and $5\times10^{-4}$ in Section 4.1, $10$ and $\sqrt{G}$ in Section 4.4), and the stated default $10^{-2}$ of Appendix C is used in none of them (voice review T-17, P-11).
- paper/sections/discussion.tex — "the same sampler estimates ..." now reads "Bayesian-PMALA estimates ...": the two applications use different priors on $\lambda$ (voice review C-8).
- paper/sections/methodology.tex (Section 2.1) — "so the fitted trends are piecewise quadratic" now reads "so the prior favors piecewise quadratic trends", the wording of data_application.tex:16; the conditional mode is piecewise quadratic, a posterior mean is not (voice review M-4). Revert if the old wording was intended.
- paper/sections/methodology.tex (Section 2.5) vs appendix_pmala.tex (Numerical safeguards) — the main text says the trend move leaves its conditional invariant; the appendix says safeguard (i) (clipping of the latent draws) alters the conditional of $z$, so the guarded sampler targets the posterior only up to that clipping. The main text does not mention it (voice review M-13).
- paper/sections/introduction.tex vs scalability.tex — the Introduction attributed the cost of the horseshoe Gibbs draw to the method; Section 4.2 says the cubic cost belongs to the implementation. The Introduction now says "in their implementation this draw is costly for long series" (voice review I-5).
- paper/sections/simulations.tex (Section 4.1.1 settings) — the prior on $\lambda$, the use of the interweaving step, and the chain length differ between the VS and S signals with no reason given; the number of replications is not stated in Section 4.1; Section 4.1.2 gives no priors or chain lengths for the joint sampler (voice review S-3).
- paper/sections/air_simulation.tex — the sampler settings of this experiment (priors, sweeps, burn-in) are not stated (voice review AS-1).
- paper/sections/data_application.tex:22,26 — "At this level the comparison favors the Bayesian fit" ($\tau = 0.01$) stands next to a median effective sample size of $3.5$ at the same level (voice review D-7).
- paper/sections/data_application.tex:49 — "the $\sqrt{n}$ rule" and "a prior centered near $2G$" are not defined anywhere, and $\mathrm{Gamma}(1,\sqrt{G})$ is not centered near $2G$; the sentence was only rephrased ("In our experience ...") (voice review D-13; the "linear-in-$n$ prior" is logged above).
- paper/sections/appendix_assumptions.tex:81 vs Table tab:ass:margins — "the constants degrade where $\underline f$ is small, at $\tau\ge0.96$ and for Beta noise at $\tau=0.05$": in the table Beta noise at $\tau = 0.05$ has $\underline f = 0.500$, not small; the extreme value there is $\bar f = 10.74$ (voice review B-3).
- paper/sections/appendix_pmala.tex (Run length) vs simulations.tex — "Each run uses $30000$ sweeps" omits the $20000$-sweep runs of the S signal (voice review P-10; the "longer chains" item is logged above).
- paper/sections/abstract.tex, introduction.tex, discussion.tex, simulations.tex, air_simulation.tex — ratios added in the voice pass are computed from the tables, not printed in them: $1.22 = 0.007913/0.006493$ (Table tab:vs_int_mse, Beta, $\tau = 0.95$); $1.4$ and $3.1$ from $0.000251/0.000183$ and $0.072843/0.023342$ (Table tab:s_int_mse); $15\%$ to $23\%$ and $8\%$ to $18\%$ from the same table (ratios $0.767$ to $0.848$ and $1.084$ to $1.181$ to the better sampler of Onizuka et al.); $0.031 = 0.789 - 0.758$ (Table tab:air_n500). The claim "within a factor of $1.22$" is scoped to the levels $0.05$ to $0.95$: at the extreme levels of Section 4.1.2 the individual sampler reaches $0.0154/0.0104 = 1.48$ times the horseshoe MSE (VS, Beta, $\tau = 0.98$). The abstract is $200$ words with this sentence ($171$ before the voice pass).
- paper/sections/introduction.tex, methodology.tex, theory.tex — names after the voice pass: $\lambda$ is "the penalty" everywhere (the Laplace prior has "parameter $\lambda$"; "rate" is kept only for $b_0$); $\lambda\sigma$ is "the effective penalty" in the Introduction, Sections 2.3 and 2.4, and Remark 1 (there $\sigma_0\lambda_{\mathrm{TV}}$, on the scale of TV). This resolves the "$\lambda\sigma$ needs its own name" item above.
- paper/sections/simulations.tex, air_simulation.tex, appendix_simulations.tex (table rows) — rows are still labeled "Onizuka (Laplace)", "Onizuka (Horseshoe)" and "Onizuka (HS)"; the prose now cites the samplers instead of using the surname (voice review R-2). Tables were not touched.
- paper/sections/appendix_pmala.tex (C.3 "Verification", C.9, C.10) — still a test report in the past tense, with "Previous default" and "Adopted" in Table tab:pmala_variants; the voice pass changed sentences only and removed no result (voice review P-5, P-6, P-11).

## Status check, 2026-12-02 (Writing head, PC; paper as at 6f66f73)

All 56 items above, numbered in order, were checked against the current `paper/sections/`. Most were closed by W-04, W-05, W-07 or E-18. The log itself is unchanged above this line.

**Resolved (40):**
- 1: headings are now `\subsubsection`.
- 3, 40: `S_D` is gone.
- 4, 5, 6, 12, 17, 32, 36, 37, 39, 49, 50, 52, 56: the wording is gone. This includes "linear-in-n", the smoothed check loss, longer chains, the 0.91 → 0.84 coverage, `tab:pmala_variants`, the Nile `\iffalse` block, "comparison favors", the √n rule, "Each run uses 30000", and the C.3 test report.
- 7: verified by eye on `figures/spod_quantiles_admm.png`.
- 8: the paper has two signals, and Appendix B covers both.
- 9, 10, 14, 46: the prose now states the numbers.
- 11, 16, 55: labels are unified ("interweaving"; "Onizuka (Laplace)" and "Onizuka (Horseshoe)").
- 18: the SPod settings follow the E-18 refit and Appendix C.6.
- 19: Algorithm 1 has the warm-up comment (33064bc).
- 20: the W-07 renames remove the clashes.
- 21: the scalability reference is fine.
- 22: the appendix has one `\section`.
- 23: Remarks use `\theoremstyle{remark}`.
- 30, 35: the abstract is now about 200 words.
- 31: no `\btheta` remains in Appendix E.
- 38, 54: λ is "the penalty" and λσ is "the effective penalty".
- 41: superseded, since the SPod prior is now Gamma(n, 10⁻²).
- 43: resolved.
- 44: resolved.
- 48: Section 4.3 now states the settings.

**Accepted as is (6):**
- 2: "Section 4.1" is intended.
- 24: the appendix uses the σ = 1 convention.
- 27: the Section 4 opening states k = 2 for every example.
- 33: SPod medians are stated in the text and the caption.
- 45: Appendix C states the clipping caveat, and the main-text invariance claim is about the θ move.
- 53: the ratio derivations above are a record.

**Open (9):**
- 13: the air table's ADMM entries at τ = 0.05 average over 99 replications, and no sentence says why. Owner: Writing, with the reason from Engineering.
- 15: the development log in the scalability.tex header comments. It is not rendered; remove it before submission (Writing). Its pointer is now `archive/paper/history/scalability_rewrite_20261001/`.
- 25 and 42: Section 3.4 says b₀ matters only for nearly polynomial trends and that "no penalty has to be selected". Section 4.1 sets b₀ per signal, and Section 4.3 chose b₀ over a grid by a pre-set rule. One sentence should reconcile these. This is main-text wording in Section 3, so it goes to HQ.
- 26: one optional sentence in Section 2 linking the augmented σ conditional to the collapsed IG(n + a_σ, S(θ) + b_σ) of Section 3.4 (Writing).
- 28: the data model is displayed twice, in the Introduction and Section 2 (style; Writing).
- 29: the title and keywords predate the theory section, and the table of contents: owner decision.
- 34: number formats are mixed in the prose ("30000" in Appendix C and Section 4.1, "30{,}000" in Section 4.4). Writing, presentation only, outside tables.
- 51: appendix_assumptions.tex:81 says the constants "degrade where f̲ is small … for Beta noise at τ = 0.05". Table 7 gives f̲ = 0.500 there, and the extreme value is f̄ = 10.74. Re-confirmed 2026-12-02; goes to HQ (Appendix B text on the theorem's constants).

**Pending (1):**
- 47: whether Section 4.1 gives the reason the VS and S settings differ, the number of replications, and the joint sampler's priors. An independent consistency read of Section 4 and Appendices C–E is under way (2026-12-02), and its findings go to HQ.

**Update, 2026-12-02 (later).**
- Items 13, 15 and 34 were resolved in d3ac619 and 33244f4.
- Items 25/42 and 51 were resolved with Theory's wording, in the commit that adds this note.
- Still open:
  - 26, 28 and 29: held by HQ;
  - 47: the replication counts (asked of Engineering).
- The 1.22 claim in the abstract, Introduction and Discussion is scoped to "levels from 0.05 to 0.95". Table 3 gives 1.25–1.26 at τ = 0.90/0.93 (VS, Beta). This is proposed to HQ as F1.
- Item 47, update: replication counts are now in Section 4.1. Interior: 100 per configuration, all used for Bayesian-PMALA (engineering/E14_Inner_Rerun/valid_reps.csv, 3000 rows, all kept). Extreme: 100 for every method (experiments/extreme_quantiles/tables_20261023/mse_consolidated_oct7.csv, n_seeds = 100 in all 180 rows). **Still open:** the replication counts behind the interior competitor rows (ADMM, Onizuka) are not recorded in the repo, according to Engineering (E-14 DATA_MATCH.md). The text therefore gives no count for them, and the ADMM discard rule stays as stated.
