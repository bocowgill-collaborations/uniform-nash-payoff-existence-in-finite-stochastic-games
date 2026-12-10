module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! # Repricing a stopped excursion
The score consists of its expected exit receipt and the price of returning.
Occupation weights may change under a unilateral deviation. The same weights
must be used for the actual and nominal hazards in the comparison.
-/

public section

namespace ExcursionHazardRepricing

def score (B h p : ℝ) : ℝ := B+(1-h)*p

/-- The sharp one-step price charge only uses the absolute hazard difference. -/
theorem reprice_sharp {Bτ B₀ hτ h₀ p z η e : ℝ}
    (old : score Bτ hτ p ≤ score B₀ h₀ p+η) (near : |z-p| ≤ e) :
    score Bτ hτ z - score B₀ h₀ z ≤ η + e*|h₀-hτ| := by
  have hprod : (z-p)*(h₀-hτ) ≤ e*|h₀-hτ| := calc
    _ ≤ |(z-p)*(h₀-hτ)| := le_abs_self _
    _ = |z-p| * |h₀-hτ| := abs_mul ..
    _ ≤ _ := mul_le_mul_of_nonneg_right near (abs_nonneg _)
  unfold score at old ⊢
  nlinarith only [old, hprod]

theorem reprice {Bτ B₀ hτ h₀ p z η e : ℝ} (hτn : 0 ≤ hτ) (h₀n : 0 ≤ h₀)
    (old : score Bτ hτ p ≤ score B₀ h₀ p+η) (near : |z-p| ≤ e) :
    score Bτ hτ z - score B₀ h₀ z ≤ η + e*(hτ+h₀) := by
  have hdiff : |h₀-hτ| ≤ hτ+h₀ := abs_le.mpr ⟨by linarith only [h₀n], by linarith only [hτn]⟩
  exact (reprice_sharp old near).trans (add_le_add_right
    (mul_le_mul_of_nonneg_left hdiff ((abs_nonneg _).trans near)) _)

/-- The price error can be charged to the occupancies times the two hazards.
The occupation weights need not sum to one. Prices and local tolerances can
vary by visited history. -/
theorem weighted_comparison {ι : Type*} (s : Finset ι) (w Bτ B₀ hτ h₀ p z η : ι → ℝ)
    (e M tol : ℝ) (he : 0 ≤ e)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hτn : ∀ i ∈ s, 0 ≤ hτ i) (h₀n : ∀ i ∈ s, 0 ≤ h₀ i)
    (old : ∀ i ∈ s, score (Bτ i) (hτ i) (p i) ≤ score (B₀ i) (h₀ i) (p i)+η i)
    (near : ∀ i ∈ s, |z i-p i| ≤ e)
    (actual : ∑ i ∈ s, w i*hτ i ≤ 1) (nominal : ∑ i ∈ s, w i*h₀ i ≤ M+1)
    (tolerance : ∑ i ∈ s, w i*η i ≤ tol) :
    ∑ i ∈ s, w i*(score (Bτ i) (hτ i) (z i)-score (B₀ i) (h₀ i) (z i)) ≤ tol+e*(M+2) := by
  calc
    _ ≤ ∑ i ∈ s, w i*(η i+e*(hτ i+h₀ i)) := Finset.sum_le_sum fun i hi =>
      mul_le_mul_of_nonneg_left (reprice (hτn i hi) (h₀n i hi) (old i hi) (near i hi)) (hw i hi)
    _ = (∑ i ∈ s, w i*η i) + e*((∑ i ∈ s, w i*hτ i)+(∑ i ∈ s, w i*h₀ i)) := by
      rw [← Finset.sum_add_distrib, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun i _ => by ring)
    _ ≤ _ := add_le_add tolerance (mul_le_mul_of_nonneg_left (by linarith only [actual, nominal]) he)

/-- If the unconditional actual exit mass at each date is covered by the loss
of survival mass, summing it through any finite deadline costs at most one. -/
theorem actual_hazard_budget (surv exit : ℕ → ℝ) (N : ℕ)
    (start : surv 0 ≤ 1) (alive : 0 ≤ surv N)
    (flow : ∀ t < N, exit t+surv (t+1) ≤ surv t) :
    ∑ t ∈ Finset.range N, exit t ≤ 1 := by
  have partial_sum : ∀ k ≤ N, (∑ t ∈ Finset.range k, exit t)+surv k ≤ surv 0 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk
      rw [Finset.sum_range_succ]
      linarith only [ih (Nat.le_of_succ_le hk), flow k (Nat.lt_of_succ_le hk)]
  linarith only [partial_sum N le_rfl, start, alive]

#print axioms reprice_sharp
#print axioms reprice
#print axioms weighted_comparison
#print axioms actual_hazard_budget

end ExcursionHazardRepricing
