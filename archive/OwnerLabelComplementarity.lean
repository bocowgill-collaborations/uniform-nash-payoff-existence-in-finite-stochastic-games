module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! # Selection of one maximal label per owner

The finite orthant complementarity reduction in `high-rectangle-discount-index.md`
and `rich-rectangle-labeled-sunspot.md`. Each label belongs to one owner.
The selected label is any maximizer of that owner's own reward. Ties between
maximizers are allowed.
-/

public section

namespace OwnerLabelComplementarity

noncomputable section

variable {I E : Type*} [Fintype I] [Fintype E] [DecidableEq E]

def slack {K : Type*} [Fintype K] (A : K → K → ℝ) (q x : K → ℝ) (i : K) : ℝ :=
  q i + ∑ j, x j * A i j

def Solution {K : Type*} [Fintype K] (A : K → K → ℝ) (q x : K → ℝ) : Prop :=
  ∀ i, 0 ≤ x i ∧ 0 ≤ slack A q x i ∧ x i * slack A q x i = 0

def IsQ {K : Type*} [Fintype K] (A : K → K → ℝ) : Prop :=
  ∀ q, ∃ x, Solution A q x

def labeled (o : E → I) (R : I → E → ℝ) (e f : E) := R (o e) f - R (o e) e

def selected (s : I → E) (R : I → E → ℝ) (i j : I) := R i (s j) - R i (s i)

def offset (o : E → I) (s : I → E) (q : I → ℝ) (e : E) : ℝ :=
  q (o e) + if e = s (o e) then 0 else 1

def lift (s : I → E) (x : I → ℝ) (e : E) : ℝ :=
  ∑ i, if s i = e then x i else 0

omit [Fintype E] in
theorem lift_selected (o : E → I) (s : I → E) (section_eq : ∀ i, o (s i) = i)
    (x : I → ℝ) (i : I) : lift s x (s i) = x i := by
  classical
  have hinj : Function.Injective s := (show Function.LeftInverse o s from section_eq).injective
  simp [lift, hinj.eq_iff]

omit [Fintype E] in
theorem lift_unselected (o : E → I) (s : I → E) (section_eq : ∀ i, o (s i) = i)
    (x : I → ℝ) (e : E) (he : e ≠ s (o e)) : lift s x e = 0 := by
  have hn (i : I) : s i ≠ e := by
    rintro rfl
    exact he (by rw [section_eq])
  simp [lift, hn]

theorem sum_lift (s : I → E) (x : I → ℝ) (f : E → ℝ) :
    (∑ e, lift s x e * f e) = ∑ i, x i * f (s i) := by
  simp only [lift, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  simp [ite_mul]

omit [DecidableEq E] [Fintype I] in
/-- For two labels with the same owner, the difference of slacks depends
only on the offsets, the total mass, and the owner's own reward difference. -/
theorem slack_gap (o : E → I) (s : I → E) (section_eq : ∀ i, o (s i) = i)
    (R : I → E → ℝ) (q x : E → ℝ) (e : E) :
    slack (labeled o R) q x e = slack (labeled o R) q x (s (o e)) +
      (q e - q (s (o e))) + (∑ f, x f) * (R (o e) (s (o e)) - R (o e) e) := by
  have hsum : (∑ f, x f * (R (o e) f - R (o e) e)) =
      (∑ f, x f * (R (o e) f - R (o e) (s (o e)))) +
      (∑ f, x f) * (R (o e) (s (o e)) - R (o e) e) := by
    rw [Finset.sum_mul, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro f _
    ring
  simp only [slack, labeled, section_eq]
  rw [hsum]
  ring

theorem selected_slack (o : E → I) (s : I → E) (section_eq : ∀ i, o (s i) = i)
    (R : I → E → ℝ) (q : E → ℝ) (x : I → ℝ) (i : I) :
    slack (labeled o R) q (lift s x) (s i) = slack (selected s R) (fun j => q (s j)) x i := by
  simp only [slack, labeled, selected, section_eq]
  rw [sum_lift]

omit [Fintype I] in
theorem zero_unselected (o : E → I) (s : I → E) (section_eq : ∀ i, o (s i) = i)
    (R : I → E → ℝ) (hmax : ∀ e, R (o e) e ≤ R (o e) (s (o e)))
    (q : I → ℝ) (x : E → ℝ) (sol : Solution (labeled o R) (offset o s q) x)
    (e : E) (he : e ≠ s (o e)) : x e = 0 := by
  have hgap := slack_gap o s section_eq R (offset o s q) x e
  have hoff : offset o s q e - offset o s q (s (o e)) = 1 := by
    simp [offset, section_eq, he]
  rw [hoff] at hgap
  have hn := mul_nonneg (Finset.sum_nonneg (s := Finset.univ) (fun j _ => (sol j).1)) (sub_nonneg.mpr (hmax e))
  have hp : 0 < slack (labeled o R) (offset o s q) x e := by
    linarith only [hgap, hn, (sol (s (o e))).2.1]
  exact (mul_eq_zero.mp (sol e).2.2).resolve_right hp.ne'

/-- Every full solution at the distinguished offsets has zero mass on all
unselected labels, and its selected entries solve the specified owner LCP. -/
theorem collapse (o : E → I) (s : I → E) (section_eq : ∀ i, o (s i) = i)
    (R : I → E → ℝ) (hmax : ∀ e, R (o e) e ≤ R (o e) (s (o e)))
    (q : I → ℝ) (x : E → ℝ) (sol : Solution (labeled o R) (offset o s q) x) :
    x = lift s (fun i => x (s i)) ∧ Solution (selected s R) q (fun i => x (s i)) := by
  have heq : x = lift s (fun i => x (s i)) := by
    funext e
    by_cases he : e = s (o e)
    · exact he ▸ (lift_selected o s section_eq (fun i => x (s i)) (o e)).symm
    · rw [lift_unselected o s section_eq _ e he]
      exact zero_unselected o s section_eq R hmax q x sol e he
  refine ⟨heq, ?_⟩
  intro i
  have hs := selected_slack o s section_eq R (offset o s q) (fun i => x (s i)) i
  rw [← heq] at hs
  have hq : (fun j => offset o s q (s j)) = q := funext (fun j => by simp [offset, section_eq])
  rw [hq] at hs
  simpa only [← hs] using sol (s i)

theorem selected_isQ (o : E → I) (s : I → E) (section_eq : ∀ i, o (s i) = i)
    (R : I → E → ℝ) (hmax : ∀ e, R (o e) e ≤ R (o e) (s (o e)))
    (hQ : IsQ (labeled o R)) : IsQ (selected s R) := by
  intro q
  obtain ⟨x, hs⟩ := hQ (offset o s q)
  exact ⟨fun i => x (s i), (collapse o s section_eq R hmax q x hs).2⟩

/-- At homogeneous offsets the same selected solution extends by zero; an
unused row can have zero slack if its reward ties the selected reward. -/
theorem lift_homogeneous (o : E → I) (s : I → E) (section_eq : ∀ i, o (s i) = i)
    (R : I → E → ℝ) (hmax : ∀ e, R (o e) e ≤ R (o e) (s (o e)))
    (x : I → ℝ) (sol : Solution (selected s R) 0 x) :
    Solution (labeled o R) 0 (lift s x) := by
  have hn (e : E) : 0 ≤ lift s x e :=
    Finset.sum_nonneg (fun i _ => by split <;> first | exact (sol i).1 | exact le_rfl)
  have hs (i : I) : slack (labeled o R) 0 (lift s x) (s i) = slack (selected s R) 0 x i :=
    selected_slack o s section_eq R 0 x i
  intro e
  have hslack := slack_gap o s section_eq R 0 (lift s x) e
  simp only [Pi.zero_apply, sub_self, add_zero, hs] at hslack
  have hgap := mul_nonneg (Finset.sum_nonneg (s := Finset.univ) (fun j _ => hn j)) (sub_nonneg.mpr (hmax e))
  refine ⟨hn e, by linarith only [hslack, hgap, (sol (o e)).2.1], ?_⟩
  by_cases he : e = s (o e)
  · calc
      _ = lift s x (s (o e)) * slack (labeled o R) 0 (lift s x) (s (o e)) :=
        congrArg (fun f => lift s x f * slack (labeled o R) 0 (lift s x) f) he
      _ = 0 := by rw [lift_selected o s section_eq, hs]; exact (sol (o e)).2.2
  · rw [lift_unselected o s section_eq _ e he, zero_mul]

theorem nonzero_lifts (o : E → I) (s : I → E) (section_eq : ∀ i, o (s i) = i)
    (R : I → E → ℝ) (hmax : ∀ e, R (o e) e ≤ R (o e) (s (o e)))
    (x : I → ℝ) (sol : Solution (selected s R) 0 x) (hne : x ≠ 0) :
    ∃ y : E → ℝ, Solution (labeled o R) 0 y ∧ y ≠ 0 := by
  refine ⟨lift s x, lift_homogeneous o s section_eq R hmax x sol, ?_⟩
  intro h
  apply hne
  funext i
  simpa only [lift_selected o s section_eq, Pi.zero_apply] using congrFun h (s i)

#print axioms slack_gap
#print axioms collapse
#print axioms selected_isQ
#print axioms lift_homogeneous
#print axioms nonzero_lifts

end

end OwnerLabelComplementarity
