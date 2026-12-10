module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring

@[expose] public section

namespace HistoryPayoffPrices

open scoped BigOperators

/-- A supported comparison-row portfolio yields a centered own-action innovation. -/
theorem supported_price_centered {A : Type} [Fintype A] (x price : A → ℝ) (p : ℝ)
    (hp : p ≠ 0) (hx : ∀ a, x a ≠ 0) (hnorm : ∑ a, x a = 1) :
    (∑ a, x a * (price a / (p * x a) - (∑ b, price b) / p)) = 0 := by
  have hpoint (a : A) :
      x a * (price a / (p * x a) - (∑ b, price b) / p) =
        (1 / p) * price a - x a * ((∑ b, price b) / p) := by
    field_simp [hp, hx a]
  simp only [hpoint, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.sum_mul, hnorm, one_mul]
  ring

/-- A last fair own move can have fixed comparison leverage at arbitrarily small atoms. -/
theorem last_fair_action_leverage {p : ℝ} (hp : p ≠ 0) :
    (p / 2) / p * (1 / (1 / 2 : ℝ) - 1) = 1 / 2 := by
  norm_num
  field_simp [hp]

/-- A fixed mass on strictly cheaper selected children gives a fixed timeout saving. -/
theorem low_state_saving {q mass delta actual : ℝ}
    (havg : actual ≤ (1 - mass) * q + mass * (q - delta)) :
    actual ≤ q - mass * delta := by
  linarith

/-- In the binary public-mode fixture every tagged compensation has this regret bound. -/
theorem tagged_timeout_bound (p q0 q1 v0 v1 : ℝ)
    (hv0 : v0 = 1 - p / 4 - 3 * q0 / 4)
    (hv1 : v1 = 1 - p / 4 - 3 * q1 / 4) :
    |(q0 + q1) / 4 - (1 - p) / 6| ≤
      (4 / 3 : ℝ) * ((|v0 - 3 / 4| + |v1 - 3 / 4|) / 4) := by
  have hid : (q0 + q1) / 4 - (1 - p) / 6 =
      -(1 / 3 : ℝ) * ((v0 - 3 / 4) + (v1 - 3 / 4)) := by
    linarith
  rw [hid, abs_mul]
  norm_num
  linarith [abs_add_le (v0 - 3 / 4) (v1 - 3 / 4)]

end HistoryPayoffPrices

#print axioms HistoryPayoffPrices.supported_price_centered
#print axioms HistoryPayoffPrices.last_fair_action_leverage
#print axioms HistoryPayoffPrices.low_state_saving
#print axioms HistoryPayoffPrices.tagged_timeout_bound
