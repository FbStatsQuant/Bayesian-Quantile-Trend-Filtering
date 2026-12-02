# Air simulation (n = 500)

**Purpose.** An air-quality-like simulation at n = 500 (Brantley, Guinness and Chi 2020, §4.2). It holds the R drivers and the Onizuka–Laplace add-on run (`drivers/individual_air_sim.R:2`).

**Status.** unknown for the folder as a whole. The add-on run finished: its `task_status.csv` shows 300 of 300 valid tasks (`onizuka_laplace_20261023/attempt_20261023T171713_511660/`). `BUILD_REPORT.md:5` says "Production NOT submitted", which predates that run. The paper's Table 6 comes from E-18, not from this folder (`hq/STATUS_2026-12-02.md`, E-18). `experiments/README.md` indexes `tab:air_n500` here, which conflicts with that. Raw outputs are on NOTS scratch (`BUILD_REPORT.md:3`).

**Key files.**
- `drivers/individual_air_sim.R`: the individual-sampler simulation driver.
- `drivers/admm_air_sim.R`: the ADMM fitting driver.
- `onizuka_laplace_20261023/BUILD_REPORT.md`: the build and validation record.
- `onizuka_laplace_20261023/attempt_20261023T171713_511660/`: `summary.csv`, `per_task_metrics.csv`, and `tables/`.
- `onizuka_laplace_20261023/package_stage/`: five files, the worker and its configuration.
- `onizuka_laplace_20261023/oct8_partial/`: one file from an earlier partial attempt.

**Made by.** First commit `4fceea8` (2026-11-26, W-08 F12). Last commit `2ed6bae` (2026-11-22, E-03 move). Four commits. Owner: Engineering.

**Superseded by.** Table 6 comes from E-18 (`hq/STATUS_2026-12-02.md`, E-18).

**Notes.** The E-18 CSVs are not in this folder.
