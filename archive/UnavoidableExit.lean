import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! # Finite inequalities for removing rewards on unavoidable exits -/

namespace UnavoidableExit

/-- Conditional on the rivals' triggering event, a uniform lower bound on
exit probability pays for the downward shift in all live Bellman values. -/
theorem discounted_row_shift {c err shift loss κ : ℝ}
    (hκ : 0 ≤ κ) (herr : 0 ≤ err)
    (hbudget : 2 * err + loss ≤ κ * shift) :
    c + err - shift ≤ c - loss - (1 - κ) * (err + shift) := by
  nlinarith only [hbudget, mul_nonneg hκ herr]

/-- A modified successor ceiling controls the physical ceiling after
positive amplification of the payoff in excess of the common floor. -/
theorem physical_cap {c cap ceiling θ : ℝ} (hθ : 1 ≤ θ) (hc : c ≤ ceiling)
    (hcap : c + θ * (cap - c) ≤ ceiling) : cap ≤ ceiling := by
  exact le_of_not_gt fun h => by
    nlinarith only [hcap, mul_nonneg (sub_nonneg.mpr hθ) (sub_nonneg.mpr hc),
      mul_pos (zero_lt_one.trans_le hθ) (sub_pos.mpr h)]

/-- At a closed honest product, the rivals put zero mass on any tuple
forcing positive leakage for all of the player's moves. The same rival
mass is used when the player changes its own move. -/
theorem rival_mass_zero {A R : Type*} [Fintype A] [Fintype R]
    (own : A → ℝ) (rivals : R → ℝ) (leak : A → R → ℝ)
    (ho : ∀ a, 0 ≤ own a) (hr : ∀ r, 0 ≤ rivals r)
    (hq : ∑ a, own a = 1) (hl : ∀ a r, 0 ≤ leak a r)
    (closed : ∑ r, rivals r * (∑ a, own a * leak a r) = 0)
    {r : R} {κ : ℝ} (hκ : 0 < κ) (forced : ∀ a, κ ≤ leak a r) :
    rivals r = 0 := by
  have local_bound : κ ≤ ∑ a, own a * leak a r := calc
    κ = (∑ a, own a) * κ := by rw [hq, one_mul]
    _ = ∑ a, own a * κ := Finset.sum_mul _ _ _
    _ ≤ ∑ a, own a * leak a r := Finset.sum_le_sum
      fun a _ => mul_le_mul_of_nonneg_left (forced a) (ho a)
  exact (mul_eq_zero.mp ((Finset.sum_eq_zero_iff_of_nonneg
    (fun z _ => mul_nonneg (hr z) (Finset.sum_nonneg
      fun a _ => mul_nonneg (ho a) (hl a z)))).mp closed r
        (Finset.mem_univ r))).resolve_right (hκ.trans_le local_bound).ne'

#print axioms rival_mass_zero

#print axioms discounted_row_shift
#print axioms physical_cap

end UnavoidableExit
