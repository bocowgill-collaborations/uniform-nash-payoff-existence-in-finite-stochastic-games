module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Logic.Function.Iterate
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

@[expose] public section

namespace PositiveTimeoutBranch

/-- Every family of updates with scale at least a positive `β` has a
single late date with a uniform strictly positive replacement gain. -/
theorem late_stop_margin (β : ℝ) (hβ : 0 < β) :
    ∃ k : ℕ, 2 ≤ k ∧ ∃ δ : ℝ, 0 < δ ∧ ∀ α ≥ β,
      δ ≤ α * (1 / (4 * (k : ℝ))) - (1 / (4 * (k : ℝ))) ^ 2 := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hβ
  let t : ℝ := 1 / (4 * ((n : ℝ) + 2))
  have ht : 0 < t := by positivity
  have hden : (n : ℝ) + 1 < 4 * ((n : ℝ) + 2) := by
    linarith [Nat.cast_nonneg (α := ℝ) n]
  have htβ : t < β := (one_div_lt_one_div_of_lt (by positivity) hden).trans hn
  refine ⟨n + 2, by omega, t * (β - t), mul_pos ht (sub_pos.mpr htβ), ?_⟩
  intro α hα
  simp only [Nat.cast_add, Nat.cast_ofNat]
  change t * (β - t) ≤ α * t - t ^ 2
  nlinarith [mul_nonneg (sub_nonneg.mpr hα) ht.le]

/-- In the common-absorbing-payoff case, the selected payoff at a
maximal minmax state cannot dominate minmax unless the absorber does. -/
theorem common_absorber_dominates (q m r w : ℝ) (hq : q < 1)
    (hm : m ≤ w) (hw : w ≤ (1 - q) * r + q * m) :
    m ≤ r := by
  by_contra! h
  nlinarith [mul_pos (sub_pos.mpr hq) (sub_pos.mpr h)]

/-- A best-response supersolution caps every finite reset count. The
honest iterates lie below the corresponding best-response iterates. -/
theorem reset_iterate_bounds {X : Type*} [Preorder X] (honest best : X → X)
    (initial cap : X) (hmono : Monotone best) (hdom : ∀ x, honest x ≤ best x)
    (hinit : initial ≤ cap) (hcap : best cap ≤ cap) (k : ℕ) :
    (honest^[k]) initial ≤ (best^[k]) initial ∧ (best^[k]) initial ≤ cap := by
  induction k with
  | zero => exact ⟨le_rfl, hinit⟩
  | succ k ih =>
    simp only [Function.iterate_succ_apply']
    exact ⟨(hdom _).trans (hmono ih.1), (hmono ih.2).trans hcap⟩

end PositiveTimeoutBranch

#print axioms PositiveTimeoutBranch.late_stop_margin
#print axioms PositiveTimeoutBranch.common_absorber_dominates
#print axioms PositiveTimeoutBranch.reset_iterate_bounds
