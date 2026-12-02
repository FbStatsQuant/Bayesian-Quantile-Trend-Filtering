# Theory head: rulings on Astra's Phase 2 audit (2026-12-02 ~01:10Z)

The audit is `rounds/R0/audit_astra.md`, on WRITEUP 82b7bb0. All 18 findings are **ACCEPTED**. Fable implements them in the finalised WRITEUP, and also in THEOREM_SHEET_v2.

Spot checks by the head:
- **F1.** Re-derived the bounded counterexample: τ = 1/2, σ₀ = 1, 0.8·U[−0.1, 0.1] plus 0.1 at ±10. At shift 10 the expected likelihood ratio is ≥ 0.1·e^5 > 1, so the global (EM) condition fails while the local calibration holds (f̲ = 4 > 1/4). The "equivalence" is rejected. (c) and (d) are kept as one-directional statements.
- **F3.** Re-derived. With σ integrated out, the effective penalty in sum-check-loss units is σ̂·λ̂, and the cap λ̂ ≤ (m+a)/b does not bound it; the y = T·e₁ example works. The PQTF identity at fixed σ₀ stands.
- **F8.** A standard MCMC fact: after a marginal λ move, refresh b | λ_new. Accepted.
- **F9.** Accepted. Atoms away from 0 are allowed by A/B, and the proof only needs P(Z = 0) = 0.
- **F7.** Accepted in full, the most important scope fix. L2 is SUFFICIENT; its general necessity is OPEN (O6). Adaptation is a statement about the trend, not about λ concentrating. For the Sobolev row, keep three cases apart:
  - the exact no-floor ALD rate;
  - fixed-rate P4, with a noise-dependent threshold;
  - growing-rate P4, oracle-free at a factor β_n.
- **F18.** Record it only as a qualification of O2(i). Do NOT add the calibrated bounded iid subcase as a new PROVED claim, because the scope is frozen for round 1. It may appear as a remark labelled "audit deduction, not part of the claims".

Accepted as stated: F2, F4–F6, F10–F17.
