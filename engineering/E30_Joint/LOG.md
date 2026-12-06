# E30 log

- 12-06: E30 started (P9; ED order). Read brief §0/§0b, LAMBDA_SPEC, H, K (H01, = repo copy engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp, sha256 ce4cf22c), B, J, paper joint text.
- 12-06: binding inputs received from ED: Astra review items 1-4; z clamp ruling (drop the lower clamp, overflow guard only); HQ R1-R6.
- 12-06: DESIGN_SPEC.md v1 written (milestone 1).
- 12-06: spec v1.2 (Sol review 1: 2 blocking, 5 important, all folded; Astra conditions 1-4 via ED). Code built: sampler/Joint_Sampler_Floored.R, sampler/prox_box_sqrt.cpp (new kernel: pmala_box_move_sqrt, line_sweep_box_c, line_draw_box_c), sampler/stage_code.sh. Smoke (PC, n=100, J=3, P2, 600 sweeps): 4.6 s, min gap > 0, no guard hits. Build note: the E30 cpp is compiled from its own temp folder (sourceCpp linked stray .o files beside the box kernel).
