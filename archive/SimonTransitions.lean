module

public import SimonAtoms

/-!
# Linked-atom restrictions for Simon's four-player game

Atoms, odds, unilateral payoffs and their Nash conditions are those of
`SimonAtoms`. Values match at adjacent physical decision nodes. Bounds on
four-player welfare, when used, are explicit path-level assumptions.
-/

@[expose] public section
namespace SimonAtoms.Atom

noncomputable section

abbrev haz (A : Atom) (i : Fin 4) : ℝ := prob (A.u i)

def Welfare (A : Atom) := 100 ≤ A.pre 0 + A.pre 1 + A.pre 2 + A.pre 3

/-- Each argument has its own canonical triple coordinates. In a backward
transition the former lead is the latter middle, and the former last is idle. -/
def Back (A B : Atom) := ∀ i : Fin 4, A.w i = B.pre (i+1)

/-- Basic pre-values at an ordered triple. -/
theorem triple_pre (A : Atom) (T : Triple A) :
    A.pre 0 = 1-2*haz A 1+98*(1-haz A 1)*haz A 2 ∧
    A.pre 1 = 1-2*haz A 2+98*(1-haz A 2)*haz A 0 ∧
    A.pre 2 = 1+98*(haz A 0+haz A 1-haz A 0*haz A 1) := by
  obtain ⟨h₀,h₁,h₂,h₃⟩ := T
  rw [A.active_value h₀,A.active_value h₁,A.active_value h₂]
  change quit (haz A 3) (haz A 1) (haz A 2) = _ ∧
    quit (haz A 0) (haz A 2) (haz A 3) = _ ∧ quit (haz A 1) (haz A 3) (haz A 0) = _
  simp only [haz,h₃,prob_zero,quit]
  exact ⟨by ring,by ring,by ring⟩

theorem triple_upper (A : Atom) (T : Triple A) :
    A.pre 0 ≤ 1+98*haz A 2 ∧ A.pre 1 ≤ 1+98*haz A 0 ∧
      A.pre 2 ≤ 1+98*(haz A 0+haz A 1) := by
  obtain ⟨e,f,g⟩ := A.triple_pre T
  have hp i := prob_nonneg (A.nonneg i)
  exact ⟨by linarith only [e,hp 1,mul_nonneg (hp 1) (hp 2)],
    by linarith only [f,hp 2,mul_nonneg (hp 2) (hp 0)],
    by linarith only [g,mul_nonneg (hp 0) (hp 1)]⟩

theorem hazard_at_most_half {a : ℝ} (ha : 0 ≤ a) (h : a ≤ 1) : prob a ≤ 1/2 := by
  unfold prob
  exact (div_le_iff₀ (by positivity)).2 (by linarith)

private theorem pair_halves (A : Atom) (T : Triple A) (F : FeasiblePost A) :
    haz A 1 ≤ 1/2 ∧ haz A 2 ≤ 1/2 := by
  have H := A.triple_bounds T F
  have h := mul_nonneg (A.nonneg 1) (A.nonneg 2)
  exact ⟨hazard_at_most_half (A.nonneg _) (by linarith only [H.residual,h,A.nonneg 2]),
    hazard_at_most_half (A.nonneg _) H.last_le_one⟩

/-- Every equilibrium pre-value covers the immediate-quit downside. -/
theorem quit_floor (A : Atom) (i : Fin 4) : 1-2*haz A (i+1) ≤ A.pre i := by
  apply le_trans _ (A.continue_opt i)
  have P j := prob_nonneg (A.nonneg j)
  have L j := (prob_lt_one (A.nonneg j)).le
  have U : 0 ≤ 1-(1-haz A (i+3))*(1-haz A (i+2)) := by
    have := mul_le_mul (show 1-haz A (i+3) ≤ 1 by linarith only [P (i+3)])
      (show 1-haz A (i+2) ≤ 1 by linarith only [P (i+2)]) (sub_nonneg.mpr (L _))
      (by norm_num : (0:ℝ) ≤ 1)
    linarith only [this]
  unfold Q quit
  linarith only [mul_nonneg (sub_nonneg.mpr (L (i+1))) U]

/-- If a triple has incoming middle value below one, the value is strictly
greater than 47/100. The successor's support is unrestricted. -/
theorem middle_above (A B : Atom) (T : Triple A) (link : Links A B) (low : A.pre 1 < 1) :
    47/100 < A.pre 1 := by
  have F := A.feasible_of_link B link
  obtain ⟨hy,hz⟩ := A.pair_halves T F
  have H := A.triple_bounds T F
  have hxin : 49*haz A 0 < A.u 2 := (A.successor_deficit low).2
  have hx : haz A 0 < 1/49 := by linarith only [hxin,H.last_le_one]
  have y₀ := prob_nonneg (A.nonneg 1)
  have z₀ := prob_nonneg (A.nonneg 2)
  have mid : A.pre 1 = (1-haz A 0)*(1-haz A 2)*A.w 1 := by
    change cont (haz A 0) (haz A 2) (haz A 3) (A.w 1) = _
    simp [cont,haz,T.2.2.2]
  have lead : A.pre 0 = 100*haz A 2+(1-haz A 1)*(1-haz A 2)*A.w 0 := by
    change cont (haz A 3) (haz A 1) (haz A 2) (A.w 0) = _
    simp [cont,haz,T.2.2.2]
  have coef₁ : (24:ℝ)/49 ≤ (1-haz A 0)*(1-haz A 2) := by
    calc
      _ = ((48:ℝ)/49)*(1/2) := by norm_num
      _ ≤ _ := mul_le_mul (by linarith only [hx]) (by linarith only [hz]) (by norm_num)
        (by linarith only [hx])
  have coef₀ : (1:ℝ)/4 ≤ (1-haz A 1)*(1-haz A 2) := by
    calc
      _ = ((1:ℝ)/2)*(1/2) := by norm_num
      _ ≤ _ := mul_le_mul (by linarith only [hy]) (by linarith only [hz]) (by norm_num)
        (by linarith only [hy])
  have wh : A.w 0 ≥ 50*(1-A.w 1) := by
    have hq : 1-2*haz B 2 ≤ B.pre 1 := B.quit_floor 1
    have hc : 100*haz B 2 ≤ B.pre 0 := B.opposite_hazard_floor 0
    linarith only [hq,hc,link 0,link 1]
  have up := (A.triple_upper T).1
  have ql : 1-2*haz A 2 ≤ A.pre 1 := A.quit_floor 1
  linarith only [mid, lead, mul_le_mul_of_nonneg_right coef₁ (A.post_nonneg 1),
    mul_le_mul_of_nonneg_right coef₀ (A.post_nonneg 0),wh,up,ql]


theorem welfare_rotate (A : Atom) (j : Fin 4) (H : Welfare A) : Welfare (A.rotate j) := by
  unfold Welfare at *
  simp only [rotate_pre]
  fin_cases j
  · exact H
  · change 100 ≤ A.pre 1 + A.pre 2 + A.pre 3 + A.pre 0; linarith
  · change 100 ≤ A.pre 2 + A.pre 3 + A.pre 0 + A.pre 1; linarith
  · change 100 ≤ A.pre 3 + A.pre 0 + A.pre 1 + A.pre 2; linarith

theorem links_rotate (A B : Atom) (j : Fin 4) (h : Links A B) :
    Links (A.rotate j) (B.rotate j) := by
  intro i; rw [rotate_pre]; exact h _

private theorem absent_payoffs (B : Atom) (h₁ : 0 < B.u 1) (h₃ : B.u 3 = 0) :
    B.pre 1 = 1-2*haz B 2+98*(1-haz B 2)*haz B 0 ∧
    1+98*haz B 1 ≤ B.pre 2 ∧ B.pre 1 ≤ B.pre 2 := by
  have e : B.pre 1 = 1-2*haz B 2+98*(1-haz B 2)*haz B 0 := by
    rw [B.active_value h₁]
    change quit (haz B 0) (haz B 2) (haz B 3) = _
    simp only [haz,h₃,prob_zero,quit]
    ring
  have f := B.continue_opt 2
  change quit (haz B 1) (haz B 3) (haz B 0) ≤ B.pre 2 at f
  simp only [haz,h₃,prob_zero,quit] at f
  have H i := prob_nonneg (B.nonneg i)
  have J i := sub_nonneg.mpr (prob_lt_one (B.nonneg i)).le
  refine ⟨e,?_,?_⟩
  · linarith only [f,mul_nonneg (H 0) (J 1)]
  · linarith only [e,f,H 2,mul_nonneg (H 2) (H 0),mul_nonneg (H 1) (J 0)]

/-- A successor omitting seat 3 forces the preceding triple's final odds
below 50/4949. This bound uses both the lead and last incentive constraints. -/
theorem absent_last_odds (A B : Atom) (T : Triple A) (link : Links A B) (h₃ : B.u 3 = 0) :
    A.u 2 < 50/4949 := by
  have J := B.absent_payoffs (A.after_triple B T link).1 h₃
  obtain ⟨v₀,_,v₂⟩ := A.triple_values T
  have low : 1-2*haz B 1 ≤ B.pre 0 := B.quit_floor 0
  by_contra! hn
  have P := mul_nonneg (A.nonneg 1) (sub_nonneg.mpr hn)
  have H := mul_nonneg (A.nonneg 1) (A.nonneg 0)
  linarith only [J.2.1,v₀,v₂,low,link 0,link 2,P,H,T.1,T.2.2.1]

/-- A backward arrival cannot be followed by an atom which omits the arriving
triple's idle seat. No support restriction on that subsequent atom is needed. -/
theorem backward_forces_idle (P A B : Atom) (TP : Triple P) (TA : Triple A)
    (back : Back P A) (link : Links A B) (floor : Welfare A) : 0 < B.u 3 := by
  have fp : FeasiblePost P := by
    intro i
    have H := A.no_opposite_low (i+1)
    rw [back i,back (i+2)]
    convert H using 2
    congr 1
    abel
  have ha := A.triple_bounds TA (A.feasible_of_link B link)
  have low : A.pre 1 < 1 := (back 0) ▸ (P.triple_bounds TP fp).low
  have mid := A.middle_above B TA link low
  obtain ⟨p₀,_,p₂⟩ := P.triple_values TP
  have bP : P.u 1 < 53/100 := by
    have hv : P.w 0 = A.pre 1 := back 0
    linarith only [mid,hv,p₀,P.nonneg 2,mul_nonneg (P.nonneg 1) (P.nonneg 2)]
  have inactive : A.pre 3 < 54 := by
    have hv : P.w 2 = A.pre 3 := back 2
    linarith only [p₂,hv,bP,P.nonneg 0,mul_nonneg (P.nonneg 1) (P.nonneg 0)]
  by_contra! h
  have absent := le_antisymm h (B.nonneg 3)
  have csmall := A.absent_last_odds B TA link absent
  have hxin : 49*haz A 0 < A.u 2 := (A.successor_deficit low).2
  have x : haz A 0 < 1/4000 := by linarith only [hxin,csmall]
  have a : A.u 0 < 1/3900 := by
    unfold haz prob at x
    rw [div_lt_iff₀ (by linarith only [A.nonneg 0])] at x
    linarith only [x]
  have z : haz A 2 < 1/90 := by linarith only [csmall,prob_le (A.nonneg 2)]
  have U := A.triple_upper TA
  have b' : 7/10 < A.u 1 := by
    have hy : 7/17 < haz A 1 := by
      unfold Welfare at floor
      linarith only [floor,low,inactive,U.1,U.2.2,x,z]
    unfold haz prob at hy
    rw [lt_div_iff₀ (by linarith only [A.nonneg 1])] at hy
    linarith only [hy]
  obtain ⟨_,v₁,v₂⟩ := A.triple_values TA
  obtain ⟨b₁,_,z'⟩ := A.after_triple B TA link
  have Q := (B.absent_payoffs b₁ absent).1
  have w₁ : B.pre 1 < 103/100 := by
    linarith only [a,v₁,link 1,A.nonneg 2,mul_nonneg (A.nonneg 2) (A.nonneg 0)]
  have x' : haz B 0 < 1/1000 := by
    linarith only [Q,w₁,z',mul_nonneg (prob_nonneg (B.nonneg 0)) (sub_nonneg.mpr z'.le)]
  have low₀ : 1-2*haz B 1 ≤ B.pre 0 := B.quit_floor 0
  have y' : A.u 1 ≤ 2*haz B 1 := by
    linarith only [(A.triple_values TA).1,link 0,low₀,A.nonneg 2,
      mul_nonneg (A.nonneg 1) (A.nonneg 2)]
  have mid1 : A.u 1 ≤ 1 := by
    linarith only [ha.residual,A.nonneg 2,mul_nonneg (A.nonneg 1) (A.nonneg 2)]
  have f₂ : B.pre 2 = 100*haz B 0+(1-haz B 1)*(1-haz B 0)*B.w 2 := by
    change cont (haz B 1) (haz B 3) (haz B 0) (B.w 2) = _
    simp [cont,haz,absent]
  have pos i := sub_nonneg.mpr (prob_lt_one (B.nonneg i)).le
  have coef : (1-haz B 1)*(1-haz B 0) ≤ 1-haz B 1 := by
    linarith only [mul_nonneg (pos 1) (prob_nonneg (B.nonneg 0))]
  have cap := mul_le_mul coef (B.post_upper 2) (B.post_nonneg 2) (pos 1)
  linarith only [f₂,cap,x',y',b',link 2,v₂,a,
    mul_nonneg (sub_nonneg.mpr mid1) (A.nonneg 0)]


private theorem back_low (P A : Atom) (TP : Triple P) (back : Back P A) : A.pre 1 < 1 := by
  have v := (P.triple_values TP).1
  have e : P.w 0 = A.pre 1 := back 0
  linarith only [v,e,TP.2.1,TP.2.2.1,mul_nonneg (P.nonneg 1) (P.nonneg 2)]

private theorem last_pre_lower (A : Atom) (T : Triple A) : 1+98*haz A 1 ≤ A.pre 2 := by
  have e := (A.triple_pre T).2.2
  linarith only [e,mul_nonneg (prob_nonneg (A.nonneg 0)) (sub_nonneg.mpr (prob_lt_one (A.nonneg 1)).le)]

/-- Two successive backward transitions impose a small middle hazard at the
second arrival. A coarse estimate suffices for the welfare contradiction. -/
theorem twice_back_middle (P A B : Atom) (TP : Triple P) (TA : Triple A) (TB : Triple B)
    (b₁ : Back P A) (b₂ : Back A B) : haz B 1 < 1/30 := by
  have low := back_low P A TP b₁
  have hxin : 49*haz A 0 < A.u 2 := (A.successor_deficit low).2
  have H := (A.triple_values TA).1
  have c : A.u 2 ≤ 1 := by linarith only [H,A.post_nonneg 0,A.nonneg 1,mul_nonneg (A.nonneg 1) (A.nonneg 2)]
  have x : haz A 0 < 1/49 := by linarith only [hxin,c]
  have a : A.u 0 < 1/48 := by
    unfold haz prob at x
    rw [div_lt_iff₀ (by linarith only [A.nonneg 0])] at x
    linarith only [x]
  have e : A.w 1 = B.pre 2 := b₂ 1
  linarith only [e,B.last_pre_lower TB,(A.triple_values TA).2.1,
    A.nonneg 2,mul_nonneg (A.nonneg 2) (A.nonneg 0),a]

theorem no_three_back (P A B C : Atom) (TP : Triple P) (TA : Triple A) (TB : Triple B)
    (TC : Triple C) (b₁ : Back P A) (b₂ : Back A B) (b₃ : Back B C) (floor : Welfare C) : False := by
  have low := back_low B C TB b₃
  have yB := twice_back_middle P A B TP TA TB b₁ b₂
  have yC := twice_back_middle A B C TA TB TC b₂ b₃
  have bB : B.u 1 < 1/29 := by
    unfold haz prob at yB
    rw [div_lt_iff₀ (by linarith only [B.nonneg 1])] at yB
    linarith only [yB]
  have v₀ := (C.triple_values TC).1
  have c : C.u 2 ≤ 1 := by linarith only [v₀,C.post_nonneg 0,C.nonneg 1,mul_nonneg (C.nonneg 1) (C.nonneg 2)]
  have z := hazard_at_most_half (C.nonneg 2) c
  have hxin : 49*haz C 0 < C.u 2 := (C.successor_deficit low).2
  have e : B.w 2 = C.pre 3 := b₃ 2
  have inactive : C.pre 3 < 5 := by
    linarith only [e,(B.triple_values TB).2.2,bB,B.nonneg 0,mul_nonneg (B.nonneg 1) (B.nonneg 0)]
  have h := C.triple_upper TC
  unfold Welfare at floor
  linarith only [floor,inactive,low,h.1,h.2.2,z,hxin,c,yC]


/-- At least one seat waits with certainty. -/
def Partial (A : Atom) := ∃ i, A.u i = 0

private theorem partial_four (A : Atom) (p : Partial A) :
    A.u 0 = 0 ∨ A.u 1 = 0 ∨ A.u 2 = 0 ∨ A.u 3 = 0 := by
  obtain ⟨i,hi⟩ := p
  fin_cases i
  · exact Or.inl hi
  · exact Or.inr (Or.inl hi)
  · exact Or.inr (Or.inr (Or.inl hi))
  · exact Or.inr (Or.inr (Or.inr hi))

private theorem low_idle_lead (A : Atom) (T : Triple A) (F : FeasiblePost A)
    (W : Welfare A) (h : A.pre 3 < 1) : 23/100 < haz A 0 ∧ A.w 2 < 2 ∧ 22 < A.w 1 := by
  have y : 100*haz A 1 ≤ A.pre 3 := A.opposite_hazard_floor 3
  have small : haz A 1 < 1/100 := by linarith only [y,h]
  have smallb : A.u 1 < 1/99 := by
    unfold haz prob at small
    rw [div_lt_iff₀ (by linarith only [A.nonneg 1])] at small
    linarith only [small]
  have hz := (A.pair_halves T F).2
  have U := A.triple_upper T
  unfold Welfare at W
  have x : 23/100 < haz A 0 := by linarith only [W,U.1,U.2.1,U.2.2,hz,small,h]
  have a : 23/100 < A.u 0 := x.trans_le (prob_le (A.nonneg 0))
  have H := A.triple_bounds T F
  obtain ⟨_,v₁,v₂⟩ := A.triple_values T
  exact ⟨x, by linarith only [v₂,smallb,A.nonneg 0,mul_nonneg (A.nonneg 1) (A.nonneg 0)],
    by linarith only [v₁,H.last_le_one,a,
      mul_nonneg (sub_nonneg.mpr H.last_le_one) (A.nonneg 0)]⟩

private theorem back_case_upper (B : Atom) (T : Triple (B.rotate 3)) (F : FeasiblePost B)
    (low : B.pre 0 < 1) : B.pre 1 < 3+98/100*B.pre 2 := by
  have last : B.u 1 ≤ 1 := ((B.rotate 3).triple_bounds T (B.feasible_rotate 3 F)).last_le_one
  have deficit : 49*haz B 3 < B.u 1 := (B.successor_deficit low).2
  have floor : 100*haz B 0 ≤ B.pre 2 := B.opposite_hazard_floor 2
  have h₁ := B.active_value (show 0 < B.u 1 from T.2.2.1)
  change B.pre 1 = quit (haz B 0) (haz B 2) (haz B 3) at h₁
  have z₂ : B.u 2 = 0 := T.2.2.2
  simp only [haz,z₂,prob_zero,quit] at h₁
  linarith only [floor,h₁,last,deficit,mul_nonneg (prob_nonneg (B.nonneg 0)) (prob_nonneg (B.nonneg 3))]

/-- If 1 and 3 are active, a partial feasible successor must be one of the two
triples containing these opposite seats. -/
private theorem opposite_active_cases (B : Atom) (F : FeasiblePost B) (p : Partial B)
    (b₁ : 0 < B.u 1) (b₃ : 0 < B.u 3) : Triple (B.rotate 1) ∨ Triple (B.rotate 3) := by
  by_cases z₀ : B.u 0 = 0
  · have b₂ : 0 < B.u 2 := by
      by_contra! hn
      exact (B.rotate 1).opposite_only_impossible (B.feasible_rotate 1 F) b₁ b₃
        (le_antisymm hn (B.nonneg 2)) z₀
    exact Or.inl ⟨b₁,b₂,b₃,z₀⟩
  · have b₀ := lt_of_le_of_ne (B.nonneg 0) (Ne.symm z₀)
    have z₂ := ((((B.partial_four p).resolve_left z₀).resolve_left b₁.ne').resolve_right b₃.ne')
    exact Or.inr ⟨b₃,b₀,b₁,z₂⟩

/-- A triple cannot have a low idle seat if its successor is partial and both
physical nodes obey the welfare floor. -/
theorem inactive_ge_one (A B : Atom) (T : Triple A) (link : Links A B)
    (WA : Welfare A) (WB : Welfare B) (F : FeasiblePost B) (p : Partial B) : 1 ≤ A.pre 3 := by
  by_contra! h
  have ineq := A.low_idle_lead T (A.feasible_of_link B link) WA h
  have low : B.pre 0 < 1 := (link 0) ▸ (A.triple_bounds T (A.feasible_of_link B link)).low
  have b₁ : 0 < B.u 1 := B.successor_active low
  by_cases z₃ : B.u 3 = 0
  · have J := (B.absent_payoffs b₁ z₃).2.2
    linarith only [link 1,link 2,ineq.2.1,ineq.2.2,J]
  · have b₃ := lt_of_le_of_ne (B.nonneg 3) (Ne.symm z₃)
    rcases B.opposite_active_cases F p b₁ b₃ with Tf | Tb
    · have H : (B.rotate 1).pre 3 < 1 := by rw [rotate_pre]; exact low
      have lead : 23/100 < haz B 1 :=
        ((B.rotate 1).low_idle_lead Tf (B.feasible_rotate 1 F) (B.welfare_rotate 1 WB) H).1
      have z : haz B 3 ≤ 1/2 := ((B.rotate 1).pair_halves Tf (B.feasible_rotate 1 F)).2
      have M := ((B.rotate 1).triple_pre Tf).2.1
      rw [rotate_pre] at M
      change B.pre 2 = 1-2*haz B 3+98*(1-haz B 3)*haz B 1 at M
      linarith only [ineq.2.1,link 2,z,lead,M,
        mul_nonneg (sub_nonneg.mpr z) (prob_nonneg (B.nonneg 1))]
    · have U := B.back_case_upper Tb F low
      linarith only [ineq.2.1,ineq.2.2,link 1,link 2,U]

/-- A population of physical equilibrium nodes, closed under relabeling.
Only triples must have immediate atom successors. A priori finite or nonatomic
continuations after other supports are allowed. -/
structure Physical where
  mem : Atom → Prop
  rotate_mem : ∀ A, mem A → ∀ j, mem (A.rotate j)
  welfare : ∀ A, mem A → Welfare A
  has_waiter : ∀ A, mem A → Partial A
  feasible : ∀ A, mem A → FeasiblePost A
  successor : ∀ A, mem A → Triple A → ∃ B, mem B ∧ Links A B

theorem physical_idle_ge_one (E : Physical) {A : Atom} (hA : E.mem A) (T : Triple A) : 1 ≤ A.pre 3 := by
  obtain ⟨B,hB,link⟩ := E.successor A hA T
  exact inactive_ge_one A B T link (E.welfare A hA) (E.welfare B hB) (E.feasible B hB) (E.has_waiter B hB)

theorem no_forward (E : Physical) {A B : Atom} (T : Triple A) (hB : E.mem B)
    (link : Links A B) : ¬ Triple (B.rotate 1) := by
  intro Tf
  have high := physical_idle_ge_one E (E.rotate_mem B hB 1) Tf
  rw [rotate_pre] at high
  have low : B.pre 0 < 1 := (link 0) ▸ (A.triple_bounds T (A.feasible_of_link B link)).low
  exact low.not_ge high

/-- After a backward arrival the successor is necessarily another backward
triple; the recentering retains the exact linked pre/post values. -/
theorem backward_forces_backward (E : Physical) {P A : Atom} (hA : E.mem A)
    (TP : Triple P) (TA : Triple A) (back : Back P A) :
    ∃ B, E.mem B ∧ Triple B ∧ Back A B := by
  obtain ⟨B,hB,link⟩ := E.successor A hA TA
  have b₃ := backward_forces_idle P A B TP TA back link (E.welfare A hA)
  have b₁ := (A.after_triple B TA link).1
  have T := (B.opposite_active_cases (E.feasible B hB) (E.has_waiter B hB) b₁ b₃).resolve_left
    (no_forward E TA hB link)
  refine ⟨B.rotate 3,E.rotate_mem B hB 3,T,?_⟩
  intro i
  rw [rotate_pre]
  have eq : (3:Fin 4)+(i+1)=i := by fin_cases i <;> rfl
  rw [eq,link i]

/-- No two directly successive triples can rotate backward in the population
of equilibrium nodes. The proof forces two further triples and contradicts
the final welfare floor. -/
theorem no_backward (E : Physical) {P A : Atom} (hA : E.mem A) (TP : Triple P)
    (TA : Triple A) : ¬ Back P A := by
  intro b₁
  obtain ⟨B,hB,TB,b₂⟩ := backward_forces_backward E hA TP TA b₁
  obtain ⟨C,hC,TC,b₃⟩ := backward_forces_backward E hB TA TB b₂
  exact no_three_back P A B C TP TA TB TC b₁ b₂ b₃ (E.welfare C hC)


/-- The successor of any physical triple must omit its idle seat. Opposite-only
pairs and both possible triple rotations are ruled out by the preceding lemmas. -/
theorem next_omits_idle (E : Physical) {A B : Atom} (T : Triple A) (hB : E.mem B)
    (link : Links A B) : B.u 3 = 0 := by
  by_contra hz
  have b₃ := lt_of_le_of_ne (B.nonneg 3) (Ne.symm hz)
  have b₁ := (A.after_triple B T link).1
  have Tb := (B.opposite_active_cases (E.feasible B hB) (E.has_waiter B hB) b₁ b₃).resolve_left
    (no_forward E T hB link)
  apply no_backward E (E.rotate_mem B hB 3) T Tb
  intro i
  rw [rotate_pre]
  have eq : (3:Fin 4)+(i+1)=i := by fin_cases i <;> rfl
  rw [eq,link i]

private theorem hazard_gap {a b e : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (he : 0 < e)
    (h : a < b+e) : prob a < prob b+e := by
  have H : (prob a-prob b)*((1+a)*(1+b)) = a-b := by
    unfold prob
    field_simp [show 1+a ≠ 0 by positivity, show 1+b ≠ 0 by positivity]
    ring
  by_contra! hn
  have hab : 1 ≤ (1+a)*(1+b) := by nlinarith only [ha,hb,mul_nonneg ha hb]
  have hh := mul_le_mul (show e ≤ prob a-prob b by linarith only [hn]) hab
    (show (0:ℝ) ≤ 1 by norm_num) (show 0 ≤ prob a-prob b by linarith only [hn,he])
  linarith only [hh,H,h]

/-- Quantitative joint consequence of both rotation exclusions. Under the
physical hypotheses the inactive pre-value exceeds 24.36, and the lead odds
exceed the middle odds by less than 1/9000. -/
theorem stronger_triple_bounds (E : Physical) {A : Atom} (hA : E.mem A) (T : Triple A) :
    A.u 2 < 50/4949 ∧ A.u 0 < A.u 1+1/9000 ∧ 609/25 < A.pre 3 := by
  obtain ⟨B,hB,link⟩ := E.successor A hA T
  have absent := next_omits_idle E T hB link
  have c := A.absent_last_odds B T link absent
  have J := (B.absent_payoffs (A.after_triple B T link).1 absent).2.2
  obtain ⟨_,v₁,v₂⟩ := A.triple_values T
  have a : A.u 0 < A.u 1+1/9000 := by
    have hc : A.u 2 ≤ 1 := by linarith only [c]
    linarith only [v₁,v₂,link 1,link 2,J,c,
      mul_nonneg (sub_nonneg.mpr hc) (A.nonneg 0),mul_nonneg (A.nonneg 1) (A.nonneg 0)]
  have x := hazard_gap (A.nonneg 0) (A.nonneg 1) (show (0:ℝ) < 1/9000 by norm_num) a
  have z := (prob_le (A.nonneg 2)).trans_lt c
  have y : 100*haz A 1 ≤ A.pre 3 := A.opposite_hazard_floor 3
  have W := E.welfare A hA
  unfold Welfare at W
  have U := A.triple_upper T
  exact ⟨c,a,by linarith only [W,U.1,U.2.1,U.2.2,x,y,z]⟩

#print axioms triple_pre
#print axioms middle_above
#print axioms absent_last_odds
#print axioms backward_forces_idle
#print axioms twice_back_middle
#print axioms no_three_back
#print axioms inactive_ge_one
#print axioms no_forward
#print axioms backward_forces_backward
#print axioms no_backward
#print axioms next_omits_idle
#print axioms stronger_triple_bounds

end
end SimonAtoms.Atom
