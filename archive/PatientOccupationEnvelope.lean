module

public import Mathlib.MeasureTheory.Function.AEEqOfIntegral
public import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! # The directional envelope of a patient occupation account

Fix a direction and let `A n` be the realized empirical occupation in that direction.
The eventwise upper bound supplied by the patient identity implies an almost-sure
upper bound by the limsup along the same realized path.
-/

public section

open Filter MeasureTheory Set
open scoped Topology

namespace PatientOccupationEnvelope

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
variable {A : ℕ → Ω → ℝ} {K : ℝ}

/-- Bounded reverse Fatou for real empirical averages on one event. -/
theorem eventwise_reverse_fatou (hA : ∀ n, Measurable (A n))
    (hK : ∀ n x, |A n x| ≤ K) (E : Set Ω) :
    limsup (fun n ↦ ∫ x in E, A n x ∂μ) atTop ≤
      ∫ x in E, limsup (fun n ↦ A n x) atTop ∂μ := by
  let tail (n : ℕ) (x : Ω) := ⨆ k : ℕ, A (n + k) x
  have hb (n : ℕ) (x : Ω) : BddAbove (range (fun k ↦ A (n + k) x)) :=
    ⟨K, forall_mem_range.mpr fun k ↦ (abs_le.mp (hK _ _)).2⟩
  have hle (n k : ℕ) (x : Ω) : A (n + k) x ≤ tail n x := le_ciSup (hb n x) k
  have htailK (n : ℕ) (x : Ω) : ‖tail n x‖ ≤ K := by
    refine abs_le.mpr ⟨?_, ciSup_le fun k ↦ (abs_le.mp (hK (n + k) x)).2⟩
    exact (abs_le.mp (hK (n + 0) x)).1.trans (hle n 0 x)
  have htailM (n : ℕ) : Measurable (tail n) := .iSup fun k ↦ hA (n + k)
  have htailLim (x : Ω) :
      Tendsto (fun n ↦ tail n x) atTop (𝓝 (limsup (fun n ↦ A n x) atTop)) := by
    refine tendsto_order.mpr ⟨fun a ha ↦ .of_forall fun n ↦ ha.trans_le ?_, ?_⟩
    · apply limsup_le_of_le (isCoboundedUnder_le_of_le _ fun m ↦ (abs_le.mp (hK m x)).1)
      filter_upwards [eventually_ge_atTop n] with m hm
      simpa [Nat.add_sub_of_le hm] using hle n (m - n) x
    · intro a ha
      obtain ⟨c, hc, hca⟩ := exists_between ha
      have hbound := isBoundedUnder_of (r := (· ≤ ·)) (f := atTop)
        (u := fun n ↦ A n x) ⟨K, fun n ↦ (abs_le.mp (hK n x)).2⟩
      obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_lt_of_limsup_lt hc hbound)
      filter_upwards [eventually_ge_atTop N] with n hn
      exact (ciSup_le fun k ↦ (hN (n + k) (hn.trans (Nat.le_add_right n k))).le).trans_lt hca
  have hconv :
      Tendsto (fun n ↦ ∫ x in E, tail n x ∂μ) atTop
        (𝓝 (∫ x in E, limsup (fun n ↦ A n x) atTop ∂μ)) :=
    tendsto_integral_of_dominated_convergence (fun _ ↦ K)
      (fun n ↦ (htailM n).aestronglyMeasurable) (integrable_const K)
      (fun n ↦ ae_of_all _ (htailK n)) (ae_of_all _ htailLim)
  have hAK (n : ℕ) : Integrable (A n) (μ.restrict E) :=
    .of_bound (hA n).aestronglyMeasurable K (ae_of_all _ (hK n))
  have hcompare (n : ℕ) : (∫ x in E, A n x ∂μ) ≤ ∫ x in E, tail n x ∂μ :=
    integral_mono (hAK n)
      (.of_bound (htailM n).aestronglyMeasurable K (ae_of_all _ (htailK n)))
      (fun x ↦ by simpa using hle n 0 x)
  have hlower (n : ℕ) : (∫ _ : Ω in E, -K ∂μ) ≤ ∫ x in E, A n x ∂μ :=
    integral_mono (integrable_const _) (hAK n) (fun x ↦ (abs_le.mp (hK n x)).1)
  exact (limsup_le_limsup (Eventually.of_forall hcompare)
    (isCoboundedUnder_le_of_le _ hlower) hconv.isBoundedUnder_le).trans_eq hconv.limsup_eq

/-- Localizing the patient's expected upper bound gives a bound on almost every path. -/
theorem ae_le_realized_limsup {b : Ω → ℝ} (hb : Integrable b μ)
    (hA : ∀ n, Measurable (A n)) (hK : ∀ n x, |A n x| ≤ K)
    (hE : ∀ E, MeasurableSet E →
      (∫ x in E, b x ∂μ) ≤ limsup (fun n ↦ ∫ x in E, A n x ∂μ) atTop) :
    ∀ᵐ x ∂μ, b x ≤ limsup (fun n ↦ A n x) atTop := by
  apply ae_le_of_forall_setIntegral_le hb
  · apply Integrable.of_bound (Measurable.limsup hA).aestronglyMeasurable K
    apply ae_of_all
    intro x
    have hu := isBoundedUnder_of (r := (· ≤ ·)) (f := atTop)
      (u := fun n ↦ A n x) ⟨K, fun n ↦ (abs_le.mp (hK n x)).2⟩
    have hl := isCoboundedUnder_le_of_le (atTop : Filter ℕ) (fun n ↦ (abs_le.mp (hK n x)).1)
    refine abs_le.mpr ⟨le_limsup_of_le hu (fun c hc ↦ ?_),
      limsup_le_of_le hl (.of_forall fun n ↦ (abs_le.mp (hK n x)).2)⟩
    obtain ⟨n, hn⟩ := hc.exists
    exact (abs_le.mp (hK n x)).1.trans hn
  · exact fun E h _ ↦ (hE E h).trans (eventwise_reverse_fatou hA hK E)

/-- Mean of the first `n + 1` stages of a stream indexed from zero. -/
noncomputable def cesaro (z : ℕ → ℝ) (n : ℕ) : ℝ :=
  (∑ t ∈ Finset.range (n + 1), z t) / ((n : ℝ) + 1)

/-- Equation (1) and the upper patient inequality for bounded deterministic streams suffice in
one direction. Only expected event-restricted stage rewards are passed to the valuation. -/
theorem ae_envelope_of_patient_identity {b : Ω → ℝ} (hb : Integrable b μ)
    (Y : ℕ → Ω → ℝ) (hY : ∀ t, Measurable (Y t)) (hK : ∀ t x, |Y t x| ≤ K)
    (U : (ℕ → ℝ) → ℝ)
    (hU : ∀ z, (∃ C : ℝ, ∀ t, |z t| ≤ C) → U z ≤ limsup (cesaro z) atTop)
    (identity : ∀ E, MeasurableSet E →
      (∫ x in E, b x ∂μ) = U (fun t ↦ ∫ x in E, Y t x ∂μ)) :
    ∀ᵐ x ∂μ, b x ≤ limsup (cesaro (fun t ↦ Y t x)) atTop := by
  apply ae_le_realized_limsup (A := fun n x ↦ cesaro (fun t ↦ Y t x) n) hb
  · intro n
    exact ((Finset.range (n + 1)).measurable_fun_sum (fun t _ ↦ hY t)).div_const _
  · intro n x
    have hd : 0 < (n : ℝ) + 1 := add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) zero_lt_one
    rw [cesaro, abs_div, abs_of_pos hd, div_le_iff₀ hd]
    calc
      |∑ t ∈ Finset.range (n + 1), Y t x| ≤ ∑ _t ∈ Finset.range (n + 1), K :=
        norm_sum_le_of_le (Finset.range (n + 1)) (f := fun t ↦ Y t x) (n := fun _ ↦ K)
          (fun t _ ↦ hK t x)
      _ = K * ((n : ℝ) + 1) := by simp [mul_comm]
  · intro E hE
    have hc (n : ℕ) : (∫ x in E, cesaro (fun t ↦ Y t x) n ∂μ) =
        cesaro (fun t ↦ ∫ x in E, Y t x ∂μ) n := by
      unfold cesaro
      rw [integral_div, integral_finsetSum _ (fun t _ ↦
        Integrable.of_bound (hY t).aestronglyMeasurable K (ae_of_all _ (hK t)))]
    simp_rw [hc]
    rw [identity E hE]
    apply hU
    exact ⟨K * μ.real E, fun t ↦ norm_setIntegral_le_of_norm_le_const (f := Y t) (C := K)
      (measure_lt_top μ E) (fun x _ ↦ hK t x)⟩

#print axioms eventwise_reverse_fatou
#print axioms ae_le_realized_limsup
#print axioms ae_envelope_of_patient_identity

end PatientOccupationEnvelope
