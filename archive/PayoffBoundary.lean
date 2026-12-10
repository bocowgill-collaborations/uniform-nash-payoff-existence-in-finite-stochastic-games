import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Terminal rewards and one-date postponements in a cyclic quitting game

Each player plans a first date of quitting. The game ends at the first finite
date among the three dates. A quitter gets 1, a continuing player gets 3 when only
the predecessor quits, 0 when only the successor quits, and 3/2 when both quit.
Play that never stops pays 0. Date indices start at zero.
-/

namespace PayoffBoundary

noncomputable section

/-- `none` represents a plan to continue forever. -/
abbrev Date := Option ℕ

def delay (a : Date) : Date := a.map (· + 1)

/-- A finite date occurs no later than its opponent. Infinity never counts as a quit. -/
def atOrBefore : Date → Date → Bool
  | none, _ => false
  | some _, none => true
  | some a, some b => decide (a ≤ b)

/-- This player quits at the first finite date. -/
def first (a b c : Date) : Bool := atOrBefore a b && atOrBefore a c

/-- Own, predecessor and successor dates in that order. -/
def payoff (a b c : Date) : ℝ :=
  if first a b c then 1 else
  if first b a c then (if first c a b then 3 / 2 else 3) else 0

def ownGain (a b c : Date) : ℝ := payoff (delay a) b c - payoff a b c

def flag (b : Bool) : ℕ := if b then 1 else 0

/-- Zero for nontermination, otherwise the number of simultaneous first quitters. -/
def count (a b c : Date) : ℕ :=
  flag (first a b c) + flag (first b a c) + flag (first c a b)

def delayTotal : ℕ → ℝ
  | 2 => 1
  | 3 => 3 / 2
  | _ => 0

def welfare : ℕ → ℝ
  | 0 => 0
  | 1 => 4
  | 2 => 7 / 2
  | _ => 3

/-- Finite comparisons include adjacent dates, where a unique first quitter can
delay and still be one of the quitters on the new terminal date. -/
theorem event_identities (a b c : Date) :
    (ownGain a c b + ownGain b a c + ownGain c b a = delayTotal (count a b c)) ∧
    (payoff a c b + payoff b a c + payoff c b a = welfare (count a b c)) := by
  cases a <;> cases b <;> cases c
  case' none.some.some b c => rcases lt_trichotomy b c with h | h | h
  case' some.none.some a c => rcases lt_trichotomy a c with h | h | h
  case' some.some.none a b => rcases lt_trichotomy a b with h | h | h
  case' some.some.some a b c =>
    rcases lt_trichotomy a b with h₁ | h₁ | h₁ <;>
      rcases lt_trichotomy b c with h₂ | h₂ | h₂ <;>
      rcases lt_trichotomy a c with h₃ | h₃ | h₃
  all_goals first | omega | (
    simp (disch := omega) [if_pos, if_neg, ownGain, payoff, delay, count, flag, first,
      atOrBefore, delayTotal, welfare]
    try norm_num)

/-- Event masses after taking expectations. The delay gains bound multiple quitting
and a separate deviation bounds the mass that never quits. -/
theorem welfare_bounds {a₁ a₂ a₃ s ε W : ℝ}
    (ha₂ : 0 ≤ a₂) (ha₃ : 0 ≤ a₃) (hs : 0 ≤ s)
    (htotal : a₁ + a₂ + a₃ + s = 1)
    (hw : W = 4 * a₁ + (7 / 2 : ℝ) * a₂ + 3 * a₃)
    (hnone : s ≤ ε) (hdelay : a₂ + (3 / 2 : ℝ) * a₃ ≤ 3 * ε) :
    4 - 6 * ε ≤ W ∧ W ≤ 4 := by
  constructor <;> linarith

/-- Along any sequence of vanishing errors, the welfare bounds force welfare to 4. -/
theorem welfare_limit {ε W : ℕ → ℝ} (he : Filter.Tendsto ε Filter.atTop (nhds 0))
    (hw : ∀ n, 4 - 6 * ε n ≤ W n ∧ W n ≤ 4) : Filter.Tendsto W Filter.atTop (nhds 4) := by
  have hl : Filter.Tendsto (fun n ↦ 4 - 6 * ε n) Filter.atTop (nhds (4 - 6 * (0 : ℝ))) :=
    tendsto_const_nhds.sub (tendsto_const_nhds.mul he)
  simp only [mul_zero, sub_zero] at hl
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le hl tendsto_const_nhds
    (fun n ↦ (hw n).1) (fun n ↦ (hw n).2)

/-- Early date masses cover at least δ/4, while each incurs a loss of at least
δ/2 per unit mass. -/
theorem crossing_bound {m₁ m₂ m₃ δ ε : ℝ} (hδ : 0 ≤ δ)
    (hm : δ / 4 ≤ m₁ + m₂ + m₃) (h₁ : δ / 2 * m₁ ≤ ε)
    (h₂ : δ / 2 * m₂ ≤ ε) (h₃ : δ / 2 * m₃ ≤ ε) : δ ^ 2 ≤ 24 * ε := by
  nlinarith only [mul_le_mul_of_nonneg_left hm hδ, h₁, h₂, h₃]

#eval Lean.versionString
#print axioms welfare_bounds
#print axioms welfare_limit
#print axioms crossing_bound
#print axioms event_identities

end

end PayoffBoundary
