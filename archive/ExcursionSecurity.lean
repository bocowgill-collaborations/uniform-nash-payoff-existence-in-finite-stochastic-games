import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Discounted security at a return state
The finite comparison allows different probabilities of a real exit on every
cell and a response depending on the rivals' entire current product.
-/

namespace ExcursionSecurity

open scoped BigOperators

def oneStep (δ g b e v : ℝ) : ℝ := δ * g + (1 - δ) * (b + (1 - e) * v)

/-- Lowering the price pays for both a per-round error and an error proportional
to the probability of a genuine exit. -/
theorem corrected_cell {δ g b e v d A B u : ℝ} (he : 0 ≤ e)
    (hA : A ≤ δ * d) (hB : B ≤ (1 - δ) * d)
    (h : u - A - B * e ≤ oneStep δ g b e v) :
    u - v ≤ oneStep δ g b e (v - d) - (v - d) := by
  have hexit := mul_le_mul_of_nonneg_right hB he
  unfold oneStep at *
  nlinarith only [h, hA, hexit]

/-- Each rival product may need a different pure response. The same corrected
price is a subsolution for all of them. -/
theorem anchor_subsolution {C Opp Move : Type*} [Fintype C]
    (p : Opp → Move → C → ℝ) (g b e u : C → ℝ) (δ v d A B : ℝ)
    (hp : ∀ y a c, 0 ≤ p y a c) (hmass : ∀ y a, ∑ c, p y a c = 1)
    (he : ∀ c, 0 ≤ e c) (hA : A ≤ δ * d) (hB : B ≤ (1 - δ) * d)
    (hcell : ∀ c, u c - A - B * e c ≤ oneStep δ (g c) (b c) (e c) v)
    (hresp : ∀ y, ∃ a, v ≤ ∑ c, p y a c * u c) :
    ∀ y, ∃ a, v - d ≤ ∑ c, p y a c * oneStep δ (g c) (b c) (e c) (v - d) := by
  intro y
  obtain ⟨a, ha⟩ := hresp y
  refine ⟨a, ?_⟩
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun c _ =>
    mul_le_mul_of_nonneg_left (corrected_cell (he c) hA hB (hcell c)) (hp y a c))
  simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hmass, one_mul] at hsum
  linarith only [ha, hsum]

/-- The physical mean dominates the macro mean up to the floor slack times
the difference in the two reward rates. -/
theorem renewal_comparison {m Z κ invLen η : ℝ} (hk : 0 < κ)
    (h : κ ≤ invLen) (hfloor : m ≤ m + κ * Z + η) :
    m + κ * Z - (invLen - κ) * (η / κ) ≤ m + invLen * Z := by
  have hsur : -(η / κ) ≤ Z := by
    rw [← neg_div, div_le_iff₀ hk]
    linarith only [hfloor]
  have hw := mul_le_mul_of_nonneg_left hsur (sub_nonneg.mpr h)
  linarith only [hw, sub_mul invLen κ Z, mul_neg (invLen - κ) (η / κ)]

/-- The conditional duration can be long on individual trajectories. Only its
mean conditional on each endpoint enters this bound. The mass and time weights
are unnormalized, so cells of zero probability are admissible. -/
theorem endpoint_weighted_floor {C : Type*} [Fintype C]
    (p time floor : C → ℝ) (u b κ η : ℝ)
    (hmass : ∑ c, p c = 1)
    (hcoef : ∀ c, 0 ≤ p c - κ * time c)
    (hfloor : ∀ c, floor c ≤ u + η)
    (hbalance : κ * (∑ c, time c) * b =
      u - ∑ c, (p c - κ * time c) * floor c) :
    u - (1 - κ * ∑ c, time c) * (u + η) ≤ κ * (∑ c, time c) * b := by
  have hs := Finset.sum_le_sum (s := Finset.univ) (fun c _ =>
    mul_le_mul_of_nonneg_left (hfloor c) (hcoef c))
  rw [← Finset.sum_mul, Finset.sum_sub_distrib, ← Finset.mul_sum, hmass] at hs
  linarith only [hbalance, hs]

#print axioms endpoint_weighted_floor

#print axioms corrected_cell
#print axioms anchor_subsolution
#print axioms renewal_comparison

end ExcursionSecurity
