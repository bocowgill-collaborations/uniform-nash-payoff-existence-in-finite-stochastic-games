module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
public import Mathlib.Analysis.Calculus.LocalExtr.Basic
public import Mathlib.Analysis.Normed.Order.Lattice
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Linarith

/-! # Nonnegativity of a bounded three-phase clock marginal -/

public section

namespace TwoClockMarginalMinimum

open Filter MeasureTheory Set

/-- The smallest stock among the three cyclic coordinates. -/
def minimum (u : Fin 3 → ℝ → ℝ) (t : ℝ) : ℝ :=
  min (u 0 t) (min (u 1 t) (u 2 t))

/-- The negative part of the smallest stock. -/
def stock (u : Fin 3 → ℝ → ℝ) (t : ℝ) : ℝ := max (-minimum u t) 0

private theorem commonInput_eq_zero {g x y z a b c m d : ℝ} (hg : 0 < g) (hm : m < 0)
    (hs : 0 < x + y + z) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hprob : a + b + c = 1)
    (hx : 0 < a → x = m ∧ g * c - b = d)
    (hy : 0 < b → y = m ∧ g * a - c = d)
    (hz : 0 < c → z = m ∧ g * b - a = d) : d = 0 := by
  by_cases a_pos : 0 < a <;> by_cases b_pos : 0 < b <;> by_cases c_pos : 0 < c
  · linarith [(hx a_pos).1, (hy b_pos).1, (hz c_pos).1]
  · have hc0 : c = 0 := le_antisymm (le_of_not_gt c_pos) hc
    have hx' := (hx a_pos).2
    rw [hc0, mul_zero, zero_sub] at hx'
    linarith [hx', (hy b_pos).2, mul_nonneg hg.le ha]
  · have hb0 : b = 0 := le_antisymm (le_of_not_gt b_pos) hb
    have hz' := (hz c_pos).2
    rw [hb0, mul_zero, zero_sub] at hz'
    linarith [(hx a_pos).2, hz', mul_nonneg hg.le hc]
  · have hb0 : b = 0 := le_antisymm (le_of_not_gt b_pos) hb
    have hc0 : c = 0 := le_antisymm (le_of_not_gt c_pos) hc
    simpa [hb0, hc0] using (hx a_pos).2.symm
  · have ha0 : a = 0 := le_antisymm (le_of_not_gt a_pos) ha
    have hy' := (hy b_pos).2
    rw [ha0, mul_zero, zero_sub] at hy'
    linarith [hy', (hz c_pos).2, mul_nonneg hg.le hb]
  · have ha0 : a = 0 := le_antisymm (le_of_not_gt a_pos) ha
    have hc0 : c = 0 := le_antisymm (le_of_not_gt c_pos) hc
    simpa [ha0, hc0] using (hy b_pos).2.symm
  · have ha0 : a = 0 := le_antisymm (le_of_not_gt a_pos) ha
    have hb0 : b = 0 := le_antisymm (le_of_not_gt b_pos) hb
    simpa [ha0, hb0] using (hz c_pos).2.symm
  · linarith

private theorem minimum_le (u : Fin 3 → ℝ → ℝ) (t : ℝ) (i : Fin 3) :
    minimum u t ≤ u i t := by
  fin_cases i
  · exact min_le_left _ _
  · exact (min_le_right _ _).trans (min_le_left _ _)
  · exact (min_le_right _ _).trans (min_le_right _ _)

private theorem stock_nonneg (u : Fin 3 → ℝ → ℝ) (t : ℝ) : 0 ≤ stock u t :=
  le_max_right _ _

private theorem stock_add_nonneg (u : Fin 3 → ℝ → ℝ) (t : ℝ) (i : Fin 3) :
    0 ≤ u i t + stock u t := by
  have h := minimum_le u t i
  have hm : -minimum u t ≤ stock u t := le_max_left _ _
  linarith

private theorem ac_comp_lipschitzOne {f φ : ℝ → ℝ} {a b : ℝ}
    (hf : AbsolutelyContinuousOnInterval f a b) (hφ : LipschitzWith 1 φ) :
    AbsolutelyContinuousOnInterval (fun t ↦ φ (f t)) a b := by
  rw [absolutelyContinuousOnInterval_iff] at hf ⊢
  intro ε hε
  obtain ⟨δ, hδ, hh⟩ := hf ε hε
  refine ⟨δ, hδ, fun E he heδ ↦ lt_of_le_of_lt (Finset.sum_le_sum ?_) (hh E he heδ)⟩
  intro i _
  simpa only [NNReal.coe_one, one_mul] using hφ.dist_le_mul (f (E.2 i).1) (f (E.2 i).2)

private theorem ac_minimum_pair {f h : ℝ → ℝ} {a b : ℝ}
    (hf : AbsolutelyContinuousOnInterval f a b) (hh : AbsolutelyContinuousOnInterval h a b) :
    AbsolutelyContinuousOnInterval (fun t ↦ min (f t) (h t)) a b := by
  have hEq : (fun t ↦ min (f t) (h t)) = fun t ↦ f t - max (f t - h t) 0 := by
    funext t
    rcases le_total (f t) (h t) with hle | hle
    · rw [min_eq_left hle, max_eq_right (sub_nonpos.mpr hle), sub_zero]
    · rw [min_eq_right hle, max_eq_left (sub_nonneg.mpr hle), sub_sub_cancel]
  rw [hEq]
  have hLip : LipschitzWith 1 (fun x : ℝ ↦ max x 0) := lipschitzWith_posPart
  have hPos : AbsolutelyContinuousOnInterval (fun t ↦ max ((f - h) t) 0) a b :=
    ac_comp_lipschitzOne (f := f - h) (φ := fun x ↦ max x 0) (hf.sub hh) hLip
  exact hf.sub (g := fun t ↦ max ((f - h) t) 0) hPos

private theorem ac_stock {u : Fin 3 → ℝ → ℝ} {a b : ℝ}
    (hu : ∀ i, AbsolutelyContinuousOnInterval (u i) a b) :
    AbsolutelyContinuousOnInterval (stock u) a b := by
  have hLip : LipschitzWith 1 (fun x : ℝ ↦ max (-x) 0) := lipschitzWith_negPart
  have hMin : AbsolutelyContinuousOnInterval (minimum u) a b :=
    ac_minimum_pair (hu 0) (ac_minimum_pair (hu 1) (hu 2))
  exact ac_comp_lipschitzOne (f := minimum u) (φ := fun x ↦ max (-x) 0) hMin hLip

/-- Pointwise marginal equations. A column gives \(g\) to its cyclic successor, \(-1\) to
its cyclic predecessor, and zero to its own row. Rates are supported on minimizers. -/
structure MarginalStep (g : ℝ) (u q : Fin 3 → ℝ → ℝ) (t : ℝ) : Prop where
  nonneg : ∀ i, 0 ≤ q i t
  total : q 0 t + q 1 t + q 2 t = 1
  supported : ∀ i, 0 < q i t → u i t = minimum u t
  deriv_zero : HasDerivAt (u 0) (u 0 t - (g * q 2 t - q 1 t)) t
  deriv_one : HasDerivAt (u 1) (u 1 t - (g * q 0 t - q 2 t)) t
  deriv_two : HasDerivAt (u 2) (u 2 t - (g * q 1 t - q 0 t)) t

/-- The negative part of the marginal minimum satisfies \(V'=V\) almost everywhere. -/
theorem stock_equation {g : ℝ} {u q : Fin 3 → ℝ → ℝ} {a b : ℝ} (hg : 1 < g)
    (hu : ∀ i, AbsolutelyContinuousOnInterval (u i) a b)
    (mass : ∀ t ∈ uIcc a b, u 0 t + u 1 t + u 2 t = g - 1)
    (step : ∀ᵐ t : ℝ, t ∈ uIcc a b → MarginalStep g u q t) :
    ∀ᵐ t : ℝ, t ∈ uIcc a b → HasDerivAt (stock u) (stock u t) t := by
  filter_upwards [(ac_stock hu).ae_differentiableAt, step] with t hDiff hStep ht
  have h := hStep ht
  have hV := (hDiff ht).hasDerivAt
  by_cases hm : minimum u t < 0
  · have hStock : stock u t = -minimum u t := max_eq_left (neg_nonneg.mpr hm.le)
    have active (i : Fin 3) {R : ℝ} (hd : HasDerivAt (u i) (u i t - R) t)
        (hi : 0 < q i t) :
        u i t = minimum u t ∧ R = deriv (stock u) t - stock u t := by
      have heq := h.supported i hi
      have hz : u i t + stock u t = 0 := by rw [heq, hStock, add_neg_cancel]
      have hl : IsLocalMin (fun s ↦ u i s + stock u s) t :=
        Eventually.of_forall fun s ↦ by
          change u i t + stock u t ≤ u i s + stock u s
          rw [hz]
          exact stock_add_nonneg u s i
      have hD := hl.hasDerivAt_eq_zero (hd.add hV)
      exact ⟨heq, by linarith [hD, hz]⟩
    have hmass : 0 < u 0 t + u 1 t + u 2 t := by linarith [mass t ht]
    have hz := commonInput_eq_zero (by linarith : 0 < g) hm hmass
      (h.nonneg 0) (h.nonneg 1) (h.nonneg 2) h.total
      (active 0 h.deriv_zero) (active 1 h.deriv_one) (active 2 h.deriv_two)
    simpa only [sub_eq_zero.mp hz] using hV
  · have hz : stock u t = 0 := max_eq_right (neg_nonpos.mpr (le_of_not_gt hm))
    have hl : IsLocalMin (stock u) t :=
      Eventually.of_forall fun s ↦ hz ▸ stock_nonneg u s
    simpa only [hz, hl.hasDerivAt_eq_zero hV] using hV

/-- A bounded locally absolutely continuous marginal on the nonnegative time axis has
nonnegative coordinates when its mass is \(g-1\), its rates are simplex rates supported
on the minimizers, and it satisfies the cyclic marginal equations almost everywhere. -/
theorem marginal_nonneg {g : ℝ} {u q : Fin 3 → ℝ → ℝ} (hg : 1 < g)
    (hu : ∀ i b, 0 ≤ b → AbsolutelyContinuousOnInterval (u i) 0 b)
    (bound : ∃ M : ℝ, ∀ t ≥ 0, ∀ i, |u i t| ≤ M)
    (mass : ∀ t ≥ 0, u 0 t + u 1 t + u 2 t = g - 1)
    (step : ∀ᵐ t : ℝ, 0 ≤ t → MarginalStep g u q t) :
    ∀ t ≥ 0, ∀ i, 0 ≤ u i t := by
  have incl {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) : uIcc s t ⊆ uIcc 0 t := by
    rw [uIcc_of_le hst, uIcc_of_le (hs.trans hst)]
    exact Icc_subset_Icc hs le_rfl
  have hAC {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) :
      AbsolutelyContinuousOnInterval (stock u) s t :=
    (ac_stock (fun i ↦ hu i t (hs.trans hst))).mono (incl hs hst)
  have hD (t : ℝ) (ht : 0 ≤ t) :
      ∀ᵐ x : ℝ, x ∈ uIcc 0 t → HasDerivAt (stock u) (stock u x) x := by
    apply stock_equation hg (fun i ↦ hu i t ht)
    · intro x hx
      rw [uIcc_of_le ht] at hx
      exact mass x hx.1
    · filter_upwards [step] with x hx hxmem
      rw [uIcc_of_le ht] at hxmem
      exact hx hxmem.1
  have hFTC {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) :
      (∫ x in s..t, stock u x) = stock u t - stock u s := by
    rw [← (hAC hs hst).integral_deriv_eq_sub]
    refine intervalIntegral.integral_congr_ae ?_
    filter_upwards [hD t (hs.trans hst)] with x hx hxmem
    exact (hx (incl hs hst (uIoc_subset_uIcc hxmem))).deriv.symm
  have hMono {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) : stock u s ≤ stock u t := by
    have h := intervalIntegral.integral_nonneg_of_forall (μ := volume) hst (stock_nonneg u)
    rw [hFTC hs hst] at h
    exact sub_nonneg.mp h
  obtain ⟨M, hM⟩ := bound
  have hM0 : 0 ≤ M := (abs_nonneg (u 0 0)).trans (hM 0 le_rfl 0)
  have hUpper (t : ℝ) (ht : 0 ≤ t) : stock u t ≤ M := by
    have hmin : -M ≤ minimum u t := le_min ((abs_le.mp (hM t ht 0)).1)
      (le_min ((abs_le.mp (hM t ht 1)).1) ((abs_le.mp (hM t ht 2)).1))
    exact max_le (by linarith only [hmin]) hM0
  intro s hs i
  have hzero : stock u s = 0 := by
    by_contra hsZ
    have hp : 0 < stock u s := lt_of_le_of_ne (stock_nonneg u s) (Ne.symm hsZ)
    let t := s + (M + 1) / stock u s
    have hst : s ≤ t := le_add_of_nonneg_right (div_nonneg (by linarith only [hM0]) hp.le)
    have hInt := intervalIntegral.integral_mono_on (μ := volume) hst
      (intervalIntegrable_const (c := stock u s)) (hAC hs hst).continuousOn.intervalIntegrable
      (fun x hx ↦ hMono hs hx.1)
    rw [intervalIntegral.integral_const, smul_eq_mul, hFTC hs hst] at hInt
    have hprod : (t - s) * stock u s = M + 1 := by
      dsimp [t]
      rw [add_sub_cancel_left, div_mul_cancel₀ _ hp.ne']
    rw [hprod] at hInt
    linarith only [hUpper t (hs.trans hst), hInt, hp]
  simpa only [hzero, add_zero] using stock_add_nonneg u s i

#print axioms stock_equation
#print axioms marginal_nonneg

end TwoClockMarginalMinimum
