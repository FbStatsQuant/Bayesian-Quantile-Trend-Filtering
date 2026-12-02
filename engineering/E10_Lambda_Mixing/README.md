# E-10 Spline-held ASIS move for λ

**Purpose.** Tests a spline-held ASIS move for λ in the individual and joint samplers, with side-by-side checks at n = 2000 (`STATUS.md:1`).

**Status.** unknown from the folder. Its `STATUS.md` lists done, half-done, queued and next items, with no status word. `STATUS.md:48` says the n = 5000 calibration "is running". HQ records "E-10 STOPPED" by Felipe on 11-25, before that calibration (`hq/OWNER_RULES.md` E11; `hq/STATUS_2026-12-02.md`, E-10). The two sources conflict. HQ's record is the one used here. The θ block does not mix at large λ, so the S and VS bands are not reportable (`STATUS.md:57–58`). The move was adopted in E-13a onward (`hq/STATUS_2026-12-02.md`, E-10).

**Key files.**
- `STATUS.md`: done, half-done, queued and next.
- `h2h_n2000/README.md`: the n = 2000 old-versus-new comparison.
- `e10_run.R`: the calibration chain driver.
- `e10_diag.R`: the exactness tests.
- `nots/`: four Slurm job files.
- No raw output files are tracked.

**Made by.** Newest commit `4fceea8` (2026-11-26). Oldest commit `d1f2e77` (2026-11-25). Owner: Engineering.

**Superseded by.** None stated in the folder. HQ says the move was carried into E-13a onward (`hq/STATUS_2026-12-02.md`, E-10).

**Notes.** The joint b0 = 1e-5 crash predates this work. It is filed as E-11 and not started (`STATUS.md:44`).
