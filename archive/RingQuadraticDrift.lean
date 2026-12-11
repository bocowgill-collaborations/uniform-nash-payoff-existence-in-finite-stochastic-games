module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-! # A strict quadratic drift obstruction in the four-coordinate quitting ring -/

public section

namespace RingQuadraticDrift

open MeasureTheory Set

abbrev V := Fin 4 → ℝ

def total (y : V) : ℝ := y 0 + y 1 + y 2 + y 3

def alternating (y : V) : ℝ := y 0 - y 1 + y 2 - y 3

def dot (y z : V) : ℝ := y 0 * z 0 + y 1 * z 1 + y 2 * z 2 + y 3 * z 3

def energy (y : V) : ℝ := 5 * (total y - 1)^2 + 2 * (alternating y)^2 - 5 * dot y y

/-- The derivative of the energy at stock `y` in direction `z`. -/
def drift (y z : V) : ℝ := 10 * (total y - 1) * total z +
    4 * alternating y * alternating z - 10 * dot y z

/-- The integer columns obtained on multiplying the reduced ring matrix by four. -/
def column (j : Fin 4) : V :=
  ![![0, -1, 3, -1], ![-1, 0, -1, 3], ![3, -1, 0, -1], ![-1, 3, -1, 0]] j

/-- The off-face terms reduce to three nonnegative terms on every active face. -/
theorem face_identity (y : V) (j : Fin 4) (hz : y j = 0) :
    drift y (y - column j) =
      4 * (total y - 5/4)^2 + 15/4 +
        4 * y (j + 2) * (y (j + 1) + y (j + 3)) + 20 * y (j + 1) * y (j + 3) := by
  fin_cases j
  · change y 0 = 0 at hz
    change drift y ![y 0 - 0, y 1 - (-1), y 2 - 3, y 3 - (-1)] =
      4 * (total y - 5/4)^2 + 15/4 +
        4 * y 2 * (y 1 + y 3) + 20 * y 1 * y 3
    simp [drift, dot, total, alternating, Matrix.cons_val, hz]
    ring
  · change y 1 = 0 at hz
    change drift y ![y 0 - (-1), y 1 - 0, y 2 - (-1), y 3 - 3] =
      4 * (total y - 5/4)^2 + 15/4 +
        4 * y 3 * (y 2 + y 0) + 20 * y 2 * y 0
    simp [drift, dot, total, alternating, Matrix.cons_val, hz]
    ring
  · change y 2 = 0 at hz
    change drift y ![y 0 - 3, y 1 - (-1), y 2 - 0, y 3 - (-1)] =
      4 * (total y - 5/4)^2 + 15/4 +
        4 * y 0 * (y 3 + y 1) + 20 * y 3 * y 1
    simp [drift, dot, total, alternating, Matrix.cons_val, hz]
    ring
  · change y 3 = 0 at hz
    change drift y ![y 0 - (-1), y 1 - 3, y 2 - (-1), y 3 - 0] =
      4 * (total y - 5/4)^2 + 15/4 +
        4 * y 1 * (y 0 + y 2) + 20 * y 0 * y 2
    simp [drift, dot, total, alternating, Matrix.cons_val, hz]
    ring

#print axioms face_identity

/-- Coordinate form of the expected integer column under a mixed rate. -/
def mixedColumn (q : V) (i : Fin 4) : ℝ := dot q (fun j ↦ column j i)

private theorem mixed_drift (y q : V) (mass : total q = 1) :
    drift y (y - mixedColumn q) = dot q (fun j ↦ drift y (y - column j)) := by
  have last : q 3 = 1 - q 0 - q 1 - q 2 := by unfold total at mass; linarith
  simp only [drift, dot, total, alternating, Pi.sub_apply, mixedColumn, last]
  ring

/-- Every mixed admissible direction on the nonnegative orthant has drift at least 15/4. -/
theorem mixed_drift_lower (y q : V) (hy : ∀ i, 0 ≤ y i) (hq : ∀ i, 0 ≤ q i)
    (mass : total q = 1) (comp : ∀ i, q i * y i = 0) :
    15/4 ≤ drift y (y - mixedColumn q) := by
  have h (i : Fin 4) : q i * (15/4) ≤ q i * drift y (y - column i) := by
    rcases mul_eq_zero.mp (comp i) with hzero | hface
    · simp [hzero]
    · apply mul_le_mul_of_nonneg_left _ (hq i)
      rw [face_identity y i hface]
      linarith [sq_nonneg (total y - 5/4),
        mul_nonneg (hy (i+2)) (add_nonneg (hy (i+1)) (hy (i+3))),
        mul_nonneg (hy (i+1)) (hy (i+3))]
  rw [mixed_drift y q mass]
  unfold dot
  unfold total at mass
  linarith [h 0, h 1, h 2, h 3]

#print axioms mixed_drift_lower

private theorem energy_ac {y : ℝ → V} {T : ℝ}
    (ac : ∀ i, AbsolutelyContinuousOnInterval (fun t ↦ y t i) 0 T) :
    AbsolutelyContinuousOnInterval (fun t ↦ energy (y t)) 0 T := by
  have constAC (c : ℝ) : AbsolutelyContinuousOnInterval (fun _ : ℝ ↦ c) 0 T :=
    (LipschitzWith.const c).lipschitzOnWith.absolutelyContinuousOnInterval
  have hs : AbsolutelyContinuousOnInterval (fun u ↦ total (y u) - 1) 0 T :=
    ((((ac 0).add (ac 1)).add (ac 2)).add (ac 3)).sub (constAC 1)
  have hp : AbsolutelyContinuousOnInterval (fun u ↦ alternating (y u)) 0 T :=
    (((ac 0).sub (ac 1)).add (ac 2)).sub (ac 3)
  have hdot : AbsolutelyContinuousOnInterval (fun u ↦ dot (y u) (y u)) 0 T :=
    ((((ac 0).mul (ac 0)).add ((ac 1).mul (ac 1))).add ((ac 2).mul (ac 2))).add
      ((ac 3).mul (ac 3))
  simpa only [energy, pow_two] using
    (((hs.fun_mul hs).const_mul 5).fun_add ((hp.fun_mul hp).const_mul 2)).fun_sub (hdot.const_mul 5)

/-- Along a path with the indicated coordinate derivatives the differential is the displayed drift. -/
theorem energy_hasDerivAt {y : ℝ → V} {t : ℝ} {z : V}
    (h : ∀ i, HasDerivAt (fun u ↦ y u i) (z i) t) :
    HasDerivAt (fun u ↦ energy (y u)) (drift (y t) z) t := by
  have hs : HasDerivAt (fun u ↦ total (y u) - 1) (total z) t :=
    ((((h 0).add (h 1)).add (h 2)).add (h 3)).sub_const 1
  have hp : HasDerivAt (fun u ↦ alternating (y u)) (alternating z) t :=
    (((h 0).sub (h 1)).add (h 2)).sub (h 3)
  have normPart := ((((h 0).mul (h 0)).add ((h 1).mul (h 1))).add
    ((h 2).mul (h 2))).add ((h 3).mul (h 3))
  apply ((((hs.pow 2).const_mul 5).add ((hp.pow 2).const_mul 2)).sub
    (normPart.const_mul 5)).congr_deriv
  simp [drift, dot]
  ring

#print axioms energy_hasDerivAt

/-- The path equation, simplex restriction, and complementarity at a physical time. -/
def AdmissibleAt (y q : ℝ → V) (t : ℝ) : Prop :=
  (∀ i, 0 ≤ y t i) ∧ (∀ i, 0 ≤ q t i) ∧ total (q t) = 1 ∧
  (∀ i, q t i * y t i = 0) ∧
  ∀ i, HasDerivAt (fun u ↦ y u i) ((y t - mixedColumn (q t)) i) t

/-- The energy grows on any finite nonnegative interval under the a.e. differential inclusion. -/
theorem energy_growth (y q : ℝ → V) {T : ℝ} (hT : 0 ≤ T)
    (ac : ∀ i, AbsolutelyContinuousOnInterval (fun t ↦ y t i) 0 T)
    (ode : ∀ᵐ t ∂volume.restrict (Icc 0 T), AdmissibleAt y q t) :
    T * (15/4) ≤ energy (y T) - energy (y 0) := by
  have hAC := energy_ac ac
  have aeBound : (fun _ : ℝ ↦ (15/4 : ℝ)) ≤ᵐ[volume.restrict (Icc 0 T)]
      deriv (fun t ↦ energy (y t)) := by
    filter_upwards [ode] with t ht
    obtain ⟨hy, hq, hm, hc, hv⟩ := ht
    rw [(energy_hasDerivAt hv).deriv]
    exact mixed_drift_lower (y t) (q t) hy hq hm hc
  calc
    T * (15/4) = ∫ _ in (0 : ℝ)..T, (15/4 : ℝ) := by simp [mul_div_assoc]
    _ ≤ _ := intervalIntegral.integral_mono_ae_restrict hT intervalIntegrable_const
      hAC.intervalIntegrable_deriv aeBound
    _ = _ := hAC.integral_deriv_eq_sub

#print axioms energy_growth

private theorem energy_upper (y : V) {K : ℝ} (hy : ∀ i, |y i| ≤ K) :
    energy y ≤ 7 * (4 * K + 1)^2 := by
  have h₀ := abs_le.mp (hy 0)
  have h₁ := abs_le.mp (hy 1)
  have h₂ := abs_le.mp (hy 2)
  have h₃ := abs_le.mp (hy 3)
  have hs : (total y - 1)^2 ≤ (4 * K + 1)^2 :=
    sq_le_sq' (by unfold total; linarith) (by unfold total; linarith)
  have hp : (alternating y)^2 ≤ (4 * K + 1)^2 :=
    sq_le_sq' (by unfold alternating; linarith) (by unfold alternating; linarith)
  unfold energy dot
  nlinarith [sq_nonneg (y 0), sq_nonneg (y 1), sq_nonneg (y 2), sq_nonneg (y 3)]

/-- The scaled ring has no bounded, locally absolutely continuous path satisfying the inclusion
almost everywhere. Rates can mix measurably and may vary at every date. -/
theorem no_bounded_path (y q : ℝ → V)
    (ac : ∀ T : ℝ, 0 ≤ T → ∀ i, AbsolutelyContinuousOnInterval (fun t ↦ y t i) 0 T)
    (ode : ∀ T : ℝ, 0 ≤ T → ∀ᵐ t ∂volume.restrict (Icc 0 T), AdmissibleAt y q t) :
    ¬ ∃ K : ℝ, ∀ t : ℝ, 0 ≤ t → ∀ i, |y t i| ≤ K := by
  rintro ⟨K, hb⟩
  let T := |energy (y 0)| + 7 * (4 * K + 1)^2 + 1
  have hT : 0 ≤ T := by dsimp [T]; positivity
  have growth := energy_growth y q hT (ac T hT) (ode T hT)
  have upper := energy_upper (y T) (hb T hT)
  dsimp [T] at growth
  change energy (y (|energy (y 0)| + 7 * (4 * K + 1)^2 + 1)) ≤ _ at upper
  nlinarith [neg_le_abs (energy (y 0)), abs_nonneg (energy (y 0)), sq_nonneg (4 * K + 1)]

#print axioms no_bounded_path





end RingQuadraticDrift

