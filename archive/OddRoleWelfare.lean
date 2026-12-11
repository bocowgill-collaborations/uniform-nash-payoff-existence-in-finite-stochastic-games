module

public import Mathlib.Data.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring

/-!
# Welfare and postponement gains on a finite set of paired roles

A role contains two players. The inputs are its number of quitters and the
successor permutation. The obstruction uses the sum of the waiting players'
actual receipts and the quitting players' counterfactual postponement gains.
-/

public section

namespace OddRoleWelfare

variable {ι : Type*} [Fintype ι]

/-- Indicator that both members of a role quit. -/
noncomputable def both (m : ℝ) : ℝ := if m = 2 then 1 else 0

/-- Receipt per waiting member at a role with the given quit counts. -/
noncomputable def wait (c m prev next : ℝ) : ℝ := -m + next - c * both prev

/-- Gain per quitting member from postponement at that same coalition. -/
noncomputable def delay (c m prev next : ℝ) : ℝ := 1 - m + next - c * both prev

/-- The reduced contribution depends only on the quit count at this role. -/
noncomputable def contribution (c m : ℝ) : ℝ := m - 2*c * both m

/-- Summing the actual and counterfactual terms eliminates every neighbor term. -/
theorem aggregate (σ : Equiv.Perm ι) (c : ℝ) (m : ι → ℝ) :
    (∑ j, ((2 - m j) * wait c (m j) (m (σ.symm j)) (m (σ j)) +
      m j * delay c (m j) (m (σ.symm j)) (m (σ j)))) =
      ∑ j, contribution c (m j) := by
  have shift := Equiv.sum_comp σ m
  have prev := Equiv.sum_comp σ.symm (fun j ↦ both (m j))
  calc
    _ = ∑ j, (2*m (σ j) - m j - 2*c*both (m (σ.symm j))) :=
      Finset.sum_congr rfl fun j _ ↦ by unfold wait delay; ring
    _ = _ := by
      simp only [contribution, Finset.sum_sub_distrib, ← Finset.mul_sum, shift, prev]
      ring

/-- For a nonempty coalition, one active role contributes at least the stated
strictly positive minimum, and every other role has nonnegative contribution. -/
theorem coalition_lower_bound (σ : Equiv.Perm ι) {c : ℝ} (hc : c < 1) (m : ι → ℝ)
    (counts : ∀ j, m j = 0 ∨ m j = 1 ∨ m j = 2) (active : ∃ j, 0 < m j) :
    0 < min 1 (2*(1-c)) ∧ min 1 (2*(1-c)) ≤
      ∑ j, ((2 - m j) * wait c (m j) (m (σ.symm j)) (m (σ j)) +
        m j * delay c (m j) (m (σ.symm j)) (m (σ j))) := by
  rw [aggregate]
  have one : contribution c 1 = 1 := by norm_num [contribution, both]
  have two : contribution c 2 = 2*(1-c) := by simp [contribution, both]; ring
  have positive : 0 < 2*(1-c) := mul_pos (by norm_num) (sub_pos.mpr hc)
  have nn (j : ι) : 0 ≤ contribution c (m j) := by
    rcases counts j with zero | single | pair
    · norm_num [zero, contribution, both]
    · simpa only [single, one] using (zero_le_one : (0 : ℝ) ≤ 1)
    · simpa only [pair, two] using positive.le
  obtain ⟨j, hj⟩ := active
  have hj' : min 1 (2*(1-c)) ≤ contribution c (m j) := by
    rcases counts j with zero | single | pair
    · exact False.elim ((ne_of_gt hj) zero)
    · simpa only [single, one] using min_le_left (1 : ℝ) (2*(1-c))
    · simpa only [pair, two] using min_le_right (1 : ℝ) (2*(1-c))
  exact ⟨lt_min (by norm_num) positive,
    hj'.trans (Finset.single_le_sum (fun i _ ↦ nn i) (Finset.mem_univ j))⟩

#print axioms aggregate
#print axioms coalition_lower_bound

end OddRoleWelfare
