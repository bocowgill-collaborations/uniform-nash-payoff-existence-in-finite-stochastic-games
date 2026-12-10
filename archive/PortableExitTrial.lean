import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Finite adaptive trials for a portable stochastic exit

This is the finite-tree comparison in `pure-base-portable-kernel-closure.md`.
A complete tuple delivers its physical law on all successors. An unsupported
move stops the tree. A proper partial tuple starts a return procedure whose
successful transcripts may lead to different subsequent trees.
-/

namespace PortableExitTrial

noncomputable section

def mean {ι : Type*} [Fintype ι] (p f : ι → ℝ) : ℝ := ∑ i, p i*f i

private theorem mono {ι : Type*} [Fintype ι] (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i)
    {f g : ι → ℝ} (h : ∀ i, f i ≤ g i) : mean p f ≤ mean p g :=
  Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (h i) (hp i))

private theorem affine {ι : Type*} [Fintype ι] (p f g : ι → ℝ) (w c d : ℝ) :
    mean p (fun i => w+c*f i+d*g i) =
      (∑ i, p i)*w + c*mean p f + d*mean p g := by
  simp only [mean, mul_add, Finset.sum_add_distrib, Finset.sum_mul, Finset.mul_sum]
  simp only [mul_left_comm]

structure Attempt (k : ℕ) where
  unsupported : ℝ
  complete : ℝ
  proper : ℝ
  flagValue : ℝ
  fail : ℝ
  failValue : ℝ
  back : Fin k → ℝ
  flag_nonneg : 0 ≤ unsupported
  complete_nonneg : 0 ≤ complete
  proper_nonneg : 0 ≤ proper
  split_mass : unsupported + complete + proper = 1
  fail_nonneg : 0 ≤ fail
  back_nonneg : ∀ j, 0 ≤ back j
  route_mass : fail + ∑ j, back j = 1

inductive Tree : ℕ → Type
  | timeout (v : ℝ) : Tree 0
  | trial {n k : ℕ} (a : Attempt k) (kids : Fin k → Tree n) : Tree (n+1)

/-- The successful full tuple is integrated against its entire physical law;
there is no filter on whether its successor is inside the region. -/
def value {S : Type*} [Fintype S] (ν W : S → ℝ) : {n : ℕ} → Tree n → ℝ
  | _, .timeout v => v
  | _, .trial a kids => a.unsupported*a.flagValue + a.complete*mean ν W +
      a.proper*(a.fail*a.failValue + mean a.back (fun j => value ν W (kids j)))

def flagProbability : {n : ℕ} → Tree n → ℝ
  | _, .timeout _ => 0
  | _, .trial a kids => a.unsupported + a.proper*mean a.back (fun j => flagProbability (kids j))

def returnCount : {n : ℕ} → Tree n → ℝ
  | _, .timeout _ => 0
  | _, .trial a kids => a.proper*(1 + mean a.back (fun j => returnCount (kids j)))

/-- The one-return inequality credits every successful return at the common
promise w and every failed return at the actual failure value. -/
def Admissible (w c d : ℝ) : {n : ℕ} → Tree n → Prop
  | _, .timeout v => v ≤ w
  | _, .trial a kids => a.flagValue ≤ w+c ∧
      a.fail*a.failValue+(∑ j, a.back j)*w ≤ w+d ∧
      ∀ j, Admissible w c d (kids j)

theorem adaptive_charge {S : Type*} [Fintype S] (ν W : S → ℝ) {c d : ℝ} {n : ℕ}
    (T : Tree n) (hT : Admissible (mean ν W) c d T) :
    value ν W T ≤ mean ν W + c*flagProbability T + d*returnCount T := by
  induction T with
  | timeout v => simpa [value, flagProbability, returnCount, Admissible] using hT
  | trial a kids ih =>
    obtain ⟨hf, hr, hk⟩ := hT
    let w := mean ν W
    let F := mean a.back (fun j => flagProbability (kids j))
    let R := mean a.back (fun j => returnCount (kids j))
    have hkids := mono a.back a.back_nonneg (fun j => ih j (hk j))
    rw [affine] at hkids
    have hroute : a.fail*a.failValue + mean a.back (fun j => value ν W (kids j))
        ≤ w+d+c*F+d*R := by
      dsimp only [w, F, R]
      linarith only [hr, hkids]
    change a.unsupported*a.flagValue + a.complete*w +
      a.proper*(a.fail*a.failValue + mean a.back (fun j => value ν W (kids j))) ≤
      w + c*(a.unsupported+a.proper*F) + d*(a.proper*(1+R))
    calc
      _ ≤ a.unsupported*(w+c) + a.complete*w + a.proper*(w+d+c*F+d*R) :=
        add_le_add (add_le_add (mul_le_mul_of_nonneg_left hf a.flag_nonneg) le_rfl)
          (mul_le_mul_of_nonneg_left hroute a.proper_nonneg)
      _ = _ := by
        linear_combination w*a.split_mass

private theorem constant_bound {k : ℕ} (a : Attempt k) (f : Fin k → ℝ) {v : ℝ}
    (hv : 0 ≤ v) (hf : ∀ j, f j ≤ v) : mean a.back f ≤ v := by
  calc
    _ ≤ mean a.back (fun _ => v) := mono a.back a.back_nonneg hf
    _ = (∑ j, a.back j)*v := (Finset.sum_mul ..).symm
    _ ≤ 1*v := mul_le_mul_of_nonneg_right (by linarith only [a.route_mass, a.fail_nonneg]) hv
    _ = v := one_mul _

theorem count_bounds {n : ℕ} (T : Tree n) :
    flagProbability T ≤ 1 ∧ returnCount T ≤ (n : ℝ) := by
  induction T with
  | timeout v => simp [flagProbability, returnCount]
  | @trial n k a kids ih =>
    have hf := constant_bound a _ zero_le_one (fun j => (ih j).1)
    have hr := constant_bound a _ (Nat.cast_nonneg n) (fun j => (ih j).2)
    have hp : a.proper ≤ 1 := by linarith only [a.split_mass, a.flag_nonneg, a.complete_nonneg]
    constructor
    · change a.unsupported+a.proper*_ ≤ 1
      linarith only [mul_le_mul_of_nonneg_left hf a.proper_nonneg, a.split_mass, a.complete_nonneg]
    · change a.proper*(1+_) ≤ ((n+1 : ℕ) : ℝ)
      rw [Nat.cast_add, Nat.cast_one]
      calc
        _ ≤ a.proper*(1+(n : ℝ)) := mul_le_mul_of_nonneg_left (add_le_add le_rfl hr) a.proper_nonneg
        _ ≤ 1*(1+(n : ℝ)) := mul_le_mul_of_nonneg_right hp (by linarith only [Nat.cast_nonneg (α := ℝ) n])
        _ = _ := by ring

/-- The same unsupported error is paid at most once, independently of the
number of attempts or the strategy used following an earlier return. -/
theorem portable_upper {S : Type*} [Fintype S] (ν W : S → ℝ) {c d : ℝ}
    (hc : 0 ≤ c) (hd : 0 ≤ d) {n : ℕ} (T : Tree n)
    (hT : Admissible (mean ν W) c d T) :
    value ν W T ≤ mean ν W+c+(n : ℝ)*d := by
  have hh := adaptive_charge ν W T hT
  obtain ⟨hf, hr⟩ := count_bounds T
  linarith only [hh, mul_le_mul_of_nonneg_left hf hc, mul_le_mul_of_nonneg_left hr hd]

/-- The kernel of a full replacement is preserved by adaptive selection of the
trial date. For a fixed successor its subprobability is its physical row
probability multiplied by the mass of all full replacements. -/
def successfulMass (prob : ℝ) : {n : ℕ} → Tree n → ℝ
  | _, .timeout _ => 0
  | _, .trial a kids => a.complete*prob + a.proper*mean a.back (fun j => successfulMass prob (kids j))

theorem successful_law (prob : ℝ) {n : ℕ} (T : Tree n) :
    successfulMass prob T = successfulMass 1 T * prob := by
  induction T with
  | timeout v => simp [successfulMass]
  | trial a kids ih =>
    simp only [successfulMass, ih, mul_one, mean]
    simp only [← mul_assoc, ← Finset.sum_mul]
    ring

theorem tremble_union {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) (k : ℕ) :
    1-(1-t)^k ≤ (k : ℝ)*t := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hp : (1-t)^k ≤ 1 := pow_le_one₀ (sub_nonneg.mpr ht') (by linarith)
    rw [pow_succ, Nat.cast_succ]
    linarith only [ih, mul_le_mul_of_nonneg_right hp ht]

/-- Conditional on any own unsupported action, the independent rivals still
have their prescribed probability of the no-replacement tuple. This inequality
bounds the actual outcome mean, without conditioning on a rival move first. -/
theorem conditional_flag_cap {I : Type*} [Fintype I] [DecidableEq I] (p floor : I → ℝ)
    (base : I) (hp : ∀ i, 0 ≤ p i) (hmass : ∑ i, p i = 1)
    {w M t : ℝ} {k : ℕ} (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hbase : (1-t)^k ≤ p base) (hcap : floor base ≤ w) (hM : ∀ i, |floor i| ≤ M) :
    mean p floor ≤ w+2*M*((k : ℝ)*t) := by
  have hM₀ : 0 ≤ M := (abs_nonneg _).trans (hM base)
  have hpoint (i : I) : floor i ≤ floor base + (2*M - if i=base then 2*M else 0) := by
    by_cases he : i=base
    · simp [he]
    · simp only [if_neg he, sub_zero]
      linarith only [(abs_le.mp (hM i)).2, (abs_le.mp (hM base)).1]
  have h := mono p hp hpoint
  have heq : mean p (fun i => floor base + (2*M - if i=base then 2*M else 0)) =
      floor base + 2*M*(1-p base) := by
    simp [mean, mul_add, mul_sub, mul_ite, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      ← Finset.sum_mul, hmass]
    ring
  have hprob : 1-p base ≤ (k : ℝ)*t := by linarith only [hbase, tremble_union ht ht' k]
  rw [heq] at h
  exact h.trans (add_le_add hcap (mul_le_mul_of_nonneg_left hprob (by linarith)))

/-- The actual joint law of own and rival actions is a product conditional on
the pre-attempt history. Integrating over the unsupported own actions gives
the error times the flag mass. This also covers flag mass zero. -/
theorem independent_flag_mass_bound {A I : Type*} [Fintype I] [DecidableEq I]
    (flag : Finset A) (own : A → ℝ) (rivals : I → ℝ) (floor : A → I → ℝ) (base : I)
    (hx : ∀ a ∈ flag, 0 ≤ own a) (hp : ∀ i, 0 ≤ rivals i) (hmass : ∑ i, rivals i = 1)
    {w M t : ℝ} {k : ℕ} (ht : 0 ≤ t) (ht' : t ≤ 1) (hbase : (1-t)^k ≤ rivals base)
    (hcap : ∀ a ∈ flag, floor a base ≤ w) (hM : ∀ a ∈ flag, ∀ i, |floor a i| ≤ M) :
    (∑ a ∈ flag, ∑ i, (own a*rivals i)*floor a i) ≤
      (∑ a ∈ flag, own a)*(w+2*M*((k : ℝ)*t)) := by
  calc
    _ = ∑ a ∈ flag, own a*mean rivals (floor a) := by simp only [mean, Finset.mul_sum, mul_assoc]
    _ ≤ ∑ a ∈ flag, own a*(w+2*M*((k : ℝ)*t)) := by
      apply Finset.sum_le_sum
      intro a ha
      exact mul_le_mul_of_nonneg_left
        (conditional_flag_cap rivals (floor a) base hp hmass ht ht' hbase (hcap a ha) (hM a ha)) (hx a ha)
    _ = _ := (Finset.sum_mul ..).symm

#print axioms adaptive_charge
#print axioms portable_upper
#print axioms successful_law
#print axioms conditional_flag_cap
#print axioms independent_flag_mass_bound

end

end PortableExitTrial
