# T21: Theory sign-offs on Engineering prototypes (statement level)

This file records Theory's statement-level sign-offs on Engineering prototype code. Each one checks that the code's target law is the law the theorem covers. Theory runs no R; all checks are by reading.

## G2: P3 prototype, `hyper = "p3"` (ED request, Thu 2026-12-03). SIGNED OFF.

**Code.** `engineering/E_T21_Proto/P3/sampler/Individual_Sampler_PMALA_Augmented_p3.R` at b1dc6ea (sha256 6c588d59…). Test record: `engineering/E_T21_Proto/P3/TEST14_RESULT.md` (8611c25). Runner: `proto_p3_run.R`.

**The target, at frozen T-11 cf5d81e.** prop:tlg(b) defines it: λ | b ~ Gamma(a, b), b ~ Gamma(α, β), with the **joint** law conditioned on λ ≥ ℓ_n. The joint density is ∝ b^{a+α−1} e^{−b(β+λ)} λ^{a−1} 1{λ ≥ ℓ_n}.

**Head's check.**
1. **b | λ.** Under the joint floor, b | λ ∝ b^{a+α−1} e^{−b(β+λ)}, so b | λ ~ Gamma(a+α, β+λ). The floor indicator depends on λ only, so this conditional is unaffected by the floor. Code: `draw_b_hyper` (l.462) gives Gamma(h_alpha + a0, h_beta + λ), the unchanged Block 3c (l.696). ✓
2. **λ | b, θ.** It is ∝ λ^{a−1}e^{−bλ} · λ^{m}e^{−λ‖Dθ‖₁} · 1{λ ≥ ℓ_n}, which is Gamma(a+m, b + ‖Dθ‖₁) on [ℓ_n, ∞) at the current b. Code: l.686 `rtgamma_lower(a0 + m, b + SD, p4ell)`, with prior_scale "none" (raw λ). ✓
3. **ASIS.** Given b, the λ prior is Gamma(a, b) restricted to [ℓ_n, ∞), the same form as the signed-off floored Gamma (P1/P2) with rate b. So the conditional-form ASIS on η ≥ log ℓ_n with b held targets the right conditional. ✓
4. **Joint vs conditional floor.** This is the joint-floor law, not "truncate λ | b". Test 14's WRONG control (3) separates the two where the floor binds. ✓
5. **Defaults and coordinates.**
   - Runner: (a, α, β) = (1, 1, 1000) and κ = 10⁻⁴ on raw λ, independent of σ. This matches the R1 rulings: Q3 for the defaults, Q1 and Q5 for raw λ and κ. Learned σ is the D4 type-1 gap.
   - The starting value b = 10⁻³ and the start clamp at 1.01ℓ_n only affect initialisation. *(Corrected 12-03, ED note H12.)* The start b = 10⁻³ is valid, but it is not E b. Under the joint floor at a = α = 1, the marginal of b is ∝ b^{α−1}e^{−b(β+ℓ_n)} = Exp(β + ℓ_n), so E b = 1/(β + ℓ_n) = 1/(1000 + ℓ_n). The original note's "= E b" was wrong. The verdict does not change.
   - M2 is refused under p3. That is correct: M2 is not signed off for p3.

**Notes, not gaps.**
- The window bound of prop:tlg(b) needs ℓ_n ≥ β. At κ = 10⁻⁴, k = 2 this holds from about n ≈ 631 (ℓ_n = 10⁻⁴ n^{2.5}; n = 1000 gives ℓ_n ≈ 3162 ≥ 1000). At n = 250 or n = 500 it does not hold (ℓ_n ≈ 99 or 559). The exact mass formula, with onsets, is in R2 merged H2 Q3. In every case the theorem is asymptotic, and pilot accuracy is a separate empirical question.
- Test 14 used (a, α, β) = (2, 3, 5). The law and the code paths are generic in (a, α, β), so the defaults exercise the same paths.

## G1: P4 prototype, `hyper = "p4"` in the unmodified shared sampler (ED request, Thu 2026-12-03). SIGNED OFF.

**Code and records.**
- Code: `engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` at 9f2476f.
- Runner: `engineering/E_T21_Proto/P4/proto_p4_run.R`.
- Tests: `engineering/E_T21_Proto/P4/LOG.md`, "gate G1 tests" (ca271c1); scripts at 7441a3e; job 3051687.

**Target.** R1 merged item 3 (Phase A): K = nλ^{−1/r} ~ Gamma(v, β), conditioned on K ≤ K(ℓ_n), i.e. λ ≥ ℓ_n. The headline rate only, as ruled (P4 headline only, PLAN_FINAL §4b). Its conclusion is EXISTING (cor:A1(a) at fixed σ₀; cor:A1L with σ learned, on raw λ). Its window is NEW and council-checked.

**Head's check.**
1. **Prior density.** By the change of variables, π(λ) ∝ (nλ^{−1/r})^{v−1} e^{−βnλ^{−1/r}} · λ^{−1/r−1} ∝ λ^{−v/r−1} e^{−βnλ^{−1/r}} on λ ≥ ℓ_n. In η = log λ, including the Jacobian, the log density is −(v/r)η − βn e^{−η/r}. This matches `p4_lprior_eta` (l.491). ✓
2. **λ | θ (raw λ, prior_scale "none").** The target is ∝ λ^{m−v/r−1} e^{−λU} e^{−βnλ^{−1/r}} on [ℓ_n, ∞), with U = ‖Dθ‖₁ and m = n − r.
   - **Proposal.** Gamma(m − v/r, U) truncated to [ℓ_n, ∞) (`rtgamma_lower`, l.508). It is proper because m − v/r > 0 and U > 0.
   - **Weight.** Target/proposal ∝ w(λ) = e^{−βnλ^{−1/r}} ≤ 1.
   - **Acceptance.** The independence-MH acceptance min{1, w(λ′)/w(λ)} (l.509) is exact, with no tuning. ✓
   - This is the one departure from tab:sampler's exact draw: a different exact kernel with the same invariant law. It is not a theory gap.
3. **ASIS.** `asis_step` with `lprior = p4_lprior_eta` and η ≥ log ℓ_n (l.683) targets the floored P4 law in η, Jacobian included. The F8 guard (‖Dθ‖₁ > 0) acts only at the start and in the warm-up, where U = 0 would make λ | θ improper. ✓
4. **Settings and coordinates.**
   - The runner passes v = 1, β = 1 and κ = 1e-4 explicitly. The code defaults (β = log n, κ = 1e-2) are not used.
   - The runner asserts prior_scale "none", so the prior is on raw λ independent of σ: cor:A1L's object, R1 Q1 and Q5. Learned σ is the D4 type-1 gap.
   - Fixed β = 1 on K is a fixed number, so P4 is tuning-free for the headline (D4).
5. **Tests.**
   - Test 9 v2 checks the λ kernel against the exact density, with thresholds fixed in advance and a WRONG unweighted-proposal control.
   - The sampler-level importance-sampling test includes a WRONG unfloored-ASIS control.
   - Together they cover the two places where an error could hide.

**Notes, not gaps.**
- The shared sampler does not refuse `p4` under prior_scale "sigma" (register R16). The runner's assertion is what keeps P4 on raw λ, so any other runner must assert the same.
- The code defaults (κ = 1e-2, β = log n) differ from the ruled defaults. Changing them in the shared sampler, or passing them explicitly as done here, is ED's choice.
- The faster rows for P4 (cor:A2P4, which needs a noise-dependent threshold at fixed rate) are not claimed. Track B1 is studying them.

## Notes after sign-off (ED, 12-03)

- **H01: `line_core` numerical fix (73256b9; HQ GO).**
  - **The defect.** On a rising segment left of the mode, the log mass was computed as F[i] + s·dx after setting F[i] = F[i+1] − s·dx. This loses F[i+1] to cancellation when s·dx is huge.
  - **The fix.** Use the stored F[i+1]. The law and the uniforms are the same.
  - **Effect on sign-offs.** It is a floating-point repair of an exact kernel that Theory already signed off (the cap fix), and it does not change the target law. So the statement-level sign-offs G1 and G2, and the cap-fix sign-off, stand unchanged.
  - **Evidence.** ED's test 10 (far breakpoint, with a WRONG control on the old formula, and paired draws at the v1 states) is the numerical evidence. Theory notes it and needs no new sign-off.
- **H02/H03: test calibration.** The importance-sampling references in P3 test 14(b,c) and in P4's sampler-level G1 test have infinite-variance weights, so their standard errors are not calibrated. Astra-H found this and ED's CW Fable confirmed it.
  - The statement-level verdicts never rested on those standard errors. They rest on the conditionals and kernels checked above.
  - The WRONG controls fail at z of 26–72, so the test evidence still discriminates.
  - The defensive reruns are a mixture proposal for b (P3) and an asymmetric-Laplace component (P4). They will be appended here when ED reports them.
- **H01 check result** (ED, job 3051868; `engineering/E_T21_Proto/H01/RESULT.md`, 740032f).
  - **Test 10:** passes on the patched kernel.
  - **Far-breakpoint regression:** the patched kernel matches the exact interval probabilities. The old formula fails it: 0.226 against an exact 0.150 for P(t < −2).
  - **v1 posterior-mean states:** 0 of 23,100 paired draws differ.
  - **Verdict.** The fix is confirmed numerically, and the G1, G2 and cap-fix sign-offs stand unchanged.
- **H03 rerun for G1/P4** (ED, job 3051904; `engineering/E_T21_Proto/P4/LOG.md`, 07ab6bd).
  - **Reference.** The sampler-level test now uses a direct accept–reject reference: exact iid draws, about 1.05M per regime, on the H01-patched kernel. It replaces the IS reference, which had infinite variance.
  - **Results.** All 3 pre-registered checks pass:
    - floor binding, correct kernel: z ≤ 2.53, with λ ≥ ℓ_n throughout;
    - floor binding, WRONG unfloored-ASIS control: min λ/ℓ_n = 0.153 and z between 57 and 65, so it fails as required;
    - floor free, correct kernel: z ≤ 1.70.
  - **The earlier IS reference agrees with the exact one** (E λ 4.558 against 4.553).
  - **Verdict.** The G1 test record is now calibrated, and the sign-off stands.
- **H02 rerun for G2/P3** (ED job 3051907; `engineering/E_T21_Proto/P3/TEST14_RESULT.md`, 59dd935).
  - **Reference.** Test 14(b, c) now runs against an exact accept–reject reference: iid draws, 2.1e5–2.4e5 per reference, with standard errors sd/√N. The run used the H01-patched kernel. This replaces the IS reference, which had infinite variance.
  - **Correct variants:** (a) KS p ≥ 0.32; (b) max |z| ≤ 2.43; (c) max |z| ≤ 2.14.
  - **WRONG controls, all failing where the floor binds:**
    - untruncated λ: z = 93, min λ/ℓ_n = 0.05;
    - unfloored ASIS (b): z = 56;
    - "truncate λ | b": z = 40 on E λ and 37 on E b;
    - unfloored ASIS (c): z = 90.
  - **Where the floor is free,** every variant passes.
  - **Verdict.** The G2 test record is now calibrated, and the sign-off stands.
  - **Together with H03:** both G1 (P4) and G2 (P3) now rest on calibrated, exact references.
