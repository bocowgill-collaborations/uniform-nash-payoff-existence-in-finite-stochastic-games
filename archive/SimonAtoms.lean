module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-!
# Local Nash constraints in Simon's four-player quitting game

A continuing player gets 100 if the opposite player quits. A quitter gets −1
if the successor quits, 99 if the successor continues and another opponent quits,
and 1 if alone. The post-value applies when every player continues. An atom is
represented by finite nonnegative odds, so no player is a sure stopper.
-/

@[expose] public section
namespace SimonAtoms

noncomputable section

def prob (u : ℝ) : ℝ := u/(1+u)

theorem prob_nonneg {u : ℝ} (h : 0 ≤ u) : 0 ≤ prob u := by unfold prob; positivity

theorem prob_lt_one {u : ℝ} (h : 0 ≤ u) : prob u < 1 := by
  unfold prob
  exact (div_lt_one (by positivity)).2 (by linarith)

theorem prob_le {u : ℝ} (h : 0 ≤ u) : prob u ≤ u := by
  unfold prob
  exact (div_le_iff₀ (by positivity)).2 (by nlinarith [sq_nonneg u])

@[simp] theorem prob_zero : prob 0 = 0 := by norm_num [prob]

/-- Quit and continue payoffs against independent predecessor, successor and
opposite hazards d,s,o. A continuer receives zero at other absorbing outcomes. -/
def quit (d s o : ℝ) := -s + (1-s)*(1 + 98*(1-(1-d)*(1-o)))

def cont (d s o w : ℝ) := 100*o + (1-d)*(1-s)*(1-o)*w

def threshold (d s o : ℝ) := 1 + 99*d - (1+d)*(s+o+101*s*o)

/-- The one-stage payoff difference has the same sign as threshold minus the
post-value. The arguments of threshold are odds. -/
theorem payoff_difference {d s o : ℝ} (hd : 0 ≤ d) (hs : 0 ≤ s) (ho : 0 ≤ o) (w : ℝ) :
    (quit (prob d) (prob s) (prob o) - cont (prob d) (prob s) (prob o) w) *
      ((1+d)*(1+s)*(1+o)) = threshold d s o - w := by
  simp only [quit,cont,prob,threshold]
  field_simp [show 1+d ≠ 0 by positivity, show 1+s ≠ 0 by positivity, show 1+o ≠ 0 by positivity]
  ring

/-- Low value forces high successor odds relative to either other opponent's
hazard. Both strictness and the factor 49 come directly from the reward table. -/
theorem low_quit {d s o : ℝ} (hd : 0 ≤ d) (hs : 0 ≤ s) (ho : 0 ≤ o)
    (h : quit (prob d) (prob s) (prob o) < 1) :
    49*(1-(1-prob d)*(1-prob o)) < s ∧ 49*prob d < s := by
  have hid : (1-quit (prob d) (prob s) (prob o))*(1+s) =
      2*(s-49*(1-(1-prob d)*(1-prob o))) := by
    unfold quit
    simp only [prob]
    field_simp [show 1+d ≠ 0 by positivity, show 1+s ≠ 0 by positivity, show 1+o ≠ 0 by positivity]
    ring
  have hp := mul_pos (sub_pos.mpr h) (show 0 < 1+s by linarith)
  rw [hid] at hp
  constructor
  · linarith
  · nlinarith only [hp,mul_nonneg (sub_nonneg.mpr (prob_lt_one hd).le) (prob_nonneg ho)]

def Q (u : Fin 4 → ℝ) (i : Fin 4) : ℝ :=
  quit (prob (u (i+3))) (prob (u (i+1))) (prob (u (i+2)))

def V (u w : Fin 4 → ℝ) (i : Fin 4) : ℝ :=
  cont (prob (u (i+3))) (prob (u (i+1))) (prob (u (i+2))) (w i)

/-- Since continuation is played with positive probability at all four seats,
it is a best response. An active quitter also makes quitting optimal. -/
structure Atom where
  u : Fin 4 → ℝ
  w : Fin 4 → ℝ
  nonneg : ∀ i, 0 ≤ u i
  post_nonneg : ∀ i, 0 ≤ w i
  post_upper : ∀ i, w i ≤ 100
  continue_opt : ∀ i, Q u i ≤ V u w i
  quit_opt : ∀ i, 0 < u i → V u w i ≤ Q u i

namespace Atom

def pre (A : Atom) := V A.u A.w

theorem active_value (A : Atom) {i : Fin 4} (hi : 0 < A.u i) : A.pre i = Q A.u i :=
  le_antisymm (A.quit_opt i hi) (A.continue_opt i)

theorem active_threshold (A : Atom) {i : Fin 4} (hi : 0 < A.u i) :
    A.w i = threshold (A.u (i+3)) (A.u (i+1)) (A.u (i+2)) := by
  have H := payoff_difference (A.nonneg (i+3)) (A.nonneg (i+1)) (A.nonneg (i+2)) (A.w i)
  change (Q A.u i - A.pre i)*_ = _ at H
  rw [A.active_value hi,sub_self,zero_mul] at H
  linarith

theorem successor_deficit (A : Atom) {i : Fin 4} (hl : A.pre i < 1) :
    49*(1-(1-prob (A.u (i+3)))*(1-prob (A.u (i+2)))) < A.u (i+1) ∧
      49*prob (A.u (i+3)) < A.u (i+1) :=
  low_quit (A.nonneg _) (A.nonneg _) (A.nonneg _) ((A.continue_opt i).trans_lt hl)

theorem successor_active (A : Atom) {i : Fin 4} (hl : A.pre i < 1) : 0 < A.u (i+1) :=
  (mul_nonneg (by norm_num) (prob_nonneg (A.nonneg _))).trans_lt (A.successor_deficit hl).2

def rotate (A : Atom) (j : Fin 4) : Atom where
  u i := A.u (j+i)
  w i := A.w (j+i)
  nonneg _ := A.nonneg _
  post_nonneg _ := A.post_nonneg _
  post_upper _ := A.post_upper _
  continue_opt i := by simpa only [Q,V,add_assoc] using A.continue_opt (j+i)
  quit_opt i h := by simpa only [Q,V,add_assoc] using A.quit_opt (j+i) h

@[simp] theorem rotate_pre (A : Atom) (j i : Fin 4) : (A.rotate j).pre i = A.pre (j+i) := by
  simp [pre,rotate,V,add_assoc]

/-- With opposite odds a,c>1, the two active threshold equations force a
strictly negative sum of post-values, whatever the other two odds are. -/
theorem large_opposite_impossible (A : Atom) (ha : 1 < A.u 0) (hc : 1 < A.u 2) : False := by
  have h₀ : A.w 0 = threshold (A.u 3) (A.u 1) (A.u 2) :=
    A.active_threshold (by linarith : 0 < A.u 0)
  have h₂ : A.w 2 = threshold (A.u 1) (A.u 3) (A.u 0) :=
    A.active_threshold (by linarith : 0 < A.u 2)
  let a := A.u 0
  let b := A.u 1
  let c := A.u 2
  let d := A.u 3
  change 1 < a at ha
  change 1 < c at hc
  have hb : 0 ≤ b := A.nonneg _
  have hd : 0 ≤ d := A.nonneg _
  have H : A.w 0 + A.w 2 ≤ 2-a-c + d*(99-c-101*a) + b*(99-a-101*c) := by
    change A.w 0 = threshold d b c at h₀
    change A.w 2 = threshold b d a at h₂
    rw [h₀,h₂]
    unfold threshold
    nlinarith only [hb,hd,mul_nonneg hb hd,mul_nonneg (mul_nonneg hb hd) (le_of_lt (by linarith : 0 < a)),
      mul_nonneg (mul_nonneg hb hd) (le_of_lt (by linarith : 0 < c))]
  have H₁ := mul_nonpos_of_nonneg_of_nonpos hd (show 99-c-101*a ≤ 0 by linarith)
  have H₂ := mul_nonpos_of_nonneg_of_nonpos hb (show 99-a-101*c ≤ 0 by linarith)
  linarith only [H,H₁,H₂,ha,hc,A.post_nonneg 0,A.post_nonneg 2]

/-- Crossed deficit inequalities force both odds above 48. -/
theorem crossed_odds {a c : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c)
    (h₁ : 49*prob c < a) (h₂ : 49*prob a < c) : 48 < a ∧ 48 < c := by
  have aux {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : x ≤ y) (hh : 49*prob y < x) : 48 < x := by
    have h0 : 0 < x := (mul_nonneg (by norm_num) (prob_nonneg hy)).trans_lt hh
    have hprob : prob x ≤ prob y := by
      unfold prob
      apply (div_le_div_iff₀ (by positivity) (by positivity)).2
      nlinarith
    have hsm : 49*prob x < x := (mul_le_mul_of_nonneg_left hprob (by norm_num)).trans_lt hh
    unfold prob at hsm
    rw [← mul_div_assoc,div_lt_iff₀ (by positivity)] at hsm
    by_contra! hn
    nlinarith only [hsm,mul_nonneg h0.le (sub_nonneg.mpr hn)]
  rcases le_total a c with h | h
  · have hh := aux ha hc h h₁
    exact ⟨hh,hh.trans_le h⟩
  · have hh := aux hc ha h h₂
    exact ⟨hh.trans_le h,hh⟩

theorem no_opposite_low (A : Atom) (i : Fin 4) : 1 ≤ A.pre i ∨ 1 ≤ A.pre (i+2) := by
  let B := A.rotate i
  suffices h : 1 ≤ B.pre 0 ∨ 1 ≤ B.pre 2 by simpa [B] using h
  by_contra! h
  have h₁ : 49*prob (B.u 3) < B.u 1 := (B.successor_deficit h.1).2
  have h₃ : 49*prob (B.u 1) < B.u 3 := (B.successor_deficit h.2).2
  obtain ⟨ha,hc⟩ := crossed_odds (B.nonneg 1) (B.nonneg 3) h₁ h₃
  apply (B.rotate 1).large_opposite_impossible
  · change 1 < B.u 1; linarith
  · change 1 < B.u 3; linarith


/-- Every consecutive pair of physical decision nodes shares the intervening value. -/
def Links (A B : Atom) : Prop := ∀ i, A.w i = B.pre i

def FeasiblePost (A : Atom) : Prop := ∀ i, 1 ≤ A.w i ∨ 1 ≤ A.w (i+2)

theorem feasible_of_link (A B : Atom) (h : Links A B) : FeasiblePost A := by
  intro i
  rw [h i,h (i+2)]
  exact B.no_opposite_low i

theorem feasible_rotate (A : Atom) (j : Fin 4) (h : FeasiblePost A) : FeasiblePost (A.rotate j) := by
  intro i
  simpa only [rotate,add_assoc] using h (j+i)

/-- At most two positive odds. The four consecutive triples are exactly the four
three-element subsets of the cyclic four-player set. -/
def Sparse (A : Atom) : Prop := ∀ i, A.u i = 0 ∨ A.u (i+1) = 0 ∨ A.u (i+2) = 0

def Adjacent (A : Atom) : Prop := 0 < A.u 0 ∧ 0 < A.u 1 ∧ A.u 2 = 0 ∧ A.u 3 = 0

/-- Opposite-only active seats force opposite post-values strictly below one. -/
theorem opposite_only_impossible (A : Atom) (hf : FeasiblePost A)
    (h₀ : 0 < A.u 0) (h₂ : 0 < A.u 2) (h₁ : A.u 1 = 0) (h₃ : A.u 3 = 0) : False := by
  have F₀ : A.w 0 = threshold (A.u 3) (A.u 1) (A.u 2) := A.active_threshold h₀
  have F₂ : A.w 2 = threshold (A.u 1) (A.u 3) (A.u 0) := A.active_threshold h₂
  simp only [h₁,h₃,threshold] at F₀ F₂
  rcases hf 0 with h | h
  · linarith
  · change 1 ≤ A.w 2 at h; linarith

theorem adjacent_values (A : Atom) (h : Adjacent A) :
    A.w 0 = 1-A.u 1 ∧ A.w 1 = 1+99*A.u 0 ∧ A.pre 1 = 1+98*prob (A.u 0) := by
  obtain ⟨h₀,h₁,h₂,h₃⟩ := h
  have F₀ : A.w 0 = threshold (A.u 3) (A.u 1) (A.u 2) := A.active_threshold h₀
  have F₁ : A.w 1 = threshold (A.u 0) (A.u 2) (A.u 3) := A.active_threshold h₁
  rw [A.active_value h₁]
  change _ ∧ _ ∧ quit (prob (A.u 0)) (prob (A.u 2)) (prob (A.u 3)) = _
  simp only [h₂,h₃,threshold,quit,prob_zero] at *
  exact ⟨by linarith,by linarith,by ring⟩

private theorem low_join_if_no_helpers (B : Atom) (h₁ : 0 < B.u 1)
    (h₀ : B.u 0 = 0) (h₃ : B.u 3 = 0) : B.pre 1 ≤ 1 := by
  rw [B.active_value h₁]
  change quit (prob (B.u 0)) (prob (B.u 2)) (prob (B.u 3)) ≤ 1
  simp only [h₀,h₃,prob_zero,quit]
  linarith only [prob_nonneg (B.nonneg 2)]

/-- After an adjacent-pair atom, a sparse successor with feasible post-values
must retain the same ordered pair; its predecessor hazard grows by the exact
factor 99/98 times the preceding odds. -/
theorem adjacent_persists (A B : Atom) (hadj : Adjacent A) (hAB : Links A B)
    (hsp : Sparse B) (hf : FeasiblePost B) :
    Adjacent B ∧ prob (B.u 0) = (99/98 : ℝ)*A.u 0 := by
  obtain ⟨F₀,F₁,_⟩ := A.adjacent_values hadj
  have low : B.pre 0 < 1 := by rw [← hAB 0,F₀]; linarith only [hadj.2.1]
  have high : 1 < B.pre 1 := by rw [← hAB 1,F₁]; linarith only [hadj.1]
  have b₁ : 0 < B.u 1 := B.successor_active low
  have b₀ : 0 < B.u 0 := by
    by_contra! h
    have z₀ := le_antisymm h (B.nonneg 0)
    by_cases z₃ : B.u 3 = 0
    · exact (not_le.mpr high) (B.low_join_if_no_helpers b₁ z₀ z₃)
    · have b₃ := lt_of_le_of_ne (B.nonneg 3) (Ne.symm z₃)
      have E : B.u 1 = 0 ∨ B.u 2 = 0 ∨ B.u 3 = 0 := hsp 1
      have z₂ := ((E.resolve_left b₁.ne').resolve_right z₃)
      exact (B.rotate 1).opposite_only_impossible (B.feasible_rotate 1 hf) b₁ b₃ z₂ z₀
  have e₀ : B.u 0 = 0 ∨ B.u 1 = 0 ∨ B.u 2 = 0 := hsp 0
  have e₃ : B.u 3 = 0 ∨ B.u 0 = 0 ∨ B.u 1 = 0 := hsp 3
  have HB : Adjacent B := ⟨b₀,b₁,(e₀.resolve_left b₀.ne').resolve_left b₁.ne',
    e₃.resolve_right (not_or.mpr ⟨b₀.ne',b₁.ne'⟩)⟩
  refine ⟨HB,?_⟩
  linarith only [(B.adjacent_values HB).2.2,hAB 1,F₁]

/-- No bounded positive sequence increases by a factor of at least 99/98 at
every date. The proof sums the uniform increment x₀/98. -/
theorem no_geometric_chain (x : ℕ → ℝ) (h₀ : 0 < x 0) (hb : ∀ n, x n ≤ 1)
    (hstep : ∀ n, (99/98 : ℝ)*x n ≤ x (n+1)) : False := by
  have H (n : ℕ) : x 0 + n*x 0/98 ≤ x n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ]
      nlinarith only [ih,hstep n,mul_nonneg (Nat.cast_nonneg n : (0:ℝ) ≤ n) h₀.le]
  obtain ⟨n,hn⟩ := exists_nat_gt (98/x 0)
  have hn' := (div_lt_iff₀ h₀).1 hn
  linarith only [H n,hb n,hn',h₀]

theorem no_infinite_sparse_adjacent (A : ℕ → Atom) (h₀ : Adjacent (A 0))
    (hAB : ∀ n, Links (A n) (A (n+1))) (hsp : ∀ n, Sparse (A n)) : False := by
  have F (n : ℕ) := (A n).feasible_of_link (A (n+1)) (hAB n)
  have H (n : ℕ) : Adjacent (A n) := by
    induction n with
    | zero => exact h₀
    | succ n ih => exact ((A n).adjacent_persists (A (n+1)) ih (hAB n) (hsp _) (F _)).1
  apply no_geometric_chain (fun n ↦ prob ((A n).u 0))
  · exact div_pos h₀.1 (by linarith only [h₀.1])
  · exact fun n ↦ (prob_lt_one ((A n).nonneg _)).le
  · intro n
    have E := ((A n).adjacent_persists (A (n+1)) (H n) (hAB n) (hsp _) (F _)).2
    rw [E]
    exact mul_le_mul_of_nonneg_left (prob_le ((A n).nonneg _)) (by norm_num)


/-- A triple in cyclic order, with seat 3 inactive. -/
def Triple (A : Atom) : Prop := 0 < A.u 0 ∧ 0 < A.u 1 ∧ 0 < A.u 2 ∧ A.u 3 = 0

theorem triple_values (A : Atom) (h : Triple A) :
    A.w 0 = 1 - A.u 1 - A.u 2 - 101*A.u 1*A.u 2 ∧
    A.w 1 = 1 + (99-A.u 2)*A.u 0 - A.u 2 ∧
    A.w 2 = 1 + 99*A.u 1 - (1+A.u 1)*A.u 0 := by
  obtain ⟨h₀,h₁,h₂,h₃⟩ := h
  have F₀ : A.w 0 = threshold (A.u 3) (A.u 1) (A.u 2) := A.active_threshold h₀
  have F₁ : A.w 1 = threshold (A.u 0) (A.u 2) (A.u 3) := A.active_threshold h₁
  have F₂ : A.w 2 = threshold (A.u 1) (A.u 3) (A.u 0) := A.active_threshold h₂
  rw [F₀,F₁,F₂,h₃]
  unfold threshold
  exact ⟨by ring,by ring,by ring⟩

structure TripleBounds (A : Atom) : Prop where
  low : A.w 0 < 1
  post_opposite : 1 ≤ A.w 2
  residual : A.u 1 + A.u 2 + 101*A.u 1*A.u 2 ≤ 1
  last_le_one : A.u 2 ≤ 1
  first_by_middle : A.u 0 ≤ 99*A.u 1/(1+A.u 1)
  first_by_last : A.u 0 ≤ (99+A.u 2)/(99-A.u 2)
  first_upper : A.u 0 ≤ 50/49

theorem triple_bounds (A : Atom) (h : Triple A) (hf : FeasiblePost A) : TripleBounds A := by
  obtain ⟨v₀,v₁,v₂⟩ := A.triple_values h
  have bc := mul_pos h.2.1 h.2.2.1
  have low : A.w 0 < 1 := by linarith only [v₀,bc,h.2.1,h.2.2.1]
  have high : 1 ≤ A.w 2 := (hf 0).resolve_left low.not_ge
  have res : A.u 1 + A.u 2 + 101*A.u 1*A.u 2 ≤ 1 := by linarith only [v₀,A.post_nonneg 0]
  have hc : A.u 2 ≤ 1 := by linarith only [h.2.1,bc,res]
  have hd : 0 < 99-A.u 2 := by linarith only [hc]
  have ff : A.u 0 ≤ (99+A.u 2)/(99-A.u 2) := (le_div_iff₀ hd).2
    (by linarith only [v₁,A.post_upper 1])
  exact ⟨low,high,res,hc,
    (le_div_iff₀ (show 0 < 1+A.u 1 by linarith only [h.2.1])).2 (by linarith only [high,v₂]),
    ff,ff.trans ((div_le_iff₀ hd).2 (by linarith only [hc]))⟩

theorem opposite_hazard_floor (A : Atom) (i : Fin 4) : 100*prob (A.u (i+2)) ≤ A.pre i := by
  unfold pre V cont
  have hn (k : Fin 4) := sub_nonneg.mpr (prob_lt_one (A.nonneg k)).le
  exact le_add_of_nonneg_right (mul_nonneg (mul_nonneg (mul_nonneg (hn _) (hn _)) (hn _))
    (A.post_nonneg _))

theorem after_triple (A B : Atom) (ht : Triple A) (hAB : Links A B) :
    0 < B.u 1 ∧ prob (B.u 2) ≤ (1-A.u 1-A.u 2-101*A.u 1*A.u 2)/100 ∧
      prob (B.u 2) < 1/100 := by
  have H := A.triple_bounds ht (A.feasible_of_link B hAB)
  have low : B.pre 0 < 1 := (hAB 0) ▸ H.low
  have v₀ := (A.triple_values ht).1
  have hh : 100*prob (B.u 2) ≤ B.pre 0 := B.opposite_hazard_floor 0
  exact ⟨B.successor_active low,by linarith only [hh,hAB 0,v₀],by linarith only [hh,low]⟩

private theorem upper_join_if_no_predecessor (B : Atom) (h₁ : 0 < B.u 1)
    (h₀ : B.u 0 = 0) : B.pre 1 ≤ 1+98*prob (B.u 3) := by
  rw [B.active_value h₁]
  change quit (prob (B.u 0)) (prob (B.u 2)) (prob (B.u 3)) ≤ _
  simp only [h₀,prob_zero,quit]
  nlinarith only [prob_nonneg (B.nonneg 2),mul_nonneg (prob_nonneg (B.nonneg 2)) (prob_nonneg (B.nonneg 3))]

/-- If the successor of a triple drops its first seat, the first odds of the
triple are strictly below 149/4802. All supports of the successor are covered. -/
theorem dropped_leader_bound (A B : Atom) (ht : Triple A) (hAB : Links A B)
    (hf : FeasiblePost B) (drop : B.u 0 = 0) : A.u 0 < 149/4802 := by
  have H := A.triple_bounds ht (A.feasible_of_link B hAB)
  have low : B.pre 0 < 1 := (hAB 0) ▸ H.low
  have b₁ : 0 < B.u 1 := B.successor_active low
  have v₁ := (A.triple_values ht).2.1
  have ha : 98*A.u 0 ≤ (99-A.u 2)*A.u 0 := mul_le_mul_of_nonneg_right
    (by linarith only [H.last_le_one]) ht.1.le
  by_cases z₃ : B.u 3 = 0
  · have small := B.low_join_if_no_helpers b₁ drop z₃
    linarith only [v₁,hAB 1,H.last_le_one,small,ha]
  · have b₃ := lt_of_le_of_ne (B.nonneg 3) (Ne.symm z₃)
    have b₂ : 0 < B.u 2 := by
      by_contra! hn
      have z₂ := le_antisymm hn (B.nonneg 2)
      exact (B.rotate 1).opposite_only_impossible (B.feasible_rotate 1 hf) b₁ b₃ z₂ drop
    have rt : Triple (B.rotate 1) := ⟨b₁,b₂,b₃,drop⟩
    have hu : B.u 1 ≤ 50/49 :=
      ((B.rotate 1).triple_bounds rt (B.feasible_rotate 1 hf)).first_upper
    have hlo : 49*prob (B.u 3) < B.u 1 := (B.successor_deficit low).2
    have hj := B.upper_join_if_no_predecessor b₁ drop
    linarith only [v₁,hAB 1,H.last_le_one,ha,hu,hlo,hj]

/-- At and above the paper's simpler threshold 1/32, both leading seats must
remain active in the very next atom. -/
theorem triple_retains_leaders (A B : Atom) (ht : Triple A) (hAB : Links A B)
    (hf : FeasiblePost B) (hbig : 1/32 ≤ A.u 0) : 0 < B.u 0 ∧ 0 < B.u 1 := by
  refine ⟨?_,(A.after_triple B ht hAB).1⟩
  by_contra! hn
  have small := A.dropped_leader_bound B ht hAB hf (le_antisymm hn (B.nonneg 0))
  linarith only [small,hbig]

#print axioms payoff_difference
#print axioms active_threshold
#print axioms successor_deficit
#print axioms large_opposite_impossible
#print axioms no_opposite_low
#print axioms opposite_only_impossible
#print axioms adjacent_persists
#print axioms no_geometric_chain
#print axioms no_infinite_sparse_adjacent
#print axioms triple_values
#print axioms triple_bounds
#print axioms after_triple
#print axioms dropped_leader_bound
#print axioms triple_retains_leaders


end Atom

def pureQuit (p : Fin 4 → ℝ) (i : Fin 4) : ℝ := quit (p (i+3)) (p (i+1)) (p (i+2))

def pureCont (p w : Fin 4 → ℝ) (i : Fin 4) : ℝ := cont (p (i+3)) (p (i+1)) (p (i+2)) (w i)

/-- The probability-form mixed Nash conditions permit arbitrary boundary
hazards, including potential pure stoppers. -/
structure MixedAtom where
  p : Fin 4 → ℝ
  w : Fin 4 → ℝ
  nonneg : ∀ i, 0 ≤ p i
  le_one : ∀ i, p i ≤ 1
  post_nonneg : ∀ i, 0 ≤ w i
  post_upper : ∀ i, w i ≤ 100
  continue_opt : ∀ i, p i < 1 → pureQuit p i ≤ pureCont p w i
  quit_opt : ∀ i, 0 < p i → pureCont p w i ≤ pureQuit p i

namespace MixedAtom

def rotate (A : MixedAtom) (j : Fin 4) : MixedAtom where
  p i := A.p (j+i)
  w i := A.w (j+i)
  nonneg _ := A.nonneg _
  le_one _ := A.le_one _
  post_nonneg _ := A.post_nonneg _
  post_upper _ := A.post_upper _
  continue_opt i h := by simpa only [pureQuit,pureCont,add_assoc] using A.continue_opt (j+i) h
  quit_opt i h := by simpa only [pureQuit,pureCont,add_assoc] using A.quit_opt (j+i) h

theorem cont_nonneg (A : MixedAtom) (i : Fin 4) : 0 ≤ pureCont A.p A.w i := by
  have hn (k) := sub_nonneg.mpr (A.le_one k)
  unfold pureCont cont
  exact add_nonneg (mul_nonneg (by norm_num) (A.nonneg _))
    (mul_nonneg (mul_nonneg (mul_nonneg (hn _) (hn _)) (hn _)) (A.post_nonneg _))

theorem quit_upper (A : MixedAtom) (i : Fin 4) : pureQuit A.p i ≤ 99 := by
  have hn (k) := sub_nonneg.mpr (A.le_one k)
  have hv : 1+98*(1-(1-A.p (i+3))*(1-A.p (i+2))) ≤ 99 := by
    linarith only [mul_nonneg (hn (i+3)) (hn (i+2))]
  have hh := mul_le_mul_of_nonneg_left hv (hn (i+1))
  unfold pureQuit quit
  linarith only [hh,A.nonneg (i+1)]

private theorem no_sure_zero (A : MixedAtom) (hs : A.p 0 = 1) : False := by
  have z₂ : A.p 2 = 0 := by
    by_contra hz
    have h := A.quit_opt 2 (lt_of_le_of_ne (A.nonneg 2) (Ne.symm hz))
    have hC : pureCont A.p A.w 2 = 100 := by
      change cont (A.p 1) (A.p 3) (A.p 0) _ = _
      simp [cont,hs]
    linarith only [h,hC,A.quit_upper 2]
  have z₃ : A.p 3 = 0 := by
    by_contra hz
    have h := A.quit_opt 3 (lt_of_le_of_ne (A.nonneg 3) (Ne.symm hz))
    have hQ : pureQuit A.p 3 = -1 := by
      change quit (A.p 2) (A.p 0) (A.p 1) = _
      simp [quit,hs]
    linarith only [h,hQ,A.cont_nonneg 3]
  have h₁ : A.p 1 = 1 := by
    by_contra hz
    have h := A.continue_opt 1 (lt_of_le_of_ne (A.le_one 1) hz)
    change quit (A.p 0) (A.p 2) (A.p 3) ≤ cont (A.p 0) (A.p 2) (A.p 3) _ at h
    norm_num [quit,cont,hs,z₂,z₃] at h
  have h := A.quit_opt 0 (by linarith only [hs])
  change cont (A.p 3) (A.p 1) (A.p 2) _ ≤ quit (A.p 3) (A.p 1) (A.p 2) at h
  norm_num [quit,cont,z₂,z₃,h₁] at h

/-- In any one-stage mixed Nash profile for a nonnegative post-value, a sure
stopper forces its partner and predecessor to continue and its successor to quit.
This makes its own quit strictly worse. -/
theorem no_sure (A : MixedAtom) (i : Fin 4) : A.p i < 1 := by
  apply lt_of_le_of_ne (A.le_one i)
  intro h
  apply (A.rotate i).no_sure_zero
  simpa [rotate] using h

private theorem prob_from_hazard {p : ℝ} (hp : p < 1) : prob (p/(1-p)) = p := by
  unfold prob
  have hd : 1-p ≠ 0 := (sub_pos.mpr hp).ne'
  have he : 1 + p/(1-p) = 1/(1-p) := by field_simp; ring
  rw [he]
  field_simp

/-- Transfer any mixed Nash atom into finite odds: its hazards and both pure
payoffs are preserved. -/
def asAtom (A : MixedAtom) : Atom where
  u i := A.p i/(1-A.p i)
  w := A.w
  nonneg i := div_nonneg (A.nonneg i) (sub_nonneg.mpr (A.le_one i))
  post_nonneg := A.post_nonneg
  post_upper := A.post_upper
  continue_opt i := by
    simpa only [Q,V,pureQuit,pureCont,prob_from_hazard (A.no_sure _)] using A.continue_opt i (A.no_sure i)
  quit_opt i h := by
    have hi := (div_pos_iff_of_pos_right (sub_pos.mpr (A.no_sure i))).mp h
    simpa only [Q,V,pureQuit,pureCont,prob_from_hazard (A.no_sure _)] using A.quit_opt i hi

theorem preserves_hazards (A : MixedAtom) (i : Fin 4) : prob (A.asAtom.u i) = A.p i :=
  prob_from_hazard (A.no_sure i)

theorem preserves_pre (A : MixedAtom) (i : Fin 4) : A.asAtom.pre i = pureCont A.p A.w i := by
  simp only [Atom.pre,V,pureCont,asAtom,prob_from_hazard (A.no_sure _)]

#print axioms no_sure
#print axioms asAtom
#print axioms preserves_hazards
#print axioms preserves_pre

end MixedAtom
end
end SimonAtoms
