import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-! # Weighted payoff bounds for a block with a tight aggregate security price

The block's value in coordinate i is its expected successor payoff plus a
player-specific weight on the difference between running and successor payoffs.
-/

namespace TightSecurityBlock

open scoped BigOperators

variable {I : Type*} [Fintype I]

/-- Tightness of the total successor price cancels its entire contribution to
the sum of block payoffs above the starting security vector. -/
theorem excess_identity (ρ : ℝ) (w g e b : I → ℝ) (tight : ∑ i, e i = ∑ i, b i) :
    (∑ i, (e i + ρ * (w i * (g i - e i)) - b i)) = ρ * ∑ i, w i * (g i - e i) := by
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, tight]
  exact add_sub_cancel_left ..

/-- Individual block security yields the weighted bound even before imposing
normalization or nonnegativity on the weights. -/
theorem weighted_successor {ρ ν : ℝ} (hρ : 0 < ρ) (w g e b : I → ℝ)
    (tight : ∑ i, e i = ∑ i, b i)
    (security : ∀ i, b i - ν ≤ e i + ρ * (w i * (g i - e i))) :
    -(Fintype.card I : ℝ) * ν / ρ ≤ ∑ i, w i * (g i - e i) := by
  apply (div_le_iff₀ hρ).2
  calc
    _ = ∑ _i : I, -ν := by simp
    _ ≤ ∑ i, (e i + ρ * (w i * (g i - e i)) - b i) :=
      Finset.sum_le_sum fun i _ ↦ by linarith only [security i]
    _ = ρ * ∑ i, w i * (g i - e i) := excess_identity ρ w g e b tight
    _ = _ := mul_comm .. 

/-- If successor and starting prices are uniformly close, replacing successors
by starting prices loses at most that common error on probability weights. -/
theorem weighted_start {ρ ν h : ℝ} (hρ : 0 < ρ) (w g e b : I → ℝ)
    (hw : ∀ i, 0 ≤ w i) (one : ∑ i, w i = 1) (tight : ∑ i, e i = ∑ i, b i)
    (security : ∀ i, b i - ν ≤ e i + ρ * (w i * (g i - e i)))
    (close : ∀ i, |e i - b i| ≤ h) :
    -(Fintype.card I : ℝ) * ν / ρ - h ≤ ∑ i, w i * (g i - b i) := by
  have row (i : I) : w i * (g i - e i) - w i * h ≤ w i * (g i - b i) := by
    have price := mul_le_mul_of_nonneg_left (abs_le.mp (close i)).1 (hw i)
    linarith only [price]
  have total := Finset.sum_le_sum (s := Finset.univ) (fun i _ ↦ row i)
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, one, one_mul] at total
  exact (sub_le_sub_right (weighted_successor hρ w g e b tight security) h).trans total

#print axioms excess_identity
#print axioms weighted_successor
#print axioms weighted_start

end TightSecurityBlock
