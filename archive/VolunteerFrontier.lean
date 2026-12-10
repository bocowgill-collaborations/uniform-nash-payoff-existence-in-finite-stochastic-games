import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-! # Averaging independent volunteer deadlines over a finite horizon

The bounds concern independent deadline distributions through their cumulative probabilities.
The pointwise allocation inequality is the hypothesis connecting the scalars to a game.
-/

namespace VolunteerFrontier

open scoped BigOperators

/-- The arithmetic mean of a sequence indexed by the dates of a finite horizon. -/
noncomputable def horizonMean {n : ℕ} (f : Fin n → ℝ) : ℝ := (∑ t, f t) / n

/-- Two nondecreasing deadline probabilities have nonnegative covariance across dates. -/
theorem mean_mul_le_mean_product {n : ℕ} (hn : 0 < n) {p q : Fin n → ℝ}
    (hp : Monotone p) (hq : Monotone q) :
    horizonMean p * horizonMean q ≤ horizonMean (fun t ↦ p t * q t) := by
  have hcov : (∑ t, p t) * (∑ t, q t) ≤ (n : ℝ) * ∑ t, p t * q t := by
    simpa using ((hp.monovary hq).monovaryOn
      (Finset.univ : Finset (Fin n))).sum_mul_sum_le_card_mul_sum
  have hn' : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
  simpa only [horizonMean, div_mul_div_comm] using
    (div_le_div_iff₀ (mul_pos hn' hn') hn').2 (show
      ((∑ t, p t) * ∑ t, q t) * n ≤ (∑ t, p t * q t) * (n * n) by
        nlinarith only [mul_le_mul_of_nonneg_right hcov hn'.le])

/-- An allocation bounded by the probability of at least one deadline at each date
satisfies the same upper bound in terms of the two mean deadline probabilities. -/
theorem averaged_allocation_bound {n : ℕ} (hn : 0 < n) {p q x y : Fin n → ℝ}
    (hp : Monotone p) (hq : Monotone q)
    (hallocation : ∀ t, x t + y t ≤ p t + q t - p t * q t) :
    horizonMean x + horizonMean y ≤
      horizonMean p + horizonMean q - horizonMean p * horizonMean q := by
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun t _ ↦ hallocation t)
  have hcov := mean_mul_le_mean_product hn hp hq
  have havg := div_le_div_of_nonneg_right hsum (Nat.cast_nonneg n : 0 ≤ (n : ℝ))
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, add_div, sub_div] at havg
  unfold horizonMean at *
  linarith only [havg, hcov]

/-- If both payoff errors and both gains from waiting are at most `ε`, the product
of the target payoffs is at most `2 * ε`. The one-sided hypotheses suffice. -/
theorem target_product_le_twice_tolerance {x y X Y P Q ε : ℝ}
    (hx : 0 ≤ x) (hx' : x ≤ 1) (hy : 0 ≤ y) (hy' : y ≤ 1)
    (hP : P ≤ 1) (hQ : Q ≤ 1) (hX : x ≤ X + ε) (hY : y ≤ Y + ε)
    (hwaitP : P ≤ X + ε) (hwaitQ : Q ≤ Y + ε)
    (hallocation : X + Y ≤ P + Q - P * Q) : x * y ≤ 2 * ε := by
  let u := min 1 (X + ε)
  let v := min 1 (Y + ε)
  have hxu : x ≤ u := le_min hx' hX
  have hyv : y ≤ v := le_min hy' hY
  have hPu : P ≤ u := le_min hP hwaitP
  have hQv : Q ≤ v := le_min hQ hwaitQ
  have hu : u ≤ 1 := min_le_left _ _
  have huX : u ≤ X + ε := min_le_right _ _
  have hvY : v ≤ Y + ε := min_le_right _ _
  calc
    x * y ≤ u * v := mul_le_mul hxu hyv hy (hx.trans hxu)
    _ ≤ 2 * ε := by
      nlinarith only [hallocation, huX, hvY,
        mul_nonneg (sub_nonneg.mpr hPu) (sub_nonneg.mpr hQ),
        mul_nonneg (sub_nonneg.mpr hQv) (sub_nonneg.mpr hu)]

/-- The bound for targets at horizon `n` follows from the date-by-date allocation
inequality and the two wait deviations, expressed in terms of their mean payoffs. -/
theorem finite_horizon_target_bound {n : ℕ} (hn : 0 < n) {p q a b : Fin n → ℝ}
    (hp : Monotone p) (hq : Monotone q) (hp' : ∀ t, p t ≤ 1) (hq' : ∀ t, q t ≤ 1)
    (hallocation : ∀ t, a t + b t ≤ p t + q t - p t * q t)
    {x y ε : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 1) (hy : 0 ≤ y) (hy' : y ≤ 1)
    (hX : x ≤ horizonMean a + ε) (hY : y ≤ horizonMean b + ε)
    (hwaitP : horizonMean p ≤ horizonMean a + ε)
    (hwaitQ : horizonMean q ≤ horizonMean b + ε) : x * y ≤ 2 * ε := by
  have mean_le_one {f : Fin n → ℝ} (hf : ∀ t, f t ≤ 1) : horizonMean f ≤ 1 := by
    apply (div_le_iff₀ (Nat.cast_pos.mpr hn : 0 < (n : ℝ))).2
    simpa using Finset.sum_le_sum (s := Finset.univ) (fun t _ ↦ hf t)
  exact target_product_le_twice_tolerance hx hx' hy hy' (mean_le_one hp') (mean_le_one hq')
    hX hY hwaitP hwaitQ (averaged_allocation_bound hn hp hq hallocation)

/-- Split the first deadline's finite mass equally between dates one and three and
put the second deadline's finite mass on date two. The first two quantities are
the resulting first-arrival probabilities. The last two are their shortfalls
relative to the two marginal probabilities of a finite deadline. -/
theorem three_date_priority_identity (p q : ℝ) :
    let X := p / 2 + (1 - q) * (p / 2)
    let Y := (1 - p / 2) * q
    X = p - p * q / 2 ∧ Y = q - p * q / 2 ∧
      p - X = p * q / 2 ∧ q - Y = p * q / 2 := by
  dsimp only
  exact ⟨by ring, by ring, by ring, by ring⟩

#print axioms mean_mul_le_mean_product
#print axioms averaged_allocation_bound
#print axioms target_product_le_twice_tolerance
#print axioms finite_horizon_target_bound
#print axioms three_date_priority_identity

end VolunteerFrontier
