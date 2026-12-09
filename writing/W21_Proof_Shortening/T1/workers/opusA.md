# W21 / T1 worker opusA: `RandLam/Main.lean`, `RandLam/Final.lean`

Build folder: `~/lean-build/w21/T1/opusA/lean`. The repository's `lean/` is not touched and nothing is committed.

## 1. Numbers (`leancount.py`)

| File | Code lines before → after | Code chars before → after | Check time before → after |
|---|---|---|---|
| `Main.lean` | 635 → **565** (−70, −11.0 %) | 22456 → **20823** (−7.3 %) | 12m09s → 1m57s (see the note) |
| `Final.lean` | 15 → 15 | 542 → 542 | unchanged |
| **Total** | 650 → **580** | 22998 → **21365** | |

Timing note: the 12-minute baseline was measured while the PC was at 100 % CPU. Under the same load, the new file checked in 2m38s with `maxHeartbeats` still set and in 2m48s without it, so it is not slower. The longest line is still 105 characters; both lines over 100 were already in the original file.

`set_option maxHeartbeats 600000` is **removed**, and `rand_main_unit_of_interfaces` checks within the default limit.

The file also gains a new public lemma, `outKn_posterior_bound` (C1(a)). It lets T2 delete about 200 code lines from `RandLamJoint/SupNorm.lean`.

## 2. What changed

- **C1(a): new public lemma `outKn_posterior_bound`.** The "mass outside K_n" step (`pf:eq:den`, `pf:eq:out`) moves out of `rand_main_unit_of_interfaces` into this lemma, and the main theorem now uses it.
  - What moved: the denominator and localization obtains, the radial and log thresholds, the bounds on P(Ω_Eᶜ) and P(Ω_Gᶜ), `hD_le`, `hD0`, `hDtop`, `hnum_out` and `hpost_Q`.
  - Its conclusion contains T2's requested statement, with the probability bound written as `c * ((n : ℝ) * epsSq (k + 1) n)⁻¹` (T2 rewrites it with `Asym.massRate_eq_inv`).
  - It also returns what the main theorem needs: `C_E` (as `∃ CE`), `k + 1 < n`, `sup_{K_n} ‖δ‖_∞ ≤ s0`, and the evidence bound `denomBound k n CE ≤ ∫⁻ …` on Ω.
  - It takes the interfaces as arguments, so T2 calls `outKn_posterior_bound mixture_interface denominator_interface localization_interface …`.
  - Inside the proof, c = C_Ω + 64/f̲², so the paper constants `5/(4x)` and `64/(f̲² n ρ_n²)` are unchanged.
- **`rand_main_unit_of_interfaces`.**
  - It uses the lemma; `good` is now Ω ∩ Ω_ζ, and `Cbad` becomes `Cout + Cscore`.
  - The eleven `le_max…` threshold lines are replaced by `simp only [max_le_iff] at hn₀` plus one `obtain`.
  - `hM1` is now one line (`le_add_of_nonneg_right (by positivity)`), and `hX` is one line (`div_le_iff₀'`).
  - The unused lets `bad`, `Aout`, `hE`, `hGsub`, `hZsub`, `hbad`, `hZ_meas` and `hbad_eq` are gone.
  - `maxHeartbeats` is removed.
- **Posterior ≤ Q step** (in the new lemma): `ENNReal.div_le_of_le_mul'` replaces the `inv_mul_cancel_left` chain. It is the same division of the numerator bound by the evidence bound, with no need for D ≠ 0 or D ≠ ∞.
- **`denomBound_ne_zero` and `denomBound_ne_top`**: two new private lemmas that replace three inline copies of these facts.
  - In `shell_ratio_bound` they replace `hV0`, `hVt`, `hp`, `hD` and `hDt`.
  - The copy in the main theorem disappeared with the refactor.
- **`measurableSet_farSet`**: now `unfold` plus `Continuous.measurable (by fun_prop)`.
- **`measurableSet_Eshell`**: the coordinate bound now uses `fun_prop`.
- **`measurable_eval`**: deleted; it was just `measurable_pi_apply`.
- **`measurable_score`**: inlined into `measurableSet_OmegaZeta`, using the public `measurable_scoreZ`.
- **`measurableSet_OmegaZeta`**: shorter; its `tScore` coordinates now come from `continuous_dot`.
- **`ae_ge_ell`**: one `measure_mono_null` term replaces the `hsub` block.
- **`denomBound_le_window`**: `rw [← hx]` inside the calc removes the auxiliary `hwin'`.
- **`score_constant_bound`**: `gcongr` plus `linarith` replaces the three hand-written `div_le_div` bounds. The unused hypothesis `hr` is dropped; the lemma is private.
- **`farSet_subset_shells`**: `hpos` is now one line.
- **C1(b)**: `measurableSet_Aout`, `ae_ge_ell`, `denomBound_le_window` and `local_ratio_bound` are no longer `private`. Their names and statements are unchanged; the statements are in §6.

**Same assumptions, same proof (BRIEF item 6):**
- No public statement and no interface hypothesis changed. `rand_main_unit_of_interfaces` keeps its exact statement.
- Every step keeps its mathematical argument. The changes are factoring a step out, using Mathlib tactics or lemmas for the same step, and deleting dead code.
- **Route changes: none.**

## 3. What did not work

- **`hFmeas` in `shell_ratio_bound`.** Replacing the `by_cases` with `simp [F, Set.indicator_apply]` leaves the goal unsolved, so I reverted it.
- **`hRad₂` in `local_ratio_bound`.** A `convert … using 1` with `ring_nf` fails, because let-bound names (`ρ`, `r`, `x`) and raw expressions do not normalise together. The explicit `hleft`/`hright` version stays.
- **Not attempted:**
  - `dyadic_decay`, and the rest of `local_ratio_bound` and `shell_ratio_bound`: what is left there is algebra; I saw nothing shorter that keeps the same steps.
  - The `Nat.find` dyadic-index construction in `farSet_subset_shells`: Mathlib's `exists_nat_pow_near` has the strict and non-strict inequalities the other way round from `Eshell`.
- The last pass saved under 2 %, so I stopped.

## 4. Cross-file ideas (for the lead)

- **T2 side of C1.** `RandLamJoint/SupNorm.lean` can delete `rj_measurableSet_Aout`, `rj_ae_ge_ell`, `rj_denomBound_le_window` and `rj_local_ratio_bound`. It can also delete the body of `sup_norm_unit_interface` from the `denominator_interface` obtain to `hpost_Q`, using `outKn_posterior_bound` (plus `Asym.massRate_eq_inv` for the probability form). SupNorm must import `BQTF.RandLam.Main`.
- **Duplicate measurability lemmas.**
  - `Main.measurableSet_farSet` = `Reduction.rl_measurableSet_farSet`, which is already public. `Main` does not import `Reduction`; if the lead makes one of them the shared copy, the other can go.
  - `Main.measurableSet_Eshell` = `Shells.measurableSet_shell` (private).
  - `Main.measurableSet_OmegaZeta` = `Shells.measurableSet_shell_score` (private). The `measurable_score` part is identical to `Shells.measurable_score_vector`.
  - If `Shells.lean` exports one copy of each (Main does not import Shells today, but both import `Interfaces`; `Interfaces` itself is frozen), about 20 code lines go.
- **`denomBound_ne_zero` and `denomBound_ne_top`** (private here) would also serve `SupNorm` if T2 keeps any `hD0`/`hDtop`. With `outKn_posterior_bound` it does not need them.
- **Paper.** No change is implied: the Lean refactor follows the paper's own structure, since Lemma `pf:lem:sup` already cites `pf:eq:den` and `pf:eq:out` and does not reprove them.

## 5. Final build and grep

```
✔ [8988/8989] Built BQTF.RandLam.Main (89s)
✔ [8989/8989] Built BQTF.RandLam.Final (52s)
Build completed successfully (8989 jobs).
```
The only warnings in the log are older ones in other files (for example `BQTF/Shift/PrekopaLaplace.lean`); none are in `Main.lean`.

`grep -nE "sorry|admit|axiom|native_decide|set_option" BQTF/RandLam/Main.lean BQTF/RandLam/Final.lean` finds nothing (exit 1); the one `set_option` that was there is removed.

## 6. Final statements of the now-public lemmas (for COORDINATION.md C1)

All five are in `namespace BQTF.RandLam`, file `BQTF/RandLam/Main.lean`.

```lean
theorem measurableSet_Aout (k n : ℕ) (κ : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet {θ : Fin n → ℝ | θ - θs ∉ Kn k n κ}

theorem ae_ge_ell {G : Measure ℝ} {ℓ : ℝ}
    (hpos : G (Set.Iic 0) = 0) (hsupp : G (Set.Ioo 0 ℓ) = 0) :
    ∀ᵐ lam ∂G, ℓ ≤ lam

theorem denomBound_le_window {k n : ℕ} {κ κ' B₁ CD : ℝ} {G : Measure ℝ}
    (hn : 0 < n)
    (hwin : ENNReal.ofReal (Real.exp (-(B₁ * (n : ℝ) ^ (1 / (2 * k + 2 : ℝ))))) ≤
      G (window κ κ' k n)) :
    denomBound k n (CD + B₁) ≤ G (window κ κ' k n) * denomBound k n CD

theorem local_ratio_bound {k n : ℕ} {fl CE : ℝ}
    (hn : 0 < n) (hfl : 0 < fl)
    (hρ : 0 < Real.sqrt (rhoSq (k + 1) n))
    (hR₁ : 2 * Real.sqrt n * Real.sqrt (rhoSq (k + 1) n) /
        (fl / 4 * n * rhoSq (k + 1) n) ≤
      Real.sqrt n * Real.sqrt (epsSq (k + 1) n) / 2)
    (hCE : CE * ((n : ℝ) * epsSq (k + 1) n) ≤ (fl / 4 * n * rhoSq (k + 1) n) / 4)
    (hR₂ : (Real.sqrt n * Real.sqrt (rhoSq (k + 1) n)) ^ (k + 1) *
        Real.exp (CE * ((n : ℝ) * epsSq (k + 1) n)) ≤
      (Real.sqrt n * Real.sqrt (epsSq (k + 1) n) / 2) ^ (k + 1) * Real.exp (n / 8)) :
    Vr (k + 1) * ENNReal.ofReal (((k + 1).factorial : ℝ) *
      ((2 * Real.sqrt n * Real.sqrt (rhoSq (k + 1) n) /
          (fl / 4 * n * rhoSq (k + 1) n)) ^ (k + 1) *
          Real.exp (-(fl / 4 * n * rhoSq (k + 1) n) / 2) +
        (Real.sqrt n * Real.sqrt (rhoSq (k + 1) n)) ^ (k + 1) *
          Real.exp (-(n / 4 : ℝ))))
      ≤ denomBound k n CE *
          ENNReal.ofReal (((k + 1).factorial : ℝ) *
            (Real.exp (-(fl * n * rhoSq (k + 1) n / 16)) + Real.exp (-(n / 8 : ℝ))))

theorem outKn_posterior_bound (hMix : MixtureInterface) (hDen : DenominatorInterface)
    (hLoc : LocalizationInterface) (k : ℕ) (hk : 1 ≤ k) (κ κ' B₁ L fl fu Vb : ℝ)
    (hκ : 0 < κ) (hκ' : κ ≤ κ') (hB₁ : 0 ≤ B₁) (hL : 0 < L) (hfl : 0 < fl) :
    ∃ CE c : ℝ, 0 < CE ∧ 0 < c ∧ ∀ n₁ : ℕ, ∃ N : ℕ,
      ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
        ∀ n, N ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
          ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
            k + 1 < n ∧ (∀ δ ∈ Kn k n κ, ∀ i, |δ i| ≤ s0 L fl fu) ∧
            ∃ Ω : Set (Fin n → ℝ), MeasurableSet Ω ∧
              Measure.pi μ Ωᶜ ≤ ENNReal.ofReal (c * ((n : ℝ) * epsSq (k + 1) n)⁻¹) ∧
              ∀ y ∈ Ω, denomBound k n CE ≤ ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂(G n) ∧
                randPosterior τ 1 (G n) k n y {θ | θ - θs ∉ Kn k n κ} ≤
                  ENNReal.ofReal (((k + 1).factorial : ℝ) *
                    (Real.exp (-(fl * n * rhoSq (k + 1) n / 16)) + Real.exp (-(n / 8 : ℝ))))
```

New public name: `outKn_posterior_bound`. A grep over `lean/` shows no other declaration with any of these five names. `SupNorm`'s copies are all `rj_`-prefixed, so there is no clash.
