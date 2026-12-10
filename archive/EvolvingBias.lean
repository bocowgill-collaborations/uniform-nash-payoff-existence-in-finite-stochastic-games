module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
public import Mathlib.MeasureTheory.Measure.MeasureSpace
public import Mathlib.Data.Nat.Log
public import Mathlib.Data.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-!
# Variance of a time-dependent corrector on a finite Markov chain

A chain is given by finite probability rows and the exact forward equations.
At date t the centered innovation is the test function at the next state minus
its conditional mean. The square estimate charges both the conditional Poisson
residual and the change between that test and the next stored corrector.
-/

@[expose] public section
namespace EvolvingBias
open Finset

noncomputable section
variable {S : Type} [Fintype S]

structure Prob (S : Type) [Fintype S] where
  weight : S → ℝ
  nonneg : ∀ s, 0 ≤ weight s
  sum_one : ∑ s, weight s = 1

namespace Prob

def mean (p : Prob S) (f : S → ℝ) : ℝ := ∑ s, p.weight s * f s

theorem mono (p : Prob S) {f g : S → ℝ} (h : ∀ s, f s ≤ g s) : p.mean f ≤ p.mean g :=
  sum_le_sum fun s _ ↦ mul_le_mul_of_nonneg_left (h s) (p.nonneg s)

@[simp] theorem mean_const (p : Prob S) (c : ℝ) : p.mean (fun _ ↦ c) = c := by
  simp [mean, ← sum_mul, p.sum_one]

theorem mean_add (p : Prob S) (f g : S → ℝ) :
    p.mean (fun s ↦ f s + g s) = p.mean f + p.mean g := by
  simp [mean, mul_add, sum_add_distrib]

theorem mean_scale (p : Prob S) (c : ℝ) (f : S → ℝ) :
    p.mean (fun s ↦ c * f s) = c * p.mean f := by
  simp only [mean, mul_sum]
  apply sum_congr rfl
  intro s _
  ring

theorem mean_bound (p : Prob S) {B : ℝ} (f : S → ℝ) (h : ∀ s, |f s| ≤ B) :
    |p.mean f| ≤ B := by
  apply abs_le.mpr
  exact ⟨(p.mean_const (-B)).symm.le.trans (p.mono fun s ↦ (abs_le.mp (h s)).1),
    (p.mono fun s ↦ (abs_le.mp (h s)).2).trans (p.mean_const B).le⟩

/-- Conditional second moment of the centered next-state observation. -/
def variance (p : Prob S) (f : S → ℝ) : ℝ := p.mean (fun s ↦ (f s - p.mean f)^2)

theorem second_moment (p : Prob S) (f : S → ℝ) :
    p.variance f + (p.mean f)^2 = p.mean (fun s ↦ (f s)^2) := by
  let m := p.mean f
  have hfun : (fun s ↦ (f s - p.mean f)^2) = fun s ↦ (f s)^2 + (-2*m)*f s + m^2 := by
    funext s
    dsimp [m]
    ring
  rw [variance, hfun, mean_add, mean_add, mean_const, mean_scale]
  dsimp [m]
  ring

end Prob

/-- The forward equation specifies the actual distribution at each date. -/
structure Chain (S : Type) [Fintype S] where
  law : ℕ → Prob S
  step : ℕ → S → Prob S
  forward : ∀ t y, (law (t+1)).weight y = ∑ s, (law t).weight s * (step t s).weight y

theorem forward_mean (K : Chain S) (t : ℕ) (f : S → ℝ) :
    (K.law t).mean (fun s ↦ (K.step t s).mean f) = (K.law (t+1)).mean f := by
  simp only [Prob.mean, K.forward, mul_sum, sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro y _
  apply sum_congr rfl
  intro s _
  ring

def energy (K : Chain S) (t : ℕ) (f : S → ℝ) : ℝ :=
  (K.law t).mean (fun s ↦ (f s)^2)

def innovationVariance (K : Chain S) (t : ℕ) (f : S → ℝ) : ℝ :=
  (K.law t).mean (fun s ↦ (K.step t s).variance f)

theorem square_gap {x y B c : ℝ} (hx : |x| ≤ B) (hy : |y| ≤ B) (hc : |x-y| ≤ c) :
    x^2 ≤ y^2 + 2*B*c := by
  have hxy : |x+y| ≤ 2*B := (abs_add_le x y).trans (by linarith)
  have hp := mul_le_mul hc hxy (abs_nonneg _) ((abs_nonneg _).trans hc)
  have he : |x-y| * |x+y| = |x^2-y^2| := by rw [← abs_mul]; congr 1; ring
  rw [he] at hp
  linarith [le_abs_self (x^2-y^2)]

/-- If u is the next-state test, f the current corrector, and g the stored
corrector at the successor date, the conditional variance is paid by the
increase of expected square, a residual c, and a temporal mismatch d. -/
theorem step_bound (K : Chain S) (t : ℕ) (f u g : S → ℝ) {B c d : ℝ}
    (hf : ∀ s, |f s| ≤ B) (hu : ∀ s, |u s| ≤ B) (hg : ∀ s, |g s| ≤ B)
    (hc : ∀ s, |f s - (K.step t s).mean u| ≤ c) (hd : ∀ s, |u s-g s| ≤ d) :
    innovationVariance K t u + energy K t f ≤ energy K (t+1) g + 2*B*(c+d) := by
  have hrow (s : S) : (K.step t s).variance u + (f s)^2 ≤
      (K.step t s).mean (fun y ↦ (u y)^2) + 2*B*c := by
    have hh := square_gap (hf s) ((K.step t s).mean_bound u hu) (hc s)
    linarith only [hh,(K.step t s).second_moment u]
  have hp := (K.law t).mono hrow
  rw [Prob.mean_add,Prob.mean_add,Prob.mean_const,forward_mean] at hp
  have hn := (K.law (t+1)).mono (fun s ↦ square_gap (hu s) (hg s) (hd s))
  rw [Prob.mean_add,Prob.mean_const] at hn
  dsimp [innovationVariance,energy]
  linarith only [hp,hn]

private theorem accumulate (a e k : ℕ → ℝ) (n : ℕ)
    (hs : ∀ t < n, a t + e t ≤ e (t+1) + k t) :
    (∑ t ∈ range n, a t) + e 0 ≤ e n + ∑ t ∈ range n, k t := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, sum_range_succ]
    linarith only [ih (fun t ht ↦ hs t (Nat.lt_succ_of_lt ht)), hs n (Nat.lt_succ_self _)]

/-- Summed conditional variances with the precise losses from residual and
temporal variation. The same bound covers tests at either endpoint of the step. -/
theorem cumulative_variance (K : Chain S) (h u : ℕ → S → ℝ) (c d : ℕ → ℝ)
    (n : ℕ) {B : ℝ} (hh : ∀ t ≤ n, ∀ s, |h t s| ≤ B)
    (hu : ∀ t < n, ∀ s, |u t s| ≤ B)
    (hc : ∀ t < n, ∀ s, |h t s - (K.step t s).mean (u t)| ≤ c t)
    (hd : ∀ t < n, ∀ s, |u t s - h (t+1) s| ≤ d t) :
    (∑ t ∈ range n, innovationVariance K t (u t)) ≤
        B^2 + 2*B*(∑ t ∈ range n, (c t + d t)) := by
  have H := accumulate (fun t ↦ innovationVariance K t (u t)) (fun t ↦ energy K t (h t))
    (fun t ↦ 2*B*(c t+d t)) n (fun t ht ↦ step_bound K t (h t) (u t) (h (t+1))
      (hh t ht.le) (hu t ht) (hh (t+1) ht) (hc t ht) (hd t ht))
  rw [← mul_sum] at H
  have hzero : 0 ≤ energy K 0 (h 0) := ((K.law 0).mean_const 0).symm.le.trans
    ((K.law 0).mono (fun s ↦ sq_nonneg (h 0 s)))
  have hsq (s : S) : h n s ^ 2 ≤ B^2 := by
    simpa [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) (hh n le_rfl s) 2
  have hlast : energy K n (h n) ≤ B^2 := ((K.law n).mono hsq).trans ((K.law n).mean_const _).le
  linarith only [H,hzero,hlast]


/-- An ordinary cross-time martingale corrector pays only its Poisson residual,
since the tested function is exactly the next stored corrector. -/
theorem cross_time_bound (K : Chain S) (h : ℕ → S → ℝ) (n : ℕ) {B C : ℝ}
    (hh : ∀ t ≤ n, ∀ s, |h t s| ≤ B)
    (hc : ∀ t < n, ∀ s, |h t s - (K.step t s).mean (h (t+1))| ≤ C) :
    (∑ t ∈ range n, innovationVariance K t (h (t+1))) ≤ B^2 + 2*B*n*C := by
  have H := cumulative_variance K h (fun t ↦ h (t+1)) (fun _ ↦ C) (fun _ ↦ 0) n hh
    (fun t ht ↦ hh (t+1) ht) hc (by simp)
  simpa [mul_assoc] using H

private theorem increasing_variation (f : ℕ → ℝ) (n : ℕ)
    (hm : ∀ t < n, f t ≤ f (t+1)) :
    ∑ t ∈ range n, |f t - f (t+1)| = f n - f 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, abs_of_nonpos (sub_nonpos.mpr (hm n (Nat.lt_succ_self n))),
      ih (fun t ht ↦ hm t (Nat.lt_succ_of_lt ht))]
    ring

/-- On an interval where each state coordinate is monotone in either direction,
the cumulative coordinate variations cost at most twice the bound per state. -/
theorem temporal_variation (h : ℕ → S → ℝ) (n : ℕ) {B : ℝ}
    (hh : ∀ t ≤ n, ∀ s, |h t s| ≤ B)
    (hm : ∀ s, (∀ t < n, h t s ≤ h (t+1) s) ∨ (∀ t < n, h (t+1) s ≤ h t s)) :
    ∑ t ∈ range n, ∑ s, |h t s-h (t+1) s| ≤ (Fintype.card S : ℝ)*(2*B) := by
  rw [sum_comm]
  calc
    _ ≤ ∑ _s : S, 2*B := by
      apply sum_le_sum
      intro s _
      have h₀ := abs_le.mp (hh 0 (Nat.zero_le n) s)
      have hₙ := abs_le.mp (hh n le_rfl s)
      rcases hm s with hup | hdown
      · rw [increasing_variation (fun t ↦ h t s) n hup]
        linarith
      · have H := increasing_variation (fun t ↦ -h t s) n
          (fun t ht ↦ neg_le_neg (hdown t ht))
        simp only [neg_sub_neg] at H
        simp_rw [abs_sub_comm (h _ s) (h (_+1) s)]
        linarith only [H,h₀.2,hₙ.1]
    _ = _ := by simp

/-- For a same-date Poisson residual C and directionally monotone state
coordinates, the cumulative expected variance is at most
(1 + 4 |S|) B² + 2 C N B. -/
theorem monotone_corrector_bound (K : Chain S) (h : ℕ → S → ℝ) (n : ℕ) {B C : ℝ}
    (hB : 0 ≤ B) (hh : ∀ t ≤ n, ∀ s, |h t s| ≤ B)
    (hc : ∀ t < n, ∀ s, |h t s - (K.step t s).mean (h t)| ≤ C)
    (hm : ∀ s, (∀ t < n, h t s ≤ h (t+1) s) ∨ (∀ t < n, h (t+1) s ≤ h t s)) :
    (∑ t ∈ range n, innovationVariance K t (h t)) ≤
      (1 + 4*(Fintype.card S : ℝ))*B^2 + 2*C*n*B := by
  let d := fun t ↦ ∑ s, |h t s - h (t+1) s|
  have hd (t : ℕ) (s : S) : |h t s - h (t+1) s| ≤ d t :=
    single_le_sum (fun x _ ↦ abs_nonneg (h t x - h (t+1) x)) (mem_univ s)
  have H := cumulative_variance K h h (fun _ ↦ C) d n hh (fun t ht ↦ hh t ht.le)
    hc (fun t _ s ↦ hd t s)
  rw [sum_add_distrib] at H
  simp only [sum_const, card_range, nsmul_eq_mul] at H
  have ht : ∑ t ∈ range n, d t ≤ (Fintype.card S : ℝ)*(2*B) := temporal_variation h n hh hm
  nlinarith only [H,mul_le_mul_of_nonneg_left ht (show 0 ≤ 2*B by positivity)]


/-- At date t, after starting from s with accumulated deviation z, compute the
conditional expected square of the sum after the next n centered increments. -/
def futureSquare (K : Chain S) (u : ℕ → S → ℝ) : ℕ → ℕ → S → ℝ → ℝ
  | 0, _, _, z => z^2
  | n+1, t, s, z => (K.step t s).mean (fun y ↦
      futureSquare K u n (t+1) y (z + u t y - (K.step t s).mean (u t)))

private def futureVariation (K : Chain S) (u : ℕ → S → ℝ) : ℕ → ℕ → S → ℝ
  | 0, _, _ => 0
  | n+1, t, s => (K.step t s).variance (u t) +
      (K.step t s).mean (fun y ↦ futureVariation K u n (t+1) y)

private theorem shifted_square (p : Prob S) (f : S → ℝ) (z : ℝ) :
    p.mean (fun y ↦ (z+f y-p.mean f)^2) = z^2 + p.variance f := by
  have hfun : (fun y ↦ (z + f y - p.mean f)^2) =
      fun y ↦ (f y - p.mean f)^2 + (2*z)*f y + (z^2-2*z*p.mean f) := by
    funext y; ring
  rw [hfun, Prob.mean_add, Prob.mean_add, Prob.mean_const, Prob.mean_scale]
  unfold Prob.variance
  ring

private theorem conditional_isometry (K : Chain S) (u : ℕ → S → ℝ) (n t : ℕ) (s : S) (z : ℝ) :
    futureSquare K u n t s z = z^2 + futureVariation K u n t s := by
  induction n generalizing t s z with
  | zero => simp [futureSquare,futureVariation]
  | succ n ih =>
    simp only [futureSquare,futureVariation,ih,Prob.mean_add,shifted_square]
    ring

private theorem sum_futureVariation (K : Chain S) (u : ℕ → S → ℝ) (n t : ℕ) :
    (K.law t).mean (futureVariation K u n t) =
      ∑ j ∈ range n, innovationVariance K (t+j) (u (t+j)) := by
  induction n generalizing t with
  | zero => simp [futureVariation]
  | succ n ih =>
    change (K.law t).mean (fun s ↦ (K.step t s).variance (u t) +
      (K.step t s).mean (futureVariation K u n (t+1))) = _
    rw [Prob.mean_add,forward_mean,ih]
    conv_rhs => rw [sum_range_succ']
    simp only [Nat.add_zero,innovationVariance]
    rw [add_comm]
    congr 1
    apply sum_congr rfl
    intro j _
    rw [show t+1+j = t+(j+1) by omega]

/-- Exact second moment of the accumulated martingale, with no independence
assumption between innovations beyond their conditional centering. -/
theorem second_moment_isometry (K : Chain S) (u : ℕ → S → ℝ) (n : ℕ) :
    (K.law 0).mean (fun s ↦ futureSquare K u n 0 s 0) =
      ∑ t ∈ range n, innovationVariance K t (u t) := by
  simp only [conditional_isometry,zero_pow,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_add]
  simpa only [Nat.zero_add] using sum_futureVariation K u n 0

theorem innovation_nonneg (K : Chain S) (t : ℕ) (f : S → ℝ) : 0 ≤ innovationVariance K t f :=
  ((K.law t).mean_const 0).symm.le.trans ((K.law t).mono (fun s ↦
    ((K.step t s).mean_const 0).symm.le.trans ((K.step t s).mono (fun _ ↦ sq_nonneg _))))

/-- Geometric decay of the ratio B(2^k)/2^k makes the normalized dyadic
second moments summable. This includes B(N) ≤ R N^α for any α < 1. -/
theorem dyadic_second_moments (K : Chain S) (h : ℕ → S → ℝ) {R r C : ℝ}
    (hR : 0 ≤ R) (hr : 0 ≤ r) (hr1 : r < 1)
    (hh : ∀ k : ℕ, ∀ t ≤ 2^k, ∀ s, |h t s| ≤ R*(2:ℝ)^k*r^k)
    (hc : ∀ t s, |h t s - (K.step t s).mean (h t)| ≤ C)
    (hm : ∀ s, Monotone (fun t ↦ h t s) ∨ Antitone (fun t ↦ h t s)) :
    Summable (fun k : ℕ ↦ (K.law 0).mean (fun s ↦ futureSquare K h (2^k) 0 s 0) /
      ((2:ℝ)^k)^2) := by
  simp_rw [second_moment_isometry]
  let A := (1 + 4*(Fintype.card S : ℝ))*R^2
  apply Summable.of_nonneg_of_le (f := fun k : ℕ ↦ (A+2*C*R)*r^k)
  · intro k
    exact div_nonneg (sum_nonneg fun t _ ↦ innovation_nonneg K t _) (sq_nonneg _)
  · intro k
    have hmono (s : S) := (hm s).imp
      (fun hu t (_ : t < (2^k:ℕ)) ↦ hu (Nat.le_succ t))
      (fun hd t (_ : t < (2^k:ℕ)) ↦ hd (Nat.le_succ t))
    have H := monotone_corrector_bound K h (2^k) (by positivity) (hh k) (fun t _ ↦ hc t) hmono
    have hp : 0 < (2:ℝ)^k := by positivity
    have hsmall : (r^k)^2 ≤ r^k := by
      have hx : r^k ≤ 1 := pow_le_one₀ hr hr1.le
      nlinarith [mul_nonneg (pow_nonneg hr k) (sub_nonneg.mpr hx)]
    have hA : 0 ≤ A := by dsimp [A]; positivity
    push_cast at H
    calc
      _ ≤ ((1 + 4*(Fintype.card S : ℝ))*(R*(2:ℝ)^k*r^k)^2 +
          2*C*((2:ℝ)^k)*(R*(2:ℝ)^k*r^k)) / ((2:ℝ)^k)^2 :=
        div_le_div_of_nonneg_right H (sq_nonneg _)
      _ = A*(r^k)^2 + 2*C*R*r^k := by dsimp [A]; field_simp
      _ ≤ _ := by linarith only [mul_le_mul_of_nonneg_left hsmall hA]
  · exact (summable_geometric_of_lt_one hr hr1).mul_left _


/-- Exact probability of crossing the absolute threshold through the next n
steps, including the currently accumulated sum z. -/
def hit (K : Chain S) (u : ℕ → S → ℝ) (L : ℝ) : ℕ → ℕ → S → ℝ → ℝ
  | 0, _, _, z => if L ≤ |z| then 1 else 0
  | n+1, t, s, z => if L ≤ |z| then 1 else (K.step t s).mean (fun y ↦
      hit K u L n (t+1) y (z + u t y - (K.step t s).mean (u t)))

private theorem futureVariation_nonneg (K : Chain S) (u : ℕ → S → ℝ) (n t : ℕ) (s : S) :
    0 ≤ futureVariation K u n t s := by
  induction n generalizing t s with
  | zero => exact le_rfl
  | succ n ih =>
    apply add_nonneg
    · exact ((K.step t s).mean_const 0).symm.le.trans ((K.step t s).mono (fun _ ↦ sq_nonneg _))
    · exact ((K.step t s).mean_const 0).symm.le.trans ((K.step t s).mono (ih (t+1)))

private theorem hit_nonneg (K : Chain S) (u : ℕ → S → ℝ) (L : ℝ) (n t : ℕ) (s : S) (z : ℝ) :
    0 ≤ hit K u L n t s z := by
  induction n generalizing t s z with
  | zero => simp [hit]; split <;> norm_num
  | succ n ih =>
    rw [hit]; split
    · norm_num
    · exact ((K.step t s).mean_const 0).symm.le.trans
        ((K.step t s).mono (fun y ↦ ih (t+1) y _))

/-- A finite-tree maximal inequality proved by stopping at the actual first
crossing, so control at the dyadic endpoints also controls intermediate dates. -/
theorem maximal_bound (K : Chain S) (u : ℕ → S → ℝ) {L : ℝ} (hL : 0 ≤ L)
    (n t : ℕ) (s : S) (z : ℝ) : L^2 * hit K u L n t s z ≤ futureSquare K u n t s z := by
  have crossed (k j : ℕ) (x : S) {w : ℝ} (hw : L ≤ |w|) : L^2 ≤ futureSquare K u k j x w := by
    rw [conditional_isometry]
    have hk : L^2 ≤ w^2 := by simpa only [sq_abs] using pow_le_pow_left₀ hL hw 2
    linarith only [hk,futureVariation_nonneg K u k j x]
  induction n generalizing t s z with
  | zero =>
    rw [hit]; split
    · rename_i h
      simpa only [mul_one] using crossed 0 t s h
    · simp [futureSquare, sq_nonneg]
  | succ n ih =>
    rw [hit]; split
    · rename_i h
      simpa only [mul_one] using crossed (n+1) t s h
    · rw [futureSquare, ← Prob.mean_scale]
      exact (K.step t s).mono (fun y ↦ ih (t+1) y _)

def hitProb (K : Chain S) (u : ℕ → S → ℝ) (n : ℕ) (L : ℝ) : ℝ :=
  (K.law 0).mean (fun s ↦ hit K u L n 0 s 0)

/-- Summability of the probabilities of a crossing anywhere in each dyadic
prefix. Every infinite path law realizing these finite probabilities therefore
satisfies the Borel–Cantelli condition for sublinear fluctuations. -/
theorem dyadic_maximal (K : Chain S) (u : ℕ → S → ℝ)
    (hs : Summable (fun k : ℕ ↦ (K.law 0).mean (fun s ↦ futureSquare K u (2^k) 0 s 0) /
      ((2:ℝ)^k)^2)) {ε : ℝ} (hε : 0 < ε) :
    Summable (fun k : ℕ ↦ hitProb K u (2^k) (ε*(2:ℝ)^k)) := by
  apply Summable.of_nonneg_of_le (f := fun k : ℕ ↦
    ((K.law 0).mean (fun s ↦ futureSquare K u (2^k) 0 s 0) / ((2:ℝ)^k)^2) / ε^2)
  · intro k
    exact ((K.law 0).mean_const 0).symm.le.trans
      ((K.law 0).mono (fun s ↦ hit_nonneg K u _ _ _ s _))
  · intro k
    have hk := (K.law 0).mono (fun s ↦ maximal_bound K u
      (show 0 ≤ ε*(2:ℝ)^k by positivity) (2^k) 0 s 0)
    rw [Prob.mean_scale] at hk
    rw [div_div,le_div_iff₀ (by positivity)]
    unfold hitProb
    nlinarith only [hk]
  · exact hs.div_const _

open Filter MeasureTheory
open scoped Topology ENNReal

/-- Every path law realizing the finite Markov first-crossing probabilities has
sublinear cumulative innovations almost surely. The finite-dimensional matching
hypothesis identifies the given process M with the finite recursions above. -/
theorem ae_sublinear {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (K : Chain S) (u : ℕ → S → ℝ) (M : ℕ → Ω → ℝ)
    (hs : Summable (fun k : ℕ ↦ (K.law 0).mean (fun s ↦ futureSquare K u (2^k) 0 s 0) /
      ((2:ℝ)^k)^2))
    (hmatch : ∀ (n : ℕ) (L : ℝ), μ {ω | ∃ j ≤ n, L ≤ |M j ω|} ≤
      ENNReal.ofReal (hitProb K u n L)) :
    ∀ᵐ ω ∂μ, Tendsto (fun n : ℕ ↦ M n ω / n) atTop (𝓝 0) := by
  let δ := fun m : ℕ ↦ 1 / ((m:ℝ)+1)
  let bad := fun m k : ℕ ↦ {ω | ∃ j ≤ (2^k:ℕ), δ m*(2:ℝ)^k ≤ |M j ω|}
  have hδ (m : ℕ) : 0 < δ m := by dsimp [δ]; positivity
  have hbc (m : ℕ) : ∀ᵐ ω ∂μ, ∀ᶠ k in atTop, ω ∉ bad m k := by
    apply ae_eventually_notMem
    apply ne_top_of_le_ne_top (dyadic_maximal K u hs (hδ m)).tsum_ofReal_ne_top
    exact ENNReal.tsum_le_tsum (fun k ↦ hmatch (2^k) (δ m*(2:ℝ)^k))
  filter_upwards [ae_all_iff.mpr hbc] with ω hw
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨m,hm⟩ := exists_nat_one_div_lt (half_pos hε)
  have hm' : 2*δ m < ε := by dsimp [δ]; linarith
  obtain ⟨k₀,hk₀⟩ := eventually_atTop.mp (hw m)
  filter_upwards [eventually_ge_atTop (2^k₀ : ℕ)] with n hn
  let b := Nat.log 2 n
  have hnpos : 0 < n := (pow_pos (by decide : (0:ℕ) < 2) _).trans_le hn
  have hnreal : (0:ℝ) < n := Nat.cast_pos.mpr hnpos
  have hbk : k₀ ≤ b := Nat.le_log_of_pow_le (by decide) hn
  have htop : n ≤ 2^(b+1) := (Nat.lt_pow_succ_log_self (by decide : 1 < 2) n).le
  have hfloor : (2:ℝ)^b ≤ n := by exact_mod_cast Nat.pow_log_le_self 2 hnpos.ne'
  have hsmall : |M n ω| < δ m*(2:ℝ)^(b+1) :=
    lt_of_not_ge fun h ↦ hk₀ (b+1) (hbk.trans (Nat.le_succ b)) ⟨n,htop,h⟩
  rw [Real.dist_eq,sub_zero,abs_div,abs_of_pos hnreal,div_lt_iff₀ hnreal]
  calc
    _ < δ m*(2:ℝ)^(b+1) := hsmall
    _ ≤ (2*δ m)*n := by
      rw [pow_succ]
      linarith only [mul_le_mul_of_nonneg_left hfloor (hδ m).le]
    _ < ε*n := mul_lt_mul_of_pos_right hm' hnreal

/-- For a polynomially sublinear corrector bound on dyadic prefixes, one obtains
almost sure convergence of the normalized innovation sum on any realizing law.
A finite transient before coordinate monotonicity may be removed by starting the
chain at its terminal marginal and renumbering the dates. -/
theorem polynomial_corrector_slln {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (K : Chain S) (h : ℕ → S → ℝ) (M : ℕ → Ω → ℝ) {R α C : ℝ} (hR : 0 ≤ R) (hα : α < 1)
    (hh : ∀ k : ℕ, ∀ t ≤ 2^k, ∀ s, |h t s| ≤ R*((2:ℝ)^k)^α)
    (hc : ∀ t s, |h t s - (K.step t s).mean (h t)| ≤ C)
    (hm : ∀ s, Monotone (fun t ↦ h t s) ∨ Antitone (fun t ↦ h t s))
    (hmatch : ∀ (n : ℕ) (L : ℝ), μ {ω | ∃ j ≤ n, L ≤ |M j ω|} ≤
      ENNReal.ofReal (hitProb K h n L)) :
    ∀ᵐ ω ∂μ, Tendsto (fun n : ℕ ↦ M n ω / n) atTop (𝓝 0) := by
  apply ae_sublinear μ K h M _ hmatch
  apply dyadic_second_moments K h hR
    (show 0 ≤ (2:ℝ)^(α-1) from Real.rpow_nonneg (by norm_num) _)
    (Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (sub_neg.mpr hα)) _ hc hm
  intro k t ht s
  have H := hh k t ht s
  rw [← Real.rpow_natCast_mul (by norm_num) k α, mul_comm (k:ℝ) α,
    Real.rpow_mul_natCast (by norm_num) α k] at H
  rw [mul_assoc, ← mul_pow, Real.rpow_sub_one (by norm_num), show (2:ℝ)*(2^α/2) = 2^α by ring]
  exact H

#print axioms cross_time_bound
#print axioms temporal_variation
#print axioms monotone_corrector_bound
#print axioms second_moment_isometry
#print axioms dyadic_second_moments
#print axioms maximal_bound
#print axioms dyadic_maximal
#print axioms ae_sublinear
#print axioms polynomial_corrector_slln

end
end EvolvingBias
