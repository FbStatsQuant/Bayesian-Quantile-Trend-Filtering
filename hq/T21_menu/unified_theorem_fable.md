# One main theorem for hard-floor and soft-floor priors: adviser memo (Fable, 2026-12-03)

**For:** HQ, on Felipe's idea I1 and his follow-up question.
**Status:** advice only. Nothing here is in the theory record. No interpreter was run.
**Read:** `PHASE_A_FINAL.tex` (Sections 1–8, 10, 12–14), T-11 `WRITEUP.tex` (`thm:A` and its proof, `cor:A1`, `cor:A1L`, `lem:den`, `lem:jc`, `lem:bias`, `lem:local`), `ERRATA_v1.1.md`, the Writing brief, `FELIPE_IDEAS_2026-12-03.md`, `PLAN_FINAL.md`.

**Labels.** PROVED = in the record, with its label. FOLLOWS = a short argument given here, resting on PROVED items. PRE-REVIEW = my claim, not checked by anyone. OPEN = open in the record. ℙ is always the true law of y; the data are never assumed ALD.

---

## Bottom line for Felipe

Yes: one main theorem covers both cases, and it needs no floor in its name or in its hypotheses. The clean form is a single inequality that assumes only that the prior is proper and data-free (Λ0) and puts enough mass on a window of order n^{r−1/2} (Λ1). The mass p_n that the prior puts below that window is not assumed away; it appears in the bound as a leakage term p_n·e^{Hn}, next to ℙ(Q* > Hn), with the level H free. A prior with no mass below the window (the hard floor) is then the case p_n = 0: both extra terms vanish and the result holds over all of A/B with no tail condition, with the same M, the same constant and the same onset as today's Theorem I. A prior with super-exponentially small mass below the window is the other corollary, and it needs (T). There is no proof that avoids the hard-floor argument: every proof we have splits the penalties at ℓ_n, uses T-11's argument above it and the evidence envelope below it. So the hard-floor *argument* stays, as a proposition whose proof goes to the appendix; the hard-floor *theorem* does not need a separate place. Two things should stay visible in the main text: the p_n = 0 corollary, because it is the only guarantee over A/B alone and the only case the learned-σ result covers (and it is what the product runs); and one sentence saying that with p_n > 0 the guarantee is over A/B ∩ (T), which at the median cannot be avoided for priors with mass near zero. The restatement changes no mathematics, but it is a new statement and should get a short confirmation pass from TD before the paper uses it.

---

## 0. HQ's three observations, checked

| # | Observation | Verdict |
|---|---|---|
| 1 | `lem:forms`(a): Λ3H ⇒ Λ3S(H) for every H, with C_R = 0. | **PROVED** (`lem:forms`(a); proof is "p_n = 0"). Correct. |
| 2 | `thm:II` says it reduces to Theorem I under Λ3H, with ℙ(Q* > Hn) dropped. | **PROVED**, with one qualification. The sentence is in the statement (last paragraph of `thm:II`). It is justified by the *proof* (Step 1: π_n⁻ = 0 and Π = Π⁺ when p_n = 0), not by display (b). Display (b) at C_R = 0 gives the constant C_I + (5/16)κ'^{1/r}, not C_I. |
| 3 | The proof of `thm:II` uses Theorem I as an engine (Step 2). | **PROVED**. Step 2 applies Theorem I to G_n⁺ = G_n(· ∣ λ ≥ ℓ_n). But Theorem I is not the only import. Step 3 uses `lem:den` a second time, directly on the unfloored G_n, and `lem:bias`(b) for the size of x. The record says so: "complete given three T-11 results". |

---

## 1. Unified statement

### 1.1 HQ's proposed form is rigorous

The bound (C_I + C_−) n^{−1/(2r)} + 1{p_n > 0}·ℙ(Q* > Hn), under Λ0, Λ1 and Λ3S(H), for n ≥ n_0, every law in A/B and every truth with V* ≤ V̄: **FOLLOWS.**

- At an index with p_n > 0 it is `thm:II`(b) (PROVED).
- At an index with p_n = 0, D⁻ = 0, so π_n⁻(y) = 0 for every data vector and Π = Π⁺; then `eq:plus` gives C_I n^{−1/(2r)} (PROVED, Steps 0–2). The indicator is exact index by index, so priors with p_n = 0 at some n and p_n > 0 at others cause no trouble.
- (T) is never a hypothesis of the inequality. It only bounds the displayed term ℙ(Q* > Hn). So "(T) needed only when p_n > 0" is correct.
- Uniformity: the constants and the onset do not depend on the law; the right side depends on the law only through ℙ(Q* > Hn).

What gets weaker in the hard-floor case with this exact form: only the constant. It reads C_I + (5/16)κ'^{1/r}, not C_I. The fix is to put the indicator around the whole remainder:

C_I·n^{−1/(2r)} + 1{p_n > 0}·[ C_−·n^{−1/(2r)} + ℙ(Q* > Hn) ].

With that, the hard-floor case is today's Theorem I exactly: all of A/B, no (T), same M, same C_I, onset max{n_I, n_1} (**FOLLOWS**, same argument).

### 1.2 A better form: leave H free and display the leakage term

The proof of `thm:II` does not use Λ3S(H) until the last line of Step 5. Before that line it has shown, on Ω_E ∩ {Q* ≤ Hn},

π_n⁻(y) ≤ (r!/a_τ^r)·p_n·exp{Hn + D_0 d_n},

and the onsets used up to there are n_1, n_D(κ, r), κ'², 2r+2 and n_b. None depends on H, on p_n or on n_S (**PROVED**: Steps 3–5 as written; n_S enters only in the sentence "By Λ3S(H), for n ≥ n_S"). Stopping one line early gives:

> **Master inequality (FOLLOWS; PRE-REVIEW as a statement).** Under Λ0 and Λ1 alone, for every n ≥ n_0' := max{n_I, n_1, n_D, κ'², 2r+2, n_b}, every law in A/B, every truth with V* ≤ V̄, and **every** H ∈ [0, ∞):
>
> (a) 𝔼 Π(λ < ℓ_n ∣ y) ≤ 1{p_n > 0}·[ (5/16)κ'^{1/r}·d_n^{−1} + (r!/a_τ^r)·p_n·e^{Hn + D_0 d_n} + ℙ(Q* > Hn) ];
>
> (b) 𝔼 Π(Δ_n²(θ − θ*) > M·d_n/n ∣ y) ≤ C_I·d_n^{−1} + 𝔼 Π(λ < ℓ_n ∣ y).

Why I prefer it:

1. **No floor condition in the theorem at all.** The hypotheses are Λ0 and Λ1. Λ3H, Λ3S(H) and Λ3S^∞ become three ways to make one displayed term small. This is the "no floor distinction" Felipe asked for, in the strongest sense.
2. **The hard floor is the trivial case.** p_n = 0 kills the bracket. Nothing is weaker than Theorem I (same class, constants, onset).
3. **The onset is free of H.** In `thm:II`(ii) the onset n_0(H) hides the non-uniformity over H. Here it is visible in one formula: at sample size n the prior pays for the levels H with p_n·e^{Hn + D_0 d_n} small, that is H below about −log(p_n)/n. This is the content of the "cost of (ii) is the onset" paragraph of the record, as an inequality.
4. **`thm:II` is recovered exactly.** Under Λ3S(H), for n ≥ n_S the leakage term is at most (r!/a_τ^r)·C_R/d_n, which gives (a) and (b) of `thm:II` with the same C_− (FOLLOWS). Under Λ3S^∞ take C_R = 1 (`lem:forms`(e), PROVED).

Part (b) alone is worth a sentence in the paper: it holds for *every* prior with Λ0 and Λ1 (Steps 1–2, PROVED), and it says the whole question for a prior on the penalty is how much posterior mass sits below the window.

A small check on the indicator. If one prefers no indicator: at p_n = 0 the bound of (a) without it is (5/16)κ'^{1/r}/d_n + ℙ(Q* > Hn) for every H, and ℙ(Q* > Hn) → 0 as H → ∞ at fixed n because Q* is a finite random variable; so the form without the indicator loses only the constant (5/16)κ'^{1/r}/d_n (FOLLOWS). The indicator is cleaner.

### 1.3 What the unified statement does not change

- The window Λ1 and its constants (κ, κ', B_1).
- D_0 still contains the unit-scale margins, V̄ and σ_0 (PROVED, `def:Lambda`). It multiplies d_n = o(n), so it never competes with Hn.
- The condition is sufficient, not minimal and not necessary (`prop:false`, PROVED). The level ℓ_n is the level the *analysis* cuts at; the prior need not know it (`prop:false`(b); "the analysis level is free", after `prop:v5`).

---

## 2. Unified proof

### 2.1 Is there a proof that avoids the hard-floor argument? No.

- **PROVED (ledger, reading 2; `rem:not`).** Below ℓ_n there is no localization bound, so the shell and likelihood-ratio bounds are unavailable. The proof of `thm:II` does not localize the posterior at sub-floor penalties; it only shows they carry little posterior mass.
- **OPEN (O5; `rem:sharp`).** A proof that treats all penalties at once would need an evidence or localization bound between log n and n^{r−1/2}. None exists.

So every available proof cuts the penalties at ℓ_n, runs T-11's argument above the cut and the envelope `lem:ev` below it. The hard-floor argument is the engine of any unified proof. What can change is the packaging.

### 2.2 Two packagings

**(A) Reduction, as in the record. PROVED and council-checked (C1–C7).** Condition on λ ≥ ℓ_n; apply the hard-floor result to G_n⁺; bound the remainder by `lem:den` + `lem:ev`. The hard-floor result enters as a black box.

**(B) Direct: one posterior ratio, one denominator, three numerator pieces. FOLLOWS in outline; PRE-REVIEW as a written proof.** Write Π(B ∣ y) = (A⁺ + A⁻)/(D⁺ + D⁻) and bound:

- the denominator D⁺ + D⁻ once, by `lem:den`, which assumes L1 only and holds with mass below the floor (PROVED; council step C4);
- A⁺ = ∫_{λ ≥ ℓ_n} G_n(dλ) N_λ(B) by the numerator estimates in T-11's proof of `thm:A`, Case 2: localization (`lem:local`(b), one event for every λ ≥ ℓ_n) and shells (`lem:shell`(b), uniform in λ ≥ λ_A, and λ_A ≤ ℓ_n at the floor order). Each estimate is uniform in λ ≥ ℓ_n and is integrated by Tonelli against a measure of mass at most one. The restricted measure G_n(· ∩ [ℓ_n, ∞)) has mass 1 − p_n ≤ 1, so the estimates apply unchanged. The ledger records exactly this ("Λ0 only (Tonelli, total mass at most one)");
- A⁻ ≤ D⁻ ≤ p_n·C_ev·e^{Q*} by `lem:ev` (PROVED).

(B) is T-11's proof of `thm:A` with one more numerator term. I regard it as the natural single proof. It has three advantages:

1. No conditioned prior G_n⁺, and no convention for early indices with p_n = 1.
2. One denominator event. Route (A) pays ℙ(Ω_E^c) twice: once inside C_I and once in C_−. The two events are the same event, because `lem:jc`'s measure ν̄ is normalised on W' and is identical for G_n and G_n⁺ (FOLLOWS from the proof of `lem:jc`). So (B) gives the bound C_I·d_n^{−1} + (r!/a_τ^r)·p_n·e^{Hn + D_0 d_n} + ℙ(Q* > Hn) for part (b), with no (5/16)κ'^{1/r} term, and it reduces to Theorem I at p_n = 0 with no indicator. **PRE-REVIEW**: this reads inside the frozen proof of `thm:A`, which is stated under L3.
3. It shows the reader where the floor is used: in one step, the localization.

Its cost: it restates a proof from the frozen T-11 v1 for an unfloored G_n. Each estimate is PROVED, but the assembled text is new and would need a review round.

### 2.3 Recommendation on the proof

Use **(A)** for the paper now, because it is proved and checked as it stands, with the engine packaged as below. Keep **(B)** as an option for the appendix if TD wants a single self-contained proof; it would need a scoped confirmation round.

**Cleanest packaging of the hard-floor argument (for route A).** Do not call it a theorem about floored priors. State it as a property of the part of any prior that lies above the level:

> **Proposition (penalties above the level).** Let G be a data-free probability law on [ℓ_n, ∞) with G([ℓ_n, κ'n^{r−1/2}]) ≥ e^{−B_1 d_n}. Then, uniformly over A/B and V* ≤ V̄, 𝔼 Π_G(Δ_n² > M·d_n/n ∣ y) ≤ C_I·d_n^{−1} for n ≥ n_I.

This is T-11 `cor:A1`(a) word for word (PROVED). The main proof then has five lines: split (Step 1), Proposition applied to G_n⁺ (Step 2), denominator (Step 3), envelope (Step 4), ratio (Step 5).

---

## 3. The main theorem: name, hypotheses, statement

### 3.1 Name and conditions

- **Name:** "Posterior contraction with a prior on the penalty". No "floor", no "hard", no "soft".
- **Vocabulary:** call ℓ_n = κ n^{r−1/2} the *critical level* (or the lower edge of the window), not the floor. "Floor" then names one example of a prior, the truncated one, in the table of priors.
- **Conditions on the prior listed in the theorem:** two.
  - (G0) = Λ0: G_n is a data-free probability law on (0, ∞).
  - (G1) = Λ1: mass at least e^{−B_1 d_n} on the window [κ n^{r−1/2}, κ' n^{r−1/2}].
  - p_n = G_n((0, κ n^{r−1/2})) is a *quantity*, not a hypothesis. I call it the lower-tail mass.
- **Conditions in the corollaries:** p_n = 0 (Corollary 1); −log(p_n)/n → ∞ (Corollary 2).

### 3.2 Should Λ3S be phrased as "super-exponentially small mass below n^{r−1/2}"?

Yes, for Corollary 2, in the form of Λ3S^∞: −log(p_n)/n → ∞ with −log 0 = ∞. The record already writes it so, and p_n = 0 satisfies it (PROVED, `def:Lambda`, `lem:forms`(a),(e)).

One warning. Do **not** make Λ3S^∞ the single hypothesis and stop there. Under Λ3S^∞ the general conclusion carries ℙ(Q* > Hn) and an onset n_0(H). If the hard floor is only "the trivial case of Λ3S^∞", a reader will conclude that it too needs (T). The p_n = 0 clause must be stated: either as the indicator in the theorem (as below) or as Corollary 1. This is the one place where folding the two cases together can silently lose something.

### 3.3 Tuning-free in the sense of D4

D4 is a property of the prior, not of the theorem's constants.

- The hypotheses (G0), (G1) contain κ, κ', B_1 only. None depends on the noise law or on V*. **FOLLOWS.**
- H is a free parameter of the *analysis*; it is not in any hypothesis on the prior. **FOLLOWS.**
- Corollary 2's condition −log(p_n)/n → ∞ contains no noise constant (PROVED, Section "The head's flag", case (ii)).
- The D4 verdicts for rows 1–7 are verdicts on the priors; the restatement does not touch them (PROVED as ruled; unchanged).
- Keep the fixed-level form p_n ≤ e^{−(H+η)n} out of the headline. It puts the noise level H into a condition on the prior, and the record labels that case COND on H < b(κ) (`prop:three`). It belongs in a remark.

### 3.4 Proposed statement (LaTeX)

Macros as in `PHASE_A_FINAL.tex`. All statements in the unit-scale coordinates.

```latex
\paragraph{Conditions on the prior.} Fix $0<\kappa\le\kappa'$ and $B_1\ge0$, and let
$\elln=\kappa n^{r-1/2}$, $\dn=n^{1/(2r)}$.
\begin{description}
\item[(G0)] For every $n>r$, $G_n$ is a probability law on $(0,\infty)$ that does not
  depend on the data.
\item[(G1)] There is $n_1$ such that
  $G_n\bigl([\elln,\kappa'n^{r-1/2}]\bigr)\ge\exp(-B_1\dn)$ for every $n\ge n_1$.
\end{description}
The \emph{lower-tail mass} is $p_n=G_n\bigl((0,\elln)\bigr)$. No condition is put on it.

\begin{theorem}[posterior contraction with a prior on the penalty]\label{thm:main}
Fix $\tau$, $k\ge1$, the margin constants $(L,\fl,\fu)$, $\Vb$ and $\sigma_0$, and let
$G_n$ satisfy \textup{(G0)} and \textup{(G1)}. There are constants $M$, $C_I$, $D_0$
and an index $n_0$, depending only on $(k,L,\fl,\fu,\Vb,\kappa,\kappa',B_1)$ in the
unit-scale coordinates ($n_0$ also on $n_1$), such that for every $n\ge n_0$, every law
of the data that satisfies A and B, every truth with $\Vs\le\Vb$, and every
$H\in[0,\infty)$:
\begin{enumerate}[label=\textup{(\alph*)}]
\item \emph{penalties below the window:}
\[
\E\,\Pi(\lambda<\elln\mid y)\ \le\ \ind\{p_n>0\}
\Bigl[\tfrac5{16}\kappa'^{1/r}\,\dn^{-1}
+\frac{r!}{\at^{\,r}}\;p_n\,e^{Hn+D_0\dn}
+\pr(\Qs>Hn)\Bigr];
\]
\item \emph{the rate:}
\[
\E\,\Pi\bigl(\De>M\,n^{-1+1/(2r)}\bigm|y\bigr)\ \le\ C_I\,\dn^{-1}
+\E\,\Pi(\lambda<\elln\mid y).
\]
\end{enumerate}
$M$, $C_I$, $D_0$ and $n_0$ do not depend on $H$, on $p_n$ or on the law of the data.
\end{theorem}

\begin{corollary}[no mass below the window]\label{cor:zero}
If $p_n=0$ for every $n>r$, then uniformly over all laws that satisfy A and B and over
$\Vs\le\Vb$, for $n\ge n_0$,
\[
\E\,\Pi\bigl(\De>M\,n^{-1+1/(2r)}\bigm|y\bigr)\ \le\ C_I\,n^{-1/(2r)} .
\]
No moment or tail condition on the noise is used.
\end{corollary}

\begin{corollary}[thin lower tail]\label{cor:thin}
Suppose $-\log p_n/n\to\infty$, with $-\log0=\infty$. Then for every $H\in[0,\infty)$
there is $n_0(H)$ such that, for $n\ge n_0(H)$, every law that satisfies A and B, and
every truth with $\Vs\le\Vb$,
\[
\E\,\Pi\bigl(\De>M\,n^{-1+1/(2r)}\bigm|y\bigr)\ \le\ C\,n^{-1/(2r)}+\pr(\Qs>Hn),
\qquad C=C_I+\tfrac5{16}\kappa'^{1/r}+\frac{r!}{\at^{\,r}} .
\]
Hence the bound is $C\,n^{-1/(2r)}+t_n$ uniformly over the class
A/B $\cap$ \Tc$(H,t)$. $M$ and $C$ do not depend on $H$; only the onset does.
\end{corollary}
```

Here D_0 = B_1 + 4·C_D·C_1' as in `def:Lambda`, and n_0 = max{n_I, n_1, n_D, κ'², 2r+2, n_b}.

**Labels.** Theorem `thm:main`: FOLLOWS from Steps 0–5 of the proof of `thm:II` plus the remark that π_n⁻ ≡ 0 when p_n = 0; PRE-REVIEW as a statement (the council checked `thm:II`, not this wording). Corollary `cor:zero`: PROVED (it is T-11 `cor:A1`(a), Theorem I). Corollary `cor:thin`: PROVED (it is `thm:II`(ii), same constants).

A fixed-level remark can follow: if (−log p_n − Hn)/d_n → ∞ for one H, the bound of `cor:thin` holds at that H (PROVED, `lem:forms`(f) with `thm:II`(i)).

---

## 4. What goes to the appendix, and what stays

**Stays in the main text (needed to read and to trust the proof):**

1. Setting; A and B; the class V* ≤ V̄; the unit-scale coordinates.
2. (G0), (G1), the definition of p_n.
3. The main theorem and the two corollaries.
4. (T)(H, t), with two examples: bounded errors (t_n = 0) and the moment form. One line: it is used only when p_n > 0.
5. The evidence envelope `lem:ev` *with its proof*. It is six lines, it is the new idea, and it explains the factor e^{Hn}.
6. The *statements* of the two imported results: the Proposition "penalties above the level" (§2.3) and the floor-free denominator bound (`lem:den` with x between 4κ'^{−1/r}·d_n and 4·C_1'·d_n).
7. The five-line proof of the theorem from 5 and 6.
8. One necessity remark: at the median, a prior with mass at or below a_r·log n is not consistent uniformly over A/B (`prop:C`(c), PROVED), so (T) cannot simply be dropped when p_n > 0.
9. The table of priors, with a column p_n in place of the split into "hard" and "soft" blocks.
10. The learned-σ statement for p_n = 0 (`cor:A1L`), with the open case named (§5.3).

**Moves to the appendix:**

- Theorem I as a stand-alone theorem (it becomes `cor:zero` plus the Proposition).
- The proof of the Proposition: T-11's machinery (`lem:jc`, `lem:den`, `lem:local`, `lem:shell`, `lem:bias`, the proof of `thm:A`, Case 2) and the general oracle form `thm:A`.
- The forms of the lower-tail condition: `lem:forms`(b)–(f), the residual form with C_R, `prop:three`.
- `lem:T`(b),(d) with proofs; `lem:gamlow`.
- The prior-by-prior verifications (`prop:v1`–`prop:v7`) and the negative controls.
- Necessity in detail: N1–N4, `cor:N`, `prop:N`, `prop:false`.
- The onset table and the discussion of H and σ_0.

**Not to move:** the p_n = 0 corollary itself. See §5.

---

## 5. Costs and risks

### 5.1 Does the unified theorem still need (T)?

- As an inequality, no: (T) is not a hypothesis of `thm:main`; the term ℙ(Q* > Hn) is displayed (FOLLOWS).
- For a *rate conclusion* with p_n > 0, yes. A tail t_n → 0 at some level H is needed to make the right side small (PROVED, `thm:II`).
- The default form is not uniform over H, and at the median it cannot be for priors with G_n((0, a_r·log n]) > 0 infinitely often (PROVED, N3 = `prop:C`(c); and "What cannot be had"). This covers every full-support prior on the menu (rows 5–7).
- Is (T) necessary for a prior whose lower-tail mass sits only between log n and n^{r−1/2}? OPEN (O5).
- Is (T) necessary for one fixed heavy-tailed law? Not claimed in the record ("What is not claimed"); OPEN.
- Consistency without a rate under Λ3S^∞ when the average check loss is tight: `rem:tight`, Fable proposal only, not a round-1 claim. PRE-REVIEW.

### 5.2 Compared with the hard floor's (T)-free guarantee: is the loss real?

The unified theorem loses nothing, because `cor:zero` keeps the guarantee verbatim. The loss appears only if the paper's *headline prior* has p_n > 0. Then it is real, and I would flag it in the paper in one or two sentences. Three concrete points:

1. **Heavy tails.** A and B are local and allow noise with no first moment. For i.i.d. errors with 𝔼|y_i − θ*_i| = ∞ (Cauchy, for instance), ρ_τ(z) ≥ a_τ|z| and the strong law for nonnegative variables give Q*/n → ∞ almost surely, so ℙ(Q* > Hn) → 1 for every fixed H. The bound of `cor:thin` is then empty, while `cor:zero` still gives the rate. **FOLLOWS.** Whether the posterior actually fails on such a law with a thin-tailed prior is OPEN. If the paper advertises robustness to heavy tails, this is the sentence a referee will look for.
2. **The level H depends on σ_0.** A σ_0 that is too small raises H, and for the growing-shape Gamma the onset of the hypothesis grows at least exponentially in H (PROVED, `prop:v5`(f)). With p_n = 0 no level is needed (PROVED, Section "What this document does not settle").
3. **Uniformity.** p_n = 0: one bound for the whole A/B class. p_n > 0: one bound per class A/B ∩ (T)(H, t), with onset n_0(H).

So the truncated prior is not only the "hard to sell" case. It is the case with the strongest theorem. The unified presentation lets the paper say this without leading with a truncation: the theorem is about the lower-tail mass, and zero is its best value.

### 5.3 Does the learned-σ bridge carry over?

Only for p_n = 0.

- **PROVED:** `cor:A1L` assumes L3 and covers rows 1–4 under (M), with M, C, n_0 depending on the H of (M).
- **OPEN:** learned σ with p_n > 0 (track G-L, queued). `lem:scaleloc` uses the floor in its small-scale step.
- **FOLLOWS:** the split of Step 1 is algebra on a mixture over λ, so it holds with σ learned and λ independent of σ: Π(B ∣ y) ≤ Π⁺(B ∣ y) + Π(λ < ℓ_n ∣ y), where Π⁺ is the learned-σ posterior under G_n⁺. `cor:A1L` then bounds 𝔼 Π⁺(B ∣ y). So part (b) of the unified theorem has a learned-σ analogue already, with C_I replaced by the bound of `cor:A1L`(a). What is missing is part (a): a bound on the posterior mass below the level when σ is learned. That needs a learned-σ evidence envelope and a denominator common to all scales.
- **PRE-REVIEW (my expectation, not a claim):** the envelope will be much larger with σ learned, because a small σ rewards a fit that follows the data; the record already notes an unsketched expectation of a requirement of order e^{−(1+η)·n·log n}, which rows 5 and 6 would not meet at the floor ℓ_n. This decides nothing.

Consequence for the paper: at a fixed σ the floor distinction disappears from the main theorem. In the learned-σ section it comes back, as "the corollary is proved for p_n = 0 only", until G-L is settled. The paper's algorithm samples σ, and prototype 1 is P2 with a truncation (PLAN_FINAL §4b). So the truncated case is the one that connects the theorem to the code. This is the main reason not to send it to an appendix.

### 5.4 Other risks

- **Process.** `thm:main` is a restatement, but not the checked statement. Three points need a scoped confirmation by TD: the onset free of H and n_S; the p_n = 0 clause; and, if route (B) is used, the numerator estimates for the restricted measure. Route (A) needs only the first two.
- **Provenance.** The unified theorem mixes an existing engine (T-11 `cor:A1`(a)) with the new remainder (`lem:ev`, Steps 3–5). The record's labels EXISTING/NEW must survive in the internal version, even if the paper shows one theorem.
- **Over-reading "no floor".** The theorem still needs a level of order n^{r−1/2} and negligible mass below it. The negative controls stay as they are: the usual unfloored priors (fixed or rescaled Gamma, beta-prime, half-Cauchy) have p_n far too large and fail on a bounded law (PROVED, `prop:C`(a),(b); `prop:neg`). The paper should not suggest that the unified theorem covers them.
- **The constant κ.** Still present and still not removable (D4). In the unified wording it is the lower edge of the window that the analysis uses, which is an easier sentence to write than "the user must truncate at κ n^{r−1/2}".

### 5.5 Recommendation

1. Adopt one main theorem in the form of §3.4: hypotheses (G0), (G1); the lower-tail mass displayed; H free.
2. Follow it with two corollaries in the main text: p_n = 0 (all of A/B) and −log(p_n)/n → ∞ (A/B ∩ (T)).
3. Prove it by route (A), with T-11 `cor:A1`(a) packaged as the Proposition "penalties above the level"; its proof and the hard-floor menu go to the appendix. Consider route (B) later.
4. Do not adopt Felipe's fallback (soft-floor theorem in the main text, hard-floor theorem in the appendix). It is not needed, and it would put the strongest guarantee and the only learned-σ result out of sight.
5. In the paper, state in the text after the theorem: with p_n > 0 the guarantee holds on A/B ∩ (T), not on A/B; at the median this cannot be removed for priors with mass near zero; noise without a first moment is covered only when p_n = 0.
6. Ask TD for a short confirmation pass on the restatement before WD uses it.
