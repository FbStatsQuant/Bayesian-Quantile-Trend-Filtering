# BQTF status board (living)

Kept by the HQ scribe. Last updated: 2026-12-02, after commit 800c91a. Every line is dated. The frozen analysis of 2026-12-02 is `hq/STATUS_2026-12-02.md`. Rules are in `hq/OWNER_RULES.md`. The index of `hq/` is `hq/README.md`.

## Live threads (PC), 2026-12-02

- HQ: `mcp:launch:dbc7af8673d9d8e6905ef9afb599f442a5c06d5297becfd5c4bf0e49b84fcd20`
- Theory: `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:0`
- Engineering: `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:1`
- Writing: `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:2`
- Lean: `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:3`
- Owls threads: all dead since 2026-12-02. Reviving one needs Felipe's OK (O8).
- Standing T-11 agent roster (Fable, Astra, Neon, Sol, unifier): `theory/T11_Random_Lambda/HANDOFF_STATE.md` §10.

## HQ, 2026-12-02

- Latest commits: `800c91a` (scribe: rulebook sweep, 2026-12-02); `cf40a26` (HQ Fable adviser F deep audit, 2026-12-02: no theorem broken); `b7923d7` (rule R0, same agents throughout, 2026-12-02).
- Rulebook: 13 items in `OWNER_RULES` §8 await HQ's confirm or drop (2026-12-02).
- Push state: by the local `origin/main` ref, only `800c91a` is unpushed (2026-12-02). That ref suggests `8e69a59` is already on origin. HQ to confirm.
- Uncommitted in `hq/OWNER_RULES.md`: an HQ edit adding a goals table (G1 and others), 2026-12-02. The scribe has not touched it.
- 2026-12-02 · HQ Astra audit (`hq/audit_2026-12-02/astra.md`, not yet committed): release verdict "hold the empirical headline and the SPod posterior claim until two checks pass". Two BLOCKERs: the interior competitor rows (Tables 1–2) have lost their data lineage; the SPod curves are a finite run with unresolved trend mixing (median R-hat 3.0–4.1). One MAJOR: the metric cap is active in the SPod fits. Engineering and Writing to answer in their own logs.

## Theory (T-11 and T01–T10), 2026-12-02

- 2026-12-02 · Latest commits: `bdcfdbb` (ROUND_LOG: HQ audit verified by the head), `c376197` (roster aligned with R0), `58f33b3` and `f5dada2` (ENG_THEORY_PLAN v3.2), `20136ae` (between-round protocol).
- Finalised WRITEUP (R0 fixes): RUNNING on the Fable adviser (roster, 2026-12-02).
- 2026-12-02 · Verdict so far: "partly true" (Meng's story). The headline is PRE-REVIEW. No clean round yet. See the round state below.
- T01–T10 are as in `hq/STATUS_2026-12-02.md` §8 (2026-12-02). Theorems 1 and 2 are audited and Lean-verified (2026-11-26).

## T-11 round state, 2026-12-02

- Base for R1: `theory/T11_Random_Lambda/rounds/R1/base/WRITEUP_82b7bb0.tex` (frozen, 82b7bb0, 75 pp). R0 (`7ba2b69`, 2026-12-01): 18 findings, all accepted, not yet in the source.
- R1 is a PRE-FIX round on the core subset. It cannot close the cycle (HQ, 2026-12-02). R2 is mandatory on the finalised text.
- R1 reviewers (roster, 2026-12-02): Astra DONE, 6 claims (`rounds/R1/review_astra.md`, untracked in the working tree). Fable (CT) and Neon RUNNING. Judge (the standing Fable): not yet created.
- HQ Fable adviser audit (`cf40a26`, 2026-12-02): AL and A2L re-derived, no break. 16 of 18 R0 findings real. N1–N9 and S1–S5 steered into the finalisation as scope and wording fixes, with no proof changes.
- Friday note to Meng (2026-12-02, HQ): labelled "pre-fix round"; "oracle-free" is not the headline; it states what the prior needs and what the guarantee assumes.
- Deadline: Thu 2026-12-03 evening CT (OWNER_RULES T9). The sheet (`THEOREM_SHEET_v2`) waits for the finalised WRITEUP.
- Sequencing (ENG_THEORY_PLAN v3, 2026-12-02): cap diagnostic first, then the sampler version is fixed, then the G/BP/DET pilot. P4 stays gated on R1 for AL/A2L. ARS draws count as samplable (HQ, 2026-12-02).

## Engineering, 2026-12-02

- Latest commits: `a16417d` (E-21 cap-fix derivation, 2026-12-02), `f6046e2` (E-21 code and pilot logs recovered from NOTS, 2026-12-02), `3e482a2` (E-21 folder, 2026-12-02), `d34a38b` and `2a11e15` (E-22 provenance; Growth path fix untested), `86e9292` (E-22 docs).
- NOTS is reachable, with R 4.5.2. Method tests passed at `882ec27` (ENG_THEORY_PLAN.md:157, 2026-12-02). No compute runs without Felipe's OK and a measured pilot cost (E2).
- Paper runs: E-14 ADOPTED (2026-11-25); E-18 ADOPTED with a0 = n (2026-11-26); E-15 NOT ADOPTED (2026-11-26); E-17 NOT ADOPTED (2026-11-26); E-19 FAIL, so the air prior stays air-only (2026-11-26); E-16 POSTPONED (2026-11-25); E-10 STOPPED (2026-11-25); E-07 Route B closed (2026-11-23).
- Code defaults: individual Gamma(1, 1e-3), joint Gamma(1, 1e-2) at `8d63187` (2026-11-26).
- Known issues (`hq/STATUS_2026-12-02.md` §B, 2026-12-02): warm-start ADMM never meets tolerance; λ mixing weak at n ≥ 1000; the paper mixes sampler versions; chains are not bit-reproducible across nodes.

## Writing, 2026-12-02

- Latest commits: `f8407f7` (§4.1 replication counts, 2026-12-02), `2099a74` (HQ rulings F1, F3, F4; main.pdf rebuilt, 2026-12-02), `33244f4` (source clean-up and number formats, 2026-12-02), `15c297f` (§3.4 and Appendix B wording, 2026-12-02), `d3ac619` (§4.3, 2026-12-02).
- Writing analysis (2026-12-02): the paper built clean at 53 pp. Recheck after `2099a74` and `33244f4`.
- INCONSISTENCIES log: 40 resolved, 6 accepted, 9 open, 1 pending (2026-12-02).
- Public-repo proposal `writing/W08_Repo/PROPOSAL.md` (2026-11-26): proposal only. The owner's open items are listed in OWNER_RULES §8.

## Lean, 2026-12-02

- Latest commit: `6f66f73` (docs refresh on the PC, 2026-12-02).
- Theorems 1 and 2 (`main_theorem`, `main_theorem_scale`, `joint_theorem`, `joint_theorem_scale`) were proved on Owls at `f64025a` (2026-11-26). Axioms: propext, Classical.choice, Quot.sound.
- Not reproducible now: Owls is down and the PC has no toolchain (2026-12-02).
- The working tree has an uncommitted change to `lean/BQTF/Spec.lean` that is not the scribe's (2026-12-02). Lean to resolve.
- Non-vacuity is not machine-checked (2026-12-02). T-11 is not formalised; Lean scope for it opens only after its statements freeze (L2).

## Open decisions, 2026-12-02

1. **Felipe (direction):** T-11 prior choice, options (a)–(d). P4 stays gated (ROUND_LOG, HQ rulings, 2026-12-02).
2. **HQ:** confirm or drop the 13 items in OWNER_RULES §8 (scribe, 2026-12-02).
3. **HQ:** confirm `8e69a59` is pushed, or push, hold or revert it (Writing, 2026-12-02).
4. **HQ and Felipe:** the E-21 pilot launch needs HQ's go, Felipe's OK and a measured pilot cost (`engineering/E21_Hier_Lambda/README.md`, 2026-12-02).
5. **HQ:** E-01 pipeline, rebuild on the PC or keep it down (Engineering analysis, 2026-12-02).
6. **HQ and Felipe:** one reproducible Lean rebuild, about 7 GB on the PC and under an hour, needs approval (Lean analysis, 2026-12-02).
7. **Felipe:** title, keywords and table of contents (`writing/W04_Paper/INCONSISTENCIES.md:102`, 2026-12-02).
8. **Felipe:** E-16 b0 decision at n = 2000, postponed on 2026-11-25.
9. **Felipe:** re-run the paper's tables under the new λ default (E-07 item V9, 2026-11-23).
10. **Felipe:** public repo: history rewrite, `literature/Large Prior.pdf`, SPod terms, oversized files, author e-mails (2026-11-26).

## Lost with Owls (2026-12-02)

- 2026-12-02 · E-01 pipeline, receipt ledger, the 21:00 watchdog, the PC puller, and `ops/Rlib` (with clarabel). Owls-only; not in git.
- 2026-12-02 · Owls `runs/` copies of E-08, E-13b, E-14, E-15, E-17, E-18, E-19, E-20, and the λ-mixing pilot draws. NOTS originals exist for E-14, E-15, E-18 and E-19 (sealed). E-08 and the λ-mixing pilot have no other copy found.
- E-21: the code snapshot `73dd7d4` and the pilot logs were recovered from NOTS (`f6046e2`, 2026-12-02). They are not reviewed and not rerun.
- 2026-12-02 · Owls commits `7658d08`, `15c510d` and `73dd7d4` (branch `e21-hier-lambda`) are not on origin. Reconcile them only if Owls returns (O8).
- The E-12 archives: sealed on NOTS, pull to the PC not confirmed (2026-12-02).
- Lean's build from Owls (`f64025a`): no toolchain on the PC (2026-12-02).
