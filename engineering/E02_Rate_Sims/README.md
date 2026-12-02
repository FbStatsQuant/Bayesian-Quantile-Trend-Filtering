# E-02 Contraction-rate simulations

**Purpose.** Contraction-rate simulations for Theory (spread, bias and learned-λ laws), using the exact banded Gibbs sampler with fixed λ and σ (`REPORT.md:1`).

**Status.** DONE, theory evidence only, not in the paper (`hq/STATUS_2026-12-02.md`, E-02). `REPORT.md` is the final report. Two arms were cut for budget (`hq/STATUS_2026-12-02.md`, E-02). Raw outputs were meant to reach the PC through E-01, which is down (`REPORT.md:3`; `hq/STATUS_2026-12-02.md`).

**Key files.**
- `REPORT.md`: final results and tables.
- `free_check/FREE_CHECK.md`: where learned λ and σ sit.
- `e02_lib.R`: the frozen-(λ, σ) sampler and metrics.
- `run_grid.R`: the restartable grid runner.
- No raw output files are tracked.

**Made by.** Newest commit `62627b1` (2026-11-25). Oldest commit `1d40e99` (2026-11-22, the E-03 rename). Owner: Engineering.

**Superseded by.** None stated.
