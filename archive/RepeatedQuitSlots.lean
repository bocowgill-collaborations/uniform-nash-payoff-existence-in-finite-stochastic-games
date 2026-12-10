module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-! # Complementary solutions with repeated rows
For the normal map with target `q`, the slack is the row payoff minus `q`.
Rows depend only on their owner. Each column may depend on its individual slot.
The generic-target argument in `compatible-walk-five-player-minimum.md` uses the
case in which the columns also agree within owners.
-/

public section

namespace RepeatedQuitSlots

noncomputable section

variable {I E : Type*} [Fintype I] [Fintype E] [DecidableEq E]

def slack {K : Type*} [Fintype K] (A : K → K → ℝ) (q x : K → ℝ) (i : K) : ℝ :=
  (∑ j, x j * A i j) - q i

def Solution {K : Type*} [Fintype K] (A : K → K → ℝ) (q x : K → ℝ) : Prop :=
  ∀ i, 0 ≤ x i ∧ 0 ≤ slack A q x i ∧ x i * slack A q x i = 0

variable (o : E → I) (s : I → E) (sec : ∀ i, o (s i) = i)
variable (R : I → E → ℝ) (q : E → ℝ)

def Full : (E → ℝ) → Prop := Solution (fun e f => R (o e) f) q

def Reduced : (I → ℝ) → Prop := Solution (fun i j => R i (s j)) (fun i => q (s i))

def UniqueMax : Prop := ∀ e, e ≠ s (o e) → q e < q (s (o e))

def lift (x : I → ℝ) (e : E) : ℝ :=
  ∑ i, if s i = e then x i else 0

include sec

omit [Fintype E] in
theorem lift_selected (x : I → ℝ) (i : I) : lift s x (s i) = x i := by
  classical
  have hinj : Function.Injective s := (show Function.LeftInverse o s from sec).injective
  simp [lift, hinj.eq_iff]

omit [Fintype E] in
theorem lift_discarded (x : I → ℝ) (e : E) (he : e ≠ s (o e)) : lift s x e = 0 := by
  have hn (i : I) : s i ≠ e := by
    rintro rfl
    exact he (by rw [sec])
  simp [lift, hn]

omit sec in
theorem sum_lift (x : I → ℝ) (f : E → ℝ) :
    (∑ e, lift s x e * f e) = ∑ i, x i * f (s i) := by
  simp only [lift, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  simp [ite_mul]

omit [Fintype I] [DecidableEq E] in
theorem discarded_slack_gt (hq : UniqueMax o s q) (x : E → ℝ) (e : E)
    (he : e ≠ s (o e)) :
    slack (fun a b => R (o a) b) q x (s (o e)) < slack (fun a b => R (o a) b) q x e := by
  simp only [slack, sec]
  exact sub_lt_sub_left (hq e he) _

omit [Fintype I] [DecidableEq E] in
theorem discarded_conditions (hq : UniqueMax o s q) (x : E → ℝ) (hx : Full o R q x)
    (e : E) (he : e ≠ s (o e)) :
    x e = 0 ∧ 0 < slack (fun a b => R (o a) b) q x e := by
  have hp := lt_of_le_of_lt (hx (s (o e))).2.1 (discarded_slack_gt o s sec R q hq x e he)
  exact ⟨(mul_eq_zero.mp (hx e).2.2).resolve_right hp.ne', hp⟩

theorem selected_slack (x : I → ℝ) (i : I) :
    slack (fun a b => R (o a) b) q (lift s x) (s i) =
    slack (fun a b => R a (s b)) (q ∘ s) x i := by
  simp only [slack, sec, Function.comp_apply, sum_lift]

theorem restrict_solution (hq : UniqueMax o s q) (x : E → ℝ) (hx : Full o R q x) :
    x = lift s (x ∘ s) ∧ Reduced s R q (x ∘ s) := by
  have hl : x = lift s (x ∘ s) := by
    funext e
    by_cases he : e = s (o e)
    · exact he ▸ (lift_selected o s sec (x ∘ s) (o e)).symm
    · rw [lift_discarded o s sec _ e he]
      exact (discarded_conditions o s sec R q hq x hx e he).1
  refine ⟨hl, ?_⟩
  intro i
  have hs := selected_slack o s sec R q (x ∘ s) i
  rw [← hl] at hs
  have h := hx (s i)
  rw [hs] at h
  exact h

theorem extend_solution (hq : UniqueMax o s q) (x : I → ℝ) (hx : Reduced s R q x) :
    Full o R q (lift s x) := by
  have hr (i : I) : 0 ≤ lift s x (s i) ∧ 0 ≤ slack (fun a b => R (o a) b) q (lift s x) (s i)
      ∧ lift s x (s i) * slack (fun a b => R (o a) b) q (lift s x) (s i) = 0 := by
    rw [lift_selected o s sec, selected_slack o s sec]
    exact hx i
  intro e
  by_cases he : e = s (o e)
  · exact he ▸ hr (o e)
  · have hlt := discarded_slack_gt o s sec R q hq (lift s x) e he
    refine ⟨?_, (hr (o e)).2.1.trans hlt.le, ?_⟩
    · rw [lift_discarded o s sec _ e he]
    · rw [lift_discarded o s sec _ e he, zero_mul]

/-- Restriction to each owner's unique maximizer of the target is an equivalence.
Its inverse sets all discarded coordinates to zero. -/
def solutionEquiv (hq : UniqueMax o s q) :
    {x // Full o R q x} ≃ {y // Reduced s R q y} where
  toFun x := ⟨x.val ∘ s, (restrict_solution o s sec R q hq x.val x.property).2⟩
  invFun y := ⟨lift s y.val, extend_solution o s sec R q hq y.val y.property⟩
  left_inv x := Subtype.ext (restrict_solution o s sec R q hq x.val x.property).1.symm
  right_inv y := Subtype.ext (funext (lift_selected o s sec y.val))

omit sec

/-- After simultaneously listing the representatives first in the rows and
columns, every discarded coordinate is inactive and contributes a unit column.
The remaining columns of the lower block may be arbitrary. -/
theorem det_unit_columns {J K : Type*} [Fintype J] [Fintype K] [DecidableEq J] [DecidableEq K]
    (B : Matrix (J ⊕ K) (J ⊕ K) ℝ)
    (hinactive : ∀ r k, B r (.inr k) = if r = Sum.inr k then 1 else 0) :
    B.det = (B.submatrix Sum.inl Sum.inl).det := by
  have hb : B = Matrix.fromBlocks (B.submatrix Sum.inl Sum.inl) 0
      (B.submatrix Sum.inr Sum.inl) 1 := by
    ext r c
    cases r with
    | inl j =>
      cases c with
      | inl k => rfl
      | inr k => simp [hinactive, Matrix.fromBlocks]
    | inr j =>
      cases c with
      | inl k => rfl
      | inr k => simp [hinactive, Matrix.fromBlocks, Matrix.one_apply]
  calc
    B.det = (Matrix.fromBlocks (B.submatrix Sum.inl Sum.inl) 0 (B.submatrix Sum.inr Sum.inl)
        (1 : Matrix K K ℝ)).det := congrArg Matrix.det hb
    _ = _ := by simp

#print axioms discarded_conditions
#print axioms restrict_solution
#print axioms extend_solution
#print axioms solutionEquiv
#print axioms det_unit_columns

end

end RepeatedQuitSlots
