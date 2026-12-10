module

public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.Asymptotics.SpecificAsymptotics
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-!
# Finite and uniform incentives in a two-player quitting game

A quit by row alone pays (0,-1), column alone pays (1,0), and simultaneous quits
pay (0,0). Perpetual waiting pays (-1,1). Dates are zero based, and none denotes
a plan to wait forever. A payoff at and after absorption includes the absorbing date.
-/

@[expose] public section
namespace ExactHorizon
open Filter Topology MeasureTheory Finset
noncomputable section

structure Plans where
  row : Option ℕ
  col : Option ℕ

instance : MeasurableSpace Plans := ⊤
instance : DiscreteMeasurableSpace Plans := inferInstanceAs (@DiscreteMeasurableSpace Plans ⊤)

inductive End where | row | col | both | neither
  deriving DecidableEq

def outcome : Option ℕ → Option ℕ → End
  | none, none => .neither
  | some _, none => .row
  | none, some _ => .col
  | some r, some c => if r < c then .row else if c < r then .col else .both

def rowPay (r c : Option ℕ) : ℝ := match outcome r c with
  | .col => 1
  | .neither => -1
  | _ => 0

def colPay (r c : Option ℕ) : ℝ := match outcome r c with
  | .row => -1
  | .neither => 1
  | _ => 0

def flag (p : Prop) [Decidable p] : ℝ := if p then 1 else 0

def late (t : ℕ) : Option ℕ → Option ℕ
  | none => some t
  | some d => some (min d t)

def bounded (f : Plans → ℝ) := ∀ x, ‖f x‖ ≤ 1

variable (μ : Measure Plans) [IsProbabilityMeasure μ]

private theorem intg {f : Plans → ℝ} (h : bounded f) : Integrable f μ :=
  Integrable.of_bound Measurable.of_discrete.aestronglyMeasurable 1 (ae_of_all _ h)

private theorem reward_bound (r c : Option ℕ) : ‖rowPay r c‖ ≤ 1 ∧ ‖colPay r c‖ ≤ 1 := by
  cases h : outcome r c <;> norm_num [rowPay, colPay, h]

private theorem flag_bound (p : Prop) [Decidable p] : ‖flag p‖ ≤ 1 := by
  by_cases h : p <;> norm_num [flag, h]

def mass (e : End) : ℝ := ∫ x, flag (outcome x.row x.col = e) ∂μ

def colNever : ℝ := ∫ x, flag (x.col = none) ∂μ

def Urow : ℝ := ∫ x, rowPay x.row x.col ∂μ

def Ucol : ℝ := ∫ x, colPay x.row x.col ∂μ

/-- At a fixed pair of dates the late replacement eventually changes the row payoff
only when neither player ever quits. -/
theorem late_eventual (x : Plans) : ∀ᶠ t : ℕ in atTop,
    rowPay (late t x.row) x.col = rowPay x.row x.col + flag (outcome x.row x.col = .neither) := by
  rcases x with ⟨_ | r, _ | c⟩
  · simp [late, rowPay, outcome, flag]
  · filter_upwards [eventually_gt_atTop c] with t ht
    simp [late, rowPay, outcome, flag, ht, Nat.not_lt_of_ge ht.le]
  · filter_upwards [eventually_ge_atTop r] with t ht
    simp [late, min_eq_left ht, rowPay, outcome, flag]
  · filter_upwards [eventually_ge_atTop r] with t ht
    simp [late, min_eq_left ht, outcome, flag]
    split_ifs <;> simp_all

/-- Expectations of the terminal payoffs of the feasible late deviations converge to
the honest row payoff plus the probability of perpetual nonabsorption. -/
theorem late_expectation :
    Tendsto (fun t ↦ ∫ x, rowPay (late t x.row) x.col ∂μ) atTop
      (𝓝 (Urow μ + mass μ .neither)) := by
  unfold Urow mass
  rw [← integral_add (intg μ (fun x ↦ (reward_bound x.row x.col).1))
    (intg μ (fun _ ↦ flag_bound _))]
  apply tendsto_integral_of_dominated_convergence (fun _ ↦ 1)
    (fun _ ↦ Measurable.of_discrete.aestronglyMeasurable) (integrable_const _)
    (fun t ↦ ae_of_all μ (fun x ↦ (reward_bound (late t x.row) x.col).1))
  exact ae_of_all _ fun x ↦ tendsto_const_nhds.congr' ((late_eventual x).mono (fun _ h ↦ h.symm))

private theorem col_formula : Ucol μ = mass μ .neither - mass μ .row := by
  unfold Ucol mass
  rw [← integral_sub (intg μ (fun _ ↦ flag_bound _)) (intg μ (fun _ ↦ flag_bound _))]
  apply integral_congr_ae
  filter_upwards with x
  cases h : outcome x.row x.col <;> simp +decide [colPay, h, flag]

private theorem colNever_bound : colNever μ ≤ mass μ .row + mass μ .neither := by
  unfold colNever mass
  rw [← integral_add (intg μ (fun _ ↦ flag_bound _)) (intg μ (fun _ ↦ flag_bound _))]
  apply integral_mono (intg μ (fun _ ↦ flag_bound _))
    ((intg μ (fun _ ↦ flag_bound _)).add (intg μ (fun _ ↦ flag_bound _)))
  rintro ⟨_ | r, _ | c⟩ <;> simp [outcome, flag]
  split_ifs <;> norm_num

private theorem wait_formula :
    (∫ x, rowPay none x.col ∂μ) = 1 - 2 * colNever μ := by
  unfold colNever
  rw [← integral_const_mul]
  conv_rhs => lhs; rw [show (1:ℝ) = ∫ _ : Plans, (1:ℝ) ∂μ by simp]
  rw [← integral_sub (integrable_const _) ((intg μ (fun _ ↦ flag_bound _)).const_mul 2)]
  apply integral_congr_ae
  filter_upwards with x
  cases h : x.col <;> simp [rowPay, outcome, flag]
  norm_num

/-- Three families of unilateral terminal incentive inequalities force all the
event bounds, the row payoff within 7ε of one, and the column payoff within ε of zero. -/
theorem terminal_bounds {ε : ℝ}
    (hlate : ∀ t, (∫ x, rowPay (late t x.row) x.col ∂μ) ≤ Urow μ + ε)
    (hquit : (∫ x, colPay x.row (some 0) ∂μ) ≤ Ucol μ + ε)
    (hwait : (∫ x, rowPay none x.col ∂μ) ≤ Urow μ + ε) :
    mass μ .neither ≤ ε ∧ mass μ .row ≤ mass μ .neither + ε ∧ colNever μ ≤ 3*ε ∧
    1-7*ε ≤ Urow μ ∧ Urow μ ≤ 1 ∧ -ε ≤ Ucol μ ∧ Ucol μ ≤ ε := by
  have hl := le_of_tendsto' (late_expectation μ) hlate
  have hq : (∫ x, colPay x.row (some 0) ∂μ) = 0 := by
    apply integral_eq_zero_of_ae
    filter_upwards with x
    cases h : x.row <;> simp [colPay, outcome]
    split_ifs <;> rfl
  rw [hq] at hquit
  rw [wait_formula] at hwait
  have hcf := col_formula μ
  have hc := colNever_bound μ
  have hn : 0 ≤ mass μ .row := integral_nonneg (fun x ↦ by simp [flag]; split <;> norm_num)
  have hub : Urow μ ≤ 1 := by
    calc Urow μ ≤ ∫ _ : Plans, (1:ℝ) ∂μ :=
          integral_mono (intg μ (fun x ↦ (reward_bound x.row x.col).1))
            (integrable_const _) (fun x ↦ (le_abs_self _).trans (reward_bound x.row x.col).1)
         _ = 1 := by simp
  exact ⟨by linarith, by linarith, by linarith, by linarith, hub, by linarith, by linarith⟩


/-- Mixed stopping is a best response to the value w of waiting when stopping pays zero. -/
def Optimal (p w : ℝ) : Prop := 0 ≤ (1-p)*w ∧ w ≤ (1-p)*w

private theorem response_pos {p w : ℝ} (hp : 0 ≤ p) (h : Optimal p w) (hw : 0 < w) :
    p = 0 := by
  have hh : p*w ≤ 0 := by linarith [h.2]
  exact le_antisymm (nonpos_of_mul_nonpos_left hh hw) hp

private theorem response_neg {p w : ℝ} (hp : p ≤ 1) (h : Optimal p w) (hw : w < 0) :
    p = 1 := by
  have hh : 1-p ≤ 0 := nonpos_of_mul_nonneg_left h.1 hw
  linarith

/-- If the both-wait continuation pays (-1/n,1/n), the two waiting actions
have these values from the original absorbing payoff table. Multiplication by n
leaves the incentive inequalities unchanged. -/
theorem scaled_wait (n p q : ℝ) (hn : 0 < n) :
    n * (q + (1-q)*(-1/n)) = (n+1)*q-1 ∧
    n * (-p + (1-p)*(1/n)) = 1-(n+1)*p := by
  constructor <;> field_simp <;> ring

/-- The unique one-stage Nash probabilities are both 1/(n+1); both expected
payoffs are zero. This applies to every positive remaining horizon n. -/
theorem stage_nash {n p q : ℝ} (hn : 0 < n) (hp : p ∈ Set.Icc (0:ℝ) 1)
    (hq : q ∈ Set.Icc (0:ℝ) 1) :
    (Optimal p ((n+1)*q-1) ∧ Optimal q (1-(n+1)*p)) ↔
      (p = 1/(n+1) ∧ q = 1/(n+1)) := by
  let a := n+1
  have ha : 1 < a := by dsimp [a]; linarith
  have hapos : 0 < a := by linarith
  change (Optimal p (a*q-1) ∧ Optimal q (1-a*p)) ↔ (p = 1/a ∧ q = 1/a)
  constructor
  · rintro ⟨hr,hc⟩
    have hqeq : a*q=1 := by
      rcases lt_trichotomy (a*q) 1 with h | h | h
      · have hp1 := response_neg hp.2 hr (by linarith)
        have hq1 := response_neg hq.2 hc (by rw [hp1, mul_one]; linarith)
        rw [hq1, mul_one] at h
        linarith
      · exact h
      · have hp0 := response_pos hp.1 hr (by linarith)
        have hq0 := response_pos hq.1 hc (by rw [hp0, mul_zero]; norm_num)
        rw [hq0, mul_zero] at h
        linarith
    have hpeq : a*p=1 := by
      rcases lt_trichotomy (a*p) 1 with h | h | h
      · have hq0 := response_pos hq.1 hc (by linarith)
        rw [hq0, mul_zero] at hqeq
        linarith
      · exact h
      · have hq1 := response_neg hq.2 hc (by linarith)
        rw [hq1, mul_one] at hqeq
        linarith
    exact ⟨(eq_div_iff hapos.ne').mpr (by linarith only [mul_comm p a, hpeq]),
      (eq_div_iff hapos.ne').mpr (by linarith only [mul_comm q a, hqeq])⟩
  · rintro ⟨rfl,rfl⟩
    simp [Optimal, hapos.ne']

/-- Both players must survive each of the k stages with remaining horizon
n+k down to n+1. Their independent hazards telescope exactly. -/
theorem survival_product (n k : ℕ) :
    ∏ j ∈ range k, (((n:ℝ)+j+1)/((n:ℝ)+j+2))^2 =
      (((n:ℝ)+1)/((n:ℝ)+k+1))^2 := by
  induction k with
  | zero => simp [div_self (by positivity : (n:ℝ)+1 ≠ 0)]
  | succ k ih =>
    rw [prod_range_succ, ih, ← mul_pow]
    congr 1
    push_cast
    field_simp
    ring

/-- A planned quit takes effect on its stated date. -/
def observed (t : ℕ) : Option ℕ → Option ℕ
  | none => none
  | some d => if d ≤ t then some d else none

/-- Row stops on the second date and column on the first. Row's reward is
always one and no deviation improves it. A column deviation can gain at most
one on the first date and never earns a positive later stage reward. -/
theorem fixed_stage (t : ℕ) (r c : Option ℕ) :
    rowPay (observed t (some 1)) (observed t (some 0)) = 1 ∧
    colPay (observed t (some 1)) (observed t (some 0)) = 0 ∧
    rowPay (observed t r) (observed t (some 0)) ≤ 1 ∧
    colPay (observed t (some 1)) (observed t c) ≤ (if t = 0 then 1 else 0) := by
  have hr := (le_abs_self (rowPay (observed t r) (observed t (some 0)))).trans
    (reward_bound _ _).1
  refine ⟨?_, ?_, hr, ?_⟩
  · cases t <;> simp [observed, rowPay, outcome]
  · cases t <;> simp [observed, colPay, outcome]
  · cases t with
    | zero => exact (le_abs_self _).trans (reward_bound _ _).2
    | succ t =>
      cases c with
      | none => simp [observed, colPay, outcome]
      | some c =>
        by_cases ht : c ≤ t+1
        · simp only [observed, if_pos ht, if_pos (Nat.succ_le_succ (Nat.zero_le t)), colPay, outcome]
          split_ifs <;> norm_num
        · simp [observed, colPay, outcome, ht]

theorem fixed_average (N : ℕ) (c : Option ℕ) :
    (∑ t ∈ range N, colPay (observed t (some 1)) (observed t c)) / N ≤ 1/(N:ℝ) := by
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg N)
  apply (sum_le_sum (s := range N) (fun t _ ↦ (fixed_stage t none c).2.2.2)).trans
  simp only [sum_ite_eq', mem_range]
  split_ifs <;> norm_num


def average (pay : Option ℕ → Option ℕ → ℝ) (d : Plans → Plans) (N : ℕ) : ℝ :=
  (N:ℝ)⁻¹ * ∑ t ∈ range N, ∫ x, pay (observed t (d x).row) (observed t (d x).col) ∂μ

private theorem observed_final (a : Option ℕ) : ∀ᶠ t : ℕ in atTop, observed t a = a := by
  cases a with
  | none => simp [observed]
  | some n =>
    filter_upwards [eventually_ge_atTop n] with t ht
    simp [observed, ht]

/-- Under any fixed date law and date modification the expected average stage payoff
converges to the expected terminal payoff for that same modification. -/
theorem average_converges (pay : Option ℕ → Option ℕ → ℝ) (hb : ∀ r c, ‖pay r c‖ ≤ 1)
    (d : Plans → Plans) : Tendsto (average μ pay d) atTop
      (𝓝 (∫ x, pay (d x).row (d x).col ∂μ)) := by
  apply Filter.Tendsto.cesaro
  apply tendsto_integral_of_dominated_convergence (fun _ ↦ 1)
    (fun _ ↦ Measurable.of_discrete.aestronglyMeasurable) (integrable_const _)
    (fun t ↦ ae_of_all μ (fun x ↦ hb (observed t (d x).row) (observed t (d x).col)))
  apply ae_of_all
  intro x
  apply tendsto_const_nhds.congr'
  filter_upwards [observed_final (d x).row, observed_final (d x).col] with t hr hc
  rw [hr, hc]

/-- Three unilateral tests shared by every uniform equilibrium. Their thresholds
may depend on the particular test. This suffices to prove uniqueness. -/
structure UniformTests (v w ε : ℝ) : Prop where
  targetRow : ∀ᶠ N in atTop, |average μ rowPay id N - v| ≤ ε
  targetCol : ∀ᶠ N in atTop, |average μ colPay id N - w| ≤ ε
  lateRow : ∀ k, ∀ᶠ N in atTop, average μ rowPay (fun x ↦ ⟨late k x.row, x.col⟩) N ≤
    average μ rowPay id N + ε
  quitCol : ∀ᶠ N in atTop, average μ colPay (fun x ↦ ⟨x.row, some 0⟩) N ≤ average μ colPay id N + ε
  waitRow : ∀ᶠ N in atTop, average μ rowPay (fun x ↦ ⟨none, x.col⟩) N ≤ average μ rowPay id N + ε

theorem target_bounds {v w ε : ℝ} (h : UniformTests μ v w ε) :
    1 - 8*ε ≤ v ∧ v ≤ 1+ε ∧ -2*ε ≤ w ∧ w ≤ 2*ε := by
  have hr := average_converges μ rowPay (fun r c ↦ (reward_bound r c).1)
  have hc := average_converges μ colPay (fun r c ↦ (reward_bound r c).2)
  obtain ⟨_, _, _, hrl, hru, hcl, hcu⟩ := terminal_bounds μ
    (fun k ↦ le_of_tendsto_of_tendsto (hr (fun x ↦ ⟨late k x.row, x.col⟩))
      ((hr id).add_const ε) (h.lateRow k))
    (le_of_tendsto_of_tendsto (hc (fun x ↦ ⟨x.row, some 0⟩)) ((hc id).add_const ε) h.quitCol)
    (le_of_tendsto_of_tendsto (hr (fun x ↦ ⟨none, x.col⟩)) ((hr id).add_const ε) h.waitRow)
  have hvr : |Urow μ - v| ≤ ε := le_of_tendsto ((hr id).sub_const v).abs h.targetRow
  have hvw : |Ucol μ - w| ≤ ε := le_of_tendsto ((hc id).sub_const w).abs h.targetCol
  rcases abs_le.mp hvr with ⟨hl, hu⟩
  rcases abs_le.mp hvw with ⟨hl', hu'⟩
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

theorem unique_uniform_target (v w : ℝ)
    (h : ∀ ε : ℝ, 0 < ε → ∃ μ : Measure Plans, IsProbabilityMeasure μ ∧ UniformTests μ v w ε) :
    v = 1 ∧ w = 0 := by
  have hbounds (ε : ℝ) (he : 0 < ε) : 1 - 8*ε ≤ v ∧ v ≤ 1+ε ∧ -2*ε ≤ w ∧ w ≤ 2*ε := by
    obtain ⟨μ, hm, hv⟩ := h ε he
    exact target_bounds μ hv
  constructor
  · rcases lt_trichotomy v 1 with hl | he | hg
    · have hh := (hbounds ((1-v)/16) (by linarith)).1
      linarith
    · exact he
    · have hh := (hbounds ((v-1)/2) (by linarith)).2.1
      linarith
  · rcases lt_trichotomy w 0 with hl | he | hg
    · have hh := (hbounds (-w/4) (by linarith)).2.2.1
      linarith
    · exact he
    · have hh := (hbounds (w/4) (by linarith)).2.2.2
      linarith

end
end ExactHorizon

#print axioms ExactHorizon.late_expectation
#print axioms ExactHorizon.terminal_bounds

#print axioms ExactHorizon.scaled_wait
#print axioms ExactHorizon.stage_nash
#print axioms ExactHorizon.survival_product
#print axioms ExactHorizon.fixed_stage
#print axioms ExactHorizon.fixed_average

#print axioms ExactHorizon.average_converges
#print axioms ExactHorizon.target_bounds
#print axioms ExactHorizon.unique_uniform_target
