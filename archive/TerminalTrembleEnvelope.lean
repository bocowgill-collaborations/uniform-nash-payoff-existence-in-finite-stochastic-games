import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A terminal payoff differentiated along a constrained product

This file checks the product derivative and cancellation used in
`collinear-terminal-guardians.md`. The own-action scores below use the same
physical terminal label for every row. A row's free actions have equal scores
whether its owner maximizes or minimizes the label.
-/

namespace TerminalTrembleEnvelope

open scoped BigOperators

noncomputable section

variable {n : ℕ} {k : Fin n → ℕ}

abbrev Table (k : Fin n → ℕ) := (i : Fin n) → Fin (k i) → ℝ

abbrev Outcome (k : Fin n → ℕ) := (i : Fin n) → Fin (k i)

def mean (x : Table k) (u : Outcome k → ℝ) : ℝ :=
  ∑ a, (∏ i, x i (a i)) * u a

/-- Unconditional receipt from forcing one pure move against the rival product. -/
def score (x : Table k) (u : Outcome k → ℝ) (i : Fin n) (b : Fin (k i)) : ℝ :=
  ∑ a, if a i = b then (∏ j ∈ Finset.univ.erase i, x j (a j)) * u a else 0

/-- The derivative of a product's mean is the sum of unilateral row contributions. -/
theorem mean_derivative (x : ℝ → Table k) (dx : Table k) (u : Outcome k → ℝ) (t : ℝ)
    (hx : ∀ i b, HasDerivAt (fun r ↦ x r i b) (dx i b) t) :
    HasDerivAt (fun r ↦ mean (x r) u) (∑ i, ∑ b, dx i b * score (x t) u i b) t := by
  classical
  have h (a : Outcome k) := (HasDerivAt.fun_finsetProd (u := Finset.univ)
    (fun i _ ↦ hx i (a i))).mul_const (u a)
  have hd := HasDerivAt.fun_sum (u := Finset.univ) (fun a _ ↦ h a)
  convert hd using 1 <;> try rfl
  simp only [score, smul_eq_mul, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)
    (f := fun a i ↦ ((∏ j ∈ Finset.univ.erase i, x t j (a j)) * dx i (a i)) * u a)]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  simp [mul_ite, mul_left_comm, mul_comm]

/-- Each simplex row conserves mass. Only the moving bound can have both nonzero
velocity and a score different from its row's free score. -/
theorem moving_bound {dx u : Table k} (free : Fin n → ℝ) (j : Fin n) (b : Fin (k j))
    (mass : ∀ i, ∑ a, dx i a = 0) (speed : dx j b = 1)
    (other : ∀ i, i ≠ j → ∀ a, dx i a = 0 ∨ u i a = free i)
    (same : ∀ a, a ≠ b → dx j a = 0 ∨ u j a = free j) :
    ∑ i, ∑ a, dx i a * u i a = u j b - free j := by
  classical
  have center (i : Fin n) :
      ∑ a, dx i a * u i a = ∑ a, dx i a * (u i a - free i) := by
    simp [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, mass]
  simp_rw [center]
  rw [Finset.sum_eq_single j]
  · rw [Finset.sum_eq_single b]
    · simp [speed]
    · intro a _ ha
      rcases same a ha with h | h <;> simp [h]
    · simp
  · intro i _ hi
    apply Finset.sum_eq_zero
    intro a _
    rcases other i hi a with h | h <;> simp [h]
  · simp

/-- Quotient rule in centered form. The label equals the ratio of the mean
terminal contribution to the mean hazard along the selected curve. -/
theorem centered_ratio {D H r : ℝ → ℝ} {dD dH dr t : ℝ}
    (hD : HasDerivAt D dD t) (hH : HasDerivAt H dH t) (hr : HasDerivAt r dr t)
    (hid : D = fun y ↦ r y * H y) : H t * dr = dD - r t * dH := by
  rw [hid] at hD
  have hd := hD.unique (hr.mul hH)
  linarith only [hd]

/-- Along a differentiable selection of the independent action distributions,
varying an active lower bound differentiates the terminal label by its own
unconditional score gap divided by the honest hazard. -/
theorem active_envelope (x : ℝ → Table k) (dx : Table k) (receipt hazard : Outcome k → ℝ)
    (label : ℝ → ℝ) (t dlabel : ℝ) (j : Fin n) (b : Fin (k j)) (free : Fin n → ℝ)
    (hx : ∀ i a, HasDerivAt (fun r ↦ x r i a) (dx i a) t)
    (hr : HasDerivAt label dlabel t)
    (identity : ∀ r, mean (x r) receipt = label r * mean (x r) hazard)
    (mass : ∀ i, ∑ a, dx i a = 0) (speed : dx j b = 1)
    (other : ∀ i, i ≠ j → ∀ a, dx i a = 0 ∨
      score (x t) (fun ω ↦ receipt ω - label t * hazard ω) i a = free i)
    (same : ∀ a, a ≠ b → dx j a = 0 ∨
      score (x t) (fun ω ↦ receipt ω - label t * hazard ω) j a = free j) :
    mean (x t) hazard * dlabel =
      score (x t) (fun ω ↦ receipt ω - label t * hazard ω) j b - free j := by
  let u (ω : Outcome k) := receipt ω - label t * hazard ω
  have hcenter (r : ℝ) : mean (x r) u = (label r - label t) * mean (x r) hazard := by
    simp only [u, mean, mul_sub, Finset.sum_sub_distrib]
    have hp (ω : Outcome k) :
        (∏ i, x r i (ω i)) * (label t * hazard ω) =
          label t * ((∏ i, x r i (ω i)) * hazard ω) := by ring
    simp_rw [hp]
    rw [← Finset.mul_sum]
    change mean (x r) receipt - label t * mean (x r) hazard =
      (label r - label t) * mean (x r) hazard
    rw [identity, sub_mul]
  have hcalc := ((hr.sub_const (label t)).mul (mean_derivative x dx hazard t hx))
  have hscore := mean_derivative x dx u t hx
  rw [show (fun r ↦ mean (x r) u) =
    (fun r ↦ (label r - label t) * mean (x r) hazard) from funext hcenter] at hscore
  have eq := hcalc.unique hscore
  rw [moving_bound free j b mass speed other same] at eq
  simpa [u, mul_comm] using eq

/-- A limiting constrained optimum with centered score has maximal excess
equal to the weighted sum of the score deficits of its forced actions. -/
theorem gain_from_bounds {m : ℕ} (x lo u : Fin m → ℝ) (B : ℝ)
    (mass : ∑ a, x a = 1) (center : ∑ a, x a * u a = 0)
    (free : ∀ a, x a = lo a ∨ u a = B) :
    B = ∑ a, lo a * (B - u a) := by
  calc
    B = ∑ a, x a * (B - u a) := by
      simp [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, mass, center]
    _ = ∑ a, lo a * (B - u a) := by
      apply Finset.sum_congr rfl
      intro a _
      rcases free a with h | h <;> simp [h]

/-- Log-coordinate control yields an error proportional to the honest hazard. -/
theorem normalized_gain {m : ℕ} (x lo u slope : Fin m → ℝ) (B h η : ℝ)
    (mass : ∑ a, x a = 1) (center : ∑ a, x a * u a = 0)
    (free : ∀ a, x a = lo a ∨ u a = B) (hl : ∀ a, 0 ≤ lo a) (hh : 0 ≤ h)
    (envelope : ∀ a, B - u a ≤ h * |slope a|)
    (logBound : ∑ a, lo a * |slope a| ≤ η) : B ≤ h * η := by
  calc
    B = ∑ a, lo a * (B - u a) := gain_from_bounds x lo u B mass center free
    _ ≤ ∑ a, lo a * (h * |slope a|) :=
      Finset.sum_le_sum fun a _ ↦ mul_le_mul_of_nonneg_left (envelope a) (hl a)
    _ = h * ∑ a, lo a * |slope a| := by simp [Finset.mul_sum, mul_left_comm]
    _ ≤ h * η := mul_le_mul_of_nonneg_left logBound hh

/-- The optional continuation may last the entire deadline under a deviation. Its
expected gain is still bounded by the maximum one-date drift times the deadline. -/
theorem finite_deadline (account : ℕ → ℝ) (T : ℕ) (gain floorAdjust : ℝ)
    (step : ∀ t < T, account (t+1) ≤ account t + gain) (cut : floorAdjust ≤ 0) :
    account T + floorAdjust ≤ account 0 + T * gain := by
  have bound (m : ℕ) (hm : m ≤ T) : account m ≤ account 0 + m * gain := by
    induction m with
    | zero => simp
    | succ m ih =>
      have hprev := ih (Nat.le_of_succ_le hm)
      have hstep := step m (Nat.lt_of_succ_le hm)
      push_cast
      linarith only [hprev, hstep]
  linarith only [bound T le_rfl, cut]

#print axioms mean_derivative
#print axioms moving_bound
#print axioms centered_ratio
#print axioms active_envelope
#print axioms gain_from_bounds
#print axioms normalized_gain
#print axioms finite_deadline

end
end TerminalTrembleEnvelope
