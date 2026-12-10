module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Algebra.BigOperators.Group.List.Basic
public import Mathlib.Data.List.Sublists
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring

/-! # Backward quitting races and independent thinning

Rank zero is the final microdate, so a larger rank starts earlier. The pair
race is conditional on both actors intending to quit. The finite-coordinate
calculation uses independent Bernoulli bits on an enumeration of the players.
-/

public section

namespace BackwardQuitRace

noncomputable section

def mass (a : ℝ) (k : ℕ) := (1-a)*a^k

/-- Given the other rank k, strictly earlier dates are exactly k+1+j. -/
def earlier (a : ℝ) (k : ℕ) : ℝ := ∑' j : ℕ, mass a (k+1+j)

theorem geom_tail {a : ℝ} (ha : 0 ≤ a) (ha' : a < 1) (k : ℕ) :
    (∑' j : ℕ, mass a (k+j)) = a^k := by
  have he (j : ℕ) : mass a (k+j) = ((1-a)*a^k)*a^j := by simp [mass, pow_add, mul_assoc]
  simp only [he, tsum_mul_left, tsum_geometric_of_lt_one ha ha']
  field_simp [sub_ne_zero.mpr ha'.ne']

theorem mass_one {a : ℝ} (ha : 0 ≤ a) (ha' : a < 1) : (∑' j, mass a j) = 1 := by
  simpa using geom_tail ha ha' 0

theorem earlier_eq {a : ℝ} (ha : 0 ≤ a) (ha' : a < 1) (k : ℕ) :
    earlier a k = a^(k+1) := geom_tail ha ha' (k+1)

def rate (b c : ℝ) : ℝ := c/(b+c)

theorem rate_bounds {b c : ℝ} (hb : 0 < b) (hc : 0 ≤ c) :
    0 ≤ rate b c ∧ rate b c < 1 := by
  have hd : 0 < b+c := by linarith
  exact ⟨div_nonneg hc hd.le, (div_lt_one hd).mpr (by linarith)⟩

/-- Conditional on an arbitrary opposing rank, the negative receipt from the
earlier event is exactly offset by the positive tie receipt. -/
theorem fair_at_rank {b c : ℝ} (hb : 0 < b) (hc : 0 ≤ c) (k : ℕ) :
    (-b)*earlier (rate b c) k + c*mass (rate b c) k = 0 := by
  obtain ⟨h₁,h₂⟩ := rate_bounds hb hc
  have he : (-b)*rate b c + c*(1-rate b c) = 0 := by
    unfold rate
    field_simp [show b+c ≠ 0 by linarith]
    ring
  rw [earlier_eq h₁ h₂, pow_succ]
  unfold mass
  linear_combination (rate b c)^k * he

def tie (a b : ℝ) : ℝ := ∑' k : ℕ, mass a k * mass b k

/-- First actor's independent rank exceeds the second actor's. -/
def wins (a b : ℝ) : ℝ := ∑' k : ℕ, mass b k * earlier a k

private theorem product_bounds {a b : ℝ} (ha : 0 ≤ a) (ha' : a < 1)
    (hb : 0 ≤ b) (hb' : b < 1) : 0 ≤ a*b ∧ a*b < 1 :=
  ⟨mul_nonneg ha hb, (mul_le_mul_of_nonneg_right ha'.le hb).trans_lt (by simpa using hb')⟩

theorem tie_eq {a b : ℝ} (ha : 0 ≤ a) (ha' : a < 1) (hb : 0 ≤ b) (hb' : b < 1) :
    tie a b = (1-a)*(1-b)/(1-a*b) := by
  obtain ⟨h₁,h₂⟩ := product_bounds ha ha' hb hb'
  have he (k : ℕ) : mass a k * mass b k = ((1-a)*(1-b))*(a*b)^k := by
    simp only [mass, mul_pow]
    ring
  simp only [tie, he, tsum_mul_left, tsum_geometric_of_lt_one h₁ h₂, div_eq_mul_inv]

theorem wins_eq {a b : ℝ} (ha : 0 ≤ a) (ha' : a < 1) (hb : 0 ≤ b) (hb' : b < 1) :
    wins a b = a*(1-b)/(1-a*b) := by
  obtain ⟨h₁,h₂⟩ := product_bounds ha ha' hb hb'
  have he (k : ℕ) : mass b k * earlier a k = (a*(1-b))*(a*b)^k := by
    simp only [mass, earlier_eq ha ha', pow_succ, mul_pow]
    ring
  simp only [wins, he, tsum_mul_left, tsum_geometric_of_lt_one h₁ h₂, div_eq_mul_inv]

/-- The mutual tie has mass 1/(1+cᵢ/bᵢ+cⱼ/bⱼ). The strict earlier masses
are proportional to the initiating actor's own odds c/b. -/
theorem two_intended {bi ci bj cj : ℝ} (hbi : 0 < bi) (hci : 0 ≤ ci)
    (hbj : 0 < bj) (hcj : 0 ≤ cj) :
    let ai := rate bi ci
    let aj := rate bj cj
    tie ai aj = 1/(1+ci/bi+cj/bj) ∧
    wins ai aj = (ci/bi)*tie ai aj ∧ wins aj ai = (cj/bj)*tie ai aj := by
  dsimp only
  obtain ⟨hi,hi'⟩ := rate_bounds hbi hci
  obtain ⟨hj,hj'⟩ := rate_bounds hbj hcj
  rw [tie_eq hi hi' hj hj', wins_eq hi hi' hj hj', wins_eq hj hj' hi hi', mul_comm (rate bj cj) (rate bi ci)]
  have hd : 0 < 1+ci/bi+cj/bj := by linarith only [div_nonneg hci hbi.le, div_nonneg hcj hbj.le]
  have hz := sub_ne_zero.mpr (product_bounds hi hi' hj hj').2.ne'
  have hdi : bi+ci ≠ 0 := by linarith
  have hdj : bj+cj ≠ 0 := by linarith
  constructor
  · apply (div_eq_div_iff hz hd.ne').mpr
    unfold rate
    field_simp
    ring
  · constructor <;> unfold rate <;> field_simp <;> ring

section FiniteThinning

variable {I : Type*} [DecidableEq I]

/-- Independent Bernoulli evaluation of f on the final active subset. -/
def bernoulli : List I → (I → ℝ) → (Finset I → ℝ) → Finset I → ℝ
  | [], _, f, T => f T
  | j::js, p, f, T => (1-p j)*bernoulli js p f T + p j*bernoulli js p f (insert j T)

def difference : List I → (Finset I → ℝ) → Finset I → ℝ
  | [], f, T => f T
  | j::js, f, T => difference js f (insert j T) - difference js f T

def weight (p : I → ℝ) (U : List I) : ℝ := (U.map p).prod

private theorem expand_cons {J : Type*} (ts : List J) (w f g : J → ℝ) (p : ℝ) :
    (1-p)*(ts.map (fun t => w t*f t)).sum + p*(ts.map (fun t => w t*g t)).sum =
    (ts.map (fun t => w t*f t)).sum + (ts.map (fun t => (p*w t)*(g t-f t))).sum := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    simp only [List.map_cons, List.sum_cons]
    linear_combination ih

/-- For a list enumerating a finite set without repetition, sublists' indexes
each subset once. Its coefficient is the ordinary iterated finite difference. -/
theorem bernoulli_expansion (js : List I) (p : I → ℝ) (f : Finset I → ℝ) (T : Finset I) :
    bernoulli js p f T = (js.sublists'.map (fun U => weight p U*difference U f T)).sum := by
  induction js generalizing T with
  | nil => simp [bernoulli, weight, difference]
  | cons j js ih =>
    simp only [bernoulli, ih, List.sublists'_cons, List.map_append, List.sum_append, List.map_map]
    exact expand_cons js.sublists' (weight p) (fun U => difference U f T)
      (fun U => difference U f (insert j T)) (p j)

omit [DecidableEq I] in
private theorem weight_div (U : List I) (y α : I → ℝ) :
    weight (fun j => y j / α j) U = weight y U / weight α U := by
  induction U with
  | nil => simp [weight]
  | cons a u ih =>
    change (y a / α a) * weight (fun j => y j / α j) u = (y a * weight y u) / (α a * weight α u)
    rw [ih, div_mul_div_comm]

/-- The coefficient after independent thinning is Δ_U f / ∏_{j∈U} α_j.
The probability interpretation uses positive α and 0 ≤ y ≤ α. -/
theorem scaled_expansion (js : List I) (y α : I → ℝ) (f : Finset I → ℝ) :
    bernoulli js (fun j => y j / α j) f ∅ =
      (js.sublists'.map (fun U => weight y U * (difference U f ∅ / weight α U))).sum := by
  rw [bernoulli_expansion]
  simp only [weight_div, div_mul_eq_mul_div, mul_div_assoc]

end FiniteThinning

#print axioms fair_at_rank
#print axioms tie_eq
#print axioms wins_eq
#print axioms two_intended
#print axioms scaled_expansion

end

end BackwardQuitRace
