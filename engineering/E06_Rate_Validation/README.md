# E-06 Rate validation

**Purpose.** A rate-validation grid for the theorem showcase: the contraction of the posterior radius in n, with exact Gibbs and fixed λ and σ (`DESIGN.md`).

**Status.** unknown. The folder carries no status word. `hq/STATUS_2026-12-02.md` (E-06) says the section is "NOT in the paper (no section inputs it)".

**Key files.**
- `DESIGN.md`: the design, the gates and the predictions.
- `e06_run.R`: the grid runner (main, supp and smoke modes).
- `e06_analyze.R`, `e06_calibrate.R`, `e06_lib.R`: analysis, calibration and library.
- `paper_section.tex`: a section stub.
- `paper_notes.md`: HQ decisions on the main-text radius.
- `tables/`, `figs/`: outputs.

**Made by.** Newest commit `62627b1` (2026-11-25). Oldest commit `83c3847` (2026-11-22). Owner: Engineering.

**Superseded by.** None stated.

**Notes.** The t3, t2 and Cauchy cases rest on Theorem A, which is pending L10, so they are conjectures (`DESIGN.md:52`). `paper/` is not edited (`DESIGN.md:61`).
