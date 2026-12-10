import Mathlib.Analysis.Asymptotics.SpecificAsymptotics
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# A survival inequality for the three-player quitting schedule

Dates are zero based. At the start of date `n`, the first `n` sets of independent
quit decisions have occurred. The three hazards on that date are `p n 0`, `p n 1`,
and `p n 2`. The game pays 1 to a quitter. A continuing player receives 3 if
only the predecessor quits, 0 if only the successor quits, and 3/2 if both quit.

The input from stationary optimality is nonnegativity of the three live drifts.
The conclusions concern finite products, scalar limits, and averages of the explicit
stage-reward expressions for a fixed cutoff deviation and its profile. Identification
of these expressions with a law on game histories is a separate probabilistic argument.
-/

open Finset Filter Topology

namespace QuittingObstruction

noncomputable section

abbrev Player := Fin 3
abbrev Schedule := ℕ → Player → ℝ

/-- The continuing player's drift at live value 1, for predecessor and successor hazards. -/
def drift (pred succ : ℝ) : ℝ := 2 * pred - succ - pred * succ / 2

theorem drift_payoff (pred succ : ℝ) :
    3 * pred * (1 - succ) + (3 / 2 : ℝ) * pred * succ +
      (1 - pred) * (1 - succ) - 1 = drift pred succ := by
  unfold drift
  ring

def deficits (p : Schedule) (n : ℕ) : Player → ℝ :=
  ![drift (p n 2) (p n 1), drift (p n 0) (p n 2), drift (p n 1) (p n 0)]

/-- Player survival and its factorization into all players or all opponents. -/
def individual (p : Schedule) (n : ℕ) (i : Player) : ℝ :=
  ∏ k ∈ range n, (1 - p k i)

def survival (p : Schedule) (n : ℕ) : ℝ := ∏ i, individual p n i

def opponents (p : Schedule) (n : ℕ) (i : Player) : ℝ :=
  ∏ j ∈ univ.erase i, individual p n j

def hazard (p : Schedule) (n : ℕ) : ℝ := 1 - ∏ i, (1 - p n i)

structure Admissible (p : Schedule) : Prop where
  lower : ∀ n i, 0 ≤ p n i
  upper : ∀ n i, p n i ≤ 1
  drift_nonneg : ∀ n i, 0 ≤ deficits p n i

variable {p : Schedule}

/-- The stationary Bellman equality with nonnegative rates gives the required drift signs.
The two factors on its right are the opponents' one-date continuation probabilities. -/
theorem admissible_of_bellman (rate : Schedule) (h₀ : ∀ n i, 0 ≤ p n i)
    (h₁ : ∀ n i, p n i ≤ 1) (hr : ∀ n i, 0 ≤ rate n i)
    (hbell : ∀ n i, deficits p n i = rate n i * ∏ j ∈ univ.erase i, (1 - p n j)) :
    Admissible p where
  lower := h₀
  upper := h₁
  drift_nonneg n i := by
    rw [hbell]
    exact mul_nonneg (hr n i) (prod_nonneg fun j _ ↦ sub_nonneg.mpr (h₁ n j))

theorem drift_forces_ratio {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : 0 ≤ drift a b) :
    b ≤ 2 * a := by
  unfold drift at h
  linarith [mul_nonneg ha hb]

theorem hazard_bounds (hp : Admissible p) (n : ℕ) :
    0 ≤ hazard p n ∧ hazard p n ≤ ∑ i, p n i := by
  constructor
  · exact sub_nonneg.mpr (prod_le_one (fun i _ ↦ sub_nonneg.mpr (hp.upper n i))
      (fun i _ ↦ sub_le_self _ (hp.lower n i)))
  · simp only [hazard, Fin.prod_univ_three, Fin.sum_univ_three]
    nlinarith only [mul_nonneg (hp.lower n 0) (hp.lower n 1),
      mul_nonneg (hp.lower n 0) (hp.lower n 2),
      mul_nonneg (mul_nonneg (hp.lower n 1) (hp.lower n 2)) (sub_nonneg.mpr (hp.upper n 0))]

theorem local_comparison (hp : Admissible p) (n : ℕ) (i : Player) :
    (∑ j, p n j) ≤ 7 * p n i := by
  have h₀ := drift_forces_ratio (hp.lower n 2) (hp.lower n 1) (hp.drift_nonneg n 0)
  have h₁ := drift_forces_ratio (hp.lower n 0) (hp.lower n 2) (hp.drift_nonneg n 1)
  have h₂ := drift_forces_ratio (hp.lower n 1) (hp.lower n 0) (hp.drift_nonneg n 2)
  rw [Fin.sum_univ_three]
  fin_cases i <;> dsimp <;> linarith

theorem total_drift (hp : Admissible p) (n : ℕ) :
    hazard p n ≤ ∑ i, deficits p n i := by
  simp [hazard, deficits, drift, Fin.sum_univ_three, Fin.prod_univ_three]
  nlinarith only [mul_nonneg (mul_nonneg (hp.lower n 0) (hp.lower n 1))
      (sub_nonneg.mpr (hp.upper n 2)),
    mul_nonneg (mul_nonneg (hp.lower n 0) (hp.lower n 2)) (sub_nonneg.mpr (hp.upper n 1)),
    mul_nonneg (hp.lower n 1) (hp.lower n 2)]

theorem individual_step (n : ℕ) (i : Player) :
    individual p (n + 1) i = individual p n i * (1 - p n i) := by
  simp [individual, prod_range_succ]

theorem survival_step (n : ℕ) :
    survival p (n + 1) = survival p n * (1 - hazard p n) := by
  simp [survival, hazard, individual_step, prod_mul_distrib]

theorem individual_bounds (hp : Admissible p) (n : ℕ) (i : Player) :
    0 ≤ individual p n i ∧ individual p n i ≤ 1 := by
  exact ⟨prod_nonneg (fun k _ ↦ sub_nonneg.mpr (hp.upper k i)),
    prod_le_one (fun k _ ↦ sub_nonneg.mpr (hp.upper k i)) (fun k _ ↦ sub_le_self _ (hp.lower k i))⟩

theorem opponents_bounds (hp : Admissible p) (n : ℕ) (i : Player) :
    0 ≤ opponents p n i ∧ opponents p n i ≤ 1 :=
  ⟨prod_nonneg (fun j _ ↦ (individual_bounds hp n j).1),
   prod_le_one (fun j _ ↦ (individual_bounds hp n j).1) (fun j _ ↦ (individual_bounds hp n j).2)⟩

theorem survival_bounds (hp : Admissible p) (n : ℕ) : 0 ≤ survival p n ∧ survival p n ≤ 1 :=
  ⟨prod_nonneg (fun j _ ↦ (individual_bounds hp n j).1),
   prod_le_one (fun j _ ↦ (individual_bounds hp n j).1) (fun j _ ↦ (individual_bounds hp n j).2)⟩

theorem survival_split (n : ℕ) (i : Player) :
    individual p n i * opponents p n i = survival p n :=
  mul_prod_erase _ _ (mem_univ i)

theorem survival_le_factors (hp : Admissible p) (n : ℕ) (i : Player) :
    survival p n ≤ individual p n i ∧ survival p n ≤ opponents p n i := by
  rw [← survival_split n i]
  exact ⟨mul_le_of_le_one_right (individual_bounds hp n i).1 (opponents_bounds hp n i).2,
    mul_le_of_le_one_left (opponents_bounds hp n i).1 (individual_bounds hp n i).2⟩

/-- Comparing each incremental loss and summing preserves the same factor 7. -/
theorem cumulative_comparison (hp : Admissible p) (n : ℕ) (i : Player) :
    1 - survival p n ≤ 7 * (1 - individual p n i) := by
  induction n with
  | zero => simp [survival, individual]
  | succ n ih =>
    have h := mul_le_mul ((hazard_bounds hp n).2.trans (local_comparison hp n i))
      (survival_le_factors hp n i).1 (survival_bounds hp n).1
      (mul_nonneg (by norm_num : (0 : ℝ) ≤ 7) (hp.lower n i))
    rw [survival_step, individual_step]
    nlinarith only [ih, h]

/-- Each date's contribution to the drift part of the deviators' average gain. -/
def weighted (p : Schedule) (n : ℕ) (i : Player) : ℝ :=
  opponents p n i * (1 - individual p (n + 1) i) * deficits p n i

theorem weighted_step (hp : Admissible p) (n : ℕ) :
    (1 - survival p (n + 1)) * (survival p n - survival p (n + 1)) / 7 ≤
      ∑ i, weighted p n i := by
  let factor := (1 - survival p (n + 1)) / 7
  have hf : 0 ≤ factor := div_nonneg (sub_nonneg.mpr (survival_bounds hp (n + 1)).2) (by norm_num)
  have each (i : Player) : survival p n * factor * deficits p n i ≤ weighted p n i := by
    have hi : factor ≤ 1 - individual p (n + 1) i := by
      dsimp [factor]
      linarith only [cumulative_comparison hp (n + 1) i]
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul (survival_le_factors hp n i).2 hi hf (opponents_bounds hp n i).1)
      (hp.drift_nonneg n i)
  have hsum := sum_le_sum (s := (univ : Finset Player)) fun i _ ↦ each i
  rw [← mul_sum] at hsum
  have h := (mul_le_mul_of_nonneg_left (total_drift hp n)
    (mul_nonneg (survival_bounds hp n).1 hf)).trans hsum
  dsimp [factor] at h
  rw [survival_step (p := p) n] at h ⊢
  linarith only [h]

/-- The squared loss of joint survival telescopes over dates, with the terminal
boundary retained for every finite prefix. -/
theorem finite_obstruction (hp : Admissible p) (N : ℕ) :
    (1 - survival p N) ^ 2 / 14 ≤ ∑ n ∈ range N, ∑ i, weighted p n i := by
  induction N with
  | zero => simp [survival, individual]
  | succ n ih =>
    rw [sum_range_succ]
    nlinarith only [ih, weighted_step hp n, sq_nonneg (survival p n - survival p (n + 1))]

/-- The payoff from continuing through the first N dates and then quitting, written
as the initial benchmark 1 plus the live drifts against the surviving opponents. -/
def quitAfter (p : Schedule) (N : ℕ) (i : Player) : ℝ :=
  1 + ∑ n ∈ range N, opponents p n i * deficits p n i

/-- On-profile terminal payout accumulated through the first N dates, counting zero
for a path still live after N decisions. -/
def truncated (p : Schedule) (N : ℕ) (i : Player) : ℝ :=
  1 - survival p N + ∑ n ∈ range N, survival p n * (1 - p n i) * deficits p n i

theorem cutoff_identity (N : ℕ) (i : Player) :
    quitAfter p N i - truncated p N i =
      survival p N + ∑ n ∈ range N, weighted p n i := by
  unfold quitAfter truncated
  rw [show ∀ a b c : ℝ, 1 + a - (1 - b + c) = b + (a - c) by
      intros
      ring,
    ← sum_sub_distrib]
  congr 1
  apply sum_congr rfl
  intro n _
  rw [weighted, individual_step, ← survival_split n i]
  ring

theorem hazard_ge_individual (hp : Admissible p) (n : ℕ) (i : Player) :
    p n i ≤ hazard p n := by
  have hu : (∏ j ∈ univ.erase i, (1 - p n j)) ≤ 1 :=
    prod_le_one (fun j _ ↦ sub_nonneg.mpr (hp.upper n j)) (fun j _ ↦ sub_le_self _ (hp.lower n j))
  have h := mul_le_of_le_one_right (sub_nonneg.mpr (hp.upper n i)) hu
  rw [mul_prod_erase univ (fun j ↦ 1 - p n j) (mem_univ i)] at h
  unfold hazard
  linarith only [h]

theorem drift_upper (hp : Admissible p) (n : ℕ) (i : Player) :
    deficits p n i ≤ 2 * hazard p n := by
  have hd (a b : Player) : drift (p n a) (p n b) ≤ 2 * hazard p n := by
    unfold drift
    linarith only [hp.lower n b, mul_nonneg (hp.lower n a) (hp.lower n b),
      hazard_ge_individual hp n a]
  fin_cases i
  · exact hd 2 1
  · exact hd 0 2
  · exact hd 1 0

theorem truncated_step (n : ℕ) (i : Player) :
    truncated p (n + 1) i = truncated p n i +
      survival p n * (hazard p n + (1 - p n i) * deficits p n i) := by
  simp only [truncated, survival_step, sum_range_succ]
  ring

theorem truncated_mono (hp : Admissible p) (i : Player) :
    Monotone (fun N ↦ truncated p N i) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [truncated_step]
  exact le_add_of_nonneg_right (mul_nonneg (survival_bounds hp n).1
    (add_nonneg (hazard_bounds hp n).1 (mul_nonneg (sub_nonneg.mpr (hp.upper n i))
      (hp.drift_nonneg n i))))

theorem truncated_upper (hp : Admissible p) (N : ℕ) (i : Player) :
    truncated p N i ≤ 3 * (1 - survival p N) := by
  induction N with
  | zero => simp [truncated, survival, individual]
  | succ n ih =>
    have hd := (mul_le_of_le_one_left (hp.drift_nonneg n i)
      (sub_le_self _ (hp.lower n i))).trans (drift_upper hp n i)
    have ha := mul_le_mul_of_nonneg_left hd (survival_bounds hp n).1
    rw [truncated_step, survival_step]
    nlinarith only [ih, ha]

theorem truncated_converges (hp : Admissible p) (i : Player) :
    Tendsto (fun N ↦ truncated p N i) atTop (𝓝 (⨆ N, truncated p N i)) := by
  apply tendsto_atTop_ciSup (truncated_mono hp i)
  refine ⟨3, ?_⟩
  rintro _ ⟨N, rfl⟩
  linarith only [truncated_upper hp N i, (survival_bounds hp N).1]

theorem survival_converges (hp : Admissible p) :
    Tendsto (survival p) atTop (𝓝 (⨅ N, survival p N)) := by
  apply tendsto_atTop_ciInf
  · apply antitone_nat_of_succ_le
    intro N
    rw [survival_step]
    exact mul_le_of_le_one_right (survival_bounds hp N).1 (sub_le_self _ (hazard_bounds hp N).1)
  · refine ⟨0, ?_⟩
    rintro _ ⟨N, rfl⟩
    exact (survival_bounds hp N).1

/-- The finite comparison retains the survival term for a cutoff player. -/
theorem finite_cutoff (hp : Admissible p) (N : ℕ) :
    ∃ i, 1 / 42 ≤ quitAfter p N i - truncated p N i := by
  have h := finite_obstruction hp N
  rw [sum_comm, Fin.sum_univ_three] at h
  by_contra! hn
  nlinarith only [h, hn 0, hn 1, hn 2, cutoff_identity (p := p) N 0,
    cutoff_identity (p := p) N 1, cutoff_identity (p := p) N 2,
    (survival_bounds hp N).1, sq_nonneg (survival p N)]

/-- If the on-profile truncated payoffs converge, every sufficiently late cutoff
beats the limiting profile payoff by more than ε for some player, for each ε < 1/42. -/
theorem eventually_profitable_cutoff (hp : Admissible p) (v : Player → ℝ)
    (hv : ∀ i, Tendsto (fun N ↦ truncated p N i) atTop (𝓝 (v i)))
    {ε : ℝ} (hε : ε < 1 / 42) :
    ∀ᶠ N in atTop, ∃ i, ε < quitAfter p N i - v i := by
  have hclose (i : Player) : ∀ᶠ N in atTop, v i + ε - 1 / 42 < truncated p N i :=
    (tendsto_order.1 (hv i)).1 _ (by linarith)
  filter_upwards [Filter.eventually_all.2 hclose] with N hN
  obtain ⟨i, hi⟩ := finite_cutoff hp N
  exact ⟨i, by linarith only [hi, hN i]⟩

/-- Expected reward at date k of the deviation that first quits on date N. Before
that cutoff the deviator always continues. For k ≥ N every path is absorbed. -/
def cutoffReward (p : Schedule) (N : ℕ) (i : Player) (k : ℕ) : ℝ :=
  if k < N then 1 - opponents p (k + 1) i +
    ∑ n ∈ range (k + 1), opponents p n i * deficits p n i
  else quitAfter p N i

def average (u : ℕ → ℝ) (L : ℕ) : ℝ := (L : ℝ)⁻¹ * ∑ k ∈ range L, u k

/-- For each error strictly below 1/42, a single player and fixed cutoff beat the
profile's average at the same horizon for every sufficiently large horizon.
The sequences being averaged are the explicit scalar stage-reward formulas. -/
theorem fixed_cutoff_average_gain (hp : Admissible p) {ε : ℝ} (hε : ε < 1 / 42) :
    ∃ (N : ℕ) (i : Player), ∀ᶠ L in atTop, ε <
      average (cutoffReward p N i) L - average (fun k ↦ truncated p (k + 1) i) L := by
  let v : Player → ℝ := fun i ↦ ⨆ N, truncated p N i
  obtain ⟨N, i, hi⟩ := (eventually_profitable_cutoff hp v (truncated_converges hp) hε).exists
  have hcut : Tendsto (cutoffReward p N i) atTop (𝓝 (quitAfter p N i)) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop N] with k hk
    simp [cutoffReward, not_lt.mpr hk]
  have hprof : Tendsto (fun k ↦ truncated p (k + 1) i) atTop (𝓝 (v i)) :=
    (truncated_converges hp i).comp (tendsto_add_atTop_nat 1)
  exact ⟨N, i, (tendsto_order.1 (hcut.cesaro.sub hprof.cesaro)).1 ε hi⟩

/-- If a player's gain bound dominates the limiting survival boundary and each prefix of
the player's weighted drifts, one of the three gain bounds is at least 1/42. -/
theorem limiting_obstruction (hp : Admissible p) {s : ℝ}
    (hs : Tendsto (survival p) atTop (𝓝 s)) (gain : Player → ℝ)
    (hg : ∀ N i, s + ∑ n ∈ range N, weighted p n i ≤ gain i) :
    ∃ i, 1 / 42 ≤ gain i := by
  have hprefix (N : ℕ) : 3 * s + (1 - survival p N) ^ 2 / 14 ≤ ∑ i, gain i := by
    have h := sum_le_sum (s := (univ : Finset Player)) fun i _ ↦ hg N i
    rw [sum_add_distrib, sum_comm] at h
    simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat] at h
    linarith only [h, finite_obstruction hp N]
  have hlim : Tendsto (fun N ↦ 3 * s + (1 - survival p N) ^ 2 / 14) atTop
      (𝓝 (3 * s + (1 - s) ^ 2 / 14)) :=
    tendsto_const_nhds.add (((tendsto_const_nhds.sub hs).pow 2).div_const 14)
  have hsum := le_of_tendsto' hlim hprefix
  have hs₀ := ge_of_tendsto' hs fun n ↦ (survival_bounds hp n).1
  rw [Fin.sum_univ_three] at hsum
  by_contra! h
  nlinarith only [h 0, h 1, h 2, hsum, hs₀, sq_nonneg s]

#eval Lean.versionString
#print axioms admissible_of_bellman
#print axioms drift_payoff
#print axioms cumulative_comparison
#print axioms finite_obstruction
#print axioms finite_cutoff
#print axioms eventually_profitable_cutoff
#print axioms truncated_converges
#print axioms survival_converges
#print axioms fixed_cutoff_average_gain
#print axioms limiting_obstruction

end

end QuittingObstruction
