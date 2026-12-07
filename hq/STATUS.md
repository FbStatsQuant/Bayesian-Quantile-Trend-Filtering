# BQTF status board (living)

Kept by the HQ scribe. Last updated: 2026-12-07 (14:13 CT), after commit `ec8edf8` (HQ scribe refresh; push is HQ's). Every line is dated and cites a commit or a file. The sections dated 2026-12-02 below are **SUPERSEDED by the 12-07 sections** and kept as history. The frozen analysis of 2026-12-02 is `hq/STATUS_2026-12-02.md`. Rules are in `hq/OWNER_RULES.md`; HQ's owner-level calls while Felipe is away are in `hq/P9_DECISIONS.md` (D1–D18). The index of `hq/` is `hq/README.md`.

## Delegations in force, 2026-12-07

- 12-06 · **P9** (`5c319c6`, `hq/OWNER_RULES.md:127`): HQ is in charge of the final paper and the E30 joint-sampler build, with two standing advisers (Fable 5.2 on CP, Astra). Still escalated to Felipe: owner rules, type-2 gaps, the §8 publication items, theorem-statement changes outside the Theory protocol, the choice of prior, NOTS deletions.
- 12-06 · **P10** (`b85a347`, `c80f06a`; `hq/OWNER_RULES.md:128`): HQ manages the Lean proof of Theorem 1 (random λ), on the PC; Fable for the statement audit only; Astra reviews at the end.
- 12-07 · **P10b** (`78a2d78`; `hq/OWNER_RULES.md:129`): P10 extends to the Lean proof of Theorem 2; every Claude agent on claude-personal.
- 12-06 · HQ decisions D1–D18 are logged in `hq/P9_DECISIONS.md` (`11eec34` … `a1bb478`), for Felipe's review on his return.

## Paper, 2026-12-07

- 12-06 · State: **text-final, numerics pending** (D8, `hq/P9_DECISIONS.md`; `writing/W20_Polish/FINAL_DELIVERY.md`). The prior is provisional (P2) until the selection RESULT.md; nothing is submitted before the reruns.
- 12-06 · Theorem 1: single level, **random λ** under (Λ0), (Λ1) and the support condition (W17 `1fef7e3`, `64e4368`; `FINAL_DELIVERY.md`).
- 12-06 · Theorem 2: **joint and non-crossing**, independent λ_j, J ≥ 2 (W18 `807dcb0` … `2af5bc8`, from T32 `cffe127`; `FINAL_DELIVERY.md`).
- 12-06 · T33 proof review: both theorems stand, 0 errors, 0 gaps; FIX-1, 4, 5, 6 applied (`6c37b59`; D15). Felipe dropped FIX-3: no asymptotic caveats in the paper (D16, `a502b8a`).
- 12-06 · The numerical part opens with a note that its results come from earlier versions of the sampler (D10; `FINAL_DELIVERY.md`).
- 12-07 · Length: **78 pp** (`paper/main.log` of the 12-07 build; `FINAL_DELIVERY.md` recorded 77 pp at `85acf79` on 12-06).
- 12-07 · WD commits since the delivery note: `38420c9` (C.5 line-draw directions, E32 H-2), `ded6dea`, `7b85e8f`, `dac1c08` (safeguard (iii) ridge as coded, individual and E30 joint), `e7a8725` (safeguards (iv)–(v) and the joint checks in App. C.5 restored: a comment line from `ded6dea` had swallowed them). MISMATCH_LIST sections I–K updated (`85acf79`, `4642bb0`, `9739a0b`).
- 12-06 · W21: the joint text matches the E30 code; target unchanged (`4642bb0`; D18).
- 12-06 · Still open for HQ after E30 validation (`FINAL_DELIVERY.md`, "Still open"): confirm the joint proposal details, add the joint exactness tests to C.8, remove MISMATCH F row 1. After the selection and reruns: numerical sections and tables, the "earlier version" notes, Figs 5–6, Table 9's Timings Version cell, MISMATCH_LIST A–I.

## Lean, 2026-12-07

- 12-06 · **Theorem 1 with a random penalty** proved as `RandLam.rand_main_theorem : RandMainStatement` in `lean/BQTF/RandLam/` (`b2a5d4b` … `ca2e7bd`). Statement audit by Fable; final review by Astra: **APPROVE**, fixes F1–F6 applied; rebuild green, AxiomCheck 13/13 standard axioms (`ca2e7bd`; `lean/notes/reviews/RandLam_FinalReview_Astra_2026-12-06.md`; `lean/notes/builds/2026-12-06_PC_randlam.md`).
- 12-07 · **Theorem 2 with random penalties** (joint, non-crossing, J ≥ 2) proved as `RandLamJoint.rand_joint_theorem : RandJointStatement` in `lean/BQTF/RandLamJoint/` (`5291d2d` … `0580299`). Astra final review: **APPROVE WITH CHANGES**, all findings fixed (F1 SHA256SUMS regenerated from committed LF bytes); rebuild green, AxiomCheck 17/17 standard axioms (`0580299`; `lean/notes/reviews/RandLamJoint_FinalReview_Astra_2026-12-07.md`; `lean/notes/builds/2026-12-07_PC_randlamjoint.md`).
- 12-07 · README and PLAN record both results (`8799af5`; `lean/README.md`). Builds now run on the project PC. LF kept for text files under `lean/` (`aafd1f8`).

## Engineering, 2026-12-07

**E30, the floored joint sampler** (P9; `engineering/E30_Joint/`).
- 12-06 · Built (`24cab81`); PC tests a, r, k, b2, c, c2, d passed under pre-registered gates; Sol plan reviews 3–7, plan and reader approved (`b9988a6`, `7ecdf5a`; D17).
- 12-07 · E32 review of E30: works-with-fixes, no correctness defect (`engineering/E32_Sampler_Check/REVIEW_E30.md`). Fixes F1–F4 (`5b82a87`) and the box-kernel fix (`a28e9c6`), gated by pre-registered tests, all PASS on the final sha (`f8f1361`; `engineering/E30_Joint/LOG.md`).
- 12-07 · **Final sha `ab33d2c3`** (Sol review 8 changes; `ab33d2c`).
- 12-07 · **b3 PASS** 2/2 on the final sha (NOTS job 3131013; max|z| 2.04; counters 0; min gap ≥ 0) (`6df360e`).
- 12-07 · **Validation A/B running on NOTS**: validation A's E30 rows submitted as job 3131081 (`6df360e`); A/B running per HQ, 12-07. Projection mixing gate D1b added before any A draw (`59a5ebc`; `VALIDATION_PLAN.md`).
- 12-07 · Mixing probe on the PC, done (`a9819f3`, ED's summary): "J6 does not mix to D1 (VS Mixed 4-chain R-hat 1.16-1.70; S Normal 0.98 ESS 12), J3 VS Mixed and IND do; coverage < 0.80 at tau >= 0.96 for IND too". HQ rulings on the probe: no gate or plan change (`69af375`; `engineering/E30_Joint/MIXING_PROBE.md`, `LOG.md`).
- 12-07 · Validation read dry-run, checkpoint 1 (`ec8edf8`).

**E32, the sampler check** (Felipe 12-07 via HQ; `engineering/E32_Sampler_Check/README.md`, `6a9bbec`). Reviews are in; `RESULT.md` is not yet written (12-07).
- 12-07 · Verdicts per sampler, from the reviews:
  - H, individual harness sampler: **works** (`REVIEW_H.md`).
  - J, old joint at HEAD: **works-with-fixes**; J-pub, what the published joint tables used: **problem**; I0, published individual: **works**; G, growth joint copy: **works-with-fixes** (`REVIEW_J.md`, `156f0df`, `2837137`).
  - E30: **works-with-fixes** (`REVIEW_E30.md`).
  - Kernels: H01 and the old box kernel **works**; the E30 box kernel **works-with-fixes** (finding R1, since fixed in `a28e9c6`) (`REVIEW_KERNELS.md`, `1affe35`).
  - O, banded Onizuka: **works** (`REVIEW_ONIZUKA.md`, `6e7f1e9`).
- 12-07 · Findings against the published numbers (`REVIEW_J.md` §2–3):
  - **R1, unmixed joint chains:** the published joint chains have θ ESS of 2–24 per 20,000 draws; the joint tables are "correct outputs of the stated procedure, but … not converged estimates of the posterior mean under the joint target".
  - **R2:** the metric factorisation has no ridge retry, and its noise factor is not the matrix the Hastings norms use; re-classified as CORRECTNESS (finite precision; frozen, report only) in Addendum 1 (`2837137`). Affects J, J-pub, I0, G.
  - **C1, the z root:** J-pub and G use the old inverse-Gaussian root, which can put z on the 10⁴ clamp; about 0.01 times per published joint run, and "cannot move a table entry". J and I0 at HEAD use the stable form. WD checked the paper: unchanged (`9739a0b`).
  - The interior, air and SPod numbers: "nothing found" (`REVIEW_J.md` §2).
- 12-07 · Tests: T-H1 parts A and B' complete, all gates pass (`7b8fb27`, `abc2e7c`; B-G2 failed as registered, ruling in `c4f8e77`); T-J1/T-J2/T-J3 checkpoint (`d9dc27c`); T1 suite reruns, H tests 1–14 PASS, test 15 stopped at the 30-min PC cap with no failed gate (`841d03b`).

**E33, the air sampler** (`engineering/E33_Air_Sampler/`).
- 12-07 · Status from the records: the published air results come from the old sampler `63f2a56` under Gamma(n, 1e-2) and are not converged in θ; H with P2 can run both air problems with a new runner; P2's floor binds at SPod n = 8,640 (`de21d2c`; `STATUS.md`).
- 12-07 · Air runner, parity check PASS against `harness_run.R` (`a66de1e`); pilot plan and pre-registration: 76 tasks, ≈23.8 core-h central (`62f0344`; `PILOT_PLAN.md`); SPod wall time 10 h (`1076cde`).
- 12-07 · **The air pilot is running** on NOTS (HQ, 12-07; no job id is in the repo yet).
- 12-07 · T34 (TD, pre-review heuristic, no runs): the line-draw constant c at the air σ̃; adds a c = 2.2 arm to the pilot (`ea3f370`; `theory/T34_Air_Line_Constant/NOTE.md`; `62f0344`).

**Other ED, since 12-02.** E31 engines for the cycle; cycle rules after the E32 Onizuka review (`67f2cd7`; `engineering/E31_Engines/README.md`). E23 rerun plan; joint z_guard "stop" in production and the individual z safeguard aligned with E30 for the production reruns (`eff0234`; D18).

## NOTS, 2026-12-07

- 12-07 · **BQTF has priority on NOTS since 12-07; SMC is on hold; SMC Lean may run at most 2 jobs.** Source: HQ's instruction to the scribe, 12-07. No repo record of this ruling was found in this pass.
- 12-03 · Standing limits: one project's large workload at a time (E28, `80c5599`); at most 500 tasks per batch (E29); shared cap 600 (`hq/OWNER_RULES.md:180–184`).

## Theory, 2026-12-07

- 12-06 · T32 (joint theorem with random λ, support condition): **signed off** on `FINAL.tex` (`cffe127`; `theory/T32_Joint_Random_Lambda_Proof/ROUND_LOG.md`). Its Corollary R went into the paper as Theorem 2 (W18).
- 12-06 · T33 (paper proof review): 0 errors, 0 gaps; verifier 16/0 PASS (`6c37b59`; D15).
- 12-07 · T34: see E33 above (`ea3f370`).

## Open decisions for Felipe, 2026-12-07

1. **The prior choice**, after the selection RESULT.md (P9 escalation, `hq/OWNER_RULES.md:127`; D8). The paper's prior is provisional (P2) until then. The RESULT.md is not in the repo yet (12-07).
2. **Publication items**, all untouched: title, keywords, `\date{\today}`, author e-mails, licence, repository; and stripping the provenance LaTeX comments before any arXiv upload (`writing/W20_Polish/FINAL_DELIVERY.md`, "For Felipe"; OWNER_RULES §8 items 1–4).
3. **The air prior if P2 fails** the E33 pilot: the result "floor over-smooths for detection" goes to HQ with H with G or GN as the candidate; Engineering changes no prior (`engineering/E33_Air_Sampler/PILOT_PLAN.md:156`, `62f0344`).
4. **Production-staging blockers** for the joint sampler (`engineering/E30_Joint/VALIDATION_PLAN.md:63–64`; `59a5ebc`, `ab33d2c`):
   - the joint runner's memory fix: no joint production at n ≥ 2000 before it (the full draw array copy, 10–15 GB at n = 4000, J = 6);
   - an n ≥ 1000 joint validation with the interior-point path exercised and gated: no joint production at n ≥ 1000 before it passes.
5. **For Felipe's review on return:** HQ's P9 decisions D1–D18 (`hq/P9_DECISIONS.md`); D15/FIX-3 changed how the headline theorem is framed, and Felipe already overrode it (D16).

## Live threads (PC), 2026-12-02 (SUPERSEDED 12-07; not re-verified, kept as history)

- HQ: `mcp:launch:dbc7af8673d9d8e6905ef9afb599f442a5c06d5297becfd5c4bf0e49b84fcd20`
- Theory: `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:0`
- Engineering: `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:1`
- Writing: `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:2`
- Lean: `thread:mcp:8ab5815c-bb19-409b-a4e1-52781f0b8fae:bqtf-pc-depts-2026-12-02:3`
- Owls threads: all dead since 2026-12-02. Reviving one needs Felipe's OK (O8).
- Standing T-11 agent roster (Fable, Astra, Neon, Sol, unifier): `theory/T11_Random_Lambda/HANDOFF_STATE.md` §10.

## HQ, 2026-12-02 (SUPERSEDED 12-07; kept as history)

- Latest commits: `ffa46a3` (scribe: §8 rulings recorded, 2026-12-02); `95daee6` (rule E0: engineering testing on VS and S only, 2026-12-02); `cf40a26` (HQ Fable adviser F deep audit, 2026-12-02: no theorem broken); `b7923d7` (rule R0, same agents throughout, 2026-12-02).
- Rulebook: `OWNER_RULES` §8 items 5–14 are resolved by HQ (2026-12-02) and moved into §4–§6. Items 1–4 stay OPEN, for Felipe at submission time.
- Push state (HQ, 2026-12-02): origin/main is at `459d255`. Writing's `8e69a59` is on origin.
- The §0 project goal (G1 contraction theorem, G2 sampler with σ learned) is committed in `OWNER_RULES.md` (2026-12-02).
- REPO_MAP and REORG_MOVE_MAP belong to the Sonnet organiser (O13), not to the scribe (2026-12-02). The scribe takes README work only from HQ.
- 2026-12-02 · HQ Astra audit (`hq/audit_2026-12-02/astra.md`, not yet committed): release verdict "hold the empirical headline and the SPod posterior claim until two checks pass". Two BLOCKERs: the interior competitor rows (Tables 1–2) have lost their data lineage; the SPod curves are a finite run with unresolved trend mixing (median R-hat 3.0–4.1). One MAJOR: the metric cap is active in the SPod fits. Engineering and Writing to answer in their own logs.

## Theory (T-11 and T01–T10), 2026-12-02 (SUPERSEDED 12-07; kept as history)

- 2026-12-02 · Latest commits: `459d255` (ruling on C1, diminishing adaptation acceptable), `60abf5a` (G1/G2 candidate priors, pre-review), `ebd8862` (R1 reviews and the judge's creation), `bdcfdbb` (ROUND_LOG: HQ audit verified by the head), `c376197` (roster aligned with R0).
- 2026-12-02 · Finalised WRITEUP (R0 fixes): last recorded as RUNNING on the Fable adviser (roster). Not re-verified in this pass.
- 2026-12-02 · Verdict so far: "partly true" (Meng's story). The headline is PRE-REVIEW. No clean round yet. See the round state below.
- T01–T10 are as in `hq/STATUS_2026-12-02.md` §8 (2026-12-02). Theorems 1 and 2 are audited and Lean-verified (2026-11-26). (These are the earlier fixed-λ theorems; the paper's current Theorems 1 and 2 are random-λ, see "Paper, 2026-12-07" and "Lean, 2026-12-07".)

## T-11 round state, 2026-12-02 (SUPERSEDED 12-07; T-11 v1 frozen at cf5d81e by T22, `hq/OWNER_RULES.md:130`)

- Base for R1: `theory/T11_Random_Lambda/rounds/R1/base/WRITEUP_82b7bb0.tex` (frozen, 82b7bb0, 75 pp). R0 (`7ba2b69`, 2026-12-01): 18 findings, all accepted, not yet in the source.
- R1 is a PRE-FIX round on the core subset. It cannot close the cycle (HQ, 2026-12-02). R2 is mandatory on the finalised text.
- 2026-12-02 · All three R1 reviews are in and committed (`ebd8862`): Astra 6 claims, Fable 5, Neon 4; 0 fatal; AL and A2L hold as displayed. The standing Fable judge is created and ruling (`ebd8862`). Its ruling is not yet in the repo, so the judge is next.
- HQ Fable adviser audit (`cf40a26`, 2026-12-02): AL and A2L re-derived, no break. 16 of 18 R0 findings real. N1–N9 and S1–S5 steered into the finalisation as scope and wording fixes, with no proof changes.
- Friday note to Meng (2026-12-02, HQ): labelled "pre-fix round"; "oracle-free" is not the headline; it states what the prior needs and what the guarantee assumes.
- Deadline: Thu 2026-12-03 evening CT (OWNER_RULES T9). The sheet (`THEOREM_SHEET_v2`) waits for the finalised WRITEUP.
- Sequencing (ENG_THEORY_PLAN v3, 2026-12-02): cap diagnostic first, then the sampler version is fixed, then the G/BP/DET pilot. P4 stays gated on R1 for AL/A2L. ARS draws count as samplable (HQ, 2026-12-02).
- 2026-12-02 · C1 ruled (`459d255`): diminishing adaptation of the step size is asymptotically valid under Roberts–Rosenthal, with containment assumed. Exactness tests run with a frozen δ, and slope arms may adapt with a frozen-δ sensitivity.
- 2026-12-02 · Theory's G1/G2 candidates (`60abf5a`, pre-review): P2 recommended, P1 fallback, P4 gated. The prior choice is a direction question for Felipe (OWNER_RULES T14).
- 2026-12-02 · Rulings on the goal and the rerun: T15 (rerun everything once the theorem and sampler version are fixed), T16 (Theorem 1 target superseded by T07), T17 (Theorem B not in force), T18 (σ learned governs under G2), T19 (T03 b0 decision superseded), T20 (T13 narrow, T2 stands). All HQ, 2026-12-02.

## Engineering, 2026-12-02 (SUPERSEDED 12-07 by "Engineering, 2026-12-07"; kept as history)

- Latest commits: `9b7a86b` (ENG_THEORY_PLAN: Engineering agreed; published SPod chains' low θ ESS logged, 2026-12-02), `32548eb` (cap-diagnostic runner, VS n = 4000 cell added, 2026-12-02), `4b94e04` (cap-diagnostic runner, staged on NOTS, not run, 2026-12-02), `a16417d` (E-21 cap-fix derivation, 2026-12-02), `f6046e2` (E-21 code and pilot logs recovered from NOTS, 2026-12-02), `d34a38b` and `2a11e15` (E-22 provenance; Growth path fix untested).
- 2026-12-02 · Item 5 (Engineering, read-only, per HQ): the metric cap binds in the SPod fits (θ ESS 4–5), the air sim (6–7) and likely the interior S fits. Diagnostics D1–D3 and the exactness tests are approved, at ≤ 3.8 core-h (HQ, 2026-12-02).
- 2026-12-02 · E0 (HQ): engineering testing uses only the VS and S simulations. The air model is excluded as a test bed (OWNER_RULES E0).
- NOTS is reachable, with R 4.5.2. Method tests passed at `882ec27` (ENG_THEORY_PLAN.md:157, 2026-12-02). No compute runs without Felipe's OK and a measured pilot cost (E2).
- Paper runs: E-14 ADOPTED (2026-11-25); E-18 ADOPTED with a0 = n (2026-11-26); E-15 NOT ADOPTED (2026-11-26); E-17 NOT ADOPTED (2026-11-26); E-19 FAIL, so the air prior stays air-only (2026-11-26); E-16 POSTPONED (2026-11-25); E-10 STOPPED (2026-11-25); E-07 Route B closed (2026-11-23).
- Code defaults: individual Gamma(1, 1e-3), joint Gamma(1, 1e-2) at `8d63187` (2026-11-26).
- Known issues (`hq/STATUS_2026-12-02.md` §B, 2026-12-02): warm-start ADMM never meets tolerance; λ mixing weak at n ≥ 1000; the paper mixes sampler versions; chains are not bit-reproducible across nodes.

## Writing, 2026-12-02 (SUPERSEDED 12-07 by "Paper, 2026-12-07"; kept as history)

- Latest commits: `f8407f7` (§4.1 replication counts, 2026-12-02), `2099a74` (HQ rulings F1, F3, F4; main.pdf rebuilt, 2026-12-02), `33244f4` (source clean-up and number formats, 2026-12-02), `15c297f` (§3.4 and Appendix B wording, 2026-12-02), `d3ac619` (§4.3, 2026-12-02).
- Writing analysis (2026-12-02): the paper built clean at 53 pp. Recheck after `2099a74` and `33244f4`.
- INCONSISTENCIES log: 40 resolved, 6 accepted, 9 open, 1 pending (2026-12-02).
- Public-repo proposal `writing/W08_Repo/PROPOSAL.md` (2026-11-26): proposal only. Items 1–4 of OWNER_RULES §8 stay open for Felipe at submission time.
- 2026-12-02 · `8e69a59` (repo review on the PC) is on origin (HQ). Rounding of Tables 1–2 is Writing's house-style call (HQ, 2026-12-02; OWNER_RULES W10).

## Lean, 2026-12-02 (SUPERSEDED 12-07 by "Lean, 2026-12-07"; kept as history)

- Latest commit: `6f66f73` (docs refresh on the PC, 2026-12-02).
- Theorems 1 and 2 (`main_theorem`, `main_theorem_scale`, `joint_theorem`, `joint_theorem_scale`) were proved on Owls at `f64025a` (2026-11-26). Axioms: propext, Classical.choice, Quot.sound.
- ~~Not reproducible now: Owls is down and the PC has no toolchain (2026-12-02).~~ Wrong since 12-02: the PC has a toolchain and builds Lean (`lean/README.md`, "Where it was last built"; `lean/notes/builds/2026-12-02_PC.md`).
- The working tree has an uncommitted change to `lean/BQTF/Spec.lean` that is not the scribe's (2026-12-02). Lean to resolve.
- Non-vacuity is not machine-checked (2026-12-02). T-11 is not formalised; Lean scope for it opens only after its statements freeze (L2).

## Open decisions, 2026-12-02 (SUPERSEDED 12-07 by "Open decisions for Felipe, 2026-12-07"; kept as history)

1. **Felipe (direction, T14):** T-11 prior choice, options (a)–(d). Theory recommends P2, with P1 as fallback; P4 stays gated (`60abf5a`, 2026-12-02).
2. **Theory:** commit the R1 judge's ruling, then run R2 on the finalised text (`ebd8862`, `459d255`; 2026-12-02).
3. **Resolved (HQ, 2026-12-02):** `8e69a59` is on origin.
4. **HQ and Felipe:** the E-21 pilot launch needs HQ's go, Felipe's OK and a measured pilot cost (`engineering/E21_Hier_Lambda/README.md`, 2026-12-02).
5. **HQ:** E-01 pipeline, rebuild on the PC or keep it down (Engineering analysis, 2026-12-02).
6. **HQ and Felipe:** one reproducible Lean rebuild, about 7 GB on the PC and under an hour, needs approval (Lean analysis, 2026-12-02).
7. **For Felipe, at submission time (OWNER_RULES §8 item 4):** title, keywords and table of contents (`writing/W04_Paper/INCONSISTENCIES.md:102`, 2026-12-02).
8. **Resolved (HQ, 2026-12-02):** E-16 b0 decision at n = 2000 is still postponed, folded into the rerun plan (OWNER_RULES E22).
9. **Resolved (HQ, 2026-12-02):** all paper results are rerun top to bottom once the theorem and sampler version are fixed (OWNER_RULES T15).
10. **For Felipe, at submission time (OWNER_RULES §8 items 1–3):** history rewrite, licence and CITATION, `literature/Large Prior.pdf`, SPod terms, oversized files, author e-mails (2026-12-02).

## Lost with Owls (2026-12-02; not re-verified 12-07)

- 2026-12-02 · E-01 pipeline, receipt ledger, the 21:00 watchdog, the PC puller, and `ops/Rlib` (with clarabel). Owls-only; not in git.
- 2026-12-02 · Owls `runs/` copies of E-08, E-13b, E-14, E-15, E-17, E-18, E-19, E-20, and the λ-mixing pilot draws. NOTS originals exist for E-14, E-15, E-18 and E-19 (sealed). E-08 and the λ-mixing pilot have no other copy found.
- E-21: the code snapshot `73dd7d4` and the pilot logs were recovered from NOTS (`f6046e2`, 2026-12-02). They are not reviewed and not rerun.
- 2026-12-02 · Owls commits `7658d08`, `15c510d` and `73dd7d4` (branch `e21-hier-lambda`) are not on origin. Reconcile them only if Owls returns (O8).
- The E-12 archives: sealed on NOTS, pull to the PC not confirmed (2026-12-02).
- Lean's build from Owls (`f64025a`): no toolchain on the PC (2026-12-02).
