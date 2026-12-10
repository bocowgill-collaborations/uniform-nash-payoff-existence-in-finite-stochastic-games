import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The one-step correction for an absorbing-game barrier

A finite law splits into live and absorbing mass. On the live outcomes a Bellman
inequality propagates the same function of the vector of payoff ceilings. A scaled
quadratic term pays for the mean-square Taylor error. These results are the finite
inequalities in the accompanying paper argument.
-/

namespace AbsorbingBarrierCorrection

open scoped BigOperators
noncomputable section

variable {k n : ℕ}

def moment (p f : Fin k → ℝ) := ∑ j, p j * f j

theorem moment_const (p : Fin k → ℝ) (c : ℝ) :
    moment p (fun _ ↦ c) = (∑ j, p j) * c := by
  simp [moment, Finset.sum_mul]

theorem moment_add (p f g : Fin k → ℝ) :
    moment p (fun j ↦ f j + g j) = moment p f + moment p g := by
  simp [moment, mul_add, Finset.sum_add_distrib]

theorem moment_sub (p f g : Fin k → ℝ) :
    moment p (fun j ↦ f j - g j) = moment p f - moment p g := by
  simp [moment, mul_sub, Finset.sum_sub_distrib]

theorem moment_scale (p f : Fin k → ℝ) (a : ℝ) :
    moment p (fun j ↦ a * f j) = a * moment p f := by
  simp [moment, Finset.mul_sum, mul_left_comm]

theorem moment_sum (p : Fin k → ℝ) (f : Fin n → Fin k → ℝ) :
    moment p (fun j ↦ ∑ i, f i j) = ∑ i, moment p (f i) := by
  simp only [moment, Finset.mul_sum]
  exact Finset.sum_comm

/-- The same finite indexing set may be used for both subprobabilities by padding with zeros. -/
structure Law (k : ℕ) where
  live : Fin k → ℝ
  absorbing : Fin k → ℝ
  live_nonneg : ∀ j, 0 ≤ live j
  absorbing_nonneg : ∀ j, 0 ≤ absorbing j
  total : (∑ j, live j) + (∑ j, absorbing j) = 1

def Law.all (p : Law k) (j : Fin k) := p.live j + p.absorbing j

theorem Law.all_total (p : Law k) : (∑ j, p.all j) = 1 := by
  simpa [Law.all, Finset.sum_add_distrib] using p.total

theorem Law.split (p : Law k) (f : Fin k → ℝ) :
    moment p.all f = moment p.live f + moment p.absorbing f := by
  simp [moment, Law.all, add_mul, Finset.sum_add_distrib]

abbrev Ceiling (n : ℕ) := Fin n → ℝ

def slack (p : Law k) (w : Ceiling n) (Z : Fin k → Ceiling n) (i : Fin n) :=
  w i - moment p.all (fun j ↦ Z j i)

def variance (p : Law k) (w : Ceiling n) (Z : Fin k → Ceiling n) :=
  moment p.all (fun j ↦ ∑ i, (Z j i - w i) ^ 2)

def quadratic (C : ℝ) (v : Ceiling n) := (∑ i, v i ^ 2) - C

theorem scalar_drift (p : Law k) (u : ℝ) (z : Fin k → ℝ) :
    u ^ 2 - moment p.all (fun j ↦ z j ^ 2) =
      2 * u * (u - moment p.all z) - moment p.all (fun j ↦ (z j - u) ^ 2) := by
  have expand (j : Fin k) : (z j - u) ^ 2 = (z j ^ 2 - (2 * u) * z j) + u ^ 2 := by ring
  simp_rw [expand]
  rw [moment_add, moment_sub, moment_scale, moment_const, p.all_total]
  ring

/-- Splitting off the absorbing children leaves their actual contribution to the drift. -/
theorem quadratic_drift (p : Law k) (w : Ceiling n) (Z : Fin k → Ceiling n) (C : ℝ) :
    quadratic C w - moment p.live (fun j ↦ quadratic C (Z j)) =
      (∑ i, 2 * w i * slack p w Z i) - variance p w Z +
        moment p.absorbing (fun j ↦ quadratic C (Z j)) := by
  have all_drift : quadratic C w - moment p.all (fun j ↦ quadratic C (Z j)) =
      (∑ i, 2 * w i * slack p w Z i) - variance p w Z := by
    unfold quadratic variance
    rw [moment_sub, moment_const, p.all_total]
    rw [moment_sum p.all (fun i j ↦ Z j i ^ 2), moment_sum p.all (fun i j ↦ (Z j i - w i) ^ 2)]
    have h := Finset.sum_congr (s₁ := Finset.univ) rfl
      (fun i _ ↦ scalar_drift p (w i) (fun j ↦ Z j i))
    simp only [Finset.sum_sub_distrib] at h
    unfold slack
    linarith only [h]
  rw [p.split] at all_drift
  linarith only [all_drift]

theorem quadratic_drift_le (p : Law k) (w : Ceiling n) (Z : Fin k → Ceiling n) (C M : ℝ)
    (hw : ∀ i, w i ≤ M) (hs : ∀ i, 0 ≤ slack p w Z i)
    (hC : ∀ j, quadratic C (Z j) ≤ 0) :
    quadratic C w - moment p.live (fun j ↦ quadratic C (Z j)) ≤
      2 * M * (∑ i, slack p w Z i) - variance p w Z := by
  rw [quadratic_drift, Finset.mul_sum]
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun i _ ↦
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (hw i) (by norm_num : (0 : ℝ) ≤ 2)) (hs i))
  have habs : moment p.absorbing (fun j ↦ quadratic C (Z j)) ≤ 0 :=
    Finset.sum_nonpos (fun j _ ↦ mul_nonpos_of_nonneg_of_nonpos (p.absorbing_nonneg j) (hC j))
  linarith only [hsum, habs]

def corrected (P : Ceiling n → ℝ) (C a b c : ℝ) (w : Ceiling n) :=
  (1 - a) * P w + b * quadratic C w - c

/-- A Taylor residual dominated by absorption, mean slack and variance still gives an
exact Bellman inequality after the correction, including when all three costs vanish. -/
theorem corrected_bellman (p : Law k) (w : Ceiling n) (Z : Fin k → Ceiling n)
    (U R : Ceiling n → ℝ) (terminal : Fin k → ℝ) {C M a b c e : ℝ}
    (hw : ∀ i, w i ≤ M) (hs : ∀ i, 0 ≤ slack p w Z i)
    (hC : ∀ j, quadratic C (Z j) ≤ 0) (ht : ∀ j, 0 ≤ terminal j)
    (ha : 0 ≤ a) (ha' : a ≤ 1) (he : 0 ≤ e)
    (hb : e ≤ b) (hc : e ≤ c) (hscale : e + 2 * M * b ≤ a)
    (hU : U w ≤ (∑ i, slack p w Z i) + moment p.live (fun j ↦ U (Z j)) +
      moment p.absorbing terminal)
    (hR : R w - moment p.live (fun j ↦ R (Z j)) ≤
      e * ((∑ j, p.absorbing j) + (∑ i, slack p w Z i) + variance p w Z)) :
    corrected (fun v ↦ U v + R v) C a b c w ≤
      (∑ i, slack p w Z i) +
      moment p.live (fun j ↦ corrected (fun v ↦ U v + R v) C a b c (Z j)) +
      moment p.absorbing terminal := by
  let l := ∑ i, slack p w Z i
  let h := ∑ j, p.absorbing j
  let B := variance p w Z
  let t := moment p.absorbing terminal
  have hl : 0 ≤ l := Finset.sum_nonneg (fun i _ ↦ hs i)
  have hh : 0 ≤ h := Finset.sum_nonneg (fun j _ ↦ p.absorbing_nonneg j)
  have hB : 0 ≤ B := Finset.sum_nonneg (s := Finset.univ) (fun j _ ↦
    mul_nonneg (add_nonneg (p.live_nonneg j) (p.absorbing_nonneg j))
      (Finset.sum_nonneg (s := Finset.univ) (fun i _ ↦ sq_nonneg (Z j i - w i))))
  have ht' : 0 ≤ t := Finset.sum_nonneg (fun j _ ↦ mul_nonneg (p.absorbing_nonneg j) (ht j))
  have hq := quadratic_drift_le p w Z C M hw hs hC
  change _ ≤ 2 * M * l - B at hq
  change _ ≤ e * (h + l + B) at hR
  have hu : U w - moment p.live (fun j ↦ U (Z j)) ≤ l + t := by
    dsimp only [l, t]
    linarith only [hU]
  have hd : (1-a) * (U w - moment p.live (fun j ↦ U (Z j))) +
      (1-a) * (R w - moment p.live (fun j ↦ R (Z j))) +
      b * (quadratic C w - moment p.live (fun j ↦ quadratic C (Z j))) - c*h ≤ l+t := by
    have hR' := (mul_le_mul_of_nonneg_left hR (sub_nonneg.mpr ha')).trans
      (mul_le_of_le_one_left (mul_nonneg he (by linarith only [hl, hh, hB])) (by linarith only [ha]))
    nlinarith only [mul_le_mul_of_nonneg_left hu (sub_nonneg.mpr ha'), hR',
      mul_le_mul_of_nonneg_left hq (he.trans hb), mul_le_mul_of_nonneg_right hscale hl,
      mul_le_mul_of_nonneg_right hb hB, mul_le_mul_of_nonneg_right hc hh, mul_nonneg ha ht']
  unfold corrected
  rw [moment_sub, moment_add, moment_scale, moment_add, moment_scale, moment_const]
  have hlive : (∑ j, p.live j) = 1 - h := by linarith only [p.total]
  rw [hlive]
  change _ ≤ l + _ + t
  linarith only [hd]

theorem corrected_timeout {w : Ceiling n} {P : Ceiling n → ℝ} {U T a b c C e : ℝ}
    (hP : P w ≤ U + e) (hU : U ≤ T) (hT : 0 ≤ T) (hC : quadratic C w ≤ 0)
    (ha : 0 ≤ a) (ha' : a ≤ 1) (hb : 0 ≤ b) (he : 0 ≤ e) (hc : e ≤ c) :
    corrected P C a b c w ≤ T := by
  unfold corrected
  nlinarith only [mul_le_mul_of_nonneg_left hP (sub_nonneg.mpr ha'),
    mul_le_mul_of_nonneg_left hU (sub_nonneg.mpr ha'), mul_nonneg ha hT, mul_nonneg ha he,
    mul_nonpos_of_nonneg_of_nonpos hb hC, hc]

#print axioms quadratic_drift
#print axioms quadratic_drift_le
#print axioms corrected_bellman
#print axioms corrected_timeout

end
end AbsorbingBarrierCorrection
