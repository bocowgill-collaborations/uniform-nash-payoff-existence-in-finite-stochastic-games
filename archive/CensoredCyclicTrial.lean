import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exact finite cutoff equilibria in a cyclic bit game

See `zero-welfare-three-player-stage-game.md`. A finite list describes all
ordinary dates along the unique surviving public history. At each date the
trial can be stopped for zero before the independent bit choices. Every
nonzero tuple terminates at its actual prize. A live cutoff also pays zero.
-/

namespace CensoredCyclicTrial

inductive Player | a | b | c

def next : Player → Player | .a => .b | .b => .c | .c => .a
def prev : Player → Player | .a => .c | .b => .a | .c => .b

structure Round where
  proceed : ℝ
  proceed_nonneg : 0 ≤ proceed
  proceed_le : proceed ≤ 1
  bit : Player → ℝ
  bit_nonneg : ∀ i, 0 ≤ bit i
  bit_le : ∀ i, bit i ≤ 1

def allZero (r : Round) : ℝ := (1-r.bit .a)*(1-r.bit .b)*(1-r.bit .c)

def reachChild (r : Round) : ℝ := r.proceed * allZero r

def stage (r : Round) (i : Player) : ℝ :=
  r.bit i*r.bit (next i) + (1-r.bit i)*(2*r.bit (prev i))

def payoff : List Round → Player → ℝ
  | [], _ => 0
  | r :: t, i => r.proceed*stage r i + reachChild r*payoff t i

def absorption : List Round → ℝ
  | [] => 0
  | r :: t => r.proceed*(1-allZero r) + reachChild r*absorption t

/-- Change the ordinary bit at this date and then use the prescription again.
If the chosen bit is zero and both rivals play zero, the real continuation
payoff of the given tail is still available, even off the honest path. -/
def choose (r : Round) (t : List Round) (i : Player) : Bool → ℝ
  | true => r.proceed*r.bit (next i)
  | false => r.proceed*(2*r.bit (prev i) +
      (1-r.bit (next i))*(1-r.bit (prev i))*payoff t i)

/-- Only positive-probability honest children carry further Nash comparisons. -/
def LocalNash : List Round → Prop
  | [] => True
  | r :: t => (∀ i b, choose r t i b ≤ payoff (r :: t) i) ∧
      (0 < reachChild r → LocalNash t)

theorem reach_nonneg (r : Round) : 0 ≤ reachChild r :=
  mul_nonneg r.proceed_nonneg (mul_nonneg
    (mul_nonneg (sub_nonneg.mpr (r.bit_le .a)) (sub_nonneg.mpr (r.bit_le .b)))
    (sub_nonneg.mpr (r.bit_le .c)))

theorem payoff_nonneg (t : List Round) (i : Player) : 0 ≤ payoff t i := by
  induction t with
  | nil => exact le_rfl
  | cons r t ih =>
    exact add_nonneg (mul_nonneg r.proceed_nonneg
      (add_nonneg (mul_nonneg (r.bit_nonneg i) (r.bit_nonneg _))
        (mul_nonneg (sub_nonneg.mpr (r.bit_le i)) (by linarith only [r.bit_nonneg (prev i)]))))
      (mul_nonneg (reach_nonneg r) ih)

/-- A positive probability on one forces its payoff to exceed or equal zero's
payoff. At zero probability the comparison against choosing one runs the
other way. The first implication includes probability one. -/
theorem support_signs {p u v : ℝ}
    (h₀ : v ≤ p*u+(1-p)*v) (h₁ : u ≤ p*u+(1-p)*v) :
    (0 < p → v ≤ u) ∧ (p = 0 → u ≤ v) := by
  constructor
  · intro hp
    by_contra! hc
    linarith only [mul_pos hp (sub_pos.mpr hc), h₀]
  · intro hp
    simpa [hp] using h₁

theorem stage_unique (r : Round)
    (h₀ : ∀ i, 2*r.bit (prev i) ≤ stage r i)
    (h₁ : ∀ i, r.bit (next i) ≤ stage r i) : ∀ i, r.bit i = 0 := by
  have ha := support_signs (h₀ .a) (h₁ .a)
  have hb := support_signs (h₀ .b) (h₁ .b)
  have hc := support_signs (h₀ .c) (h₁ .c)
  simp only [next, prev] at ha hb hc
  have split (i : Player) : r.bit i = 0 ∨ 0 < r.bit i :=
    (r.bit_nonneg i).eq_or_lt.imp Eq.symm id
  have hall : r.bit .a = 0 ∧ r.bit .b = 0 ∧ r.bit .c = 0 := by
    obtain ⟨haPos, ha₀⟩ := ha
    obtain ⟨hbPos, hb₀⟩ := hb
    obtain ⟨hcPos, hc₀⟩ := hc
    rcases split .a with ha | ha <;> rcases split .b with hb | hb <;> rcases split .c with hc | hc <;>
      simp_all <;> linarith
  intro i
  cases i with
  | a => exact hall.1
  | b => exact hall.2.1
  | c => exact hall.2.2

/-- Exact one-move Nash inequalities at reached live nodes force zero physical
absorption mass and zero honest payoff at every finite depth. -/
theorem exact_cutoff (t : List Round) (hn : LocalNash t) :
    absorption t = 0 ∧ ∀ i, payoff t i = 0 := by
  induction t with
  | nil => exact ⟨rfl, fun _ => rfl⟩
  | cons r t ih =>
    obtain ⟨hbr, htail⟩ := hn
    have halted : reachChild r*absorption t = 0 ∧ ∀ i, reachChild r*payoff t i = 0 := by
      by_cases hr : 0 < reachChild r
      · obtain ⟨ha, hv⟩ := ih (htail hr)
        exact ⟨by rw [ha, mul_zero], fun i => by rw [hv i, mul_zero]⟩
      · have hzero := le_antisymm (le_of_not_gt hr) (reach_nonneg r)
        simp [hzero]
    have honn (i : Player) : payoff (r::t) i = r.proceed*stage r i := by
      rw [payoff, halted.2 i, add_zero]
    by_cases hp : 0 < r.proceed
    · have h₁ (i : Player) : r.bit (next i) ≤ stage r i := by
        have h := hbr i true
        rw [honn] at h
        exact le_of_mul_le_mul_left h hp
      have h₀ (i : Player) : 2*r.bit (prev i) ≤ stage r i := by
        have h := hbr i false
        rw [honn] at h
        change r.proceed*(2*r.bit (prev i) +
          (1-r.bit (next i))*(1-r.bit (prev i))*payoff t i) ≤ _ at h
        have hh := le_of_mul_le_mul_left h hp
        have hv := mul_nonneg (mul_nonneg (sub_nonneg.mpr (r.bit_le (next i)))
          (sub_nonneg.mpr (r.bit_le (prev i)))) (payoff_nonneg t i)
        linarith
      have hz := stage_unique r h₀ h₁
      constructor
      · simp [absorption, allZero, hz, halted.1]
      · intro i
        simp [honn, stage, hz]
    · have hzero := le_antisymm (le_of_not_gt hp) r.proceed_nonneg
      constructor
      · simp [absorption, hzero, halted.1]
      · intro i
        simp [honn, hzero]

#print axioms support_signs
#print axioms stage_unique
#print axioms exact_cutoff

end CensoredCyclicTrial
