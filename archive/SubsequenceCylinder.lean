module

public import Mathlib.MeasureTheory.Measure.MeasuredSets
public import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
public import Mathlib.MeasureTheory.Measure.WithDensity
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith

/-! Cylinder tests for bounded random frequencies on an infinite path space. -/

@[expose] public section

open Filter Set MeasureTheory MeasurableSpace
open scoped Topology ENNReal symmDiff

namespace FC7957.SubsequenceCylinder

/-- Pointwise convergence of contractions on dense tests extends to every test. -/
theorem tendsto_of_dense_contractions {X Y ι : Type*} [PseudoMetricSpace X]
    [PseudoMetricSpace Y] {l : Filter ι} {T : Set X} (dense : Dense T)
    (f : ι → X → Y) (g : X → Y)
    (hf : ∀ n x y, dist (f n x) (f n y) ≤ dist x y)
    (hg : ∀ x y, dist (g x) (g y) ≤ dist x y)
    (tests : ∀ x ∈ T, Tendsto (fun n ↦ f n x) l (𝓝 (g x))) (x : X) :
    Tendsto (fun n ↦ f n x) l (𝓝 (g x)) :=
  Metric.tendsto_nhds.mpr fun ε hε ↦
    let hthird : 0 < ε / 3 := by linarith
    let ⟨y, hyx, hyT⟩ := Metric.dense_iff.mp dense x (ε / 3) hthird
    have hy : dist y x < ε / 3 := hyx
    have hxy : dist x y < ε / 3 := by simpa only [dist_comm] using hy
    (Metric.tendsto_nhds.mp (tests y hyT) (ε / 3) hthird).mono fun n hn ↦
      calc dist (f n x) (g x)
            ≤ dist (f n x) (f n y) + dist (f n y) (g y) + dist (g y) (g x) :=
              le_trans (dist_triangle (f n x) (g y) (g x))
                (add_le_add_left (dist_triangle (f n x) (f n y) (g y)) _)
          _ < ε := by linarith [hf n x y, hg y x]

/-- A dominated finite measure is a contraction in the symmetric-difference metric. -/
theorem dominated_measure_contraction {Ω : Type*} [MeasurableSpace Ω]
    {μ ν : Measure Ω} [IsFiniteMeasure μ] (hν : ν ≤ μ) (s t : MeasuredSets μ) :
    dist (ν.real s) (ν.real t) ≤ dist s t :=
  letI : IsFiniteMeasure ν := isFiniteMeasure_of_le μ hν
  calc dist (ν.real s) (ν.real t) = |ν.real s - ν.real t| := Real.dist_eq _ _
       _ ≤ ν.real ((s : Set Ω) ∆ t) :=
         abs_measureReal_sub_le_measureReal_symmDiff s.2.nullMeasurableSet t.2.nullMeasurableSet
       _ ≤ μ.real ((s : Set Ω) ∆ t) := ENNReal.toReal_mono (measure_ne_top _ _) (hν _)
       _ = dist s t := rfl

/-- Real masses of commonly dominated measures converge on every measurable event
if they converge on a generating ring containing the whole space. -/
theorem tendsto_measureReal_of_ring {Ω ι : Type*} [m : MeasurableSpace Ω]
    {μ ν : Measure Ω} [IsFiniteMeasure μ] {νn : ι → Measure Ω} {l : Filter ι}
    {C : Set (Set Ω)} (ring : IsSetRing C) (whole : univ ∈ C)
    (generates : m = generateFrom C) (bound : ∀ n, νn n ≤ μ) (boundLimit : ν ≤ μ)
    (tests : ∀ s ∈ C, Tendsto (fun n ↦ (νn n).real s) l (𝓝 (ν.real s)))
    (s : Set Ω) (hs : MeasurableSet s) :
    Tendsto (fun n ↦ (νn n).real s) l (𝓝 (ν.real s)) :=
  have cover : ∃ D : Set (Set Ω), D.Countable ∧ D ⊆ C ∧ μ (⋃₀ D)ᶜ = 0 :=
    ⟨{univ}, countable_singleton _, singleton_subset_iff.mpr whole, by simp⟩
  tendsto_of_dense_contractions (dense_of_generateFrom_isSetRing ring cover generates)
    (fun n t ↦ (νn n).real t) (fun t ↦ ν.real t)
    (fun n ↦ dominated_measure_contraction (bound n))
    (dominated_measure_contraction boundLimit) (fun t ht ↦ tests t ht)
    (⟨s, hs⟩ : MeasuredSets μ)

#print axioms tendsto_of_dense_contractions
#print axioms dominated_measure_contraction
#print axioms tendsto_measureReal_of_ring

/-- The cylinder-ring version on the actual space of infinite coordinate paths. -/
theorem tendsto_measureReal_of_cylinders {I ι : Type*} {X : I → Type*}
    [∀ i, MeasurableSpace (X i)] {μ ν : Measure (∀ i, X i)} [IsFiniteMeasure μ]
    {νn : ι → Measure (∀ i, X i)} {l : Filter ι}
    (bound : ∀ n, νn n ≤ μ) (boundLimit : ν ≤ μ)
    (tests : ∀ s ∈ measurableCylinders X,
      Tendsto (fun n ↦ (νn n).real s) l (𝓝 (ν.real s)))
    (s : Set (∀ i, X i)) (hs : MeasurableSet s) :
    Tendsto (fun n ↦ (νn n).real s) l (𝓝 (ν.real s)) :=
  tendsto_measureReal_of_ring isSetRing_measurableCylinders (univ_mem_measurableCylinders X)
    generateFrom_measurableCylinders.symm bound boundLimit tests s hs

/-- A measurable [0,1]-valued frequency defines a measure dominated by the path law. -/
private theorem frequency_bound {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (f : Ω → ℝ) (hf : ∀ x, f x ≤ 1) :
    μ.withDensity (fun x ↦ ENNReal.ofReal (f x)) ≤ μ :=
  calc μ.withDensity (fun x ↦ ENNReal.ofReal (f x)) ≤ μ.withDensity 1 :=
         withDensity_mono <| Eventually.of_forall fun x ↦ ENNReal.ofReal_le_one.mpr (hf x)
       _ = μ := withDensity_one

private theorem frequency_event {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (f : Ω → ℝ) (hf : Measurable f) (hpos : ∀ x, 0 ≤ f x)
    (s : Set Ω) (hs : MeasurableSet s) :
    (μ.withDensity (fun x ↦ ENNReal.ofReal (f x))).real s = ∫ x in s, f x ∂μ := by
  simpa only [Measure.real, withDensity_apply _ hs] using
    (integral_eq_lintegral_of_nonneg_ae (μ := μ.restrict s)
      (Eventually.of_forall hpos) hf.aestronglyMeasurable).symm

/-- Convergence of joint expectations of bounded empirical frequencies on all finite-coordinate
cylinders implies the corresponding convergence on every measurable trajectory event. -/
theorem tendsto_setIntegral_of_cylinders {I ι : Type*} {X : I → Type*}
    [∀ i, MeasurableSpace (X i)] {μ : Measure (∀ i, X i)} [IsFiniteMeasure μ]
    {l : Filter ι} (f : ι → (∀ i, X i) → ℝ) (g : (∀ i, X i) → ℝ)
    (hf : ∀ n, Measurable (f n)) (hg : Measurable g)
    (hf01 : ∀ n x, f n x ∈ Icc (0 : ℝ) 1) (hg01 : ∀ x, g x ∈ Icc (0 : ℝ) 1)
    (tests : ∀ s ∈ measurableCylinders X,
      Tendsto (fun n ↦ ∫ x in s, f n x ∂μ) l (𝓝 (∫ x in s, g x ∂μ)))
    (E : Set (∀ i, X i)) (hE : MeasurableSet E) :
    Tendsto (fun n ↦ ∫ x in E, f n x ∂μ) l (𝓝 (∫ x in E, g x ∂μ)) :=
  let mk (v : (∀ i, X i) → ℝ) := μ.withDensity (fun x ↦ ENNReal.ofReal (v x))
  have testMass : ∀ s ∈ measurableCylinders X,
      Tendsto (fun n ↦ (mk (f n)).real s) l (𝓝 ((mk g).real s)) :=
    fun s hs ↦ by
      have hm : MeasurableSet s := .of_mem_measurableCylinders hs
      simpa only [mk, frequency_event μ _ (hf _) (fun x ↦ (hf01 _ x).1) _ hm,
        frequency_event μ _ hg (fun x ↦ (hg01 x).1) _ hm] using tests s hs
  have h := tendsto_measureReal_of_cylinders
    (fun n ↦ frequency_bound μ (f n) (fun x ↦ (hf01 n x).2))
    (frequency_bound μ g (fun x ↦ (hg01 x).2)) testMass E hE
  by simpa only [mk, frequency_event μ _ (hf _) (fun x ↦ (hf01 _ x).1) _ hE,
      frequency_event μ _ hg (fun x ↦ (hg01 x).1) _ hE] using h

#print axioms tendsto_measureReal_of_cylinders
#print axioms tendsto_setIntegral_of_cylinders

end FC7957.SubsequenceCylinder
