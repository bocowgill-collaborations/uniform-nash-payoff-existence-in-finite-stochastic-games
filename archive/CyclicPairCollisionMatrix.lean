import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-! # Complementarity for three cyclically linked pairs

A singleton pays minus one to its partner and three quarters to each member of the
next pair. Each slack below is four times its row in the singleton payoff matrix.
The result concerns this matrix. The stopping and absorption arguments are separate.
-/

namespace CyclicPairCollisionMatrix

/-- A nonnegative complementary input to this six-player singleton matrix is zero. -/
theorem r0 (a b c d e f : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f)
    (sa : 0 ≤ 3 * (e + f) - 4 * b) (sb : 0 ≤ 3 * (e + f) - 4 * a)
    (sc : 0 ≤ 3 * (a + b) - 4 * d) (sd : 0 ≤ 3 * (a + b) - 4 * c)
    (se : 0 ≤ 3 * (c + d) - 4 * f) (sf : 0 ≤ 3 * (c + d) - 4 * e)
    (ca : a = 0 ∨ 3 * (e + f) - 4 * b = 0) (cb : b = 0 ∨ 3 * (e + f) - 4 * a = 0)
    (cc : c = 0 ∨ 3 * (a + b) - 4 * d = 0) (cd : d = 0 ∨ 3 * (a + b) - 4 * c = 0)
    (ce : e = 0 ∨ 3 * (c + d) - 4 * f = 0) (cf : f = 0 ∨ 3 * (c + d) - 4 * e = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ e = 0 ∧ f = 0 := by
  grind

#print axioms r0

end CyclicPairCollisionMatrix
