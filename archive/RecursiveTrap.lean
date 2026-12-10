module

public import Mathlib.Algebra.Order.Group.PiLex
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Pi
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith

/-!
# Lexicographic support and survival in a recursive game

Finite probability mixtures are taken coordinatewise. The tuple order is the
lexicographic order on an arbitrary finite list of real coordinates.
-/

@[expose] public section
namespace RecursiveTrap
open Finset

private theorem weighted_strict {n : ℕ} {p : ℝ} (hp : 0 < p) {x y : Fin n → ℝ}
    (h : toLex x < toLex y) :
    toLex (fun i ↦ p * x i) < toLex (fun i ↦ p * y i) := by
  obtain ⟨i, hi, hl⟩ := h
  exact ⟨i, fun j hj ↦ congrArg (p * ·) (hi j hj), mul_lt_mul_of_pos_left hl hp⟩

private theorem weighted_weak {n : ℕ} {p : ℝ} (hp : 0 ≤ p) {x y : Fin n → ℝ}
    (h : toLex x ≤ toLex y) :
    toLex (fun i ↦ p * x i) ≤ toLex (fun i ↦ p * y i) := by
  rcases hp.eq_or_lt with he | hl
  · simp [← he]
  rcases h.lt_or_eq with hs | he
  · exact (weighted_strict hl hs).le
  · have hxy : x = y := congrArg ofLex he
    rw [hxy]

private theorem sum_toLex {A : Type} [Fintype A] {n : ℕ} (f : A → Fin n → ℝ) :
    ∑ a, toLex (f a) = toLex (fun i ↦ ∑ a, f a i) := by
  change (∑ a, f a) = fun i ↦ ∑ a, f a i
  funext i
  exact sum_apply _ _ _

/-- If every tuple lies weakly below m in lexicographic order and their
probability-weighted mean lies weakly above m in that same order, every tuple
of positive weight equals m, including at all later coordinates. -/
theorem support_of_lex_extreme {A : Type} [Fintype A] {n : ℕ} (p : A → ℝ)
    (x : A → Fin n → ℝ) (m : Fin n → ℝ) (hp : ∀ a, 0 ≤ p a) (h1 : ∑ a, p a = 1)
    (hcap : ∀ a, 0 < p a → toLex (x a) ≤ toLex m)
    (havg : toLex m ≤ toLex (fun i ↦ ∑ a, p a * x a i)) :
    ∀ a, 0 < p a → x a = m := by
  intro a hpa
  by_contra hne
  have hlt : toLex (x a) < toLex m :=
    lt_of_le_of_ne (hcap a hpa) (fun h ↦ hne (congrArg ofLex h))
  have hle (b : A) :
      toLex (fun i ↦ p b * x b i) ≤ toLex (fun i ↦ p b * m i) := by
    rcases (hp b).eq_or_lt with h | h
    · simp [← h]
    · exact weighted_weak h.le (hcap b h)
  have hs := sum_lt_sum (s := univ) (fun b _ ↦ hle b)
    ⟨a, mem_univ a, weighted_strict hpa hlt⟩
  have hconst : (fun i ↦ ∑ b, p b * m i) = m := by
    funext i
    rw [← sum_mul, h1, one_mul]
  rw [sum_toLex, sum_toLex, hconst] at hs
  exact (not_lt_of_ge havg) hs

/-- A positive survival weight on m is strictly less than one whenever a security
coordinate exceeds m. Removing that outcome preserves every floor and strictly
improves on every security coordinate originally above m. -/
theorem exit_mixture {I : Type} (q : ℝ) (m s a w : I → ℝ) (hq : 0 < q) (hq1 : q ≤ 1)
    (hmix : ∀ i, w i = q * m i + (1-q) * a i)
    (hfloors : ∀ i, max (s i) (m i) ≤ w i) (hgap : ∃ i, m i < s i) :
    q < 1 ∧ (∀ i, max (s i) (m i) ≤ a i) ∧ (∀ i, m i < s i → s i < a i) := by
  have hs (i : I) := (le_max_left (s i) (m i)).trans (hfloors i)
  have hm (i : I) := (le_max_right (s i) (m i)).trans (hfloors i)
  have hlt : q < 1 := by
    apply lt_of_le_of_ne hq1
    rintro rfl
    obtain ⟨i, hi⟩ := hgap
    have hw := hmix i
    simp only [one_mul, sub_self, zero_mul, add_zero] at hw
    linarith [hs i]
  have hma (i : I) : m i ≤ a i := by
    by_contra! h
    have hh := mul_pos (sub_pos.mpr hlt) (sub_pos.mpr h)
    linarith [hmix i, hm i]
  have haw (i : I) : w i ≤ a i := by
    have hh := mul_nonneg hq.le (sub_nonneg.mpr (hma i))
    linarith [hmix i]
  refine ⟨hlt, fun i ↦ (hfloors i).trans (haw i), ?_⟩
  intro i hi
  have hma' := (hi.trans_le (hs i)).trans_le (haw i)
  have hh := mul_pos hq (sub_pos.mpr hma')
  have hwa : w i < a i := by linarith [hmix i]
  exact (hs i).trans_lt hwa

end RecursiveTrap

#print axioms RecursiveTrap.support_of_lex_extreme
#print axioms RecursiveTrap.exit_mixture
