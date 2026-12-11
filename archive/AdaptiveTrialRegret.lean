module

public import Mathlib.Data.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-!
# Regret through a finite calendar of adaptive trials

All rows use conditional values given the actual live public history. A safe
override may still receive a prize if a rival exercises on that date.
-/

public section

namespace AdaptiveTrialRegret

/-- Values and action probabilities conditional on one history. The scheduled
cash pays zero. An overriding cash action has excess at most `K`. -/
structure Row (d K : ℝ) where
  scheduled : ℝ
  actualCash : ℝ
  bestSafe : ℝ
  safeValue : ℝ
  cashValue : ℝ
  honest : ℝ
  scheduled_nonneg : 0 ≤ scheduled
  scheduled_le_one : scheduled ≤ 1
  actual_nonneg : 0 ≤ actualCash
  actual_le_one : actualCash ≤ 1
  honest_eq : honest = (1-scheduled) * bestSafe
  small_at_trial : 0 < scheduled → |bestSafe| ≤ d
  safe_le : safeValue ≤ bestSafe
  cash_le : cashValue ≤ honest + K

/-- The one-date deviation value, with honest continuations at live successors. -/
noncomputable def Row.overrideValue {d K : ℝ} (r : Row d K) : ℝ :=
  (1-r.actualCash)*r.safeValue + r.actualCash*r.cashValue

/-- Suppressing a prescribed trial costs at most its hazard times `d`. -/
theorem safe_excess {d K : ℝ} (r : Row d K) : r.safeValue - r.honest ≤ d*r.scheduled :=
  if zero : r.scheduled = 0 then by
    simpa only [r.honest_eq, zero, sub_zero, one_mul, mul_zero, sub_nonpos] using r.safe_le
  else
    have price := (le_abs_self r.bestSafe).trans (r.small_at_trial (lt_of_le_of_ne r.scheduled_nonneg (Ne.symm zero)))
    by linarith only [r.safe_le, r.honest_eq, mul_le_mul_of_nonneg_right price r.scheduled_nonneg]

/-- A mixed override charges the safe hazard on this date and charges the cash
overshoot only with the probability of actually choosing cash. -/
theorem row_regret {d K : ℝ} (r : Row d K) (hd : 0 ≤ d) :
    r.overrideValue - r.honest ≤ d*r.scheduled + K*r.actualCash := by
  unfold Row.overrideValue
  linarith only [mul_le_mul_of_nonneg_left (safe_excess r) (sub_nonneg.mpr r.actual_le_one),
    mul_le_mul_of_nonneg_left r.cash_le r.actual_nonneg,
    mul_nonneg r.actual_nonneg (mul_nonneg hd r.scheduled_nonneg)]

/-- Live histories at one date, weighted by the law of the actual deviation. -/
structure Date (H : Type*) (d K : ℝ) where
  live : Finset H
  mass : H → ℝ
  row : H → Row d K
  mass_nonneg : ∀ h ∈ live, 0 ≤ mass h

/-- An unconditional weighted sum over the histories still live at this date. -/
noncomputable def Date.expect {H : Type*} {d K : ℝ} (day : Date H d K)
    (f : Row d K → ℝ) : ℝ := ∑ h ∈ day.live, day.mass h * f (day.row h)

private theorem date_bound {H : Type*} {d K : ℝ} (day : Date H d K) (hd : 0 ≤ d) :
    day.expect Row.overrideValue - day.expect Row.honest ≤
      d*day.expect Row.scheduled + K*day.expect Row.actualCash := by
  simp only [Date.expect, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun h hh ↦ by
    linarith only [mul_le_mul_of_nonneg_left (row_regret (day.row h) hd) (day.mass_nonneg h hh)]

private theorem sum_flow_bound (paid label cost : ℕ → ℝ) :
    ∀ n : ℕ, (∀ t < n, paid t + label (t+1) ≤ label t + cost t) →
      (∑ t ∈ Finset.range n, paid t) + label n ≤ label 0 + ∑ t ∈ Finset.range n, cost t
  | 0, _ => by simp
  | n+1, step =>
    have prev := sum_flow_bound paid label cost n fun t ht ↦ step t (Nat.lt_succ_of_lt ht)
    by
      simp only [Finset.sum_range_succ]
      linarith only [prev, step n (Nat.lt_succ_self n)]

/-- The total mass of dates on which the deviator actually cashes is at most one.
A rival may exercise on a safe choice, so some surviving mass may disappear
without entering the deviator's cash account. -/
theorem first_cash_mass_le {H : Type*} {d K : ℝ} (days : ℕ → Date H d K) (n : ℕ)
    (initial : (days 0).expect (fun _ ↦ 1) ≤ 1)
    (survival : ∀ t < n, (days t).expect Row.actualCash + (days (t+1)).expect (fun _ ↦ 1) ≤
      (days t).expect (fun _ ↦ 1)) :
    ∑ t ∈ Finset.range n, (days t).expect Row.actualCash ≤ 1 :=
  have flow := sum_flow_bound (fun t ↦ (days t).expect Row.actualCash)
    (fun t ↦ (days t).expect (fun _ ↦ 1)) (fun _ ↦ 0) n
    (fun t ht ↦ by simpa only [add_zero] using survival t ht)
  have endNonneg : 0 ≤ (days n).expect (fun _ ↦ 1) :=
    Finset.sum_nonneg fun h hh ↦ mul_nonneg ((days n).mass_nonneg h hh) zero_le_one
  by
    simp only [Finset.sum_const_zero, add_zero] at flow
    linarith only [flow, initial, endNonneg]

/-- Expected receipts through date `n`, including the honest value at every
surviving endpoint, differ from the initial honest value by at most `d*T+K`.
The one-date accounting equality resolves that date's prizes and carries the
honest labels at live successors forward under the actual override law. -/
theorem finite_date_regret {H : Type*} {d K T : ℝ} (days : ℕ → Date H d K)
    (paid : ℕ → ℝ) (n : ℕ) (hd : 0 ≤ d) (hK : 0 ≤ K)
    (initial : (days 0).expect (fun _ ↦ 1) ≤ 1)
    (survival : ∀ t < n, (days t).expect Row.actualCash + (days (t+1)).expect (fun _ ↦ 1) ≤
      (days t).expect (fun _ ↦ 1))
    (accounting : ∀ t < n, paid t + (days (t+1)).expect Row.honest = (days t).expect Row.overrideValue)
    (exposure : ∑ t ∈ Finset.range n, (days t).expect Row.scheduled ≤ T) :
    (∑ t ∈ Finset.range n, paid t) + (days n).expect Row.honest - (days 0).expect Row.honest ≤
      d*T + K :=
  have flow := sum_flow_bound paid (fun t ↦ (days t).expect Row.honest)
    (fun t ↦ d*(days t).expect Row.scheduled + K*(days t).expect Row.actualCash) n
    (fun t ht ↦ by linarith only [accounting t ht, date_bound (days t) hd])
  have cash := first_cash_mass_le days n initial survival
  by
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum] at flow
    linarith only [flow, mul_le_mul_of_nonneg_left exposure hd, mul_le_mul_of_nonneg_left cash hK]

#print axioms safe_excess
#print axioms row_regret
#print axioms first_cash_mass_le
#print axioms finite_date_regret

end AdaptiveTrialRegret
