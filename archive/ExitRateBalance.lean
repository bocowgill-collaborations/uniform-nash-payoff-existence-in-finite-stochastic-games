import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Discounted exit balances for finite-state kernels

The missing mass of a live transition row is its exit probability. Returning that
mass to its source state gives a stochastic kernel. Invariance for this kernel
cancels the continuation drift after averaging the discounted Bellman equations.
-/

namespace ExitRateBalance

open scoped BigOperators
noncomputable section

variable {S : Type*} [Fintype S]

/-- Mass missing from the live transition row at `s`. -/
def exitMass (Q : S → S → ℝ) (s : S) : ℝ := 1 - ∑ y, Q s y

/-- Redirect the missing mass of each row back to its source. -/
def redirected [DecidableEq S] (Q : S → S → ℝ) (s y : S) : ℝ :=
  Q s y + if y = s then exitMass Q s else 0

variable [DecidableEq S] (Q : S → S → ℝ) (π : S → ℝ)

theorem redirected_row_sum (s : S) : ∑ y, redirected Q s y = 1 := by
  simp [redirected, exitMass, Finset.sum_add_distrib]

/-- Testing columnwise invariance against `v` expresses the mean of its
live continuation plus the value of the redirected exits. -/
theorem redirected_mean (invariant : ∀ y, ∑ s, π s * redirected Q s y = π y)
    (v : S → ℝ) :
    (∑ s, π s * ((∑ y, Q s y * v y) + exitMass Q s * v s)) = ∑ s, π s * v s := by
  have row (s : S) : (∑ y, redirected Q s y * v y) =
      (∑ y, Q s y * v y) + exitMass Q s * v s := by
    simp [redirected, add_mul, ite_mul, Finset.sum_add_distrib]
  simp_rw [← row, Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul, invariant]

/-- The statewise balance separates the Bellman equation into an exit term,
a deadline term, and the continuation drift of the redirected kernel. -/
theorem row_balance {δ h v b q z a : ℝ}
    (bellman : v = δ * (b - h) + (1 - δ) * (q + z)) :
    (1 - δ) * (z - a * v) = δ * (v - b + h) + (1 - δ) * (v - (q + a * v)) := by
  linear_combination -bellman

/-- If every surviving transition returns to the same anchor, the redirected
drift vanishes already in the statewise identity. -/
theorem anchor_balance {δ h v b z a : ℝ}
    (bellman : v = δ * (b - h) + (1 - δ) * ((1 - a) * v + z)) :
    (1 - δ) * (z - a * v) = δ * (v - b + h) := by
  have drift : v - ((1 - a) * v + a * v) = 0 := by ring
  simpa only [drift, mul_zero, add_zero] using row_balance (a := a) bellman

/-- The expected excess of the exit reward mass over the current value of
the exits balances the expected value difference at the deadline. -/
theorem value_balance (invariant : ∀ y, ∑ s, π s * redirected Q s y = π y)
    {δ h : ℝ} {v b z : S → ℝ}
    (bellman : ∀ s, v s = δ * (b s - h) + (1 - δ) * ((∑ y, Q s y * v y) + z s)) :
    (1 - δ) * (∑ s, π s * (z s - exitMass Q s * v s)) =
      δ * ∑ s, π s * (v s - b s + h) := by
  have weighted (s : S) :
      (1 - δ) * (π s * (z s - exitMass Q s * v s)) =
        δ * (π s * (v s - b s + h)) +
        (1 - δ) * (π s * v s - π s * ((∑ y, Q s y * v y) + exitMass Q s * v s)) := by
    linear_combination π s * row_balance (a := exitMass Q s) (bellman s)
  have total := Finset.sum_congr (s₁ := Finset.univ) rfl (fun s _ => weighted s)
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib] at total
  simpa only [redirected_mean Q π invariant v, sub_self, mul_zero, add_zero] using total

/-- When the deadline pays one and an exit pays zero, stationary exit mass
weighted by deadline probability balances the probability of exiting first. -/
theorem survival_balance (invariant : ∀ y, ∑ s, π s * redirected Q s y = π y)
    {δ : ℝ} {p : S → ℝ} (bellman : ∀ s, p s = δ + (1 - δ) * ∑ y, Q s y * p y) :
    (1 - δ) * (∑ s, π s * (exitMass Q s * p s)) = δ * ∑ s, π s * (1 - p s) := by
  have total := value_balance Q π invariant (h := 0) (v := p)
    (b := fun _ => 1) (z := fun _ => 0) (by simpa using bellman)
  simp only [zero_sub, mul_neg, Finset.sum_neg_distrib, add_zero] at total
  have complement : (∑ s, π s * (1 - p s)) = -(∑ s, π s * (p s - 1)) := by
    simp only [← Finset.sum_neg_distrib, ← mul_neg, neg_sub]
  rw [complement, mul_neg]
  linarith

#print axioms redirected_row_sum
#print axioms redirected_mean
#print axioms row_balance
#print axioms anchor_balance
#print axioms value_balance
#print axioms survival_balance

end
end ExitRateBalance
