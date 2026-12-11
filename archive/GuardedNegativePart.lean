module

public import Mathlib.MeasureTheory.Function.AbsolutelyContinuous
public import Mathlib.Analysis.Calculus.LocalExtr.Basic
public import Mathlib.Analysis.Normed.Order.Lattice
public import Mathlib.Tactic.Linarith

/-! # Negative-part stock for an affine guard, including sliding along zero -/

public section

namespace GuardedNegativePart

open MeasureTheory Set Filter Topology

def stock (H : ℝ → ℝ) (t : ℝ) : ℝ := max (-H t) 0

noncomputable def readout (H L : ℝ → ℝ) (t : ℝ) : ℝ :=
  if H t < 0 then -L t else 0

/-- The two stock inequalities and the condition for activation of the tested mode. -/
theorem stock_conditions (H : ℝ → ℝ) (t : ℝ) :
    0 ≤ stock H t ∧ 0 ≤ stock H t + H t ∧ (stock H t = 0 ↔ 0 ≤ H t) := by
  unfold stock
  exact ⟨le_max_right _ _, by linarith [le_max_left (-H t) 0],
    ⟨fun hz ↦ by linarith [le_max_left (-H t) 0], fun hn ↦ max_eq_right (neg_nonpos.mpr hn)⟩⟩

/-- Truncation of the negative part preserves absolute continuity on every compact interval. -/
theorem stock_ac {H : ℝ → ℝ} {a b : ℝ} (h : AbsolutelyContinuousOnInterval H a b) :
    AbsolutelyContinuousOnInterval (stock H) a b := by
  rw [absolutelyContinuousOnInterval_iff] at h ⊢
  intro ε hε
  obtain ⟨δ, hδ, hh⟩ := h ε hε
  refine ⟨δ, hδ, fun E he heδ ↦ lt_of_le_of_lt (Finset.sum_le_sum ?_) (hh E he heδ)⟩
  intro i _
  have hLip : LipschitzWith 1 (fun x : ℝ ↦ max (-x) 0) := lipschitzWith_negPart
  simpa only [stock, NNReal.coe_one, one_mul] using hLip.dist_le_mul
    (H (E.2 i).1) (H (E.2 i).2)

#print axioms stock_conditions
#print axioms stock_ac

/-- The calibrated stock equation holds a.e., including times in the zero set of the guard. -/
theorem stock_equation {H L : ℝ → ℝ} {a b : ℝ} (ac : AbsolutelyContinuousOnInterval H a b)
    (ode : ∀ᵐ t : ℝ, t ∈ uIcc a b → HasDerivAt H (H t - L t) t) :
    ∀ᵐ t : ℝ, t ∈ uIcc a b →
      HasDerivAt (stock H) (stock H t - readout H L t) t := by
  filter_upwards [(stock_ac ac).ae_differentiableAt, ode] with t hU hH ht
  have hd := hH ht
  by_cases hn : H t < 0
  · have hneg := hd.continuousAt.tendsto.eventually (eventually_lt_nhds hn)
    have heq : stock H =ᶠ[𝓝 t] fun x ↦ -H x := hneg.mono fun _ hx ↦
      max_eq_left (neg_nonneg.mpr hx.le)
    have hdU := hd.neg.congr_of_eventuallyEq heq
    simpa [stock, readout, hn, max_eq_left (neg_nonneg.mpr hn.le), sub_eq_add_neg, add_comm]
      using hdU
  · have hz := (stock_conditions H t).2.2.mpr (le_of_not_gt hn)
    have hmin : IsLocalMin (stock H) t := Filter.Eventually.of_forall fun x ↦
      hz ▸ (stock_conditions H x).1
    simpa only [hz, readout, if_neg hn, sub_zero, hmin.deriv_eq_zero] using (hU ht).hasDerivAt

#print axioms stock_equation

/-- At almost every boundary time, both derivatives and the normal input vanish. -/
theorem zero_set_calibration {H L : ℝ → ℝ} {a b : ℝ} (ac : AbsolutelyContinuousOnInterval H a b)
    (ode : ∀ᵐ t : ℝ, t ∈ uIcc a b → HasDerivAt H (H t - L t) t) :
    ∀ᵐ t : ℝ, t ∈ uIcc a b → H t = 0 →
      L t = 0 ∧ HasDerivAt H 0 t ∧ HasDerivAt (stock H) 0 t := by
  filter_upwards [stock_equation ac ode, ode] with t hU hH ht hzero
  have hstock := (stock_conditions H t).2.2.mpr hzero.ge
  have hdU : HasDerivAt (stock H) 0 t := by simpa [hstock, readout, hzero] using hU ht
  have hmin : IsLocalMin (stock H + H) t := Filter.Eventually.of_forall fun x ↦ by
    simpa [Pi.add_apply, hstock, hzero] using (stock_conditions H x).2.1
  have hz := hmin.hasDerivAt_eq_zero (hdU.add (hH ht))
  have hL : L t = 0 := by simpa [hzero] using hz
  exact ⟨hL, by simpa [hzero, hL] using hH ht, hdU⟩

/-- The readout is measurable whenever its two inputs are measurable. -/
theorem measurable_readout {H L : ℝ → ℝ} (hH : Measurable H) (hL : Measurable L) :
    Measurable (readout H L) :=
  Measurable.ite (measurableSet_lt hH measurable_const) hL.neg measurable_const

/-- The readout respects any absolute bound on the input at the same time. -/
theorem abs_readout_le (H L : ℝ → ℝ) (t : ℝ) : |readout H L t| ≤ |L t| := by
  by_cases hn : H t < 0 <;> simp [readout, hn]

#print axioms zero_set_calibration
#print axioms measurable_readout
#print axioms abs_readout_le



end GuardedNegativePart

