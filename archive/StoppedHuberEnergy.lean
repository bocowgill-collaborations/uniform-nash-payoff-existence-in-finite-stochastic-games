import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Local quadratic variation of a stopped finite martingale

In `singleton-absorbing-calendar-audit.md`, the honest continuation payoff is
centered at one coordinate of the target. A terminal node represents absorption,
timeout, or the first monitoring alarm. The bound below applies to any resulting
finite probability tree, irrespective of its depth.
-/

namespace StoppedHuberEnergy

open scoped BigOperators
noncomputable section

def clip (a x : ℝ) : ℝ := if x < -a then -a else if a < x then a else x

def huber (a x : ℝ) : ℝ := 2 * clip a x * x - (clip a x) ^ 2

def remainder (a x y : ℝ) : ℝ := huber a y - huber a x - (2 * clip a x) * (y - x)

theorem clip_mem {a : ℝ} (ha : 0 ≤ a) (x : ℝ) : |clip a x| ≤ a := by
  unfold clip
  split
  · rw [abs_neg, abs_of_nonneg ha]
  · split
    · exact (abs_of_nonneg ha).le
    · exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem clip_of_mem {a x : ℝ} (h : |x| ≤ a) : clip a x = x := by
  obtain ⟨hl, hu⟩ := abs_le.mp h
  simp [clip, not_lt.mpr hl, not_lt.mpr hu]

theorem projection {a u : ℝ} (hu : |u| ≤ a) (y : ℝ) :
    0 ≤ (clip a y - u) * (y - clip a y) := by
  obtain ⟨hl, hh⟩ := abs_le.mp hu
  unfold clip
  split
  · apply mul_nonneg_of_nonpos_of_nonpos <;> linarith
  · split
    · apply mul_nonneg <;> linarith
    · simp

theorem remainder_nonneg {a : ℝ} (ha : 0 ≤ a) (x y : ℝ) : 0 ≤ remainder a x y := by
  have h := projection (clip_mem ha x) y
  unfold remainder huber
  nlinarith only [h, sq_nonneg (clip a y - clip a x)]

theorem huber_nonneg {a : ℝ} (ha : 0 ≤ a) (x : ℝ) : 0 ≤ huber a x := by
  have h := projection (u := 0) (by simpa using ha) x
  unfold huber
  nlinarith only [h, sq_nonneg (clip a x)]

theorem huber_le {a : ℝ} (ha : 0 ≤ a) (x : ℝ) : huber a x ≤ 2 * a * |x| := by
  have h : clip a x * x ≤ a * |x| := calc
    clip a x * x ≤ |clip a x * x| := le_abs_self _
    _ = |clip a x| * |x| := abs_mul _ _
    _ ≤ a * |x| := mul_le_mul_of_nonneg_right (clip_mem ha x) (abs_nonneg x)
  unfold huber
  nlinarith only [h, sq_nonneg (clip a x)]

def nearSquare (a x y : ℝ) : ℝ :=
  if |x| ≤ a ∧ |y| ≤ a then (y-x)^2 else 0

theorem nearSquare_le {a : ℝ} (ha : 0 ≤ a) (x y : ℝ) :
    nearSquare a x y ≤ remainder a x y := by
  by_cases h : |x| ≤ a ∧ |y| ≤ a
  · simp only [nearSquare, if_pos h, remainder, huber, clip_of_mem h.1, clip_of_mem h.2]
    linarith only [show (y-x)^2 = 2*y*y-y^2-(2*x*x-x^2)-2*x*(y-x) by ring]
  · simpa only [nearSquare, if_neg h] using remainder_nonneg ha x y

structure Law (k : ℕ) where
  mass : Fin k → ℝ
  nonneg : ∀ i, 0 ≤ mass i
  total : ∑ i, mass i = 1

def Law.mean {k} (p : Law k) (f : Fin k → ℝ) : ℝ := ∑ i, p.mass i * f i

namespace Law
variable {k : ℕ} (p : Law k)

theorem mean_const (v : ℝ) : p.mean (fun _ ↦ v) = v := by
  simp [mean, ← Finset.sum_mul, p.total]

theorem mean_add (f g : Fin k → ℝ) :
    p.mean (fun i ↦ f i + g i) = p.mean f + p.mean g := by
  simp [mean, mul_add, Finset.sum_add_distrib]

theorem mean_sub (f g : Fin k → ℝ) :
    p.mean (fun i ↦ f i - g i) = p.mean f - p.mean g := by
  simp [mean, mul_sub, Finset.sum_sub_distrib]

theorem mean_scale (c : ℝ) (f : Fin k → ℝ) :
    p.mean (fun i ↦ c * f i) = c * p.mean f := by
  simp [mean, Finset.mul_sum, mul_left_comm]

theorem mean_mono {f g : Fin k → ℝ} (h : ∀ i, f i ≤ g i) : p.mean f ≤ p.mean g :=
  Finset.sum_le_sum (fun i _ ↦ mul_le_mul_of_nonneg_left (h i) (p.nonneg i))

theorem mean_remainder (a : ℝ) (z : Fin k → ℝ) :
    p.mean (fun i ↦ remainder a (p.mean z) (z i)) =
      p.mean (fun i ↦ huber a (z i)) - huber a (p.mean z) := by
  simp [remainder, mean_sub, mean_const, mean_scale]

end Law

inductive Tree where
  | leaf (x : ℝ)
  | node {k : ℕ} (p : Law k) (child : Fin k → Tree)

namespace Tree

def terminal (f : ℝ → ℝ) : Tree → ℝ
  | .leaf x => f x
  | .node p child => p.mean fun i ↦ (child i).terminal f

def value (t : Tree) : ℝ := t.terminal id

def edges (f : ℝ → ℝ → ℝ) : Tree → ℝ
  | .leaf _ => 0
  | .node p child => p.mean fun i ↦
    f (p.mean fun j ↦ (child j).value) (child i).value + (child i).edges f

def boundedLeaves (M : ℝ) : Tree → Prop
  | .leaf x => |x| ≤ M
  | .node _ child => ∀ i, (child i).boundedLeaves M

theorem edges_mono (t : Tree) {f g : ℝ → ℝ → ℝ} (h : ∀ x y, f x y ≤ g x y) :
    t.edges f ≤ t.edges g := by
  induction t with
  | leaf _ => rfl
  | node p child ih => exact p.mean_mono (fun i ↦ add_le_add (h _ _) (ih i))

/-- The linear part of the remainder has conditional mean zero at every node. -/
theorem telescope (t : Tree) (a : ℝ) :
    t.edges (remainder a) = t.terminal (huber a) - huber a t.value := by
  induction t with
  | leaf x => simp [value, terminal, edges]
  | node p child ih =>
    change p.mean (fun i ↦ remainder a (p.mean fun j ↦ (child j).value) (child i).value +
      (child i).edges (remainder a)) = _
    simp_rw [ih]
    rw [p.mean_add, p.mean_remainder, p.mean_sub]
    change _ = p.mean (fun i ↦ (child i).terminal (huber a)) -
      huber a (p.mean fun i ↦ (child i).value)
    ring

theorem terminal_huber_le (t : Tree) {a M : ℝ} (ha : 0 ≤ a) (h : t.boundedLeaves M) :
    t.terminal (huber a) ≤ 2*a*M := by
  induction t with
  | leaf x =>
    exact (huber_le ha x).trans (mul_le_mul_of_nonneg_left h (by linarith : 0 ≤ 2*a))
  | node p child ih =>
    exact (p.mean_mono (fun i ↦ ih i (h i))).trans_eq (p.mean_const _)

/-- For centered terminal payoffs bounded by M, the honest sum of squared increments
with both endpoints within a of the center is at most 2aM, uniformly in the depth. -/
theorem local_energy (t : Tree) {a M : ℝ} (ha : 0 ≤ a) (h : t.boundedLeaves M) :
    t.edges (nearSquare a) ≤ 2*a*M := calc
  t.edges (nearSquare a) ≤ t.edges (remainder a) := t.edges_mono (nearSquare_le ha)
  _ = t.terminal (huber a) - huber a t.value := t.telescope a
  _ ≤ t.terminal (huber a) := sub_le_self _ (huber_nonneg ha _)
  _ ≤ 2*a*M := t.terminal_huber_le ha h

end Tree

#print axioms remainder_nonneg
#print axioms nearSquare_le
#print axioms Tree.telescope
#print axioms Tree.local_energy

end
end StoppedHuberEnergy
