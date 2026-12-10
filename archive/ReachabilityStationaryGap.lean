import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Sharp stationary-regret arithmetic for the Flesch–Thuijsman–Vrieze example

All comparisons below use the unscaled quitting rewards. `endpoint_gap` excludes
three necessary deviation inequalities even at a proposed regret of 1/6, after
cyclically rotating the largest hazard into the first coordinate. The reachability
lottery divides every payoff and deviation by four. The stopping-date response
formula and the interpretation of the cyclic cases are in the accompanying paper.
-/

namespace ReachabilityStationaryGap

open Filter
open scoped Topology

noncomputable section

def rival (y z : ℝ) : ℝ := y + z - y*z

def hazard (x y z : ℝ) : ℝ := x + (1-x) * rival y z

def difference (y z : ℝ) : ℝ := z*(2+z) - y*(1+z^2)

/-- Rival hazard times the wait-forever payoff minus the immediate quit payoff. -/
theorem difference_identity (y z : ℝ) :
    difference y z = z*(3-2*y) - rival y z*(1-z) := by
  unfold difference rival
  ring

private theorem raw_wait {x y z : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hy' : y ≤ 1) (hz' : z ≤ 1)
    (hs : 6*x*difference y z ≤ hazard x y z * rival y z) :
    6*x*(2*z-y) ≤ (x+y+z)*(y+z) := by
  have hu : 0 ≤ rival y z := by
    unfold rival
    nlinarith [mul_nonneg hy (sub_nonneg.mpr hz')]
  have hu' : rival y z ≤ y+z := by
    unfold rival
    nlinarith [mul_nonneg hy hz]
  have hh : hazard x y z ≤ x+y+z := by
    unfold hazard
    nlinarith [mul_nonneg hx hu]
  have hd : 2*z-y ≤ difference y z := by
    unfold difference
    nlinarith [mul_nonneg (sq_nonneg z) (sub_nonneg.mpr hy')]
  exact le_trans (mul_le_mul_of_nonneg_left hd (by positivity)) (le_trans hs
    (mul_le_mul hh hu' hu (by positivity)))

private theorem equal_positive {t : ℝ} (ht : 0 < t) (ht' : t ≤ 1) :
    (3-3*t+t^2)*(2-t) < 6*(1+t-t^2) := by
  have hsmall : 3-3*t+t^2 < 3 := by
    nlinarith [mul_pos ht (show 0 < 3-t by linarith)]
  have hden : (3-3*t+t^2)*(2-t) < 6 := by
    have := mul_lt_mul_of_pos_right hsmall (show 0 < 2-t by linarith)
    linarith
  nlinarith [mul_nonneg ht.le (sub_nonneg.mpr ht')]

private theorem sorted_equal {a b c z : ℝ}
    (hb : 0 ≤ b) (hc : 0 ≤ c) (hz : 0 ≤ z)
    (hsum : a+b+c=1) (hab : b ≤ a) (hac : c ≤ a) (hza : z*a ≤ c)
    (h₁ : 6*a*(2*c-b) ≤ b+c) (h₂ : 6*b*(2*a-c) ≤ a+c)
    (h₃ : 6*(1-z)*(a-3*b) ≤ 1) : a=b ∧ b=c := by
  have ha₃ : 1/3 ≤ a := by linarith
  have hb₃ : b ≤ 1/3 := by
    by_contra! hn
    nlinarith only [h₂, mul_nonneg hb (sub_nonneg.mpr hac),
      mul_pos (show 0 < 3*b-1 by linarith) (show 0 < a+c by linarith)]
  have hcb : c ≤ b := by
    by_contra! hn
    nlinarith only [h₁, hn, mul_nonneg (show 0 ≤ 6*a-2 by linarith)
      (show 0 ≤ 2*c-b by linarith)]
  have hbhigh : 1/10 < b := by
    by_contra! hn
    have ha₈ : 4/5 ≤ a := by linarith
    have hz₈ : z ≤ 1/8 := by
      nlinarith only [hza, hcb, hn, mul_nonneg hz (sub_nonneg.mpr ha₈)]
    nlinarith only [h₃, hz₈, mul_nonneg (show 0 ≤ 1-z by linarith)
      (show 0 ≤ a-3*b-1/2 by linarith)]
  have hbEq : b=1/3 := by
    by_contra! hne
    have hblo : b < 1/3 := lt_of_le_of_ne hb₃ hne
    have hprod := mul_pos (show 0 < b-1/10 by linarith) (show 0 < 1/3-b by linarith)
    nlinarith only [h₂, hsum, congrArg (fun k : ℝ ↦ k*b) hsum,
      mul_nonneg hb (sub_nonneg.mpr hcb), hprod]
  rw [hbEq] at h₂ ⊢
  constructor <;> linarith

/-- Division-free impossibility for the two waiting and one quitting comparisons.
    Cyclic symmetry allows a largest (positive) quitting probability in position 1. -/
theorem endpoint_gap {x y z : ℝ} (hx : 0 < x) (hx' : x ≤ 1) (hy : 0 ≤ y)
    (hz : 0 ≤ z) (hyx : y ≤ x) (hzx : z ≤ x) :
    ¬ (6*x*difference y z ≤ hazard x y z * rival y z ∧
       6*y*difference z x ≤ hazard y z x * rival z x ∧
       6*(1-z)*(-difference x y) ≤ hazard z x y) := by
  rintro ⟨h₁,h₂,h₃⟩
  let s := x+y+z
  have hs : 0 < s := by dsimp [s]; linarith
  have hy' : y ≤ 1 := hyx.trans hx'
  have hz' : z ≤ 1 := hzx.trans hx'
  have hraw₁ := raw_wait hx.le hy hz hy' hz' h₁
  have hraw₂ := raw_wait hy hz hx.le hz' hx' h₂
  have hraw₃ : 6*(1-z)*(x-3*y) ≤ s := by
    have hdiff : x-3*y ≤ -difference x y := by
      unfold difference
      nlinarith [mul_nonneg hx.le (sq_nonneg y), mul_nonneg hy (sub_nonneg.mpr hy')]
    have hu : 0 ≤ rival x y := by
      unfold rival
      nlinarith [mul_nonneg hx.le (sub_nonneg.mpr hy')]
    have hlim : hazard z x y ≤ s := by
      dsimp [hazard, s]
      unfold rival at *
      nlinarith only [mul_nonneg hz hu, mul_nonneg hx.le hy]
    exact (mul_le_mul_of_nonneg_left hdiff (by positivity)).trans (h₃.trans hlim)
  have hnorm : x/s=y/s ∧ y/s=z/s := by
    apply sorted_equal (div_nonneg hy hs.le)
      (div_nonneg hz hs.le) hz
    · field_simp [hs.ne']; dsimp [s]
    · exact div_le_div_of_nonneg_right hyx hs.le
    · exact div_le_div_of_nonneg_right hzx hs.le
    · field_simp [hs.ne']
      nlinarith only [mul_nonneg hz (sub_nonneg.mpr hx')]
    · field_simp [hs.ne']
      dsimp [s]
      nlinarith only [hraw₁]
    · field_simp [hs.ne']
      dsimp [s]
      nlinarith only [hraw₂]
    · field_simp [hs.ne']
      dsimp [s]
      nlinarith only [hraw₃]
  have hxy : x=y := (div_left_inj' hs.ne').mp hnorm.1
  have hyz : y=z := (div_left_inj' hs.ne').mp hnorm.2
  subst y
  subst z
  have hstrict := mul_lt_mul_of_pos_left (equal_positive hx hx') (sq_pos_of_pos hx)
  unfold difference hazard rival at h₁
  nlinarith only [hstrict, h₁]

def equalReachRegret (t : ℝ) : ℝ :=
  (1+t-t^2) / ((3-3*t+t^2)*(2-t)) / 4

/-- The exact symmetric-profile regret has a continuous extension with value 1/24.
    At zero itself the actual all-wait profile has regret 1/4. -/
theorem equal_limit : Tendsto equalReachRegret (𝓝 0) (𝓝 (1/24)) := by
  have hc : ContinuousAt equalReachRegret 0 := by
    unfold equalReachRegret
    fun_prop (disch := norm_num)
  convert hc.tendsto using 1
  norm_num [equalReachRegret]

theorem equal_strict {t : ℝ} (ht : 0 < t) (ht' : t ≤ 1) :
    1/24 < equalReachRegret t := by
  have hden : 0 < (3-3*t+t^2)*(2-t) :=
    mul_pos (by nlinarith [sq_nonneg (t-1)]) (by linarith)
  unfold equalReachRegret
  apply (lt_div_iff₀ (show 0 < (4:ℝ) by norm_num)).mpr
  apply (lt_div_iff₀ hden).mpr
  linarith only [equal_positive ht ht']

#print axioms difference_identity
#print axioms endpoint_gap
#print axioms equal_strict
#print axioms equal_limit

end
end ReachabilityStationaryGap

