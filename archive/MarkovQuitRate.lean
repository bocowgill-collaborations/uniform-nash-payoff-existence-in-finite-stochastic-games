import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Survival bounds for finite-state Markov quitting recursions

The exit probabilities and the transition probabilities conditional on continuation
may depend on the remaining depth and the current state. The incentive hypothesis
compares the timeout penalty times honest survival with the payoff range times the
exit probability. -/

namespace MarkovQuitRate

open scoped BigOperators

/-- One step of the survival estimate, allowing either certain exit or certain return. -/
theorem oneStep {R h p t : ℝ} (hR : 0 < R) (hh : 0 < h) (ht : 0 ≤ t)
    (incentive : (1 - p) * h * t ≤ R * p) :
    (1 - p) * t ≤ R * t / (R + h * t) := by
  apply (le_div_iff₀ (by positivity : 0 < R + h * t)).2
  nlinarith [mul_le_mul_of_nonneg_right incentive ht]

/-- A finite transition law for each state at each recursion depth. -/
structure Model (S : Type*) [Fintype S] where
  exit : ℕ → S → ℝ
  exit_nonneg : ∀ k s, 0 ≤ exit k s
  exit_le_one : ∀ k s, exit k s ≤ 1
  transition : ℕ → S → S → ℝ
  transition_nonneg : ∀ k s y, 0 ≤ transition k s y
  transition_sum : ∀ k s, ∑ y, transition k s y = 1

variable {S : Type*} [Fintype S] (G : Model S)

/-- Timeout probability at depth zero is one. An additional stage survives if play
continues and then survives from the chance successor. -/
noncomputable def survival : ℕ → S → ℝ
  | 0, _ => 1
  | k + 1, s => (1 - G.exit k s) * ∑ y, G.transition k s y * survival k y

/-- A rowwise incentive bound at each depth gives one reciprocal survival bound
valid simultaneously for all states and depths. -/
theorem survival_le {R h : ℝ} (hR : 0 < R) (hh : 0 < h)
    (incentive : ∀ k s,
      (1 - G.exit k s) * h * (∑ y, G.transition k s y * survival G k y)
        ≤ R * G.exit k s) (k : ℕ) (s : S) :
    survival G k s ≤ R / (R + (k : ℝ) * h) := by
  suffices inv : ∀ n z, survival G n z * (R + (n : ℝ) * h) ≤ R by
    exact (le_div_iff₀ (by positivity)).2 (inv k s)
  intro n
  induction n with
  | zero => simp [survival]
  | succ n ih =>
    intro z
    have expectation : (∑ y, G.transition n z y * survival G n y) *
        (R + (n : ℝ) * h) ≤ R := calc
      _ = ∑ y, G.transition n z y * (survival G n y * (R + (n : ℝ) * h)) := by
        simp only [Finset.sum_mul, mul_assoc]
      _ ≤ ∑ y, G.transition n z y * R :=
        Finset.sum_le_sum fun y _ => mul_le_mul_of_nonneg_left (ih y) (G.transition_nonneg n z y)
      _ = R := by rw [← Finset.sum_mul, G.transition_sum, one_mul]
    have kept := mul_le_mul_of_nonneg_left expectation (sub_nonneg.mpr (G.exit_le_one n z))
    simp only [survival, Nat.cast_succ]
    nlinarith [incentive n z]

#print axioms oneStep
#print axioms survival_le

end MarkovQuitRate
