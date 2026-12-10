module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Order.Compact
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-!
# Early exit from a condition on limiting occupation measures

The finite coordinates represent state-action occupations. Finite-horizon cooperative
feasibility is a parameter, allowing the feasible family to depend on the initial state.
Its limits are defined using feasible occupations at horizons tending to infinity.
The horizon indexed by n in the calendar result is n + 1. Dates start at zero.
-/

@[expose] public section
namespace FastExit
open Filter Topology Finset
noncomputable section

variable {E I : Type} [Fintype E]

def score (r x : E → ℝ) : ℝ := ∑ e, r e * x e

theorem continuous_score (r : E → ℝ) : Continuous (score r) :=
  continuous_finsetSum _ fun e _ ↦ continuous_const.mul (continuous_apply e)

/-- All attainable limits of cooperative finite-horizon occupations for one initial state. -/
def FeasibleLimit (feasible : ℕ → (E → ℝ) → Prop) (x : E → ℝ) : Prop :=
  ∃ (h : ℕ → ℕ) (z : ℕ → E → ℝ),
    Tendsto h atTop atTop ∧ (∀ k, feasible (h k) (z k)) ∧ Tendsto z atTop (𝓝 x)

/-- Lower bounds on every player's average reward pass to every subsequential limit.
Under the structural condition they force live occupation to vanish along the full sequence. -/
theorem live_vanishes (feasible : ℕ → (E → ℝ) → Prop) (r : I → E → ℝ)
    (live : E → ℝ) (m : I → ℝ) (x : ℕ → E → ℝ) (err : ℕ → ℝ)
    (hfeas : ∀ n, feasible n (x n)) (hbox : ∀ n e, x n e ∈ Set.Icc (0 : ℝ) 1)
    (herr : Tendsto err atTop (𝓝 0)) (hpay : ∀ n i, m i - err n ≤ score (r i) (x n))
    (hstructure : ∀ z, FeasibleLimit feasible z →
      (∀ i, m i ≤ score (r i) z) → score live z = 0) :
    Tendsto (fun n ↦ score live (x n)) atTop (𝓝 0) := by
  apply tendsto_of_subseq_tendsto
  intro ns hns
  let K := Set.Icc (fun _ : E ↦ (0 : ℝ)) (fun _ : E ↦ (1 : ℝ))
  have hK (k : ℕ) : x (ns k) ∈ K := ⟨fun e ↦ (hbox _ e).1, fun e ↦ (hbox _ e).2⟩
  obtain ⟨z, _, φ, hφ, hz⟩ := isCompact_Icc.tendsto_subseq hK
  have hlim := hns.comp hφ.tendsto_atTop
  have hf : FeasibleLimit feasible z :=
    ⟨ns ∘ φ, (fun k ↦ x (ns k)) ∘ φ, hlim, fun _ ↦ hfeas _, hz⟩
  have hzpay (i : I) : m i ≤ score (r i) z := by
    have low := (tendsto_const_nhds (x := m i)).sub (herr.comp hlim)
    simpa using le_of_tendsto_of_tendsto' low ((continuous_score (r i)).continuousAt.tendsto.comp hz)
      (fun k ↦ hpay (ns (φ k)) i)
  refine ⟨φ, ?_⟩
  rw [← hstructure z hf hzpay]
  exact (continuous_score live).continuousAt.tendsto.comp hz

/-- An explicit common cutoff at a square root of the live-occupation envelope. -/
def cutoff (N : ℕ) (a : ℝ) : ℕ := max 1 ⌈(N : ℝ) * √a⌉₊

theorem cutoff_bounds {N : ℕ} (hN : 0 < N) {a : ℝ} (ha : a ∈ Set.Icc (0 : ℝ) 1) :
    0 < cutoff N a ∧ cutoff N a ≤ N ∧
    (N : ℝ) * √a ≤ (cutoff N a : ℝ) ∧ (cutoff N a : ℝ) ≤ (N : ℝ) * √a + 1 := by
  have hn : 0 ≤ (N : ℝ) * √a := by positivity
  have hs : √a ≤ 1 := Real.sqrt_le_one.mpr ha.2
  refine ⟨lt_of_lt_of_le Nat.zero_lt_one (le_max_left _ _),
    max_le (by omega) (Nat.ceil_le.mpr ?_), ?_, ?_⟩
  · simpa using mul_le_mul_of_nonneg_left hs (Nat.cast_nonneg N)
  · exact (Nat.le_ceil _).trans (Nat.cast_le.mpr (le_max_right _ _))
  · unfold cutoff
    rw [Nat.cast_max, max_le_iff, Nat.cast_one]
    exact ⟨by linarith, (Nat.ceil_lt_add_one hn).le⟩

/-- For absorbing play the timeout probability decreases in the date. Its sum is
the expected truncated time live. A single envelope bounds every such survival curve. -/
theorem timeout_bound {N : ℕ} (hN : 0 < N) {a : ℝ} (ha : a ∈ Set.Icc (0 : ℝ) 1)
    (surv : ℕ → ℝ) (hm : Antitone surv) (hn : ∀ t, 0 ≤ surv t)
    (hexp : ∑ t ∈ range N, surv t ≤ (N : ℝ) * a) :
    surv (cutoff N a) ≤ √a := by
  let T := cutoff N a
  obtain ⟨hT, hTN, hsT, _⟩ := cutoff_bounds hN ha
  have hpre : (T : ℝ) * surv T ≤ ∑ t ∈ range T, surv t := by
    simpa using sum_le_sum (s := range T) (f := fun _ ↦ surv T) (g := surv)
      (fun _ ht ↦ hm (mem_range.mp ht).le)
  have htotal := (hpre.trans (sum_le_sum_of_subset_of_nonneg (range_mono hTN)
    (fun t _ _ ↦ hn t))).trans hexp
  change surv T ≤ √a
  by_contra! hbad
  have hstrict := mul_lt_mul_of_pos_left hbad (show (0 : ℝ) < T by exact_mod_cast hT)
  have hsq := mul_le_mul_of_nonneg_right hsT (Real.sqrt_nonneg a)
  rw [mul_assoc, ← sq, Real.sq_sqrt ha.1] at hsq
  linarith

/-- Stagewise live mass sums to the expected truncated time. Aggregating any finite
collection of state-action coordinates before or after the averaging gives the same mass. -/
theorem stage_occupation (N : ℕ) (z : ℕ → E → ℝ) (live : E → ℝ) :
    score live (fun e ↦ (∑ t ∈ range N, z t e) / N) =
      (∑ t ∈ range N, score live (z t)) / N := by
  simp only [score, div_eq_mul_inv, ← mul_assoc, ← sum_mul, mul_sum]
  rw [sum_comm]

/-- A vanishing common envelope gives a single sublinear calendar cutoff, at which
the honest timeout vanishes from each initial state. -/
theorem early_calendar {S : Type} (a : ℕ → ℝ) (ha : ∀ n, a n ∈ Set.Icc (0 : ℝ) 1)
    (hz : Tendsto a atTop (𝓝 0)) (surv : S → ℕ → ℕ → ℝ)
    (hm : ∀ s n, Antitone (surv s n)) (hn : ∀ s n t, 0 ≤ surv s n t)
    (he : ∀ s n, ∑ t ∈ range (n+1), surv s n t ≤ ((n:ℝ)+1) * a n) :
    ∃ T : ℕ → ℕ, (∀ n, 0 < T n ∧ T n ≤ n+1) ∧
      Tendsto (fun n ↦ (T n : ℝ) / ((n:ℝ)+1)) atTop (𝓝 0) ∧
      ∀ s, Tendsto (fun n ↦ surv s n (T n)) atTop (𝓝 0) := by
  let T (n : ℕ) := cutoff (n+1) (a n)
  have hb n := cutoff_bounds (N := n+1) (Nat.zero_lt_succ n) (ha n)
  have hs : Tendsto (fun n ↦ √(a n)) atTop (𝓝 0) := by
    simpa [Function.comp_def] using (Real.continuous_sqrt.tendsto 0).comp hz
  refine ⟨T, fun n ↦ ⟨(hb n).1, (hb n).2.1⟩, ?_, ?_⟩
  · apply squeeze_zero (fun n ↦ by positivity) _ (show
      Tendsto (fun n : ℕ ↦ √(a n) + 1 / ((n:ℝ)+1)) atTop (𝓝 0) by
        simpa using hs.add tendsto_one_div_add_atTop_nhds_zero_nat)
    intro n
    have hp : 0 < (n:ℝ)+1 := by positivity
    apply (div_le_iff₀ hp).mpr
    rw [add_mul, div_mul_cancel₀ _ hp.ne', mul_comm]
    simpa [T] using (hb n).2.2.2
  · intro s
    apply squeeze_zero (fun n ↦ hn s n (T n)) _ hs
    intro n
    exact timeout_bound (Nat.zero_lt_succ n) (ha n) _ (hm s n) (hn s n) (by simpa using he s n)


/-- Occupation of the n+1 stages in row n of a triangular array of stage laws. -/
def occupation (z : ℕ → ℕ → E → ℝ) (n : ℕ) (e : E) : ℝ :=
  (∑ t ∈ range (n+1), z n t e) / ((n:ℝ) + 1)

/-- The structural hypothesis, imposed for each initial state, gives one early
calendar for all of them. The stage laws, which may vary with the initial state and
horizon, supply the survival curves by evaluation of the prescribed live indicator. -/
theorem common_calendar_of_occupations {S : Type} [Fintype S]
    (z : S → ℕ → ℕ → E → ℝ) (live : E → ℝ) (r : I → E → ℝ)
    (feasible : S → ℕ → (E → ℝ) → Prop) (m : S → I → ℝ) (err : S → ℕ → ℝ)
    (hfeas : ∀ s n, feasible s n (occupation (z s) n))
    (hbox : ∀ s n e, occupation (z s) n e ∈ Set.Icc (0 : ℝ) 1)
    (herr : ∀ s, Tendsto (err s) atTop (𝓝 0))
    (hpay : ∀ s n i, m s i - err s n ≤ score (r i) (occupation (z s) n))
    (hstructure : ∀ s x, FeasibleLimit (feasible s) x →
      (∀ i, m s i ≤ score (r i) x) → score live x = 0)
    (hprob : ∀ s n t, score live (z s n t) ∈ Set.Icc (0 : ℝ) 1)
    (habs : ∀ s n, Antitone (fun t ↦ score live (z s n t))) :
    ∃ T : ℕ → ℕ, (∀ n, 0 < T n ∧ T n ≤ n+1) ∧
      Tendsto (fun n ↦ (T n : ℝ) / ((n:ℝ)+1)) atTop (𝓝 0) ∧
      ∀ s, Tendsto (fun n ↦ score live (z s n (T n))) atTop (𝓝 0) := by
  classical
  let d (s : S) (n : ℕ) := score live (occupation (z s) n)
  have hd (s : S) : Tendsto (d s) atTop (𝓝 0) :=
    live_vanishes _ r live _ _ _ (hfeas s) (hbox s) (herr s) (hpay s) (hstructure s)
  have hsum (s : S) (n : ℕ) : ∑ t ∈ range (n+1), score live (z s n t) =
      ((n:ℝ)+1) * d s n := by
    have hi : d s n = (∑ t ∈ range (n+1), score live (z s n t)) / ((n:ℝ)+1) := by
      change score live (fun e ↦ (∑ t ∈ range (n+1), z s n t e) / ((n:ℝ)+1)) = _
      simpa using stage_occupation (n+1) (z s n) live
    rw [hi, mul_div_cancel₀ _ (by positivity : (n:ℝ)+1 ≠ 0)]
  have hd01 (s : S) (n : ℕ) : d s n ∈ Set.Icc (0 : ℝ) 1 := by
    have hp : 0 < (n:ℝ) + 1 := by positivity
    have hlo := sum_nonneg (s := range (n+1)) (fun t _ ↦ (hprob s n t).1)
    have hhi := sum_le_sum (s := range (n+1)) (fun t _ ↦ (hprob s n t).2)
    rw [hsum] at hlo hhi
    exact ⟨nonneg_of_mul_nonneg_right hlo hp,
      (le_of_mul_le_mul_left (show ((n:ℝ)+1)*d s n ≤ ((n:ℝ)+1)*1 by simpa using hhi) hp)⟩
  let a (n : ℕ) := min 1 (∑ s, d s n)
  have hsumlim : Tendsto (fun n ↦ ∑ s, d s n) atTop (𝓝 0) := by
    simpa using tendsto_finsetSum univ (fun s _ ↦ hd s)
  have ha : Tendsto a atTop (𝓝 0) := by
    simpa [a] using (tendsto_const_nhds (x := (1:ℝ))).min hsumlim
  apply early_calendar a (fun n ↦ ⟨le_min zero_le_one
    (sum_nonneg (fun s _ ↦ (hd01 s n).1)), min_le_left _ _⟩) ha
    (fun s n t ↦ score live (z s n t)) habs (fun s n t ↦ (hprob s n t).1)
  intro s n
  rw [hsum]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact le_min (hd01 s n).2 (single_le_sum (fun j _ ↦ (hd01 j n).1) (mem_univ s))

end
end FastExit

#print axioms FastExit.live_vanishes
#print axioms FastExit.stage_occupation
#print axioms FastExit.cutoff_bounds
#print axioms FastExit.timeout_bound
#print axioms FastExit.early_calendar

#print axioms FastExit.common_calendar_of_occupations
