module

public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith

@[expose] public section

namespace VectorPayoffSelection

/-- A deficient coordinate bounds the admissible share of the cheap exit. -/
theorem interpolation_cap {a u c v : ℝ} (huc : u < c) (hcv : c ≤ v) :
    c ≤ (1 - a) * v + a * u ↔ a ≤ (v - c) / (v - u) := by
  rw [le_div_iff₀ (sub_pos.mpr (lt_of_lt_of_le huc hcv))]
  constructor <;> intro h <;> linarith

/-- Strict cap and timeout compatibility is equivalent to the comparison
between slack and timeout cost. -/
theorem reserve_share_equiv {r q s u c v : ℝ}
    (hrq : r < q) (hqs : q ≤ s) (huc : u < c) (hcv : c ≤ v) :
    (s - q) / (s - r) < (v - c) / (v - u) ↔
      (s - q) / (q - r) < (v - c) / (c - u) := by
  rw [div_lt_div_iff₀ (sub_pos.mpr (lt_of_lt_of_le hrq hqs))
      (sub_pos.mpr (lt_of_lt_of_le huc hcv)),
    div_lt_div_iff₀ (sub_pos.mpr hrq) (sub_pos.mpr huc)]
  constructor <;> intro h <;> linarith

/-- The verifier's payoff deficit bounds challenge absorption by regret. -/
theorem verifier_deficit {p y v eY eV : ℝ}
    (hdeficit : 2 * y + v = 3 - p)
    (hy : 1 ≤ y + eY) (hv : 1 ≤ v + eV) :
    p ≤ 2 * eY + eV := by
  linarith

/-- On a player's alarm action the minmax cut disposes of the overshoot. -/
theorem alarm_drift {actual child ceiling credit : ℝ}
    (hcut : actual ≤ child) (hbellman : child ≤ ceiling) (hcredit : 0 ≤ credit) :
    actual ≤ ceiling + credit := by
  linarith

end VectorPayoffSelection

#print axioms VectorPayoffSelection.interpolation_cap
#print axioms VectorPayoffSelection.reserve_share_equiv
#print axioms VectorPayoffSelection.verifier_deficit
#print axioms VectorPayoffSelection.alarm_drift
