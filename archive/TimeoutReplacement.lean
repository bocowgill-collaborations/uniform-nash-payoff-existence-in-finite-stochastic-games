module

public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith

@[expose] public section

namespace TimeoutReplacement

/-- An improved child lowers the total timeout probability if the parent
reaches it with positive probability. -/
theorem timeout_decreases (q p child : ℝ) (hp : 0 < p) (hc : child < 1) :
    q - p * (1 - child) < q := by
  exact sub_lt_self _ (mul_pos hp (sub_pos.mpr hc))

/-- A gain larger than the old regret after replacing a single timeout
requires a positive continuation surplus and a larger deviating endpoint
probability. -/
theorem unilateral_endpoint_gain (base oldRegret surplus honest deviating gain : ℝ)
    (hbase : base ≤ oldRegret) (hs : 0 ≤ surplus) (hgain : oldRegret < gain)
    (hnew : gain = base + (deviating - honest) * surplus) :
    0 < surplus ∧ honest < deviating := by
  have hprod : 0 < (deviating - honest) * surplus := by linarith
  have hpos : 0 < surplus := by
    rcases hs.eq_or_lt with e | h
    · rw [← e, mul_zero] at hprod
      exact (lt_irrefl _ hprod).elim
    · exact h
  exact ⟨hpos, sub_pos.mp (pos_of_mul_pos_left hprod hs)⟩

end TimeoutReplacement

#print axioms TimeoutReplacement.timeout_decreases
#print axioms TimeoutReplacement.unilateral_endpoint_gain
