module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring

@[expose] public section

namespace BonusJumpActions

open scoped BigOperators

/-- A finite dual certificate blocks every feasible positive one-actor direction. -/
theorem dual_blocks_direction {E A Z : Type} [Fintype E] [Fintype A] [Fintype Z]
    (lambda : E → ℝ) (mu : A → ℝ) (nu : Z → ℝ)
    (equalRows : E → ℝ) (capRows : A → ℝ) (newCoordinates : Z → ℝ)
    (cost : ℝ)
    (heq : ∀ e, equalRows e = 0) (hcap : ∀ a, capRows a ≤ 0)
    (hnew : ∀ z, 0 ≤ newCoordinates z) (hmu : ∀ a, 0 ≤ mu a) (hnu : ∀ z, 0 ≤ nu z)
    (hcost : cost = (∑ e, lambda e * equalRows e) - (∑ a, mu a * capRows a) +
      (∑ z, nu z * newCoordinates z)) :
    0 ≤ cost := by
  rw [hcost]
  have hnonpos : (∑ a, mu a * capRows a) ≤ 0 :=
    Finset.sum_nonpos fun a _ ↦ mul_nonpos_of_nonneg_of_nonpos (hmu a) (hcap a)
  have hnonneg : 0 ≤ ∑ z, nu z * newCoordinates z :=
    Finset.sum_nonneg fun z _ ↦ mul_nonneg (hnu z) (hnew z)
  simpa [heq, zero_sub] using add_nonneg (neg_nonneg.mpr hnonpos) hnonneg

/-- The proposed suppression shifts conditional timeout by the exact signed amount. -/
theorem suppress_drift {f bad other current kappa : ℝ}
    (hf : 0 ≤ f) (hf1 : f < 1) (hkappa : 0 ≤ kappa) (hgap : current + kappa ≤ bad)
    (hcurrent : current = f * bad + (1 - f) * other) :
    (f / 2) * bad + (1 - f / 2) * other - current ≤ -(f * kappa / 2) := by
  have hpos : 0 < 1 - f := sub_pos.mpr hf1
  have hid : bad - current = (1 - f) * (bad - other) := by
    rw [hcurrent]
    ring
  have hnonneg : 0 ≤ bad - other := by
    by_contra! h
    have hneg := mul_neg_of_pos_of_neg hpos h
    linarith
  have hcompare : kappa ≤ bad - other := by
    have hmul := mul_nonneg hf hnonneg
    linarith
  rw [hcurrent]
  nlinarith [mul_nonneg hf (sub_nonneg.mpr hcompare)]

/-- In the unreduced witness every positive reachable upgrade raises the Nash timeout. -/
theorem unreduced_timeout_difference {v : ℝ} (hv : v ≤ 1 / 2) :
    (((1 / 5 : ℝ) * (1 - 2 * v) + (4 / 5 : ℝ) * (7 / 8)) / (2 - v)) - 9 / 20 =
      v / (20 * (2 - v)) := by
  have hden : 2 - v ≠ 0 := by linarith
  field_simp [hden]
  ring

/-- The rival's binding comparison represents the timeout row exactly. -/
theorem unreduced_dual_certificate (p : ℝ) :
    (1 - p) * (1 / 2 : ℝ) + p * (7 / 16 : ℝ) =
      9 / 20 + (1 / 20) * ((1 - p) * 1 + p * (-(1 / 4))) := by
  ring

/-- For a tied first-stage actor the actual replacement gives positive projected energy. -/
theorem unreduced_projection_energy :
    (1 / 5 : ℝ) * (1 / 5) ^ 2 + (4 / 5) * (-(1 / 20)) ^ 2 = 1 / 100 := by
  norm_num

end BonusJumpActions

#print axioms BonusJumpActions.dual_blocks_direction
#print axioms BonusJumpActions.suppress_drift
#print axioms BonusJumpActions.unreduced_timeout_difference
#print axioms BonusJumpActions.unreduced_dual_certificate
#print axioms BonusJumpActions.unreduced_projection_energy
