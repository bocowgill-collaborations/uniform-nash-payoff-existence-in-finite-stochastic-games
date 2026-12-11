module

public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-!
# Prices at the switches of a three-owner quitting cycle

In phase `i`, exercise gives gain `g` to the next owner and loss `l` to the
previous one. The current and next nonzero stocks are `x` and `x'`.
-/

public section

namespace ThreeOwnerCyclePrices

/-- A positive starting stock and its exact update across one leg. -/
structure Leg (g l x x' : ℝ) : Prop where
  pos : 0 < x
  lt_gain : x < g
  update : (g - x) * x' = l * x

private theorem leg_of_balance {g l n d e : ℝ} (hl : 0 < l) (hn : 0 < n)
    (hd : 0 < d) (he : 0 < e) (balance : g * d - n = l * e) :
    Leg g l (n / d) (n / e) :=
  have hlt : n < g * d := by linarith only [balance, mul_pos hl he]
  have step : g - n / d = l * e / d := by
    field_simp [hd.ne']
    exact balance
  ⟨div_pos hn hd, (div_lt_iff₀ hd).mpr hlt, by
    rw [step]
    field_simp [hd.ne', he.ne']⟩

/-- For gains with strictly larger product than losses, all three positive stocks
exist simultaneously and satisfy the cyclic update equations. -/
theorem cyclic_prices {g₁ g₂ g₃ l₁ l₂ l₃ : ℝ}
    (hg₁ : 0 < g₁) (hg₂ : 0 < g₂) (hg₃ : 0 < g₃)
    (hl₁ : 0 < l₁) (hl₂ : 0 < l₂) (hl₃ : 0 < l₃)
    (prod : l₁ * l₂ * l₃ < g₁ * g₂ * g₃) :
    ∃ x₁ x₂ x₃ : ℝ, Leg g₁ l₁ x₁ x₂ ∧ Leg g₂ l₂ x₂ x₃ ∧ Leg g₃ l₃ x₃ x₁ :=
  let n := g₁ * g₂ * g₃ - l₁ * l₂ * l₃
  let d₁ := g₂ * g₃ + l₁ * g₃ + l₁ * l₂
  let d₂ := g₃ * g₁ + l₂ * g₁ + l₂ * l₃
  let d₃ := g₁ * g₂ + l₃ * g₂ + l₃ * l₁
  have hn : 0 < n := sub_pos.mpr prod
  have h₁ : 0 < d₁ := by dsimp [d₁]; positivity
  have h₂ : 0 < d₂ := by dsimp [d₂]; positivity
  have h₃ : 0 < d₃ := by dsimp [d₃]; positivity
  ⟨n / d₁, n / d₂, n / d₃,
    leg_of_balance hl₁ hn h₁ h₂ (by dsimp [d₁, d₂, n]; ring),
    leg_of_balance hl₂ hn h₂ h₃ (by dsimp [d₂, d₃, n]; ring),
    leg_of_balance hl₃ hn h₃ h₁ (by dsimp [d₃, d₁, n]; ring)⟩

/-- The exercise probability is strictly interior. On exercise, the two changing
coordinates pay `g` and `-l`; on survival their prices are zero and `x'`. -/
theorem Leg.mixture {g l x x' : ℝ} (h : Leg g l x x') :
    0 < x / g ∧ x / g < 1 ∧
      x = (x / g) * g ∧ 0 = (x / g) * (-l) + (1 - x / g) * x' :=
  have hg : 0 < g := h.pos.trans h.lt_gain
  ⟨div_pos h.pos hg, (div_lt_one hg).mpr h.lt_gain, (div_mul_cancel₀ x hg.ne').symm,
    by
      field_simp [hg.ne']
      rw [h.update, mul_comm x l, neg_add_cancel, zero_mul]⟩

/-- Nonnegative expected receipts in the three rows at strictly positive exercise
frequencies force the gain product to dominate the loss product. -/
theorem product_of_feasible_rates {g₁ g₂ g₃ l₁ l₂ l₃ q₁ q₂ q₃ : ℝ}
    (hg₂ : 0 ≤ g₂) (hl₂ : 0 ≤ l₂) (hl₃ : 0 ≤ l₃)
    (hq₁ : 0 < q₁) (hq₂ : 0 < q₂) (hq₃ : 0 < q₃)
    (h₁ : l₂ * q₂ ≤ g₃ * q₃) (h₂ : l₃ * q₃ ≤ g₁ * q₁)
    (h₃ : l₁ * q₁ ≤ g₂ * q₂) :
    l₁ * l₂ * l₃ ≤ g₁ * g₂ * g₃ :=
  (mul_le_mul_iff_left₀ (mul_pos (mul_pos hq₁ hq₂) hq₃)).mp <|
    calc
      _ = (l₁*q₁ * (l₂*q₂)) * (l₃*q₃) := by ring
      _ ≤ (g₂*q₂ * (g₃*q₃)) * (g₁*q₁) :=
        mul_le_mul (mul_le_mul h₃ h₁ (mul_nonneg hl₂ hq₂.le) (mul_nonneg hg₂ hq₂.le)) h₂
          (mul_nonneg hl₃ hq₃.le) (mul_nonneg (mul_nonneg hg₂ hq₂.le)
            ((mul_nonneg hl₂ hq₂.le).trans h₁))
      _ = _ := by ring

/-- At equal products, positive exercise frequencies can give all three owners
exactly zero centered expected receipt. The displayed frequencies are normalized. -/
theorem zero_prices_at_equality {g₁ g₂ g₃ l₁ l₂ l₃ : ℝ}
    (hg₂ : 0 < g₂) (hg₃ : 0 < g₃) (hl₁ : 0 < l₁) (hl₂ : 0 < l₂)
    (balance : g₁*g₂*g₃ = l₁*l₂*l₃) :
    ∃ q₁ q₂ q₃ : ℝ, 0 < q₁ ∧ 0 < q₂ ∧ 0 < q₃ ∧ q₁ + q₂ + q₃ = 1 ∧
      g₃*q₃ = l₂*q₂ ∧ g₁*q₁ = l₃*q₃ ∧ g₂*q₂ = l₁*q₁ :=
  let q₁ := g₂ * g₃
  let q₂ := l₁ * g₃
  let q₃ := l₁ * l₂
  let mass := q₁ + q₂ + q₃
  have hmass : 0 < mass := by dsimp [mass, q₁, q₂, q₃]; positivity
  ⟨q₁/mass, q₂/mass, q₃/mass, div_pos (mul_pos hg₂ hg₃) hmass,
    div_pos (mul_pos hl₁ hg₃) hmass, div_pos (mul_pos hl₁ hl₂) hmass,
    by rw [← add_div, ← add_div, div_self hmass.ne'],
    by dsimp [q₂, q₃]; ring,
    by rw [← mul_div_assoc, ← mul_div_assoc, show g₁ * q₁ = l₃ * q₃ by
            simpa only [q₁, q₃, mul_assoc, mul_left_comm, mul_comm] using balance],
    by dsimp [q₁, q₂]; ring⟩

#print axioms product_of_feasible_rates
#print axioms zero_prices_at_equality

#print axioms cyclic_prices
#print axioms Leg.mixture

end ThreeOwnerCyclePrices
