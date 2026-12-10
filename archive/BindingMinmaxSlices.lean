module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith

@[expose] public section

namespace BindingMinmaxSlices

open scoped BigOperators

/-- A zero actor-surplus budget forces each positive-weight successor to its minmax face. -/
theorem zero_surplus_face {Z : Type} [Fintype Z] (p surplus : Z → ℝ)
    (hp : ∀ z, 0 < p z) (hs : ∀ z, 0 ≤ surplus z)
    (hbudget : ∑ z, p z * surplus z = 0) :
    ∀ z, surplus z = 0 := by
  have hzero := (Finset.sum_eq_zero_iff_of_nonneg
    (fun z _ ↦ mul_nonneg (le_of_lt (hp z)) (hs z))).mp hbudget
  intro z
  exact (mul_eq_zero.mp (hzero z (Finset.mem_univ z))).resolve_left (ne_of_gt (hp z))

/-- A support threshold transfers an honest stopped-regret bound to a forced probe. -/
theorem support_probe_bound {H : Type} [Fintype H] (weight support gap : H → ℝ)
    {kappa bound : ℝ} (hk : 0 < kappa)
    (hw : ∀ h, 0 ≤ weight h) (hg : ∀ h, 0 ≤ gap h) (hs : ∀ h, kappa ≤ support h)
    (he : (∑ h, weight h * (support h * gap h)) ≤ bound) :
    (∑ h, weight h * gap h) ≤ bound / kappa := by
  apply (le_div_iff₀ hk).2
  calc
    (∑ h, weight h * gap h) * kappa = ∑ h, (weight h * gap h) * kappa :=
      Finset.sum_mul _ _ _
    _ ≤ ∑ h, weight h * (support h * gap h) := by
      apply Finset.sum_le_sum
      intro h _
      have hmul := mul_le_mul_of_nonneg_left (hs h) (mul_nonneg (hw h) (hg h))
      simpa only [mul_assoc, mul_comm (gap h)] using hmul
    _ ≤ bound := he

/-- The rival's binding deviation gives a direct lower bound on regret. -/
theorem rival_regret_lower {p beta oldA : ℝ}
    (hp : 0 ≤ p) (hbeta : beta ≤ 1) (ha : oldA ≤ 1) :
    p * (1 - beta) ≤
      (1 - p) + 2 * p - ((1 - p) + p * ((1 - beta) * oldA + 2 * beta)) := by
  have hnonneg := mul_nonneg hp (sub_nonneg.mpr hbeta)
  nlinarith [mul_nonneg hnonneg (sub_nonneg.mpr ha)]

/-- The excess probability of the rival action only raises the limiting source timeout. -/
theorem source_timeout_lower {beta r q : ℝ}
    (hr : 1 / 3 - 2 * beta / 3 ≤ (1 - beta) * r)
    (hq : q = (1 - beta) * r + beta) :
    1 / 3 + beta / 3 ≤ q := by
  linarith

end BindingMinmaxSlices

#print axioms BindingMinmaxSlices.zero_surplus_face
#print axioms BindingMinmaxSlices.support_probe_bound
#print axioms BindingMinmaxSlices.rival_regret_lower
#print axioms BindingMinmaxSlices.source_timeout_lower
