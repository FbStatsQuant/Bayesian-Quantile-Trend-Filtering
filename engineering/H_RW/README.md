# H-RW Public build

**Purpose.** The plan and scripts for a public repository, built from a pinned private commit, with the privacy scrubs and removals it needs (`PLAN.md`).

**Status.** unknown from the folder. It carries no status word. `hq/STATUS_2026-12-02.md` lists "Rehearse the H-RW public build before submission" as open. The repository stays private until submission (`PLAN.md:3`; `hq/OWNER_RULES.md` W5).

**Key files.**
- `PLAN.md`: the build plan, with the privacy and history rules.
- `H3_PLAN.md`: retention of 33 Munich RDS draws.
- `SPOD_DATA.md`: the SPod CSV preparation and its SHA-256 values.
- `build.sh`, `public_build.py`: the build and its verification.
- `replace-text.txt`, `remove-paths.txt`: the scrub and removal rules.
- `BLOB_INVENTORY.tsv`, `EXEMPTIONS.tsv`, `LOGIN_REMAINING.tsv`: inventories of private records (`PLAN.md:17`).
- `audit.py`, `pre-commit`: an audit script and a pre-commit draft that is not enabled.

**Made by.** Newest commit `86e9292` (2026-12-02). Oldest commit `6db3469` (2026-11-26). Owner: Engineering.

**Superseded by.** None stated. H3 retired the heavy-file removals planned under E-03 in favour of this build (`hq/STATUS_2026-12-02.md`, E-03).

**Notes.** The build has not been rehearsed since its last rule changes (`hq/STATUS_2026-12-02.md`). The SPod CSV appears only in the public build (`hq/STATUS_2026-12-02.md`).
