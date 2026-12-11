module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring

/-!
# Scalar multipliers of the four-player partner cycle

The two scalar modes use the same positive product and different linear
coefficients. Their real roots determine the full-period eigenvalues by squaring.
-/

public section

namespace PartnerCycleMultipliers

/-- The probability sensitivity for a peer's continuation price. -/
noncomputable def L (p : ℝ) : ℝ := (1-p)^2 / (1 + 1/10)

/-- The product of the two diagonal coefficients. -/
noncomputable def ab (p : ℝ) : ℝ := ((1/10) * L p) * (1-p)^2

/-- Linear coefficient in the symmetric mode. -/
noncomputable def symmetric (p : ℝ) : ℝ := L p * (3 - 4*p - 2*(1-p)*(p/10))

/-- Linear coefficient in the antisymmetric mode. -/
noncomputable def antisymmetric (p : ℝ) : ℝ := -5 * L p

/-- Quantitative bounds for every hazard in the entire admissible interval. -/
theorem coefficient_bounds {p : ℝ} (hlo : 2/5 < p) (hhi : p < 1/2) :
    0 < ab p ∧ ab p < 3/250 ∧ 0 < symmetric p ∧ symmetric p < 23/50 ∧
      antisymmetric p < -(25/22) :=
  have sLo : (1/2:ℝ) < 1-p := by linarith only [hhi]
  have sHi : 1-p < (3/5:ℝ) := by linarith only [hlo]
  have sPos : 0 < 1-p := lt_trans (by norm_num : (0:ℝ) < 1/2) sLo
  have bLo := (sq_lt_sq₀ (by norm_num : (0:ℝ) ≤ 1/2) sPos.le).2 sLo
  have bHi := (sq_lt_sq₀ sPos.le (by norm_num : (0:ℝ) ≤ 3/5)).2 sHi
  have lLo : 5/22 < L p := by
    unfold L
    exact (lt_div_iff₀ (by norm_num)).mpr (by linarith only [bLo])
  have lHi : L p < 18/55 := by
    unfold L
    exact (div_lt_iff₀ (by norm_num)).mpr (by linarith only [bHi])
  have lPos : 0 < L p := lt_trans (by norm_num : (0:ℝ) < 5/22) lLo
  have factorLo : 0 < 3 - 4*p - 2*(1-p)*(p/10) := by nlinarith only [hhi, sq_nonneg p]
  have factorHi : 3 - 4*p - 2*(1-p)*(p/10) < 7/5 := by
    linarith only [hlo, mul_pos sPos (show 0 < p by linarith only [hlo])]
  ⟨mul_pos (mul_pos (by norm_num) lPos) (sq_pos_of_pos sPos),
    by
      unfold ab
      exact lt_trans (mul_lt_mul_of_pos_left bHi (mul_pos (by norm_num) lPos))
        (by linarith only [lHi]),
    mul_pos lPos factorLo,
    by
      unfold symmetric
      exact lt_trans (mul_lt_mul_of_pos_left factorHi lPos) (by linarith only [lHi]),
    by
      unfold antisymmetric
      linarith only [lLo]⟩

/-- The two modes lie strictly on opposite sides of the unit-root threshold. -/
theorem strict_separation {p : ℝ} (hlo : 2/5 < p) (hhi : p < 1/2) :
    0 < ab p ∧ ab p < 1 ∧ |symmetric p| < 1 - ab p ∧ 1 - ab p < |antisymmetric p| :=
  let ⟨qPos, qHi, sPos, sHi, aHi⟩ := coefficient_bounds hlo hhi
  ⟨qPos, by linarith only [qHi], abs_lt.mpr ⟨by linarith only [qHi, sPos],
    by linarith only [qHi, sHi]⟩, by linarith only [qPos, aHi, neg_le_abs (antisymmetric p)]⟩

private theorem real_roots (d : ℝ) {q : ℝ} (hq : 0 < q) :
    ∃ u v : ℝ, u < 0 ∧ 0 < v ∧ ∀ x : ℝ, x^2 - d*x - q = (x-u)*(x-v) :=
  have discr : 0 ≤ d^2 + 4*q := by linarith only [sq_nonneg d, hq]
  have larger : |d| < Real.sqrt (d^2 + 4*q) :=
    (sq_lt_sq₀ (abs_nonneg d) (Real.sqrt_nonneg _)).mp (by
      simpa only [sq_abs, Real.sq_sqrt discr, lt_add_iff_pos_right] using
        (show 0 < 4*q by linarith only [hq]))
  ⟨(d-Real.sqrt (d^2+4*q))/2, (d+Real.sqrt (d^2+4*q))/2,
    by linarith only [le_abs_self d, larger],
    by linarith only [neg_le_abs d, larger],
    fun x ↦ by linear_combination (1/4)*Real.sq_sqrt discr⟩

private theorem roots_iff {d q u v : ℝ}
    (factor : ∀ x : ℝ, x^2 - d*x - q = (x-u)*(x-v)) (x : ℝ) :
    x^2 - d*x - q = 0 ↔ x = u ∨ x = v := by
  simp only [factor, mul_eq_zero, sub_eq_zero]

/-- The real roots in the symmetric mode lie in the two open half-intervals
between minus one and one. -/
theorem symmetric_roots {p : ℝ} (hlo : 2/5 < p) (hhi : p < 1/2) :
    ∃ u v : ℝ, -1 < u ∧ u < 0 ∧ 0 < v ∧ v < 1 ∧
      ∀ x : ℝ, x^2 - symmetric p*x - ab p = 0 ↔ x = u ∨ x = v :=
  let ⟨qPos, _, within, _⟩ := strict_separation hlo hhi
  let ⟨u, v, uNeg, vPos, factor⟩ := real_roots (symmetric p) qPos
  have leftSign : 0 < (-1-u)*(-1-v) := by linarith only [factor (-1), (abs_lt.mp within).1]
  have rightSign : 0 < (1-u)*(1-v) := by linarith only [factor 1, (abs_lt.mp within).2]
  ⟨u, v,
    by linarith only [neg_of_mul_pos_left leftSign (show -1-v ≤ 0 by linarith only [vPos])],
    uNeg, vPos, by linarith only [
      pos_of_mul_pos_right rightSign (show 0 ≤ 1-u by linarith only [uNeg])],
    roots_iff factor⟩

/-- The antisymmetric mode has one root below minus one and a second strictly
between zero and one. -/
theorem antisymmetric_roots {p : ℝ} (hlo : 2/5 < p) (hhi : p < 1/2) :
    ∃ u v : ℝ, u < -1 ∧ 0 < v ∧ v < 1 ∧
      ∀ x : ℝ, x^2 - antisymmetric p*x - ab p = 0 ↔ x = u ∨ x = v :=
  let ⟨qPos, qHi, _, _, aHi⟩ := coefficient_bounds hlo hhi
  let ⟨u, v, uNeg, vPos, factor⟩ := real_roots (antisymmetric p) qPos
  have leftSign : (-1-u)*(-1-v) < 0 := by linarith only [factor (-1), qPos, aHi]
  have rightSign : 0 < (1-u)*(1-v) := by linarith only [factor 1, qHi, aHi]
  ⟨u, v,
    by linarith only [pos_of_mul_neg_left leftSign (show -1-v ≤ 0 by linarith only [vPos])],
    vPos, by linarith only [
      pos_of_mul_pos_right rightSign (show 0 ≤ 1-u by linarith only [uNeg])],
    roots_iff factor⟩

#print axioms coefficient_bounds
#print axioms strict_separation
#print axioms symmetric_roots
#print axioms antisymmetric_roots

end PartnerCycleMultipliers
