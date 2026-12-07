# Known issues: the Growth joint copy (FROZEN; HQ ruling on E32 C1, 2026-12-07)

**`Growth_Joint_PMALA_k2.R` is NOT used by the paper.**
- The paper's growth figures come from independent per-level fits (`data_application.tex:58, 65`: b0 = √G, 6,000/1,000 sweeps).
- This copy produced only `results_joint_k2/`.

**Do not edit it. Do not copy code from it.**

## z draw inexact for |y − θ| below about 1e-8 (E32 finding C1)

**Where:** `Growth_Joint_PMALA_k2.R:179–189`.

**The defect:**
- The draw is the textbook inverse-Gaussian root with an |e| floor of 1e-10.
- When |y_i − θ_i| ≲ 1e-8, the root cancels to x ≤ 0, so z_i lands on the 1e4 clamp instead of being drawn from its conditional.
- This is the defect documented in `engineering/E13_Joint_b0/DIAGNOSIS.md` §4.

**Size:** about 1 event per 30,000-sweep run at σ ≈ 1.9 cm. Each event is a σ spike lasting about 5 sweeps.

**Use instead:** the stable inverse-Gaussian form with the 1e-100 floor, which is in `method/joint`, `method/individual`, the harness sampler H, and E30 (`draw_z_e30`).
