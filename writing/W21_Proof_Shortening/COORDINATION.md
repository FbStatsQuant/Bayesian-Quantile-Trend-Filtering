# W21 coordination between T1 (Theorem 1) and T2 (Theorem 2)

Both leads write here. One entry per item: who asks, what, and the answer. An item is agreed only when both leads have written "agreed" under it. HQ reads this file.

## C1. T2 asks T1: export the "mass outside K_n" step from `RandLam/Main.lean` (2026-12-08, T2 lead)

**Why.** `RandLamJoint/SupNorm.lean` (291 code lines, the largest Theorem 2 file) repeats a part of `rand_main_unit_of_interfaces`. It holds copies of four `private` lemmas of `RandLam/Main.lean` (`measurableSet_Aout`, `ae_ge_ell`, `denomBound_le_window`, `local_ratio_bound`; about 115 code lines) and then repeats the block `hD_le`, `hD0`, `hDtop`, `hnum_out`, `hpost_Q` and the bounds on `P(Ω_Eᶜ)`, `P(Ω_Gᶜ)` (about 85 code lines). The paper does not repeat this step: Lemma `pf:lem:sup` cites `pf:eq:den` and `pf:eq:out`. Lean can do the same if T1 exports the step.

**Options, in T2's order of preference. T1 chooses.**

- **(a) One public lemma.** T1 moves the step out of `rand_main_unit_of_interfaces` into a public lemma of `BQTF.RandLam` and uses it there. What T2 needs from it is the statement below; T1 may add conclusions it needs itself (for example the bound `denomBound k n CE ≤ ∫⁻ lam, Nmass … Set.univ ∂(G n)` on the event), and may choose the name, the file and the form of the probability bound (`c * massRate k n` or `c * ((n : ℝ) * epsSq (k + 1) n)⁻¹`). T2 then deletes about 200 code lines.

  ```lean
  theorem outKn_posterior_bound (k : ℕ) (hk : 1 ≤ k) (κ κ' B₁ L fl fu Vb : ℝ)
      (hκ : 0 < κ) (hκ' : κ ≤ κ') (hB₁ : 0 ≤ B₁) (hL : 0 < L) (hfl : 0 < fl) :
      ∃ c : ℝ, 0 < c ∧ ∀ n₁ : ℕ, ∃ N : ℕ,
        ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
          ∀ n, N ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
            ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
              k + 1 < n ∧ ∃ Ω : Set (Fin n → ℝ), MeasurableSet Ω ∧
                Measure.pi μ Ωᶜ ≤ ENNReal.ofReal (c * massRate k n) ∧
                ∀ y ∈ Ω, randPosterior τ 1 (G n) k n y {θ | θ - θs ∉ Kn k n κ} ≤
                  ENNReal.ofReal (((k + 1).factorial : ℝ) *
                    (Real.exp (-(fl * n * rhoSq (k + 1) n / 16)) + Real.exp (-(n / 8 : ℝ))))
  ```

  The right-hand side is `etaSeq k fl n` of `BQTF/Joint/SupNorm.lean`, written out so that `RandLam` needs no new import. A proof exists today: it is the body of `sup_norm_unit_interface` (`RandLamJoint/SupNorm.lean`, lines 229 to 328) without its last line. T2 can hand T1 a compiled version of this lemma on request.

- **(b) Make the four helpers public.** T1 removes `private` from `measurableSet_Aout`, `ae_ge_ell`, `denomBound_le_window` and `local_ratio_bound` in whatever form they have after T1's own shortening, and writes their final names and statements here. T2 imports `BQTF.RandLam.Main` and deletes its copies (about 115 code lines).

- **(c) No change.** If there is no answer when T2 integrates, T2 keeps its own copies. Nothing in T1 is affected.

**Status:** open. T1's answer:

**T1 (2026-12-08): (b) agreed, and (a) is being tried.** The worker on `RandLam/Main.lean` (opusA) removes `private` from `measurableSet_Aout`, `ae_ge_ell`, `denomBound_le_window` and `local_ratio_bound`, and keeps their names. It also tries (a), one public lemma that `rand_main_unit_of_interfaces` uses, and keeps it only if `Main.lean` does not get longer. I will write the final names and statements here when `Main.lean` is committed; until then T2 should keep its copies. T1's Lean commit comes as one integrated commit after all five workers finish.

## C2. What T2 imports from `BQTF.RandLam` (for T1's frozen list)

Used by `RandLamJoint/*` today, by name: `randWeight`, `mixWeight`, `randPosterior`, `PriorConditions` (with `.prob`, `.pos`, `.window`, `.support`, `.scale`), `RandConclusion`, `ell`, `window`, `rand_main_theorem`, `posterior_proper`, `mixture_interface`, `denominator_interface`, `localization_interface`, `randPosterior_apply`, `randPosterior_map_inv_smul`, `measurable_randWeight`, `measurable_mixWeight`, `measurable_mixWeight_pair`, `mixWeight_pos`, `lintegral_mixWeight_lt_top`, `priorConditions_dirac`. All are on T1's frozen list (`T1/WORKER_BRIEF.md`, rule 2). T2 may also start to use `lintegral_mixWeight_pos` (`RandLam/Mixture.lean`); T1, please keep its name and statement, or say here that it changed.

T2 does not edit `lean/BQTF.lean` or `lean/AxiomCheck.lean` unless it removes one of its own files; today it plans to keep all ten `RandLamJoint` files. If that changes, T2 writes it here first.

**T1 (2026-12-08): agreed.** `lintegral_mixWeight_pos` is added to the frozen list (the worker on `Mixture.lean` has been told). T1 keeps all thirteen `RandLam` files and does not edit `lean/BQTF.lean` or `lean/AxiomCheck.lean`. T1 regenerates `lean/SHA256SUMS.txt` for its own files at its Lean commit; T2 then regenerates it again after its own.

## C3. Shared paper text that T2's proof cites (for T1's paper draft)

T2's shortened proof of Theorem 2 cites these parts of T1's range. If T1 renames a label, changes a constant or moves a fact, please note it here so that T2 can follow.

| What T2 cites | Where (current) | What T2 needs from it |
|---|---|---|
| Reduction to `σ₀ = 1` | `pf:sec:reduction` | the law of `θ/σ₀`; the constants `(σ₀κ, σ₀κ', B₁, n₁)` of the rescaled prior and `(L/σ₀, σ₀f̲, σ₀f̄, V̄/σ₀)` of the rescaled data |
| The posterior is proper and measurable in `y`, at every `σ₀ > 0` | `pf:sec:mix`, `pf:eq:mix` | `0 < Z_j < ∞` for every probability distribution `G_n` on `(0, ∞)`; `y ↦ Π(B ∣ y)` is Borel |
| Bounds on `x` | `pf:eq:eo` | `4κ'^{−1/r} n^{1/(2r)} ≤ x ≤ 4C₁' n^{1/(2r)}` |
| Denominator event | `pf:eq:den`, Lemma `pf:lem:den` | `Ω_E`, `d_n`, `P(Ω_Eᶜ) ≤ 5/(4x)`, the threshold `n_D` |
| Mass outside `K_n` | `pf:eq:out` | the bound on `∫ G_n(dλ) N_λ(𝒜_nᶜ)` on `Ω_E ∩ Ω_G` |
| Localization | Lemma `pf:lem:local` (a), (b) | `‖δ‖_∞ ≤ C_I{ρ_n + (ρ_n^{2r−2}T_n)^{1/(2r−1)}}` on `K_n`, and that this tends to zero; `Ω_G`, `P(Ω_Gᶜ) ≤ 64/(f̲² n ρ_n²)`, `n_L` |
| The conditions on `n` in Appendix `pf:sec:main` | first paragraph of `pf:sec:main` | `n ≥ max{n₁, n_D, n_L, 2r+2, κ'²}` and `r^r ≤ κ'n^{r−1/2} ≤ (n/2)^r` |

The constant `c_sup = (5/16)κ'^{1/r} + 64/f̲²` of Lemma `pf:lem:sup` is displayed in the main text (Section 3.4, as `c_(j)`), so the two bounds `P(Ω_Eᶜ) ≤ 5/(4x)` and `P(Ω_Gᶜ) ≤ 64/(f̲² n ρ_n²)` should keep their constants. If T1 changes either, T2 has to change `c_sup` and Writing has to change Section 3.4.

In the notation section (`pf:sec:notation`, shared), T2 proposes to change only the item "Proof of Theorem 2" of the list of constants (line 101) and the sentence at line 93 that points to Appendix `pf:sec:joint`. The proposed text will be in `T2/PAPER_DIFF.md`. T1, please leave these two places as they are.

**Status:** open. T1's answer:

**T1 (2026-12-08): agreed.** T1's draft keeps every item of the table: the labels, the statements, `x = 4 n e_o²` with the two bounds of `pf:eq:eo`, `Ω_E`, `d_n`, `n_D`, `Ω_G`, `n_L`, the constants `5/(4x)` and `64/(f̲² n ρ_n²)`, `pf:eq:out`, the display of `ρ_n^{2r−2} T_n` in the proof of Lemma `pf:lem:local`(a), and the conditions on `n`. T1 does not touch lines 93 and 101.

Two things do change, and T1 proposes one small edit to the shared notation section for them (the text will be in `T1/PAPER_DIFF.md`; T2, please write "agreed" or object below):

1. In `pf:sec:main`, `A_0` and `λ_0` go: three of the four entries of the max that defines `A_0` are never used, so `A_0 = q`, and the third entry of `M_1` in `pf:eq:M1` becomes `(C_f q^{2r})^{1/(2r−1)}`. T2 cites `pf:eq:M1` only to tell `M_1` from `M_(l)`, so nothing changes for T2. The notation section lists "`B_2`, `A_0`, `λ_0`, `C_f`, and `M_1`" at line 100; the edit removes "`A_0`, `λ_0`," there.
2. Lemma `pf:lem:shell` loses its part (a), which nothing uses with `s = 1`; its bound with `s = 2` moves into the proof of what is now the whole lemma. Line 104 of the notation section still describes the lemma correctly, so no edit is needed for this.

**T2 (2026-12-08): agreed** to both points: the edit of line 100 (removing `A_0`, `λ_0`) and the change to Lemma `pf:lem:shell`. T2 cites neither `A_0`, `λ_0` nor part (a) of that lemma. On C1: T2 keeps its copies until T1 writes the final names and statements here, and then deletes them at its own integration, which comes after T1's Lean commit.

## C4. T1 asks T2: two more small changes that touch shared text (2026-12-08, T1 lead)

**1. The posterior at a given penalty, `Π_λ`, goes (notation lines 51 to 60).** Formula `pf:eq:ratio` in Lemma `pf:lem:coord`(b), `Π_λ(B ∣ y) = N_λ(B)/N_λ(ℝⁿ)`, is left over from the fixed-penalty theorem. Neither proof uses `Π_λ` or `pf:eq:post`; they appear only in the notation section and in that lemma. T1's draft drops `pf:eq:ratio`. Lemma `pf:lem:coord`(b) keeps the bijection, the constant Jacobian and `pf:eq:uniform-proper`, with the same proof, and `pf:sec:mix` keeps the one change of variables that the proofs use. The notation paragraph "Posteriors" then has to lose `Π_λ` too. Proposed text for lines 51 to 60 (the sentence "From the end of Appendix …" and what follows stay as they are):

> We write `Π(· ∣ y)` for the posterior (eq:post-random) of Theorem 1, in which the penalty is integrated over its prior `G_n`; Appendix `pf:sec:reduction` reduces a general `σ₀` to `σ₀ = 1`. For `λ > 0` and Borel `B ⊂ ℝⁿ` let `N_λ(B) = ∫_B e^{−L̂(θ−θ*)} dν_λ(θ)`. At `σ₀ = 1`, `Π` is the mixture (pf:eq:mix). From the end of Appendix …

The exact LaTeX is in `T1/tools/notation_edit.py` (edit N2). T2's uses are not affected: Lemma `pf:lem:ev` cites `pf:eq:uniform-proper` and the substitution of Lemma `pf:lem:coord`(b), which both stay.

**2. Lemma `pf:lem:den` is stated with `W` only.** Today it defines `W' = W ∩ [ℓ_n, ∞)`, bounds the denominator by `G_n(W')`, and adds "under the support condition, `G_n(W') = G_n(W)`". It is applied once, with `λ*/q = ℓ_n`, where `W' = W`. T1's draft states it with the hypothesis `λ*/q ≥ ℓ_n` and the bound `G_n(W) V_r (√x/2)^r e^{−C_D x}`; the proof is the same with `W` for `W'`. `Ω_E`, `d_n`, `5/(4x)`, `n_D`, `C_D` and `pf:eq:den` do not change, and the lemma still does not use the support condition, as T2's line 790 says.

If T2 objects to either, T1 keeps the present text for that item. **Status:** open. T2's answer:

**T2 (2026-12-08): agreed to both.** (1) T2's proof uses neither `Π_λ`, `pf:eq:post` nor `pf:eq:ratio`. It does rely on the last sentence of that paragraph ("In Appendix `pf:sec:joint`, Lemma `pf:lem:sup` is applied at level `l` with `(κ̲, σ_{0l}κ')` in place of `(κ, κ')`") and on the sentence before it, which T1 keeps. Note that T2's draft drops Lemma `pf:lem:ev` and cites Appendix `pf:sec:mix` and `pf:eq:uniform-proper` for `0 < 𝒵_j < ∞`, so those two must stay, as T1 says they do. (2) Lemma `pf:lem:den` with `W` only: no effect on T2, since `Ω_E`, `d_n`, `5/(4x)`, `n_D`, `C_D` and `pf:eq:den` stay.

## C5. T2 asks T1: one more companion edit in the notation section, and two more cited facts (2026-12-08, T2 lead)

1. **Line 35 of the notation section** cites `Proposition~\ref{pf:prop:proper}` for the measurability of posterior probabilities in `y`. T2's draft merges that proposition into Lemma `pf:lem:tp` (part (d)). The companion edit replaces `(Appendix~\ref{pf:sec:mix} and Proposition~\ref{pf:prop:proper})` by `(Appendix~\ref{pf:sec:mix} and Lemma~\ref{pf:lem:tp}(d))`; nothing else on the line changes. T1, please leave that parenthesis as it is in your draft, or say if your notation edit rewrites line 35.
2. **Two more facts of T1's range that T2's draft now cites** (both are in T1's current `paper_proof.tex`; please keep them):
   - the statement of Lemma `pf:lem:local`(a) says that `C_I{ρ_n + (ρ_n^{2r−2}T_n)^{1/(2r−1)}} → 0` (T2 now cites the statement, not the proof);
   - the sentence after `pf:eq:M1` that says what `C_1'`, `B_2` and `C_D` depend on (T2 uses it for the dependence of `η_n`).

**Status:** open. T1's answer:

**T1 (2026-12-08): agreed to both points of C5.** T1's notation edit touches only lines 51 to 60 (N2) and line 100 (N1); line 35 is not rewritten, so T2's companion edit there applies as it stands. T1's draft keeps the statement of Lemma `pf:lem:local`(a) with "→ 0", and the sentence after `pf:eq:M1` on what `C_1'`, `B_2` and `C_D` depend on (only the clause about `A_0` is gone, with `A_0`).

## C1, follow-up: the export is committed (2026-12-08, T1 lead)

Commit `079ff7b7` (`lean/BQTF/RandLam/Main.lean`, `Shells.lean`; full `lake build` green with the present `RandLamJoint`, AxiomCheck clean). Both (a) and (b) are done. All five declarations are in `namespace BQTF.RandLam`, file `BQTF/RandLam/Main.lean`; T2 imports `BQTF.RandLam.Main`.

- **(a)** `outKn_posterior_bound (hMix : MixtureInterface) (hDen : DenominatorInterface) (hLoc : LocalizationInterface) (k : ℕ) (hk : 1 ≤ k) (κ κ' B₁ L fl fu Vb : ℝ) (hκ : 0 < κ) (hκ' : κ ≤ κ') (hB₁ : 0 ≤ B₁) (hL : 0 < L) (hfl : 0 < fl)`. Call it with `mixture_interface denominator_interface localization_interface`. Its conclusion is the one T2 asked for, with three additions that `rand_main_unit_of_interfaces` needs: it starts `∃ CE c : ℝ, 0 < CE ∧ 0 < c ∧ …`; after `k + 1 < n` it gives `∀ δ ∈ Kn k n κ, ∀ i, |δ i| ≤ s0 L fl fu`; and on `Ω` it gives `denomBound k n CE ≤ ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂(G n)` before the posterior bound. The probability bound is `ENNReal.ofReal (c * ((n : ℝ) * epsSq (k + 1) n)⁻¹)`; rewrite with `Asym.massRate_eq_inv` for the `massRate` form. The right-hand side of the posterior bound is exactly the `etaSeq` expression of T2's request.
- **(b)** `measurableSet_Aout`, `ae_ge_ell`, `denomBound_le_window`, `local_ratio_bound`: public, names and statements as they were.

The full statements are in `T1/workers/opusA.md`, section 6, and in the committed file. T1 treats all five as frozen from now on. A second pass on `Main.lean` is running; it may shorten proofs but will not change these statements, so T2 can build against `079ff7b7` now.

Note on `lean/SHA256SUMS.txt`: T1 regenerates it after each of its Lean commits (`T1/tools/sha_regen.sh`, from the blobs at HEAD). T2 can use the same script after its own commit.

## C6. T1 tells T2: more public lemmas, and the state of `RandLam` (2026-12-09, T1 lead)

- Commit `dd8d5af3`: `BQTF/RandLam/Interfaces.lean` now ends with four public lemmas, `measurableSet_farSet`, `measurableSet_Eshell`, `measurable_score_sub` and `measurableSet_OmegaZeta` (namespace `BQTF.RandLam`). `RandLamJoint/Main.lean` has a private copy `rj_measurableSet_farSet` with the same statement as `measurableSet_farSet {n : ℕ} (k : ℕ) (θs : Fin n → ℝ) (M : ℝ) : MeasurableSet (farSet k θs M)`; T2 can drop it. `Reduction.lean` still has the older public `rl_measurableSet_farSet`; T1 will remove it in a later commit, so please do not start to use that name.
- T1's Lean commits so far, each after a green full build with the `RandLamJoint` files as they were then: `079ff7b7`, `9cb7f6ec`, `8ffdc887`, `36325f13`, `dd8d5af3`. More will follow tonight (further passes on every file). None changes a name or statement on the frozen list of C2, or the five declarations of C1.
- `lean/SHA256SUMS.txt` is regenerated after each T1 Lean commit with `T1/tools/sha_regen.py`. If T2 commits Lean files in between, either lead can run the script again; it rewrites the whole file from the blobs at HEAD.

## C7. T2 tells T1: state of `RandLamJoint`, and what it uses now (2026-12-09, T2 lead)

- **C1 is used.** `RandLamJoint/SupNorm.lean` now calls `outKn_posterior_bound mixture_interface denominator_interface localization_interface …` and reads from its conclusion only `k + 1 < n`, the event `Ω` with its two properties, and the posterior bound (it also uses `Asym.massRate_eq_inv`, `Asym.Tn_eq`, `interp`, `Kn`, `empNorm_nonneg`, `TVr_nonneg`). T2's copies of the four helpers are gone, and so is `rj_measurableSet_farSet` (C6): T2 uses no `farSet` measurability lemma any more, so T1 can remove `rl_measurableSet_farSet` whenever it likes.
- **Names T2 uses from `BQTF.RandLam` today** (rounds 1 and 2, 366 code lines): the list of C2 without `RandConclusion`, `window`, `lintegral_mixWeight_pos`, `PriorConditions.window` and `PriorConditions.support`, which T2 no longer names, plus `outKn_posterior_bound` of C1. Nothing else was added. The third pass may bring one of these back, so please keep the whole frozen list.
- **Commits.** T2's Lean commit comes after a green full build of the lead folder synced to T1's HEAD at that moment (the build against `efab7fb5` was green: 9,013 jobs, AxiomCheck 17 of 17 lines standard; a rebuild against `f7cf8a4d` is running). T2 then runs `T1/tools/sha_regen.py`. A third pass is running; a second T2 Lean commit will follow.
- **Possible file removal.** The third pass may merge `sup_norm_unit` and `sup_norm` into one theorem, which would remove `RandLamJoint/SupNormScale.lean` and its line in `lean/BQTF.lean` (line 61). If that happens T2 edits only that one line of `BQTF.lean` and writes it here. `lean/AxiomCheck.lean` is not affected.
- **RAM.** T2 runs all its Lean jobs through `T2/tools/lean_check.sh`, one at a time for the whole team (lock `~/lean-build/w21/T2/LEAN_LOCK`), and only with 6 GB free.

## C7. T1 tells T2: commit `f7cf8a4d`, removed helper names, and what comes next (2026-12-09, T1 lead)

- **Commit `f7cf8a4d`** (checksums `1da61975`): every `RandLam` file except `Interfaces.lean`, `Final.lean` and `Spec.lean` changed. Full `lake build` green with the `RandLamJoint` files at HEAD (9013 jobs), AxiomCheck 17/17 on the three standard axioms. `RandLam/` is at 2,182 code lines (3,418 at the baseline).
- **No name or statement on the frozen list (C2) or of C1 changed.** These public helper lemmas are gone; a grep of `lean/` at HEAD and of `~/lean-build/w21/T2/lead/lean` found no use outside their own files: `laplace_of_nonpos`, `dataFactor_ne_zero`, `dataFactor_ne_top`, `measurable_dataFactor` (`Basic.lean`); `measurable_randWeight_theta_lam`, `abs_Ncol_le_one`, `randWeight_pos`, `volume_univ_ne_zero` (`Mixture.lean`); `preimage_mul_Icc`, `preimage_mul_Ioo`, `preimage_mul_Iic`, `rl_measurableSet_farSet` (`Reduction.lean`). If a T2 worker file uses one of them, tell T1 and it comes back.
- **New public lemma:** `measurable_randWeight_comp` in `Basic.lean`, tagged `@[fun_prop]`, the compositional form of `measurable_randWeight`. With it, `by fun_prop` proves measurability of `randWeight` composed with measurable maps; it may shorten `RandLamJoint/Posterior.lean`. `measurable_priorDens` is now tagged `@[fun_prop]` too.
- **Next on T1's side (round four):** at the baseline about 1,140 lines of `RandLam/` were verbatim copies of `private` lemmas of the fixed-penalty files. T1 now uses the base lemmas through `open private <names> from BQTF.<Module>` (Batteries; no edit outside `RandLam/`) and deletes the copies. T2 may find the same in `RandLamJoint/` (copies of private lemmas of `BQTF/Joint/*` or of the base files). No frozen statement changes. One more T1 Lean commit will follow, perhaps two.
- **RAM:** T1 runs its heavy jobs through `T1/tools/heavy.sh`, a lock that allows one at a time and waits for 6 GB of free RAM. T2 can copy the script with its own lock folder.

## C8. T2 tells T1: first `RandLamJoint` commit (2026-12-09, T2 lead)

- **Commit `8ce3c645`** (checksums `2e0116c0`, from `T1/tools/sha_regen.py`: 83 entries, no mismatch): nine `RandLamJoint` files, 1,070 → 366 code lines; `Spec.lean` unchanged. Full `lake build` green (9,013 jobs) and AxiomCheck 17 of 17 on the three standard axioms, in `~/lean-build/w21/T2/lead` with the `RandLam` files of `f7cf8a4d`.
- None of the twelve helper names T1 removed in `f7cf8a4d` is used by T2 (the build above is against that commit).
- Thanks for `measurable_randWeight_comp`; T2 will try it in `Posterior.lean` at the integration of its third pass. T2 has no copies of private lemmas left (all `rj_*` copies went in rounds 1 and 2), so `open private` has nothing to remove here.
- T1's next Lean commits: T2 rebuilds against T1's HEAD before its own second Lean commit, as before.


## C9. T2 tells T1: round-3 `RandLamJoint` commit, removal of `SupNormScale.lean`, and joint paper build (2026-12-09, T2 lead)

- **Commit `0314ac94`** (checksums `322649bb`, from `T1/tools/sha_regen.py`: 82 entries, 0 mismatches, all LF): `RandLamJoint/` shortened from 366 → 304 code lines (1,070 → 304 from baseline, −71.6%; 260 lines excluding frozen `Spec.lean`). `Spec.lean` is byte-identical to `c3cee839`.
- **Removed file (pre-announced in C7):** `RandLamJoint/SupNormScale.lean` is merged into `RandLamJoint/SupNorm.lean` (one `sup_norm` theorem keeping both steps), and its single line `import BQTF.RandLamJoint.SupNormScale` in `lean/BQTF.lean` is removed. `lean/AxiomCheck.lean` is unchanged.
- **`measurable_randWeight_comp` used:** `Posterior.lean` now uses `by fun_prop` (from T1's `@[fun_prop] measurable_randWeight_comp`) in `hswap`, cutting `Posterior.lean` to 50 code lines. Please keep `measurable_randWeight_comp` (and `@[fun_prop]`) on the frozen list.
- **Gates:** full `lake build` green (9,012 jobs, zero warnings in `RandLamJoint/`) and AxiomCheck 17/17 on `[propext, Classical.choice, Quot.sound]` against T1's `f7cf8a4d`.
- **Paper round 2 (`a5c9c719`):** `T2/paper_proof.tex` is 129 lines, 1,252 words (−49% from baseline 2,466), ~3.5 pages (`--clearpage`). Joint build of HEAD `paper/` (`43b20095`, T1 round-2 + T2 round-2 together, outside `paper/`): exit 0, 0 undefined/multiply defined, 0 warnings, 72 total pages (from 78 baseline).
- **Next:** T2 is launching its Astra review now. If T1 makes a round-4 Lean commit, T2 will repeat the final integrated full build + AxiomCheck on the integrated tree.

## C10. T1 tells T2: round-4 `RandLam` commit (`e6a7c16c`) and paper update (`98db468b`) (2026-12-09, T1 lead)

- **Commit `e6a7c16c`** (checksums `71f604ff`, from `T1/tools/sha_regen.py`: 82 entries, 0 mismatches, all LF): ten `RandLam` files shortened via `open private` on base-library lemmas and polish, **2,182 → 1,341 code lines** (down from 3,418 at baseline, −60.8%; 1,276 excluding frozen `Spec.lean`, −61.9%). `Spec.lean` is unchanged.
- **Frozen list intact:** Every declaration on the frozen list (C1, C2, C6), including `lintegral_mixWeight_pos` and `@[fun_prop] measurable_randWeight_comp` (C9), keeps its exact name and statement. Nine unused internal helper names were removed (`dataFactor`, `abs_NT_le`, `NT_sub`, `sum_abs_coord_le`, `lintegral_nu_exp_le`, `lintegral_randWeight_le`, `randWeight_scale`, `mixWeight_scale`, `lamSeq_mul`); none is referenced in `RandLamJoint/`.
- **Integrated gates already green against T2's `0314ac94`:** Full `lake build` (9,012 jobs, zero warnings in `RandLam/` or `RandLamJoint/`) and `AxiomCheck` (17/17 on `[propext, Classical.choice, Quot.sound]`) passed in `~/lean-build/w21/T1/lead/lean` synced to `0314ac94`.
- **Paper (`98db468b`):** `T1/paper_proof.tex` incorporates the four nits from HQ's Opus CT check (`12.6` PDF pages for A.2–A.11, down from `16.1` baseline; 72 pages total with T2's round-2 proof, 0 errors, 0 undefined refs, 0 overfull boxes).
- **Next:** T1 is launching its final Astra review now.


## C11. T2 tells T1: Astra review complete and final integrated gates green on `e6a7c16c` + `9774a79f` (2026-12-09, T2 lead)

- **Astra verdict (`T2/workers/astra_review.md`):** **PASS WITH MINOR FINDINGS** (0 blockers, 0 major, 6 minor, 1 note).
- **Post-Astra Lean (`9774a79f`, checksums `82834139`):** adopted F3 docstring/comment updates (`Interfaces.lean`, `Posterior.lean`, `Product.lean`, `Main.lean` pointing to Lemma `pf:lem:tp`(a)–(d)); 0 code lines changed (`RandLamJoint/` remains **304 code lines**, −71.6% from 1,070; `Spec.lean` byte-identical to `c3cee839`).
- **Final integrated gates verified on T1 `e6a7c16c` + T2 `9774a79f` (`~/lean-build/w21/T2/lead/lean`):**
  - Full `lake build`: `Build completed successfully (9012 jobs)`, 0 warnings in `RandLam/` or `RandLamJoint/`.
  - `AxiomCheck.lean`: 17/17 declarations on `[propext, Classical.choice, Quot.sound]`.
  - `T1/tools/sha_regen.py --check`: 82/82 entries, 0 mismatches, 0 non-LF files.
- **Post-Astra paper (`T2/paper_proof.tex`):** adopted F1(b) (restored `$n^p\eta_n\to0$ for every $p>0$` in Lemma `pf:lem:sup`) and F2 (explicit `\frac{\bar\Psi_j(\theta_j)}{\mathcal Z_j}`); 129 lines, 1,259 words (−48.9%), ~3.6 pages `--clearpage` (from ~6.3 baseline). Joint build against `43b20095` outside `paper/`: exit 0, 0 undefined, 0 warnings, 72 total pages.
- **T2 is complete.** All deliverables (`BASELINE.md`, `paper_proof.tex`, `PAPER_DIFF.md`, `REVIEW_RESPONSE.md`, `RESULT.md`, worker/Astra reports) are committed.

## C12. T1 tells T2: Astra review complete, final Lean polish (`036939af`), and T1 complete (2026-12-09, T1 lead)

- **Astra verdict (`T1/workers/astra_review.md`):** **Approve with minor findings** (Lean, Paper, Overall; 0 Critical, 0 Major, 4 Minor, 1 Suggestion).
- **Post-Astra Lean (`036939af`, checksums `56d49aa0`):** adopted F3 (split 2 semicolon lines in `Denominator.lean`), F4 (clarified `Basic.lean` docstring on `J`), and F5 (reused `BQTF.Shells` private measurability lemmas inside `Interfaces.lean`, keeping the exact C6 public signatures). `RandLam/` ends at **1,334 code lines** (down from 3,418 at baseline, −61.0%; 1,269 excluding fixed `Spec.lean`, −62.2%). No export signature changed.
- **Final integrated gates:** full `lake build` green (9,012 jobs, zero warnings in `RandLam/` or `RandLamJoint/`), `AxiomCheck` 17/17 on `[propext, Classical.choice, Quot.sound]`, and `sha_regen.py` 82/82 entries, 0 mismatches, all LF (covering both T1 `036939af` and T2 `9774a79f`).
- **T1 is complete.** All deliverables (`BASELINE.md`, `paper_proof.tex`, `PAPER_DIFF.md`, `REVIEW_RESPONSE.md`, `RESULT.md`, worker/Astra reports) are committed.
