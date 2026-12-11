module

public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

/-!
# Redirecting discounted self-returns to a fixed prize

For a fixed policy the old value is `c / A`, where `A` is one minus the
discounted probability of return. Redirecting discounted return weight `d`
adds `d` to that denominator and the expected receipt `d * R` to the numerator.
-/

public section

namespace DiscountedSelfLoopRedirection

/-- The new renewal value after diverting return weight `d` to prize `R`. -/
noncomputable def value (A c d R : ℝ) : ℝ := (c + d * R) / (A + d)

/-- Both values have the same signed excess over the prize after multiplication
by their respective positive renewal denominators. -/
theorem centered_balance {A d : ℝ} (hA : 0 < A) (hd : 0 ≤ d) (c R : ℝ) :
    (A + d) * (value A c d R - R) = A * (c / A - R) := by
  unfold value
  field_simp [hA.ne', (add_pos_of_pos_of_nonneg hA hd).ne']
  ring

/-- Replacing a self-return by its benchmark prize preserves the comparison of
the value with that prize. -/
theorem le_prize_iff {A d : ℝ} (hA : 0 < A) (hd : 0 ≤ d) (c R : ℝ) :
    value A c d R ≤ R ↔ c / A ≤ R := by
  simp only [value, div_le_iff₀ (add_pos_of_pos_of_nonneg hA hd), div_le_iff₀ hA,
    mul_add, mul_comm R d, add_le_add_iff_right]

/-- The new value belongs to the closed interval with endpoints the old value
and the prize, for either ordering of those endpoints. -/
theorem between {A d : ℝ} (hA : 0 < A) (hd : 0 ≤ d) (c R : ℝ) :
    min (c / A) R ≤ value A c d R ∧ value A c d R ≤ max (c / A) R :=
  have denom := add_pos_of_pos_of_nonneg hA hd
  have cancel : c / A * A = c := div_mul_cancel₀ _ hA.ne'
  have lo := add_le_add (mul_le_mul_of_nonneg_right (min_le_left (c / A) R) hA.le)
    (mul_le_mul_of_nonneg_right (min_le_right (c / A) R) hd)
  have hi := add_le_add (mul_le_mul_of_nonneg_right (le_max_left (c / A) R) hA.le)
    (mul_le_mul_of_nonneg_right (le_max_right (c / A) R) hd)
  ⟨(le_div_iff₀ denom).mpr (by simpa only [mul_add, cancel, mul_comm d R] using lo),
    (div_le_iff₀ denom).mpr (by simpa only [mul_add, cancel, mul_comm d R] using hi)⟩

/-- Exact dependence on the reward paid at the redirected transition. -/
theorem prize_sensitivity {A d : ℝ} (hA : 0 < A) (hd : 0 ≤ d) (c R R' : ℝ) :
    |value A c d R' - value A c d R| = d * |R' - R| / (A + d) := by
  rw [value, value, ← sub_div, show c + d * R' - (c + d * R) = d * (R' - R) by ring,
    abs_div, abs_mul, abs_of_nonneg hd, abs_of_pos (add_pos_of_pos_of_nonneg hA hd)]

/-- An error of at most `discount * M` on the redirection prize produces at most
that much value error, including when the original renewal denominator is small. -/
theorem success_date_reward_error {A d discount M R R' : ℝ} (hA : 0 < A) (hd : 0 ≤ d)
    (close : |R' - R| ≤ discount * M) (c : ℝ) :
    |value A c d R' - value A c d R| ≤ discount * M := by
  rw [prize_sensitivity hA hd, div_le_iff₀ (add_pos_of_pos_of_nonneg hA hd)]
  calc
    _ ≤ d * (discount * M) := mul_le_mul_of_nonneg_left close hd
    _ = (discount * M) * d := mul_comm _ _
    _ ≤ _ := mul_le_mul_of_nonneg_left (le_add_of_nonneg_left hA.le) ((abs_nonneg _).trans close)

/-- Paying a bounded flow on the success date and the permanent prize from the
next date changes the discounted value by at most one stage weight times the
flow/prize discrepancy, even after repeated self-returns. -/
theorem delayed_prize_error {A d discount M : ℝ} (hA : 0 < A) (hd : 0 ≤ d)
    (hdiscount : 0 ≤ discount) (c flow R : ℝ) (spread : |flow - R| ≤ M) :
    |value A c d (discount * flow + (1 - discount) * R) - value A c d R| ≤ discount * M :=
  success_date_reward_error hA hd (by
    rw [show discount * flow + (1 - discount) * R - R = discount * (flow - R) by ring,
      abs_mul, abs_of_nonneg hdiscount]
    exact mul_le_mul_of_nonneg_left spread hdiscount) c

#print axioms delayed_prize_error
#print axioms centered_balance
#print axioms le_prize_iff
#print axioms between
#print axioms prize_sensitivity
#print axioms success_date_reward_error

end DiscountedSelfLoopRedirection
