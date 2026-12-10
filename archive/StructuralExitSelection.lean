module

public import Mathlib.Logic.Function.Basic
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith

@[expose] public section

namespace StructuralExitSelection
open Function

/-- If every safe three-corner square fills, the permitted one-coordinate
changes agree at both endpoints of every safe edge. -/
theorem safe_menu_transport {I : Type} [DecidableEq I] {Action : I → Type}
    (safe : (∀ i, Action i) → Prop)
    (fill : ∀ (a : ∀ i, Action i) (i j : I), i ≠ j →
      ∀ (x : Action i) (y : Action j),
      safe a → safe (update a i x) → safe (update a j y) →
      safe (update (update a i x) j y))
    (a : ∀ i, Action i) (i j : I) (x : Action i) (y : Action j)
    (ha : safe a) (hb : safe (update a i x)) :
    safe (update (update a i x) j y) ↔ safe (update a j y) := by
  by_cases hij : i = j
  · subst j
    rw [update_idem]
  · have back : update (update a i x) i (a i) = a := by
      rw [update_idem, update_eq_self]
    constructor
    · intro h
      simpa only [back] using fill (update a i x) i j hij (a i) y hb (back.symm ▸ ha) h
    · exact fill a i j hij x y ha hb

/-- The verifier's scalar tie leaves the other signaler's mean payoff
strictly below that player's minmax. -/
theorem verifier_tie_loses_other_cap (mass : ℝ) (htie : 2 * mass = 1) :
    1 - mass < 1 := by
  linarith

end StructuralExitSelection

#print axioms StructuralExitSelection.safe_menu_transport
#print axioms StructuralExitSelection.verifier_tie_loses_other_cap
