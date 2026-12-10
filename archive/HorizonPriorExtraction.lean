module

public import Mathlib.MeasureTheory.Integral.Average
public import Mathlib.MeasureTheory.Measure.Prokhorov

/-! # Extracting one profile from a horizon prior

The argument of `informed-horizon-regret-priors.md` uses one probability
measure on ordinary profiles and separate regret functions at each horizon.
Fatou's lemma selects a single profile with small lower limiting regret.
The later game-specific transfer to all large horizons is a separate step.
-/

public section

namespace HorizonPriorExtraction

open MeasureTheory Filter Set
open scoped ENNReal Topology

variable {X : Type*} [MeasurableSpace X]

/-- Fatou and the first moment method even give positive measure to profiles
whose lower limiting loss is at most the common eventual integral bound. -/
theorem positive_mass (μ : Measure X) [IsProbabilityMeasure μ] (r : ℕ → X → ℝ≥0∞)
    (hr : ∀ n, Measurable (r n)) {c : ℝ≥0∞}
    (h : ∀ᶠ n in atTop, (∫⁻ x, r n x ∂μ) ≤ c) :
    0 < μ {x | liminf (fun n => r n x) atTop ≤ c} := by
  have hi : (∫⁻ x, liminf (fun n => r n x) atTop ∂μ) ≤ c :=
    (lintegral_liminf_le hr).trans (liminf_le_of_frequently_le' h.frequently)
  have hm := measure_le_lintegral_pos (μ := μ) (Measurable.liminf hr).aemeasurable
  exact hm.trans_le (measure_mono fun x hx => hx.trans hi)

private theorem upper_cobounded (r : ℕ → ℝ) {B : ℝ} (hr : ∀ n, r n ≤ B) :
    IsCoboundedUnder (· ≥ ·) atTop r :=
  IsBoundedUnder.isCoboundedUnder_ge (show IsBoundedUnder (· ≤ ·) atTop r from
    ⟨B, by simpa only [eventually_map] using (Eventually.of_forall hr : ∀ᶠ n in atTop, r n ≤ B)⟩)

/-- Real-valued, ordinary integral form. The same profile works along a
strictly increasing sequence attaining its actual lower limit. -/
theorem fixed_profile_subsequence (μ : Measure X) [IsProbabilityMeasure μ]
    (r : ℕ → X → ℝ) (hr : ∀ n, Measurable (r n)) {B c : ℝ} (hc : 0 ≤ c)
    (bounds : ∀ n x, 0 ≤ r n x ∧ r n x ≤ B)
    (budget : ∀ᶠ n in atTop, (∫ x, r n x ∂μ) ≤ c) :
    ∃ x : X, liminf (fun n => r n x) atTop ≤ c ∧
      ∃ N : ℕ → ℕ, StrictMono N ∧
        Tendsto (fun j => r (N j) x) atTop (𝓝 (liminf (fun n => r n x) atTop)) := by
  let loss : ℕ → X → ℝ≥0∞ := fun n x => ENNReal.ofReal (r n x)
  have hmeas (n) : Measurable (loss n) := (hr n).ennreal_ofReal
  have hint (n) : Integrable (r n) μ :=
    (integrable_const B).mono' (hr n).aestronglyMeasurable (Eventually.of_forall fun x => by
      simpa only [Real.norm_eq_abs, abs_of_nonneg (bounds n x).1] using (bounds n x).2)
  have cap : ∀ᶠ n in atTop, (∫⁻ x, loss n x ∂μ) ≤ ENNReal.ofReal c := by
    filter_upwards [budget] with n hn
    change (∫⁻ x, ENNReal.ofReal (r n x) ∂μ) ≤ _
    rw [← ofReal_integral_eq_lintegral_ofReal (hint n) (Eventually.of_forall fun x => (bounds n x).1)]
    exact ENNReal.ofReal_le_ofReal hn
  obtain ⟨x, hx⟩ := nonempty_of_measure_ne_zero (positive_mass μ loss hmeas cap).ne'
  have hlow : IsBoundedUnder (· ≥ ·) atTop (fun n => r n x) :=
    ⟨0, by simpa only [eventually_map] using
      (Eventually.of_forall (fun n => (bounds n x).1) : ∀ᶠ n in atTop, 0 ≤ r n x)⟩
  have hco := upper_cobounded (fun n => r n x) (fun n => (bounds n x).2)
  have hmap := ENNReal.ofReal_mono.map_liminf_of_continuousAt (F := atTop)
    (fun n => r n x) ENNReal.continuous_ofReal.continuousAt hco hlow
  have hx' : liminf (fun n => r n x) atTop ≤ c :=
    (ENNReal.ofReal_le_ofReal_iff hc).mp (hmap.trans_le hx)
  obtain ⟨ns, hns, htop⟩ := exists_seq_tendsto_liminf hco hlow
  obtain ⟨q, hq, hN⟩ := strictMono_subseq_of_tendsto_atTop htop
  exact ⟨x, hx', ns ∘ q, hN, hns.comp hq.tendsto_atTop⟩

section Compact

variable [TopologicalSpace X] [T2Space X] [BorelSpace X] [CompactSpace X]

/-- The finite-intersection step is on the space of probability measures with
its weak topology. Each finite set of moments may have its own prior. -/
theorem common_prior (r : ℕ → C(X, ℝ)) (c : ℝ)
    (windows : ∀ J : Finset ℕ, ∃ μ : ProbabilityMeasure X,
      ∀ n ∈ J, (∫ x, r n x ∂(μ : Measure X)) ≤ c) :
    ∃ μ : ProbabilityMeasure X, ∀ n, (∫ x, r n x ∂(μ : Measure X)) ≤ c := by
  let S (n : ℕ) : Set (ProbabilityMeasure X) := {μ | (∫ x, r n x ∂(μ : Measure X)) ≤ c}
  have hclosed (n : ℕ) : IsClosed (S n) :=
    isClosed_le (ProbabilityMeasure.continuous_integral_continuousMap (r n)) continuous_const
  have finite_ok (J : Finset ℕ) : (⋂ n ∈ J, S n).Nonempty := by
    obtain ⟨μ, hm⟩ := windows J
    exact ⟨μ, mem_iInter₂.mpr hm⟩
  obtain ⟨μ, hμ⟩ := CompactSpace.iInter_nonempty hclosed finite_ok
  have hmem : ∀ n, μ ∈ S n := mem_iInter.mp hμ
  exact ⟨μ, hmem⟩

/-- Finite-window prior feasibility implies the existence of a single
ordinary profile and an increasing good subsequence. An arbitrary preselected
sequence of tested horizons may be represented by composition with r. -/
theorem windows_to_profile (r : ℕ → C(X, ℝ)) {B c : ℝ} (hc : 0 ≤ c)
    (bounds : ∀ n x, 0 ≤ r n x ∧ r n x ≤ B)
    (windows : ∀ J : Finset ℕ, ∃ μ : ProbabilityMeasure X,
      ∀ n ∈ J, (∫ x, r n x ∂(μ : Measure X)) ≤ c) :
    ∃ x : X, liminf (fun n => r n x) atTop ≤ c ∧ ∃ N : ℕ → ℕ, StrictMono N ∧
      Tendsto (fun j => r (N j) x) atTop (𝓝 (liminf (fun n => r n x) atTop)) := by
  obtain ⟨μ, hμ⟩ := common_prior r c windows
  exact fixed_profile_subsequence (μ : Measure X) (fun n x => r n x)
    (fun n => (r n).continuous.measurable) hc bounds (Eventually.of_forall hμ)

end Compact

#print axioms positive_mass
#print axioms fixed_profile_subsequence
#print axioms common_prior
#print axioms windows_to_profile

end HorizonPriorExtraction
