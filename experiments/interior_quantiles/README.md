# Interior quantiles (levels 0.05 to 0.95)

**Purpose.** NOTS packages for the interior-level simulations: the individual VS and S campaign with its competitor rows, and the earlier joint package with its reference table (`experiments/README.md:28–29`).

**Status.** SUPERSEDED in part. The paper's PMALA rows now come from E-14 (`experiments/README.md:11`; `hq/STATUS_2026-12-02.md`, E-14). `joint_nots` is described only as "earlier" (`experiments/README.md:29`). The E-14 rerun lives in `engineering/E14_Inner_Rerun/`, not here.

**Key files.**
- `individual_nots_20261003/`: the individual campaign. Its `README.md`, a `deployment/` folder (79 files), the sub-packages `S_b00005`, `S_b0001` and `VS_b0001`, and `paper_reference/` (TeX tables). About 167 tracked files in all.
- `joint_nots/`: `README.md`, `paper_reference/interior_tables_long.csv`, `provenance.txt`. About 21 tracked files in all.

**Made by.** First commit `8084f34` (2026-11-26, restores the sealed CRLF bytes). Last commit `2ed6bae` (2026-11-22, E-03 move). Three commits. Owner: Engineering.

**Superseded by.** The E-14 rerun in `engineering/E14_Inner_Rerun/` (`experiments/README.md:11`).

**Notes.** The individual campaign ran 15k and 3k sweeps, while the unchanged source and paper snapshots keep 30k and 10k (`individual_nots_20261003/README.md:38–40`). The Owls copies of E-14 are lost. The NOTS originals are sealed (`hq/STATUS_2026-12-02.md`).
