# E-03 Repository organisation

**Purpose.** The repository-reorganisation proposal, a read-only inventory of the tree, and the migration runbook (`PROPOSAL.md`, `INVENTORY.md`, `migration/`).

**Status.** DONE (`hq/STATUS_2026-12-02.md`, E-03). The runbook's `migration/CHECKLIST.md:1` still says "PREPARED, NOT APPLIED", but the migration commits are in git. The history rewrite (`migration/05_history_rewrite.sh:3`) is not applied. Its approval is recorded as E8 in `hq/OWNER_RULES.md`, and it is still open for Felipe at submission time (OWNER_RULES §8 item 1).

**Key files.**
- `PROPOSAL.md`: the target tree and the decisions. Its D4 (licence and CITATION) is Felipe's call.
- `INVENTORY.md`: the read-only inventory.
- `NOTS_EXERCISE_PATTERN.md`: a NOTS batch pattern kept for the record.
- `migration/CHECKLIST.md`: the runbook.
- `migration/01_moves.sh`, `migration/01b_heavy_rm.sh`, `migration/04_smoke.sh`, `migration/05_history_rewrite.sh`: the migration scripts. The history rewrite is prepared, not applied.
- `migration/02_path_fixes.md`, `migration/03_new_files/`, `migration/strip_blobs.txt`: path fixes and generated files.
- No raw output files are tracked.

**Made by.** Newest commit `23ca11e` (2026-11-25). Oldest commit `1d40e99` (2026-11-22), a rename that also adds 68 files. The rename-only commits `2ed6bae`, `6aaf5ac`, `380bf08` and `7beb5d2` moved folders. Owner: Engineering.

**Superseded by.** None stated. The heavy-file removals it planned were replaced by the public build (`engineering/H_RW/`, `hq/STATUS_2026-12-02.md`, E-03).

**Notes.** `PROPOSAL.md:3` says nothing has moved yet. That predates the migration commits.
