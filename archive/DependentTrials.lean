module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

namespace DependentTrials
open Finset

/-- A common shift preserves conservative rows and raises the residual
of a row that ends the parent with positive probability. -/
theorem shift_residual {A : Type} [Fintype A] (p u : A → ℝ) (v shift : ℝ) :
    (v + shift) - (∑ a, p a * (u a + shift)) =
      (v - ∑ a, p a * u a) + (1 - ∑ a, p a) * shift := by
  simp only [mul_add, sum_add_distrib, ← sum_mul]
  ring

/-- A per-stage payoff error proportional to terminal mass is charged at
most once when those terminal events are disjoint over time. -/
theorem termination_charge {A : Type} [Fintype A] (drift error terminal : A → ℝ)
    (rate cap : ℝ) (hrate : 0 ≤ rate)
    (hstep : ∀ a, drift a ≤ error a + rate * terminal a)
    (herr : ∑ a, error a ≤ cap) (hmass : ∑ a, terminal a ≤ 1) :
    ∑ a, drift a ≤ cap + rate := by
  calc
    ∑ a, drift a ≤ ∑ a, (error a + rate * terminal a) :=
      sum_le_sum (fun a _ ↦ hstep a)
    _ = (∑ a, error a) + rate * (∑ a, terminal a) := by
      simp only [sum_add_distrib, mul_sum]
    _ ≤ cap + rate := by
      have h := mul_le_mul_of_nonneg_left hmass hrate
      linarith

/-- A balanced sum of unilateral rows and honest equalities cannot yield
a positive payoff certificate if all local inequalities hold. -/
theorem occupation_bound {A Z : Type} [Fintype A] [Fintype Z]
    (μ c actionValue : A → ℝ) (θ d honestValue : Z → ℝ)
    (hμ : ∀ a, 0 ≤ μ a) (hc : ∀ a, c a ≤ actionValue a)
    (hd : ∀ z, d z = honestValue z)
    (hbalanced : (∑ a, μ a * actionValue a) + (∑ z, θ z * honestValue z) = 0) :
    (∑ a, μ a * c a) + (∑ z, θ z * d z) ≤ 0 := by
  have hle : ∑ a, μ a * c a ≤ ∑ a, μ a * actionValue a :=
    sum_le_sum (fun a _ ↦ mul_le_mul_of_nonneg_left (hc a) (hμ a))
  have heq : (∑ z, θ z * d z) = ∑ z, θ z * honestValue z := by
    simp only [hd]
  linarith

/-- The four local payoff errors of player 4 are quadratic after the
dependent phase adjustment in the concrete example. -/
theorem supported_route_errors (t : ℝ) :
    let h := 1 - (1 - t) ^ 3
    h * (5 / 4) + (1 - h) * (1 + 3 * t / 4) - (1 + 3 * t / 2) =
         t ^ 2 * (-3 + 5 * t / 2 - 3 * t ^ 2 / 4) ∧
    h * (3 / 2) + (1 - h) - (1 + 3 * t / 2) = t ^ 2 * (-3 / 2 + t / 2) ∧
    h * (5 / 4) + (1 - h) - (1 + 3 * t / 4) = t ^ 2 * (-3 / 4 + t / 4) ∧
    h * (1 / 2) + (1 - h) * (1 + 3 * t / 2) - 1 =
         t ^ 2 * (-3 + 4 * t - 3 * t ^ 2 / 2) := by
  dsimp
  exact ⟨by ring, by ring, by ring, by ring⟩

end DependentTrials

#print axioms DependentTrials.shift_residual
#print axioms DependentTrials.termination_charge
#print axioms DependentTrials.occupation_bound
#print axioms DependentTrials.supported_route_errors
