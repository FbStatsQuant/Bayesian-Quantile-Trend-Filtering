# Growth application (Fifth Dutch Growth Study)

**Purpose.** Height centiles from the Fifth Dutch Growth Study: the joint non-crossing P-MALA fit (k = 2) for boys and girls, with its checks and plots (`applications/README.md:7`).

**Status.** unknown. The folder has no status word. `applications/README.md:7` says it feeds the paper's `data_application.tex`.

**Key files.**
- `Growth_Joint_PMALA_k2.R`: the k = 2 joint sampler. It is a copy of the `method/joint` file (line 2), so check `method/joint` before editing it.
- `Growth_Joint_checks.R`: checks G1 to G6 on the sampler.
- `Growth_plots_k2.R`: one centile figure per sex.
- `data/fdgs.csv`, `data/README.txt`: the source data, 10,030 rows (`README.txt:1–2`).
- `Others/`: sampler inputs, slot counts and LMS reference centiles (5 CSV files).
- `results_joint_k2/`: the boys and girls fits (summaries, logs, diagnostics and traces), and `figures/` (4 files).

**Made by.** Newest commit `2a11e15` (2026-12-02, E-22). Oldest commit `6aaf5ac` (2026-11-22, a rename from `Data Applications/`). Owner: Engineering.

**Superseded by.** None stated.

**Notes.** The E-22 commit says the path fix is "untested". The sampler keeps a Windows compiler fallback (`applications/README.md:17`).
