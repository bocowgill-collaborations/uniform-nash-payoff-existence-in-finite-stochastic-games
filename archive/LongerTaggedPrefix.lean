module

public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

namespace LongerTaggedPrefix

/-- A deterministic cap on the summed conditional trial counts bounds the
drift of the stopped continuation values. -/
theorem capped_trial_drift (u used : ℕ → ℝ) (err budget : ℝ) (T : ℕ)
    (he : 0 ≤ err) (hstep : ∀ k < T, u (k + 1) - u k ≤ err * used k)
    (hcap : ∑ k ∈ Finset.range T, used k ≤ budget) :
    u T ≤ u 0 + err * budget := by
  have hsum (n : ℕ) (hn : n ≤ T) :
      u n ≤ u 0 + err * (∑ k ∈ Finset.range n, used k) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ]
      have ha := ih (Nat.le_of_succ_le hn)
      have hb := hstep n (Nat.lt_of_succ_le hn)
      rw [mul_add]
      linarith
  refine (hsum T le_rfl).trans ?_
  linarith [mul_le_mul_of_nonneg_left hcap he]

/-- A uniformly positive conditional trial chance yields a fixed escape
probability once the budget is at least its reciprocal. -/
theorem episode_progress (a : ℝ) (n : ℕ) (ha : a ≤ 1) (hm : 1 ≤ (n : ℝ) * a) :
    1 - Real.exp (-1) ≤ 1 - (1 - a) ^ n := by
  have hstep : 1 - a ≤ Real.exp (-a) := by
    simpa only [sub_eq_add_neg, add_comm (1 : ℝ) (-a)] using Real.add_one_le_exp (-a)
  have hpow : (1 - a) ^ n ≤ Real.exp ((n : ℝ) * (-a)) := by
    rw [Real.exp_nat_mul]
    exact pow_le_pow_left₀ (sub_nonneg.mpr ha) hstep n
  have hexp : Real.exp ((n : ℝ) * (-a)) ≤ Real.exp (-1) := by
    apply Real.exp_le_exp.mpr
    rw [mul_neg]
    linarith
  exact sub_le_sub_left (hpow.trans hexp) 1

/-- A positive lower bound on the assembled regret forces a linear
per-trial error when the product of episode count and exit rate is bounded. -/
theorem linear_defect_bound (h count err scale lower : ℝ) (hh : 0 ≤ h)
    (he : 0 ≤ err) (hs : 0 < scale) (hwork : count * h ≤ scale)
    (hlower : lower ≤ 2 * count * err) :
    lower * h / (2 * scale) ≤ err := by
  apply (div_le_iff₀ (by linarith : 0 < 2 * scale)).2
  calc
    lower * h ≤ (2 * count * err) * h := mul_le_mul_of_nonneg_right hlower hh
    _ = 2 * err * (count * h) := by ring
    _ ≤ 2 * err * scale := mul_le_mul_of_nonneg_left hwork (by linarith)
    _ = err * (2 * scale) := by ring

end LongerTaggedPrefix

#print axioms LongerTaggedPrefix.capped_trial_drift
#print axioms LongerTaggedPrefix.episode_progress
#print axioms LongerTaggedPrefix.linear_defect_bound
