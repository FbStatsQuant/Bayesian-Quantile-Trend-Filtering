# E30 review 2: the floored joint sampler (independent code review, 12-07)

**Reviewer:** Fable 5.2 (review sub-agent of the ED). **Status: DRAFT (checkpoint 1).** Read-only review; no code was changed.

**Read:** `sampler/Joint_Sampler_Floored.R` (JF), `sampler/prox_box_sqrt.cpp` (JK), `method/joint/prox_box_metric.cpp` (B), the H01 kernel `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp` (K), `joint_run.R` (RUN), the reused pieces of the harness sampler (H), `DESIGN_SPEC.md` v1.3, `JOINT_LAMBDA_SPEC.md`, `VALIDATION_PLAN.md`, `E30_LEAD_BRIEF.md` §0/§0b, the paper's joint section and appendix, `LOG.md` and the header of `tests/test_e30.R`.
**Not read:** any `REVIEW_*` file.

## STATE (checkpoint 1)

- Done: full read of the code and specs; the findings below.
- Left: quick numeric checks of R1 and R4 (single core, each under 1 min); a look at the pilot outputs for R2; final verdict.

## 1. Verdict (provisional)

**works-with-fixes.** I found **no CORRECTNESS defect**: every retained-phase move I traced preserves the stated target. The fixes are for robustness at large λ and large n, and for one mixing risk that the current diagnostics may not see.

## 2. Findings

(To be completed at the next checkpoint. Headings only here.)

- R1 ROBUSTNESS: the interior-point solver receives the uncapped metric coefficient.
- R2 ROBUSTNESS: the P-MALA step size is set by the box, not by the curvature.
- R3 ROBUSTNESS: memory at n ≥ 2000.
- R4 ROBUSTNESS: the dense eigendecomposition loses the smoothest directions at n ≥ 1000.
- R5 ROBUSTNESS: the P4/RP start guard can stop the run falsely (unvalidated arms only).
- N1–N6 NIT.
