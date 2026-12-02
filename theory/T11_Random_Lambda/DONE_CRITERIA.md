# T-11: when the job is done (Felipe, 2026-12-02)

Set by Felipe. T-11 is complete only when BOTH hold. Neither alone counts.

## 1. Fully vetted proof, end to end

- The council (3 blind reviewers + judge) clears the whole proof: every lemma, every assumption, every corollary the final theorem uses, not just the headline statement.
- "Cleared" = a full round with zero substantiated claims (stop rule in BRIEF.md §5).

## 2. A tuning-free algorithm the user can run

- **User inputs:** X, y, the quantile τ, and optionally the order k. Nothing else.
- **Everything else is a fixed default derived from the theorem:** the λ prior and its constants (e.g. P4's κ, v, β_n), the σ prior, and any floor. The defaults must satisfy the theorem's assumptions. No hand-tuning, no hidden knobs, no per-dataset choices.
- **Multiple runs** with exactly those defaults: several signals, noise laws, sample sizes, quantiles, and seeds. The runs must show it works.
- Felipe: **"If the idea is not executable in a tuning-free algorithm it does not count at all."** A clean proof whose prior needs the user to choose constants does not count.

## Consequence for every result

A result counts only if (a) it is proved and cleared by the council AND (b) its prior runs as the tuning-free algorithm above. If no single default setting works across the runs, requirement 2 fails; that is not left to the user to tune.

The sampler constraint still applies (θ via the proximal step; other blocks conjugate or samplable; no hand-tuned MH).
