import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # The homogeneous three-coordinate partner core

These are the three complementarity rows from
`markov-partner-symmetry-degree.md`, after the last two hazards are identified.
-/

namespace PartnerOrbitCore

def solution (A B x y z : ℝ) : Prop :=
  0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧
  0 ≤ A*y-2*B*z ∧ 0 ≤ A*x-2*B*z ∧ 0 ≤ A*z-B*(x+y) ∧
  x*(A*y-2*B*z) = 0 ∧ y*(A*x-2*B*z) = 0 ∧ z*(A*z-B*(x+y)) = 0

theorem threshold_of_positive_mass {A B x y z : ℝ} (hA : 0 < A) (hB : 0 < B)
    (hs : solution A B x y z) (hm : 0 < x+y+z) : A = 2*B := by
  obtain ⟨hx, hy, hz, h₁, h₂, h₃, cx, cy, cz⟩ := hs
  have zpos : 0 < z := by
    by_contra! hn
    have hz0 := le_antisymm hn hz
    rw [hz0, mul_zero, zero_sub] at h₃
    have hp : 0 < x+y := by linarith
    linarith only [h₃, mul_pos hB hp]
  have hbz : 0 < 2*B*z := mul_pos (by linarith) zpos
  have ypos : 0 < y := by
    by_contra! hn
    linarith only [h₁, hbz, mul_nonpos_of_nonneg_of_nonpos hA.le hn]
  have xpos : 0 < x := by
    by_contra! hn
    linarith only [h₂, hbz, mul_nonpos_of_nonneg_of_nonpos hA.le hn]
  have r₁ := (mul_eq_zero.mp cx).resolve_left xpos.ne'
  have r₂ := (mul_eq_zero.mp cy).resolve_left ypos.ne'
  have r₃ := (mul_eq_zero.mp cz).resolve_left zpos.ne'
  have hex : (A-2*B)*(x+y+2*z) = 0 := by linarith only [r₁, r₂, r₃]
  have hw : 0 < x+y+2*z := by linarith
  exact sub_eq_zero.mp ((mul_eq_zero.mp hex).resolve_right hw.ne')

/-- A nonnegative solution on the ordinary unit simplex exists precisely at
the ratio two. Dividing the equal unnormalized hazards by three gives a witness. -/
theorem normalized_iff {A B : ℝ} (hA : 0 < A) (hB : 0 < B) :
    (∃ x y z : ℝ, x+y+z=1 ∧ solution A B x y z) ↔ A=2*B := by
  constructor
  · rintro ⟨x,y,z,hm,hs⟩
    exact threshold_of_positive_mass hA hB hs (by linarith)
  · rintro rfl
    refine ⟨1/3,1/3,1/3,?_,?_⟩
    · norm_num
    · norm_num [solution]
      constructor <;> linarith

#print axioms threshold_of_positive_mass
#print axioms normalized_iff

end PartnerOrbitCore
