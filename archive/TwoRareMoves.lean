module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

namespace TwoRareMoves
open Finset

/-- A common upward shift in the active reference changes honest drift
only when the trial ends. -/
theorem reference_shift (h next child current shift : ℝ)
    (hmean : (1 - h) * next + h * child = current) :
    (1 - h) * (next + shift) + h * child - (current + shift) = -h * shift := by
  nlinarith

/-- Joint termination from two rare actions is dominated by the risk of
ending on the first action alone when the latter has a fixed end chance. -/
theorem pair_preemption (p q delta k joint solo : ℝ)
    (hp : 0 ≤ p) (hd : 0 ≤ delta) (hq : q ≤ delta) (hd1 : delta < 1)
    (hk : 0 < k) (hjoint : joint ≤ p * q) (hsolo : k * p * (1 - q) ≤ solo) :
    joint ≤ (delta / (k * (1 - delta))) * solo := by
  have hden : 0 < k * (1 - delta) := mul_pos hk (sub_pos.mpr hd1)
  rw [div_mul_eq_mul_div]
  apply (le_div_iff₀ hden).2
  calc
    joint * (k * (1 - delta)) ≤ (p * q) * (k * (1 - delta)) :=
      mul_le_mul_of_nonneg_right hjoint hden.le
    _ ≤ (p * delta) * (k * (1 - delta)) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hq hp) hden.le
    _ = delta * (k * p * (1 - delta)) := by ring
    _ ≤ delta * (k * p * (1 - q)) :=
      mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (sub_le_sub_left hq 1) (mul_nonneg hk.le hp)) hd
    _ ≤ delta * solo := mul_le_mul_of_nonneg_left hsolo hd

/-- The hazard comparison survives summation over any finite set of
active histories when singleton endpoints use at most total mass one. -/
theorem preemption_aggregate {A : Type} [Fintype A] (joint solo : A → ℝ)
    (factor : ℝ) (hf : 0 ≤ factor) (hstep : ∀ a, joint a ≤ factor * solo a)
    (hsolo : ∑ a, solo a ≤ 1) :
    ∑ a, joint a ≤ factor := by
  calc
    ∑ a, joint a ≤ ∑ a, factor * solo a := sum_le_sum (fun a _ ↦ hstep a)
    _ = factor * ∑ a, solo a := by rw [mul_sum]
    _ ≤ factor := by simpa using mul_le_mul_of_nonneg_left hsolo hf

end TwoRareMoves

#print axioms TwoRareMoves.reference_shift
#print axioms TwoRareMoves.pair_preemption
#print axioms TwoRareMoves.preemption_aggregate
