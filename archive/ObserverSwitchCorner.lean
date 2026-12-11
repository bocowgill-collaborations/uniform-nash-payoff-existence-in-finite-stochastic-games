module

public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Tactic.Linarith
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Tactic.NormNum

/-!
# A discounted observer at a clock coincidence

A rightward displacement of a lower endpoint through an upward unit jump changes
the slope of the discounted mass by `-Real.exp (-T)` at the crossing time `T`.
A series of background terms is differentiable there if its secant slopes admit a
common summable bound. Integer grids with periods `Real.log 2` and `Real.log 3`
have at most one coincidence at each displacement.
-/

public section

namespace ObserverSwitchCorner

open Set MeasureTheory
open Filter Topology

/-- Discounted mass above the fixed switch `T` and the moving lower endpoint `T + h`. -/
noncomputable def mass (T h : ℝ) : ℝ :=
  ∫ t in Ioi T ∩ Ioi (T + h), Real.exp (-t)

/-- Integrating the overlap gives the exponential of the negative later endpoint. -/
theorem mass_eq (T h : ℝ) : mass T h = Real.exp (-(max T (T + h))) := by
  rw [mass, Ioi_inter_Ioi, integral_exp_neg_Ioi]

/-- Moving the lower endpoint from the left has zero marginal effect at the crossing. -/
theorem mass_left (T : ℝ) : HasDerivWithinAt (mass T) 0 (Iic 0) 0 := by
  apply (hasDerivAt_const (0 : ℝ) (Real.exp (-T))).hasDerivWithinAt.congr_of_mem _ self_mem_Iic
  intro h hh
  rw [mass_eq, max_eq_left (add_le_of_nonpos_right hh)]

/-- Moving the lower endpoint to the right loses discounted mass at rate `exp (-T)`. -/
theorem mass_right (T : ℝ) : HasDerivWithinAt (mass T) (-Real.exp (-T)) (Ici 0) 0 := by
  have hd : HasDerivAt (fun h : ℝ ↦ Real.exp (-(T + h))) (-Real.exp (-T)) 0 := by
    simpa using (((hasDerivAt_id (0 : ℝ)).const_add T).neg.exp)
  apply hd.hasDerivWithinAt.congr_of_mem _ self_mem_Ici
  intro h hh
  rw [mass_eq, max_eq_right (le_add_of_nonneg_right hh)]

/-- The left and right slopes with a differentiable background differ by the crossing density. -/
theorem slopes {b : ℝ → ℝ} {a : ℝ} (hb : HasDerivAt b a 0) (T : ℝ) :
    HasDerivWithinAt (fun h ↦ b h + mass T h) a (Iic 0) 0 ∧
    HasDerivWithinAt (fun h ↦ b h + mass T h) (a - Real.exp (-T)) (Ici 0) 0 :=
  ⟨by simpa using hb.hasDerivWithinAt.fun_add (mass_left T),
   by simpa [sub_eq_add_neg] using hb.hasDerivWithinAt.fun_add (mass_right T)⟩

/-- The crossing prevents differentiability after adding any differentiable background. -/
theorem not_differentiable {b : ℝ → ℝ} (hb : DifferentiableAt ℝ b 0) (T : ℝ) :
    ¬ DifferentiableAt ℝ (fun h ↦ b h + mass T h) 0 := by
  intro h
  obtain ⟨hl, hr⟩ := slopes hb.hasDerivAt T
  have e₁ := (uniqueDiffWithinAt_Iic (0 : ℝ)).eq_deriv _ hl h.hasDerivAt.hasDerivWithinAt
  have e₂ := (uniqueDiffWithinAt_Ici (0 : ℝ)).eq_deriv _ hr h.hasDerivAt.hasDerivWithinAt
  linarith [Real.exp_pos (-T)]

/-- Differentiate a series at a single displacement by a summable bound on its secant slopes.
The terms only need to have derivatives at that displacement. -/
theorem hasDerivAt_series {ι : Type*} {f : ι → ℝ → ℝ} {a w : ι → ℝ} {x : ℝ}
    (hf : ∀ h, Summable (fun i ↦ f i h)) (hw : Summable w)
    (hd : ∀ i, HasDerivAt (f i) (a i) x)
    (hbound : ∀ᶠ h in 𝓝[≠] x, ∀ i, ‖slope (f i) x h‖ ≤ w i) :
    HasDerivAt (fun h ↦ ∑' i, f i h) (∑' i, a i) x := by
  apply hasDerivAt_iff_tendsto_slope.mpr
  have ht := tendsto_tsum_of_dominated_convergence hw (fun i ↦ (hd i).tendsto_slope) hbound
  refine ht.congr fun h ↦ ?_
  simp only [slope_fun_def_field, tsum_div_const, (hf h).tsum_sub (hf x)]

/-- A nonzero integer multiple of one clock period cannot be an integer multiple of the other. -/
theorem log_periods_independent {i j : ℤ} (h : (i : ℝ) * Real.log 2 = j * Real.log 3) :
    i = 0 ∧ j = 0 := by
  have h₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have h₃ : 0 < Real.log 3 := Real.log_pos (by norm_num)
  have hlogs : Real.log ((2 : ℝ) ^ i.natAbs) = Real.log ((3 : ℝ) ^ j.natAbs) := by
    simpa only [Real.log_pow, Nat.cast_natAbs, Int.cast_abs, abs_mul,
      abs_of_pos h₂, abs_of_pos h₃] using congrArg abs h
  have hpows : (2 : ℝ) ^ i.natAbs = 3 ^ j.natAbs :=
    Real.log_injOn_pos (pow_pos (by norm_num : 0 < (2 : ℝ)) _)
      (pow_pos (by norm_num : 0 < (3 : ℝ)) _) hlogs
  have hnat : (2 : ℕ) ^ i.natAbs = 3 ^ j.natAbs := by exact_mod_cast hpows
  have hi : i.natAbs = 0 := by
    by_contra hi
    have hdiv : 2 ∣ (3 : ℕ) := Nat.prime_two.dvd_of_dvd_pow (hnat ▸ dvd_pow_self 2 hi)
    exact (by decide : ¬2 ∣ (3 : ℕ)) hdiv
  have hiz : i = 0 := Int.natAbs_eq_zero.mp hi
  refine ⟨hiz, ?_⟩
  rw [hiz, Int.cast_zero, zero_mul] at h
  exact_mod_cast (mul_eq_zero.mp h.symm).resolve_right h₃.ne'

/-- Every displacement producing a coincidence of the two clock grids identifies a unique pair. -/
theorem unique_coincidence {i j k l : ℤ}
    (h : (i : ℝ) * Real.log 2 - j * Real.log 3 = k * Real.log 2 - l * Real.log 3) :
    i = k ∧ j = l := by
  have he : ((i - k : ℤ) : ℝ) * Real.log 2 = ((j - l : ℤ) : ℝ) * Real.log 3 := by
    rw [Int.cast_sub, Int.cast_sub, sub_mul, sub_mul]
    linarith
  obtain ⟨h₁, h₂⟩ := log_periods_independent he
  exact ⟨sub_eq_zero.mp h₁, sub_eq_zero.mp h₂⟩

#print axioms unique_coincidence
#print axioms hasDerivAt_series
#print axioms mass_eq
#print axioms slopes
#print axioms not_differentiable

end ObserverSwitchCorner

