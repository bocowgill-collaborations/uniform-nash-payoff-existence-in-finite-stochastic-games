import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Independent switches and a lottery on single switches

For the simultaneous tests in `singleton-terminal-ir-uniform.md`, the two laws
of the rival switch mask have the same marginals. We compare the expectation of
any bounded payoff, optionally drawn from a further finite distribution
conditional on the mask. All estimates are uniform in the number of rivals.
-/

namespace IndependentSwitchLottery

noncomputable section

abbrev Payoff := List Bool → ℝ

def zeros (ps : List ℝ) := List.replicate ps.length false

/-- Iterated expectation for independent Bernoulli switches. -/
def independent : List ℝ → Payoff → ℝ
  | [], f => f []
  | p :: ps, f => (1-p) * independent ps (fun m => f (false :: m))
      + p * independent ps (fun m => f (true :: m))

/-- Weighted contributions from masks with precisely one switch. -/
def singleMass : List ℝ → Payoff → ℝ
  | [], _ => 0
  | p :: ps, f => p * f (true :: zeros ps) + singleMass ps (fun m => f (false :: m))

def lottery (ps : List ℝ) (f : Payoff) : ℝ :=
  (1-ps.sum) * f (zeros ps) + singleMass ps f

theorem lottery_cons (p : ℝ) (ps : List ℝ) (f : Payoff) :
    lottery (p :: ps) f = lottery ps (fun m => f (false :: m)) +
      p * (f (true :: zeros ps) - f (false :: zeros ps)) := by
  simp [lottery, singleMass, zeros, List.replicate_succ]
  ring

private theorem abs_diff (x y : ℝ) : |x-y| ≤ |x|+|y| := by
  simpa [sub_eq_add_neg] using abs_add_le x (-y)

def Valid (ps : List ℝ) : Prop := ∀ p ∈ ps, 0 ≤ p ∧ p ≤ 1

private theorem valid_cons {p : ℝ} {ps : List ℝ} (h : Valid (p :: ps)) :
    (0 ≤ p ∧ p ≤ 1) ∧ Valid ps :=
  ⟨h p List.mem_cons_self, fun q hq => h q (List.mem_cons_of_mem _ hq)⟩

theorem independent_bound (ps : List ℝ) (hv : Valid ps) (f : Payoff)
    {B : ℝ} (hf : ∀ m, |f m| ≤ B) : |independent ps f| ≤ B := by
  induction ps generalizing f with
  | nil => exact hf []
  | cons p ps ih =>
    obtain ⟨⟨hp, hp'⟩, hv'⟩ := valid_cons hv
    let f₀ : Payoff := fun m => f (false :: m)
    let f₁ : Payoff := fun m => f (true :: m)
    change |(1-p) * independent ps f₀ + p * independent ps f₁| ≤ B
    calc
      _ ≤ |(1-p)*independent ps f₀| + |p*independent ps f₁| := abs_add_le _ _
      _ = (1-p)*|independent ps f₀| + p*|independent ps f₁| := by
        rw [abs_mul, abs_mul, abs_of_nonneg (sub_nonneg.mpr hp'), abs_of_nonneg hp]
      _ ≤ (1-p)*B + p*B := add_le_add
        (mul_le_mul_of_nonneg_left (ih hv' f₀ (fun m => hf (false :: m))) (sub_nonneg.mpr hp'))
        (mul_le_mul_of_nonneg_left (ih hv' f₁ (fun m => hf (true :: m))) hp)
      _ = B := by ring

/-- Cost of evaluating the flow at the base law instead of the perturbed law. -/
theorem base_error (ps : List ℝ) (hv : Valid ps) (f : Payoff)
    {B : ℝ} (hf : ∀ m, |f m| ≤ B) :
    |independent ps f - f (zeros ps)| ≤ 2*B*ps.sum := by
  induction ps generalizing f with
  | nil => simp [independent, zeros]
  | cons p ps ih =>
    obtain ⟨⟨hp, _⟩, hv'⟩ := valid_cons hv
    let f₀ : Payoff := fun m => f (false :: m)
    let f₁ : Payoff := fun m => f (true :: m)
    have h₀ := independent_bound ps hv' f₀ (fun m => hf (false :: m))
    have h₁ := independent_bound ps hv' f₁ (fun m => hf (true :: m))
    have hd : |independent ps f₁ - independent ps f₀| ≤ 2*B :=
      (abs_diff _ _).trans (by linarith)
    change |(1-p)*independent ps f₀ + p*independent ps f₁ - f₀ (zeros ps)| ≤
      2*B*(p+ps.sum)
    calc
      _ = |(independent ps f₀ - f₀ (zeros ps)) + p*(independent ps f₁-independent ps f₀)| := by
        congr 1
        ring
      _ ≤ |independent ps f₀ - f₀ (zeros ps)| + |p*(independent ps f₁-independent ps f₀)| :=
        abs_add_le _ _
      _ ≤ 2*B*ps.sum + p*(2*B) := by
        rw [abs_mul, abs_of_nonneg hp]
        exact add_le_add (ih hv' f₀ (fun m => hf (false :: m))) (mul_le_mul_of_nonneg_left hd hp)
      _ = _ := by ring

theorem lottery_error (ps : List ℝ) (hv : Valid ps) (f : Payoff)
    {B : ℝ} (hf : ∀ m, |f m| ≤ B) :
    |independent ps f - lottery ps f| ≤ 2*B*ps.sum^2 := by
  induction ps generalizing f with
  | nil => simp [independent, lottery, singleMass, zeros]
  | cons p ps ih =>
    obtain ⟨⟨hp, _⟩, hv'⟩ := valid_cons hv
    let f₀ : Payoff := fun m => f (false :: m)
    let f₁ : Payoff := fun m => f (true :: m)
    let d₀ := independent ps f₀ - f₀ (zeros ps)
    let d₁ := independent ps f₁ - f₁ (zeros ps)
    have h₀ : |d₀| ≤ 2*B*ps.sum := base_error ps hv' f₀ (fun m => hf (false :: m))
    have h₁ : |d₁| ≤ 2*B*ps.sum := base_error ps hv' f₁ (fun m => hf (true :: m))
    have hd : |d₁ - d₀| ≤ 4*B*ps.sum := (abs_diff _ _).trans (by linarith)
    have hB : 0 ≤ B := (abs_nonneg _).trans (hf [])
    calc
      _ = |(independent ps f₀ - lottery ps f₀) + p*(d₁-d₀)| := by
        rw [lottery_cons]
        change |(1-p)*independent ps f₀ + p*independent ps f₁ -
          (lottery ps f₀ + p*(f₁ (zeros ps) - f₀ (zeros ps)))| = _
        dsimp only [d₁, d₀]
        congr 1
        ring
      _ ≤ |independent ps f₀ - lottery ps f₀| + |p*(d₁-d₀)| := abs_add_le _ _
      _ ≤ 2*B*ps.sum^2 + p*(4*B*ps.sum) := by
        rw [abs_mul, abs_of_nonneg hp]
        exact add_le_add (ih hv' f₀ (fun m => hf (false :: m))) (mul_le_mul_of_nonneg_left hd hp)
      _ ≤ 2*B*(p :: ps).sum^2 := by
        simp only [List.sum_cons]
        nlinarith only [mul_nonneg hB (sq_nonneg p)]

private theorem sum_nonneg {ws : List ℝ} (hw : ∀ w ∈ ws, 0 ≤ w) : 0 ≤ ws.sum := by
  induction ws with
  | nil => simp
  | cons h t ih => exact add_nonneg (hw h List.mem_cons_self) (ih (fun w h' =>
      hw w (List.mem_cons_of_mem _ h')))

private theorem member_le_sum {ws : List ℝ} (hw : ∀ w ∈ ws, 0 ≤ w) {x : ℝ} (hx : x ∈ ws) :
    x ≤ ws.sum := by
  induction ws with
  | nil => simp at hx
  | cons h t ih =>
    have ht : ∀ w ∈ t, 0 ≤ w := fun w h' => hw w (List.mem_cons_of_mem _ h')
    rcases List.mem_cons.mp hx with rfl | hxt
    · exact le_add_of_nonneg_right (sum_nonneg ht)
    · exact (ih ht hxt).trans (le_add_of_nonneg_left (hw h List.mem_cons_self))

private theorem sum_scale (t : ℝ) (ws : List ℝ) :
    (ws.map (fun w => t*w)).sum = t*ws.sum := by
  induction ws with
  | nil => simp
  | cons w ws ih => simp [ih, mul_add]

/-- Independent Bernoulli probabilities `t*w` versus a lottery that switches
coordinate `j` with probability `t*wⱼ` and keeps the baseline otherwise. -/
theorem scaled_errors (ws : List ℝ) (hw : ∀ w ∈ ws, 0 ≤ w) (hws : ws.sum ≤ 1)
    {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) (f : Payoff) {B : ℝ} (hf : ∀ m, |f m| ≤ B) :
    let ps := ws.map (fun w => t*w)
    |independent ps f - lottery ps f| ≤ 2*B*t^2 ∧
    |independent ps f - f (zeros ps)| ≤ 2*B*t := by
  dsimp only
  have hv : Valid (ws.map (fun w => t*w)) := by
    intro p hp
    obtain ⟨w, hm, rfl⟩ := List.mem_map.mp hp
    exact ⟨mul_nonneg ht (hw w hm), (mul_le_mul_of_nonneg_left
      ((member_le_sum hw hm).trans hws) ht).trans (by simpa using ht')⟩
  have hr : t*ws.sum ≤ t := by simpa using mul_le_mul_of_nonneg_left hws ht
  have hB : 0 ≤ 2*B := by linarith only [(abs_nonneg _).trans (hf [])]
  have h₁ := lottery_error _ hv f hf
  have h₂ := base_error _ hv f hf
  rw [sum_scale] at h₁ h₂
  exact ⟨h₁.trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀
    (mul_nonneg ht (sum_nonneg hw)) hr 2) hB),
    h₂.trans (mul_le_mul_of_nonneg_left hr hB)⟩

/-- The same bounds after each mask is followed by any finite random outcome.
This includes mixed baseline/override actions and correlated outcomes conditional on the mask. -/
theorem mixed_errors {ι : Type*} [Fintype ι] (ws : List ℝ)
    (hw : ∀ w ∈ ws, 0 ≤ w) (hws : ws.sum ≤ 1) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1)
    (K : List Bool → ι → ℝ) (hK : ∀ m i, 0 ≤ K m i) (hprob : ∀ m, ∑ i, K m i = 1)
    (u : ι → ℝ) {B : ℝ} (hu : ∀ i, |u i| ≤ B) :
    let ps := ws.map (fun w => t*w)
    let f : Payoff := fun m => ∑ i, K m i * u i
    |independent ps f - lottery ps f| ≤ 2*B*t^2 ∧
    |independent ps f - f (zeros ps)| ≤ 2*B*t := by
  apply scaled_errors ws hw hws ht ht'
  intro m
  calc
    _ ≤ ∑ i, |K m i * u i| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ i, K m i * |u i| := by simp_rw [abs_mul, abs_of_nonneg (hK _ _)]
    _ ≤ ∑ i, K m i * B := Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hu i) (hK m i))
    _ = B := by rw [← Finset.sum_mul, hprob m, one_mul]

#print axioms scaled_errors
#print axioms mixed_errors

end

end IndependentSwitchLottery
