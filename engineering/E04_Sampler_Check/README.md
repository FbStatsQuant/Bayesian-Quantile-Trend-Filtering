# E-04 Sampler check

**Purpose.** Checks whether the banded Gibbs sampler (used for E-02) and the paper's P-MALA are structurally sound (`REPORT.md`).

**Status.** DONE (`hq/STATUS_2026-12-02.md`, E-04). `REPORT.md:9` says the paper's reported results stand. The clamps in the banded Gibbs move E-02 results by at most 2% (`REPORT.md:21`).

**Key files.**
- `REPORT.md`: verdicts and the agreement table.
- `REVIEW_ASTRA.md`: independent review. Its line 1 says the latent clamps break exactness.
- `CHANGES.md`: one line per changed file. The paper's sampler is untouched (`:3`).
- `e04_checks.R`, `e04_A2.R`, `e04_A3.R`: the checks.
- No raw output files are tracked.

**Made by.** Newest commit `62627b1` (2026-11-25). Oldest commit `1d40e99` (2026-11-22). Owner: Engineering.

**Superseded by.** None stated.

**Notes.** P-MALA mixes poorly at large λ, but the paper's numbers are not affected (`REPORT.md:46`).
