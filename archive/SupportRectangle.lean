import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Data.Fintype.Pi
import Mathlib.Topology.Instances.Real.Lemmas

/-! # Closure of an enlarged product support

When one action tuple carries a fixed fraction of progress and the ratio of total
leakage to progress tends to zero, replacing any of its coordinates by an action
of positive limiting probability preserves zero leakage at the resulting pure tuple.
-/

namespace SupportRectangle

open Filter
open scoped BigOperators Topology

variable {I : Type*} [Fintype I]

/-- Multiplying distinct coordinatewise lower bounds preserves their product. -/
theorem scaled_product (c p q : I → ℝ) (hc : ∀ i, 0 ≤ c i) (hp : ∀ i, 0 ≤ p i)
    (h : ∀ i, c i * p i ≤ q i) : (∏ i, c i) * (∏ i, p i) ≤ ∏ i, q i :=
  Finset.prod_mul_distrib (s := Finset.univ) (f := c) (g := p) ▸
    Finset.prod_le_prod (fun i _ ↦ mul_nonneg (hc i) (hp i)) (fun i _ ↦ h i)

/-- A common factor has exponent equal to the number of players. -/
theorem common_factor (c : ℝ) (p q : I → ℝ) (hc : 0 ≤ c) (hp : ∀ i, 0 ≤ p i)
    (h : ∀ i, c * p i ≤ q i) : c ^ Fintype.card I * (∏ i, p i) ≤ ∏ i, q i := by
  simpa using scaled_product (fun _ ↦ c) p q (fun _ ↦ hc) hp h

variable [DecidableEq I] {A : I → Type*} [∀ i, Fintype (A i)]

/-- A pure physical departure probability vanishes on the entire rectangle generated
by an appreciable progress tuple and the limiting marginal supports. -/
theorem rectangle_closed (x : ℕ → (i : I) → A i → ℝ) (limit : (i : I) → A i → ℝ)
    (hx : ∀ n i d, 0 ≤ x n i d) (hx₁ : ∀ n i d, x n i d ≤ 1)
    (hlim : ∀ i d, Tendsto (fun n ↦ x n i d) atTop (𝓝 (limit i d)))
    (a : (i : I) → A i) (progress : ℕ → ℝ) (hprogress : ∀ n, 0 < progress n)
    (k : ℝ) (hk : 0 < k) (ha : ∀ n, k * progress n ≤ ∏ i, x n i (a i))
    (leak : ((i : I) → A i) → ℝ) (hleak : ∀ z, 0 ≤ leak z)
    (hratio : Tendsto (fun n ↦ (∑ z, leak z * ∏ i, x n i (z i)) / progress n) atTop (𝓝 0))
    (b : (i : I) → A i) (hb : ∀ i, b i = a i ∨ 0 < limit i (b i)) : leak b = 0 := by
  classical
  let c (i : I) : ℝ := if b i = a i then 1 else limit i (b i) / 2
  have hc (i : I) : 0 < c i := by
    by_cases h : b i = a i
    · simp [c, h]
    · simpa [c, h] using half_pos ((hb i).resolve_left h)
  have hrow (i : I) : ∀ᶠ n in atTop, c i * x n i (a i) ≤ x n i (b i) := by
    by_cases h : b i = a i
    · simp [c, h]
    · have hhalf := (hlim i (b i)).eventually_const_lt (half_lt_self ((hb i).resolve_left h))
      exact hhalf.mono fun n hn ↦
        (mul_le_of_le_one_right (hc i).le (hx₁ n i (a i))).trans (by simpa [c, h] using hn.le)
  have hlower : ∀ᶠ n in atTop, leak b * ((∏ i, c i) * k) ≤
      (∑ z, leak z * ∏ i, x n i (z i)) / progress n := by
    filter_upwards [eventually_all.mpr hrow] with n hn
    apply (le_div_iff₀ (hprogress n)).mpr
    have hmass := (mul_le_mul_of_nonneg_left (ha n)
      (Finset.prod_nonneg fun i _ ↦ (hc i).le)).trans
      (scaled_product c (fun i ↦ x n i (a i)) (fun i ↦ x n i (b i))
        (fun i ↦ (hc i).le) (fun i ↦ hx n i (a i)) hn)
    calc
      leak b * ((∏ i, c i) * k) * progress n =
          leak b * ((∏ i, c i) * (k * progress n)) := by simp only [mul_assoc]
      _ ≤ leak b * ∏ i, x n i (b i) := mul_le_mul_of_nonneg_left hmass (hleak b)
      _ ≤ ∑ z, leak z * ∏ i, x n i (z i) := Finset.single_le_sum
          (fun z _ ↦ mul_nonneg (hleak z) (Finset.prod_nonneg fun i _ ↦ hx n i (z i)))
          (Finset.mem_univ b)
  have hzero := ge_of_tendsto hratio hlower
  exact le_antisymm (nonpos_of_mul_nonpos_left hzero
    (mul_pos (Finset.prod_pos fun i _ ↦ hc i) hk)) (hleak b)

#print axioms scaled_product
#print axioms common_factor
#print axioms rectangle_closed

end SupportRectangle
