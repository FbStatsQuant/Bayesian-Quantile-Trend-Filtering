# T35: a piecewise κ rule against the conditions of Theorems 1 and 2 (read-only check, 12-11)

## Question
Under OWNER_RULES P16, amended in 110529be, the floor constant is κ = 1e-3 for n ≤ 2000 and κ = 1e-4 for larger n. Does such a rule satisfy the conditions of the paper's Theorems 1 and 2? Checked against `paper/sections/theory.tex` at a8062cca (l.52–64) and `pf:prop:exprior` (`appendix_theory.tex` l.849–855).

## Answer: yes, with a caveat on the reason given
Write κ_n for the floor constant the rule uses at sample size n, and put κ_min = inf_n κ_n. For the P16 rule, κ_min = 1e-4. The conditions hold **with κ = κ_min**, for three reasons:

- **Support condition, at every n > k+1.** This one is not asymptotic. The prior at n is the truncated Gamma on [κ_n n^{(2k+1)/2}, ∞), and κ_n ≥ κ_min. So G_n((0, κ_min n^{(2k+1)/2})) = 0 at every n.
- **(Λ0).** It holds at every n, because each G_n is a truncated Gamma that does not depend on the data.
- **(Λ1).** It needs only n ≥ n₁. Take n₁ above the switch point, so that from there on the prior is the single truncated Gamma with κ = κ_min. Then `pf:prop:exprior` (with that κ and any κ′ > κ_min) gives (Λ1) with B₁ = 1.

Theorem 2 uses the same G_n at every level, so the same argument applies to it.

## The caveat
The quoted reason, "they are asymptotic and need only a fixed κ for all large n", is imprecise in two ways:
- The support condition is imposed at **every** n, not just for large n. It holds here only because the rule's floor never falls below κ_min n^{(2k+1)/2}.
- The theorems' constants M and C are those at κ = κ_min (here 1e-4), and n₀ also depends on the switch point, through n₁.

The statement also reuses κ′ for the second floor constant, which clashes with the κ′ of (Λ1).

## Wording the paper may safely use
> A rule that takes κ = 10^{-3} for n ≤ 2000 and κ = 10^{-4} for larger n satisfies the conditions of Theorems 1 and 2 with κ = 10^{-4}: the floor is never below 10^{-4} n^{(2k+1)/2}, so the support condition holds at every n, and beyond n = 2000 the prior is the truncated Gamma prior with κ = 10^{-4}, which satisfies (Λ1) by Proposition~\ref{pf:prop:exprior}.

General form:
> Any rule whose floor constant is bounded below by some κ > 0 and is constant from some sample size on satisfies the conditions with that lower bound as κ.
