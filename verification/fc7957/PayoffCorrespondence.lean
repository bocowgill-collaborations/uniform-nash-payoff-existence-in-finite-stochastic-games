import Representation
import Mathlib.Probability.Kernel.Composition.IntegralCompProd

/-! The stage recursion in Schiffner's game and the coordinate marginals of
the Formal Conjectures trajectory law give identical expected rewards. -/

noncomputable section

open scoped ENNReal
open Finset MeasureTheory ProbabilityTheory

namespace FC7957Replay

private theorem integrable_bounded {T : Type*} [MeasurableSpace T] [Countable T]
    [MeasurableSingletonClass T] (μ : Measure T) [IsFiniteMeasure μ] {f : T → ℝ}
    {b : ℝ} (hb : ∀ t, ‖f t‖ ≤ b) : Integrable f μ :=
  (integrable_const b).mono' (measurable_of_countable f).aestronglyMeasurable
    (Filter.Eventually.of_forall hb)

open scoped Classical in
private theorem pmf_integral_bindOnSupport {T U : Type} [Fintype T] [Countable U]
    [MeasurableSpace U] [MeasurableSingletonClass U] (p : PMF T)
    (q : ∀ t ∈ p.support, PMF U) (f : U → ℝ) {b : ℝ} (hb : ∀ u, ‖f u‖ ≤ b) :
    ∫ u, f u ∂(p.bindOnSupport q).toMeasure =
      ∑ t, (p t).toReal *
        (if h : t ∈ p.support then ∫ u, f u ∂(q t h).toMeasure else 0) := by
  classical
  let μ (t : T) : Measure U := if h : t ∈ p.support then (q t h).toMeasure else 0
  have hm : (p.bindOnSupport q).toMeasure = ∑ t, p t • μ t := by
    ext s hs
    calc
      _ = ∑' t, p t * (if h : p t = 0 then 0
          else (q t ((PMF.mem_support_iff _ _).mpr h)).toMeasure s) :=
        PMF.toMeasure_bindOnSupport_apply q s hs
      _ = _ := by
        rw [tsum_fintype, sum_apply]
        apply Finset.sum_congr rfl
        intro t _
        by_cases ht : t ∈ p.support
        · have ht' : p t ≠ 0 := (PMF.mem_support_iff _ _).mp ht
          rw [dite_eq_right ht']
          simp only [μ, dite_eq_left ht, smul_apply, smul_eq_mul]
        · have ht' : p t = 0 := by simpa [PMF.mem_support_iff] using ht
          simp [ht']
  rw [hm, integral_finsetSum_measure]
  · simp only [integral_smul_measure, smul_eq_mul]
    apply Finset.sum_congr rfl
    intro t _
    by_cases ht : t ∈ p.support <;> simp only [μ, dite_eq_left, dite_eq_right, ht, not_false_eq_true, integral_zero_measure]
  · intro t _
    have hm' : IsFiniteMeasure (μ t) := by
      by_cases ht : t ∈ p.support
      · simp only [μ, dite_eq_left ht]
        infer_instance
      · simp only [μ, dite_eq_right ht]
        infer_instance
    exact (integrable_bounded (μ t) hb).smul_measure (p.apply_ne_top t)

variable {I S : Type} [Fintype I] [Fintype S]
variable (G : StochasticGame.Game I S)

private def marginal (h : G.History) (σ : G.Profile) (t : ℕ) : Measure G.Turn :=
  (G.lawFrom h σ).map (fun ω ↦ ω t)

private instance marginal_probability (h : G.History) (σ : G.Profile) (t : ℕ) :
    IsProbabilityMeasure (marginal G h σ t) :=
  by unfold marginal; infer_instance

private theorem marginal_succ (h : G.History) (σ : G.Profile) (t : ℕ) :
    marginal G h σ (t + 1) = G.nextKernel σ ∘ₘ marginal G h σ t := by
  let μ := G.lawFrom h σ
  let last (x : Finset.Iic t → G.Turn) := x ⟨t, Finset.mem_Iic.mpr le_rfl⟩
  have hl : Measurable last := measurable_pi_apply _
  have hm : (μ.map (Preorder.frestrictLe t)).map last = marginal G h σ t :=
    Measure.map_map hl (by fun_prop)
  have hpair : μ.map (Preorder.frestrictLe t) ⊗ₘ G.turnKernel σ t =
      μ.map (fun x ↦ (Preorder.frestrictLe t x, x (t + 1))) :=
    Kernel.map_frestrictLe_trajMeasure_compProd_eq_map_trajMeasure
  calc
    marginal G h σ (t + 1) = (μ.map (Preorder.frestrictLe t) ⊗ₘ G.turnKernel σ t).snd := by
      rw [hpair, Measure.snd, Measure.map_map measurable_snd (by fun_prop)]
      rfl
    _ = _ := by
      rw [Measure.snd_compProd, ← hm, ← Measure.deterministic_comp_eq_map hl,
        Measure.comp_assoc, Kernel.comp_deterministic_eq_comap]
      rfl

private def step (σ : G.Profile) (f : G.Turn → ℝ) (x : G.Turn) : ℝ :=
  ∫ y, f y ∂G.nextKernel σ x

private theorem step_bound (σ : G.Profile) {f : G.Turn → ℝ} {b : ℝ}
    (hb : ∀ x, ‖f x‖ ≤ b) (x : G.Turn) : ‖step G σ f x‖ ≤ b := by
  simpa [step] using (norm_integral_le_of_norm_le_const (μ := G.nextKernel σ x)
    (Filter.Eventually.of_forall hb))

private def future (σ : G.Profile) (f : G.Turn → ℝ) : ℕ → G.Turn → ℝ
  | 0 => f
  | n + 1 => step G σ (future σ f n)

private theorem future_bound (σ : G.Profile) {f : G.Turn → ℝ} {b : ℝ}
    (hb : ∀ x, ‖f x‖ ≤ b) (n : ℕ) (x : G.Turn) : ‖future G σ f n x‖ ≤ b := by
  induction n generalizing x with
  | zero => exact hb x
  | succ n ih => exact step_bound G σ ih x

private theorem future_step (σ : G.Profile) (f : G.Turn → ℝ) (n : ℕ) :
    future G σ (step G σ f) n = future G σ f (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg (step G σ) ih

private theorem integral_marginal (h : G.History) (σ : G.Profile) {f : G.Turn → ℝ}
    {b : ℝ} (hb : ∀ x, ‖f x‖ ≤ b) (n : ℕ) :
    ∫ x, f x ∂marginal G h σ n =
      ∫ x, future G σ f n x ∂(G.initialTurn h σ).toMeasure := by
  induction n generalizing f with
  | zero => rw [marginal, G.map_zero_lawFrom]; rfl
  | succ n ih =>
    rw [marginal_succ, Measure.comp_eq_comp_const_apply, Kernel.integral_comp]
    · simp only [Kernel.const_apply]
      change (∫ x, step G σ f x ∂marginal G h σ n) = _
      rw [ih (step_bound G σ hb), future_step]
    · rw [← Measure.comp_eq_comp_const_apply]
      exact integrable_bounded _ hb

open scoped Classical in
private theorem integral_initial (h : G.History) (σ : G.Profile) (f : G.Turn → ℝ) :
    ∫ x, f x ∂(G.initialTurn h σ).toMeasure =
      ∑ a, (G.jointPMF σ h a).toReal * f ⟨h, a⟩ := by
  classical
  let _ : MeasurableSpace (G.JointAction h.current) := ⊤
  let _ : MeasurableSingletonClass (G.JointAction h.current) := ⟨fun _ ↦ trivial⟩
  unfold StochasticGame.Game.initialTurn
  rw [← PMF.toMeasure_map _ _ (measurable_of_countable _),
    integral_map (measurable_of_countable _).aemeasurable
      (measurable_of_countable f).aestronglyMeasurable,
    PMF.integral_eq_sum]
  rfl

variable [DecidableEq I]

private theorem integral_future (h : G.History) (σ : UE.Profile (Actions G))
    (i : I) (n : ℕ) :
    ∫ x, future G (decode G σ) (G.stageReward i) n x
        ∂(G.initialTurn h (decode G σ)).toMeasure =
      (game G).stage σ i n (history G h) h.current := by
  induction n generalizing h with
  | zero =>
    rw [integral_initial, UE.Game.stage]
    simp only [future, jointPMF_toReal, UE.Law.mean]
    exact Finset.sum_congr (by ext; simp) fun _ _ ↦ rfl
  | succ n ih =>
    rw [integral_initial, UE.Game.stage]
    simp only [jointPMF_toReal, UE.Law.mean]
    apply Finset.sum_congr (by ext; simp)
    intro a _
    congr 1
    change (∫ y, future G (decode G σ) (G.stageReward i) n y
      ∂((G.transition h.current a).bindOnSupport (fun s hp ↦
        G.initialTurn (h.extend a s ((PMF.mem_support_iff _ _).mp hp))
          (decode G σ))).toMeasure) = _
    rw [pmf_integral_bindOnSupport _ _ _ (future_bound G _ (G.norm_stageReward_le i) n)]
    apply Finset.sum_congr rfl
    intro s _
    by_cases hs : s ∈ (G.transition h.current a).support
    · rw [dite_eq_left hs, ih, history_extend]
      rfl
    · have hs' : G.transition h.current a s = 0 := by
        simpa [PMF.mem_support_iff] using hs
      simp [game, lawOfPMF, hs']

/-- Exact coefficient agreement for every continuation and every date. -/
theorem expected_stage (h : G.History) (σ : UE.Profile (Actions G)) (i : I)
    (t : ℕ) :
    ∫ ω, (G.rewardProcess i).reward t ω ∂G.lawFrom h (decode G σ) =
      (game G).stage σ i t (history G h) h.current := by
  change (∫ ω, G.stageReward i (ω t) ∂G.lawFrom h (decode G σ)) = _
  rw [← integral_map (measurable_pi_apply t).aemeasurable
      (G.measurable_stageReward i).aestronglyMeasurable]
  exact (integral_marginal G h (decode G σ) (G.norm_stageReward_le i) t).trans
    (integral_future G h σ i t)

end FC7957Replay
