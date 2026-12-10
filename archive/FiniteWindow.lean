module

public import FormalConjecturesForMathlib.GameTheory.StochasticGame.Equilibrium
public import GameBridge
public import Mathlib.MeasureTheory.Integral.Bochner.SumMeasure
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Instances.ENNReal.Lemmas
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Linarith

/-!
# Finite-window tests for uniform equilibrium existence

The public game model and expected-average function are those in frozen Formal
Conjectures PR 7964. The starting horizon is chosen before the window endpoint.
Both the target vector and the public behavioral profile can depend on the endpoint.

The equivalence reduces general uniform existence to constructing the finite-window
witnesses at a common starting horizon. It supplies the compactness and continuity
steps for that reduction.
-/

@[expose] public section

open StochasticGame MeasureTheory ProbabilityTheory Filter Finset Set
open scoped ENNReal Topology

namespace FiniteWindow

noncomputable section

variable {I S : Type} [Fintype I] [Fintype S]

/-- The topology of pointwise convergence of probability masses. -/
scoped instance pmfTopology (A : Type) : TopologicalSpace (PMF A) :=
  inferInstanceAs (TopologicalSpace {f : A → ℝ≥0∞ // HasSum f 1})

/-- On a finite action set, the normalized mass functions form a compact simplex. -/
scoped instance pmfCompact (A : Type) [Fintype A] : CompactSpace (PMF A) := by
  change CompactSpace {f : A → ℝ≥0∞ // HasSum f 1}
  apply isCompact_iff_compactSpace.mp
  have he : {f : A → ℝ≥0∞ | HasSum f 1} = {f | ∑ a, f a = 1} := by
    ext f
    constructor
    · intro hf
      exact (hasSum_fintype f).unique hf
    · intro hf
      exact hf ▸ hasSum_fintype f
  change IsCompact {f : A → ℝ≥0∞ | HasSum f 1}
  rw [he]
  exact (isClosed_eq (continuous_finsetSum _ fun a _ ↦ continuous_apply a) continuous_const).isCompact

abbrev Cube (I S : Type) (R : ℝ) := I → S → Set.Icc (-R) R

def Test (G : Game I S) (σ : G.Profile) (v : I → S → ℝ) (η : ℝ) (s : S) (i : I) (n : ℕ) : Prop :=
  |G.expectedAverage s σ i n - v i s| ≤ η ∧
    ∀ τ : G.Strategy i, G.expectedAverage s (G.revise σ i τ) i n ≤ G.expectedAverage s σ i n + η

/-- The threshold H is common to all finite endpoints T. -/
def Windows (G : Game I S) : Prop :=
  ∀ η : ℝ, 0 < η → ∃ H : ℕ, 1 ≤ H ∧ ∀ T : ℕ, H ≤ T →
    ∃ (σ : G.Profile) (v : I → S → ℝ), ∀ (s : S) (i : I) (n : ℕ),
      H ≤ n → n ≤ T → Test G σ v η s i n

private theorem target_bound (G : Game I S) (σ : G.Profile) (v : I → S → ℝ) (η : ℝ)
    (s : S) (i : I) (n : ℕ) (h : Test G σ v η s i n) :
    v i s ∈ Icc (-(G.rewardBound + η)) (G.rewardBound + η) := by
  have hh := abs_le.mp h.1
  have hb := G.norm_expectedAverage_le s σ i n
  rw [Real.norm_eq_abs, abs_le] at hb
  constructor <;> linarith

private theorem closed_all {X : Type*} [TopologicalSpace X] {A : Sort*} (P : A → X → Prop)
    (h : ∀ a, IsClosed {x | P a x}) : IsClosed {x | ∀ a, P a x} := by
  convert isClosed_iInter h using 1
  ext
  simp

omit [Fintype I] [Fintype S] in
private theorem continuous_revise (G : Game I S) (i : I) (τ : G.Strategy i) :
    Continuous (fun σ : G.Profile ↦ G.revise σ i τ) := by
  apply continuous_pi
  intro j
  classical
  by_cases he : j = i
  · subst j
    simp only [Game.revise_same]
    exact continuous_const
  · simp only [Game.revise_other _ _ _ he]
    exact continuous_apply j

private theorem continuous_mass {A : Type} (a : A) :
    Continuous (fun p : PMF A ↦ (p a).toReal) := by
  have hc : Continuous (fun p : PMF A ↦ p a) :=
    (continuous_apply a).comp (continuous_subtype_val (X := A → ℝ≥0∞))
  exact continuous_iff_continuousAt.2 fun p ↦
    (ENNReal.continuousAt_toReal (p.apply_ne_top a)).comp (f := fun q : PMF A ↦ q a) (hc.continuousAt (x := p))

variable (G : Game I S)

omit [Fintype S] in
private theorem joint_cont (h : G.History) (a : G.JointAction h.current) :
    Continuous (fun σ : G.Profile ↦ (G.jointPMF σ h a).toReal) := by
  simp only [Game.jointPMF_apply, ENNReal.toReal_prod]
  exact continuous_finsetProd _ fun i _ ↦
    (continuous_mass (a i)).comp ((continuous_apply h).comp (continuous_apply i))

omit [Fintype S] in
private theorem initial_cont (h : G.History) (y : G.Turn) :
    Continuous (fun σ : G.Profile ↦ (G.initialTurn h σ y).toReal) := by
  classical
  rcases y with ⟨k,a⟩
  by_cases he : k = h
  · subst k
    have hh (σ : G.Profile) : G.initialTurn h σ ⟨h,a⟩ = G.jointPMF σ h a := by
      rw [Game.initialTurn, PMF.map_apply]
      have eqs (b : G.JointAction h.current) : (⟨h,a⟩ : G.Turn) = ⟨h,b⟩ ↔ a = b :=
        sigma_mk_injective.eq_iff
      simp only [eqs, tsum_ite_eq']
    simp only [hh]
    exact joint_cont G h a
  · have hz (σ : G.Profile) : G.initialTurn h σ ⟨k,a⟩ = 0 := by
      apply (PMF.apply_eq_zero_iff _ _).2
      intro hy
      obtain ⟨b, _, eq⟩ := (PMF.mem_support_map_iff _ _ _).1 hy
      exact he (congrArg Sigma.fst eq).symm
    simp only [hz]
    exact continuous_const

private theorem next_cont (x y : G.Turn) :
    Continuous (fun σ : G.Profile ↦ (G.nextTurn σ x y).toReal) := by
  classical
  let t := G.transition x.1.current x.2
  have he (σ : G.Profile) : (G.nextTurn σ x y).toReal =
      ∑ s, (t s).toReal * (if hh : t s = 0 then 0 else
        (G.initialTurn (x.1.extend x.2 s hh) σ y).toReal) := by
    rw [Game.nextTurn, PMF.bindOnSupport_apply, tsum_fintype, ENNReal.toReal_sum]
    · apply sum_congr rfl
      intro s _
      rw [ENNReal.toReal_mul]
      change (t s).toReal * (if hh : t s = 0 then (0 : ℝ≥0∞) else G.initialTurn (x.1.extend x.2 s hh) σ y).toReal = _
      split <;> rfl
    · intro s _
      apply ENNReal.mul_ne_top (t.apply_ne_top s)
      split
      · exact ENNReal.zero_ne_top
      · exact PMF.apply_ne_top _ _
  simp only [he]
  apply continuous_finsetSum
  intro s _
  apply continuous_const.mul
  split
  · exact continuous_const
  · exact initial_cont G _ _

open scoped Classical in
private def turnsAt (h : G.History) : Finset G.Turn :=
  univ.image (fun a : G.JointAction h.current ↦ ⟨h,a⟩)

open scoped Classical in
private def children (x : G.Turn) : Finset G.Turn :=
  univ.biUnion fun s : S ↦ if hh : G.transition x.1.current x.2 s = 0 then ∅ else
    turnsAt G (x.1.extend x.2 s hh)

omit [Fintype S] in
private theorem initial_mem (h : G.History) (σ : G.Profile) (y : G.Turn)
    (hy : G.initialTurn h σ y ≠ 0) : y ∈ turnsAt G h := by
  classical
  obtain ⟨a, _, rfl⟩ := (PMF.mem_support_map_iff _ _ _).1 ((PMF.mem_support_iff _ _).2 hy)
  exact mem_image.2 ⟨a, mem_univ _, rfl⟩

private theorem next_mem (σ : G.Profile) (x y : G.Turn) (hy : G.nextTurn σ x y ≠ 0) :
    y ∈ children G x := by
  classical
  obtain ⟨s, hs, h'⟩ := (PMF.mem_support_bindOnSupport_iff _ _).1 ((PMF.mem_support_iff _ _).2 hy)
  have hne := (PMF.mem_support_iff _ _).1 hs
  apply mem_biUnion.2
  refine ⟨s, mem_univ _, ?_⟩
  simp only [dif_neg hne]
  exact initial_mem G _ σ y ((PMF.mem_support_iff _ _).1 h')

private abbrev mass (h : G.History) (σ : G.Profile) (n : ℕ) (y : G.Turn) : ℝ≥0∞ :=
  ((G.lawFrom h σ).map (fun ω ↦ ω n)) {y}

/-- There is a single finite support for each horizon, valid for every profile.
On this support, all real atom masses depend continuously on the profile. -/
private theorem finite_marginal (h : G.History) (n : ℕ) :
    ∃ F : Finset G.Turn, (∀ σ y, mass G h σ n y ≠ 0 → y ∈ F) ∧
      ∀ y, Continuous (fun σ : G.Profile ↦ (mass G h σ n y).toReal) := by
  classical
  induction n with
  | zero =>
    have h0 (σ : G.Profile) (y : G.Turn) : mass G h σ 0 y = G.initialTurn h σ y := by
      rw [mass, G.map_zero_lawFrom, PMF.toMeasure_apply_singleton _ _ (MeasurableSet.singleton _)]
    simp only [h0]
    exact ⟨turnsAt G h, initial_mem G h, initial_cont G h⟩
  | succ n ih =>
    obtain ⟨F, hf, hcont⟩ := ih
    have hstep (σ : G.Profile) (y : G.Turn) : mass G h σ (n+1) y =
        ∑ x ∈ F, mass G h σ n x * G.nextTurn σ x y := by
      rw [mass, GameBridge.marginal_succ, Measure.comp_eq_sum_of_countable,
        Measure.sum_apply _ (MeasurableSet.singleton _)]
      simp only [Measure.smul_apply, smul_eq_mul]
      change (∑' x, mass G h σ n x * (G.nextTurn σ x).toMeasure {y}) = _
      simp only [PMF.toMeasure_apply_singleton _ _ (MeasurableSet.singleton _)]
      apply tsum_eq_sum
      intro x hx
      have hz : mass G h σ n x = 0 := by by_contra he; exact hx (hf σ x he)
      rw [hz, zero_mul]
    refine ⟨F.biUnion (children G), ?_, ?_⟩
    · intro σ y hy
      by_contra hno
      apply hy
      rw [hstep]
      apply sum_eq_zero
      intro x hx
      have hne : y ∉ children G x := fun hmem ↦ hno (mem_biUnion.2 ⟨x,hx,hmem⟩)
      have hz : G.nextTurn σ x y = 0 := by by_contra he; exact hne (next_mem G σ x y he)
      rw [hz, mul_zero]
    · intro y
      have he (σ : G.Profile) : (mass G h σ (n+1) y).toReal =
          ∑ x ∈ F, (mass G h σ n x).toReal * (G.nextTurn σ x y).toReal := by
        rw [hstep, ENNReal.toReal_sum]
        · simp only [ENNReal.toReal_mul]
        · intro x _
          exact ENNReal.mul_ne_top (measure_ne_top _ _) (PMF.apply_ne_top _ _)
      simp only [he]
      exact continuous_finsetSum _ fun x _ ↦ (hcont x).mul (next_cont G x y)

/-- Finite-stage expected averages in the frozen API are continuous under coordinatewise
convergence of the behavioral action distributions. -/
theorem finite_continuity (s : S) (i : I) (N : ℕ) :
    Continuous (fun σ : G.Profile ↦ G.expectedAverage s σ i N) := by
  classical
  let h : G.History := Game.History.initial s
  simp only [Game.expectedAverage, Game.expectedAverageFrom, BoundedPayoffs.Process.expectedAverage_eq]
  apply continuous_const.mul
  apply continuous_finsetSum
  intro k _
  obtain ⟨F, hf, hc⟩ := finite_marginal G h k
  have he (σ : G.Profile) : (∫ ω, (G.rewardProcess i).reward k ω ∂G.lawFrom h σ) =
      ∑ x ∈ F, (mass G h σ k x).toReal * G.stageReward i x := by
    let μ := (G.lawFrom h σ).map (fun ω ↦ ω k)
    have hint : Integrable (G.stageReward i) μ :=
      (integrable_const G.rewardBound).mono' (G.measurable_stageReward i).aestronglyMeasurable
        (Eventually.of_forall (G.norm_stageReward_le i))
    calc
      _ = ∫ x, G.stageReward i x ∂μ := (integral_map (measurable_pi_apply k).aemeasurable
        (G.measurable_stageReward i).aestronglyMeasurable).symm
      _ = _ := by
        rw [integral_countable hint]
        apply tsum_eq_sum
        intro x hx
        change (mass G h σ k x).toReal * _ = 0
        have hz : mass G h σ k x = 0 := by by_contra hne; exact hx (hf σ x hne)
        rw [hz, ENNReal.toReal_zero, zero_mul]
  change Continuous fun σ ↦ ∫ ω, (G.rewardProcess i).reward k ω ∂G.lawFrom h σ
  simp only [he]
  exact continuous_finsetSum _ fun x _ ↦ (hc x).mul continuous_const

private theorem assemble_window (G : Game I S)
    (cont : ∀ s i n, Continuous (fun σ : G.Profile ↦ G.expectedAverage s σ i n))
    (η : ℝ) (H : ℕ) (hH : 1 ≤ H)
    (h : ∀ T : ℕ, H ≤ T → ∃ (σ : G.Profile) (v : I → S → ℝ),
      ∀ s i n, H ≤ n → n ≤ T → Test G σ v η s i n) :
    ∃ (v : I → S → ℝ) (σ : G.Profile), G.UniformWitness σ v η := by
  let R := G.rewardBound + η
  let X := G.Profile × Cube I S R
  let K (k : ℕ) := {x : X | ∀ s i n, H ≤ n → n ≤ H + k →
    Test G x.1 (fun j z ↦ (x.2 j z : ℝ)) η s i n}
  have hn (k : ℕ) : (K k).Nonempty := by
    obtain ⟨σ, v, hv⟩ := h (H + k) (by omega)
    let w : Cube I S R := fun i s ↦ ⟨v i s, target_bound G σ v η s i H (hv s i H le_rfl (by omega))⟩
    exact ⟨⟨σ, w⟩, hv⟩
  have hc (k : ℕ) : IsClosed (K k) := by
    dsimp [K]
    iterate 5 apply closed_all; intro
    rename_i s i n hn₁ hn₂
    let e := fun x : X ↦ G.expectedAverage s x.1 i n
    have he : Continuous e := (cont s i n).comp continuous_fst
    have hv : Continuous (fun x : X ↦ (x.2 i s : ℝ)) :=
      continuous_subtype_val.comp ((continuous_apply s).comp ((continuous_apply i).comp continuous_snd))
    apply IsClosed.inter (isClosed_le (he.sub hv).abs continuous_const)
    apply closed_all
    intro τ
    exact isClosed_le ((cont s i n).comp ((continuous_revise G i τ).comp continuous_fst))
      (he.add continuous_const)
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
    (fun k z hz s i n hn₁ hn₂ ↦ hz s i n hn₁ (by omega)) hn (hc 0).isCompact hc
  refine ⟨fun i s ↦ x.2 i s, x.1, H, hH, ?_⟩
  intro s i n hn₁
  exact (Set.mem_iInter.mp hx n) s i n hn₁ (by omega)

/-- The target at each tolerance can be chosen independently and then extracted
as a common vector by compactness of the bounded finite-dimensional payoff cube. -/
theorem common_target (G : Game I S)
    (h : ∀ η : ℝ, 0 < η → ∃ (v : I → S → ℝ) (σ : G.Profile), G.UniformWitness σ v η) :
    G.HasUniformPayoffs (fun _ _ ↦ True) := by
  classical
  let δ := fun n : ℕ ↦ (1 : ℝ) / (n + 1)
  have hdpos (n : ℕ) : 0 < δ n := by dsimp [δ]; positivity
  have hdone (n : ℕ) : δ n ≤ 1 := by dsimp [δ]; rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) n]
  choose v σ hv using fun n ↦ h (δ n) (hdpos n)
  let R := G.rewardBound + 1
  have hb (n : ℕ) (i : I) (s : S) : v n i s ∈ Icc (-R) R := by
    obtain ⟨H, _, hw⟩ := hv n
    have ht := target_bound G (σ n) (v n) (δ n) s i H (hw s i H le_rfl)
    dsimp [R]
    constructor <;> linarith [ht.1, ht.2, hdone n]
  let u (n : ℕ) : Cube I S R := fun i s ↦ ⟨v n i s, hb n i s⟩
  obtain ⟨w, _, φ, hφ, hconv⟩ := isCompact_univ.tendsto_subseq (fun n ↦ Set.mem_univ (u n))
  refine ⟨fun i s ↦ w i s, ?_⟩
  intro η hη
  have hlim : Tendsto (δ ∘ φ) atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat.comp hφ.tendsto_atTop
  have hδ := (tendsto_order.1 hlim).2 (η / 2) (by linarith)
  have hclose (i : I) (s : S) : ∀ᶠ n in atTop, |v (φ n) i s - (w i s : ℝ)| < η / 2 := by
    have hh : Tendsto (fun n ↦ v (φ n) i s) atTop (𝓝 (w i s : ℝ)) :=
      (continuous_subtype_val.tendsto _).comp ((tendsto_pi_nhds.1 (tendsto_pi_nhds.1 hconv i) s))
    simpa [Real.dist_eq] using (Metric.tendsto_nhds.1 hh (η / 2) (by linarith))
  obtain ⟨n, hn, hn'⟩ := (hδ.and (Filter.eventually_all.2 fun i ↦ Filter.eventually_all.2 (hclose i))).exists
  obtain ⟨H, hH, hw⟩ := hv (φ n)
  refine ⟨σ (φ n), trivial, H, hH, ?_⟩
  intro s i N hN
  obtain ⟨ha, hg⟩ := hw s i N hN
  change δ (φ n) < η / 2 at hn
  constructor
  · exact (abs_sub_le _ (v (φ n) i s) _).trans (by linarith [hn' i s])
  · intro τ
    linarith [hg τ]

theorem windows_of_uniform (G : Game I S) (h : G.HasUniformPayoffs (fun _ _ ↦ True)) : Windows G := by
  obtain ⟨v, hv⟩ := h
  intro η hη
  obtain ⟨σ, _, H, hH, hw⟩ := hv η hη
  exact ⟨H, hH, fun _ _ ↦ ⟨σ, v, fun s i n hn _ ↦ hw s i n hn⟩⟩

/-- Uniform equilibrium existence is equivalent to solvability of arbitrarily long
finite windows with a common first horizon for each positive tolerance. -/
theorem hasUniformPayoffs_iff_windows (G : Game I S) :
    G.HasUniformPayoffs (fun _ _ ↦ True) ↔ Windows G := by
  refine ⟨windows_of_uniform G, fun h ↦ common_target G ?_⟩
  intro η hη
  obtain ⟨H, hH, h⟩ := h η hη
  exact assemble_window G (finite_continuity G) η H hH h

#eval Lean.versionString
#print axioms finite_continuity
#print axioms common_target
#print axioms hasUniformPayoffs_iff_windows

end
end FiniteWindow
