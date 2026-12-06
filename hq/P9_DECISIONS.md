# HQ decisions under P9 (Felipe away, 2026-12-06 →)

Owner-level calls HQ made under OWNER_RULES P9, with its two standing advisers (Fable 5.2 on CP, Astra gpt-6.2 on codex, both at high). Felipe reviews this list on his return.

| # | Date | Area | Decision | Basis |
|---|---|---|---|---|
| D1 | 12-06 | E30 | The Astra source review is binding for E30: λ_j full conditional unchanged under the ordering (truncated Gamma, no box factor); boxed ASIS on the spline subspace with the full density; line-draw intervals intersected with the neighbour box using the trend after the preceding direction; z_j refreshed after the line draws; the minimum test suite. | Astra adviser review |
| D2 | 12-06 | Harness | z_j clamp found in both existing samplers (endpoint atoms that are not in the stated conditional). ED assesses how often it binds and whether it affects the selection; no harness change before HQ sees that answer. E30 is built without the clamp, or with one proven never to bind. **Resolved 12-06:** the clamp is [1e-8, 1e4]. The upper bound never binds; the lower about 5e-8 per draw (≤ ~70 events per chain, conservatively), with an effect per event far below MC error, and it is shared by all arms, so the paired selection ratios are unaffected. The harness stays unchanged for the resume chain. E30 builds without the lower clamp (an overflow guard only, with hits counted). The paper already states the clamp (appendix_pmala.tex:79, 81). | Astra adviser review; ED computation (exact tail, 1.5 s PC) |
| D3 | 12-06 | E30 | The target must match Theorem 2 exactly. The proposal machinery (uncapped metric, line draws, δ freeze) aims for parity but may be dropped if it can't be made exact under the box; the paper then follows the code. | Fable adviser review §2 |
| D4 | 12-06 | E30 | Port the whole per-level hyper interface; validate the truncated path (P2/P1) now; defer P5/P6-in-box until the selection RESULT.md names one. | Fable §1 |
| D5 | 12-06 | E30 | a₀, b₀ and κ frozen across designs; the horse candidates differ in sampler options only. | Fable §3 |
| D6 | 12-06 | E30 | Additional tests: J=1 through the box kernels, a bit-for-bit regression against the old joint, a binding floor and box at toy n, small-J reference only, gated WRONG controls; reject-never-clip; a zero-stop/min-gap gate at n=500, six levels. | Fable §6–7 |
| D7 | 12-06 | E30 | Preregistered stress cell: VS, mixed-normal, τ=0.99 against the published row; a degradation is a prior-choice result for Felipe. | Fable §4 |
| D8 | 12-06 | Paper | "Final" = text-final with the numerics pending; prior provisional (P2); no submission before the rerun. | Fable §1, §5 |
| D9 | 12-06 | Paper | Joint methodology written as target + restrictions + moves; the proposal-option sentences are confirmed against the E30 joint spec after JOINT_RESULT.md. | Fable §2 |
| D10 | 12-06 | Paper | A mandatory note at the start of the numerical part (earlier prior and sampler); untrue sentences fixed (abstract:2, intro:23, discussion:8, simulations:92); joint exactness checks relabelled as the earlier version; n=500 joint table never presented as illustrating Theorem 2. | Fable §3, §5 |
| D11 | 12-06 | Paper | Renames authorized where they remove a real clash (the three known overlaps + the W19 list), applied in W20 with the math-safety check. | Felipe's end-to-end mandate |
