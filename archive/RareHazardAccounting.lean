module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.LinearCombination

/-!
# Discounted cash hazards and invariant state weights

For a fixed safe policy, the rival cash probability at state `s` is the discount
weight times `k s`. We identify every state-independent subsequential value limit.
-/

public section

open Filter Topology
open scoped BigOperators

namespace RareHazardAccounting

variable {S : Type*} [Fintype S]

/-- The safe continuation value after one transition. -/
noncomputable def next (P : S → S → ℝ) (V : S → ℝ) (s : S) : ℝ :=
  ∑ t, P s t * V t

private theorem invariant_next (P : S → S → ℝ) (μ V : S → ℝ)
    (balance : ∀ t, ∑ s, μ s * P s t = μ t) :
    ∑ s, μ s * next P V s = ∑ t, μ t * V t :=
  calc
    _ = ∑ s, ∑ t, (μ s * P s t) * V t := by simp [next, Finset.mul_sum, mul_assoc]
    _ = ∑ t, ∑ s, (μ s * P s t) * V t := Finset.sum_comm
    _ = _ := by simp_rw [← Finset.sum_mul, balance]

/-- Exact accounting at every nonzero discount weight, with no sign restriction
needed for the algebra. -/
theorem discounted_accounting (P : S → S → ℝ) (μ k w r V : S → ℝ) {d : ℝ}
    (hd : d ≠ 0) (balance : ∀ t, ∑ s, μ s * P s t = μ t)
    (value : ∀ s, V s = (1 - d * k s) * (d * w s + (1 - d) * next P V s) +
      d * k s * r s) :
    ∑ s, μ s * ((1 - d * k s) * w s + k s * r s -
      (1 + (1 - d) * k s) * next P V s) = 0 :=
  (mul_eq_zero.mp (show d * _ = 0 from calc
    _ = ∑ s, μ s * (V s - next P V s) := (Finset.mul_sum ..).trans <|
      Finset.sum_congr rfl fun s _ ↦ by linear_combination -(μ s) * value s
    _ = 0 := by simp [mul_sub, Finset.sum_sub_distrib, invariant_next P μ V balance])).resolve_left hd

/-- If the finite-state discounted values converge along a sequence to the same
constant at every state, that constant is the invariant weighted prize ratio. -/
theorem common_limit_eq_ratio (P : S → S → ℝ) (μ k w r : S → ℝ)
    (d : ℕ → ℝ) (V : ℕ → S → ℝ) {a : ℝ}
    (row : ∀ s, ∑ t, P s t = 1) (balance : ∀ t, ∑ s, μ s * P s t = μ t)
    (unitMass : ∑ s, μ s = 1) (μnonneg : ∀ s, 0 ≤ μ s) (knonneg : ∀ s, 0 ≤ k s)
    (hd : ∀ n, d n ≠ 0) (discount : Tendsto d atTop (𝓝 0))
    (common : ∀ s, Tendsto (fun n ↦ V n s) atTop (𝓝 a))
    (value : ∀ n s, V n s = (1 - d n * k s) * (d n * w s +
      (1 - d n) * next P (V n) s) + d n * k s * r s) :
    a = ((∑ s, μ s * w s) + ∑ s, μ s * k s * r s) / (1 + ∑ s, μ s * k s) :=
  have nextLimit (s : S) : Tendsto (fun n ↦ next P (V n) s) atTop (𝓝 a) := by
    simpa only [next, ← Finset.sum_mul, row, one_mul] using
      tendsto_finsetSum Finset.univ (fun t _ ↦ (common t).const_mul (P s t))
  have residualLimit (s : S) :
      Tendsto (fun n ↦ μ s * ((1 - d n * k s) * w s + k s * r s -
        (1 + (1 - d n) * k s) * next P (V n) s)) atTop
        (𝓝 (μ s * (w s + k s * r s - (1 + k s) * a))) := by
    simpa only [zero_mul, sub_zero, one_mul] using
      (((((discount.mul_const (k s)).const_sub 1).mul_const (w s)).add_const
        (k s * r s)).sub ((((discount.const_sub 1).mul_const (k s)).const_add 1).mul
        (nextLimit s))).const_mul (μ s)
  have zeroLimit : ∑ s, μ s * (w s + k s * r s - (1 + k s) * a) = 0 :=
    tendsto_nhds_unique_of_eventuallyEq
      (tendsto_finsetSum Finset.univ fun s _ ↦ residualLimit s) tendsto_const_nhds
      (Eventually.of_forall fun n ↦ discounted_accounting P μ k w r (V n) (hd n) balance (value n))
  have denomPos : 0 < 1 + ∑ s, μ s * k s :=
    add_pos_of_pos_of_nonneg zero_lt_one (Finset.sum_nonneg fun s _ ↦ mul_nonneg (μnonneg s) (knonneg s))
  (eq_div_iff denomPos.ne').mpr (by
    simp only [mul_sub, mul_add, add_mul, ← mul_assoc, one_mul,
      Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.sum_mul, unitMass] at zeroLimit
    linear_combination -zeroLimit)

#print axioms discounted_accounting
#print axioms common_limit_eq_ratio

end RareHazardAccounting
