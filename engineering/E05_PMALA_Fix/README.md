# E-05 Cheap P-MALA fix at b0 = n^-2

**Purpose.** Tests whether cheap fixes (the metric cap, the λ start) repair the paper's P-MALA at b0 = n^-2, on a copy of the sampler (`REPORT.md:3`).

**Status.** DONE, negative (`hq/STATUS_2026-12-02.md`, E-05). `REPORT.md:15` says none of the variants works. The fix moves to E-07 (`REPORT.md:37`).

**Key files.**
- `REPORT.md`: results, root cause and recommendation.
- `e05_pmala_fix.R`: the driver.
- `Individual_Sampler_PMALA_Augmented_E05copy.R`: a copy of the sampler, with only the metric cap configurable (`REPORT.md:3`).
- No raw output files are tracked.

**Made by.** Newest commit `62627b1` (2026-11-25). Oldest commit `1d40e99` (2026-11-22). Owner: Engineering.

**Superseded by.** None stated for the folder. E-07 carries the fix forward (`REPORT.md:37`).

**Notes.** The paper's reported results are not affected (`REPORT.md:35`). Do not recommend b0 proportional to n^-2 with the paper's P-MALA as it stands (`REPORT.md:47`).
