module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic

/-!
# The stock-section series of the two-clock observer

The dyadic duty cycle occupies the top half of each eighth-scale block in
discounted mass coordinates. The triadic clock samples its primitive at two
endpoints per block. At a coincidence, the other infinitely many endpoints
can accumulate nearby. Their contributions still have an ordinary derivative.
-/

public section

namespace ObserverSectionSeries

open Set Filter MeasureTheory
open scoped Topology

noncomputable section

def high (m : ℕ) : ℝ := (1 / 8 : ℝ) ^ m

def pulses : Set ℝ := ⋃ m : ℕ, Icc (high m / 2) (high m)

def lamp : ℝ → ℝ := pulses.indicator (fun _ => 1)

def primitive (z : ℝ) : ℝ := ∫ u in 0..z, lamp u

def scale (n : ℕ) : ℝ := (1 / 27 : ℝ) ^ n

/-- Discounted mass of the intersection of the two active phases at stock z. -/
def premium (z : ℝ) : ℝ :=
  (∑' n : ℕ, primitive (z * scale n)) -
  ∑' n : ℕ, primitive (z * (scale n / 3))

private theorem lamp_measurable : Measurable lamp :=
  measurable_const.indicator (MeasurableSet.iUnion fun _ => measurableSet_Icc)

private theorem lamp_bound (z : ℝ) : ‖lamp z‖ ≤ 1 := by
  by_cases hz : z ∈ pulses <;> simp [lamp, hz]

private theorem lamp_integrable (a b : ℝ) : IntervalIntegrable lamp volume a b :=
  (intervalIntegrable_const (c := (1 : ℝ))).mono_fun' lamp_measurable.aestronglyMeasurable
    (Filter.Eventually.of_forall lamp_bound)

private theorem primitive_bound (x y : ℝ) :
    |primitive x - primitive y| ≤ |x - y| := by
  rw [primitive, primitive, intervalIntegral.integral_interval_sub_left
    (lamp_integrable 0 x) (lamp_integrable 0 y)]
  simpa only [Real.norm_eq_abs, one_mul] using
    (intervalIntegral.norm_integral_le_of_norm_le_const
      (a := y) (b := x) (C := 1) (fun t _ => lamp_bound t))

@[simp] private theorem primitive_zero : primitive 0 = 0 := by simp [primitive]

private theorem scale_pos (n : ℕ) : 0 < scale n := by unfold scale; positivity

private theorem scale_summable : Summable scale :=
  summable_geometric_of_lt_one (by norm_num) (by norm_num)

private theorem scaled_summable {c : ℕ → ℝ} (hc : Summable c) (hpos : ∀ n, 0 ≤ c n)
    (x : ℝ) : Summable (fun n => primitive (x * c n)) := by
  apply (hc.mul_left |x|).of_norm_bounded
  intro n
  simpa [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hpos n)] using
    primitive_bound (x * c n) 0

private theorem scaled_diff {c : ℕ → ℝ} (hc : Summable c) (hpos : ∀ n, 0 ≤ c n)
    {x : ℝ} (hd : ∀ n, DifferentiableAt ℝ (fun z => primitive (z * c n)) x) :
    DifferentiableAt ℝ (fun z => ∑' n, primitive (z * c n)) x := by
  let f (i : ℕ) (z : ℝ) := primitive (z * c i)
  have hbound : ∀ᶠ z in 𝓝[≠] x, ∀ i, ‖slope (f i) x z‖ ≤ c i := by
    filter_upwards [self_mem_nhdsWithin] with z hz i
    have hdiff : 0 < |z - x| := abs_pos.mpr (sub_ne_zero.mpr hz)
    rw [slope_fun_def_field, Real.norm_eq_abs, abs_div, div_le_iff₀ hdiff]
    simpa [f, ← sub_mul, abs_mul, abs_of_nonneg (hpos i), mul_comm] using
      primitive_bound (z * c i) (x * c i)
  have ht := tendsto_tsum_of_dominated_convergence hc
    (fun i => (hd i).hasDerivAt.tendsto_slope) hbound
  apply HasDerivAt.differentiableAt (f' := ∑' i, deriv (f i) x)
  apply hasDerivAt_iff_tendsto_slope.mpr
  refine ht.congr fun z => ?_
  simp only [slope_fun_def_field, tsum_div_const,
    (scaled_summable hc hpos z).tsum_sub (scaled_summable hc hpos x)]

private theorem high_pos (m : ℕ) : 0 < high m := by unfold high; positivity

private theorem high_anti : Antitone high :=
  fun _ _ h => pow_le_pow_of_le_one (by norm_num) (by norm_num) h

private theorem high_succ (m : ℕ) : high (m + 1) = high m / 8 := by
  simp [high, pow_succ, div_eq_mul_inv]

private theorem lamp_on {m : ℕ} {x : ℝ} (hlo : high m / 2 ≤ x) (hhi : x ≤ high m) :
    lamp x = 1 := by
  have hx : x ∈ pulses := mem_iUnion.mpr ⟨m, hlo, hhi⟩
  simp [lamp, hx]

private theorem lamp_off (m : ℕ) {x : ℝ} (hlo : high m < x) (hhi : x < 4 * high m) :
    lamp x = 0 := by
  suffices x ∉ pulses by simp [lamp, this]
  intro h
  obtain ⟨j, ha, hb⟩ := mem_iUnion.mp h
  by_cases hj : m ≤ j
  · have hu : high j ≤ high m := high_anti hj
    linarith
  · have hu := high_anti (show j + 1 ≤ m by omega)
    rw [high_succ] at hu
    linarith

/-- Left and right derivatives at the upper endpoint of a dyadic window. -/
theorem primitive_high (m : ℕ) :
    HasDerivWithinAt primitive 1 (Iic (high m)) (high m) ∧
    HasDerivWithinAt primitive 0 (Ici (high m)) (high m) := by
  have el : lamp =ᶠ[𝓝[≤] (high m)] (fun _ => 1) := by
    filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (show high m / 2 < high m by linarith [high_pos m]))]
      with x hx ho
    exact lamp_on (le_of_lt ho) hx
  have er : lamp =ᶠ[𝓝[>] (high m)] (fun _ => 0) := by
    filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (show high m < 4 * high m by linarith [high_pos m]))]
      with x hx ho
    exact lamp_off m hx ho
  exact ⟨intervalIntegral.integral_hasDerivWithinAt_of_tendsto_ae_right
    (s := Iic (high m)) (t := Iic (high m)) (lamp_integrable 0 _)
    lamp_measurable.aestronglyMeasurable.stronglyMeasurableAtFilter
    (tendsto_const_nhds.congr' el.symm |>.mono_left inf_le_left),
    intervalIntegral.integral_hasDerivWithinAt_of_tendsto_ae_right
    (s := Ici (high m)) (t := Ioi (high m)) (lamp_integrable 0 _)
    lamp_measurable.aestronglyMeasurable.stronglyMeasurableAtFilter
    (tendsto_const_nhds.congr' er.symm |>.mono_left inf_le_left)⟩

/-- The dyadic stock primitive has an ordinary derivative at every positive point outside
the two endpoint sequences. -/
theorem primitive_diff {x : ℝ} (hx : 0 < x)
    (hU : ∀ j, x ≠ high j) (hL : ∀ j, x ≠ high j / 2) :
    DifferentiableAt ℝ primitive x := by
  have hloc : ∃ a : ℝ, lamp =ᶠ[𝓝 x] fun _ => a := by
    by_cases hx1 : x ≤ 1
    · obtain ⟨j, hlo, hhi⟩ := exists_nat_pow_near_of_lt_one hx hx1
        (by norm_num : (0 : ℝ) < 1 / 8) (by norm_num : (1 / 8 : ℝ) < 1)
      change high (j + 1) < x at hlo
      change x ≤ high j at hhi
      have hhi' := lt_of_le_of_ne hhi (hU j)
      rcases lt_or_gt_of_ne (hL j) with hl | hr
      · refine ⟨0, ?_⟩
        have h4 : x < 4 * high (j + 1) := by rw [high_succ]; linarith
        filter_upwards [Ioi_mem_nhds hlo, Iio_mem_nhds h4] with t h₁ h₂
        exact lamp_off (j + 1) h₁ h₂
      · refine ⟨1, ?_⟩
        filter_upwards [Ioi_mem_nhds hr, Iio_mem_nhds hhi'] with t h₁ h₂
        exact lamp_on (le_of_lt h₁) (le_of_lt h₂)
    · refine ⟨0, ?_⟩
      filter_upwards [Ioi_mem_nhds (lt_of_not_ge hx1)] with t ht
      suffices t ∉ pulses by simp [lamp, this]
      intro hit
      obtain ⟨j, _, hhi⟩ := mem_iUnion.mp hit
      have hj : high j ≤ 1 := by simpa [high] using high_anti (Nat.zero_le j)
      exact (not_lt_of_ge (hhi.trans hj)) ht
  obtain ⟨a, ha⟩ := hloc
  exact (intervalIntegral.integral_hasDerivAt_right (lamp_integrable 0 x)
    lamp_measurable.aestronglyMeasurable.stronglyMeasurableAtFilter
    (continuousAt_const.congr_of_eventuallyEq ha)).differentiableAt

private theorem primitive_scale_diff {z w : ℝ} (h : DifferentiableAt ℝ primitive (z * w)) :
    DifferentiableAt ℝ (fun x => primitive (x * w)) z := by
  have hh : HasDerivAt (fun x : ℝ => x * w) w z := by
    simpa using (hasDerivAt_id z).mul_const w
  exact (h.hasDerivAt.comp z hh).differentiableAt

private def omitScale (k n : ℕ) : ℝ := if n = k then 0 else scale n

private def bg (k : ℕ) (z : ℝ) : ℝ :=
  (∑' n, primitive (z * omitScale k n)) - ∑' n, primitive (z * (scale n / 3))

private theorem bg_diff {z : ℝ} (k : ℕ)
    (hu : ∀ n, n ≠ k → DifferentiableAt ℝ primitive (z * scale n))
    (hl : ∀ n, DifferentiableAt ℝ primitive (z * (scale n / 3))) :
    DifferentiableAt ℝ (bg k) z := by
  have cp (n : ℕ) : 0 ≤ omitScale k n := by
    by_cases h : n = k <;> simp [omitScale, h, (scale_pos n).le]
  have cs : Summable (omitScale k) := scale_summable.of_norm_bounded fun n => by
    rw [Real.norm_eq_abs, abs_of_nonneg (cp n)]
    by_cases h : n = k <;> simp [omitScale, h, (scale_pos k).le]
  have ds : Summable (fun n => scale n / 3) := scale_summable.div_const 3
  unfold bg
  apply DifferentiableAt.sub
  · apply scaled_diff cs cp
    intro n
    by_cases h : n = k
    · simp [omitScale, h]
    · simpa only [omitScale, if_neg h] using primitive_scale_diff (hu n h)
  · apply scaled_diff ds (fun n => div_nonneg (scale_pos n).le (by norm_num))
    intro n
    exact primitive_scale_diff (hl n)

private theorem premium_split (k : ℕ) : premium = fun y => bg k y + primitive (y * scale k) := by
  funext y
  have split := (scaled_summable scale_summable (fun n => (scale_pos n).le) y).tsum_eq_add_tsum_ite k
  have em : (fun n => if n = k then 0 else primitive (y * scale n)) =
      fun n => primitive (y * omitScale k n) := by
    funext n
    by_cases h : n = k <;> simp [omitScale, h]
  change (∑' n, primitive (y * scale n)) = primitive (y * scale k) +
    ∑' n, (if n = k then 0 else primitive (y * scale n)) at split
  unfold premium bg
  rw [split, em]
  abel

set_option maxHeartbeats 90000 in
/-- At an isolated upper-endpoint coincidence the background infinite series is differentiable,
and the difference of the full one-sided slopes is the scale of the coincident term. -/
theorem premium_slopes {z : ℝ} (k m : ℕ) (he : z * scale k = high m)
    (hu : ∀ n, n ≠ k → DifferentiableAt ℝ primitive (z * scale n))
    (hl : ∀ n, DifferentiableAt ℝ primitive (z * (scale n / 3))) :
    ∃ a : ℝ, HasDerivWithinAt premium (a + scale k) (Iic z) z ∧
      HasDerivWithinAt premium a (Ici z) z := by
  have db := bg_diff k hu hl
  have ep := premium_split k
  obtain ⟨pl, pr⟩ := primitive_high m
  rw [← he] at pl pr
  have mult : HasDerivAt (fun y : ℝ => y * scale k) (scale k) z := by
    simpa using (hasDerivAt_id z).mul_const (scale k)
  have dl := pl.comp (h := fun y : ℝ => y * scale k) z (mult.hasDerivWithinAt (s := Iic z))
    (fun x hx => mul_le_mul_of_nonneg_right hx (scale_pos k).le)
  have dr := pr.comp (h := fun y : ℝ => y * scale k) z (mult.hasDerivWithinAt (s := Ici z))
    (fun x hx => mul_le_mul_of_nonneg_right hx (scale_pos k).le)
  rw [ep]
  refine ⟨deriv (bg k) z, ?_, ?_⟩
  · simpa only [one_mul, zero_mul, add_zero, Function.comp_def] using db.hasDerivAt.hasDerivWithinAt.fun_add dl
  · simpa only [one_mul, zero_mul, add_zero, Function.comp_def] using db.hasDerivAt.hasDerivWithinAt.fun_add dr

private theorem factor_unique {a b c d : ℕ}
    (h : (2 : ℕ)^a * 3^b = 2^c * 3^d) : a = c ∧ b = d := by
  have hf := congrArg Nat.factorization h
  rw [Nat.factorization_mul (pow_ne_zero a (by decide : (2 : ℕ) ≠ 0))
    (pow_ne_zero b (by decide : (3 : ℕ) ≠ 0)),
    Nat.factorization_mul (pow_ne_zero c (by decide : (2 : ℕ) ≠ 0))
    (pow_ne_zero d (by decide : (3 : ℕ) ≠ 0))] at hf
  simp only [Nat.prime_two.factorization_pow, Nat.prime_three.factorization_pow] at hf
  constructor
  · simpa [Finsupp.single_apply] using DFunLike.congr_fun hf 2
  · simpa [Finsupp.single_apply] using DFunLike.congr_fun hf 3

private theorem grid_unique {z : ℝ} {a b c d : ℕ}
    (h : z / 3^b = 1 / 2^a) (g : z / 3^d = 1 / 2^c) : a = c ∧ b = d := by
  have h' : z * 2^a = 3^b := by field_simp at h; exact h
  have g' : z * 2^c = 3^d := by field_simp at g; exact g
  have he : (2 : ℝ)^a * 3^d = 2^c * 3^b := by rw [← h', ← g']; ring
  have hh : (2 : ℕ)^a * 3^d = 2^c * 3^b := by exact_mod_cast he
  obtain ⟨e₁, e₂⟩ := factor_unique hh
  exact ⟨e₁, e₂.symm⟩

private theorem high_eq (m : ℕ) : high m = 1 / (2 : ℝ)^(3*m) := by
  rw [high, div_pow, one_pow, pow_mul]
  norm_num

private theorem scale_eq (n : ℕ) : scale n = 1 / (3 : ℝ)^(3*n) := by
  rw [scale, div_pow, one_pow, pow_mul]
  norm_num

private theorem lower_high (m : ℕ) : high m / 2 = 1 / (2 : ℝ)^(3*m+1) := by
  rw [high_eq, pow_succ, div_div]

private theorem lower_scale (n : ℕ) : scale n / 3 = 1 / (3 : ℝ)^(3*n+1) := by
  rw [scale_eq, pow_succ, div_div]

private theorem off_grid {z : ℝ} (hz : 0 < z) {a b e : ℕ}
    (he : z / 3^b = 1 / 2^a) (hne : e ≠ b) :
    DifferentiableAt ℝ primitive (z / 3^e) := by
  apply primitive_diff (by positivity)
  · intro j h
    rw [high_eq] at h
    exact hne (grid_unique h he).2
  · intro j h
    rw [lower_high] at h
    exact hne (grid_unique h he).2

/-- At every upper-to-upper clock coincidence, the actual two infinite series together have
left slope exceeding right slope by exactly the scale of the coincident triadic endpoint. -/
theorem coincidence_slopes {z : ℝ} (k m : ℕ) (he : z * scale k = high m) :
    ∃ a : ℝ, HasDerivWithinAt premium (a + scale k) (Iic z) z ∧
      HasDerivWithinAt premium a (Ici z) z := by
  have hz : 0 < z := pos_of_mul_pos_left (he ▸ high_pos m) (scale_pos k).le
  have hg : z / 3^(3*k) = 1 / 2^(3*m) := by
    simpa only [scale_eq, high_eq, mul_one_div] using he
  apply premium_slopes k m he
  · intro n hn
    rw [scale_eq, mul_one_div]
    exact off_grid hz hg (by omega)
  · intro n
    rw [lower_scale, mul_one_div]
    exact off_grid hz hg (by omega)

/-- Nondifferentiability of the actual observer's coincidence premium. -/
theorem coincidence_not_differentiable {z : ℝ} (k m : ℕ) (he : z * scale k = high m) :
    ¬ DifferentiableAt ℝ premium z := by
  intro h
  obtain ⟨a, hl, hr⟩ := coincidence_slopes k m he
  have e₁ := (uniqueDiffWithinAt_Iic z).eq_deriv _ hl h.hasDerivAt.hasDerivWithinAt
  have e₂ := (uniqueDiffWithinAt_Ici z).eq_deriv _ hr h.hasDerivAt.hasDerivWithinAt
  linarith [scale_pos k]

/-- The stock-coordinate formula with the first upper endpoint clipped at 1. -/
def stockSection (z : ℝ) : ℝ :=
  primitive 1 - primitive (z / 3) +
    ∑' n : ℕ, (primitive (z * scale (n + 1)) - primitive (z * (scale (n + 1) / 3)))

/-- Beyond the first dyadic window the cumulative lamp mass stays constant. -/
theorem primitive_flat {x : ℝ} (hx : 1 ≤ x) : primitive x = primitive 1 := by
  apply sub_eq_zero.mp
  rw [primitive, primitive, intervalIntegral.integral_interval_sub_left
    (lamp_integrable 0 x) (lamp_integrable 0 1)]
  trans ∫ _ in (1 : ℝ)..x, (0 : ℝ)
  · apply intervalIntegral.integral_congr_Ioo_of_le hx
    intro t ht
    suffices t ∉ pulses by simp [lamp, this]
    intro hit
    obtain ⟨j, _, hhi⟩ := mem_iUnion.mp hit
    have hj : high j ≤ 1 := by simpa [high] using high_anti (Nat.zero_le j)
    exact (not_lt_of_ge (hhi.trans hj)) ht.1
  · exact intervalIntegral.integral_zero

theorem premium_eq_stockSection {z : ℝ} (hz : 1 ≤ z) : premium z = stockSection z := by
  have hu := scaled_summable scale_summable (fun n => (scale_pos n).le) z
  have hl := scaled_summable (scale_summable.div_const 3)
    (fun n => div_nonneg (scale_pos n).le (by norm_num)) z
  have hs := (hu.sub hl).tsum_eq_zero_add
  trans ∑' n : ℕ, (primitive (z * scale n) - primitive (z * (scale n / 3)))
  · exact (hu.tsum_sub hl).symm
  · simpa only [stockSection, Pi.sub_apply, scale, pow_zero, mul_one, mul_one_div,
      primitive_flat hz] using hs

private theorem section_local_eq {z : ℝ} (hz : 1 < z) : premium =ᶠ[𝓝 z] stockSection := by
  filter_upwards [Ioi_mem_nhds hz] with t ht
  exact premium_eq_stockSection (le_of_lt ht)

/-- Exact one-sided derivatives for the paper's clipped stock formula. -/
theorem stockSection_coincidence_slopes {z : ℝ} (hz : 1 < z) (k m : ℕ)
    (he : z * scale k = high m) :
    ∃ a : ℝ, HasDerivWithinAt stockSection (a + scale k) (Iic z) z ∧
      HasDerivWithinAt stockSection a (Ici z) z := by
  obtain ⟨a, hl, hr⟩ := coincidence_slopes k m he
  have eq := (section_local_eq hz).symm
  exact ⟨a, hl.congr_of_eventuallyEq (eq.filter_mono nhdsWithin_le_nhds) eq.eq_of_nhds,
    hr.congr_of_eventuallyEq (eq.filter_mono nhdsWithin_le_nhds) eq.eq_of_nhds⟩

/-- The first rational example has right slope minus left slope equal to -1/729. -/
theorem rational_example :
    ∃ a : ℝ, HasDerivWithinAt stockSection (a + 1/729) (Iic (729/512)) (729/512) ∧
      HasDerivWithinAt stockSection a (Ici (729/512)) (729/512) := by
  convert stockSection_coincidence_slopes (z := 729/512) (by norm_num) 2 3
    (by norm_num [scale, high]) using 1
  norm_num [scale]

private theorem larger_corner (K : ℕ) :
    ∃ k ≥ K, ∃ m : ℕ, ∃ z ∈ Ioo (1 : ℝ) 3, z * scale k = high m := by
  induction K with
  | zero =>
    refine ⟨2, Nat.zero_le _, 3, 729/512, ?_, ?_⟩ <;> norm_num [scale, high]
  | succ K ih =>
    obtain ⟨k, hk, m, z, ⟨hz₁, hz₃⟩, he⟩ := ih
    by_cases h : z < 2
    · refine ⟨k+2, by omega, m+3, z*(729/512), ⟨by linarith, by linarith⟩, ?_⟩
      simp only [scale, high, pow_add] at he ⊢
      linear_combination he / 512
    · refine ⟨k+3, by omega, m+5, z*(19683/32768), ⟨by linarith, by linarith⟩, ?_⟩
      simp only [scale, high, pow_add] at he ⊢
      linear_combination he / 32768

private theorem coincidence_index_unique {z : ℝ} {k m n j : ℕ}
    (he : z * scale k = high m) (hf : z * scale n = high j) : k = n := by
  simp only [scale_eq, high_eq, mul_one_div] at he hf
  have hh := (grid_unique he hf).2
  omega

/-- Infinitely many points of the open stock interval have no ordinary derivative. -/
theorem infinitely_many_corners :
    Set.Infinite {z : ℝ | z ∈ Ioo (1 : ℝ) 3 ∧ ¬ DifferentiableAt ℝ premium z} := by
  classical
  intro fin
  let idx (z : ℝ) := if h : ∃ k m : ℕ, z * scale k = high m then h.choose else 0
  obtain ⟨K, hK⟩ := (fin.image idx).bddAbove
  obtain ⟨k, hk, m, z, hz, he⟩ := larger_corner (K+1)
  have hz' : z ∈ {z : ℝ | z ∈ Ioo (1 : ℝ) 3 ∧ ¬ DifferentiableAt ℝ premium z} :=
    ⟨hz, coincidence_not_differentiable k m he⟩
  have ub := hK (mem_image_of_mem idx hz')
  have ex : ∃ k m : ℕ, z * scale k = high m := ⟨k, m, he⟩
  have eq : idx z = k := by
    simp only [idx, dif_pos ex]
    obtain ⟨j, hj⟩ := ex.choose_spec
    exact coincidence_index_unique hj he
  rw [eq] at ub
  omega

/-- The clipped section in the paper has infinitely many corners inside the open stock edge. -/
theorem stockSection_infinitely_many_corners :
    Set.Infinite {z : ℝ | z ∈ Ioo (1 : ℝ) 3 ∧ ¬ DifferentiableAt ℝ stockSection z} := by
  apply infinitely_many_corners.mono
  intro z hz
  refine ⟨hz.1, ?_⟩
  intro hd
  exact hz.2 (hd.congr_of_eventuallyEq (section_local_eq hz.1.1))

#print axioms stockSection_coincidence_slopes
#print axioms rational_example
#print axioms stockSection_infinitely_many_corners
#print axioms primitive_diff
#print axioms coincidence_slopes
#print axioms coincidence_not_differentiable

end
end ObserverSectionSeries
