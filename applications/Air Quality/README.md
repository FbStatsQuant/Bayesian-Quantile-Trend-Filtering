# Air Quality (SPod fenceline sensor S08)

**Purpose.** The raw SPod fenceline sensor CSVs (S08) for 15 to 21 June 2018, with a provenance and checksum file.

**Status.** SUPERSEDED, for the data reading only. `applications/README.md:16` says "Superseded 2026-11-26 by E-18". E-18 still reads the 15 June file (`DATA.md:3`).

**Key files.**
- `DATA.md`: provenance, the SHA-256 table, and an update on the public build. Its provenance fields are still TODO (`DATA.md:7–9`).
- `S08_2018-06-15.csv`: the only file E-18 reads.
- `S08_2018-06-16.csv` to `S08_2018-06-21.csv`: six files that no script reads.

**Made by.** Newest commit `86e9292` (2026-12-02, E-22 doc refresh). Oldest commit `6aaf5ac` (2026-11-22, a rename). Owner: Engineering.

**Superseded by.** `engineering/E18_Air_Refit/e18_prepare_spod.R` (`applications/README.md:16`).

**Notes.** The planned E-03 removal was never applied. The files stay tracked, and the public build drops them (`DATA.md:5`). The public repository carries the SPod CSV only in the public build (`hq/STATUS_2026-12-02.md`). OWNER_RULES §8 item 3 is open for Felipe at submission time.
