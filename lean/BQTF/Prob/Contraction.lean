import BQTF.Prob.Symmetrization

/-!
# Ledoux–Talagrand Rademacher contraction principle (Theorem 4.12)

Owner: Neon-B.

Proves both the one-sided (factor 1) and absolute-value (factor 2, symmetric finite index set)
Rademacher contraction inequalities for 1-Lipschitz functions `φ_i` vanishing at `0`.
-/

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal

noncomputable section

namespace BQTF.Prob

/-- Single-coordinate deterministic contraction step. -/
private lemma contraction_step {α : Type*} (T : Finset α) (hT : T.Nonempty)
    (a b : α → ℝ) (φ : ℝ → ℝ) (hφ : ∀ u v, |φ u - φ v| ≤ |u - v|) :
    (T.sup' hT (fun t => a t + φ (b t)) + T.sup' hT (fun t => a t - φ (b t))) / 2 ≤
      (T.sup' hT (fun t => a t + b t) + T.sup' hT (fun t => a t - b t)) / 2 := by
  obtain ⟨s, hsT, hs⟩ := Finset.exists_mem_eq_sup' hT (fun t => a t + φ (b t))
  obtain ⟨t, htT, ht⟩ := Finset.exists_mem_eq_sup' hT (fun t => a t - φ (b t))
  rw [hs, ht]
  have hlip : φ (b s) - φ (b t) ≤ |b s - b t| := le_trans (le_abs_self _) (hφ (b s) (b t))
  rcases le_total (b t) (b s) with hle | hle
  · rw [abs_of_nonneg (sub_nonneg.mpr hle)] at hlip
    have h1 : a s + b s ≤ T.sup' hT (fun u => a u + b u) :=
      Finset.le_sup' (f := fun u => a u + b u) hsT
    have h2 : a t - b t ≤ T.sup' hT (fun u => a u - b u) :=
      Finset.le_sup' (f := fun u => a u - b u) htT
    linarith
  · rw [abs_of_nonpos (sub_nonpos.mpr hle)] at hlip
    have h1 : a t + b t ≤ T.sup' hT (fun u => a u + b u) :=
      Finset.le_sup' (f := fun u => a u + b u) htT
    have h2 : a s - b s ≤ T.sup' hT (fun u => a u - b u) :=
      Finset.le_sup' (f := fun u => a u - b u) hsT
    linarith

private lemma measurable_finset_sup' {α β : Type*} [MeasurableSpace α]
    (T : Finset β) (hT : T.Nonempty) {f : β → α → ℝ} (hf : ∀ t ∈ T, Measurable (f t)) :
    Measurable (fun x => T.sup' hT fun t => f t x) := by
  classical
  induction hT using Finset.Nonempty.cons_induction with
  | singleton a =>
    simpa only [Finset.sup'_singleton] using hf a (Finset.mem_singleton_self a)
  | cons a s ha hs ih =>
    have hrew : (fun x => (s.cons a ha).sup' (Finset.cons_nonempty ha) fun t => f t x) =
        fun x => max (f a x) (s.sup' hs fun t => f t x) := by
      ext x
      rw [Finset.sup'_cons]
    rw [hrew]
    exact (hf a (Finset.mem_cons_self a s)).max
      (ih fun t ht => hf t (Finset.mem_cons_of_mem ht))

private lemma integrable_sup'_rademacher {n : ℕ} {α : Type*} (T : Finset α) (hT : T.Nonempty)
    (a : α → ℝ) (c : Fin n → α → ℝ) :
    Integrable (fun ξ : Fin n → ℝ => T.sup' hT fun t => a t + ∑ i, ξ i * c i t) (rademacher n) := by
  let M : ℝ := T.sup' hT fun t => |a t| + ∑ i : Fin n, |c i t|
  have hmeas : Measurable (fun ξ : Fin n → ℝ => T.sup' hT fun t => a t + ∑ i, ξ i * c i t) :=
    measurable_finset_sup' T hT fun t _ =>
      measurable_const.add (Finset.measurable_sum _ fun i _ => (measurable_pi_apply i).mul measurable_const)
  refine Integrable.of_bound hmeas.aestronglyMeasurable M ?_
  filter_upwards [ae_rademacher_eq_neg_one_or_one n] with ξ hξ
  rw [Real.norm_eq_abs, abs_le]
  have hpt : ∀ t ∈ T, |a t + ∑ i, ξ i * c i t| ≤ M := fun t ht => by
    calc |a t + ∑ i, ξ i * c i t|
        ≤ |a t| + |∑ i, ξ i * c i t| := abs_add_le _ _
      _ ≤ |a t| + ∑ i : Fin n, |ξ i * c i t| := by gcongr; exact Finset.abs_sum_le_sum_abs _ _
      _ = |a t| + ∑ i : Fin n, |c i t| := by
          congr 1; refine Finset.sum_congr rfl fun i _ => ?_
          rw [abs_mul]; rcases hξ i with h | h <;> simp [h]
      _ ≤ M := Finset.le_sup' (f := fun u => |a u| + ∑ i : Fin n, |c i u|) ht
  constructor
  · obtain ⟨t0, ht0⟩ := id hT
    have h1 := (abs_le.mp (hpt t0 ht0)).1
    exact le_trans h1 (Finset.le_sup' (f := fun t => a t + ∑ i, ξ i * c i t) ht0)
  · exact Finset.sup'_le hT _ fun t ht => (abs_le.mp (hpt t ht)).2

/-- Helper induction for Rademacher contraction with an additive baseline `a`. -/
private lemma rademacher_contraction_aux :
    ∀ (n : ℕ) {α : Type*} (T : Finset α) (hT : T.Nonempty)
      (a : α → ℝ) (x : Fin n → α → ℝ) (φ : Fin n → ℝ → ℝ)
      (_hφ : ∀ i u v, |φ i u - φ i v| ≤ |u - v|),
      ∫ ξ, (T.sup' hT fun t => a t + ∑ i : Fin n, ξ i * φ i (x i t)) ∂(rademacher n) ≤
        ∫ ξ, (T.sup' hT fun t => a t + ∑ i : Fin n, ξ i * x i t) ∂(rademacher n)
  | 0, _, T, hT, a, _, _, _ => by simp
  | n + 1, α, T, hT, a, x, φ, hφ => by
    let e : (Fin (n + 1) → ℝ) ≃ᵐ ℝ × (Fin n → ℝ) :=
      MeasurableEquiv.piFinSuccAbove (fun _ => ℝ) 0
    have he : MeasurePreserving e (rademacher (n + 1)) (rademacher1.prod (rademacher n)) :=
      measurePreserving_piFinSuccAbove (fun _ : Fin (n + 1) => rademacher1) 0
    have hes : MeasurePreserving e.symm (rademacher1.prod (rademacher n)) (rademacher (n + 1)) :=
      he.symm e
    let c2 : Fin (n + 1) → α → ℝ := fun i t => if i = 0 then x 0 t else φ i (x i t)
    let F1 : (Fin (n + 1) → ℝ) → ℝ :=
      fun ξ => T.sup' hT fun t => a t + ∑ i : Fin (n + 1), ξ i * φ i (x i t)
    let F2 : (Fin (n + 1) → ℝ) → ℝ :=
      fun ξ => T.sup' hT fun t => a t + ∑ i : Fin (n + 1), ξ i * c2 i t
    let F3 : (Fin (n + 1) → ℝ) → ℝ :=
      fun ξ => T.sup' hT fun t => a t + ∑ i : Fin (n + 1), ξ i * x i t
    have hF1_int : Integrable F1 (rademacher (n + 1)) :=
      integrable_sup'_rademacher T hT a (fun i t => φ i (x i t))
    have hF2_int : Integrable F2 (rademacher (n + 1)) :=
      integrable_sup'_rademacher T hT a c2
    have hF3_int : Integrable F3 (rademacher (n + 1)) :=
      integrable_sup'_rademacher T hT a x
    have hcomp_int : ∀ (F : (Fin (n + 1) → ℝ) → ℝ), Integrable F (rademacher (n + 1)) →
        ∫ ξ, F ξ ∂(rademacher (n + 1)) =
          ∫ p : ℝ × (Fin n → ℝ), F (e.symm p) ∂(rademacher1.prod (rademacher n)) := by
      intro F hF
      conv_lhs => rw [← hes.map_eq]
      rw [integral_map hes.measurable.aemeasurable (hes.map_eq.symm ▸ hF.aestronglyMeasurable)]
    -- Step A: contract coordinate 0
    have hstepA : ∫ ξ, F1 ξ ∂(rademacher (n + 1)) ≤ ∫ ξ, F2 ξ ∂(rademacher (n + 1)) := by
      have hi1 : Integrable (fun p => F1 (e.symm p)) (rademacher1.prod (rademacher n)) :=
        hes.integrable_comp_of_integrable hF1_int
      have hi2 : Integrable (fun p => F2 (e.symm p)) (rademacher1.prod (rademacher n)) :=
        hes.integrable_comp_of_integrable hF2_int
      rw [hcomp_int F1 hF1_int, hcomp_int F2 hF2_int,
        MeasureTheory.integral_prod_symm _ hi1, MeasureTheory.integral_prod_symm _ hi2]
      refine integral_mono hi1.integral_prod_right hi2.integral_prod_right fun ξ' => ?_
      rw [integral_rademacher1, integral_rademacher1]
      let base : α → ℝ := fun t => a t + ∑ j : Fin n, ξ' j * φ j.succ (x j.succ t)
      have hlhs1 : F1 (e.symm (-1, ξ')) = T.sup' hT fun t => base t - φ 0 (x 0 t) := by
        simp only [F1, e, MeasurableEquiv.piFinSuccAbove_symm_apply, base]
        refine Finset.sup'_congr hT rfl fun t _ => ?_
        rw [Fin.sum_univ_succ]; simp; ring
      have hlhs2 : F1 (e.symm (1, ξ')) = T.sup' hT fun t => base t + φ 0 (x 0 t) := by
        simp only [F1, e, MeasurableEquiv.piFinSuccAbove_symm_apply, base]
        refine Finset.sup'_congr hT rfl fun t _ => ?_
        rw [Fin.sum_univ_succ]; simp; ring
      have hrhs1 : F2 (e.symm (-1, ξ')) = T.sup' hT fun t => base t - x 0 t := by
        simp only [F2, e, MeasurableEquiv.piFinSuccAbove_symm_apply, base]
        refine Finset.sup'_congr hT rfl fun t _ => ?_
        rw [Fin.sum_univ_succ]; simp [c2, Fin.succ_ne_zero]; ring
      have hrhs2 : F2 (e.symm (1, ξ')) = T.sup' hT fun t => base t + x 0 t := by
        simp only [F2, e, MeasurableEquiv.piFinSuccAbove_symm_apply, base]
        refine Finset.sup'_congr hT rfl fun t _ => ?_
        rw [Fin.sum_univ_succ]; simp [c2, Fin.succ_ne_zero]; ring
      rw [hlhs1, hlhs2, hrhs1, hrhs2]
      linarith [contraction_step T hT base (x 0) (φ 0) (hφ 0)]
    -- Step B: contract remaining coordinates `1, ..., n` by IH
    have hstepB : ∫ ξ, F2 ξ ∂(rademacher (n + 1)) ≤ ∫ ξ, F3 ξ ∂(rademacher (n + 1)) := by
      have hi2 : Integrable (fun p => F2 (e.symm p)) (rademacher1.prod (rademacher n)) :=
        hes.integrable_comp_of_integrable hF2_int
      have hi3 : Integrable (fun p => F3 (e.symm p)) (rademacher1.prod (rademacher n)) :=
        hes.integrable_comp_of_integrable hF3_int
      rw [hcomp_int F2 hF2_int, hcomp_int F3 hF3_int,
        MeasureTheory.integral_prod _ hi2, MeasureTheory.integral_prod _ hi3]
      refine integral_mono hi2.integral_prod_left hi3.integral_prod_left fun s => ?_
      have hih := rademacher_contraction_aux n T hT (fun t => a t + s * x 0 t)
        (fun j t => x j.succ t) (fun j => φ j.succ) (fun j => hφ j.succ)
      have heq2 : (fun ξ' => F2 (e.symm (s, ξ'))) =
          fun ξ' => T.sup' hT fun t => (a t + s * x 0 t) + ∑ j : Fin n, ξ' j * φ j.succ (x j.succ t) := by
        ext ξ'
        simp only [F2, e, MeasurableEquiv.piFinSuccAbove_symm_apply]
        refine Finset.sup'_congr hT rfl fun t _ => ?_
        rw [Fin.sum_univ_succ]; simp [c2, Fin.succ_ne_zero, add_assoc]
      have heq3 : (fun ξ' => F3 (e.symm (s, ξ'))) =
          fun ξ' => T.sup' hT fun t => (a t + s * x 0 t) + ∑ j : Fin n, ξ' j * x j.succ t := by
        ext ξ'
        simp only [F3, e, MeasurableEquiv.piFinSuccAbove_symm_apply]
        refine Finset.sup'_congr hT rfl fun t _ => ?_
        rw [Fin.sum_univ_succ]; simp [add_assoc]
      rw [heq2, heq3]
      exact hih
    exact le_trans hstepA hstepB

/-- **Rademacher contraction principle (one-sided form, factor 1).** -/
theorem rademacher_contraction_nonabs {n : ℕ}
    (T : Finset (Fin n → ℝ)) (hT : T.Nonempty)
    (φ : Fin n → ℝ → ℝ) (hφ : ∀ i u v, |φ i u - φ i v| ≤ |u - v|) :
    ∫ ξ, (T.sup' hT fun δ => ∑ i, ξ i * φ i (δ i)) ∂(rademacher n) ≤
      ∫ ξ, (T.sup' hT fun δ => dot ξ δ) ∂(rademacher n) := by
  simpa [dot] using rademacher_contraction_aux n T hT (fun _ => 0) (fun i δ => δ i) φ hφ

/-- **Ledoux–Talagrand Rademacher contraction principle (absolute-value form, Theorem 4.12).**
For a nonempty symmetric finite set `T ⊆ Fin n → ℝ` and 1-Lipschitz `φ_i` vanishing at `0`,
`E_ξ sup_{δ ∈ T} |∑_i ξ_i φ_i(δ_i)| ≤ 2 E_ξ sup_{δ ∈ T} ⟨ξ, δ⟩`. -/
theorem rademacher_contraction_abs {n : ℕ}
    (T : Finset (Fin n → ℝ)) (hT : T.Nonempty)
    (hsymm : ∀ δ ∈ T, -δ ∈ T)
    (φ : Fin n → ℝ → ℝ) (hφ0 : ∀ i, φ i 0 = 0)
    (hφlip : ∀ i u v, |φ i u - φ i v| ≤ |u - v|) :
    ∫ ξ, (T.sup' hT fun δ => |∑ i, ξ i * φ i (δ i)|) ∂(rademacher n) ≤
      2 * ∫ ξ, (T.sup' hT fun δ => dot ξ δ) ∂(rademacher n) := by
  classical
  let T₀ : Finset (Fin n → ℝ) := insert (0 : Fin n → ℝ) T
  have hT₀ : T₀.Nonempty := ⟨0, Finset.mem_insert_self _ _⟩
  let Ppos : (Fin n → ℝ) → ℝ := fun ξ => T₀.sup' hT₀ fun δ => ∑ i, ξ i * φ i (δ i)
  have hPpos_nonneg : ∀ ξ, 0 ≤ Ppos ξ := fun ξ => by
    have h0 : ∑ i : Fin n, ξ i * φ i ((0 : Fin n → ℝ) i) = 0 := by
      simp [hφ0]
    exact h0 ▸ Finset.le_sup' (f := fun δ => ∑ i, ξ i * φ i (δ i)) (Finset.mem_insert_self 0 T)
  have hpt : ∀ ξ, (T.sup' hT fun δ => |∑ i, ξ i * φ i (δ i)|) ≤ Ppos ξ + Ppos (-ξ) := by
    intro ξ
    refine Finset.sup'_le hT _ fun δ hδ => ?_
    have hδ0 : δ ∈ T₀ := Finset.mem_insert_of_mem hδ
    rcases le_total 0 (∑ i, ξ i * φ i (δ i)) with h0 | h0
    · rw [abs_of_nonneg h0]
      have h1 : ∑ i, ξ i * φ i (δ i) ≤ Ppos ξ :=
        Finset.le_sup' (f := fun d => ∑ i, ξ i * φ i (d i)) hδ0
      linarith [hPpos_nonneg (-ξ)]
    · rw [abs_of_nonpos h0]
      have hneg : -(∑ i, ξ i * φ i (δ i)) = ∑ i, (-ξ) i * φ i (δ i) := by
        simp [Finset.sum_neg_distrib]
      rw [hneg]
      have h1 : ∑ i, (-ξ) i * φ i (δ i) ≤ Ppos (-ξ) :=
        Finset.le_sup' (f := fun d => ∑ i, (-ξ) i * φ i (d i)) hδ0
      linarith [hPpos_nonneg ξ]
  have hPpos_int : Integrable Ppos (rademacher n) := by
    simpa [Ppos] using integrable_sup'_rademacher T₀ hT₀ (fun _ => 0) (fun i δ => φ i (δ i))
  have hPneg_int : Integrable (fun ξ => Ppos (-ξ)) (rademacher n) :=
    (measurePreserving_rademacher_neg n).integrable_comp_of_integrable hPpos_int
  have hL_int : Integrable (fun ξ => T.sup' hT fun δ => |∑ i, ξ i * φ i (δ i)|) (rademacher n) := by
    let M : ℝ := T.sup' hT fun δ => ∑ i : Fin n, |φ i (δ i)|
    have hmeas : Measurable (fun ξ : Fin n → ℝ => T.sup' hT fun δ => |∑ i, ξ i * φ i (δ i)|) :=
      measurable_finset_sup' T hT fun δ _ =>
        (Finset.measurable_sum _ fun i _ => (measurable_pi_apply i).mul measurable_const).abs
    refine Integrable.of_bound hmeas.aestronglyMeasurable M ?_
    filter_upwards [ae_rademacher_eq_neg_one_or_one n] with ξ hξ
    rw [Real.norm_eq_abs, abs_of_nonneg (le_trans (abs_nonneg _)
      (Finset.le_sup' (f := fun δ => |∑ i, ξ i * φ i (δ i)|) hT.choose_spec))]
    refine Finset.sup'_le hT _ fun δ hδ => ?_
    calc |∑ i, ξ i * φ i (δ i)|
        ≤ ∑ i : Fin n, |ξ i * φ i (δ i)| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ i : Fin n, |φ i (δ i)| := Finset.sum_congr rfl fun i _ => by
          rw [abs_mul]; rcases hξ i with h | h <;> simp [h]
      _ ≤ M := Finset.le_sup' (f := fun d => ∑ i : Fin n, |φ i (d i)|) hδ
  have hneg_eq : ∫ ξ, Ppos (-ξ) ∂(rademacher n) = ∫ ξ, Ppos ξ ∂(rademacher n) := by
    have hmp := measurePreserving_rademacher_neg n
    conv_rhs => rw [← hmp.map_eq]
    rw [integral_map hmp.measurable.aemeasurable (hmp.map_eq.symm ▸ hPpos_int.aestronglyMeasurable)]
  have hsup_eq : ∀ ξ : Fin n → ℝ,
      T₀.sup' hT₀ (fun δ => dot ξ δ) = T.sup' hT (fun δ => dot ξ δ) := by
    intro ξ
    apply le_antisymm
    · refine Finset.sup'_le hT₀ _ fun δ hδ => ?_
      rcases Finset.mem_insert.mp hδ with rfl | hδT
      · obtain ⟨δ₀, hδ₀⟩ := id hT
        have h1 : dot ξ δ₀ ≤ T.sup' hT (fun d => dot ξ d) :=
          Finset.le_sup' (f := fun d => dot ξ d) hδ₀
        have h2 : dot ξ (-δ₀) ≤ T.sup' hT (fun d => dot ξ d) :=
          Finset.le_sup' (f := fun d => dot ξ d) (hsymm δ₀ hδ₀)
        have h3 : dot ξ (-δ₀) = -dot ξ δ₀ := by simp [dot, Finset.sum_neg_distrib]
        have h0 : dot ξ (0 : Fin n → ℝ) = 0 := by simp [dot]
        linarith
      · exact Finset.le_sup' (f := fun d => dot ξ d) hδT
    · exact Finset.sup'_le hT _ fun δ hδ =>
        Finset.le_sup' (f := fun d => dot ξ d) (Finset.mem_insert_of_mem hδ)
  calc ∫ ξ, (T.sup' hT fun δ => |∑ i, ξ i * φ i (δ i)|) ∂(rademacher n)
      ≤ ∫ ξ, (Ppos ξ + Ppos (-ξ)) ∂(rademacher n) :=
        integral_mono hL_int (hPpos_int.add hPneg_int) hpt
    _ = (∫ ξ, Ppos ξ ∂(rademacher n)) + (∫ ξ, Ppos (-ξ) ∂(rademacher n)) :=
        integral_add hPpos_int hPneg_int
    _ = 2 * ∫ ξ, Ppos ξ ∂(rademacher n) := by rw [hneg_eq]; ring
    _ ≤ 2 * ∫ ξ, (T₀.sup' hT₀ fun δ => dot ξ δ) ∂(rademacher n) :=
        mul_le_mul_of_nonneg_left (rademacher_contraction_nonabs T₀ hT₀ φ hφlip) (by norm_num)
    _ = 2 * ∫ ξ, (T.sup' hT fun δ => dot ξ δ) ∂(rademacher n) := by
        simp_rw [hsup_eq]

end BQTF.Prob
