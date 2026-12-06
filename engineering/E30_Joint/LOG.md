# E30 log

- 12-06: E30 started (P9; ED order). Read brief §0/§0b, LAMBDA_SPEC, H, K (H01, = repo copy engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp, sha256 ce4cf22c), B, J, paper joint text.
- 12-06: binding inputs received from ED: Astra review items 1-4; z clamp ruling (drop the lower clamp, overflow guard only); HQ R1-R6.
- 12-06: DESIGN_SPEC.md v1 written (milestone 1).
- 12-06: spec v1.2 (Sol review 1: 2 blocking, 5 important, all folded; Astra conditions 1-4 via ED). Code built: sampler/Joint_Sampler_Floored.R, sampler/prox_box_sqrt.cpp (new kernel: pmala_box_move_sqrt, line_sweep_box_c, line_draw_box_c), sampler/stage_code.sh. Smoke (PC, n=100, J=3, P2, 600 sweeps): 4.6 s, min gap > 0, no guard hits. Build note: the E30 cpp is compiled from its own temp folder (sourceCpp linked stray .o files beside the box kernel).
- 12-06: test runs on the PC (≤4 cores; each section ≤30 min). Tooling fix before the first run: coda is not on the PC, so the tests use coda's effectiveSize formula (AR spectral at 0) defined in the test file; no gate changed.
  - (a) 7/7 PASS: J=1 vs harness bit-identical (P2, G), force_box ±Inf bit-identical, noclamp identical (0 z outside the clamp), kernels with ±Inf bounds 0 mismatches.
  - (r) 3/3 PASS: old-joint regression bit-for-bit at J = 1, 2, 3.
  - (k) 18/18 PASS (rtgamma both branches vs quadrature, WRONG untruncated z 17-949; boxed line draws 5 interval types + singleton, wrong=1 hook z 112; k3 norms).
  - k3 history (fixtures only changed; no gate was loosened; every norm matched):
    - k3 (pre-registered): PASS, but the reverse norm was checked 0 times (c = 50, 300/300 proposals outside) and 2 times (c = 1e10, 298/300 outside); max rel err 8.1e-16 / 2.0e-12.
    - k3b (amendment 1, delta 2e-4): FAIL on its coverage clause: reverse IPM 0 / ADMM 283 (c = 50), 0 / 447 (c = 1e10); max rel err 8.7e-16 / 3.5e-12.
    - k3c (amendment 2, one active coordinate, gamma 1e-4): FAIL on coverage: reverse IPM 0 / ADMM 452, 0 / 520; max rel err 8.5e-16 / 3.5e-12.
    - k3d (amendment 3, gamma 0.05 in the one-coordinate half): PASS: reverse IPM 51 / ADMM 251 (c = 50), 20 / 391 (c = 1e10); max rel err 8.6e-16 / 3.5e-12.
    - ED (12-06): no further k3 amendment after a failure without the ED's OK. k3d had already run when that order arrived; k3e (Astra condition 1 identity clause) added after k3d, before k3e runs.
  - (d) 3/3 PASS: n = 200, J = 6, P2, all moves: no stop, min gap 1.2e-6 ≥ 0 over every sweep after the warm-up, line round 0, z guard 0, 0.040 s/sweep. Note: P-MALA support rejections 37-52% per level.
