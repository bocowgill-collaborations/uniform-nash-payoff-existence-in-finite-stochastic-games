import Mathlib.Algebra.Order.Group.Finset
import Mathlib.Algebra.Order.Group.MinMax
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-! # A deleted action as a cash option in a finite decision tree

The node type can encode the full public history against fixed behavioral opponents.
The cash amount may depend on the remaining horizon and may be absent at a node.
All values use total rewards. -/

namespace DeletedActionTree

open scoped BigOperators

/-- A finite choice of rows at every node, with a finite chance move after each row. -/
structure Tree (H A Ω : Type*) [Fintype Ω] where
  rows : H → Finset A
  rows_nonempty : ∀ h, (rows h).Nonempty
  next : H → A → Ω → H
  probability : H → A → Ω → ℝ
  nonneg : ∀ h a o, 0 ≤ probability h a o
  mass_one : ∀ h a, ∑ o, probability h a o = 1
  flow : H → A → ℝ
  cash : ℕ → H → Option ℝ

variable {H A Ω : Type*} [Fintype Ω] (G : Tree H A Ω)

/-- One-step expectation conditional on the row. -/
noncomputable def expectation (v : H → ℝ) (h : H) (a : A) : ℝ :=
  ∑ o, G.probability h a o * v (G.next h a o)

/-- Optimal permitted row with continuation values supplied as a function of rows. -/
noncomputable def best (h : H) (r : A → ℝ) : ℝ :=
  (G.rows h).sup' (G.rows_nonempty h) r

/-- Add a currently available exercise value to the player's choices. -/
noncomputable def offer (q : Option ℝ) (x : ℝ) : ℝ :=
  match q with
  | none => x
  | some v => max v x

/-- Optimal total when only the permitted rows may be used. -/
noncomputable def baseline : ℕ → H → ℝ
  | 0, _ => 0
  | n + 1, h => best G h fun a => G.flow h a + expectation G (baseline n) h a

/-- Optimal total when cash can be taken once in place of a row. -/
noncomputable def augmented : ℕ → H → ℝ
  | 0, _ => 0
  | n + 1, h =>
    offer (G.cash (n + 1) h) (best G h fun a => G.flow h a + expectation G (augmented n) h a)

/-- Conditional Bellman loss from taking a prescribed row before exercise. -/
noncomputable def slack (n : ℕ) (h : H) (a : A) : ℝ :=
  baseline G (n + 1) h - (G.flow h a + expectation G (baseline G n) h a)

/-- The option premium, with the Bellman loss charged on each permitted row. -/
noncomputable def premium : ℕ → H → ℝ
  | 0, _ => 0
  | n + 1, h =>
    offer ((G.cash (n + 1) h).map (· - baseline G (n + 1) h))
      (best G h fun a => expectation G (premium n) h a - slack G n h a)

private theorem expected_sub (v b : H → ℝ) (h : H) (a : A) :
    expectation G (fun z => v z - b z) h a = expectation G v h a - expectation G b h a := by
  simp only [expectation, mul_sub, Finset.sum_sub_distrib]

private theorem best_sub (r : A → ℝ) (h : H) (u : ℝ) :
    best G h (fun a => r a - u) = best G h r - u := by
  simpa only [best, sub_eq_add_neg] using
    ((G.rows h).sup'_add r (-u) (G.rows_nonempty h)).symm

private theorem offer_sub (q : Option ℝ) (r u : ℝ) :
    offer (q.map (· - u)) (r - u) = offer q r - u := by
  cases q <;> simp [offer, max_sub_sub_right]

/-- At every horizon and node the extra value of the cash option equals its
exercise surplus net of the accumulated Bellman losses before exercise. -/
theorem premium_eq_difference : ∀ n h, premium G n h = augmented G n h - baseline G n h
  | 0, _ => by simp [premium, augmented, baseline]
  | n + 1, h => by
    have next_eq : premium G n = fun z => augmented G n z - baseline G n z :=
      funext (premium_eq_difference n)
    rw [premium, augmented, ← offer_sub, ← best_sub, next_eq]
    exact congrArg _ (congrArg (best G h) (funext fun a => by
      simp only [expected_sub, slack]
      ring))

/-- Every permitted row has a nonnegative Bellman loss. -/
theorem slack_nonneg {n : ℕ} {h : H} {a : A} (ha : a ∈ G.rows h) : 0 ≤ slack G n h a :=
  sub_nonneg.mpr (Finset.le_sup' (fun a => G.flow h a + expectation G (baseline G n) h a) ha)

private theorem le_offer (q : Option ℝ) (v : ℝ) : v ≤ offer q v := by
  cases q <;> simp [offer]

/-- Allowing exercise never lowers the value, since permitted play can be retained. -/
theorem baseline_le_augmented : ∀ n h, baseline G n h ≤ augmented G n h
  | 0, _ => le_rfl
  | n + 1, h => by
    apply le_trans _ (le_offer _ _)
    apply Finset.sup'_le (G.rows_nonempty h)
    intro a ha
    apply Finset.le_sup'_of_le _ ha
    apply add_le_add_right
    exact Finset.sum_le_sum fun o _ =>
      mul_le_mul_of_nonneg_left (baseline_le_augmented n _) (G.nonneg h a o)

/-- The optimal option premium is nonnegative for every finite horizon. -/
theorem premium_nonneg (n : ℕ) (h : H) : 0 ≤ premium G n h :=
  (premium_eq_difference G n h).symm ▸ sub_nonneg.mpr (baseline_le_augmented G n h)

#print axioms slack_nonneg
#print axioms baseline_le_augmented
#print axioms premium_nonneg
#print axioms premium_eq_difference

end DeletedActionTree
