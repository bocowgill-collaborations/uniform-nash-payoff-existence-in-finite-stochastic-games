module

public import Mathlib.Data.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Ring.Pow
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-!
# Geometric weights for rare exercise within a monitored block

An estimate on the unweighted total over a block transfers to its exercise-date
weighted total, with a quadratic error in the block length times the hazard.
-/

public section

namespace RareTrialMonitoring

/-- Probability that an independent constant-hazard trial first exercises at
date `t`, starting the count at zero. -/
noncomputable def weight (p : ℝ) (t : ℕ) : ℝ := p * (1-p)^t

/-- By date `t`, the survival factor has dropped from one by at most `t*p`. -/
theorem survival_distortion {p : ℝ} (hp : 0 ≤ p) (hp1 : p ≤ 1) (t : ℕ) :
    |1-(1-p)^t| ≤ (t:ℝ)*p :=
  have survives : (1-p)^t ≤ 1 := pow_le_one₀ (sub_nonneg.mpr hp1) (by linarith only [hp])
  have bernoulli := one_add_mul_sub_le_pow (a := 1-p) (by linarith only [hp1]) t
  by
    rw [abs_of_nonneg (sub_nonneg.mpr survives)]
    linarith only [bernoulli]

private theorem block_abs_sum {C M : ℝ} (B : ℕ) (w d : ℕ → ℝ)
    (hC : 0 ≤ C) (hw : ∀ t < B, |w t| ≤ C) (hd : ∀ t < B, |d t| ≤ M) :
    |∑ t ∈ Finset.range B, w t * d t| ≤ (B:ℝ)*(C*M) :=
  calc
    _ ≤ ∑ t ∈ Finset.range B, |w t * d t| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _t ∈ Finset.range B, C*M :=
      Finset.sum_le_sum fun t ht ↦ by
        rw [abs_mul]
        exact mul_le_mul (hw t (Finset.mem_range.mp ht)) (hd t (Finset.mem_range.mp ht))
          (abs_nonneg _) hC
    _ = _ := by simp

/-- A block with arbitrary signed scores bounded by `M` has absolute weighted
sum at most `M * B * p`. -/
theorem arbitrary_block {p M : ℝ} (hp : 0 ≤ p) (hp1 : p ≤ 1) (B : ℕ) (d : ℕ → ℝ)
    (hd : ∀ t < B, |d t| ≤ M) :
    |∑ t ∈ Finset.range B, weight p t * d t| ≤ M * B * p :=
  have hw (t : ℕ) : |weight p t| ≤ p :=
    have pos := mul_nonneg hp (pow_nonneg (sub_nonneg.mpr hp1) t)
    have upper := (mul_le_mul_of_nonneg_left
      (pow_le_one₀ (n := t) (sub_nonneg.mpr hp1) (show 1-p ≤ 1 by linarith only [hp])) hp)
    by simpa only [weight, abs_of_nonneg pos, mul_one] using upper
  (block_abs_sum B (weight p) d hp (fun t _ ↦ hw t) hd).trans_eq (by ring)

/-- A bound on the unweighted score total improves the linear term. The
distortion cost is at most `M * (B*p)^2`. -/
theorem monitored_block {p M δ : ℝ} (hp : 0 ≤ p) (hp1 : p ≤ 1) (B : ℕ) (d : ℕ → ℝ)
    (hd : ∀ t < B, |d t| ≤ M) (total : |∑ t ∈ Finset.range B, d t| ≤ B*δ) :
    |∑ t ∈ Finset.range B, weight p t * d t| ≤ (B:ℝ)*p*δ + M*((B:ℝ)*p)^2 :=
  have weightError (t : ℕ) (ht : t < B) : |weight p t-p| ≤ p*((B:ℝ)*p) :=
    calc
      _ = p*|1-(1-p)^t| := by
        rw [show weight p t-p = -(p*(1-(1-p)^t)) by unfold weight; ring, abs_neg,
          abs_mul, abs_of_nonneg hp]
      _ ≤ p*((t:ℝ)*p) := mul_le_mul_of_nonneg_left (survival_distortion hp hp1 t) hp
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ht.le) hp) hp
  have errors := block_abs_sum B (fun t ↦ weight p t-p) d
    (mul_nonneg hp (mul_nonneg (Nat.cast_nonneg B) hp)) weightError hd
  have decompose : (∑ t ∈ Finset.range B, weight p t*d t) =
      (∑ t ∈ Finset.range B, (weight p t-p)*d t) + p*∑ t ∈ Finset.range B, d t := by
    simp only [sub_mul, Finset.sum_sub_distrib, Finset.mul_sum, sub_add_cancel]
  have base : |p*∑ t ∈ Finset.range B, d t| ≤ p*(B*δ) := by
    simpa only [abs_mul, abs_of_nonneg hp] using mul_le_mul_of_nonneg_left total hp
  calc
    _ ≤ |∑ t ∈ Finset.range B, (weight p t-p)*d t| + |p*∑ t ∈ Finset.range B, d t| :=
      decompose ▸ abs_add_le _ _
    _ ≤ _ := by linarith only [errors, base]

#print axioms survival_distortion
#print axioms arbitrary_block
#print axioms monitored_block

end RareTrialMonitoring
