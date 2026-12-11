module

public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-!
# Obstruction to three simultaneous continuation indifferences

At every strictly negative parameter, the three symmetric pair residuals
cannot vanish simultaneously for offsets in the open half-unit interval.
-/

public section

namespace ResonantQuitContinuation

/-- The pairwise indifference residual at offsets `x` and `y`. -/
noncomputable def residual (t x y : ℝ) : ℝ :=
  -(x^2 + y^2) / 5 + 16 * x * y / 5 + 2 * (x + y) * x * y / 5 -
    3 * t * (1/4 - (x + y)/2 + x*y) / 5

private theorem residual_comm (t x y : ℝ) : residual t x y = residual t y x := by
  simp only [residual]
  ring

/-- Holding the first offset fixed factors the difference between two rows. -/
theorem difference_factorization (t x y z : ℝ) :
    residual t x y - residual t x z =
      (y - z) * ((17/5 + 2 * (x+y+z)/5 - 3*t/5) * x - (x+y+z)/5 + 3*t/10) := by
  unfold residual
  ring

/-- Any repeated offset yields a strictly positive pair residual. -/
theorem diagonal_positive {t a : ℝ} (ht : t < 0) (ha : -(1/2) < a ∧ a < 1/2) :
    0 < residual t a a :=
  have hA : 0 ≤ 14/5 + 4*a/5 := by linarith only [ha.1]
  have hT : 0 < -(3*t/5) := by linarith only [ht]
  calc
    0 < a^2 * (14/5 + 4*a/5) + (-(3*t/5)) * (1/2-a)^2 :=
      add_pos_of_nonneg_of_pos (mul_nonneg (sq_nonneg a) hA)
        (mul_pos hT (sq_pos_of_pos (sub_pos.mpr ha.2)))
    _ = residual t a a := by
      unfold residual
      ring

private theorem distinct_row {t a b c : ℝ} (hne : b ≠ c)
    (hb : residual t a b = 0) (hc : residual t a c = 0) :
    (17/5 + 2*(a+b+c)/5 - 3*t/5)*a - (a+b+c)/5 + 3*t/10 = 0 :=
  (mul_eq_zero.mp (show (b-c) * _ = 0 by
    rw [← difference_factorization t a b c, hb, hc, sub_self])).resolve_left
      (sub_ne_zero.mpr hne)

/-- Three eligible offsets cannot satisfy all three indifference conditions. -/
theorem no_common_zero {t x y z : ℝ} (ht : t < 0)
    (hx : -(1/2) < x ∧ x < 1/2) (hy : -(1/2) < y ∧ y < 1/2)
    (hz : -(1/2) < z ∧ z < 1/2) :
    ¬ (residual t x y = 0 ∧ residual t y z = 0 ∧ residual t z x = 0) :=
  fun ⟨xy, yz, zx⟩ ↦
    have neXY : x ≠ y := fun eq ↦ (diagonal_positive ht hx).ne' (by simpa only [← eq] using xy)
    have neYZ : y ≠ z := fun eq ↦ (diagonal_positive ht hy).ne' (by simpa only [← eq] using yz)
    have neXZ : x ≠ z := fun eq ↦ (diagonal_positive ht hx).ne' (by simpa only [← eq] using zx)
    have eqX := distinct_row neYZ xy ((residual_comm t x z).trans zx)
    have eqY := distinct_row neXZ ((residual_comm t y x).trans xy) yz
    have slope : 0 < 17/5 + 2*(x+y+z)/5 - 3*t/5 := by linarith only [hx.1, hy.1, hz.1, ht]
    have equal : (x-y) * (17/5 + 2*(x+y+z)/5 - 3*t/5) = 0 := by
      linear_combination eqX - eqY
    (mul_ne_zero (sub_ne_zero.mpr neXY) slope.ne') equal

/-- Child payoff that makes waiting deliver the current target `w`. -/
noncomputable def inversePrice (w : ℝ) : ℝ :=
  (w/10 - 9*w^2/10) / ((1-w)^2/4)

/-- At the inverse price, the waiting row has payoff exactly `w`. -/
theorem inverse_wait_row {w : ℝ} (hw : w ≠ 1) :
    9*w/10 + 9*w^2/10 + ((1-w)^2/4) * inversePrice w = w :=
  have denom : (1-w)^2/4 ≠ 0 :=
    div_ne_zero (pow_ne_zero _ (sub_ne_zero.mpr hw.symm)) (by norm_num)
  calc
    _ = 9*w/10 + 9*w^2/10 + (w/10 - 9*w^2/10) :=
      congrArg (fun u ↦ 9*w/10 + 9*w^2/10 + u) (mul_div_cancel₀ _ denom)
    _ = w := by ring

/-- The inverse pricing rule contracts the interval of radius one twentieth. -/
theorem inverse_contraction {w : ℝ} (hw : |w| ≤ 1/20) :
    |inversePrice w| ≤ (2/3) * |w| :=
  have hi := (abs_le.mp hw).2
  have lo := (abs_le.mp hw).1
  have denom : 0 < (1-w)^2/4 := div_pos (sq_pos_of_pos (by linarith only [hi])) (by norm_num)
  have coeff : |1/10 - 9*w/10| ≤ (2/3)*((1-w)^2/4) :=
    abs_le.mpr ⟨by nlinarith only [hi, sq_nonneg w], by nlinarith only [hi, lo, sq_nonneg w]⟩
  calc
    _ = (|w| * |1/10 - 9*w/10|) / ((1-w)^2/4) := by
      simp only [inversePrice, show w/10 - 9*w^2/10 = w*(1/10-9*w/10) by ring,
        abs_div, abs_mul, abs_of_pos denom]
    _ ≤ _ := (div_le_iff₀ denom).mpr (by
      linarith only [mul_le_mul_of_nonneg_left coeff (abs_nonneg w)])

#print axioms difference_factorization
#print axioms diagonal_positive
#print axioms no_common_zero
#print axioms inverse_wait_row
#print axioms inverse_contraction

end ResonantQuitContinuation
