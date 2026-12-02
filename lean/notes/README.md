# Lean notes

**Purpose.** Working notes for the Lean formalisation: the register of paper corrections found by Lean, the provers' logs and questions, and the module reviews and audits.

**Status.** ACTIVE, by use: the Lean head keeps `PAPER_CORRECTIONS.md` under the owner's policy of 2026-11-25 (`PAPER_CORRECTIONS.md:1–7`). Its newest commit is a docs refresh, `6f66f73` (2026-12-02). Both theorems were proved on 2026-11-26 (`lean/PLAN.md:5`).

**Key files.** 55 tracked.
- `PAPER_CORRECTIONS.md`: the register of paper changes found by Lean. Its status values are at lines 23 to 27.
- `reviews/FINAL_AUDIT_astra.md`: the final Astra audit (CLEAN at `5c3d923`).
- `audits/`: `spec_thm1_astra_r1.md`, `spec_thm1_rulings_r1.md`.
- `logs/`: 22 files, the per-prover progress and questions.
- `reviews/`: 30 dated module reviews, 2026-11-25 and 2026-11-26.

**Made by.** Newest commit `6f66f73` (2026-12-02). Oldest commit `3180202` (2026-11-25, the Theorem 1 statement passes audit). Owner: Lean.

**Superseded by.** None stated.

**Notes.** Entries can reach the paper before their Lean module is final (`PAPER_CORRECTIONS.md:18`). The finalisation rules are at lines 9 to 15. No build can be reproduced now: Owls is down and the PC has no toolchain (`lean/README.md:21`).
