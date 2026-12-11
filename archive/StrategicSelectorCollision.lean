module

public import Mathlib.Data.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith

/-!
# Finite-horizon accounting for a strategic selector

A public history has a payoff, a residual-time-weighted joint cash mass, and a
regret bound. The continuation histories can form any finite set, including
the empty set.
-/

public section

namespace StrategicSelectorCollision

/-- The three conditional quantities at a history. -/
structure Accounts where
  payoff : ℝ
  joint : ℝ
  regret : ℝ

/-- A normalized Bellman row. The live weight is the current safe probability
divided by the remaining horizon. Each child weight already includes the
fraction of the horizon remaining after the current date. -/
structure BellmanRow {H : Type*} (v : H → Accounts) (root : Accounts) where
  children : Finset H
  weight : H → ℝ
  live : ℝ
  solo : ℝ
  joint : ℝ
  selector : ℝ
  weight_nonneg : ∀ h ∈ children, 0 ≤ weight h
  live_nonneg : 0 ≤ live
  solo_nonneg : 0 ≤ solo
  joint_nonneg : 0 ≤ joint
  mass : live + solo + joint + ∑ h ∈ children, weight h = 1
  payoff_eq : root.payoff = live * (-3 * selector) +
    solo * (1 / 2 - 9 * selector / 2) + 2 * joint +
    ∑ h ∈ children, weight h * (v h).payoff
  joint_eq : root.joint = joint + ∑ h ∈ children, weight h * (v h).joint
  regret_ge : ∑ h ∈ children, weight h * (v h).regret ≤ root.regret
  upper : root.payoff ≤ 1 / 2 + 3 * root.joint / 2
  lower : 1 - 3 * selector - root.regret ≤ root.payoff

/-- The affine invariant used in the backward induction. -/
def Bound (q : Accounts) : Prop :=
  q.payoff + 1 / 8 ≤ 51 / 4 * q.joint + 15 / 2 * q.regret

/-- A finite weighted Bellman row preserves the bound. -/
theorem bellman_step {H : Type*} {v : H → Accounts} {q : Accounts}
    (row : BellmanRow v q) (child : ∀ h ∈ row.children, Bound (v h)) : Bound q :=
  if small : 3 * q.joint / 2 + q.regret ≤ 1 / 12 then
    have selector : 5 / 36 ≤ row.selector := by linarith only [row.upper, row.lower, small]
    have livePay : -3 * row.selector ≤ -(1 / 8) := by linarith only [selector]
    have soloPay : 1 / 2 - 9 * row.selector / 2 ≤ -(1 / 8) := by linarith only [selector]
    have aggregate :
        (∑ h ∈ row.children, row.weight h * (v h).payoff) +
          (1 / 8) * (∑ h ∈ row.children, row.weight h) ≤
        (51 / 4) * (∑ h ∈ row.children, row.weight h * (v h).joint) +
          (15 / 2) * (∑ h ∈ row.children, row.weight h * (v h).regret) := by
      simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_le_sum fun h hh ↦ by
        linarith only [mul_le_mul_of_nonneg_left (child h hh) (row.weight_nonneg h hh)]
    show q.payoff + 1 / 8 ≤ _ by
      linarith only [row.mass, row.payoff_eq, row.joint_eq, row.regret_ge, row.joint_nonneg,
        mul_le_mul_of_nonneg_left livePay row.live_nonneg,
        mul_le_mul_of_nonneg_left soloPay row.solo_nonneg, aggregate]
  else
    show q.payoff + 1 / 8 ≤ _ by linarith only [row.upper, lt_of_not_ge small]

/-- Backward induction on any public-history system of finite height. At a leaf
the child bounds in the Bellman step hold vacuously. -/
theorem history_bound {H : Type*} (v : H → Accounts) (rows : ∀ h, BellmanRow v (v h))
    (height : H → ℕ) (decreases : ∀ h k, k ∈ (rows h).children → height k < height h)
    (h : H) : Bound (v h) :=
  (measure height).wf.induction h fun h ih ↦
    bellman_step (rows h) fun k hk ↦ ih k (decreases h k hk)

/-- Individual rationality at the root and its regret budget yield an explicit
lower bound on joint cash mass and regret tolerance. -/
theorem root_inequality {q : Accounts} {r : ℝ} (bound : Bound q)
    (floor : -q.regret ≤ q.payoff) (budget : q.regret ≤ 5 * r) :
    1 ≤ 102 * q.joint + 340 * r := by
  linarith only [show q.payoff + 1 / 8 ≤ _ from bound, floor, budget]

#print axioms bellman_step
#print axioms history_bound
#print axioms root_inequality

end StrategicSelectorCollision
