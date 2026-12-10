module

public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

namespace PublicHistoryTagging

/-- The other-player and chance factors of a prescribed public history bound
its probability under every unilateral replacement of the mover factors. -/
theorem leaf_bonus_bound (own others honest deviating bonus : ℝ)
    (hown : 0 < own) (hhonest : honest = own * others)
    (hdev : deviating ≤ others) (hbonus : 0 ≤ bonus) :
    (deviating - honest) * bonus ≤ honest * bonus * (1 / own - 1) := by
  have hprob : deviating ≤ honest / own :=
    (le_div_iff₀ hown).2 (by
      rw [hhonest, mul_comm deviating own]
      exact mul_le_mul_of_nonneg_left hdev hown.le)
  calc
    (deviating - honest) * bonus ≤ (honest / own - honest) * bonus :=
      mul_le_mul_of_nonneg_right (sub_le_sub_right hprob honest) hbonus
    _ = honest * bonus * (1 / own - 1) := by
      simp only [div_eq_mul_inv, one_mul]
      ring

/-- When all bonus is gated by one's own root action, conditioning the root
action on that gate gives a lower bound on the gain with old regret `ε`. -/
theorem gate_gain (p yes no honest bonus ε : ℝ) (hp : 0 < p) (hp1 : p ≤ 1)
    (hmean : honest = p * yes + (1 - p) * no) (hregret : no ≤ honest + ε) :
    (1 - p) * (bonus - ε) / p ≤ (yes + bonus / p) - (honest + bonus) := by
  have hscaled := mul_le_mul_of_nonneg_left hregret (sub_nonneg.mpr hp1)
  apply (div_le_iff₀ hp).2
  calc
    (1 - p) * (bonus - ε) ≤ p * (yes - honest) + (1 - p) * bonus := by
      nlinarith [hmean, hscaled]
    _ = ((yes + bonus / p) - (honest + bonus)) * p := by
      field_simp [ne_of_gt hp]
      ring

/-- The two incompatible route adjustments each target one of the disjoint
eligible histories, and their maximal gain bounds half of total progress. -/
theorem two_recipient_gain (massA massB : ℝ) :
    (massA + massB) / 2 ≤
      max ((4 * massA - (massA + massB)) / 2) ((4 * massB - (massA + massB)) / 2) := by
  have ha := le_max_left ((4 * massA - (massA + massB)) / 2)
    ((4 * massB - (massA + massB)) / 2)
  have hb := le_max_right ((4 * massA - (massA + massB)) / 2)
    ((4 * massB - (massA + massB)) / 2)
  linarith

end PublicHistoryTagging

#print axioms PublicHistoryTagging.leaf_bonus_bound
#print axioms PublicHistoryTagging.gate_gain
#print axioms PublicHistoryTagging.two_recipient_gain
