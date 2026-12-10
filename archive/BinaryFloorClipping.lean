module

public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! # Binary clipping on independent products

A separately affine pair of scores on a finite product is represented by its two
pure tables. Each independently randomized marginal is written as a finite tree
of Bernoulli mixtures. The action types can differ across coordinates.
-/

public section

namespace BinaryFloorClipping

noncomputable section

structure Weight where
  val : ℝ
  nonneg : 0 ≤ val
  le_one : val ≤ 1

def blend (t a b : ℝ) : ℝ := (1-t)*a + t*b

private theorem interchange (q t a b c d : ℝ) :
    blend q (blend t a b) (blend t c d) = blend t (blend q a c) (blend q b d) := by
  unfold blend
  ring

private theorem blend_pos (w : Weight) {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    0 < blend w.val a b := by
  by_cases hw : w.val = 0
  · simpa [blend, hw] using ha
  · exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr w.le_one) ha.le)
      (mul_pos (lt_of_le_of_ne w.nonneg (Ne.symm hw)) hb)

private theorem pos_at_end (w : Weight) {a b : ℝ} (hp : 0 < blend w.val a b) :
    0 < a ∨ 0 < b := by
  by_cases ha : 0 < a
  · exact Or.inl ha
  · right
    by_contra! hb
    exact hp.not_ge (add_nonpos (mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr w.le_one)
      (le_of_not_gt ha)) (mul_nonpos_of_nonneg_of_nonpos w.nonneg hb))

/-- A reversal of the raw order along a segment with one positive clipped
score at each end forces a raw tie at a strictly positive common value. -/
theorem positive_tie {q a b c d : ℝ} (hab : a ≤ b) (hcd : d < c)
    (ha : 0 < blend q a b) (hc : 0 < blend q c d) :
    ∃ w : Weight, blend w.val a c = blend w.val b d ∧ 0 < blend w.val a c := by
  have hden : 0 < (b-a)+(c-d) := by linarith only [hab, hcd]
  let w : Weight := ⟨(b-a)/((b-a)+(c-d)), div_nonneg (sub_nonneg.mpr hab) hden.le,
    (div_le_one hden).mpr (by linarith only [hcd])⟩
  have hprod : w.val*((b-a)+(c-d)) = b-a := div_mul_cancel₀ _ hden.ne'
  have heq : blend w.val a c = blend w.val b d := by
    unfold blend
    nlinarith only [hprod]
  have hpos := blend_pos w ha hc
  rw [← interchange, ← heq] at hpos
  have same (z : ℝ) : blend q z z = z := by unfold blend; ring
  exact ⟨w, heq, by rwa [same] at hpos⟩

universe u

inductive Lottery (α : Type u) where
  | atom (a : α)
  | branch (w : Weight) (left right : Lottery α)

def value {α : Type u} (f : α → ℝ) : Lottery α → ℝ
  | .atom a => f a
  | .branch w left right => blend w.val (value f left) (value f right)

private theorem marginal_guard {α : Type u} (q : ℝ) (f g : α → ℝ)
    (safe : ∀ m : Lottery α, min (value f m) (value g m) ≤ 0)
    (vertices : ∀ a, f a ≤ g a → blend q (f a) (g a) ≤ 0)
    (m : Lottery α) : value f m ≤ value g m → blend q (value f m) (value g m) ≤ 0 := by
  induction m with
  | atom a => exact vertices a
  | branch w l r hl hr =>
    let z := Lottery.branch w l r
    intro hord
    by_contra! hp
    have stop (endpt : Lottery α)
        (hgood : value f endpt ≤ value g endpt → blend q (value f endpt) (value g endpt) ≤ 0)
        (hpos : 0 < blend q (value f endpt) (value g endpt)) : False := by
      have hrev : value g endpt < value f endpt :=
        lt_of_not_ge (fun h => hpos.not_ge (hgood h))
      obtain ⟨t, heq, ht⟩ := positive_tie hord hrev hp hpos
      have hsafe := safe (.branch t z endpt)
      exact hsafe.not_gt (lt_min ht (ht.trans_eq heq))
    have hmix : 0 < blend w.val (blend q (value f l) (value g l))
        (blend q (value f r) (value g r)) := by
      simpa only [value, interchange q w.val] using hp
    exact (pos_at_end w hmix).elim (stop l hl) (stop r hr)

/-- Heterogeneous tuple of pure actions. -/
def Tuple : List (Type u) → Type u
  | [] => PUnit
  | α :: d => α × Tuple d

/-- One finite marginal for each coordinate. -/
def Profile : List (Type u) → Type u
  | [] => PUnit
  | α :: d => Lottery α × Profile d

/-- Iterated expectation against independently drawn coordinate marginals. -/
def expect : (d : List (Type u)) → (Tuple d → ℝ) → Profile d → ℝ
  | [], f, _ => f PUnit.unit
  | _ :: d, f, x => value (fun a => expect d (fun y => f (a,y)) x.2) x.1

private theorem product_guard (q : ℝ) (d : List (Type u)) (f g : Tuple d → ℝ)
    (safe : ∀ y : Profile d, min (expect d f y) (expect d g y) ≤ 0)
    (vertices : ∀ a, f a ≤ g a → blend q (f a) (g a) ≤ 0)
    (x : Profile d) : expect d f x ≤ expect d g x → blend q (expect d f x) (expect d g x) ≤ 0 := by
  induction d with
  | nil => exact vertices PUnit.unit
  | cons α d ih =>
    obtain ⟨m,y⟩ := x
    apply marginal_guard q (fun a => expect d (fun z => f (a,z)) y)
      (fun a => expect d (fun z => g (a,z)) y) (fun l => safe (l,y)) _ m
    intro a
    exact ih (fun z => f (a,z)) (fun z => g (a,z)) (fun z => safe (.atom a,z))
      (fun z => vertices (a,z)) y

private theorem blend_order {l r a b : ℝ} (hlr : l ≤ r) (hab : a ≤ b) :
    blend l a b ≤ blend r a b := by
  unfold blend
  nlinarith only [mul_nonneg (sub_nonneg.mpr hlr) (sub_nonneg.mpr hab)]

private theorem swap_blend (r a b : ℝ) : blend (1-r) b a = blend r a b := by
  unfold blend
  ring

/-- The pure-product test holds at both endpoints of any clipping interval. -/
theorem interval_product (l r : Weight) (hlr : l.val ≤ r.val) (d : List (Type u))
    (f g : Tuple d → ℝ) (safe : ∀ y : Profile d, min (expect d f y) (expect d g y) ≤ 0)
    (vertices : ∀ a, min (blend l.val (f a) (g a)) (blend r.val (f a) (g a)) ≤ 0)
    (x : Profile d) : min (blend l.val (expect d f x) (expect d g x))
      (blend r.val (expect d f x) (expect d g x)) ≤ 0 := by
  rcases le_total (expect d f x) (expect d g x) with h | h
  · apply (min_le_left _ _).trans
    exact product_guard l.val d f g safe (fun a ha => by
      simpa only [min_eq_left (blend_order hlr ha)] using vertices a) x h
  · apply (min_le_right _ _).trans
    rw [← swap_blend]
    apply product_guard (1-r.val) d g f (fun y => by simpa only [min_comm] using safe y) _ x h
    intro a ha
    have hrev := blend_order (show 1-r.val ≤ 1-l.val by linarith only [hlr]) ha
    simpa only [swap_blend, min_eq_right (by simpa only [swap_blend] using hrev)] using vertices a

/-- If the smaller raw score is nonpositive at every independent product,
testing the smaller clipped score at pure tuples suffices for all products. -/
theorem clipped_product (q : Weight) (hq : q.val ≤ 1/2) (d : List (Type u)) (f g : Tuple d → ℝ)
    (safe : ∀ y : Profile d, min (expect d f y) (expect d g y) ≤ 0)
    (vertices : ∀ a, min (blend q.val (f a) (g a)) (blend q.val (g a) (f a)) ≤ 0)
    (x : Profile d) :
    min (blend q.val (expect d f x) (expect d g x)) (blend q.val (expect d g x) (expect d f x)) ≤ 0 := by
  let r : Weight := ⟨1-q.val, sub_nonneg.mpr q.le_one, sub_le_self _ q.nonneg⟩
  have hqr : q.val ≤ r.val := by change q.val ≤ 1-q.val; linarith only [hq]
  simpa only [r, swap_blend] using interval_product q r hqr d f g safe
    (fun a => by simpa only [r, swap_blend] using vertices a) x

#print axioms positive_tie
#print axioms interval_product
#print axioms clipped_product

end

end BinaryFloorClipping
