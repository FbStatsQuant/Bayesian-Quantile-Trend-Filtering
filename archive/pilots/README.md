# Pilots (archived)

**Purpose.** Small pilot runs at n = 500 and seed 1: the default prior, the individual PMALA, the joint sampler and the λ-mixing comparison. No paper table or figure uses them (`experiments/README.md:34`; `archive/README.md:12`).

**Status.** ARCHIVED. This is the former `experiments/pilots/` folder, moved on 2026-12-02 by the organiser's move (`60477b1`) and kept as records (`archive/README.md:12`).

**Key files.** 63 files in four sub-folders.
- `default_prior_VS_normal_t075/`: 7 files. `run.R` and `run.log` are the run; the traces and posteriors are its output.
- `individual_results_pmala_aug/`: 3 files, the individual PMALA pilot.
- `joint_results_joint/`: 24 files, the joint pilot at several levels and b0 values, with crossing counts.
- `lambda_mixing/`: 29 files. `README.md` has the variant table; `asis_general.R`, `run_variant.R` and `lane.sh` are the code.

**Made by.** The move is `60477b1` (2026-12-02). The earlier history is under `experiments/pilots/`, oldest `2ed6bae` (2026-11-22); seven commits in all. Owner: Engineering.

**Superseded by.** None stated.

**Notes.** The per-chain λ draws and the `owls_run` wrapper were on Owls, which has been down since 2026-12-02 (`lambda_mixing/README.md:20`; `hq/STATUS_2026-12-02.md`). `lane.sh` has a staged mode change (644 to 755) that is not yet committed.
