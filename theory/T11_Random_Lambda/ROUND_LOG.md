# T-11 round log

Kept by the Theory head. Each round lists: the reviews (files under `rounds/R<n>/`), the judge's rulings (substantiated or nitpick, with a one-line reason each), and the advisers' fixes. No result is labelled solved until a round has zero substantiated claims.

## Team (spawned 2026-12-01)

| Role | Agent | Provider |
|---|---|---|
| Adviser 1 | Fable 5.2, effort max | Claude Personal (CP) |
| Adviser 2 | Astra 6.2 (gpt-6.2-astra), xhigh | Codex |
| Reviewer 1 | Fable 5.2, fresh instance per round | CP |
| Reviewer 2 | Gemini 4 Neon, fresh instance per round | Antigravity |
| Reviewer 3 | Astra 6.2, fresh instance per round | Codex |
| Judge | Fable 5.2, fresh instance per round | CP |

Adviser brief: `ADVISER_BRIEF.md`.

## Phase 1: independent drafts (started 2026-12-01)

- A1 (Fable): `drafts/A1_fable.tex`, in progress
- A2 (Astra): `drafts/A2_astra.tex`: DONE 2026-12-01 (15 pp, committed 52d922d). Claims: 1, 2, 3, 7b and 8 PROVED; 7 CONDITIONAL; 4, 5, 6 and 8b FALSE; 9 OPEN. All labels pre-review.

## Phase 2: joint write-up

Pending.

### Pre-review feasibility (2026-12-01)

Files: `drafts/A1_feasibility.md` (Fable, 15:21) and `drafts/A2_feasibility.md` (Astra, 15:11), plus Astra's messages relayed to HQ in updates 2–5. Both advisers say **PARTIAL**.

The head's comparison, as sent to HQ:

- **Agreed by both.**
  - The fixed Gamma(a0, b0) prior on λ fails over Theorem 1's class: it interpolates the data when the working σ is too small.
  - That prior caps λ near n^{r/(r+1)}.
  - A heavy tail or a floor on λ fixes the large-λ side.
  - Meng's story is partly true.
- **Floor versus no floor.** Fable's floor λ ≥ c₀n^{(2k+1)/2} gives robustness under A/B but encodes k. Astra's beta-prime prior is k-free but needs a noise condition. Under A/B alone, every prior with mass on small λ fails.
- **Padilla's exponent.** It is not reachable by the full posterior over the whole class, at any λ or prior: the spread is at least λ^{-1/(k+1)}, consistent with T07. What remains reachable is the Theorem 1 exponent over the class, plus adaptation on smoother subclasses.
- **σ conditions.** Related but not identical:
  - Fable: σf̲ ≥ c_k, with a floor.
  - Astra: a large fixed σ plus an exponential moment, with no floor; or correctly specified ALD with σ learned.
  - The merge must reconcile these, and confirm that T06's learned-σ counterexample is a misspecified law.
