module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

namespace PhaseChildSelection
open Finset

/-- Clipping changes the mean by at most the mass of affected actions times
the payoff bound. -/
theorem clipping_cost {A : Type} [Fintype A] (p payoff : A → ℝ)
    (bad : A → Prop) [DecidablePred bad] (cutoff bound : ℝ)
    (hcut : 0 ≤ cutoff) (hbound : 0 ≤ bound) (hp : ∀ a, 0 ≤ p a)
    (hlo : ∀ a, -bound ≤ payoff a)
    (hgood : ∀ a, ¬bad a → -cutoff ≤ payoff a) :
    ∑ a, p a * (max (payoff a) (-cutoff) - payoff a) ≤
      bound * ∑ a, p a * (if bad a then 1 else 0) := by
  rw [mul_sum]
  apply sum_le_sum
  intro a _
  have hclipped : max (payoff a) (-cutoff) - payoff a ≤ (if bad a then 1 else 0) * bound := by
    by_cases ha : bad a
    · rw [if_pos ha, one_mul]
      apply sub_le_iff_le_add.mpr
      exact max_le (by linarith) (by linarith [hlo a])
    · simp [ha, max_eq_left (hgood a ha)]
  calc
    p a * (max (payoff a) (-cutoff) - payoff a) ≤ p a * ((if bad a then 1 else 0) * bound) :=
      mul_le_mul_of_nonneg_left hclipped (hp a)
    _ = bound * (p a * (if bad a then 1 else 0)) := by ring

/-- Averaging a pathwise score cap bounds the drift dominated by it. -/
theorem stopped_score_bound {A : Type} [Fintype A] (p drift score : A → ℝ)
    (threshold overshoot : ℝ) (hp : ∀ a, 0 ≤ p a) (hmass : ∑ a, p a = 1)
    (hdom : ∀ a, drift a ≤ score a)
    (hcap : ∀ a, score a ≤ threshold + overshoot) :
    ∑ a, p a * drift a ≤ threshold + overshoot := by
  calc
    ∑ a, p a * drift a ≤ ∑ a, p a * (threshold + overshoot) :=
      sum_le_sum (fun a _ ↦ mul_le_mul_of_nonneg_left ((hdom a).trans (hcap a)) (hp a))
    _ = threshold + overshoot := by rw [← sum_mul, hmass, one_mul]

/-- Rare first-order scores and ordinary second-order scores have
a third-order honest second moment. -/
theorem rare_score_moment (t rare coeff big small : ℝ) (ht : 0 ≤ t) (ht1 : t ≤ 1)
    (hr : 0 ≤ rare) (hrt : rare ≤ t) (hc : 0 ≤ coeff)
    (hbig : big ≤ coeff * t ^ 2) (hsmall : small ≤ coeff * t ^ 4) :
    rare * big + (1 - rare) * small ≤ 2 * coeff * t ^ 3 := by
  have hrare : rare ≤ 1 := hrt.trans ht1
  have hleft : rare * big ≤ coeff * t ^ 3 := by
    calc
      rare * big ≤ rare * (coeff * t ^ 2) := mul_le_mul_of_nonneg_left hbig hr
      _ ≤ t * (coeff * t ^ 2) := mul_le_mul_of_nonneg_right hrt (mul_nonneg hc (sq_nonneg t))
      _ = coeff * t ^ 3 := by ring
  have hcoef : 0 ≤ coeff * t ^ 4 := mul_nonneg hc (pow_nonneg ht _)
  have hpow : t ^ 4 ≤ t ^ 3 := by
    calc
      t ^ 4 = t ^ 3 * t := by ring
      _ ≤ t ^ 3 * 1 := mul_le_mul_of_nonneg_left ht1 (pow_nonneg ht _)
      _ = t ^ 3 := mul_one _
  have hright : (1 - rare) * small ≤ coeff * t ^ 3 := by
    calc
      (1 - rare) * small ≤ (1 - rare) * (coeff * t ^ 4) :=
        mul_le_mul_of_nonneg_left hsmall (sub_nonneg.mpr hrare)
      _ ≤ 1 * (coeff * t ^ 4) := mul_le_mul_of_nonneg_right (by linarith) hcoef
      _ ≤ coeff * t ^ 3 := by simpa using mul_le_mul_of_nonneg_left hpow hc
  linarith

end PhaseChildSelection

#print axioms PhaseChildSelection.clipping_cost
#print axioms PhaseChildSelection.stopped_score_bound
#print axioms PhaseChildSelection.rare_score_moment
