module

public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

namespace NegligibleSupportProbes

/-- Replacing the marked probability leaves the ordinary comparison plus a small score. -/
theorem activation_comparison (k pi t b loss oldMarked actualMarked : ℝ)
    (hprob : k * (1 - pi) + t = 1) :
    k * (b - loss - pi * oldMarked) + t * actualMarked - b =
      -k * loss + t * (actualMarked - b) - k * pi * (oldMarked - b) := by
  nlinarith [congrArg (fun z : ℝ ↦ b * z) hprob]

/-- The incumbent conditional payoff exactly restores the original rival comparison. -/
theorem incumbent_tie (t alpha u marked : ℝ) (hweight : (1 - t) * alpha = t) :
    (1 - t) * (u + alpha * (u - marked)) + t * marked = u := by
  nlinarith [congrArg (fun z : ℝ ↦ (u - marked) * z) hweight]

/-- A fixed marked improvement is worthwhile exactly at the stated incumbent cost. -/
theorem incumbent_price_equiv {alpha rOld rNew rMarked : ℝ} (ha : 0 ≤ alpha) :
    (rNew + alpha * rMarked) / (1 + alpha) < rOld ↔
      rNew < rOld + alpha * (rOld - rMarked) := by
  rw [div_lt_iff₀ (by linarith : 0 < 1 + alpha)]
  constructor <;> intro h <;> linarith

/-- The two exact supported comparisons force the adverse timeout slope. -/
theorem adverse_menu_price (t rA rB : ℝ)
    (hA : (1 - t) * ((5 / 4 : ℝ) * (1 - rA)) + 4 * t = 1)
    (hB : (1 - t) * ((5 / 2 : ℝ) * (1 - rB)) - 2 * t = 1) :
    (1 - t) * ((rA + rB) / 2) = 2 / 5 + t / 5 := by
  linarith

end NegligibleSupportProbes

#print axioms NegligibleSupportProbes.activation_comparison
#print axioms NegligibleSupportProbes.incumbent_tie
#print axioms NegligibleSupportProbes.incumbent_price_equiv
#print axioms NegligibleSupportProbes.adverse_menu_price
