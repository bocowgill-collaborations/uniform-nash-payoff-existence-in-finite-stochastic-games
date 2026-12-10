import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic

/-! # Splitting a finite exit law by incident action marks

An exit can have several marks. A mark's share is fixed across all exits
incident to that mark, and the shares sum to one on each exit of positive mass.
-/

namespace TeamExitIncidence

open scoped BigOperators

variable {E A : Type*} [Fintype E] [Fintype A] [DecidableEq A]

/-- A probability law on exits with a fractional cover by action marks. -/
structure Cover (E A : Type*) [Fintype E] [Fintype A] [DecidableEq A] where
  mass : E → ℝ
  mass_nonneg : ∀ e, 0 ≤ mass e
  mass_one : ∑ e, mass e = 1
  marks : E → Finset A
  share : A → ℝ
  share_nonneg : ∀ a, 0 ≤ share a
  cover : ∀ e, mass e ≠ 0 → (∑ a ∈ marks e, share a) = 1

namespace Cover

variable (C : Cover E A)

/-- Unnormalized mass of an exit carrying the given mark. -/
def incident (a : A) (e : E) : ℝ := if a ∈ C.marks e then C.mass e else 0

/-- Probability of observing this mark on the exit. Different marks may overlap. -/
noncomputable def markMass (a : A) : ℝ := ∑ e, C.incident a e

/-- Law conditional on an incident mark, set to zero for unused marks. -/
noncomputable def law (a : A) (e : E) : ℝ := C.incident a e / C.markMass a

/-- Weight assigned to a mark when the exit law is split. -/
noncomputable def weight (a : A) : ℝ := C.share a * C.markMass a

private theorem incident_nonneg (a : A) (e : E) : 0 ≤ C.incident a e := by
  by_cases h : a ∈ C.marks e <;> simp [incident, h, C.mass_nonneg]

/-- Each positive-mass mark carries a conditional probability law. -/
theorem conditional_probability (a : A) (ha : 0 < C.markMass a) :
    (∀ e, 0 ≤ C.law a e) ∧ ∑ e, C.law a e = 1 := by
  refine ⟨fun e ↦ div_nonneg (incident_nonneg C a e) ha.le, ?_⟩
  simpa only [law, markMass, ← Finset.sum_div] using div_self ha.ne'

/-- Mark weights form a probability distribution and recombine arbitrary payoff vectors.
Exits and marks of mass zero are allowed. -/
theorem recombine {I : Type*} (r : E → I → ℝ) :
    (∀ a, 0 ≤ C.weight a) ∧ (∑ a, C.weight a) = 1 ∧
    ∀ i, (∑ a, C.weight a * ∑ e, C.law a e * r e i) = ∑ e, C.mass e * r e i := by
  have row (e : E) : (∑ a, C.share a * C.incident a e) = C.mass e := by
    by_cases h : C.mass e = 0
    · simp [incident, h]
    · calc
        _ = (∑ a ∈ C.marks e, C.share a) * C.mass e := by
          simp [incident, mul_ite, Finset.sum_mul]
        _ = C.mass e := by rw [C.cover e h, one_mul]
  have joint (a : A) (e : E) : C.weight a * C.law a e = C.share a * C.incident a e := by
    by_cases h : C.markMass a = 0
    · have hle : C.incident a e ≤ C.markMass a :=
        Finset.single_le_sum (fun j _ ↦ incident_nonneg C a j) (Finset.mem_univ e)
      have he := le_antisymm (hle.trans h.le) (incident_nonneg C a e)
      simp [weight, law, h, he]
    · simp [weight, law, mul_assoc, mul_div_cancel₀ _ h]
  refine ⟨fun a ↦ mul_nonneg (C.share_nonneg a) (Finset.sum_nonneg fun e _ ↦ incident_nonneg C a e),
    ?_, ?_⟩
  · calc
      _ = ∑ a, ∑ e, C.share a * C.incident a e := by simp only [weight, markMass, Finset.mul_sum]
      _ = 1 := by rw [Finset.sum_comm]; simpa only [row] using C.mass_one
  · intro i
    simp only [Finset.mul_sum, ← mul_assoc, joint]
    rw [Finset.sum_comm]
    simp only [← Finset.sum_mul, row]

/-- Zero unnormalized excess on each marked actor coordinate pins its conditional mean
to that actor's promise for every mark of positive mass. -/
theorem conditional_actor {I : Type*} (actor : A → I) (r : E → I → ℝ) (v : I → ℝ)
    (excess : ∀ a, (∑ e, C.incident a e * (r e (actor a) - v (actor a))) = 0)
    (a : A) (ha : 0 < C.markMass a) : (∑ e, C.law a e * r e (actor a)) = v (actor a) := by
  have h := excess a
  simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, sub_eq_zero] at h
  simp only [law, div_mul_eq_mul_div, ← Finset.sum_div]
  exact (div_eq_iff ha.ne').2 (h.trans (mul_comm ..))

#print axioms conditional_probability
#print axioms recombine
#print axioms conditional_actor

end Cover
end TeamExitIncidence
