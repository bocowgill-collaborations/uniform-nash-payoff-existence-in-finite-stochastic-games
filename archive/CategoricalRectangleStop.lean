import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Deviation attempts from a safe rectangle

This is the finite-horizon estimate in `categorical-absorption-floor-audit.md`.
After any public history the deviator may choose a new action distribution.
The conditional live-successor law for each action may carry any finite
transcript, with a separate future tree for every action and surviving transcript.
-/

namespace CategoricalRectangleStop

noncomputable section

/-- The binary own-prize condition either supplies a positive global maximum
covering the owner's price, or every unary row has zero absorbing contribution. -/
theorem categorical_alternative {I R : Type*} (owner : R → I) (h prize : R → ℝ)
    (M w : I → ℝ) (hh : ∀ r, 0 ≤ h r) (hM : ∀ i, 0 ≤ M i) (hw : ∀ i, w i ≤ M i)
    (binary : ∀ r, 0 < h r → prize r = 0 ∨ prize r = M (owner r)) :
    (∃ r, 0 < h r ∧ 0 < prize r ∧ prize r = M (owner r) ∧ w (owner r) ≤ prize r) ∨
      ∀ r, h r * prize r = 0 := by
  classical
  by_cases ex : ∃ r, 0 < h r ∧ 0 < prize r ∧ prize r = M (owner r) ∧ w (owner r) ≤ prize r
  · exact Or.inl ex
  right
  intro r
  rcases (hh r).eq_or_lt with he | hp
  · rw [← he, zero_mul]
  rcases binary r hp with he | he
  · rw [he, mul_zero]
  rcases (hM (owner r)).eq_or_lt with hm | hm
  · rw [he, ← hm, mul_zero]
  · exact (ex ⟨r, hp, he.symm ▸ hm, he, he.symm ▸ hw (owner r)⟩).elim

/-- In particular this zero contribution persists when rivals mix over their
pure tuples. The formula works for any finite joint distribution of rivals. -/
theorem mixed_zero {R : Type*} [Fintype R] (p h prize : R → ℝ)
    (hz : ∀ r, h r*prize r = 0) : ∑ r, p r*(h r*prize r) = 0 := by simp [hz]

structure Row where
  outside : Bool
  hazard : ℝ
  flow : ℝ
  /-- Unconditional contribution from absorption to one future date's reward. -/
  terminal : ℝ
  hazard_nonneg : 0 ≤ hazard

structure Stage (a k : ℕ) where
  p : Fin a → ℝ
  row : Fin a → Row
  live : Fin a → Fin k → ℝ
  p_nonneg : ∀ b, 0 ≤ p b
  p_total : ∑ b, p b = 1
  live_nonneg : ∀ b j, 0 ≤ live b j
  balance : ∀ b, (row b).hazard + ∑ j, live b j = 1

inductive Tree : ℕ → Type
  | deadline : Tree 0
  | stage {n a k : ℕ} (s : Stage a k) (kids : Fin a → Fin k → Tree n) : Tree (n+1)

def mean {k : ℕ} (p f : Fin k → ℝ) : ℝ := ∑ j, p j*f j

/-- Live dates pay f. An absorption contributes the row's unconditional
permanent payment z on each of the remaining dates. -/
def accrued (f z : Row → ℝ) : {n : ℕ} → Tree n → ℝ
  | _, .deadline => 0
  | n+1, .stage s kids => mean s.p (fun b => f (s.row b)+(n : ℝ)*z (s.row b) +
       mean (s.live b) (fun j => accrued f z (kids b j)))

def absorption {n : ℕ} (T : Tree n) := accrued Row.hazard (fun _ => 0) T

def Every (P : Row → Prop) : {n : ℕ} → Tree n → Prop
  | _, .deadline => True
  | _, .stage s kids => (∀ b, P (s.row b)) ∧ ∀ b j, Every P (kids b j)

private theorem mono {k : ℕ} (p : Fin k → ℝ) (hp : ∀ j, 0 ≤ p j)
    {f g : Fin k → ℝ} (h : ∀ j, f j ≤ g j) : mean p f ≤ mean p g :=
  Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (h j) (hp j))

private theorem affine {k : ℕ} (p f : Fin k → ℝ) (u c : ℝ) :
    mean p (fun j => u+c*f j) = (∑ j, p j)*u + c*mean p f := by
  simp only [mean, mul_add, Finset.sum_add_distrib, Finset.sum_mul, Finset.mul_sum, mul_left_comm]

theorem absorption_le_one {n : ℕ} (T : Tree n) : absorption T ≤ 1 := by
  induction T with
  | deadline => exact zero_le_one
  | stage s kids ih =>
    have hloc (b) : mean (s.live b) (fun j => absorption (kids b j)) ≤ ∑ j, s.live b j := by
      have h := mono _ (s.live_nonneg b) (fun j => ih b j)
      simpa [mean] using h
    have h := mono _ s.p_nonneg (g := fun _ => 1) (fun b =>
      show (s.row b).hazard + mean (s.live b) (fun j => absorption (kids b j)) ≤ 1 by
        linarith only [hloc b, s.balance b])
    simpa [absorption, accrued, mean, s.p_total] using h

/-- Charge a local payoff excess to genuine absorption probability. Summing
the charges leaves the probability of absorption before the deadline. -/
theorem weighted_stopping {n : ℕ} (T : Tree n) (f z : Row → ℝ) {u K : ℝ}
    (hu : 0 ≤ u) (H : Every (fun r => f r ≤ u+K*r.hazard ∧ z r ≤ 0) T) :
    accrued f z T ≤ (n : ℝ)*u+K*absorption T := by
  induction T with
  | deadline => simp [accrued, absorption]
  | @stage n a k s kids ih =>
    obtain ⟨hrows, hkids⟩ := H
    have hloc (b) : f (s.row b)+(n : ℝ)*z (s.row b) +
        mean (s.live b) (fun j => accrued f z (kids b j)) ≤
        ((n : ℝ)+1)*u+K*((s.row b).hazard + mean (s.live b) (fun j => absorption (kids b j))) := by
      have hk := mono _ (s.live_nonneg b) (fun j => ih b j (hkids b j))
      rw [affine] at hk
      have hs : ∑ j, s.live b j ≤ 1 := by linarith only [s.balance b, (s.row b).hazard_nonneg]
      have hcont := mul_le_mul_of_nonneg_right hs (mul_nonneg (Nat.cast_nonneg n) hu)
      linarith only [hk, (hrows b).1, mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg n) (hrows b).2, hcont]
    have h := mono _ s.p_nonneg hloc
    rw [affine, s.p_total, one_mul] at h
    simpa [absorption, accrued, Nat.cast_add, Nat.cast_one] using h

def indicator (r : Row) : ℝ := if r.outside then 1 else 0

def Rectangle (p u M : ℝ) (r : Row) : Prop :=
  r.terminal = 0 ∧ (if r.outside then p ≤ r.hazard ∧ r.flow ≤ M else r.flow ≤ u)

private theorem weaken {P Q : Row → Prop} {n : ℕ} (T : Tree n)
    (H : Every P T) (h : ∀ r, P r → Q r) : Every Q T := by
  induction T with
  | deadline => trivial
  | stage s kids ih => exact ⟨fun b => h _ (H.1 b), fun b j => ih b j (H.2 b j)⟩

/-- Expected outside attempts against any adaptive prescription are at most
the genuine absorption probability divided by the lower trial hazard. -/
theorem expected_attempts {n : ℕ} (T : Tree n) {p u M : ℝ} (hp : 0 < p)
    (H : Every (Rectangle p u M) T) : accrued indicator (fun _ => 0) T ≤ absorption T / p := by
  have h := weighted_stopping T indicator (fun _ => 0) (u := 0) (K := 1/p) le_rfl
    (weaken T H (by
      intro r h
      refine ⟨?_, le_rfl⟩
      cases hy : r.outside with
      | false => simpa [indicator, hy] using mul_nonneg (one_div_nonneg.mpr hp.le) r.hazard_nonneg
      | true =>
        have h' : p ≤ r.hazard := (by simpa [Rectangle, hy] using h : r.terminal = 0 ∧ p ≤ r.hazard ∧ r.flow ≤ M).2.1
        simp only [indicator, hy, if_true, zero_add, one_div, ← div_eq_inv_mul]
        exact (one_le_div hp).mpr h'))
  simpa [div_eq_mul_inv, mul_comm] using h

/-- Uniform horizon bound when inside play earns at most u and every outside
trial earns at most M on the attempt date and has zero mean permanent prize. -/
theorem uniform_average {n : ℕ} (T : Tree n) (hn : 0 < n) {p u M : ℝ}
    (hp : 0 < p) (hu : 0 ≤ u) (hM : 0 ≤ M) (H : Every (Rectangle p u M) T) :
    accrued Row.flow Row.terminal T / (n : ℝ) ≤ u + M/(p*(n : ℝ)) := by
  have h := weighted_stopping T Row.flow Row.terminal hu (K := M/p)
    (weaken T H (by
      intro r h
      refine ⟨?_, h.1.le⟩
      have hnon := mul_nonneg (div_nonneg hM hp.le) r.hazard_nonneg
      cases hy : r.outside with
      | false =>
        have hs : r.flow ≤ u := (by simpa [Rectangle, hy] using h : r.terminal = 0 ∧ r.flow ≤ u).2
        linarith
      | true =>
        have hs : r.terminal = 0 ∧ p ≤ r.hazard ∧ r.flow ≤ M := by simpa [Rectangle, hy] using h
        have he : (M/p)*p = M := div_mul_cancel₀ M hp.ne'
        linarith only [hs.2.2, hu, he, mul_le_mul_of_nonneg_left hs.2.1 (div_nonneg hM hp.le)]))
  have hbudget := mul_le_mul_of_nonneg_left (absorption_le_one T) (div_nonneg hM hp.le)
  apply (div_le_iff₀ (Nat.cast_pos.mpr hn)).mpr
  have he : (u+M/(p*(n : ℝ)))*(n : ℝ) = (n : ℝ)*u+M/p := by
    field_simp [hp.ne', (Nat.cast_pos (α := ℝ).mpr hn).ne']
  rw [he]
  linarith

#print axioms categorical_alternative
#print axioms mixed_zero
#print axioms weighted_stopping
#print axioms expected_attempts
#print axioms uniform_average

end

end CategoricalRectangleStop
