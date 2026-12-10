module

public import Mathlib.Data.Real.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.List.Forall2
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-!
# A four-player terminal game with a finite deadline

The players are numbered 0 to 3. The partners are 0 and 1, and 2 and 3. A sole
quitter earns zero. Against one quitting rival a continuing player earns 4 if
they are partners, and −1 otherwise. Against multiple quitting rivals a continuing
player earns 3600. Joining a nonempty set of quitting rivals changes this payment by
10 for one's predecessor and −30 for each other quitting rival.
-/

@[expose] public section

namespace FourPlayerTimeout

noncomputable section

abbrev Player := Fin 4
abbrev Row := Player → ℝ

def pred (i : Player) : Player := i + 3
def succ (i : Player) : Player := i + 1
def opposite (i : Player) : Player := i + 2
def partner : Player → Player := ![1, 0, 3, 2]

def singletonPay (i j : Player) : ℝ := if partner i = j then 4 else -1

/-- The last three flags are the moves of the predecessor, successor and opposite
player. The continuation v applies only when everyone continues. -/
def table (i : Player) (v : ℝ) (own a b c : Bool) : ℝ :=
  if a || b || c then
    (if (a && b) || (a && c) || (b && c) then 3600 else
      if a then singletonPay i (pred i) else
      if b then singletonPay i (succ i) else singletonPay i (opposite i)) +
    (if own then (if a then 10 else 0) - (if b then 30 else 0) - (if c then 30 else 0) else 0)
  else if own then 0 else v

def mix (p l r : ℝ) : ℝ := (1-p)*l + p*r

def rivals (p : Row) (i : Player) (f : Bool → Bool → Bool → ℝ) : ℝ :=
  let third := fun a b ↦ mix (p (opposite i)) (f a b false) (f a b true)
  let second := fun a ↦ mix (p (succ i)) (third a false) (third a true)
  mix (p (pred i)) (second false) (second true)

def action (p : Row) (i : Player) (v : ℝ) (b : Bool) : ℝ := rivals p i (table i v b)

def stage (p : Row) (i : Player) (v : ℝ) : ℝ :=
  mix (p i) (action p i v false) (action p i v true)

def gain (p : Row) (i : Player) (v : ℝ) : ℝ := action p i v true - action p i v false

/-- The expected gain computed from the full coalition table. -/
theorem gain_eq (p : Row) (i : Player) (v : ℝ) :
    gain p i v = -v*(1-p (pred i))*(1-p (succ i))*(1-p (opposite i)) +
      10*p (pred i) - 30*p (succ i) - 30*p (opposite i) := by
  simp [gain, action, rivals, mix, table]
  ring

def survival (p : Row) : ℝ := (1-p 0)*(1-p 1)*(1-p 2)*(1-p 3)

theorem stage_change (p : Row) (i : Player) (u v : ℝ) :
    stage p i u - stage p i v = survival p * (u-v) := by
  have hf : (1-p i)*(1-p (pred i))*(1-p (succ i))*(1-p (opposite i)) = survival p := by
    fin_cases i
    · change (1-p 0)*(1-p 3)*(1-p 1)*(1-p 2) = _
      unfold survival
      ring
    · change (1-p 1)*(1-p 0)*(1-p 2)*(1-p 3) = _
      unfold survival
      ring
    · change (1-p 2)*(1-p 1)*(1-p 3)*(1-p 0) = _
      unfold survival
      ring
    · change (1-p 3)*(1-p 2)*(1-p 0)*(1-p 1) = _
      unfold survival
      ring
  rw [← hf]
  simp [stage, action, rivals, table, mix]
  ring

def value : List Row → Row → Row
  | [], timeout, i => timeout i
  | p::ps, timeout, i => stage p i (value ps timeout i)

def reach : List Row → ℝ
  | [] => 1
  | p::ps => survival p * reach ps

/-- Changing an arbitrary suffix affects payoffs only when the prefix survives. -/
theorem prefix_change (pre tail₁ tail₂ : List Row) (v : Row) (i : Player) :
    value (pre ++ tail₁) v i - value (pre ++ tail₂) v i =
      reach pre * (value tail₁ v i - value tail₂ v i) := by
  induction pre with
  | nil => simp [reach]
  | cons p ps ih =>
    simp only [List.cons_append, value, reach, stage_change, ih, mul_assoc]

def Legal (p : Row) : Prop := ∀ i, 0 ≤ p i ∧ p i ≤ 1

/-- A unilateral change may choose any legal hazard at every live date. -/
def Deviates (i : Player) (ps qs : List Row) : Prop :=
  List.Forall₂ (fun p q ↦ (0 ≤ q i ∧ q i ≤ 1) ∧ ∀ j, j ≠ i → q j = p j) ps qs

def Nash (ps : List Row) (v : Row) : Prop :=
  ∀ i qs, Deviates i ps qs → value qs v i ≤ value ps v i

theorem same (ps : List Row) (i : Player) (h : ∀ p ∈ ps, Legal p) : Deviates i ps ps := by
  induction ps with
  | nil => exact .nil
  | cons p ps ih =>
    exact .cons ⟨h p (by simp) i, fun _ _ ↦ rfl⟩ (ih fun q hq ↦ h q (by simp [hq]))

theorem other_actions (p : Row) (i : Player) (v t : ℝ) (b : Bool) :
    action (Function.update p i t) i v b = action p i v b := by
  fin_cases i <;> simp (disch := decide) [action, rivals, pred, succ, opposite, Function.update_of_ne]

theorem change_own (p : Row) (i : Player) (v t : ℝ) :
    stage (Function.update p i t) i v - stage p i v = (t - p i) * gain p i v := by
  simp only [stage, other_actions, Function.update_self, mix, gain]
  ring

theorem conditional_optimal (pre post : List Row) (p v : Row)
    (hl : ∀ q ∈ pre ++ p :: post, Legal q) (hn : Nash (pre ++ p :: post) v)
    (hr : 0 < reach pre) (i : Player) (t : ℝ) (ht : 0 ≤ t ∧ t ≤ 1) :
    (t - p i) * gain p i (value post v i) ≤ 0 := by
  let q := Function.update p i t
  have hd : Deviates i (pre ++ p :: post) (pre ++ q :: post) := by
    apply List.rel_append (same pre i fun x hx ↦ hl x (by simp [hx]))
    exact .cons ⟨by simpa [q] using ht, fun j hj ↦ Function.update_of_ne hj t p⟩
      (same post i fun x hx ↦ hl x (by simp [hx]))
  have hg := sub_nonpos.mpr (hn i _ hd)
  rw [prefix_change] at hg
  change reach pre * (stage (Function.update p i t) i _ - stage p i _) ≤ 0 at hg
  rw [change_own] at hg
  exact nonpos_of_mul_nonpos_right hg hr

/-- Cyclic identities used to compare the four responses around a putative certain stopper. -/
theorem rotate (i : Player) :
    pred (pred i) = opposite i ∧ succ (pred i) = i ∧ opposite (pred i) = succ i ∧
    pred (opposite i) = succ i ∧ succ (opposite i) = pred i ∧ opposite (opposite i) = i ∧
    pred (succ i) = i ∧ succ (succ i) = opposite i ∧ opposite (succ i) = pred i := by
  fin_cases i <;> decide

/-- At any live date reached with positive probability in an exact Nash profile,
nobody quits for certain. The continuation vector after that date is unrestricted. -/
theorem no_certain_stopper (pre post : List Row) (p v : Row)
    (hl : ∀ q ∈ pre ++ p :: post, Legal q) (hn : Nash (pre ++ p :: post) v)
    (hr : 0 < reach pre) (i : Player) : p i < 1 := by
  let w := value post v
  have hp : Legal p := hl p (by simp)
  have best (j : Player) (t : ℝ) (ht : 0 ≤ t ∧ t ≤ 1) :
      (t - p j)*gain p j (w j) ≤ 0 := conditional_optimal pre post p v hl hn hr j t ht
  have neg (j : Player) (hg : gain p j (w j) < 0) : p j = 0 := by
    by_contra h
    have hpj : 0 < p j := lt_of_le_of_ne (hp j).1 (Ne.symm h)
    exact (not_lt.mpr (best j 0 (by norm_num))) (mul_pos_of_neg_of_neg (by linarith) hg)
  have pos (j : Player) (hg : 0 < gain p j (w j)) : p j = 1 := by
    by_contra h
    have hpj := lt_of_le_of_ne (hp j).2 h
    exact (not_lt.mpr (best j 1 (by norm_num))) (mul_pos (by linarith) hg)
  by_contra hh
  have hi : p i = 1 := le_antisymm (hp i).2 (le_of_not_gt hh)
  obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈,h₉⟩ := rotate i
  have hd : p (pred i) = 0 := by
    apply neg
    rw [gain_eq, h₁,h₂,h₃,hi]
    nlinarith only [(hp (opposite i)).2, (hp (succ i)).1]
  have hc : p (opposite i) = 0 := by
    apply neg
    rw [gain_eq, h₄,h₅,h₆,hi]
    nlinarith only [(hp (succ i)).2, (hp (pred i)).1]
  have hb : p (succ i) = 1 := by
    apply pos
    rw [gain_eq, h₇,h₈,h₉,hi,hc,hd]
    ring_nf
    norm_num
  have hzero : p i = 0 := by
    apply neg
    rw [gain_eq, hb, hc, hd]
    ring_nf
    norm_num
  linarith

theorem reach_append (xs ys : List Row) : reach (xs ++ ys) = reach xs * reach ys := by
  induction xs with
  | nil => simp [reach]
  | cons x xs ih => simp only [List.cons_append, reach, ih, mul_assoc]

/-- Every finite prefix of an exact Nash profile has positive survival probability,
including the entire list of dates. -/
theorem all_reached (pre post : List Row) (v : Row) (hl : ∀ q ∈ pre ++ post, Legal q)
    (hn : Nash (pre ++ post) v) : 0 < reach pre := by
  induction pre using List.reverseRecOn generalizing post with
  | nil => norm_num [reach]
  | append_singleton pre p ih =>
    simp only [List.append_assoc, List.singleton_append] at hl hn
    have hr := ih (p :: post) hl hn
    have hp := no_certain_stopper pre post p v hl hn hr
    have hpos : 0 < survival p := mul_pos (mul_pos (mul_pos (sub_pos.mpr (hp 0))
      (sub_pos.mpr (hp 1))) (sub_pos.mpr (hp 2))) (sub_pos.mpr (hp 3))
    rw [reach_append]
    simpa [reach] using mul_pos hr hpos

def active (i : Player) : Bool := i == 0 || i == 2

def pairRow (i : Player) : ℝ := if active i then 1 / 31 else 0

def timeout : Row := fun _ ↦ -1

def b : ℝ := (30 / 31 : ℝ) ^ 2

/-- Both pure-action payoffs under the stationary opposite-pair profile, including
the live continuation in the waiting action. -/
theorem pair_actions (i : Player) (v : ℝ) :
    action pairRow i v false = (if active i then (30*v-1)/31 else b*v + 3690/961) ∧
    action pairRow i v true = (if active i then -1 else 3070/961) := by
  have h₁ (j : Player) : active (pred j) = !active j := by fin_cases j <;> rfl
  have h₂ (j : Player) : active (succ j) = !active j := by fin_cases j <;> rfl
  have h₃ (j : Player) : active (opposite j) = active j := by fin_cases j <;> rfl
  have r₁ (j : Player) : singletonPay j (pred j) = (if active j then -1 else 4) := by
    fin_cases j <;> rfl
  have r₂ (j : Player) : singletonPay j (succ j) = (if active j then 4 else -1) := by
    fin_cases j <;> rfl
  have r₃ (j : Player) : singletonPay j (opposite j) = -1 := by fin_cases j <;> rfl
  cases hi : active i <;> constructor <;>
    norm_num [action, rivals, mix, table, pairRow, h₁, h₂, h₃, r₁, r₂, r₃, hi, b] <;> ring

theorem pair_legal : Legal pairRow := by
  intro i
  unfold pairRow
  split <;> norm_num

theorem pair_survival : survival pairRow = b := by
  change (1-(1/31 : ℝ))*(1-0)*(1-1/31)*(1-0) = (30/31)^2
  norm_num

theorem pair_reach (n : ℕ) : reach (List.replicate n pairRow) = b ^ n := by
  induction n with
  | zero => simp [reach]
  | succ n ih => simp only [List.replicate_succ, reach, pair_survival, ih, pow_succ']

def honest (n : ℕ) (i : Player) : ℝ := value (List.replicate n pairRow) timeout i

/-- Largest terminal payoff available against the prescribed opponents. -/
def best : ℕ → Player → ℝ
  | 0, _ => -1
  | n+1, i => max (action pairRow i (best n i) false) (action pairRow i (best n i) true)

theorem honest_step (n : ℕ) (i : Player) :
    honest (n+1) i = mix (pairRow i) (action pairRow i (honest n i) false)
      (action pairRow i (honest n i) true) := by
  simp only [honest, List.replicate_succ, value, stage]

theorem update_eq (p q : Row) (i : Player) (h : ∀ j, j ≠ i → q j = p j) :
    q = Function.update p i (q i) := by
  funext j
  by_cases he : j = i
  · subst j
    simp
  · simp [Function.update_of_ne he, h j he]

theorem pair_wait_mono (i : Player) (u v : ℝ) (h : u ≤ v) :
    action pairRow i u false ≤ action pairRow i v false := by
  rw [(pair_actions i u).1, (pair_actions i v).1]
  split
  · linarith
  · linarith only [mul_le_mul_of_nonneg_left h (by norm_num [b] : 0 ≤ b)]

theorem bounded_by_best (i : Player) (n : ℕ) (qs : List Row)
    (h : Deviates i (List.replicate n pairRow) qs) : value qs timeout i ≤ best n i := by
  induction n generalizing qs with
  | zero =>
    cases h
    exact le_rfl
  | succ n ih =>
    rw [List.replicate_succ] at h
    cases h with
    | cons hc ht =>
      rename_i q tail
      obtain ⟨hq, he⟩ := hc
      have hwait := (pair_wait_mono i _ _ (ih tail ht)).trans
        (le_max_left (action pairRow i (best n i) false) (action pairRow i (best n i) true))
      have hstop : action pairRow i (value tail timeout i) true ≤ best (n+1) i := by
        change _ ≤ max _ _
        rw [(pair_actions i (value tail timeout i)).2, (pair_actions i (best n i)).2]
        exact le_max_right _ _
      change mix (q i) (action q i (value tail timeout i) false) (action q i (value tail timeout i) true) ≤ _
      have hact (f : Bool) : action q i (value tail timeout i) f = action pairRow i (value tail timeout i) f := by
        conv_lhs => rw [update_eq pairRow q i he, other_actions]
      rw [hact, hact]
      change (1 - q i)*_ + q i*_ ≤ _
      change action pairRow i (value tail timeout i) false ≤ best (n+1) i at hwait
      nlinarith only [mul_le_mul_of_nonneg_left hwait (sub_nonneg.mpr hq.2), mul_le_mul_of_nonneg_left hstop hq.1]

theorem active_values (i : Player) (hi : active i = true) (n : ℕ) :
    best n i = -1 ∧ honest n i = -1 := by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    rw [best, honest_step, ih.1, ih.2, (pair_actions i (-1)).1, (pair_actions i (-1)).2]
    norm_num [hi, mix, pairRow]

theorem inactive_honest_step (i : Player) (hi : active i = false) (n : ℕ) :
    honest (n+1) i = b*honest n i + 3690/961 := by
  rw [honest_step, (pair_actions i (honest n i)).1]
  simp [hi, pairRow, mix]

theorem inactive_best_succ (i : Player) (hi : active i = false) (n : ℕ) :
    3070/961 ≤ best (n+1) i := by
  rw [best, (pair_actions i (best n i)).2]
  simp [hi]

theorem inactive_regret (i : Player) (hi : active i = false) (n : ℕ) :
    best (n+1) i - honest (n+1) i = (280 / 961) * b^n := by
  induction n with
  | zero =>
    rw [inactive_honest_step i hi, best, (pair_actions i (best 0 i)).1, (pair_actions i (best 0 i)).2]
    change max _ _ - (b*(-1) + 3690/961) = _
    norm_num [hi, best, b]
  | succ n ih =>
    have hw : 3070 / 961 ≤ b * best (n+1) i + 3690/961 := by
      have hb : 0 ≤ b := by norm_num [b]
      nlinarith only [mul_nonneg hb ((by norm_num : (0:ℝ) ≤ 3070/961).trans (inactive_best_succ i hi n))]
    rw [inactive_honest_step i hi, best, (pair_actions i (best (n+1) i)).1,
      (pair_actions i (best (n+1) i)).2]
    simp only [hi, Bool.false_eq_true, if_false, max_eq_left hw, pow_succ]
    nlinarith only [congrArg (b * ·) ih]

/-- At deadline n+1 every legal unilateral schedule gains at most (280/961)b^n.
Player 1 (the second player in the human numbering) realizes equality by following
the profile for n dates and quitting at the last date if still live. -/
theorem exact_finite_regret (n : ℕ) :
    (∀ i qs, Deviates i (List.replicate (n+1) pairRow) qs →
      value qs timeout i - honest (n+1) i ≤ (280/961)*b^n) ∧
    (∃ qs, Deviates 1 (List.replicate (n+1) pairRow) qs ∧
      value qs timeout 1 - honest (n+1) 1 = (280/961)*b^n) := by
  constructor
  · intro i qs h
    have hb := bounded_by_best i (n+1) qs h
    cases hi : active i
    · linarith only [hb, inactive_regret i hi n]
    · have ha := active_values i hi (n+1)
      have hn : 0 ≤ (280/961 : ℝ)*b^n := by unfold b; positivity
      linarith only [hb, ha.1, ha.2, hn]
  · let q := Function.update pairRow (1 : Player) 1
    refine ⟨List.replicate n pairRow ++ [q], ?_, ?_⟩
    · rw [List.replicate_succ']
      apply List.rel_append (same _ _ fun p hp ↦ by
        have he := (List.eq_of_mem_replicate hp)
        simpa [he] using pair_legal)
      exact .cons ⟨by norm_num [q], fun j hj ↦ Function.update_of_ne hj 1 pairRow⟩ .nil
    · unfold honest
      rw [List.replicate_succ', prefix_change, pair_reach]
      change b^n * (stage (Function.update pairRow 1 1) 1 (-1) - stage pairRow 1 (-1)) = _
      rw [change_own, gain, (pair_actions 1 (-1)).1, (pair_actions 1 (-1)).2]
      change b^n * ((1-0)*(3070/961 - (b*(-1) + 3690/961))) = _
      unfold b
      ring

#eval Lean.versionString
#print axioms exact_finite_regret
#print axioms pair_reach
#print axioms all_reached
#print axioms no_certain_stopper

end
end FourPlayerTimeout
