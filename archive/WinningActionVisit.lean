module

public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! # Finite-horizon comparison for the winning-action replacement
Conditional intended tuples, actions, stochastic successors, and opposing behavioral
choices can each be branched using finite binary mixtures. The public-history
tree is the one shared by the two plays until the first replacement coin succeeds.
-/

public section

namespace WinningActionVisit

noncomputable section

structure Weight where
  val : ℝ
  nonneg : 0 ≤ val
  le_one : val ≤ 1

def mix (u : Weight) (a b : ℝ) : ℝ := u.val*a + (1-u.val)*b

private theorem mix_mono (u : Weight) {a b c e : ℝ} (ha : a ≤ c) (hb : b ≤ e) :
    mix u a b ≤ mix u c e :=
  add_le_add (mul_le_mul_of_nonneg_left ha u.nonneg)
    (mul_le_mul_of_nonneg_left hb (sub_nonneg.mpr u.le_one))

private theorem mix_same (u : Weight) (a : ℝ) : mix u a a = a := by unfold mix; ring

private theorem mix_cap (u : Weight) {a b c : ℝ} (ha : a ≤ c) (hb : b ≤ c) :
    mix u a b ≤ c := (mix_mono u ha hb).trans_eq (mix_same u c)

inductive Tree (d : ℝ) : ℕ → Type
  | done : Tree d 0
  | chance {n} (u : Weight) (a b : Tree d n) : Tree d n
  | plain {n} (g : Weight) (child : Tree d n) : Tree d (n+1)
  | safe {n} (g changed : Weight) (child : Tree d n) : Tree d (n+1)
  | risky {n} (g h prize changedAverage : Weight) (floor : d ≤ h.val) (child : Tree d n) :
      Tree d (n+1)

/-- Reference total over the remaining stages. At a positive-hazard row, the
current reward is received even if the transition absorbs. -/
def reference {d : ℝ} : {n : ℕ} → Tree d n → ℝ
  | _, .done => 0
  | _, .chance u a b => mix u (reference a) (reference b)
  | _, .plain g t => g.val + reference t
  | _, .safe g _ t => g.val + reference t
  | _, .risky (n := n) g h prize _ _ t => g.val + mix h (n*prize.val) (reference t)

/-- Flipping a safe tuple wins all future stages. At a risky tuple the flipped
play may have any remaining average in the unit interval, including the current stage. -/
def transformed {d : ℝ} (p : Weight) : {n : ℕ} → Tree d n → ℝ
  | _, .done => 0
  | _, .chance u a b => mix u (transformed p a) (transformed p b)
  | _, .plain g t => g.val + transformed p t
  | _, .safe (n := n) g changed t => mix p (changed.val+n) (g.val+transformed p t)
  | _, .risky (n := n) g h prize changed _ t =>
      mix p (((n : ℝ)+1)*changed.val) (g.val+mix h (n*prize.val) (transformed p t))

theorem reference_le {d : ℝ} {n : ℕ} (t : Tree d n) : reference t ≤ n := by
  induction t with
  | done => simp [reference]
  | chance u a b ha hb => exact mix_cap u ha hb
  | plain g t ih => simpa [reference, add_comm] using add_le_add g.le_one ih
  | safe g changed t ih => simpa [reference, add_comm] using add_le_add g.le_one ih
  | @risky n g h prize changed floor t ih =>
    have hb : (n : ℝ)*prize.val ≤ n := by
      simpa only [mul_one] using mul_le_mul_of_nonneg_left prize.le_one (Nat.cast_nonneg (α := ℝ) n)
    simpa [reference, add_comm] using add_le_add g.le_one (mix_cap h hb ih)

/-- The reference hazard at a risky visit pays for the entire possible cost
of the independent replacement coin there. -/
private theorem risky_budget (p h : Weight) {d k N : ℝ}
    (hk : 0 ≤ k) (hN : 0 ≤ N) (hfloor : d ≤ h.val) (hprice : p.val ≤ d*k) :
    mix p N ((1-h.val)*(1+N*k)) ≤ 1+N*k := by
  have hk' := hprice.trans (mul_le_mul_of_nonneg_right hfloor hk)
  have hpay := mul_le_mul_of_nonneg_right hk' hN
  have hpos : 0 ≤ (1-h.val)*(1+N*k) :=
    mul_nonneg (sub_nonneg.mpr h.le_one) (by linarith only [mul_nonneg hN hk])
  have hrest := mul_le_mul_of_nonneg_right (sub_le_self 1 p.nonneg) hpos
  unfold mix
  nlinarith only [hpay, hrest, h.nonneg]

theorem total_comparison {d k : ℝ} (p : Weight) (hk : 0 ≤ k) (hprice : p.val ≤ d*k)
    {n : ℕ} (t : Tree d n) : reference t - transformed p t ≤ 1+(n : ℝ)*k := by
  induction t with
  | done => simp [reference, transformed]
  | chance u a b ha hb =>
    change mix u (reference a) (reference b) - mix u (transformed p a) (transformed p b) ≤ _
    calc
      _ = mix u (reference a-transformed p a) (reference b-transformed p b) := by unfold mix; ring
      _ ≤ _ := mix_cap u ha hb
  | plain g t ih =>
    simp only [reference, transformed, Nat.cast_succ]
    linarith only [ih, hk]
  | @safe n g changed t ih =>
    have hcost : g.val+reference t - (changed.val+n) ≤ 1 := by
      linarith only [g.le_one, changed.nonneg, reference_le t]
    simp only [reference, transformed, Nat.cast_succ]
    calc
      _ = mix p (g.val+reference t-(changed.val+n)) (reference t-transformed p t) := by
        unfold mix; ring
      _ ≤ _ := mix_cap p (hcost.trans (by nlinarith only [mul_nonneg (Nat.cast_nonneg (α := ℝ) n) hk, hk]))
        (by linarith only [ih, hk])
  | @risky n g h prize changed floor t ih =>
    let A := g.val+mix h (n*prize.val) (reference t)
    have hA : A ≤ (n : ℝ)+1 := by
      simpa only [A, reference, Nat.cast_succ] using
        reference_le (Tree.risky g h prize changed floor t)
    have hN : 0 ≤ (n : ℝ)+1 := by linarith only [Nat.cast_nonneg (α := ℝ) n]
    have hcost : A-((n : ℝ)+1)*changed.val ≤ (n : ℝ)+1 :=
      (sub_le_self _ (mul_nonneg hN changed.nonneg)).trans hA
    have hsurv := mul_le_mul_of_nonneg_left
      (show reference t-transformed p t ≤ 1+((n : ℝ)+1)*k by linarith only [ih, hk])
      (sub_nonneg.mpr h.le_one)
    simp only [reference, transformed, Nat.cast_succ]
    calc
      _ = mix p (A-((n : ℝ)+1)*changed.val) ((1-h.val)*(reference t-transformed p t)) := by
        unfold A mix; ring
      _ ≤ _ := (mix_mono p hcost hsurv).trans (risky_budget p h hk hN floor hprice)

/-- The comparison has a single possible lost transition stage and a
horizon-independent price equal to the flip rate divided by the hazard floor. -/
theorem average_comparison {d : ℝ} (p : Weight) (hd : 0 < d) {n : ℕ} (hn : 0 < n)
    (t : Tree d n) : reference t/(n : ℝ) - transformed p t/(n : ℝ) ≤ p.val/d + 1/(n : ℝ) := by
  have hprice : p.val ≤ d*(p.val/d) := by rw [mul_comm, div_mul_cancel₀ _ hd.ne']
  have ht := total_comparison p (div_nonneg p.nonneg hd.le) hprice t
  have hpos : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  rw [← sub_div, div_le_iff₀ hpos, add_mul, div_mul_cancel₀ _ hpos.ne']
  linarith only [ht]

#print axioms reference_le
#print axioms total_comparison
#print axioms average_comparison

end

end WinningActionVisit
