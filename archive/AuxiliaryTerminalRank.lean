module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FunProp

/-!
# Three terminal prizes and two auxiliary coordinates

A nonzero supporting normal makes the auxiliary coordinates of three terminal labels
collinear. At a strictly positive lottery, their expected coordinates then cannot
determine the expected physical prizes `(1,0)`, `(0,2)`, and `(0,1)`.
-/

public section

namespace AuxiliaryTerminalRank

/-- Two displacement vectors perpendicular to the same nonzero normal have zero determinant. -/
theorem det_zero_of_common_normal {a b c d u v : ℝ} (normal : u ≠ 0 ∨ v ≠ 0)
    (first : u * a + v * c = 0) (second : u * b + v * d = 0) :
    a * d - b * c = 0 :=
  normal.elim
    (fun hu ↦ (mul_eq_zero.mp (show u * (a * d - b * c) = 0 by
      linear_combination d * first - c * second)).resolve_left hu)
    (fun hv ↦ (mul_eq_zero.mp (show v * (a * d - b * c) = 0 by
      linear_combination a * second - b * first)).resolve_left hv)

/-- A zero determinant gives a nontrivial redistribution between the three labels. -/
theorem exists_null_direction {a b c d : ℝ} (h : a * d - b * c = 0) :
    ∃ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) ∧ a * x + b * y = 0 ∧ c * x + d * y = 0 := by
  classical
  exact if ha : a ≠ 0 then
    ⟨-b, a, Or.inr ha, by ring, by linear_combination h⟩
  else if hc : c ≠ 0 then
    ⟨-d, c, Or.inr hc, by linear_combination -h, by ring⟩
  else
    ⟨1, 0, Or.inl one_ne_zero, by simp [not_ne_iff.mp ha], by simp [not_ne_iff.mp hc]⟩

open Filter Topology

private theorem eventually_positive_shift {p : ℝ} (hp : 0 < p) (d : ℝ) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < p + t * d :=
  (show Tendsto (fun t : ℝ ↦ p + t * d) (𝓝[>] 0) (𝓝 p) by
    simpa using (show ContinuousWithinAt (fun t : ℝ ↦ p + t * d) (Set.Ioi 0) 0 by
      fun_prop).tendsto).eventually (eventually_gt_nhds hp)

private theorem changed_prizes {p q r t x y : ℝ} (ht : 0 < t) (hne : x ≠ 0 ∨ y ≠ 0) :
    p + t * (-x - y) ≠ p ∨ 2 * (q + t * x) + (r + t * y) ≠ 2 * q + r := by
  by_contra! eqs
  have tx : t * x = 0 := by linear_combination eqs.1 + eqs.2
  have ty : t * y = 0 := by linear_combination -2 * eqs.1 - eqs.2
  exact hne.elim (fun hx ↦ (mul_ne_zero ht.ne' hx) tx) (fun hy ↦ (mul_ne_zero ht.ne' hy) ty)

private theorem scores_equal {p q r x y z c : ℝ} (hp : 0 < p) (hq : 0 < q) (hr : 0 < r)
    (mass : p + q + r = 1) (avg : p * x + q * y + r * z = c)
    (hx : x ≤ c) (hy : y ≤ c) (hz : z ≤ c) : x = c ∧ y = c ∧ z = c := by
  have defSum : p * (c - x) + q * (c - y) + r * (c - z) = 0 := by
    linear_combination c * mass - avg
  have hpx := mul_nonneg hp.le (sub_nonneg.mpr hx)
  have hqy := mul_nonneg hq.le (sub_nonneg.mpr hy)
  have hrz := mul_nonneg hr.le (sub_nonneg.mpr hz)
  exact ⟨eq_of_le_of_not_lt hx (fun h ↦ by linarith [mul_pos hp (sub_pos.mpr h)]),
    eq_of_le_of_not_lt hy (fun h ↦ by linarith [mul_pos hq (sub_pos.mpr h)]),
    eq_of_le_of_not_lt hz (fun h ↦ by linarith [mul_pos hr (sub_pos.mpr h)])⟩



/-- At every positive three-label lottery maximizing a nonconstant linear functional of two
auxiliary coordinates, another positive lottery has identical expected auxiliary coordinates
and a different expected physical prize. The three physical prizes are `(1,0)`, `(0,2)`,
and `(0,1)`, in that order. The functional's coefficients are allowed to have either sign. -/
theorem exists_lottery_same_accounts_different_prize
    {p q r a₀ a₁ a₂ b₀ b₁ b₂ u v c : ℝ}
    (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (mass : p + q + r = 1)
    (normal : u ≠ 0 ∨ v ≠ 0)
    (h₀ : u * a₀ + v * b₀ ≤ c) (h₁ : u * a₁ + v * b₁ ≤ c) (h₂ : u * a₂ + v * b₂ ≤ c)
    (avg : p * (u * a₀ + v * b₀) + q * (u * a₁ + v * b₁) + r * (u * a₂ + v * b₂) = c) :
    ∃ p' q' r' : ℝ, 0 < p' ∧ 0 < q' ∧ 0 < r' ∧ p' + q' + r' = 1 ∧
      p' * a₀ + q' * a₁ + r' * a₂ = p * a₀ + q * a₁ + r * a₂ ∧
      p' * b₀ + q' * b₁ + r' * b₂ = p * b₀ + q * b₁ + r * b₂ ∧
      (p' ≠ p ∨ 2 * q' + r' ≠ 2 * q + r) := by
  obtain ⟨h₀', h₁', h₂'⟩ := scores_equal hp hq hr mass avg h₀ h₁ h₂
  have det := det_zero_of_common_normal (a := a₁ - a₀) (b := a₂ - a₀)
    (c := b₁ - b₀) (d := b₂ - b₀) normal
    (by linear_combination h₁' - h₀') (by linear_combination h₂' - h₀')
  obtain ⟨x, y, hne, hx, hy⟩ := exists_null_direction det
  have pos : ∀ᶠ t : ℝ in 𝓝[>] 0, t ∈ Set.Ioi 0 := self_mem_nhdsWithin
  obtain ⟨t, ht, hp', hq', hr'⟩ := (pos.and ((eventually_positive_shift hp (-x - y)).and
    ((eventually_positive_shift hq x).and (eventually_positive_shift hr y)))).exists
  exact ⟨p + t * (-x - y), q + t * x, r + t * y, hp', hq', hr',
    by linear_combination mass, by linear_combination t * hx, by linear_combination t * hy,
    changed_prizes ht hne⟩

#print axioms det_zero_of_common_normal
#print axioms exists_null_direction
#print axioms exists_lottery_same_accounts_different_prize

end AuxiliaryTerminalRank

