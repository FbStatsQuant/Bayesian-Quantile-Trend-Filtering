# Paper sections

**Purpose.** The LaTeX source of the manuscript's main sections and appendices. The manuscript is built from `paper/main.tex` (`paper/README.md:3`).

**Status.** ACTIVE. Only Writing edits the paper, and only on HQ's instruction (OWNER_RULES W1). The last rebuild is recorded in `2099a74` (2026-12-02, "main.pdf rebuilt").

**Key files.** 15 tracked.
- `abstract.tex`, `introduction.tex`, `methodology.tex`, `theory.tex`, `discussion.tex`: the main text.
- `numerical.tex`: the umbrella section that inputs `simulations.tex` (line 4).
- `simulations.tex`, `scalability.tex`, `air_simulation.tex`, `data_application.tex`: the numerical sections.
- `appendix_assumptions.tex`, `appendix_data_application_plots.tex`, `appendix_pmala.tex`, `appendix_simulations.tex`, `appendix_theory.tex`: the appendices.

**Made by.** Newest commit `f8407f7` (2026-12-02, §4.1 replication counts). Oldest commit `cf8df62` (2026-11-22, the rename). Owner: Writing.

**Superseded by.** None stated.

**Notes.** Wording changes follow HQ rulings: `15c297f` (§3.4 and Appendix B) and `2099a74`. `data_application.tex:1` has `% !TeX root = ../main.tex`. `references.bib` is outside this folder (`paper/README.md:28`).
