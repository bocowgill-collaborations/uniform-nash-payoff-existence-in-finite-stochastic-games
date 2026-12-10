import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Data.Matrix.Mul

/-! # Differentiating the finite-state recursive payoff equation

The rows of the Green matrix correspond to starting states, and its columns to
the states where a one-step score changes. The local value equation is required
only in a neighborhood of the differentiation point. -/

namespace RecursiveGreenEnvelope

open Filter Matrix
open scoped BigOperators Matrix Topology

variable {S : Type*} [Fintype S] [DecidableEq S]

/-- The linearized Bellman equation on a differentiable branch. -/
theorem bellman_residual
    (b v : ℝ → S → ℝ) (Q : ℝ → Matrix S S ℝ) (db dv : S → ℝ)
    (dQ : Matrix S S ℝ) (t : ℝ)
    (hb : ∀ i, HasDerivAt (fun r ↦ b r i) (db i) t)
    (hv : ∀ i, HasDerivAt (fun r ↦ v r i) (dv i) t)
    (hQ : ∀ i j, HasDerivAt (fun r ↦ Q r i j) (dQ i j) t)
    (bellman : ∀ i, (fun r ↦ v r i) =ᶠ[𝓝 t]
      (fun r ↦ b r i + ∑ j, Q r i j * v r j)) :
    (1 - Q t) *ᵥ dv = db + dQ *ᵥ v t := by
  funext i
  have hsum := HasDerivAt.fun_sum (u := Finset.univ)
    (fun j _ ↦ (hQ i j).mul (hv j))
  have hd := (hv i).unique (((hb i).add hsum).congr_of_eventuallyEq (bellman i))
  rw [Matrix.sub_mulVec, Matrix.one_mulVec]
  change dv i - ∑ j, Q t i j * dv j = db i + ∑ j, dQ i j * v t j
  apply sub_eq_iff_eq_add.mpr
  simpa [Finset.sum_add_distrib, add_assoc] using hd

/-- Left multiplication by the Green matrix solves a residual system. -/
theorem green_solve (Q F : Matrix S S ℝ) (v g : S → ℝ)
    (green : F * (1 - Q) = 1) (residual : (1 - Q) *ᵥ v = g) :
    v = F *ᵥ g := by
  rw [← residual, Matrix.mulVec_mulVec, green, Matrix.one_mulVec]

/-- A derivative of the expected terminal payoff with the matrix on the left. -/
theorem green_derivative
    (b v : ℝ → S → ℝ) (Q : ℝ → Matrix S S ℝ) (db dv : S → ℝ)
    (dQ F : Matrix S S ℝ) (t : ℝ)
    (hb : ∀ i, HasDerivAt (fun r ↦ b r i) (db i) t)
    (hv : ∀ i, HasDerivAt (fun r ↦ v r i) (dv i) t)
    (hQ : ∀ i j, HasDerivAt (fun r ↦ Q r i j) (dQ i j) t)
    (bellman : ∀ i, (fun r ↦ v r i) =ᶠ[𝓝 t]
      (fun r ↦ b r i + ∑ j, Q r i j * v r j))
    (green : F * (1 - Q t) = 1) :
    dv = F *ᵥ (db + dQ *ᵥ v t) :=
  green_solve (Q t) F dv _ green (bellman_residual b v Q db dv dQ t hb hv hQ bellman)

/-- If the one-step residual is concentrated at one state, its influence
from a starting state is the corresponding entry of the occupation matrix. -/
theorem single_state_response (Q F : Matrix S S ℝ) (v g : S → ℝ)
    (k : S) (gap : ℝ) (green : F * (1 - Q) = 1)
    (residual : (1 - Q) *ᵥ v = g)
    (row : ∀ j, g j = if j = k then gap else 0) (i : S) :
    v i = F i k * gap := by
  rw [green_solve Q F v g green residual]
  simp [Matrix.mulVec, dotProduct, row, mul_ite]

omit [DecidableEq S] in
/-- Multiplying the single-state response by an initial distribution places
the probability weight on the starting-state index. -/
theorem initial_occupation (start v : S → ℝ) (F : Matrix S S ℝ) (k : S) (gap : ℝ)
    (response : ∀ i, v i = F i k * gap) :
    ∑ i, start i * v i = (∑ i, start i * F i k) * gap := by
  simp [response, Finset.sum_mul, mul_assoc]

/-- One changed lower bound contributes its frozen one-step score gap times
the Green entry at that state. The score derivative is an independent premise
which can be established by differentiating the stage product distribution. -/
theorem single_parameter_envelope
    (b v : ℝ → S → ℝ) (Q : ℝ → Matrix S S ℝ) (db dv : S → ℝ)
    (dQ F : Matrix S S ℝ) (t : ℝ) (k : S) (gap : ℝ)
    (hb : ∀ i, HasDerivAt (fun r ↦ b r i) (db i) t)
    (hv : ∀ i, HasDerivAt (fun r ↦ v r i) (dv i) t)
    (hQ : ∀ i j, HasDerivAt (fun r ↦ Q r i j) (dQ i j) t)
    (bellman : ∀ i, (fun r ↦ v r i) =ᶠ[𝓝 t]
      (fun r ↦ b r i + ∑ j, Q r i j * v r j))
    (green : F * (1 - Q t) = 1)
    (score : ∀ i, HasDerivAt (fun r ↦ b r i + ∑ j, Q r i j * v t j)
      (if i = k then gap else 0) t) (i : S) :
    dv i = F i k * gap := by
  apply single_state_response (Q t) F dv (db + dQ *ᵥ v t) k gap green
    (bellman_residual b v Q db dv dQ t hb hv hQ bellman) _ i
  intro j
  have hsum := HasDerivAt.fun_sum (u := Finset.univ)
    (fun l _ ↦ (hQ j l).mul_const (v t l))
  exact ((hb j).add hsum).unique (score j)

omit [DecidableEq S] in
/-- Multiplying a row's lower-bound deficits by its expected occupation is
the same as adding the absolute logarithmic partial derivatives. -/
theorem occupation_allowance {A : S → Type*} [∀ s, Fintype (A s)]
    (F : Matrix S S ℝ) (lo gap : (s : S) → A s → ℝ)
    (slope : (s : S) → A s → S → ℝ) (gain : S → ℝ) (i : S)
    (nonneg : ∀ s, 0 ≤ F i s)
    (localGain : ∀ s, gain s = ∑ a, lo s a * |gap s a|)
    (envelope : ∀ s a, slope s a i = F i s * gap s a) :
    ∑ s, F i s * gain s = ∑ s, ∑ a, lo s a * |slope s a i| := by
  simp [localGain, envelope, abs_mul, abs_of_nonneg (nonneg _), Finset.mul_sum, mul_left_comm]

/-- When a differentiable scalar vanishes at the point, a continuous second
factor suffices for the product derivative. -/
private theorem vanishing_product {f g : ℝ → ℝ} {t u : ℝ}
    (hf : HasDerivAt f u t) (hg : ContinuousAt g t) (zero : f t = 0) :
    HasDerivAt (fun r ↦ f r * g r) (u * g t) t := by
  apply hasDerivAt_iff_tendsto_slope.mpr
  have h := hf.tendsto_slope.mul (hg.tendsto.mono_left nhdsWithin_le_nhds)
  change Tendsto (fun r ↦ slope (fun y ↦ f y * g y) t r) _ _
  simpa [slope_def_field, zero, div_eq_mul_inv, mul_right_comm] using h

/-- An implicit value derivative. Continuity of the values at the parameter
and a left inverse at that point suffice. Derivatives of the values or of the
Green matrix are not hypotheses. -/
theorem hasDerivAt_green
    (b v : ℝ → S → ℝ) (Q : ℝ → Matrix S S ℝ) (db : S → ℝ)
    (dQ F : Matrix S S ℝ) (t : ℝ)
    (hb : ∀ i, HasDerivAt (fun r ↦ b r i) (db i) t)
    (hv : ∀ i, ContinuousAt (fun r ↦ v r i) t)
    (hQ : ∀ i j, HasDerivAt (fun r ↦ Q r i j) (dQ i j) t)
    (bellman : v =ᶠ[𝓝 t] (fun r ↦ b r + Q r *ᵥ v r))
    (green : F * (1 - Q t) = 1) (i : S) :
    HasDerivAt (fun r ↦ v r i) ((F *ᵥ (db + dQ *ᵥ v t)) i) t := by
  have hterm (j k : S) : HasDerivAt (fun r ↦ (Q r j k - Q t j k) * v r k)
      (dQ j k * v t k) t :=
    vanishing_product ((hQ j k).sub_const (Q t j k)) (hv k) (sub_self _)
  have hrow (j : S) := (hb j).add (HasDerivAt.fun_sum (u := Finset.univ)
    (fun k _ ↦ hterm j k))
  have hsum := HasDerivAt.fun_sum (u := Finset.univ)
    (fun j _ ↦ (hrow j).const_mul (F i j))
  apply hsum.congr_of_eventuallyEq
  filter_upwards [bellman] with r hr
  have value : v r = F *ᵥ (b r + (Q r - Q t) *ᵥ v r) := by
    apply green_solve (Q t) F _ _ green
    rw [Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.sub_mulVec, ← add_sub_assoc, ← hr]
  exact congrFun value i

/-- For a parameter moving a group of lower bounds, a negative local score
source gives the signed-log envelope aggregated over occupied states. -/
theorem grouped_rate_allowance {A : S → Type*} [∀ s, Fintype (A s)]
    (Q F : Matrix S S ℝ) (dv source : S → ℝ)
    (weight gap : (s : S) → A s → ℝ) (p : ℝ) (i : S)
    (green : F * (1 - Q) = 1) (residual : (1 - Q) *ᵥ dv = source)
    (localSource : ∀ s, source s = -(∑ a, weight s a * gap s a)) :
    ∑ s, F i s * (p * ∑ a, weight s a * gap s a) = -p * dv i := by
  rw [green_solve Q F dv source green residual]
  simp [Matrix.mulVec, dotProduct, localSource, Finset.mul_sum, mul_left_comm]

#print axioms bellman_residual
#print axioms green_solve
#print axioms green_derivative
#print axioms single_state_response
#print axioms initial_occupation
#print axioms single_parameter_envelope
#print axioms occupation_allowance
#print axioms hasDerivAt_green
#print axioms grouped_rate_allowance

end RecursiveGreenEnvelope
