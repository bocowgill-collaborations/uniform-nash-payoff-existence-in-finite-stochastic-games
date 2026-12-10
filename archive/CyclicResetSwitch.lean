import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Row security on the switch to a deterministic cycle

The cyclic part of `deterministic-cycle-regional-selection.md` uses the same next
live state for every action on survival. The high column is centered at the
uniform mean of the optimal value. We also check the error reintroduced by
evaluating the high-column hazard at the incumbent rivals.
-/

namespace CyclicResetSwitch

noncomputable section

def residual (B h next current α m : ℝ) : ℝ :=
  B + (1-h)*next - current + α*(m-current)

def high (B h next current avg α β m W : ℝ) : ℝ :=
  B - h*W + h*(avg-next) + α*(m-current) + β*(avg-W)

/-- Correcting by the cyclic change of potential gives the true residual and
the term whose sign determines the centered price at the high endpoint. -/
theorem high_corrected (B h next current avg α β m W : ℝ) :
    high B h next current avg α β m W + (next-current) =
    residual B h next current α m + (h+β)*(avg-W) := by
  unfold high residual
  ring

def blendAtFloor (score h next current avg α β θ m : ℝ) : ℝ :=
  score + θ*(h*(avg-next) + α*(m-current) + β*(avg-m)) + (next-current)

/-- At the trial floor, the blended expression against the same perturbed
rivals has this exact excess over the cyclic discounted Bellman residual. -/
theorem switch_identity (B h next current avg α β θ m : ℝ) :
    blendAtFloor (B-h*m) h next current avg α β θ m =
    residual B h next current α m + h*((1-θ)*next+θ*avg-m) +
      (1-θ)*α*(current-m) + θ*β*(avg-m) := by
  unfold blendAtFloor residual
  ring

theorem switch_security {B h next current avg α β θ m : ℝ}
    (hh : 0 ≤ h) (hα : 0 ≤ α) (hβ : 0 ≤ β) (hθ : 0 ≤ θ) (hθ' : θ ≤ 1)
    (hn : m ≤ next) (hc : m ≤ current) (hb : m ≤ avg) :
    residual B h next current α m ≤ blendAtFloor (B-h*m) h next current avg α β θ m := by
  rw [switch_identity]
  have hw : 0 ≤ (1-θ)*next + θ*avg - m := by
    linarith only [mul_nonneg (sub_nonneg.mpr hθ') (sub_nonneg.mpr hn),
      mul_nonneg hθ (sub_nonneg.mpr hb)]
  linarith only [mul_nonneg hh hw,
    mul_nonneg (mul_nonneg (sub_nonneg.mpr hθ') hα) (sub_nonneg.mpr hc),
    mul_nonneg (mul_nonneg hθ hβ) (sub_nonneg.mpr hb)]

/-- Replacing the perturbed hazard by the incumbent one in the high correction
costs a hazard error times the value range, in addition to the score error. -/
theorem restoration_bound {raw B h h₀ next current avg α β θ m e d osc : ℝ}
    (hθ : 0 ≤ θ) (he : |raw-(B-h*m)| ≤ e) (hd : |h₀-h| ≤ d)
    (ho : |avg-next| ≤ osc) :
    |blendAtFloor raw h₀ next current avg α β θ m -
      blendAtFloor (B-h*m) h next current avg α β θ m| ≤ e + θ*d*osc := by
  have h :
      blendAtFloor raw h₀ next current avg α β θ m -
      blendAtFloor (B-h*m) h next current avg α β θ m =
      (raw-(B-h*m)) + θ*(h₀-h)*(avg-next) := by unfold blendAtFloor; ring
  rw [h]
  refine (abs_add_le _ _).trans (add_le_add he ?_)
  rw [abs_mul, abs_mul, abs_of_nonneg hθ]
  exact mul_le_mul (mul_le_mul_of_nonneg_left hd hθ) ho (abs_nonneg _)
    (mul_nonneg hθ ((abs_nonneg _).trans hd))

variable {S A : Type*} [Fintype S]

def uniformValue (U : S → ℝ) : ℝ := (∑ s, U s) / (Fintype.card S : ℝ)

theorem le_uniformValue [Nonempty S] (U : S → ℝ) {m : ℝ} (hm : ∀ s, m ≤ U s) :
    m ≤ uniformValue U := by
  unfold uniformValue
  apply (le_div_iff₀ (Nat.cast_pos.mpr Fintype.card_pos)).mpr
  calc
    _ = ∑ _s : S, m := by simp [mul_comm]
    _ ≤ _ := Finset.sum_le_sum (fun s _ => hm s)

theorem cycle_drift (P : Equiv.Perm S) (U : S → ℝ) :
    ∑ s, (U (P s) - U s) = 0 := by rw [Finset.sum_sub_distrib, Equiv.sum_comp P U, sub_self]

/-- At the high endpoint, centering the uniform sum of statewise high-column
maxima forces the price to equal the uniform value and every maximizing action
to attain residual zero. Statewise Bellman optimality is an explicit premise. -/
theorem high_endpoint [Nonempty S] (P : Equiv.Perm S) (U : S → ℝ)
    (B h : S → A → ℝ) (α β m W : ℝ) (hβ : 0 < β) (hh : ∀ s a, 0 ≤ h s a)
    (top : S → ℝ)
    (hupper : ∀ s a, high (B s a) (h s a) (U (P s)) (U s) (uniformValue U) α β m W ≤ top s)
    (hatt : ∀ s, ∃ a, high (B s a) (h s a) (U (P s)) (U s) (uniformValue U) α β m W = top s)
    (hcenter : ∑ s, top s = 0)
    (hf : ∀ s a, residual (B s a) (h s a) (U (P s)) (U s) α m ≤ 0)
    (hbest : ∀ s, ∃ a, residual (B s a) (h s a) (U (P s)) (U s) α m = 0) :
    W = uniformValue U ∧ ∀ s a,
      high (B s a) (h s a) (U (P s)) (U s) (uniformValue U) α β m W = top s →
      residual (B s a) (h s a) (U (P s)) (U s) α m = 0 := by
  let z (s : S) := top s + (U (P s) - U s)
  have hz : ∑ s, z s = 0 := by simp only [z, Finset.sum_add_distrib, hcenter, cycle_drift, add_zero]
  have bound (s : S) (a : A) :
      residual (B s a) (h s a) (U (P s)) (U s) α m +
        (h s a+β)*(uniformValue U-W) ≤ z s := by
    rw [← high_corrected]
    exact add_le_add (hupper s a) le_rfl
  have attain (s : S) : ∃ a, residual (B s a) (h s a) (U (P s)) (U s) α m +
        (h s a+β)*(uniformValue U-W) = z s := by
    obtain ⟨a, ha⟩ := hatt s
    exact ⟨a, by rw [← high_corrected, ha]⟩
  have hW : W = uniformValue U := by
    rcases lt_trichotomy W (uniformValue U) with hW | hW | hW
    · exfalso
      have hpos (s : S) : 0 < z s := by
        obtain ⟨a, ha⟩ := hbest s
        have hb := bound s a
        rw [ha, zero_add] at hb
        exact (mul_pos (add_pos_of_nonneg_of_pos (hh s a) hβ) (sub_pos.mpr hW)).trans_le hb
      have hp : 0 < ∑ s, z s := Finset.sum_pos (fun s _ => hpos s) Finset.univ_nonempty
      linarith
    · exact hW
    · exfalso
      have hneg (s : S) : z s < 0 := by
        obtain ⟨a, ha⟩ := attain s
        rw [← ha]
        exact add_neg_of_nonpos_of_neg (hf s a)
          (mul_neg_of_pos_of_neg (add_pos_of_nonneg_of_pos (hh s a) hβ) (sub_neg.mpr hW))
      have hp : 0 < ∑ s, -z s := Finset.sum_pos (fun s _ => neg_pos.mpr (hneg s)) Finset.univ_nonempty
      rw [Finset.sum_neg_distrib, hz, neg_zero] at hp
      exact (lt_irrefl _ hp)
  refine ⟨hW, ?_⟩
  intro s a ha
  obtain ⟨b, hb⟩ := hbest s
  have hlow := bound s b
  have heq := high_corrected (B s a) (h s a) (U (P s)) (U s) (uniformValue U) α β m W
  rw [ha, hW, sub_self, mul_zero, add_zero] at heq
  rw [hb, hW, sub_self, mul_zero, add_zero] at hlow
  exact le_antisymm (hf s a) (heq ▸ hlow)

#print axioms high_corrected
#print axioms switch_identity
#print axioms switch_security
#print axioms restoration_bound
#print axioms le_uniformValue
#print axioms cycle_drift
#print axioms high_endpoint

end

end CyclicResetSwitch
