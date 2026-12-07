# Known issues: the extreme-joint sampler package (FROZEN; HQ ruling on E32 C1, 2026-12-07)

**Do not edit this package. Do not copy code from it.** It is kept only as the record of the paper's published joint extreme-quantile runs.

## z draw inexact for |y − θ| below about 1e-8 (E32 finding C1)

**Where:** `source/Joint/Joint_Sampler_PMALA_Augmented.R`, lines 198–208 (the package copy, byte-identical to `method/joint` at 7beb5d2).

**The defect:**
- The draw is the textbook inverse-Gaussian root with an |e| floor of 1e-10.
- When |y_i − θ_i| ≲ 1e-8, the root cancels to x ≤ 0, so z_i lands on the 1e4 clamp instead of being drawn from its conditional.
- This is the defect documented in `engineering/E13_Joint_b0/DIAGNOSIS.md` §4.

**Size:**
- About 0.01 such events per 30,000-sweep run at these settings.
- Each event is a σ spike lasting about 5 sweeps.
- Not material to any published number (E32 `REVIEW_J.md`).

**Use instead:** the stable inverse-Gaussian form with the 1e-100 floor, which is in `method/joint` (J), `method/individual` (I0), the harness sampler H, and E30 (`draw_z_e30`, no clamp).

## The published chains did not mix (E32; a finding against the published numbers, not the code)

**The stored diagnostics of these runs** (`experiments/joint_upper_levels/runs/VS_upper6_100seeds_Rdefaults_b001_20261002/analysis/interpretation_20261002/`):
- θ ESS 2–24 per 20,000 retained draws;
- coverage 0.32–0.50;
- an outside-box rate of 0.39–0.49.

**What replaces them:** the E30 floored-joint reruns replace these tables.
