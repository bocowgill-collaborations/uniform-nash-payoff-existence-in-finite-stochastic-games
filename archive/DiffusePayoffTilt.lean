module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

namespace DiffusePayoffTilt

open scoped BigOperators

/-- Opposite attainable changes around a minimum both attain the minimum. -/
theorem midpoint_at_floor {p q floor : ℝ} (hp : floor ≤ p) (hq : floor ≤ q)
    (hm : (p + q) / 2 = floor) : p = floor ∧ q = floor := by
  constructor <;> linarith

/-- An endpoint law of maximal squared norm in a fiber has no nontrivial midpoint in that fiber. -/
theorem midpoint_norm_rigidity {E : Type} [Fintype E] (p q m : E → ℝ)
    (hm : ∀ j, m j = (p j + q j) / 2)
    (hp : (∑ j, p j ^ 2) ≤ ∑ j, m j ^ 2)
    (hq : (∑ j, q j ^ 2) ≤ ∑ j, m j ^ 2) : p = q := by
  have hpoint (j : E) :
      (p j - q j) ^ 2 = 2 * p j ^ 2 + 2 * q j ^ 2 - 4 * m j ^ 2 := by
    rw [hm j]
    ring
  have hsum :
      (∑ j, (p j - q j) ^ 2) =
        2 * (∑ j, p j ^ 2) + 2 * (∑ j, q j ^ 2) - 4 * ∑ j, m j ^ 2 := by
    simp only [hpoint, Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.mul_sum]
  have hnonneg : 0 ≤ ∑ j, (p j - q j) ^ 2 :=
    Finset.sum_nonneg fun j _ ↦ sq_nonneg (p j - q j)
  have hzero : (∑ j, (p j - q j) ^ 2) = 0 := by linarith
  have hparts := (Finset.sum_eq_zero_iff_of_nonneg
    (fun j _ ↦ sq_nonneg (p j - q j))).mp hzero
  funext j
  have hj := hparts j (Finset.mem_univ j)
  nlinarith

/-- Positive and negative deviations of a conditional timeout have different linear bounds. -/
theorem centered_square_dominated {r q : ℝ} (hr : 0 ≤ r) (hr1 : r ≤ 1) :
    (r - q) ^ 2 ≤ (1 - q) * max (r - q) 0 + q * max (q - r) 0 := by
  by_cases h : q ≤ r
  · rw [max_eq_left (sub_nonneg.mpr h), max_eq_right (sub_nonpos.mpr h)]
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr hr1)]
  · have hqr : r ≤ q := le_of_not_ge h
    rw [max_eq_right (sub_nonpos.mpr hqr), max_eq_left (sub_nonneg.mpr hqr)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hqr) hr]

/-- The finite joint example cancels the payoff drift while lowering the timeout reference. -/
theorem joint_counter_drift (theta n : ℝ) :
    (-theta / (4 * n)) / (8 * n) - (-theta / (4 * n)) / (8 * n) = 0 ∧
    (-theta / (4 * n)) / (4 * n) + (-theta / (4 * n)) / (4 * n) =
      -theta / (8 * n ^ 2) := by
  constructor
  · exact sub_self _
  · by_cases hn : n = 0
    · simp [hn]
    · field_simp [hn]
      ring

end DiffusePayoffTilt

#print axioms DiffusePayoffTilt.midpoint_at_floor
#print axioms DiffusePayoffTilt.midpoint_norm_rigidity
#print axioms DiffusePayoffTilt.centered_square_dominated
#print axioms DiffusePayoffTilt.joint_counter_drift
