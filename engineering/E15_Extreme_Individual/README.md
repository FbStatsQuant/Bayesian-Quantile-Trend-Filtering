# E-15 Extreme individual rerun at a common b0 = 1e-3

**Purpose.** An individual-sampler rerun of the extreme upper quantiles (0.90 to 0.99) at a common b0 = 1e-3, with provenance checks for the paper's rows (`RUN.md`).

**Status.** NOT ADOPTED. Felipe kept the current b0 on 11-26 (`hq/OWNER_RULES.md` E13; `hq/STATUS_2026-12-02.md`, E-15). The paper's extreme individual rows stay the October campaign (`experiments/extreme_quantiles/`).

**Key files.**
- `RUN.md`: the run specification (3,600 fits, seeds 1 to 100).
- `e15_run.R`: the task runner.
- `e15_tables.R`: the table builder.
- `PROVENANCE.md`: the sources of the published values (84 entries match the TeX).
- `WRITING_NOTES.md`: the paper edits drafted for b0 = 1e-3. Not adopted.
- `out/`: the tables.

**Made by.** Newest commit `ef57afe` (2026-11-25). Oldest commit `9215656` (2026-11-25). Owner: Engineering.

**Superseded by.** None stated. The paper's extreme individual rows stay the October campaign.

**Notes.** `WRITING_NOTES.md:3` describes the b0 = 1e-3 update as if it were in use; it was not adopted. The Owls copies are lost, but the NOTS originals are sealed (`hq/STATUS_2026-12-02.md`).
