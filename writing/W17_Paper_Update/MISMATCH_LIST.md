# W17 mismatch list: text that still describes the old prior or the old theorems

These places were **not edited** in W17 (scope: flag, don't fix). The experiments were run under the untruncated
Gamma prior with a rate set per experiment; the paper's model (Section 2.1) now has the truncated rescaled Gamma
prior, $\lambda\sim\mathrm{Gamma}(a_0,b_0n^{-(k+1)})$ restricted to $[\ell_n,\infty)$, $\ell_n=\kappa n^{(2k+1)/2}$,
with $a_0=b_0=1$, $\kappa=10^{-4}$. Line numbers are those of the files after the W17 edits.

## A. Numerical sections (not touched)

| File:line | What it says | Note |
|---|---|---|
| `paper/sections/simulations.tex:19` | "$\lambda\sim\mathrm{Gamma}(1,10^{-3})$ for the VS signal and $\lambda\sim\mathrm{Gamma}(1,5\times10^{-4})$ for the S signal" | The interior simulations ran under the old prior, with the rate chosen per signal. Section 2.1 now fixes $b_0=1$ and one prior for all fits. |
| `paper/sections/simulations.tex` (all tables and text of Sections 4.1 and 4.2) | MSE, coverage and width results | All results come from fits under the old prior. No claim is made about the new prior. |
| `paper/sections/air_simulation.tex:9` | "With $a_0=1$ ... the penalty settles where the roughness of the fitted trend puts it (Section~\ref{sec:theory-remarks})" | The label still exists (Section 3.4) and its first paragraph still says that the roughness governs $\lambda$, now "at or above $\ell_n$". The sentence ignores the lower limit. |
| `paper/sections/air_simulation.tex:9` | "we therefore use $\lambda\sim\mathrm{Gamma}(n,b_0)$: in the full conditional \eqref{eq:lambdaupdate}, $\mathrm{Gamma}(a_0+m,\ b_0+\norm{D\theta}_1)$" | (i) An untruncated Gamma prior with $a_0=n$, not the model's prior. (ii) It quotes \eqref{eq:lambdaupdate} in its old form; the equation is now $\mathrm{Gamma}(a_0+m,\ b_0n^{-(k+1)}+\norm{D\theta}_1)$ restricted to $[\ell_n,\infty)$. |
| `paper/sections/air_simulation.tex:11` | "The rate $b_0=10^{-2}$ was chosen on this simulation ... over $b_0\in\{10^{-2},\dots,10^{-6}\}$" | $b_0$ here is the rate of the old prior itself; in Section 2.1 the rate is $b_0n^{-(k+1)}$. Same symbol, different meaning. |
| `paper/sections/air_simulation.tex:19` | Caption of Table `tab:air_n500`: "Bayesian-PMALA uses $\lambda\sim\mathrm{Gamma}(n,10^{-2})$" | Old prior family. |
| `paper/sections/data_application.tex:14` | "we use the same prior, $\lambda\sim\mathrm{Gamma}(n,10^{-2})$ ... over $b_0\in\{10^{-2},\dots,10^{-6}\}$" | Old prior family; $b_0$ in the old meaning. |
| `paper/sections/data_application.tex:33` | Caption of the SPod figure: "$\lambda\sim\mathrm{Gamma}(n,10^{-2})$" | Old prior family. |
| `paper/sections/data_application.tex:52` | Growth data: "$\lambda\sim\mathrm{Gamma}(1,\sqrt G)$" | Old prior family, with a rate that depends on the number of grid points $G$. Here $G$ is a count, not a prior law; the theory now writes $G_n$ for the prior of the penalty. |
| `paper/sections/scalability.tex` | Timings of a sweep | The sweep timed has the untruncated draw of $\lambda$. The truncated draw should not change the order of the cost, but this was not measured. |

## B. Computational appendix (`appendix_pmala.tex`): partly edited

Edited in W17: the $\lambda$ terms of the full conditional (line 13), the interweaving density \eqref{eq:asis_density}
(lines 54 to 59), its constrained version for the joint sampler (line 66, one clause), and the metric scale, renamed
$\kappa_M$ (lines 18, 79, 86). Not edited:

| File:line | What it says | Note |
|---|---|---|
| `paper/sections/appendix_pmala.tex:73` and `:86` | "$\lambda^{(0)}=m$" as the starting value | With $\ell_n=10^{-4}n^{5/2}$, $m=n-3<\ell_n$ for $n\ge465$, so this start is outside the support of the new prior. The start under the new prior is an Engineering fact and is not stated here. |
| `paper/sections/appendix_pmala.tex:91` | Caption of Table `tab:pmala_settings`: "Prior $\lambda\sim\mathrm{Gamma}(n,10^{-2})$, that is, $a_0=n$" | Old prior family. |
| `paper/sections/appendix_pmala.tex:96-104` | Table `tab:pmala_settings`, column "$b_0$ (VS / S)": $10^{-3}/5\times10^{-4}$, $10^{-2}/10^{-3}$, $10^{-2}$, $\sqrt G$ | Rates of the old prior per experiment; $b_0$ in the old meaning. |
| `paper/sections/appendix_pmala.tex:113` | "with the prior $\lambda\sim\mathrm{Gamma}(n,10^{-2})$" | Old prior family. |
| `paper/sections/appendix_pmala.tex:115` | Interior version: "$\lambda$ is held at $\lambda^{(0)}$; its conjugate draw and the interweaving step start at sweep $H+1$" | Describes the runs under the old prior. |
| `paper/sections/appendix_pmala.tex:117-121` | Interweaving density of the interior version, "$(a_0+q-k-1)\eta-b_0e^{\eta}-\dots$" | Old prior: rate $b_0$, no lower limit on $\eta$. |
| `paper/sections/appendix_pmala.tex:113`, `:121` | "the step leaves \eqref{eq:posterior} invariant"; "For $q=k+1$ it is the step of Appendix~\ref{app:pmala:asis}" | Both now point at the new prior: \eqref{eq:posterior} carries the truncation and the rate $b_0n^{-(k+1)}$, and the step of Appendix C.4 has the range $\eta\ge\log\ell_n$. The interior runs targeted the old posterior. (Sol 1, flag 4.) |
| `paper/sections/appendix_pmala.tex:99-101` | Table `tab:pmala_settings`, Version column: "Sec.~\ref{sec:methodology}" for the three extreme-quantile rows | Section 2 now states the new prior and update; those runs used the trend kernel of Section 2 with the old penalty update. (Sol 1, flag 7.) |
| `paper/sections/appendix_pmala.tex:123` | "under the prior $\mathrm{Gamma}(n,10^{-2})$ the trend mixes slowly" | Old prior family. |
| `paper/sections/appendix_pmala.tex:128-130` | Exactness checks (grid integration with the draw of $\lambda$, "$E(\lambda)=1.089\pm0.004$") | The checks were run with the untruncated draw of $\lambda$. |

## C. Summary sentences that rest on the old runs (edited only for the theorem)

| File:line | What it says | Note |
|---|---|---|
| `paper/sections/abstract.tex:2` | "In simulations at the five levels ... within a factor of $1.22$ ..." | Numbers from fits under the old prior. |
| `paper/sections/introduction.tex:23` | Last sentence: "In simulations at the five quantile levels ... within a factor of $1.22$ ..." | Same. |
| `paper/sections/discussion.tex:8` | Second paragraph: all numerical statements, and "with the prior shape $a_0=n$" | Same; $a_0=n$ is the old air-quality prior. |

## D. Notation that now overlaps (not changed; for the WD head)

| File:line | Symbols | Note |
|---|---|---|
| `paper/sections/methodology.tex` (eq. `eq:joint_box`) and `appendix_pmala.tex:33-49`, `:61` | $\ell_j$, $\ell$, $\ell_i$: lower bounds of the box of the joint sampler | The prior's lower limit is $\ell_n$ (Felipe's notation). The appendix avoids the symbol $\ell_n$ where the box bounds appear. A rename of the box bounds would remove the overlap; it is an owner decision. |
| `paper/sections/appendix_theory.tex` | $\ell_i(t)$: the check-loss increments of the proofs | Same overlap with $\ell_n$, inherited from the W16 proof, which keeps both. |
| `paper/sections/data_application.tex:52`, `appendix_pmala.tex:104` | $G$: number of grid points of the growth data | The prior of the penalty is $G_n$. |

## E. For Engineering, through HQ (facts about the sampler under the new prior; nothing changed in the paper)

| File:line | Observation | Note |
|---|---|---|
| `paper/sections/appendix_pmala.tex:18`, `:79` (safeguard (ii)) | The metric coefficient $\kappa_M\lambda^2/2$ is capped at $10^8$. | With $\kappa_M=3$ the cap binds for $\lambda>8{,}165$. Since $\lambda\ge\ell_n=10^{-4}n^{5/2}$, the cap binds for every admissible $\lambda$ once $n$ exceeds about $1{,}460$, so the metric no longer depends on $\lambda$ there. (Sol 1, flag 10.) |
| `paper/sections/appendix_pmala.tex:73`, `:86` | Start $\lambda^{(0)}=m$ | Below $\ell_n$ for $n\ge465$ (also in section B). |
