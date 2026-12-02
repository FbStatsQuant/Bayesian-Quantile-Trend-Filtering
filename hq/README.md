# hq/: index and authority

This folder is HQ's: the rulebook, the status board, the 2026-12-02 analyses, and HQ's audits. The HQ scribe (Haiku 5.5) keeps the indexes and the status board current. It does not change maths, paper text, code or data, and it does not move or delete files without HQ's OK. Paths below are repo-relative.

## Which file is authoritative for what

When two files disagree, this order decides:

1. **Rules and owner decisions:** `OWNER_RULES.md`. It wins over any older document. A conflict found elsewhere goes to HQ.
2. **Current state:** `STATUS.md`. It is a summary, dated per line. For detail, follow its pointers to the department's own files.
3. **The 2026-12-02 analyses:** `STATUS_2026-12-02.md`. It is a frozen snapshot of what HQ and each department said on that day. It is not the current state. Its live-thread ids are the 2026-12-02 ids; the Owls ids in it are dead.
4. **HQ audits:** `audit_2026-12-02/`. Each file is one independent audit for HQ, dated 2026-12-02. Its findings stand as audit findings; the departments answer them in their own logs.

## Files in this folder

| File | Authoritative for | Status |
|---|---|---|
| `README.md` | This index and the authority order | Living (scribe) |
| `OWNER_RULES.md` | Every owner rule and owner decision, with its date and source; the open items to confirm (§8) | Living (HQ owns; scribe keeps it current) |
| `STATUS.md` | Live threads, each department's current work and latest commits, the T-11 round state, open decisions, what was lost with Owls | Living (scribe) |
| `STATUS_2026-12-02.md` | The 2026-12-02 HQ synthesis and the four department analyses, copied verbatim | Frozen snapshot. Do not edit |
| `audit_2026-12-02/fable.md` | HQ's Fable adviser audit of 2026-12-02: no theorem broken; N1–N9 framing findings; S1–S5 sheet findings | Committed in `cf40a26`. Do not edit |
| `audit_2026-12-02/astra.md` | HQ's Astra audit of 2026-12-02 of the empirical claims: release verdict "hold the empirical headline and the SPod posterior claim until two checks pass" | Pending. The Astra audit is still being written (committed in `fb0d4ac`; the verdict may change). Do not edit; HQ to finalise |
| `REPO_MAP.md` | Where everything is: every top-level folder and every task folder, with status, owner and key files; §9 is the README queue | Living (Sonnet organiser, O13; the scribe writes the README queue items on HQ's instruction) |
| `REORG_MOVE_MAP.md` | The proposed moves of the repository reorganisation (O13). Status: PROPOSED, nothing executed; moves need HQ's approval | Proposed (Sonnet organiser). Not authoritative for where files are now; `REPO_MAP.md` is |

## Where the other authorities are (outside hq/)

| Topic | Authoritative file | Owner |
|---|---|---|
| Working rules (commits, paths, size, task IDs) | `engineering/README.md` | Engineering |
| T-11 round log and HQ rulings on each round | `theory/T11_Random_Lambda/ROUND_LOG.md` (superseded by `OWNER_RULES.md` where they differ) | Theory |
| T-11 handoff, roster and thread ids | `theory/T11_Random_Lambda/HANDOFF_STATE.md` | Theory |
| Engineering–Theory plan for E-21 | `theory/T11_Random_Lambda/ENG_THEORY_PLAN.md` | Theory and Engineering |
| Theorem statements in the paper and their status | `theory/THEOREM_INDEX.md` | Theory |
| Lean statements and their audits | `lean/BQTF/Spec.lean` (statements); `lean/notes/PAPER_CORRECTIONS.md` (paper changes forced by Lean) | Lean |
| The paper | `paper/` (edited only by Writing, on HQ's instruction) | Writing |
| Writing task records and index | `writing/README.md` | Writing |
| Engineering task records | `engineering/` folder READMEs | Engineering |

## Rules for this folder

- Only HQ pushes. Commit locally with explicit paths.
- No absolute paths in any file here.
- `STATUS_2026-12-02.md` and the audit files are not edited. A later state goes into `STATUS.md`.
- A rule enters `OWNER_RULES.md` the same day it is set, with its date and a repo-relative source.
