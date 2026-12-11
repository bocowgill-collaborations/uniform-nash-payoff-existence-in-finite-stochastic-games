module

public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum

/-!
# A fourth exit alongside three constrained columns

The centered columns are (0,−1,−1), (1,0,−1), (−1,−1,0), and (−2,2,3).
The first three weights refer to the constrained exits and the last to the free exit.
-/

public section

namespace ThreeConstrainedExits

/-- The three row receipts for a vector of exit weights. -/
noncomputable def receipts (b₁ b₂ b₃ f : ℝ) : ℝ × ℝ × ℝ :=
  (b₂ - b₃ - 2*f, -b₁ - b₃ + 2*f, -b₁ - b₂ + 3*f)

/-- The first and third lower bounds already force mass on the free exit
and a positive buffer on the second row when the errors are small. -/
theorem weight_and_second_receipt {b₁ b₂ b₃ f ε : ℝ} (first_weight : 0 ≤ b₁)
    (total : b₁ + b₂ + b₃ + f = 1)
    (first : -ε ≤ (receipts b₁ b₂ b₃ f).1)
    (third : -ε ≤ (receipts b₁ b₂ b₃ f).2.2) :
    (1 - 3*ε)/5 ≤ f ∧ f - 2*ε ≤ (receipts b₁ b₂ b₃ f).2.1 := by
  change -ε ≤ b₂ - b₃ - 2*f at first
  change -ε ≤ -b₁ - b₂ + 3*f at third
  change (1 - 3*ε)/5 ≤ f ∧ f - 2*ε ≤ -b₁ - b₃ + 2*f
  exact ⟨by linarith only [first_weight, total, first, third],
    by linarith only [first, third]⟩

/-- A further error on the observed second receipt costs at most that error. -/
theorem observed_second_receipt {b₁ b₂ b₃ f ε observed : ℝ}
    (first : -ε ≤ (receipts b₁ b₂ b₃ f).1)
    (third : -ε ≤ (receipts b₁ b₂ b₃ f).2.2)
    (observation : (receipts b₁ b₂ b₃ f).2.1 - ε ≤ observed) :
    f - 3*ε ≤ observed := by
  change -ε ≤ b₂ - b₃ - 2*f at first
  change -ε ≤ -b₁ - b₂ + 3*f at third
  change -b₁ - b₃ + 2*f - ε ≤ observed at observation
  linarith only [first, third, observation]

/-- Without the second exit, the free exit costs at least twice its weight
on the first row. -/
theorem first_receipt_without_second {b₁ b₃ f : ℝ} (third_weight : 0 ≤ b₃) :
    (receipts b₁ 0 b₃ f).1 ≤ -2*f := by
  change 0 - b₃ - 2*f ≤ -2*f
  linarith only [third_weight]

/-- Five parts of the second exit and two of the free exit cover all three
rows strictly. -/
theorem feasible_mixture :
    (5/7 : ℝ) + 2/7 = 1 ∧ receipts 0 (5/7) 0 (2/7) = (1/7, 4/7, 1/7) := by
  norm_num [receipts]

#print axioms weight_and_second_receipt
#print axioms observed_second_receipt
#print axioms first_receipt_without_second
#print axioms feasible_mixture

end ThreeConstrainedExits
