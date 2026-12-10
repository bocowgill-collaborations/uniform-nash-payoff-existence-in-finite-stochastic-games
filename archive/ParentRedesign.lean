module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

namespace ParentRedesign
open Finset

/-- The support tag tests the selected promise on supported actions and the
punishment value on unsupported actions. Equivalently, it tests the
punishment bound everywhere and payoff equality on the support. -/
theorem support_tag_iff {A : Type} [Fintype A] (p promise minimum : A → ℝ)
    (u : ℝ) (hp : ∀ a, 0 ≤ p a) (hmass : ∑ a, p a = 1)
    (hmean : ∑ a, p a * promise a = u) (hmin : ∀ a, minimum a ≤ promise a) :
    (∀ a, (if 0 < p a then promise a else minimum a) ≤ u) ↔
      (∀ a, minimum a ≤ u) ∧ (∀ a, p a * (promise a - u) = 0) := by
  constructor
  · intro h
    have hs (a : A) (ha : 0 < p a) : promise a ≤ u := by
      simpa [ha] using h a
    have hnonneg (a : A) : 0 ≤ p a * (u - promise a) := by
      rcases (hp a).eq_or_lt with he | ht
      · simp [← he]
      · exact mul_nonneg ht.le (sub_nonneg.mpr (hs a ht))
    have hsum : ∑ a, p a * (u - promise a) = 0 := by
      simp only [mul_sub, sum_sub_distrib, ← sum_mul, hmass, hmean, one_mul, sub_self]
    refine ⟨fun a ↦ ?_, fun a ↦ ?_⟩
    · by_cases ha : 0 < p a
      · exact (hmin a).trans (hs a ha)
      · simpa [ha] using h a
    · have hz := (sum_eq_zero_iff_of_nonneg (fun a _ ↦ hnonneg a)).mp hsum a (mem_univ a)
      linarith [mul_sub (p a) u (promise a), mul_sub (p a) (promise a) u]
  · intro ⟨hm, hs⟩ a
    by_cases ha : 0 < p a
    · have he : promise a - u = 0 := (mul_eq_zero.mp (hs a)).resolve_left ha.ne'
      simp [ha, sub_eq_zero.mp he]
    · simpa [ha] using hm a

/-- Child deadlines contribute by conditional expectation to the net
timeout decrease. The parent's true absorption contributes its whole share. -/
theorem timeout_deficit {A : Type} [Fintype A] (p r : A → ℝ) (q absorbed : ℝ)
    (hmass : absorbed + ∑ a, p a = 1) :
    q - (∑ a, p a * r a) = q * absorbed + ∑ a, p a * (q - r a) := by
  simp only [mul_sub, sum_sub_distrib, ← sum_mul]
  nlinarith [congrArg (fun x : ℝ ↦ q * x) hmass]

/-- The exact routing cost in the two-tag matching-pennies example. -/
theorem matching_pennies_timeout (left right x bonus success : ℝ)
    (hindifferent : 4 * (x - 1 / 2) = bonus * success) :
    (left * x + right * (1 - x) - success) / 2 - (left + right) / 4 =
      ((bonus * (left - right) / 4 - 1) * success) / 2 := by
  nlinarith [congrArg (fun v : ℝ ↦ (left - right) * v) hindifferent]

end ParentRedesign

#print axioms ParentRedesign.support_tag_iff
#print axioms ParentRedesign.timeout_deficit
#print axioms ParentRedesign.matching_pennies_timeout
