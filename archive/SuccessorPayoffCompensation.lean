module

public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith

@[expose] public section

namespace SuccessorPayoffCompensation

/-- Conditional drift after adding an actual terminal residual to the public accumulator. -/
theorem compensation_drift (b bNext acc accNext m mNext deviationLoss cross mean projection : ℝ)
    (hBellman : bNext = b - deviationLoss + cross)
    (hAccumulator : accNext = acc + mean) (hProjection : mNext = m + projection) :
    (bNext - accNext + mNext) - (b - acc + m) =
      -deviationLoss + (cross - mean + projection) := by
  linarith

/-- The maximal weighted live minmax cannot exceed the maximal absorbing reward. -/
theorem reduced_absorber_bound {q cap promise absorber : ℝ}
    (hq : q < 1) (hsecurity : cap ≤ promise)
    (hmean : promise ≤ q * cap + (1 - q) * absorber) :
    cap ≤ absorber := by
  by_contra! h
  have hmul := mul_pos (sub_pos.mpr hq) (sub_pos.mpr h)
  nlinarith

/-- A common price valid on the endpoint rewards is slack by at least the live timeout mass. -/
theorem endpoint_price_gap {q a m v beta : ℝ} (hq : 0 ≤ q) (hq1 : q ≤ 1)
    (ha : a ≤ -beta) (hm : m ≤ -beta) (hv : v ≤ (1 - q) * a + q * m) :
    beta + q ≤ q - v := by
  have hA := mul_nonneg (sub_nonneg.mpr hq1) (sub_nonneg.mpr ha)
  have hM := mul_nonneg hq (sub_nonneg.mpr hm)
  nlinarith

/-- The tagged successor choice restores the mode player's exact tie. -/
theorem tagged_restores_tie (p : ℝ) :
    1 - p + p * (1 / 2) = (1 / 2 : ℝ) + (1 / 2) * (1 - p) := by
  linarith

/-- In the immutable-mode fixture the child identity fixes aggregate timeout. -/
theorem immutable_mode_timeout {p q : ℝ}
    (htie : 1 - p + (3 / 4) * (p - 2 * q) = (3 / 4 : ℝ)) :
    q = (1 - p) / 6 := by
  linarith

end SuccessorPayoffCompensation

#print axioms SuccessorPayoffCompensation.compensation_drift
#print axioms SuccessorPayoffCompensation.reduced_absorber_bound
#print axioms SuccessorPayoffCompensation.endpoint_price_gap
#print axioms SuccessorPayoffCompensation.tagged_restores_tie
#print axioms SuccessorPayoffCompensation.immutable_mode_timeout
