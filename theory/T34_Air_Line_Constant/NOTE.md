# T34: the line-draw constant c at the air σ̃ (E33). PRE-REVIEW heuristic; no code, no runs.

**Question (HQ, 12-07).** The individual sampler H freezes the number of line directions at the end of burn-in, with the rule q = ⌈c · n · λ̃^{−1/r}⌉ and c = 1.1. That c was calibrated at σ ≈ 0.13–0.15, but on the air data σ̃ is 3–25× smaller. Does the calibration still hold? Only efficiency is at stake: a fixed q is exact for any c.

**Sources.**
- `engineering/LAMBDA_SPEC_FOR_PAPER.md` §3.4: the rule.
- `engineering/E23_Rerun/PLAN.md`:24–35: the rule and its evidence, with c fixed at 1.1. The evidence covers only Gaussian VS at τ = .5, n = 2000 and 4000.
- `engineering/E33_Air_Sampler/results/smoke_sim_lines.txt`: the P2 air-sim smoke runs.

## 1. What c actually scales with: f/σ, not σ alone
At penalty λ and scale σ, the posterior of θ is exp{−σ⁻¹Σρ_τ(yᵢ − θᵢ) − λ‖Dθ‖₁}. Near the truth, the expected check loss is quadratic with curvature fᵢ, the density of yᵢ at its τ-quantile. Write θ − θ* = s·v with s = (σ/f)^{1/2}. The likelihood term then becomes about ½‖v‖², and the penalty becomes (λs)‖Dv‖₁.

So the problem depends on (λ, σ) only through the effective penalty λ_eff = λ(σ/f)^{1/2}. The smooth directions in which the likelihood dominates, which are the ones the line draws exist for, number about c₀ · n · λ_eff^{−1/r}. This gives

  q ≈ c₀ · n · λ^{−1/r} · (f/σ)^{1/(2r)},

and so the rule's c stands for c₀ · (f/σ)^{1/(2r)} at the calibration design. With r = 3 the exponent is 1/6.

**σ̃ alone is the wrong yardstick.** For noise of a location–scale family with sd s, σ̃ ≈ E ρ_τ(ε − q_τ) and f = f_ε(q_τ). For Gaussian noise both equal s·φ(z_τ) and φ(z_τ)/s respectively, so f/σ = 1/s² **at every τ**. At extreme τ, the smaller σ̃ is cancelled by the smaller density at the quantile.

## 2. The numbers
| | Calibration (VS, Gaussian, τ = .5) | Air simulation (Gaussian, s = 0.25) |
|---|---|---|
| σ̃ | 0.13–0.15, so s ≈ 0.33–0.38 | σ̃ = sφ(z_τ) = 0.0067 / 0.026 / 0.044 at τ = .01 / .05 / .10 |
| f/σ | ≈ 7–9 | 1/s² = 16 at every τ |

The smoke σ̃ values were 0.0052 / 0.024 / 0.044, which agree with the air-simulation predictions.

The implied c is 1.1 × (16/8)^{1/6} ≈ **1.23**, which is within the rule's slack. A naive scaling on σ̃ alone would give (0.14/0.005)^{1/6} ≈ 1.7; that is the wrong comparison.

**SPod.** The noise is not Gaussian and f/σ is unknown. Because of the 1/6 power, even a 10× change in f/σ moves c by only a factor of about 1.47 either way.

## 3. Where the argument is weak: τ = 0.01
The quadratic (LAN-type) step needs each smoothing window of about n/q points to contain enough observations on both sides of the quantile. In the air simulation, n/q ≈ 500/49 ≈ 10 points. At τ = 0.01 that window holds about **0.1** observations below the quantile, so the local quadratic approximation, and with it the calibration of c, does not apply.

This doesn't affect exactness. But the line count at τ = 0.01 has no theoretical calibration, and only a run can set it. The smoke data are consistent with this: at τ = 0.01 the θ ESS median was 45.7, against 66 (the cap) at τ = .05 and .10, from one seed and 3,000 sweeps.

## 4. Answer
- **τ = 0.05 and 0.10, simulation and SPod:** keep **c = 1.1**. The calibration argument holds, because the right quantity is f/σ, not σ̃; for Gaussian noise f/σ does not depend on τ, and the 1/6 power makes the rule insensitive. No change.
- **τ = 0.01:** the argument does not hold, and c is an empirical choice. Proposal for the pilot, if HQ approves it: add one arm with **c = 2.2** (about double the lines) at τ = 0.01 only, and compare θ ESS per core-hour against c = 1.1.
  - In the simulation (n = 500), the extra lines are cheap.
  - On SPod (q ≈ 110 under the floor), doubling the lines costs roughly +1.6 core-h per 30k-sweep chain, scaled linearly from 25 s per line per 30k sweeps at n = 4000. So run the SPod c = 2.2 arm only if the simulation arm gains.
  - Keep whichever c gives the higher ESS per core-hour. Either choice is exact.
