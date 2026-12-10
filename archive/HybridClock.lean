import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Comparing physical and stretched discount clocks

A path records a high visit as none and a low visit as its signed local mismatch.
The number of additional stages in each stretched low visit may be zero.
-/

namespace HybridClock

noncomputable section

/-- Incoming discounted weights summed only over low visits. -/
def lowWeight (high low : ℝ) : List (Option ℝ) → ℝ
  | [] => 0
  | none :: tail => high * lowWeight high low tail
  | some _ :: tail => 1 + low * lowWeight high low tail

/-- The signed discrepancies at the low visits, with their incoming weights. -/
def totalMismatch (high low : ℝ) : List (Option ℝ) → ℝ
  | [] => 0
  | none :: tail => high * totalMismatch high low tail
  | some e :: tail => e + low * totalMismatch high low tail

/-- For cash probability one minus the discount factor to the power of the number
of extra stages, the remaining weight agrees and the current mismatch is explicit. -/
theorem low_coefficients (d wait cash h : ℝ) (extra : ℕ) :
    let p := 1 - (1 - d) ^ extra
    (1 - d) * (1 - p) = (1 - d) ^ (extra + 1) ∧
    d * ((1 - p) * wait + p * cash) + (1 - d) * p * h -
        (1 - (1 - d) ^ (extra + 1)) * h =
      d * ((1 - p) * (wait - h) + p * (cash - h)) := by
  dsimp only
  constructor <;> rw [pow_succ] <;> ring

/-- A bound on both current payoff differences yields a bound on one low block. -/
theorem local_bound {d p wait cash h R : ℝ} (hd : 0 ≤ d) (hp₀ : 0 ≤ p) (hp₁ : p ≤ 1)
    (hw : |wait - h| ≤ R) (hc : |cash - h| ≤ R) :
    |d * ((1 - p) * (wait - h) + p * (cash - h))| ≤ R * d := by
  have hconv : |(1 - p) * (wait - h) + p * (cash - h)| ≤ R := calc
    _ ≤ |(1 - p) * (wait - h)| + |p * (cash - h)| := abs_add_le .. 
    _ = (1 - p) * |wait - h| + p * |cash - h| := by
      rw [abs_mul, abs_mul, abs_of_nonneg (sub_nonneg.mpr hp₁), abs_of_nonneg hp₀]
    _ ≤ (1 - p) * R + p * R := add_le_add
      (mul_le_mul_of_nonneg_left hw (sub_nonneg.mpr hp₁)) (mul_le_mul_of_nonneg_left hc hp₀)
    _ = R := by ring
  simpa only [abs_mul, abs_of_nonneg hd, mul_comm R d] using mul_le_mul_of_nonneg_left hconv hd

/-- Total discounted mass spent on low blocks never exceeds the initial unit budget. -/
theorem weight_budget {high low : ℝ} (hh : 0 ≤ high) (hh₁ : high ≤ 1) (hl : 0 ≤ low)
    (path : List (Option ℝ)) : (1 - low) * lowWeight high low path ≤ 1 := by
  induction path with
  | nil => simp [lowWeight]
  | cons visit tail ih =>
    cases visit with
    | none =>
      calc
        _ = high * ((1 - low) * lowWeight high low tail) := by simp only [lowWeight]; ring
        _ ≤ high * 1 := mul_le_mul_of_nonneg_left ih hh
        _ ≤ 1 := by simpa using hh₁
    | some e =>
      calc
        _ = (1 - low) + low * ((1 - low) * lowWeight high low tail) := by
          simp only [lowWeight]; ring
        _ ≤ (1 - low) + low * 1 := add_le_add_right (mul_le_mul_of_nonneg_left ih hl) _
        _ = 1 := by ring

/-- Each signed cost may depend on the whole path up to and including that visit. -/
theorem weighted_mismatch {high low A : ℝ} (hh : 0 ≤ high) (hl : 0 ≤ low)
    (path : List (Option ℝ)) (bound : ∀ e, some e ∈ path → |e| ≤ A) :
    |totalMismatch high low path| ≤ A * lowWeight high low path := by
  induction path with
  | nil => simp [totalMismatch, lowWeight]
  | cons visit tail ih =>
    have htail := ih (fun e he ↦ bound e (List.mem_cons_of_mem _ he))
    cases visit with
    | none =>
      calc
        _ = high * |totalMismatch high low tail| := by
          simp only [totalMismatch, abs_mul, abs_of_nonneg hh]
        _ ≤ high * (A * lowWeight high low tail) := mul_le_mul_of_nonneg_left htail hh
        _ = _ := by simp only [lowWeight]; ring
    | some e =>
      calc
        _ ≤ |e| + |low * totalMismatch high low tail| := abs_add_le ..
        _ = |e| + low * |totalMismatch high low tail| := by rw [abs_mul, abs_of_nonneg hl]
        _ ≤ A + low * (A * lowWeight high low tail) :=
          add_le_add (bound e (List.mem_cons_self ..)) (mul_le_mul_of_nonneg_left htail hl)
        _ = _ := by simp only [lowWeight]; ring

/-- The physical comparison on every finite path with a low block of length extra + 1. -/
theorem hybrid_error_bound {d R : ℝ} (hd₀ : 0 < d) (hd₁ : d < 1) (hR : 0 ≤ R)
    (extra : ℕ) (path : List (Option ℝ)) (bound : ∀ e, some e ∈ path → |e| ≤ R * d) :
    |totalMismatch (1 - d) ((1 - d) ^ (extra + 1)) path| ≤ R * d / (1 - (1 - d) ^ (extra + 1)) := by
  have hh₀ := (sub_pos.mpr hd₁).le
  have hh₁ : 1 - d < 1 := sub_lt_self _ hd₀
  have hl := pow_nonneg hh₀ (extra + 1)
  have hmass : 0 < 1 - (1 - d) ^ (extra + 1) :=
    sub_pos.mpr (pow_lt_one₀ hh₀ hh₁ (Nat.succ_ne_zero extra))
  apply (le_div_iff₀ hmass).mpr
  calc
    _ ≤ (R * d * lowWeight (1 - d) ((1 - d) ^ (extra + 1)) path) *
        (1 - (1 - d) ^ (extra + 1)) :=
      mul_le_mul_of_nonneg_right (weighted_mismatch hh₀ hl path bound) hmass.le
    _ = R * d * ((1 - (1 - d) ^ (extra + 1)) *
        lowWeight (1 - d) ((1 - d) ^ (extra + 1)) path) := by ring
    _ ≤ R * d * 1 :=
      mul_le_mul_of_nonneg_left (weight_budget hh₀ hh₁.le hl path) (mul_nonneg hR hd₀.le)
    _ = R * d := mul_one _

#print axioms low_coefficients
#print axioms local_bound
#print axioms weight_budget
#print axioms weighted_mismatch
#print axioms hybrid_error_bound

end
end HybridClock
