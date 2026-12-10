module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

namespace CheaperStateFloorEnvelope

/-- One step of the square-budget estimate for a nonnegative envelope. -/
theorem snell_square_step {z nextMean nextSquare loss cap : ℝ}
    (hz : z ≤ cap) (hloss : 0 ≤ loss) (hmean : nextMean = z - loss) :
    nextSquare - 2 * z * nextMean + z ^ 2 ≤
      nextSquare - z ^ 2 + 2 * cap * loss := by
  rw [hmean]
  nlinarith [mul_nonneg (sub_nonneg.mpr hz) hloss]

/-- A mixture of public stopping rules has density bounded by its total mass. -/
theorem floor_density_bound {I : Type} [Fintype I] (weight exercise : I → ℝ) (K : ℝ)
    (hw : ∀ i, 0 ≤ weight i) (he : ∀ i, exercise i ≤ 1) (hK : (∑ i, weight i) ≤ K) :
    (∑ i, weight i * exercise i) ≤ K := by
  calc
    (∑ i, weight i * exercise i) ≤ ∑ i, weight i := by
      exact Finset.sum_le_sum fun i _ ↦ by
        simpa only [mul_one] using mul_le_mul_of_nonneg_left (he i) (hw i)
    _ ≤ K := hK

/-- The frozen-branch fixture cannot beat its true source minimum at vanishing regret. -/
theorem action_floor_source_bound {q u pB rowRegret columnRegret : ℝ}
    (hu : u ≤ 1 / 4 + (3 / 4) * q) (hrow : 1 / 2 - pB / 4 ≤ u + rowRegret)
    (hcolumn : pB ≤ columnRegret) :
    1 / 3 - (4 / 3) * rowRegret - columnRegret / 3 ≤ q := by
  linarith

/-- A deviant action's projection energy vanishes with its honest probability. -/
theorem rare_action_variance (t : ℝ) :
    t * ((1 - t) / 4) ^ 2 + (1 - t) * (-(t / 4)) ^ 2 = t * (1 - t) / 16 := by
  ring

/-- Near contact at the old reference bounds the stopping-rule mass on slack floors. -/
theorem floor_slack_mass {gamma error positive negative mass slack : ℝ}
    (hcert : -(gamma + error) ≤ positive - negative)
    (hpos : positive ≤ error) (hneg : slack * mass ≤ negative) :
    slack * mass ≤ gamma + 2 * error := by
  linarith

end CheaperStateFloorEnvelope

#print axioms CheaperStateFloorEnvelope.snell_square_step
#print axioms CheaperStateFloorEnvelope.floor_density_bound
#print axioms CheaperStateFloorEnvelope.action_floor_source_bound
#print axioms CheaperStateFloorEnvelope.rare_action_variance
#print axioms CheaperStateFloorEnvelope.floor_slack_mass
