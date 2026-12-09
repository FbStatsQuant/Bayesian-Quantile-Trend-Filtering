# W23 final files for splicing into `paper/sections/`

Felipe's order P14 (12-09): a JASA/JRSSB style rewrite of Sections 1–3. These files are the Stage 2 drafts with the task lead's fixes for Stage 3 findings F1–F4 applied. The Stage 3 verdict is PASS WITH FIXES, with no blocking findings; see `../FIDELITY_CHECK.md`.

The files below replace the same-named files in `paper/sections/`. All four changed relative to 855ccecc:

- `abstract.tex`: two sentences changed.
- `introduction.tex`
- `methodology.tex`
- `theory.tex`

No other `paper/` file is affected. `appendix_pmala.tex` and `appendix_theory.tex` are untouched.

**Scratch build.** It used these four files with HEAD `paper/` (5c2e0435, which includes W22's appendix). Result:

- 0 errors, 0 undefined references or citations, 0 multiply defined labels, 0 overfull boxes;
- 80 pages, against 81 for the baseline built the same way;
- Sections 1–5 start on pp. 3, 5, 12, 18 and 29.

Change log: `../drafts/CHANGES.md`. Style audit: `../STYLE_AUDIT.md`.
