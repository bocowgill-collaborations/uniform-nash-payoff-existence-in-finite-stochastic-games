module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
public import Mathlib.Analysis.Calculus.LocalExtr.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Data.Fin.VecNotation

/-!
# A four-player quitting matrix has no diffuse limiting path

The players form two partner pairs. Against a lone quitter, its partner receives
four, the quitter receives zero, and each nonpartner receives minus one. Hence the
expected singleton payoff at rate vector q is qᵢ + 5q_partner − 1.
The time variable is the logarithm of inverse survival. All differential
conditions are imposed almost everywhere on the positive half-line.
-/

@[expose] public section
namespace AtomPath

open Set MeasureTheory Filter

noncomputable section

def partner : Fin 4 → Fin 4 := ![1, 0, 3, 2]

def mass (x : Fin 4 → ℝ) : ℝ := x 0 + x 1 + x 2 + x 3

def energy (v : Fin 4 → ℝ → ℝ) (t : ℝ) : ℝ := v 0 t * v 1 t + v 2 t * v 3 t

/-- Integrate an almost-everywhere lower bound on the derivative of an
absolutely continuous scalar function. -/
theorem slope_lower {f : ℝ → ℝ} {a b c : ℝ} (hab : a ≤ b)
    (hAC : AbsolutelyContinuousOnInterval f a b)
    (hder : ∀ᵐ t : ℝ, t ∈ Icc a b → c ≤ deriv f t) :
    c*(b-a) ≤ f b - f a := by
  rw [← hAC.integral_deriv_eq_sub]
  have h := intervalIntegral.integral_mono_ae_restrict hab
    (intervalIntegrable_const : IntervalIntegrable (fun _ : ℝ ↦ c) volume a b)
    hAC.intervalIntegrable_deriv ((ae_restrict_iff' measurableSet_Icc).2 hder)
  simpa [intervalIntegral.integral_const, smul_eq_mul, mul_comm] using h

/-- A bounded nonnegative, locally absolutely continuous function on an
unbounded interval with derivative at least twice its value vanishes there. -/
theorem energy_vanishes (f : ℝ → ℝ) (B : ℝ)
    (hAC : ∀ a b : ℝ, 0 < a → a ≤ b → AbsolutelyContinuousOnInterval f a b)
    (hb : ∀ t > 0, 0 ≤ f t ∧ f t ≤ B)
    (hd : ∀ᵐ t : ℝ, 0 < t → 2*f t ≤ deriv f t) : ∀ t > 0, f t = 0 := by
  have hmono {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) : f a ≤ f b := by
    have H : ∀ᵐ t : ℝ, t ∈ Icc a b → 0 ≤ deriv f t := by
      filter_upwards [hd] with t ht hmem
      have htpos := ha.trans_le hmem.1
      linarith [(hb t htpos).1, ht htpos]
    have hh := slope_lower hab (hAC a b ha hab) H
    linarith
  intro a ha
  by_contra hn
  have hfa : 0 < f a := lt_of_le_of_ne (hb a ha).1 (Ne.symm hn)
  have hB : 0 ≤ B := (hb a ha).1.trans (hb a ha).2
  let b := a + (B+1)/(2*f a)
  have hab : a ≤ b := le_add_of_nonneg_right (div_nonneg (by linarith) (by linarith))
  have H : ∀ᵐ t : ℝ, t ∈ Icc a b → 2*f a ≤ deriv f t := by
    filter_upwards [hd] with t ht hmem
    exact (mul_le_mul_of_nonneg_left (hmono ha hmem.1) (by norm_num)).trans (ht (ha.trans_le hmem.1))
  have hh := slope_lower hab (hAC a b ha hab) H
  have hlen : 2*f a*(b-a) = B+1 := by dsimp [b]; field_simp; ring
  rw [hlen] at hh
  linarith [(hb b (ha.trans_le hab)).2]

/-- A prospective locally absolutely continuous path, in logarithmic time.
The value sums to two because each singleton payoff column sums to two. -/
structure Path where
  v : Fin 4 → ℝ → ℝ
  q : Fin 4 → ℝ → ℝ
  ac : ∀ i a b, 0 < a → a ≤ b → AbsolutelyContinuousOnInterval (v i) a b
  nonneg : ∀ i t, 0 < t → 0 ≤ v i t
  value_sum : ∀ t, 0 < t → mass (fun i ↦ v i t) = 2
  regular : ∀ᵐ t : ℝ, 0 < t →
    mass (fun i ↦ q i t) = 1 ∧ ∀ i, 0 ≤ q i t ∧ q i t * v i t = 0 ∧
      HasDerivAt (v i) (v i t - (q i t + 5*q (partner i) t - 1)) t

private theorem coord_bound (p : Path) {t : ℝ} (ht : 0 < t) :
    p.v 0 t ≤ 2 ∧ p.v 1 t ≤ 2 ∧ p.v 2 t ≤ 2 ∧ p.v 3 t ≤ 2 := by
  have h := p.value_sum t ht
  simp only [mass] at h
  have h₀ := p.nonneg 0 t ht
  have h₁ := p.nonneg 1 t ht
  have h₂ := p.nonneg 2 t ht
  have h₃ := p.nonneg 3 t ht
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- The derivative of the sum of the partner products is at least twice that
sum. This remains valid on changes of support and on simultaneous zeros. -/
theorem energy_deriv (p : Path) : ∀ᵐ t : ℝ, 0 < t →
    2 * energy p.v t ≤ deriv (energy p.v) t := by
  filter_upwards [p.regular] with t h ht
  obtain ⟨hq, h⟩ := h ht
  have hsum := p.value_sum t ht
  simp only [mass] at hq hsum
  obtain ⟨b₀,b₁,b₂,b₃⟩ := coord_bound p ht
  have he := ((h 0).2.2.mul (h 1).2.2).add ((h 2).2.2.mul (h 3).2.2)
  have hder : deriv (energy p.v) t = _ := he.deriv
  rw [hder]
  change 2 * (p.v 0 t * p.v 1 t + p.v 2 t * p.v 3 t) ≤
    (p.v 0 t - (p.q 0 t + 5*p.q 1 t - 1))*p.v 1 t +
      p.v 0 t*(p.v 1 t - (p.q 1 t + 5*p.q 0 t - 1)) +
    ((p.v 2 t - (p.q 2 t + 5*p.q 3 t - 1))*p.v 3 t +
      p.v 2 t*(p.v 3 t - (p.q 3 t + 5*p.q 2 t - 1)))
  nlinarith only [hq,hsum,(h 0).2.1,(h 1).2.1,(h 2).2.1,(h 3).2.1,
    mul_nonneg (h 0).1 (sub_nonneg.mpr b₁), mul_nonneg (h 1).1 (sub_nonneg.mpr b₀),
    mul_nonneg (h 2).1 (sub_nonneg.mpr b₃), mul_nonneg (h 3).1 (sub_nonneg.mpr b₂)]

theorem energy_zero (p : Path) : ∀ t > 0, energy p.v t = 0 := by
  apply energy_vanishes _ 8 _ _ (energy_deriv p)
  · intro a b ha hab
    exact ((p.ac 0 a b ha hab).fun_mul (p.ac 1 a b ha hab)).add
      ((p.ac 2 a b ha hab).fun_mul (p.ac 3 a b ha hab))
  · intro t ht
    obtain ⟨b₀,b₁,b₂,b₃⟩ := coord_bound p ht
    have lo (i : Fin 4) := p.nonneg i t ht
    dsimp [energy]
    exact ⟨add_nonneg (mul_nonneg (lo 0) (lo 1)) (mul_nonneg (lo 2) (lo 3)), by
      nlinarith only [mul_le_mul b₀ b₁ (lo 1) (by norm_num : (0:ℝ) ≤ 2),
        mul_le_mul b₂ b₃ (lo 3) (by norm_num : (0:ℝ) ≤ 2)]⟩


/-- With one zero in each partner pair, no simplex vector can satisfy both
complementarity at positive coordinates and zero tangency at zero coordinates. -/
theorem no_boundary_rates (x q : Fin 4 → ℝ) (hx : mass x = 2) (hq : mass q = 1)
    (h₀₁ : x 0 = 0 ∨ x 1 = 0) (h₂₃ : x 2 = 0 ∨ x 3 = 0)
    (hoff : ∀ i, x i ≠ 0 → q i = 0) (hon : ∀ i, x i = 0 → q i + 5*q (partner i) = 1) :
    False := by
  have on₀ : x 0 = 0 → q 0 + 5*q 1 = 1 := hon 0
  have on₁ : x 1 = 0 → q 1 + 5*q 0 = 1 := hon 1
  have on₂ : x 2 = 0 → q 2 + 5*q 3 = 1 := hon 2
  have on₃ : x 3 = 0 → q 3 + 5*q 2 = 1 := hon 3
  have off₀ := hoff 0
  have off₁ := hoff 1
  have off₂ := hoff 2
  have off₃ := hoff 3
  simp only [mass] at hx hq
  by_cases h₀ : x 0 = 0 <;> by_cases h₁ : x 1 = 0 <;>
    by_cases h₂ : x 2 = 0 <;> by_cases h₃ : x 3 = 0 <;> simp_all <;> linarith

/-- The deterministic limiting-path problem for the four-player singleton matrix
is infeasible, allowing a.e. derivatives and arbitrary measurable switching of support. -/
theorem no_path (p : Path) : False := by
  have hbad : ∀ᵐ t : ℝ, t ∉ Ioi (0:ℝ) := by
    filter_upwards [p.regular] with t h ht
    have ht' : 0 < t := ht
    obtain ⟨hq,hqv⟩ := h ht'
    have hprod := energy_zero p t ht'
    simp only [energy] at hprod
    have hlo (i : Fin 4) := p.nonneg i t ht'
    have h₀₁ : p.v 0 t * p.v 1 t = 0 := by
      linarith only [hprod, mul_nonneg (hlo 0) (hlo 1), mul_nonneg (hlo 2) (hlo 3)]
    have h₂₃ : p.v 2 t * p.v 3 t = 0 := by linarith only [hprod,h₀₁]
    apply no_boundary_rates (fun i ↦ p.v i t) (fun i ↦ p.q i t) (p.value_sum t ht') hq
      (mul_eq_zero.mp h₀₁) (mul_eq_zero.mp h₂₃)
    · intro i hn
      exact (mul_eq_zero.mp (hqv i).2.1).resolve_right hn
    · intro i hz
      have hmin : IsLocalMin (p.v i) t := by
        filter_upwards [Ioi_mem_nhds ht'] with s hs
        exact hz.le.trans (p.nonneg i s hs)
      have he := hmin.hasDerivAt_eq_zero (hqv i).2.2
      linarith
  have hz := measure_eq_zero_iff_ae_notMem.mpr hbad
  simp at hz

#print axioms energy_deriv
#print axioms energy_vanishes
#print axioms energy_zero
#print axioms no_boundary_rates
#print axioms no_path

end
end AtomPath
