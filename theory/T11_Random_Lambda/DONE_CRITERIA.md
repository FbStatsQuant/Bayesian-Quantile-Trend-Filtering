# T-11: when the job is done (Felipe, 2026-12-02)

Set by Felipe. T-11 is complete only when BOTH hold. Neither alone counts.

## 1. Fully vetted proof, end to end

- The council (3 blind reviewers + judge) clears the whole proof: every lemma, every assumption, every corollary the final theorem uses, not just the headline statement.
- "Cleared" = a full round with zero substantiated claims (stop rule in BRIEF.md §5).

- **Verification of the shipped prior is part of the proof** (Felipe, 12-02; Large Prior template: assumptions → choice → verification → theorem). The theorem assumes conditions on the λ prior (and on the σ prior). There must be a proposition, with a full proof, showing that the exact prior in the algorithm, at its shipped constants, satisfies every one of those conditions. The council reviews that proposition like any other lemma. Checking only "a member of the family" or "for suitable constants" does not count.

## 2. A tuning-free algorithm the user can run

- **User inputs:** X, y, the quantile τ, and optionally the order k. Nothing else.
- **Everything else is a fixed default derived from the theorem:** the λ prior and its constants (e.g. P4's κ, v, β_n), the σ prior, and any floor. The defaults must satisfy the theorem's assumptions. No hand-tuning, no hidden knobs, no per-dataset choices.
- **Tuning-free = every parameter is pre-chosen** (Felipe, 12-02). That covers all prior hyperparameters (the λ prior and its constants, the σ prior IG(a, b), any floor or truncation) and all sampler settings (iterations, burn-in, thinning, initialisation, step sizes and their adaptation rule, ASIS and null-space switches). Each one is fixed in the code with its value written down and justified, either by the theorem or by the multi-run validation. Nothing is left for the user to set.
- **The user thinks about nothing** (Felipe, 12-02). k has a default, so the user may omit it. Any scaling or centring of X and y happens inside the function. Convergence is checked automatically: if a run fails the check, the function extends or reruns it itself, or else returns a plain warning. The output is ready to use (fitted quantile curve, credible bands, posterior draws), and the user never has to interpret diagnostics or make a choice.
- **Allowed relaxation, implementation only** (Felipe, 12-02). The theorem stays stated for a data-free prior (L1). The code may still rescale y internally by a fixed data-based rule, so that the σ prior IG(a, b) does not depend on the units of y. This is allowed only if (i) the theorem for the data-free prior is proven and cleared, and (ii) the multi-run validation shows the sampler works with the rescaling. The write-up states it plainly as an implementation step that the theorem does not cover.
- **Multiple runs** with exactly those defaults: several signals, noise laws, sample sizes, quantiles, and seeds. The runs must show it works.
- Felipe: **"If the idea is not executable in a tuning-free algorithm it does not count at all."** A clean proof whose prior needs the user to choose constants does not count.

## Consequence for every result

A result counts only if (a) it is proved and cleared by the council AND (b) its prior runs as the tuning-free algorithm above. If no single default setting works across the runs, requirement 2 fails; that is not left to the user to tune.

The sampler constraint still applies (θ via the proximal step; other blocks conjugate or samplable; no hand-tuned MH).
