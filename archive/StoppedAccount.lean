module

public import Mathlib.Probability.Martingale.Convergence
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.Analysis.Asymptotics.SpecificAsymptotics
public import Mathlib.Data.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-!
# A first-exit estimate for finite-branching public histories

A node is a reverse list of past public observations. A branch can record the
joint action and the next state. The transition probabilities may depend on the
whole public history and on the choice of unilateral deviation. The estimate
applies to each such kernel with the same constants.
-/

@[expose] public section

open Finset
namespace StoppedAccount

noncomputable section
variable {A : Type} [Fintype A]

abbrev Node (A : Type) := List A
abbrev Reward (A : Type) := Node A → A → ℝ

/-- Conditional transition probabilities at each public history. -/
structure Law (A : Type) [Fintype A] where
  prob : Node A → A → ℝ
  nonneg : ∀ h a, 0 ≤ prob h a
  total : ∀ h, ∑ a, prob h a = 1

def avg (K : Law A) (h : Node A) (f : A → ℝ) : ℝ := ∑ a, K.prob h a * f a

theorem avg_mono (K : Law A) (h : Node A) {f g : A → ℝ} (hf : ∀ a, f a ≤ g a) :
    avg K h f ≤ avg K h g :=
  sum_le_sum fun a _ ↦ mul_le_mul_of_nonneg_left (hf a) (K.nonneg h a)

@[simp] theorem avg_const (K : Law A) (h : Node A) (x : ℝ) : avg K h (fun _ ↦ x) = x := by
  simp [avg, ← sum_mul, K.total]

theorem avg_add (K : Law A) (h : Node A) (f g : A → ℝ) :
    avg K h (fun a ↦ f a + g a) = avg K h f + avg K h g := by simp [avg, mul_add, sum_add_distrib]

theorem avg_scale (K : Law A) (h : Node A) (c : ℝ) (f : A → ℝ) :
    avg K h (fun a ↦ c * f a) = c * avg K h f := by
  simp only [avg, Finset.mul_sum]
  apply sum_congr rfl
  intro a _
  ring

/-- Expected total reward over the next n stages. -/
def total (K : Law A) (g : Reward A) : ℕ → Node A → ℝ
  | 0, _ => 0
  | n+1, h => avg K h (fun a ↦ g h a + total K g n (a::h))

/-- Cumulative realized rewards in excess of the account at the beginning of each stage. -/
def surplus (g : Reward A) (D : Node A → ℝ) : Node A → ℝ
  | [] => 0
  | a::h => surplus g D h + g h a - D h

/-- An alarm can also arise from another player's test or an independent public criterion. -/
def alarm (g : Reward A) (D : Node A → ℝ) (other : Node A → Prop) (C η : ℝ) (h : Node A) : Prop :=
  C + η * h.length < surplus g D h ∨ other h

/-- No strict ancestor has raised an alarm. This includes the alarm node itself
when it is the first alarm. -/
def clear (stop : Node A → Prop) : Node A → Prop
  | [] => True
  | _::h => clear stop h ∧ ¬stop h

open scoped Classical in
/-- Expected account at depth n, frozen at its value at the first exit. -/
def stopped (K : Law A) (stop : Node A → Prop) (D : Node A → ℝ) : ℕ → Node A → ℝ
  | 0, h => D h
  | n+1, h => if stop h then D h else avg K h (fun a ↦ stopped K stop D n (a::h))

open scoped Classical in
/-- Probability that the first alarm up through depth n carries a wrong label. -/
def wrongProb (K : Law A) (stop wrong : Node A → Prop) : ℕ → Node A → ℝ
  | 0, h => if stop h ∧ wrong h then 1 else 0
  | n+1, h => if stop h then (if wrong h then 1 else 0) else
      avg K h (fun a ↦ wrongProb K stop wrong n (a::h))

/-- With terminal response values at each history, pasting any choice of
continuation responses after the current random move turns their weighted
average into a feasible response value. Taking suprema gives the one-step
supermartingale inequality without assuming attainment at any child. -/
theorem sup_response_step (K : Law A) (V : Node A → Set ℝ) (h : Node A)
    (hne : ∀ a, (V (a::h)).Nonempty) (hb : BddAbove (V h))
    (paste : ∀ x : A → ℝ, (∀ a, x a ∈ V (a::h)) → avg K h x ∈ V h) :
    avg K h (fun a ↦ sSup (V (a::h))) ≤ sSup (V h) := by
  classical
  by_contra! hj
  let ε := (avg K h (fun a ↦ sSup (V (a::h))) - sSup (V h))/2
  have he : 0 < ε := by dsimp [ε]; linarith
  choose x hx hclose using fun a ↦ exists_lt_of_lt_csSup (hne a)
    (show sSup (V (a::h)) - ε < sSup (V (a::h)) by linarith)
  have hval := le_csSup hb (paste x hx)
  have edge (a : A) : sSup (V (a::h)) ≤ x a + ε := by linarith only [hclose a]
  have hav := avg_mono K h edge
  conv_rhs at hav => rw [avg_add, avg_const]
  dsimp [ε] at hav
  linarith

theorem stopped_supermartingale (K : Law A) (stop : Node A → Prop) (D : Node A → ℝ)
    (hstep : ∀ h, clear stop h → ¬stop h → avg K h (fun a ↦ D (a::h)) ≤ D h)
    (n : ℕ) (h : Node A) (hc : clear stop h) : stopped K stop D n h ≤ D h := by
  classical
  induction n generalizing h with
  | zero => exact le_rfl
  | succ n ih =>
    rw [stopped]
    split
    · exact le_rfl
    · rename_i ha
      exact (avg_mono K h (fun a ↦ ih (a::h) ⟨hc,ha⟩)).trans (hstep h hc ha)

theorem wrong_nonneg (K : Law A) (stop wrong : Node A → Prop) (n : ℕ) (h : Node A) :
    0 ≤ wrongProb K stop wrong n h := by
  classical
  induction n generalizing h with
  | zero => simp only [wrongProb]; split <;> norm_num
  | succ n ih =>
    rw [wrongProb]
    split
    · split <;> norm_num
    · exact (avg_const K h 0).symm.le.trans (avg_mono K h (fun a ↦ ih (a::h)))

open scoped Classical in
theorem wrong_at_exit (K : Law A) (stop wrong : Node A → Prop) (n : ℕ) {h : Node A}
    (hs : stop h) : wrongProb K stop wrong n h = (if wrong h then 1 else 0) := by
  classical
  cases n <;> simp [wrongProb, hs]

omit [Fintype A] in
/-- A single stage overshoots the affine alarm barrier by at most 2M. -/
theorem overshoot (g : Reward A) (D : Node A → ℝ) (other : Node A → Prop)
    {M C η : ℝ} (hM : 0 ≤ M) (hC : 0 ≤ C) (hη : 0 ≤ η)
    (hg : ∀ h a, g h a ≤ M) (hd : ∀ h, -M ≤ D h) (h : Node A)
    (hc : clear (alarm g D other C η) h) :
    surplus g D h ≤ C + η * h.length + 2*M := by
  cases h with
  | nil => simpa [surplus] using (by linarith : 0 ≤ C + 2*M)
  | cons a h =>
    have hh : surplus g D h ≤ C + η * h.length := le_of_not_gt (fun he ↦ hc.2 (Or.inl he))
    simp only [surplus, List.length_cons, Nat.cast_add, Nat.cast_one]
    linarith [hg h a, hd h]

theorem total_upper (K : Law A) (g : Reward A) (M : ℝ) (hg : ∀ h a, g h a ≤ M)
    (n : ℕ) (h : Node A) : total K g n h ≤ (n:ℝ)*M := by
  induction n generalizing h with
  | zero => simp [total]
  | succ n ih =>
    rw [total]
    calc
      _ ≤ avg K h (fun _ ↦ M + (n:ℝ)*M) := avg_mono K h (fun a ↦ add_le_add (hg h a) (ih (a::h)))
      _ = _ := by rw [avg_const, Nat.cast_succ]; ring

/-- At a correct first exit, punishment limits the next L-stage total relative to
the account at the exit node. The additive allowance also covers short horizons. -/
def Punishes (K : Law A) (g : Reward A) (D : Node A → ℝ) (stop wrong : Node A → Prop)
    (ρ B : ℝ) : Prop :=
  ∀ h, clear stop h → stop h → ¬wrong h → ∀ L : ℕ,
    total K g L h ≤ (L:ℝ)*(D h + ρ) + B

/-- First-exit estimate at any viable public prefix. The account is frozen at
the current node's value on the first alarm. The continuation error on wrong labels
is charged only in proportion to their probability before the horizon. -/
theorem prefix_estimate (K : Law A) (g : Reward A) (D : Node A → ℝ)
    (other wrong : Node A → Prop) {M C η ρ B : ℝ}
    (hM : 0 ≤ M) (hC : 0 ≤ C) (hη : 0 ≤ η) (hρ : 0 ≤ ρ) (hB : 0 ≤ B)
    (hg : ∀ h a, g h a ≤ M) (hd : ∀ h, -M ≤ D h)
    (hstep : ∀ h, clear (alarm g D other C η) h → ¬alarm g D other C η h →
      avg K h (fun a ↦ D (a::h)) ≤ D h)
    (hp : Punishes K g D (alarm g D other C η) wrong ρ B)
    (n : ℕ) (h : Node A) (hc : clear (alarm g D other C η) h) :
    total K g n h ≤ (n:ℝ)*D h + (C + η * (h.length + (n:ℝ)) + 2*M - surplus g D h)
      + ρ*n + B + 2*M*n * wrongProb K (alarm g D other C η) wrong n h := by
  classical
  let stop := alarm g D other C η
  have hb := overshoot g D other hM hC hη hg hd h hc
  induction n generalizing h with
  | zero =>
    simp only [total, Nat.cast_zero, zero_mul, add_zero, mul_zero, zero_add]
    linarith
  | succ n ih =>
    by_cases hs : stop h
    · rw [wrong_at_exit _ _ _ _ hs]
      by_cases hw : wrong h
      · rw [if_pos hw, mul_one]
        have ht := total_upper K g M hg (n+1) h
        have hn : 0 ≤ ((n+1:ℕ):ℝ) := Nat.cast_nonneg _
        nlinarith only [ht, hb, hB, mul_nonneg hn (sub_nonneg.mpr (hd h)), mul_nonneg hn hρ,
          mul_nonneg hn hη]
      · rw [if_neg hw, mul_zero]
        have ht := hp h hc hs hw (n+1)
        have hn : 0 ≤ ((n+1:ℕ):ℝ) := Nat.cast_nonneg _
        nlinarith only [ht, hb, mul_nonneg hn hη]
    · have child (a : A) : clear stop (a::h) := ⟨hc,hs⟩
      let c := D h + C + η * ((h.length:ℝ) + (n:ℝ) + 1) + 2*M - surplus g D h + ρ*n + B
      let u := fun a : A ↦ wrongProb K stop wrong n (a::h)
      have edge (a : A) : g h a + total K g n (a::h) ≤ (n:ℝ)*D (a::h) + c + (2*M*n)*u a := by
        have hi := ih (a::h) (child a) (overshoot g D other hM hC hη hg hd (a::h) (child a))
        simp only [List.length_cons, Nat.cast_succ, surplus] at hi
        dsimp [c,u,stop]
        linarith only [hi]
      have hh := avg_mono K h edge
      conv_rhs at hh => rw [avg_add, avg_add, avg_scale, avg_scale, avg_const]
      have hk := mul_le_mul_of_nonneg_left (hstep h hc hs) (Nat.cast_nonneg n : 0 ≤ (n:ℝ))
      have hu : 0 ≤ avg K h u := (avg_const K h 0).symm.le.trans
        (avg_mono K h (fun a ↦ wrong_nonneg K stop wrong n (a::h)))
      rw [total, wrongProb, if_neg hs, Nat.cast_succ]
      change _ ≤ _ + (2*M*((n:ℝ)+1)) * avg K h u
      dsimp [c] at hh
      nlinarith only [hh, hk, mul_nonneg hM hu, hρ]


/-- A uniform punishment whose estimate applies only from a positive horizon
still has an additive 2MH bound for every remaining length. -/
theorem punish_all_lengths (K : Law A) (g : Reward A) (D : Node A → ℝ)
    (stop wrong : Node A → Prop) (H : ℕ) {M ρ : ℝ} (hM : 0 ≤ M) (hρ : 0 ≤ ρ)
    (hg : ∀ h a, g h a ≤ M) (hd : ∀ h, -M ≤ D h)
    (hp : ∀ h, clear stop h → stop h → ¬wrong h → ∀ L ≥ H,
      total K g L h ≤ (L:ℝ)*(D h + ρ)) :
    Punishes K g D stop wrong ρ (2*M*(H:ℝ)) := by
  intro h hc hs hw L
  have hH : (0:ℝ) ≤ H := Nat.cast_nonneg _
  by_cases hL : H ≤ L
  · exact (hp h hc hs hw L hL).trans (le_add_of_nonneg_right (by positivity))
  · have hLH : (L:ℝ) ≤ H := Nat.cast_le.mpr (le_of_not_ge hL)
    have hLpos : (0:ℝ) ≤ L := Nat.cast_nonneg _
    have ht := total_upper K g M hg L h
    nlinarith only [ht, mul_le_mul_of_nonneg_left (hd h) hLpos,
      mul_le_mul_of_nonneg_right hLH hM, mul_nonneg hLpos hρ]

theorem total_lower (K : Law A) (g : Reward A) (M : ℝ) (hg : ∀ h a, -M ≤ g h a)
    (n : ℕ) (h : Node A) : -(n:ℝ)*M ≤ total K g n h := by
  induction n generalizing h with
  | zero => simp [total]
  | succ n ih =>
    rw [total]
    calc
      _ = avg K h (fun _ ↦ -M + -(n:ℝ)*M) := by rw [avg_const, Nat.cast_succ]; ring
      _ ≤ _ := avg_mono K h (fun a ↦ add_le_add (hg h a) (ih (a::h)))

/-- Two honest laws agreeing through their first alarm have close expected
totals. The probability on the right is calculated under the original law. -/
theorem coupled_totals (K J : Law A) (g : Reward A) (stop : Node A → Prop) {M : ℝ}
    (hM : 0 ≤ M) (hg : ∀ h a, |g h a| ≤ M)
    (agree : ∀ h, clear stop h → ¬stop h → K.prob h = J.prob h)
    (n : ℕ) (h : Node A) (hc : clear stop h) :
    |total K g n h - total J g n h| ≤ 2*M*n * wrongProb K stop (fun _ ↦ True) n h := by
  classical
  have upper : ∀ h a, g h a ≤ M := fun h a ↦ (abs_le.mp (hg h a)).2
  have lower : ∀ h a, -M ≤ g h a := fun h a ↦ (abs_le.mp (hg h a)).1
  induction n generalizing h with
  | zero => simp [total]
  | succ n ih =>
    by_cases hs : stop h
    · rw [wrong_at_exit _ _ _ _ hs]
      simp only [if_true, mul_one]
      apply abs_le.mpr
      constructor
      · linarith only [total_lower K g M lower (n+1) h, total_upper J g M upper (n+1) h]
      · linarith only [total_upper K g M upper (n+1) h, total_lower J g M lower (n+1) h]
    · let u := fun a : A ↦ wrongProb K stop (fun _ ↦ True) n (a::h)
      let x := fun a : A ↦ g h a + total K g n (a::h)
      let y := fun a : A ↦ g h a + total J g n (a::h)
      have row (f : A → ℝ) : avg J h f = avg K h f := by simp only [avg, agree h hc hs]
      have child (a : A) := abs_le.mp (ih (a::h) ⟨hc,hs⟩)
      have up (a : A) : x a ≤ y a + (2*M*n)*u a := by
        dsimp [x,y,u]; linarith only [(child a).2]
      have lo (a : A) : y a ≤ x a + (2*M*n)*u a := by
        dsimp [x,y,u]; linarith only [(child a).1]
      have avup := avg_mono K h up
      have avlo := avg_mono K h lo
      conv_rhs at avup => rw [avg_add, avg_scale]
      conv_rhs at avlo => rw [avg_add, avg_scale]
      have hu : 0 ≤ avg K h u := (avg_const K h 0).symm.le.trans
        (avg_mono K h (fun a ↦ wrong_nonneg K stop (fun _ ↦ True) n (a::h)))
      rw [total, total, wrongProb, if_neg hs, Nat.cast_succ]
      change |avg K h x - avg J h y| ≤ 2*M*((n:ℝ)+1)*avg K h u
      rw [row y]
      apply abs_le.mpr
      constructor <;> nlinarith only [avup, avlo, mul_nonneg hM hu]

/-- Local ingredients for the unilateral law of a deviation. The constants
may be shared across a whole family of such laws. -/
structure Certificate (K : Law A) (g : Reward A) (D : Node A → ℝ)
    (other wrong : Node A → Prop) (M C η ρ H β : ℝ) : Prop where
  bound_nonneg : 0 ≤ M
  intercept_nonneg : 0 ≤ C
  slope_nonneg : 0 ≤ η
  punishment_slack_nonneg : 0 ≤ ρ
  threshold_nonneg : 0 ≤ H
  upper_reward : ∀ h a, g h a ≤ M
  lower_account : ∀ h, -M ≤ D h
  next_account : ∀ h, clear (alarm g D other C η) h → ¬alarm g D other C η h →
    avg K h (fun a ↦ D (a::h)) ≤ D h
  punish : Punishes K g D (alarm g D other C η) wrong ρ (2*M*H)
  wrong_label : ∀ n, wrongProb K (alarm g D other C η) wrong n [] ≤ β

/-- Conditional punishment and the wrong-identification guarantee give the
expected average bound at each positive deterministic horizon. -/
theorem average_bound (K : Law A) (g : Reward A) (D : Node A → ℝ)
    (other wrong : Node A → Prop) {M C η ρ H β : ℝ}
    (h : Certificate K g D other wrong M C η ρ H β) (n : ℕ) (hn : 0 < n) :
    total K g n [] / n ≤ D [] + η + ρ + 2*M*β + (C + 2*M + 2*M*H) / n := by
  have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr hn
  have hM := h.bound_nonneg
  have hH := h.threshold_nonneg
  have hraw := prefix_estimate K g D other wrong hM h.intercept_nonneg h.slope_nonneg
    h.punishment_slack_nonneg (show 0 ≤ 2*M*H by positivity)
    h.upper_reward h.lower_account h.next_account h.punish n [] trivial
  simp only [List.length_nil, Nat.cast_zero, zero_add, surplus, sub_zero] at hraw
  have hbad := mul_le_mul_of_nonneg_left (h.wrong_label n) (show 0 ≤ 2*M*(n:ℝ) by positivity)
  calc
    _ ≤ ((n:ℝ)*(D [] + η + ρ + 2*M*β) + (C + 2*M + 2*M*H)) / n :=
      (div_le_div_iff_of_pos_right hn').2 (by linarith only [hraw,hbad])
    _ = _ := by field_simp

/-- A single horizon works for all deviation laws drawn from a family with
common detector and punishment constants. -/
theorem uniform_horizon {Dev : Type*} (K : Dev → Law A) (g : Reward A) (D : Node A → ℝ)
    (other wrong : Node A → Prop) {M C η ρ H β κ : ℝ} (hκ : 0 < κ)
    (cert : ∀ d, Certificate (K d) g D other wrong M C η ρ H β) :
    ∃ n₀ : ℕ, 1 ≤ n₀ ∧ ∀ n ≥ n₀, ∀ d,
      total (K d) g n [] / n ≤ D [] + η + ρ + 2*M*β + κ := by
  obtain ⟨k,hk⟩ := exists_nat_gt ((C + 2*M + 2*M*H) / κ)
  refine ⟨k+1, Nat.succ_pos _, ?_⟩
  intro n hn d
  have hn' : (0:ℝ) < n := Nat.cast_pos.mpr (lt_of_lt_of_le (Nat.succ_pos _) hn)
  have hkn : (k:ℝ) ≤ n := Nat.cast_le.mpr ((Nat.le_succ k).trans hn)
  have hrem : (C + 2*M + 2*M*H) / (n:ℝ) ≤ κ :=
    (div_le_iff₀ hn').2 (by simpa [mul_comm] using
      ((div_lt_iff₀ hκ).1 (hk.trans_le hkn)).le)
  exact (average_bound (K d) g D other wrong (cert d) n (Nat.cast_pos.mp hn')).trans
    (add_le_add_right hrem _)

open MeasureTheory Filter
open scoped Topology ENNReal

/-- The expected honest average changes by at most twice the reward bound times
the probability of an alarm, independently of the horizon. -/
theorem honest_perturbation (K J : Law A) (g : Reward A) (stop : Node A → Prop)
    {M δ : ℝ} (hM : 0 ≤ M) (hg : ∀ h a, |g h a| ≤ M)
    (agree : ∀ h, clear stop h → ¬stop h → K.prob h = J.prob h)
    (hrare : ∀ n, wrongProb K stop (fun _ ↦ True) n [] ≤ δ) (n : ℕ) (hn : 0 < n) :
    |total K g n [] / n - total J g n [] / n| ≤ 2*M*δ := by
  have hpos : 0 < (n:ℝ) := Nat.cast_pos.mpr hn
  have h := coupled_totals K J g stop hM hg agree n [] trivial
  have h' := mul_le_mul_of_nonneg_left (hrare n) (show 0 ≤ 2*M*(n:ℝ) by positivity)
  rw [← sub_div, abs_div, abs_of_pos hpos, div_le_iff₀ hpos]
  linarith only [h,h']

/-- Under one honest and one modified honest tree law and the certificates for
the modified unilateral laws, both uniform payoff inequalities hold from the
same horizon. The honest terminal value is b, the desired payoff coordinate is v,
a is terminal regret, θ is the distance from b to v, and κ is arbitrary slack. -/
theorem both_payoff_inequalities {Dev : Type*} (K J : Law A) (U : Dev → Law A)
    (g : Reward A) (D : Node A → ℝ) (other wrong : Node A → Prop)
    {M C η ρ H β δ κ b v a θ : ℝ} (hκ : 0 < κ) (hM : 0 ≤ M)
    (hg : ∀ h y, |g h y| ≤ M) (hregret : D [] ≤ b + a) (htarget : |b-v| ≤ θ)
    (hlim : Tendsto (fun n : ℕ ↦ total K g n [] / n) atTop (𝓝 b))
    (agree : ∀ h, clear (alarm g D other C η) h → ¬alarm g D other C η h →
      K.prob h = J.prob h)
    (hrare : ∀ n, wrongProb K (alarm g D other C η) (fun _ ↦ True) n [] ≤ δ)
    (cert : ∀ d, Certificate (U d) g D other wrong M C η ρ H β) :
    ∃ n₀ : ℕ, 1 ≤ n₀ ∧ ∀ n ≥ n₀,
      |total J g n [] / n - v| ≤ 2*M*δ + κ + θ ∧
      ∀ d, total (U d) g n [] / n ≤ total J g n [] / n +
        (a + η + ρ + 2*M*β + 2*M*δ + 2*κ) := by
  obtain ⟨N,hN,huni⟩ := uniform_horizon U g D other wrong hκ cert
  obtain ⟨T,hT⟩ := eventually_atTop.mp ((Metric.tendsto_nhds.mp hlim) κ hκ)
  refine ⟨max N T,hN.trans (le_max_left _ _),?_⟩
  intro n hn
  have hNn : N ≤ n := (le_max_left _ _).trans hn
  have hTn : T ≤ n := (le_max_right _ _).trans hn
  have hclose := abs_lt.mp (show |total K g n [] / n - b| < κ by
    simpa only [Real.dist_eq] using hT n hTn)
  have hgap := abs_le.mp (honest_perturbation K J g _ hM hg agree hrare n (hN.trans hNn))
  have ht := abs_le.mp htarget
  constructor
  · apply abs_le.mpr
    constructor <;> linarith only [hclose.1,hclose.2,hgap.1,hgap.2,ht.1,ht.2]
  · intro d
    linarith only [huni n hNn d,hregret,hclose.1,hgap.2]

/-- On every honest path where the stage reward and the honest conditional
terminal value both converge to the realized terminal reward, account dominance
implies that cumulative reward surplus eventually stays below every positive
linear slope. The best-response account itself need not converge. -/
theorem honest_surplus_slope (g b D : ℕ → ℝ) (F : ℝ) {η : ℝ} (hη : 0 < η)
    (hg : Tendsto g atTop (𝓝 F)) (hb : Tendsto b atTop (𝓝 F)) (hd : ∀ t, b t ≤ D t) :
    ∀ᶠ n : ℕ in atTop, ∑ t ∈ range n, (g t - D t) ≤ η*(n:ℝ) := by
  have hs : Tendsto (fun t ↦ g t - b t) atTop (𝓝 0) := by simpa using hg.sub hb
  have hsmall := (tendsto_order.1 hs.cesaro).2 η hη
  filter_upwards [hsmall, eventually_ge_atTop 1] with n hn hpos
  have hp : 0 < (n:ℝ) := Nat.cast_pos.mpr hpos
  have hsum := (div_lt_iff₀ hp).1 (show (∑ t ∈ range n, (g t - b t)) / (n:ℝ) < η by
    simpa only [div_eq_inv_mul] using hn)
  exact (sum_le_sum (fun t _ ↦ sub_le_sub_left (hd t) _)).trans hsum.le

/-- If every monitored player's cumulative honest surplus eventually lies
below the chosen linear slope almost surely, one deterministic intercept makes
the probability of any crossing by any player at any time arbitrarily small. -/
theorem rare_common_alarm {Ω I : Type*} [MeasurableSpace Ω] [Fintype I] (μ : Measure Ω)
    [IsFiniteMeasure μ] (X : I → ℕ → Ω → ℝ) (η : ℝ)
    (hmeas : ∀ i t, Measurable (X i t))
    (hpath : ∀ᵐ ω ∂μ, ∀ i, ∀ᶠ t in atTop, X i t ω ≤ η*(t:ℝ))
    {δ : ℝ≥0∞} (hδ : 0 < δ) :
    ∃ C : ℕ, μ {ω | ∃ (i : I) (t : ℕ), (C:ℝ) + η*(t:ℝ) < X i t ω} < δ := by
  classical
  let bad := fun C : ℕ ↦ {ω | ∃ (i : I) (t : ℕ), (C:ℝ) + η*(t:ℝ) < X i t ω}
  have hm (C : ℕ) : MeasurableSet (bad C) := by
    simp only [bad, Set.ofPred_exists]
    exact MeasurableSet.iUnion (fun i ↦ MeasurableSet.iUnion fun t ↦
      measurableSet_lt measurable_const (hmeas i t))
  have hanti : Antitone bad := by
    intro C B hCB ω ⟨i,t,h⟩
    exact ⟨i,t,lt_of_le_of_lt (add_le_add_left (Nat.cast_le.mpr hCB) _) h⟩
  have hnull : μ (⋂ C, bad C) = 0 := by
    apply measure_eq_zero_iff_ae_notMem.mpr
    filter_upwards [hpath] with ω hw
    obtain ⟨T,hT⟩ := eventually_atTop.mp (Filter.eventually_all.mpr hw)
    choose c hc using fun i t ↦ exists_nat_gt (X i t ω - η*(t:ℝ))
    let C := ∑ i, ∑ t ∈ range T, c i t
    intro hmem
    obtain ⟨i,t,ht⟩ := Set.mem_iInter.mp hmem C
    by_cases hTt : T ≤ t
    · have he := hT t hTt i
      have hC : 0 ≤ (C:ℝ) := Nat.cast_nonneg _
      linarith
    · have htT := mem_range.mpr (lt_of_not_ge hTt)
      have h₁ : c i t ≤ ∑ j ∈ range T, c i j := single_le_sum (fun u _ ↦ Nat.zero_le (c i u)) htT
      have h₂ : ∑ j ∈ range T, c i j ≤ C :=
        single_le_sum (fun v _ ↦ Nat.zero_le (∑ u ∈ range T, c v u)) (mem_univ i)
      have h₃ : (c i t:ℝ) ≤ C := Nat.cast_le.mpr (h₁.trans h₂)
      linarith only [ht, hc i t, h₃]
  have hinf := hanti.measure_iInter (fun C ↦ (hm C).nullMeasurableSet (μ := μ))
    ⟨0, measure_ne_top _ _⟩
  exact iInf_lt_iff.mp (show (⨅ C, μ (bad C)) < δ by rwa [← hinf, hnull])

open scoped ProbabilityTheory MeasureTheory in
/-- Honest rare-alarm construction on the public filtration. If terminal
rewards are determined by the entire public history and the account dominates
the conditional terminal value at each date, Lévy's upward theorem provides a
single barrier for all players. -/
theorem honest_rare_alarm {Ω I : Type*} [m : MeasurableSpace Ω] [Fintype I] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (ℱ : Filtration ℕ m) (g D : I → ℕ → Ω → ℝ) (F : I → Ω → ℝ)
    {η : ℝ} (hη : 0 < η) {δ : ℝ≥0∞} (hδ : 0 < δ)
    (hg : ∀ i t, Measurable (g i t)) (hd : ∀ i t, Measurable (D i t))
    (hF : ∀ i, Integrable (F i) μ) (hpublic : ∀ i, StronglyMeasurable[⨆ n, ℱ n] (F i))
    (hterminal : ∀ i, ∀ᵐ ω ∂μ, ∀ᶠ t in atTop, g i t ω = F i ω)
    (hdominates : ∀ i t, ∀ᵐ ω ∂μ, (μ[F i | ℱ t]) ω ≤ D i t ω) :
    ∃ C : ℕ, μ {ω | ∃ (i : I) (n : ℕ), (C:ℝ) + η*(n:ℝ) <
        ∑ t ∈ range n, (g i t ω - D i t ω)} < δ := by
  apply rare_common_alarm μ (fun i n ω ↦ ∑ t ∈ range n, (g i t ω - D i t ω)) η _ _ hδ
  · intro i n
    exact Finset.measurable_fun_sum _ (fun t _ ↦ (hg i t).sub (hd i t))
  · apply ae_all_iff.2
    intro i
    have hc := (hF i).tendsto_ae_condExp (hpublic i)
    have hb : ∀ᵐ ω ∂μ, ∀ t, (μ[F i | ℱ t]) ω ≤ D i t ω := ae_all_iff.2 (hdominates i)
    filter_upwards [hc, hb, hterminal i] with ω hcv hav hev
    apply honest_surplus_slope _ _ _ (F i ω) hη _ hcv hav
    apply tendsto_const_nhds.congr'
    filter_upwards [hev] with t ht using ht.symm

/-- If the stage reward eventually equals a bounded terminal payoff on almost
every path, the sequence of expected Cesàro averages converges to its expectation.
The measure can be the law of any one fixed profile or deviation. -/
theorem honest_terminal_convergence {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (g : ℕ → Ω → ℝ) (F : Ω → ℝ) (M : ℝ)
    (hmeas : ∀ t, AEStronglyMeasurable (g t) μ)
    (hbound : ∀ t, ∀ᵐ ω ∂μ, ‖g t ω‖ ≤ M)
    (hterminal : ∀ᵐ ω ∂μ, ∀ᶠ t in atTop, g t ω = F ω) :
    Tendsto (fun n : ℕ ↦ (n:ℝ)⁻¹ * ∑ t ∈ range n, ∫ ω, g t ω ∂μ)
      atTop (𝓝 (∫ ω, F ω ∂μ)) := by
  apply Filter.Tendsto.cesaro
  apply tendsto_integral_of_dominated_convergence (fun _ ↦ M) hmeas (integrable_const M) hbound
  filter_upwards [hterminal] with ω he
  apply tendsto_const_nhds.congr'
  filter_upwards [he] with t ht using ht.symm

#print axioms sup_response_step
#print axioms stopped_supermartingale
#print axioms prefix_estimate
#print axioms punish_all_lengths
#print axioms coupled_totals
#print axioms average_bound
#print axioms uniform_horizon
#print axioms honest_perturbation
#print axioms both_payoff_inequalities
#print axioms honest_surplus_slope
#print axioms rare_common_alarm
#print axioms honest_rare_alarm
#print axioms honest_terminal_convergence

end
end StoppedAccount
