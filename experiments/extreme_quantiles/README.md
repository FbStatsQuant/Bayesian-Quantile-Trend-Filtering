# Extreme quantiles (upper levels 0.90 to 0.99)

**Purpose.** The NOTS packages and tables for the extreme upper-level simulations: individual, joint, Onizuka and ADMM. It also holds a deployment issues log (`DEPLOYMENT_NOTES.md:1`).

**Status.** DONE for the 2026-10-07 campaign, which ran to "complete, processed" (`DEPLOYMENT_NOTES.md:9–13`). The E-15 rerun is NOT ADOPTED (`hq/STATUS_2026-12-02.md`, E-15; `engineering/E15_Extreme_Individual/`). The paper's individual rows stay the October campaign (`hq/STATUS_2026-12-02.md`).

**Key files.**
- `DEPLOYMENT_NOTES.md`: the issues log.
- `packages/`: 49 files in `Extreme_Individual`, `Extreme_Joint_Sampler`, `Extreme_Onizuka` and `Extreme_admm`. Each package's README names its jobs.
- `tables_20261008/`: 19 files.
- `tables_20261023/`: 5 files.
- `tables_4lev_20261023/`: 16 files.

**Made by.** First commit `82ea05e` (2026-11-22, path fix). Last commit `2ed6bae` (2026-11-22, E-03 move). Two commits. Owner: Engineering.

**Superseded by.** The 10k/3k joint run is superseded by the 30k/10k run (`DEPLOYMENT_NOTES.md:12–13`). The individual rows: none stated; the paper still uses the October campaign.

**Notes.** Individual runs saved ASIS off with target 0.55 (`DEPLOYMENT_NOTES.md:27–29`). The S joint at 30k is worse than at 10k at levels 0.96 to 0.98, and the interior λ had not settled (`DEPLOYMENT_NOTES.md:36–40`).
