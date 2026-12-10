import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A unilateral change of law on a finite probability tree

The designated player samples at the nodes marked true. At each such node the player can
tilt the probabilities toward children with higher honest conditional payoffs. Every other
sampling kernel stays fixed. The tilt stops when its likelihood leaves the open middle band.
The expected payoff gain is half the honest expected sum of the squared increments used.
-/

namespace OwnMoveLikelihood

open scoped BigOperators
noncomputable section

abbrev Payoff := Set.Icc (0 : ℝ) 1
abbrev Capital := Set.Ioc (0 : ℝ) 2

structure Kernel (n : ℕ) where
  mass : Fin n → ℝ
  nonneg : ∀ j, 0 ≤ mass j
  total : ∑ j, mass j = 1

def Kernel.avg {n} (p : Kernel n) (f : Fin n → ℝ) : ℝ :=
  ∑ j, p.mass j * f j

namespace Kernel

variable {n : ℕ} (p : Kernel n)

theorem avg_const (a : ℝ) : p.avg (fun _ ↦ a) = a := by
  simp [avg, ← Finset.sum_mul, p.total]

theorem avg_add (f g : Fin n → ℝ) :
    p.avg (fun j ↦ f j + g j) = p.avg f + p.avg g := by
  simp [avg, mul_add, Finset.sum_add_distrib]

theorem avg_sub (f g : Fin n → ℝ) :
    p.avg (fun j ↦ f j - g j) = p.avg f - p.avg g := by
  simp [avg, mul_sub, Finset.sum_sub_distrib]

theorem avg_scale (a : ℝ) (f : Fin n → ℝ) :
    p.avg (fun j ↦ a * f j) = a * p.avg f := by
  simp [avg, Finset.mul_sum, mul_left_comm]

def payoff (f : Fin n → Payoff) : Payoff :=
  ⟨p.avg (fun j ↦ (f j : ℝ)), Finset.sum_nonneg (fun j _ ↦ mul_nonneg (p.nonneg j) (f j).2.1),
    calc ∑ j, p.mass j * (f j : ℝ) ≤ ∑ j, p.mass j * 1 :=
          Finset.sum_le_sum (fun j _ ↦ mul_le_mul_of_nonneg_left (f j).2.2 (p.nonneg j))
         _ = 1 := by simpa using p.total⟩

end Kernel

def enabled (own : Bool) (c : Capital) : Prop :=
  own = true ∧ 1 / 2 < (c : ℝ) ∧ (c : ℝ) < 3 / 2

def next (own : Bool) (c : Capital) (u v : Payoff) : Capital := by
  classical
  exact if h : enabled own c then
    ⟨(c : ℝ) + ((v : ℝ) - (u : ℝ)) / 2, by
      exact ⟨by linarith [h.2.1, v.2.1, u.2.2], by linarith [h.2.2, v.2.2, u.2.1]⟩⟩
  else c

def charge (own : Bool) (c : Capital) (u v : Payoff) : ℝ := by
  classical
  exact if enabled own c then ((v : ℝ) - (u : ℝ)) ^ 2 else 0

variable {n : ℕ}

theorem next_mean (p : Kernel n) (own : Bool) (c : Capital) (f : Fin n → Payoff) :
    p.avg (fun j ↦ (next own c (p.payoff f) (f j) : ℝ)) = c := by
  classical
  by_cases h : enabled own c
  · simp only [next, dif_pos h]
    simp_rw [div_eq_mul_inv, mul_comm _ (2 : ℝ)⁻¹]
    rw [p.avg_add, p.avg_const, p.avg_scale, p.avg_sub, p.avg_const]
    simp [Kernel.payoff]
  · simpa [next, h] using p.avg_const (c : ℝ)

/-- At each node the new mass is the old mass times the child-to-parent likelihood ratio. -/
def tilted (p : Kernel n) (own : Bool) (c : Capital) (f : Fin n → Payoff) : Kernel n where
  mass j := p.mass j * (next own c (p.payoff f) (f j) : ℝ) / (c : ℝ)
  nonneg j := div_nonneg (mul_nonneg (p.nonneg j) (next own c (p.payoff f) (f j)).2.1.le) c.2.1.le
  total := by
    simp_rw [div_eq_mul_inv]
    rw [← Finset.sum_mul]
    change p.avg _ * (c : ℝ)⁻¹ = 1
    rw [next_mean, mul_inv_cancel₀ c.2.1.ne']

theorem unchanged (p : Kernel n) (own : Bool) (c : Capital) (f : Fin n → Payoff)
    (h : ¬enabled own c) (j : Fin n) : (tilted p own c f).mass j = p.mass j := by
  classical
  simp [tilted, next, h, c.2.1.ne']

/-- The one-step gain includes the conditional square of the honest value increment. -/
theorem next_value (p : Kernel n) (own : Bool) (c : Capital) (f : Fin n → Payoff) :
    p.avg (fun j ↦ 2 * (next own c (p.payoff f) (f j) : ℝ) * (f j : ℝ)) =
      2 * (c : ℝ) * (p.payoff f : ℝ) + p.avg (fun j ↦ charge own c (p.payoff f) (f j)) := by
  classical
  let u := p.payoff f
  change p.avg (fun j ↦ 2 * (next own c u (f j) : ℝ) * (f j : ℝ)) = _
  by_cases h : enabled own c
  · have step (j : Fin n) : 2 * (next own c u (f j) : ℝ) * (f j : ℝ) =
        (2 * (c : ℝ) * (f j : ℝ) + charge own c u (f j)) +
          (u : ℝ) * ((f j : ℝ) - (u : ℝ)) := by
      simp [next, charge, h]
      ring
    simp_rw [step]
    rw [p.avg_add, p.avg_add, p.avg_scale, p.avg_scale, p.avg_sub, p.avg_const]
    simp [u, Kernel.payoff]
  · simpa [next, charge, h, p.avg_const, Kernel.payoff] using
      (p.avg_scale (2 * (c : ℝ)) (fun j ↦ (f j : ℝ)))

inductive Tree where
  | leaf (r : Payoff)
  | node {n : ℕ} (own : Bool) (p : Kernel n) (child : Fin n → Tree)

namespace Tree

def value : Tree → Payoff
  | .leaf r => r
  | .node _ p child => p.payoff (fun j ↦ (child j).value)

/-- Expected terminal payoff when the designated player uses the tilted kernels. -/
def tiltedValue : Tree → Capital → ℝ
  | .leaf r, _ => r
  | .node own p child, c =>
    let f := fun j ↦ (child j).value
    (tilted p own c f).avg (fun j ↦ (child j).tiltedValue (next own c (p.payoff f) (f j)))

/-- The cumulative squared increments are evaluated using the original kernels. -/
def energy : Tree → Capital → ℝ
  | .leaf _, _ => 0
  | .node own p child, c =>
    let f := fun j ↦ (child j).value
    p.avg (fun j ↦ charge own c (p.payoff f) (f j) +
      (child j).energy (next own c (p.payoff f) (f j)))

theorem weighted_gain (t : Tree) (c : Capital) :
    2 * (c : ℝ) * t.tiltedValue c = 2 * (c : ℝ) * (t.value : ℝ) + t.energy c := by
  induction t generalizing c with
  | leaf r => simp [value, energy, tiltedValue]
  | node own p child ih =>
    let f := fun j ↦ (child j).value
    let k := fun j ↦ next own c (p.payoff f) (f j)
    calc
      2 * (c : ℝ) * (tilted p own c f).avg (fun j ↦ (child j).tiltedValue (k j)) =
          p.avg (fun j ↦ 2 * (k j : ℝ) * (child j).tiltedValue (k j)) := by
            unfold Kernel.avg
            rw [Finset.mul_sum]
            apply Finset.sum_congr rfl
            intro j _
            change 2 * (c : ℝ) * (p.mass j * (k j : ℝ) / (c : ℝ) * _) = _
            field_simp [c.2.1.ne']
      _ = p.avg (fun j ↦ 2 * (k j : ℝ) * ((child j).value : ℝ) + (child j).energy (k j)) := by
            exact congrArg p.avg (funext (fun j ↦ ih j (k j)))
      _ = 2 * (c : ℝ) * (p.payoff f : ℝ) +
          p.avg (fun j ↦ charge own c (p.payoff f) (f j) + (child j).energy (k j)) := by
            rw [p.avg_add, p.avg_add (fun j ↦ charge own c (p.payoff f) (f j))]
            rw [← add_assoc, add_left_inj]
            exact next_value p own c f

def initial : Capital := ⟨1, by constructor <;> norm_num⟩

theorem gain_eq_half_energy (t : Tree) :
    t.tiltedValue initial - (t.value : ℝ) = t.energy initial / 2 := by
  linarith only [show 2 * (1 : ℝ) * t.tiltedValue initial =
    2 * 1 * (t.value : ℝ) + t.energy initial from weighted_gain t initial]

/-- A path records every sampled branch, including choices of zero probability. -/
def Path : Tree → Type
  | .leaf _ => Unit
  | .node _ _ child => (j : _) × (child j).Path

def pathMass : (t : Tree) → t.Path → ℝ
  | .leaf _, _ => 1
  | .node _ p child, ⟨j, tail⟩ => p.mass j * (child j).pathMass tail

def finalCapital : (t : Tree) → Capital → t.Path → Capital
  | .leaf _, c, _ => c
  | .node own p child, c, ⟨j, tail⟩ =>
    let f := fun a ↦ (child a).value
    (child j).finalCapital (next own c (p.payoff f) (f j)) tail

def tiltedMass : (t : Tree) → Capital → t.Path → ℝ
  | .leaf _, _, _ => 1
  | .node own p child, c, ⟨j, tail⟩ =>
    let f := fun a ↦ (child a).value
    (tilted p own c f).mass j * (child j).tiltedMass (next own c (p.payoff f) (f j)) tail

/-- The terminal likelihood telescopes even on paths of zero original probability. -/
theorem path_likelihood (t : Tree) (c : Capital) (a : t.Path) :
    (c : ℝ) * t.tiltedMass c a = t.pathMass a * (t.finalCapital c a : ℝ) := by
  induction t generalizing c with
  | leaf r => simp [tiltedMass, pathMass, finalCapital]
  | node own p child ih =>
    obtain ⟨j, tail⟩ := a
    let f := fun i ↦ (child i).value
    let d := next own c (p.payoff f) (f j)
    change (c : ℝ) * (p.mass j * (d : ℝ) / (c : ℝ) * (child j).tiltedMass d tail) =
      p.mass j * (child j).pathMass tail * ((child j).finalCapital d tail : ℝ)
    calc
      _ = p.mass j * ((d : ℝ) * (child j).tiltedMass d tail) := by field_simp [c.2.1.ne']
      _ = _ := by rw [ih j d tail, mul_assoc]

theorem pathMass_nonneg (t : Tree) (a : t.Path) : 0 ≤ t.pathMass a := by
  induction t with
  | leaf r => simp [pathMass]
  | node own p child ih =>
    obtain ⟨j, tail⟩ := a
    exact mul_nonneg (p.nonneg j) (ih j tail)

theorem tiltedMass_le_two (t : Tree) (a : t.Path) :
    t.tiltedMass initial a ≤ 2 * t.pathMass a := by
  have h := t.path_likelihood initial a
  change 1 * _ = _ at h
  rw [one_mul] at h
  rw [h, mul_comm (2 : ℝ)]
  exact mul_le_mul_of_nonneg_left (t.finalCapital initial a).2.2 (t.pathMass_nonneg a)

end Tree

#print axioms next_mean
#print axioms unchanged
#print axioms Tree.gain_eq_half_energy
#print axioms Tree.tiltedMass_le_two

end
end OwnMoveLikelihood
