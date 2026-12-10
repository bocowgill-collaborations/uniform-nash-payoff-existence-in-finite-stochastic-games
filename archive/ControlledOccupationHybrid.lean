import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Evaluation of the hybrid occupation test

This is the invariant-law calculation in equations (1) and (2) of
`communicating-three-terminal-interests.md`. A row is a feasible
state-action pair. Each occupied row retains its physical live transition
kernel and redirects its physical exit mass to a common distribution.
-/

namespace ControlledOccupationHybrid

noncomputable section

variable {R S : Type*} [Fintype R] [Fintype S] [DecidableEq S]

def mean {I : Type*} [Fintype I] (w f : I → ℝ) : ℝ := ∑ i, w i * f i

def redirect (Q : R → S → ℝ) (h : R → ℝ) (ν : S → ℝ) (r : R) (s : S) : ℝ :=
  Q r s + h r * ν s

/-- The mass arriving at each live state equals its resident row mass. -/
def Invariant (home : R → S) (μ : R → ℝ) (K : R → S → ℝ) : Prop :=
  ∀ s, (∑ r, μ r * K r s) = ∑ r, if home r = s then μ r else 0

theorem transport (home : R → S) (μ : R → ℝ) (K : R → S → ℝ)
    (hs : Invariant home μ K) (V : S → ℝ) :
    mean μ (fun r => mean (K r) V) = mean μ (fun r => V (home r)) := by
  classical
  unfold mean
  calc
    _ = ∑ r, ∑ s, (μ r * K r s) * V s := by simp only [Finset.mul_sum, mul_assoc]
    _ = ∑ s, (∑ r, μ r * K r s) * V s := by rw [Finset.sum_comm]; simp [Finset.sum_mul]
    _ = ∑ s, ∑ r, (if home r = s then μ r else 0) * V s := by
      apply Finset.sum_congr rfl
      intro s _
      rw [hs s, Finset.sum_mul]
    _ = _ := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro r _
      simp [ite_mul]

omit [Fintype R] [DecidableEq S] in
theorem redirect_value (Q : R → S → ℝ) (h : R → ℝ) (ν V : S → ℝ) (r : R) :
    mean (redirect Q h ν r) V = mean (Q r) V + h r * mean ν V := by
  simp [mean, redirect, add_mul, Finset.sum_add_distrib, Finset.mul_sum, mul_assoc]

def residual (home : R → S) (Q : R → S → ℝ) (B g : R → ℝ) (V : S → ℝ)
    (α : ℝ) (r : R) : ℝ :=
  B r + mean (Q r) V - V (home r) + α * (g r - V (home r))

def hybrid (home : R → S) (Q : R → S → ℝ) (h B g : R → ℝ) (ν V : S → ℝ)
    (α β W : ℝ) (r : R) : ℝ :=
  residual home Q B g V α r + (h r + β) * (mean ν V - W)

private theorem add_drift (home : R → S) (μ : R → ℝ) (K : R → S → ℝ)
    (hs : Invariant home μ K) (V : S → ℝ) (f : R → ℝ) (c : ℝ) :
    mean μ (fun r => f r + c * (mean (K r) V - V (home r))) = mean μ f := by
  let next : R → ℝ := fun r => mean (K r) V
  have ht : (∑ r, μ r * next r) = ∑ r, μ r * V (home r) := transport home μ K hs V
  change (∑ r, μ r * (f r + c * (next r - V (home r)))) = ∑ r, μ r * f r
  calc
    _ = (∑ r, μ r * f r) + c * ((∑ r, μ r * next r) - ∑ r, μ r * V (home r)) := by
      simp only [Finset.mul_sum, mul_sub, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro r _
      ring
    _ = _ := by rw [ht]; ring

/-- Equation (2), for any occupation feasible at the incumbent rivals. -/
theorem occupation_identity (home : R → S) (μ : R → ℝ) (Q : R → S → ℝ)
    (h B g : R → ℝ) (ν V : S → ℝ) (hs : Invariant home μ (redirect Q h ν)) (α β W : ℝ) :
    mean μ (hybrid home Q h B g ν V α β W) =
      mean μ (fun r => B r - h r * W + α * (g r - V (home r)) + β * (mean ν V - W)) := by
  rw [← add_drift home μ (redirect Q h ν) hs V
    (fun r => B r - h r * W + α * (g r - V (home r)) + β * (mean ν V - W)) 1]
  congr 1
  funext r
  unfold hybrid residual
  rw [redirect_value]
  ring

/-- A lottery over the ordinary columns with flow-column probability `ℓ`.
The array `d` gives its additive single-rival perturbation of the terminal score. -/
def ordinary (h B g d : R → ℝ) (α β ℓ M W : ℝ) (r : R) : ℝ :=
  B r - h r * W + d r + β * (M-W) + ℓ * α * (g r - W)

/-- Exact interpolation when the price regularizer equals the discount odds.
It leaves precisely the common-floor reserve and a continuation-span error. -/
theorem trial_decomposition (home : R → S) (μ : R → ℝ) (Q : R → S → ℝ)
    (h B g d : R → ℝ) (ν V : S → ℝ) (hs : Invariant home μ (redirect Q h ν)) (α θ ℓ M W : ℝ) :
    mean μ (fun r => (1-θ)*ordinary h B g d α α ℓ M W r +
      θ*hybrid home Q h B g ν V α α W r) =
    mean μ (fun r => B r - h r * W + (1-θ)*d r +
      (α*(θ+(1-θ)*ℓ))*(g r-W) + (1-θ)*α*(M-W) + θ*α*(mean ν V - V (home r))) := by
  rw [← add_drift home μ (redirect Q h ν) hs V
    (fun r => B r - h r * W + (1-θ)*d r + (α*(θ+(1-θ)*ℓ))*(g r-W) +
      (1-θ)*α*(M-W) + θ*α*(mean ν V - V (home r))) θ]
  congr 1
  funext r
  unfold ordinary hybrid residual
  rw [redirect_value]
  ring

private theorem mean_bound {I : Type*} [Fintype I] (w f : I → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hn : ∑ i, w i = 1) {C : ℝ} (hc : ∀ i, |f i| ≤ C) :
    |mean w f| ≤ C := by
  unfold mean
  calc
    _ ≤ ∑ i, |w i * f i| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ i, w i * |f i| := by simp_rw [abs_mul, abs_of_nonneg (hw _)]
    _ ≤ ∑ i, w i * C := Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hc i) (hw i))
    _ = C := by rw [← Finset.sum_mul, hn, one_mul]

omit [DecidableEq S] in
/-- The additional term can cost at most the range of the physical value
times the hybrid weight and discount odds. The bound uses the actual routing law. -/
theorem trial_span_bound (home : R → S) (μ : R → ℝ) (ν V : S → ℝ)
    (hμ : ∀ r, 0 ≤ μ r) (hμ1 : ∑ r, μ r = 1) (hν : ∀ s, 0 ≤ ν s) (hν1 : ∑ s, ν s = 1)
    {α θ C : ℝ} (hα : 0 ≤ α) (hθ : 0 ≤ θ) (hV : ∀ s t, |V s - V t| ≤ C) :
    |mean μ (fun r => θ*α*(mean ν V - V (home r)))| ≤ θ*α*C := by
  apply mean_bound _ _ hμ hμ1
  intro r
  rw [abs_mul, abs_of_nonneg (mul_nonneg hθ hα)]
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg hθ hα)
  have hn : mean ν (fun s => V s - V (home r)) = mean ν V - V (home r) := by
    simp [mean, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hν1]
  rw [← hn]
  exact mean_bound ν _ hν hν1 (fun s => hV s (home r))

section PolicySwitch

variable {A : Type*} [Fintype A] [DecidableEq A]

def occupation (π : S → ℝ) (p : S → A → ℝ) (r : S × A) : ℝ := π r.1 * p r.1 r.2

def switch (p : S → A → ℝ) (s : S) (b : A) (z : S) (c : A) : ℝ :=
  if z = s then if c = b then 1 else 0 else p z c

def advantage (K : S × A → S → ℝ) (u : S × A → ℝ) (V : S → ℝ) (ρ : ℝ) (r : S × A) : ℝ :=
  (u r - ρ) + (mean (K r) V - V r.1)

omit [DecidableEq A] [DecidableEq S] in
private theorem occupation_mean (π : S → ℝ) (p : S → A → ℝ) (f : S × A → ℝ) :
    mean (occupation π p) f = mean π (fun s => mean (p s) (fun b => f (s,b))) := by
  simp [mean, occupation, Fintype.sum_prod_type, Finset.mul_sum, mul_assoc]

/-- Changing a single state to a pure action changes average reward by the
new invariant mass of that state multiplied by the original Poisson advantage. -/
theorem switch_gain (K : S × A → S → ℝ) (u : S × A → ℝ) (V : S → ℝ) (ρ : ℝ)
    (p : S → A → ℝ) (hp : ∀ z, ∑ c, p z c = 1)
    (hpoisson : ∀ z, mean (p z) (fun c => advantage K u V ρ (z,c)) = 0)
    (s : S) (b : A) (π : S → ℝ) (hπ : ∑ z, π z = 1)
    (hs : Invariant Prod.fst (occupation π (switch p s b)) K) :
    mean (occupation π (switch p s b)) u - ρ = π s * advantage K u V ρ (s,b) := by
  let μ := occupation π (switch p s b)
  have hmass : (∑ r, μ r) = 1 := by
    have hwn (z : S) : ∑ c, switch p s b z c = 1 := by
      by_cases hz : z = s
      · simp [switch, hz]
      · simpa [switch, hz] using hp z
    simp only [μ, occupation, Fintype.sum_prod_type, ← Finset.mul_sum, hwn, mul_one, hπ]
  have hg (z : S) : mean (switch p s b z) (fun c => advantage K u V ρ (z,c)) =
      if z = s then advantage K u V ρ (s,b) else 0 := by
    by_cases hz : z = s
    · subst z
      simp [mean, switch, ite_mul]
    · simpa [mean, switch, hz] using hpoisson z
  calc
    _ = mean μ (fun r => u r - ρ) := by
      change (∑ r, μ r * u r) - ρ = ∑ r, μ r * (u r - ρ)
      simp [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hmass]
    _ = mean μ (advantage K u V ρ) := by
      change _ = mean μ (fun r => (u r - ρ) + (mean (K r) V - V r.1))
      simpa only [one_mul] using
        (add_drift Prod.fst μ K hs V (fun r => u r - ρ) 1).symm
    _ = _ := by
      rw [occupation_mean]
      rw [funext hg]
      simp [mean, mul_ite]

/-- If each one-state switch has an invariant occupation putting positive
mass on the switched state, average-reward optimality gives the Bellman
inequality for every action and equality on the original support. -/
theorem optimal_support (K : S × A → S → ℝ) (u : S × A → ℝ) (V : S → ℝ) (ρ : ℝ)
    (p : S → A → ℝ) (hpos : ∀ z c, 0 ≤ p z c) (hp : ∀ z, ∑ c, p z c = 1)
    (hpoisson : ∀ z, mean (p z) (fun c => advantage K u V ρ (z,c)) = 0)
    (π : S → A → S → ℝ) (hπ : ∀ s b, ∑ z, π s b z = 1) (hvisit : ∀ s b, 0 < π s b s)
    (hs : ∀ s b, Invariant Prod.fst (occupation (π s b) (switch p s b)) K)
    (hmax : ∀ s b, mean (occupation (π s b) (switch p s b)) u ≤ ρ) :
    ∀ s b, advantage K u V ρ (s,b) ≤ 0 ∧ (0 < p s b → advantage K u V ρ (s,b) = 0) := by
  have upper (s : S) (b : A) : advantage K u V ρ (s,b) ≤ 0 := by
    by_contra! hu
    have h := switch_gain K u V ρ p hp hpoisson s b (π s b) (hπ s b) (hs s b)
    linarith only [h, hmax s b, mul_pos (hvisit s b) hu]
  intro s b
  refine ⟨upper s b, fun hb => ?_⟩
  have hnon (c : A) : 0 ≤ -(p s c * advantage K u V ρ (s,c)) :=
    neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos (hpos s c) (upper s c))
  have hsingle := Finset.single_le_sum (fun c (_ : c ∈ Finset.univ) => hnon c) (Finset.mem_univ b)
  have hsum : (∑ c, p s c * advantage K u V ρ (s,c)) = 0 := hpoisson s
  rw [Finset.sum_neg_distrib, hsum, neg_zero] at hsingle
  by_contra hne
  have hstrict := mul_neg_of_pos_of_neg hb (lt_of_le_of_ne (upper s b) hne)
  linarith

end PolicySwitch

#print axioms transport
#print axioms occupation_identity
#print axioms trial_decomposition
#print axioms trial_span_bound
#print axioms switch_gain
#print axioms optimal_support

end

end ControlledOccupationHybrid
