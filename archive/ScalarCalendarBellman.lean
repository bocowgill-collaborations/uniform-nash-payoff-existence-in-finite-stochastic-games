module

public import EvolvingBias

/-! # The finite-chain corrector from a differentiated Bellman equation

The derivative identity below is an explicit hypothesis. In particular, this
module makes no regularity or envelope assumption about strategy selection.
-/

@[expose] public section
namespace ScalarCalendar
open Finset EvolvingBias

variable {S : Type} [Fintype S]

/-- Scaled derivative of the discounted payoff in each physical state. -/
noncomputable def bias (rate : ℝ) (slope : S → ℝ) (s : S) : ℝ :=
  (1 - rate) * slope s

/-- The remaining defect of the Poisson equation is the discounted next bias,
with a positive sign in the expression for stage payoff minus discounted payoff. -/
theorem bellman_bias_decomposition (p : Prob S) (rate g : ℝ)
    (w slope : S → ℝ) (s : S)
    (bellman : w s = rate * g + (1 - rate) * p.mean w)
    (derivative : slope s = g - p.mean w + (1 - rate) * p.mean slope) :
    g - w s = (bias rate slope s - p.mean (bias rate slope)) +
      rate * p.mean (bias rate slope) := by
  rw [show p.mean (bias rate slope) = (1 - rate) * p.mean slope from
    p.mean_scale (1 - rate) slope]
  simp only [bias, bellman, derivative]
  ring

/-- A one-sided bound on neither the bias nor its mean suffices. The absolute
residual is controlled by the physical payoff gap and the next bias bound. -/
theorem bellman_residual_bound (p : Prob S) {rate g D B : ℝ}
    (w slope : S → ℝ) (s : S) (hr : 0 ≤ rate)
    (bellman : w s = rate * g + (1 - rate) * p.mean w)
    (derivative : slope s = g - p.mean w + (1 - rate) * p.mean slope)
    (gap : |g - w s| ≤ D) (bound : ∀ y, |bias rate slope y| ≤ B) :
    |bias rate slope s - p.mean (bias rate slope)| ≤ D + rate * B := by
  have eqn := bellman_bias_decomposition p rate g w slope s bellman derivative
  have diff : bias rate slope s - p.mean (bias rate slope) =
      g - w s - rate * p.mean (bias rate slope) := by linarith only [eqn]
  calc
    _ = |g - w s + -(rate * p.mean (bias rate slope))| := by rw [diff, sub_eq_add_neg]
    _ ≤ |g - w s| + |-(rate * p.mean (bias rate slope))| := abs_add_le .. 
    _ ≤ D + rate * B := by
      simpa only [abs_neg, abs_mul, abs_of_nonneg hr] using
        (show |g - w s| + rate * |p.mean (bias rate slope)| ≤ D + rate * B from
          add_le_add gap (mul_le_mul_of_nonneg_left (p.mean_bound _ bound) hr))

/-- In a time-varying finite chain, telescope the actual conditional variances
of the next bias. The errors charge the Bellman residual and the next-date
change in the stored corrector separately. -/
theorem calendar_variance_bound (K : Chain S) (rate : ℕ → ℝ)
    (w slope g : ℕ → S → ℝ) (D change : ℕ → ℝ) (n : ℕ) {B : ℝ}
    (rates : ∀ t < n, 0 ≤ rate t)
    (bellman : ∀ t < n, ∀ s, w t s = rate t * g t s +
      (1 - rate t) * (K.step t s).mean (w t))
    (derivative : ∀ t < n, ∀ s, slope t s = g t s - (K.step t s).mean (w t) +
      (1 - rate t) * (K.step t s).mean (slope t))
    (gap : ∀ t < n, ∀ s, |g t s - w t s| ≤ D t)
    (bound : ∀ t ≤ n, ∀ s, |bias (rate t) (slope t) s| ≤ B)
    (moves : ∀ t < n, ∀ s,
      |bias (rate t) (slope t) s - bias (rate (t+1)) (slope (t+1)) s| ≤ change t) :
    (∑ t ∈ range n, innovationVariance K t (bias (rate t) (slope t))) ≤
      B^2 + 2 * B * ∑ t ∈ range n, ((D t + rate t * B) + change t) :=
  cumulative_variance K (fun t ↦ bias (rate t) (slope t))
    (fun t ↦ bias (rate t) (slope t)) (fun t ↦ D t + rate t * B) change n
    bound (fun t ht ↦ bound t ht.le)
    (fun t ht s ↦ bellman_residual_bound (K.step t s) _ _ s (rates t ht)
      (bellman t ht s) (derivative t ht s) (gap t ht s) (bound t ht.le)) moves

#print axioms bellman_bias_decomposition
#print axioms bellman_residual_bound
#print axioms calendar_variance_bound
#print axioms EvolvingBias.Prob.second_moment
#print axioms EvolvingBias.step_bound
#print axioms EvolvingBias.cumulative_variance

end ScalarCalendar
