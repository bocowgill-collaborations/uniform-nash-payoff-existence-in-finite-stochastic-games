module

public import FormalConjecturesForMathlib.GameTheory.StochasticGame.Equilibrium
public import GameBridge
public import QuittingScalarModule
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Ring

/-!
# Expected averages in the cyclic quitting game

This file uses the expected-average function in the frozen Formal Conjectures PR.
Time zero is the first decision. The stage payment starts at the first quitting date.
-/

@[expose] public section

open StochasticGame MeasureTheory ProbabilityTheory Finset Filter
open scoped ENNReal Topology
open GameBridge
open QuittingObstruction hiding Player

namespace ExpectedAverageBridge

set_option backward.isDefEq.respectTransparency false

noncomputable section

abbrev marginal (σ : game.Profile) (n : ℕ) := (game.law none σ).map (fun ω ↦ ω n)

def hazards (σ : game.Profile) : Schedule := fun n i ↦ (σ i (live n) true).toReal

def stored (i : GameBridge.Player) : State → ℝ
  | none => 0
  | some q => prize i q.val

theorem next_value (i : GameBridge.Player) (s : State) (a : ∀ j, Action j s) :
    stored i (nextState s a) = game.reward i s a := by
  cases s with
  | some _ => rfl
  | none =>
    simp only [nextState]
    split_ifs with h
    · rfl
    · have he := Finset.not_nonempty_iff_eq_empty.mp h
      change 0 = prize i (quitters a)
      simp [he, prize]

theorem ae_support (p : PMF game.Turn) : ∀ᵐ y ∂p.toMeasure, y ∈ p.support := by
  rw [ae_iff]
  apply (p.toMeasure_apply_eq_zero_iff (by trivial)).2
  exact Set.disjoint_left.mpr fun _ hy hn ↦ hn hy

theorem clock (σ : game.Profile) (n : ℕ) :
    ∀ᵐ x ∂marginal σ n, x.1.length = n := by
  induction n with
  | zero =>
    change ∀ᵐ x ∂((game.lawFrom _ σ).map (fun ω ↦ ω 0)), _
    rw [game.map_zero_lawFrom]
    filter_upwards [ae_support _] with x hx
    obtain ⟨a, _, rfl⟩ := (PMF.mem_support_map_iff _ _ _).1 hx
    rfl
  | succ n ih =>
    change ∀ᵐ x ∂((game.lawFrom _ σ).map (fun ω ↦ ω (n + 1))), _
    rw [marginal_succ]
    apply Measure.ae_comp_of_ae_ae (by trivial)
    filter_upwards [ih] with x hx
    filter_upwards [ae_support (game.nextTurn σ x)] with y hy
    rw [(game.nextTurn_history_of_mem_support σ x y hy).2.2.1, hx]

theorem stored_step (σ : game.Profile) (n : ℕ) (i : GameBridge.Player) :
    ∫ x, stored i x.1.current ∂marginal σ (n + 1) =
      ∫ x, game.stageReward i x ∂marginal σ n := by
  let : MeasurableSpace State := ⊤
  let : MeasurableSingletonClass State := ⟨fun _ ↦ trivial⟩
  let cur := fun x : game.Turn ↦ x.1.current
  let next := fun x : game.Turn ↦ nextState x.1.current x.2
  have hc : Measurable cur := measurable_of_countable _
  have hn : Measurable next := measurable_of_countable _
  have hst : Measurable (stored i) := measurable_of_countable _
  have hk : (game.nextKernel σ).map cur = Kernel.deterministic next hn := by
    apply Kernel.ext
    intro x
    rw [Kernel.map_apply _ hc, Kernel.deterministic_apply]
    change ((game.nextTurn σ x).toMeasure.map cur) = _
    rw [PMF.toMeasure_map _ _ hc, next_state_pmf, PMF.toMeasure_pure]
  have hm : (marginal σ (n + 1)).map cur = (marginal σ n).map next := by
    unfold marginal Game.law
    rw [marginal_succ, Measure.map_comp _ _ hc, hk, Measure.deterministic_comp_eq_map hn]
  calc
    _ = ∫ s, stored i s ∂((marginal σ (n + 1)).map cur) :=
      (integral_map hc.aemeasurable hst.aestronglyMeasurable).symm
    _ = ∫ s, stored i s ∂((marginal σ n).map next) := by rw [hm]
    _ = ∫ x, stored i (next x) ∂marginal σ n := integral_map hn.aemeasurable hst.aestronglyMeasurable
    _ = _ := integral_congr_ae (Eventually.of_forall fun x ↦ next_value i x.1.current x.2)

theorem stored_zero (σ : game.Profile) (i : GameBridge.Player) :
    ∫ x, stored i x.1.current ∂marginal σ 0 = 0 := by
  change ∫ x, _ ∂((game.lawFrom _ σ).map (fun ω ↦ ω 0)) = _
  rw [game.map_zero_lawFrom]
  apply integral_eq_zero_of_ae
  filter_upwards [ae_support _] with x hx
  obtain ⟨a, _, rfl⟩ := (PMF.mem_support_map_iff _ _ _).1 hx
  rfl

def payment (n : ℕ) (i : GameBridge.Player) (a : GameBridge.Player → Bool) (x : game.Turn) : ℝ :=
  Set.indicator {liveTurn n a} (fun _ ↦ prize i (quitters a)) x

theorem reward_split (n : ℕ) (i : GameBridge.Player) (x : game.Turn) (hx : x.1.length = n) :
    game.stageReward i x = stored i x.1.current + ∑ a, payment n i a x := by
  classical
  by_cases hl : x.1.current = none
  · obtain ⟨h, a⟩ := x
    have he := (unique_live_history h hl).trans (congrArg live hx)
    subst h
    change GameBridge.Player → Bool at a
    have hs (b : GameBridge.Player → Bool) :
        payment n i b ⟨live n, a⟩ = if a = b then prize i (quitters b) else 0 := by
      simp only [payment, Set.indicator_apply, Set.mem_singleton_iff]
      have hh : (⟨live n, a⟩ : game.Turn) = liveTurn n b ↔ a = b := sigma_mk_injective.eq_iff
      simp only [hh]
    simp only [hs]
    change prize i (quitters a) = 0 + _
    rw [zero_add]
    exact (Fintype.sum_ite_eq a (fun b ↦ prize i (quitters b))).symm
  · have hs (a : GameBridge.Player → Bool) : payment n i a x = 0 := by
      apply Set.indicator_of_notMem
      intro he
      exact hl (congrArg (fun t : game.Turn ↦ t.1.current) (Set.mem_singleton_iff.1 he))
    simp only [hs, sum_const_zero, add_zero]
    rcases x with ⟨⟨⟨past, s⟩, hf⟩, a⟩
    cases s with
    | none => exact False.elim (hl rfl)
    | some _ => rfl

theorem stage_integral (σ : game.Profile) (n : ℕ) (i : GameBridge.Player) :
    ∫ x, game.stageReward i x ∂marginal σ n =
      (∫ x, stored i x.1.current ∂marginal σ n) +
      ∑ a, (atom σ n a).toReal * prize i (quitters a) := by
  classical
  let μ := marginal σ n
  have hint (a) : Integrable (payment n i a) μ :=
    (integrable_const _).indicator (MeasurableSet.singleton _)
  have hiSt : Integrable (fun x : game.Turn ↦ stored i x.1.current) μ := by
    let : MeasurableSpace State := ⊤
    let : MeasurableSingletonClass State := ⟨fun _ ↦ trivial⟩
    have h : Integrable (stored i) (μ.map (fun x : game.Turn ↦ x.1.current)) := .of_finite
    exact h.comp_measurable (measurable_of_countable _)
  calc
    _ = ∫ x, stored i x.1.current + ∑ a, payment n i a x ∂μ :=
      integral_congr_ae ((clock σ n).mono fun x hx ↦ reward_split n i x hx)
    _ = _ := by
      rw [integral_add hiSt (integrable_finsetSum _ fun a _ ↦ hint a), integral_finsetSum _ fun a _ ↦ hint a]
      congr 1
      apply sum_congr rfl
      intro a _
      change (∫ x, Set.indicator {liveTurn n a} (fun _ ↦ prize i (quitters a)) x ∂μ) = _
      rw [integral_indicator (MeasurableSet.singleton _), integral_singleton]
      rfl

def maskEquiv : (Bool × Bool × Bool) ≃ (GameBridge.Player → Bool) where
  toFun b := ![b.1, b.2.1, b.2.2]
  invFun a := (a 0, a 1, a 2)
  left_inv b := rfl
  right_inv a := by funext i; fin_cases i <;> rfl

theorem sum_masks (f : (GameBridge.Player → Bool) → ℝ) :
    (∑ a, f a) = ∑ x : Bool, ∑ y : Bool, ∑ z : Bool, f ![x, y, z] := by
  rw [← Equiv.sum_comp maskEquiv f, Fintype.sum_prod_type]
  simp only [Fintype.sum_prod_type]
  rfl

theorem local_polynomial (p : Schedule) (n : ℕ) (i : GameBridge.Player) :
    (∑ a : GameBridge.Player → Bool,
      (∏ j, if a j then p n j else 1 - p n j) * prize i (quitters a)) =
      hazard p n + (1 - p n i) * deficits p n i := by
  rw [sum_masks]
  fin_cases i <;>
    norm_num [Fintype.sum_bool, Fin.prod_univ_three, prize, quitters, deficits, hazard, drift] <;>
    simp (disch := decide) only [if_pos, if_neg] <;>
    (try simp only [show (⟨2, by decide⟩ : Fin 3) = 2 from rfl]) <;>
    ring

theorem real_atom (σ : game.Profile) (n : ℕ) (a : GameBridge.Player → Bool) :
    (atom σ n a).toReal = survival (hazards σ) n *
      ∏ i, (if a i then hazards σ n i else 1 - hazards σ n i) := by
  rw [law_live_atom, ENNReal.toReal_mul]
  simp only [ENNReal.toReal_prod]
  congr 1
  · rw [Finset.prod_comm]
    exact prod_congr rfl fun i _ ↦ prod_congr rfl fun k _ ↦ continue_probability (σ i (live k))
  · apply prod_congr rfl
    intro i _
    cases ha : a i
    · exact continue_probability (σ i (live n))
    · rfl

theorem stage_increment (σ : game.Profile) (n : ℕ) (i : GameBridge.Player) :
    ∫ x, game.stageReward i x ∂marginal σ n =
      (∫ x, stored i x.1.current ∂marginal σ n) + survival (hazards σ) n *
        (hazard (hazards σ) n + (1 - hazards σ n i) * deficits (hazards σ) n i) := by
  rw [stage_integral, ← local_polynomial]
  simp only [real_atom, mul_assoc, Finset.mul_sum]

theorem stage_payoff (σ : game.Profile) (n : ℕ) (i : GameBridge.Player) :
    ∫ x, game.stageReward i x ∂marginal σ n = truncated (hazards σ) (n + 1) i := by
  induction n with
  | zero =>
    rw [stage_increment, stored_zero, truncated_step]
    simp [truncated, survival, individual]
  | succ n ih =>
    rw [stage_increment, stored_step, ih, truncated_step (n + 1)]

/-- Each finite-horizon expected average in the frozen API is the average of the
scalar truncated payouts evaluated at the actual behavioral quitting hazards. -/
theorem expected_average (σ : game.Profile) (i : GameBridge.Player) (N : ℕ) :
    game.expectedAverage none σ i N =
      average (fun n ↦ truncated (hazards σ) (n + 1) i) N := by
  rw [Game.expectedAverage, Game.expectedAverageFrom, BoundedPayoffs.Process.expectedAverage_eq]
  apply congrArg ((N : ℝ)⁻¹ * ·)
  apply sum_congr rfl
  intro n _
  calc
    _ = ∫ x, game.stageReward i x ∂marginal σ n :=
      (integral_map (measurable_pi_apply n).aemeasurable
        (game.measurable_stageReward i).aestronglyMeasurable).symm
    _ = _ := stage_payoff σ n i

/-- The deviator continues until the cutoff and quits at all later live histories. -/
def cutoffAction (i : GameBridge.Player) (N k : ℕ) : ∀ s : State, Action i s
  | none => decide (N ≤ k)
  | some _ => ()

def cutoff (i : GameBridge.Player) (N : ℕ) : game.Strategy i :=
  fun h ↦ PMF.pure (cutoffAction i N h.length h.current)

def replaceHazard (p : Schedule) (i : GameBridge.Player) (N : ℕ) : Schedule :=
  fun k j ↦ if j = i then (if k < N then 0 else 1) else p k j

theorem revised_hazards (σ : game.Profile) (i : GameBridge.Player) (N : ℕ) :
    hazards (game.revise σ i (cutoff i N)) = replaceHazard (hazards σ) i N := by
  funext k j
  by_cases he : j = i
  · subst j
    simp only [hazards, Game.revise_same, cutoff, live_clock, replaceHazard]
    change (PMF.pure (decide (N ≤ k)) true).toReal = _
    by_cases hk : k < N
    · simp [hk, Nat.not_le.mpr hk, PMF.pure_apply]
    · simp [hk, Nat.le_of_not_gt hk, PMF.pure_apply]
  · simp only [hazards, Game.revise_other _ _ _ he, replaceHazard, if_neg he]

theorem replace_own (p : Schedule) (i : GameBridge.Player) (N k : ℕ) :
    individual (replaceHazard p i N) k i = if k ≤ N then 1 else 0 := by
  by_cases hk : k ≤ N
  · rw [if_pos hk]
    exact prod_eq_one fun j hj ↦ by simp [replaceHazard, (mem_range.1 hj).trans_le hk]
  · rw [if_neg hk]
    exact prod_eq_zero (mem_range.2 (Nat.lt_of_not_ge hk)) (by simp [replaceHazard])

theorem replace_opponents (p : Schedule) (i : GameBridge.Player) (N k : ℕ) :
    opponents (replaceHazard p i N) k i = opponents p k i := by
  apply prod_congr rfl
  intro j hj
  apply prod_congr rfl
  intro t _
  simp [replaceHazard, (mem_erase.1 hj).1]

theorem replace_survival (p : Schedule) (i : GameBridge.Player) (N k : ℕ) :
    survival (replaceHazard p i N) k = if k ≤ N then opponents p k i else 0 := by
  rw [← survival_split k i, replace_own, replace_opponents]
  split <;> simp

theorem replace_drift (p : Schedule) (i : GameBridge.Player) (N k : ℕ) :
    deficits (replaceHazard p i N) k i = deficits p k i := by
  fin_cases i <;> simp (disch := decide) [deficits, replaceHazard]

theorem revised_truncated (p : Schedule) (i : GameBridge.Player) (N k : ℕ) :
    truncated (replaceHazard p i N) (k + 1) i = cutoffReward p N i k := by
  have each (t : ℕ) : survival (replaceHazard p i N) t *
      (1 - replaceHazard p i N t i) * deficits (replaceHazard p i N) t i =
      if t < N then opponents p t i * deficits p t i else 0 := by
    rw [replace_survival, replace_drift]
    by_cases ht : t < N <;> simp [replaceHazard, ht, le_of_lt]
  have hs : (Finset.range (k + 1)).filter (fun t ↦ t < N) = range (min (k + 1) N) := by
    ext j
    simp
  unfold truncated
  simp_rw [each]
  rw [← Finset.sum_filter, hs, replace_survival]
  by_cases h : k < N
  · simp [cutoffReward, h, Nat.succ_le_of_lt h]
  · simp [cutoffReward, h, show ¬k + 1 ≤ N by omega, min_eq_right (by omega : N ≤ k + 1), quitAfter]

/-- In the actual stochastic game, a fixed behavioral deviation gains more than η at
every sufficiently large finite horizon whenever the profile's live drifts are nonnegative. -/
theorem fixed_cutoff_expected_gain (σ : game.Profile) (hp : Admissible (hazards σ))
    {η : ℝ} (hη : η < 1 / 42) :
    ∃ (i : GameBridge.Player) (N : ℕ), ∀ᶠ L : ℕ in atTop,
      η < game.expectedAverage none (game.revise σ i (cutoff i N)) i L -
        game.expectedAverage none σ i L := by
  obtain ⟨N, i, h⟩ := fixed_cutoff_average_gain hp hη
  refine ⟨i, N, ?_⟩
  simpa only [expected_average, revised_hazards, revised_truncated] using h

theorem hazard_bounds (σ : game.Profile) (k : ℕ) (i : GameBridge.Player) :
    0 ≤ hazards σ k i ∧ hazards σ k i ≤ 1 := by
  refine ⟨ENNReal.toReal_nonneg, ?_⟩
  simpa [hazards] using ENNReal.toReal_mono ENNReal.one_ne_top ((σ i (live k)).coe_le_one true)

/-- The local Bellman equations with nonnegative rates suffice. Both hazard bounds
come from the behavioral action distributions at the canonical live histories. -/
theorem fixed_cutoff_of_bellman (σ : game.Profile) (rate : Schedule)
    (hr : ∀ n i, 0 ≤ rate n i)
    (hbell : ∀ n i, deficits (hazards σ) n i =
      rate n i * ∏ j ∈ univ.erase i, (1 - hazards σ n j))
    {η : ℝ} (hη : η < 1 / 42) :
    ∃ (i : GameBridge.Player) (N : ℕ), ∀ᶠ L : ℕ in atTop,
      η < game.expectedAverage none (game.revise σ i (cutoff i N)) i L -
        game.expectedAverage none σ i L := by
  apply fixed_cutoff_expected_gain σ _ hη
  exact admissible_of_bellman rate (fun n i ↦ (hazard_bounds σ n i).1)
    (fun n i ↦ (hazard_bounds σ n i).2) hr hbell

/-- Nonnegative live drifts exclude every low-error uniform witness in this profile class. -/
theorem no_uniform_witness (σ : game.Profile) (hd : ∀ n i, 0 ≤ deficits (hazards σ) n i)
    (v : GameBridge.Player → State → ℝ) {η : ℝ} (hη : η < 1 / 42) :
    ¬game.UniformWitness σ v η := by
  rintro ⟨N₀, _, hw⟩
  have hp : Admissible (hazards σ) :=
    ⟨fun n i ↦ (hazard_bounds σ n i).1, fun n i ↦ (hazard_bounds σ n i).2, hd⟩
  obtain ⟨i, N, hg⟩ := fixed_cutoff_expected_gain σ hp hη
  obtain ⟨L, hL, gain⟩ := ((eventually_ge_atTop N₀).and hg).exists
  linarith only [gain, (hw none i L hL).2 (cutoff i N)]

/-- The PR's uniform existence predicate fails when witnesses must have
nonnegative live drifts at every date and for every player. -/
theorem no_uniform_payoffs_with_nonnegative_drifts :
    ¬game.HasUniformPayoffs (fun _ σ ↦ ∀ n i, 0 ≤ deficits (hazards σ) n i) := by
  rintro ⟨v, hv⟩
  obtain ⟨σ, hd, hw⟩ := hv (1 / 84) (by norm_num)
  exact no_uniform_witness σ hd v (by norm_num) hw

#print axioms no_uniform_payoffs_with_nonnegative_drifts
#eval Lean.versionString
#print axioms fixed_cutoff_of_bellman
#print axioms fixed_cutoff_expected_gain
#print axioms expected_average

end
end ExpectedAverageBridge
