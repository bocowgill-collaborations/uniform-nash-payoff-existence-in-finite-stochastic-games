module

public import Mathlib.LinearAlgebra.Vandermonde
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Topology.Algebra.MvPolynomial
public import Mathlib.Data.Sign.Defs
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-!
# Polynomial obstruction on an irrational clock leaf

A nonempty open patch in logarithmic coordinates supports no linear dependence
between exponentials of distinct real linear forms. The proof uses finite samples
of a line segment and a Vandermonde matrix.
-/

public section

namespace IrrationalClockLeaf

open Filter Topology

/-- Irrational clock weights separate the frequencies of distinct monomials. -/
theorem exponentPair_injective {α : ℝ} (hα : Irrational α) :
    Function.Injective (fun t : ℕ × ℕ × ℕ ↦
      ((t.1 : ℝ) + α * t.2.2, (t.2.1 : ℝ) + (1 - α) * t.2.2)) := by
  rintro ⟨i,j,k⟩ ⟨i',j',k'⟩ he
  have h₁ := congrArg Prod.fst he
  have h₂ := congrArg Prod.snd he
  change (i : ℝ) + α * k = i' + α * k' at h₁
  change (j : ℝ) + (1 - α) * k = j' + (1 - α) * k' at h₂
  have hk : k = k' := by
    by_contra h
    have hd : (k : ℤ) - k' ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast h)
    apply (irrational_iff_ne_rational α).mp hα ((i' : ℤ) - i) ((k : ℤ) - k') hd
    apply (eq_div_iff (by exact_mod_cast hd)).mpr
    push_cast
    linarith
  subst k'
  have hi : i = i' := by exact_mod_cast (show (i : ℝ) = i' by linarith)
  have hj : j = j' := by exact_mod_cast (show (j : ℝ) = j' by linarith)
  simp [hi,hj]

/-- A line of slope outside a finite set separates all frequency vectors. -/
theorem exists_separating_slope {ι : Type*} [Finite ι] (u v : ι → ℝ)
    (hinj : Function.Injective (fun j ↦ (u j, v j))) :
    ∃ r : ℝ, Function.Injective (fun j ↦ u j + r * v j) := by
  let bad (ij : ι × ι) : ℝ := (u ij.2 - u ij.1) / (v ij.1 - v ij.2)
  obtain ⟨r, hr⟩ := (Set.finite_range bad).exists_notMem
  refine ⟨r, ?_⟩
  intro i j he
  by_cases hv : v i = v j
  · apply hinj
    apply Prod.ext _ hv
    simpa [hv] using he
  · exfalso
    apply hr
    refine ⟨(i,j), ?_⟩
    symm
    apply (eq_div_iff (sub_ne_zero.mpr hv)).mpr
    change u i + r * v i = u j + r * v j at he
    linarith

/-- On a nonempty open set of log coordinates all exponential coefficients are determined. -/
theorem coefficients_zero_on_open {n : ℕ} (u v c : Fin n → ℝ)
    (hinj : Function.Injective (fun j ↦ (u j, v j)))
    {U : Set (ℝ × ℝ)} (ho : IsOpen U) (hne : U.Nonempty)
    (hz : ∀ z ∈ U, (∑ j, c j * Real.exp (u j * z.1 + v j * z.2)) = 0) :
    ∀ j, c j = 0 := by
  obtain ⟨z, hzU⟩ := hne
  obtain ⟨r, hr⟩ := exists_separating_slope u v hinj
  let point (k : Fin n) (h : ℝ) : ℝ × ℝ :=
    (z.1 + (k : ℝ) * h, z.2 + (k : ℝ) * h * r)
  have near : ∀ᶠ h in 𝓝 (0 : ℝ), ∀ k, point k h ∈ U := by
    apply Filter.eventually_all.mpr
    intro k
    have hc : Continuous (point k) := by unfold point; fun_prop
    apply hc.continuousAt.eventually_mem
    simpa [point] using ho.mem_nhds hzU
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.mp near
  let h := ε / 2
  have hh : 0 < h := by dsimp [h]; positivity
  have hall : ∀ k, point k h ∈ U := by
    apply hb
    simpa [Metric.mem_ball, Real.dist_eq, h, abs_of_pos hε] using (half_lt_self hε)
  let rate (j : Fin n) := u j + r * v j
  let node (j : Fin n) := Real.exp (rate j * h)
  let coef (j : Fin n) := c j * Real.exp (u j * z.1 + v j * z.2)
  have hn : Function.Injective node := by
    intro i j hij
    apply hr
    exact mul_right_cancel₀ hh.ne' (Real.exp_injective hij)
  have moments (k : Fin n) : (∑ j, coef j * node j ^ (k : ℕ)) = 0 := by
    rw [← hz (point k h) (hall k)]
    apply Finset.sum_congr rfl
    intro j _
    dsimp [coef, node, rate, point]
    rw [← Real.exp_nat_mul, mul_assoc, ← Real.exp_add]
    congr 2
    ring
  have hzero := Matrix.eq_zero_of_forall_pow_sum_mul_pow_eq_zero hn moments
  intro j
  have hj := congrFun hzero j
  simpa [coef, Real.exp_ne_zero] using hj

/-- Finite-index version permitting direct use of a polynomial's support. -/
theorem coefficients_zero_on_open_fintype {ι : Type*} [Fintype ι] (u v c : ι → ℝ)
    (hinj : Function.Injective (fun j ↦ (u j, v j)))
    {U : Set (ℝ × ℝ)} (ho : IsOpen U) (hne : U.Nonempty)
    (hz : ∀ z ∈ U, (∑ j, c j * Real.exp (u j * z.1 + v j * z.2)) = 0) :
    ∀ j, c j = 0 := by
  classical
  let e := (Fintype.equivFin ι).symm
  have h := coefficients_zero_on_open (u ∘ e) (v ∘ e) (c ∘ e)
    (hinj.comp e.injective) ho hne (fun z hzU ↦ by
      change (∑ k, (fun j ↦ c j * Real.exp (u j * z.1 + v j * z.2)) (e k)) = 0
      exact (e.sum_comp (fun j ↦ c j * Real.exp (u j * z.1 + v j * z.2))).trans (hz z hzU))
  intro j
  simpa [Function.comp_def] using h (e.symm j)

/-- Point on the clock surface parametrized by the logarithms of the first two coordinates. -/
noncomputable def leafPoint (α c : ℝ) (z : ℝ × ℝ) : Fin 3 → ℝ :=
  ![Real.exp z.1, Real.exp z.2, c * Real.exp (α * z.1 + (1-α) * z.2)]

/-- A polynomial vanishing on an open patch of the log-parametrized clock leaf is zero. -/
theorem polynomial_zero_on_log_patch {α c : ℝ} (hα : Irrational α) (hc : c ≠ 0)
    (p : MvPolynomial (Fin 3) ℝ) {U : Set (ℝ × ℝ)} (ho : IsOpen U) (hne : U.Nonempty)
    (hz : ∀ z ∈ U, MvPolynomial.eval (leafPoint α c z) p = 0) : p = 0 := by
  classical
  let ι := {b // b ∈ p.support}
  let u (b : ι) := (b.val 0 : ℝ) + α * (b.val 2 : ℝ)
  let v (b : ι) := (b.val 1 : ℝ) + (1-α) * (b.val 2 : ℝ)
  let coeff (b : ι) := p.coeff b.val * c ^ b.val 2
  have hinj : Function.Injective (fun b ↦ (u b,v b)) := by
    intro a b hab
    have htrip := exponentPair_injective hα (a₁ := (a.val 0,a.val 1,a.val 2))
      (a₂ := (b.val 0,b.val 1,b.val 2)) hab
    apply Subtype.ext
    ext i
    fin_cases i
    · exact congrArg Prod.fst htrip
    · exact congrArg (fun x : ℕ × ℕ × ℕ ↦ x.2.1) htrip
    · exact congrArg (fun x : ℕ × ℕ × ℕ ↦ x.2.2) htrip
  have hall := coefficients_zero_on_open_fintype u v coeff hinj ho hne (fun z hU ↦ by
    rw [← hz z hU, MvPolynomial.eval_eq', ← p.support.sum_coe_sort
      (fun d ↦ p.coeff d * ∏ i, leafPoint α c z i ^ d i)]
    apply Finset.sum_congr rfl
    intro b _
    change _ = p.coeff b.val * ∏ i, leafPoint α c z i ^ b.val i
    rw [Fin.prod_univ_three]
    change _ = p.coeff b.val * (Real.exp z.1 ^ b.val 0 * Real.exp z.2 ^ b.val 1 *
      (c * Real.exp (α * z.1 + (1-α) * z.2)) ^ b.val 2)
    simp only [mul_pow, ← Real.exp_nat_mul]
    dsimp [coeff, u, v]
    rw [show (↑(b.val 0) + α * ↑(b.val 2)) * z.1 +
        (↑(b.val 1) + (1 - α) * ↑(b.val 2)) * z.2 =
        ↑(b.val 0) * z.1 + ↑(b.val 1) * z.2 +
          ↑(b.val 2) * (α * z.1 + (1 - α) * z.2) by ring]
    rw [Real.exp_add, Real.exp_add]
    ring)
  by_contra hp
  obtain ⟨b,hb⟩ := MvPolynomial.support_nonempty.mpr hp
  exact (mul_ne_zero (MvPolynomial.mem_support_iff.mp hb) (pow_ne_zero _ hc)) (hall ⟨b,hb⟩)

/-- On any open patch meeting the positive quadrant, the irrational power graph
is contained in no nonzero real polynomial zero set. -/
theorem polynomial_zero_on_power_graph {α c : ℝ} (hα : Irrational α) (hc : c ≠ 0)
    (p : MvPolynomial (Fin 3) ℝ) {U : Set (ℝ × ℝ)} (ho : IsOpen U)
    (hmeets : ∃ x ∈ U, 0 < x.1 ∧ 0 < x.2)
    (hz : ∀ x ∈ U, 0 < x.1 → 0 < x.2 →
      MvPolynomial.eval ![x.1, x.2, c * x.1 ^ α * x.2 ^ (1-α)] p = 0) : p = 0 := by
  let f (z : ℝ × ℝ) := (Real.exp z.1, Real.exp z.2)
  have hf : Continuous f := by unfold f; fun_prop
  apply polynomial_zero_on_log_patch hα hc p (ho.preimage hf)
  · obtain ⟨x,hx,hx₁,hx₂⟩ := hmeets
    exact ⟨(Real.log x.1,Real.log x.2), by simpa [f,Real.exp_log hx₁,Real.exp_log hx₂] using hx⟩
  · intro z hzU
    have H := hz (f z) hzU (Real.exp_pos _) (Real.exp_pos _)
    simpa [leafPoint, f, ← Real.exp_mul, mul_comm z.1 α, mul_comm z.2 (1-α),
      Real.exp_add, mul_assoc] using H


/-- The logarithmic ratio of three and two is irrational by parity of their powers. -/
theorem log_three_div_log_two_irrational : Irrational (Real.log 3 / Real.log 2) := by
  rintro ⟨q,hq⟩
  have h₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have h₃ : 0 < Real.log 3 := Real.log_pos (by norm_num)
  have hd : 0 < (q.den : ℝ) := by exact_mod_cast q.den_pos
  rw [Rat.cast_def] at hq
  have hn : (0 : ℝ) < q.num := (div_pos_iff_of_pos_right hd).mp (hq ▸ div_pos h₃ h₂)
  have hi : 0 < q.num := by exact_mod_cast hn
  have hh : (q.num.toNat : ℝ) = q.num := by exact_mod_cast Int.toNat_of_nonneg hi.le
  have he : (q.num.toNat : ℝ) * Real.log 2 = (q.den : ℝ) * Real.log 3 := by
    rw [hh]
    linarith [(div_eq_div_iff hd.ne' h₂.ne').mp hq]
  have hpow := congrArg Real.exp he
  rw [Real.exp_nat_mul, Real.exp_nat_mul, Real.exp_log (by norm_num : (0 : ℝ) < 2),
    Real.exp_log (by norm_num : (0 : ℝ) < 3)] at hpow
  have hp : (2 : ℕ) ^ q.num.toNat = 3 ^ q.den := by exact_mod_cast hpow
  have hev : Even ((2 : ℕ) ^ q.num.toNat) :=
    (by decide : Even (2 : ℕ)).pow_of_ne_zero (by omega)
  exact Nat.not_even_iff_odd.mpr (Odd.pow (by decide : Odd (3 : ℕ))) (hp ▸ hev)

/-- The clock coefficient is irrational at the exact gains used in the paper construction. -/
theorem clockWeight_irrational : Irrational (Real.log 3 / (Real.log 2 + Real.log 3)) := by
  rintro ⟨q,hq⟩
  apply log_three_div_log_two_irrational
  refine ⟨q / (1-q), ?_⟩
  have h₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have h₃ : 0 < Real.log 3 := Real.log_pos (by norm_num)
  push_cast
  rw [hq]
  field_simp [h₂.ne', (add_pos h₂ h₃).ne']
  abel

/-- Every open patch on the specific three-clock surface meets the complement
of the zero set of each nonzero polynomial. -/
theorem clockLeaf_escapes_polynomial {c : ℝ} (hc : c ≠ 0) (p : MvPolynomial (Fin 3) ℝ)
    (hp : p ≠ 0) {U : Set (ℝ × ℝ)} (ho : IsOpen U) (hmeets : ∃ x ∈ U, 0 < x.1 ∧ 0 < x.2) :
    let α := Real.log 3 / (Real.log 2 + Real.log 3)
    ∃ x ∈ U, 0 < x.1 ∧ 0 < x.2 ∧
      MvPolynomial.eval ![x.1, x.2, c * x.1 ^ α * x.2 ^ (1-α)] p ≠ 0 := by
  dsimp only
  by_contra! h
  exact hp (polynomial_zero_on_power_graph clockWeight_irrational hc p ho hmeets h)



/-- A local finite Boolean sign description has no boundary where all its nonzero
defining polynomials have nonzero value. Identically zero tests are allowed. -/
theorem notMem_frontier_of_local_signs {ι : Type*} [Finite ι]
    (p : ι → MvPolynomial (Fin 3) ℝ) (accept : (ι → SignType) → Prop)
    {E V : Set (Fin 3 → ℝ)} (ho : IsOpen V)
    (hdesc : ∀ x ∈ V, x ∈ E ↔ accept (fun i ↦ SignType.sign (MvPolynomial.eval x (p i))))
    {z : Fin 3 → ℝ} (hz : z ∈ V)
    (hn : ∀ i, p i ≠ 0 → MvPolynomial.eval z (p i) ≠ 0) : z ∉ frontier E := by
  classical
  have localSigns : ∀ᶠ x in 𝓝 z, ∀ i, SignType.sign (MvPolynomial.eval x (p i)) =
      SignType.sign (MvPolynomial.eval z (p i)) := by
    apply Filter.eventually_all.mpr
    intro i
    by_cases hi : p i = 0
    · simp [hi]
    rcases (hn i hi).lt_or_gt with h | h
    · filter_upwards [(isOpen_lt (p i).continuous_eval continuous_const).mem_nhds h] with x hx
      exact (sign_neg hx).trans (sign_neg h).symm
    · filter_upwards [(isOpen_lt continuous_const (p i).continuous_eval).mem_nhds h] with x hx
      exact (sign_pos hx).trans (sign_pos h).symm
  have hmem : ∀ᶠ x in 𝓝 z, x ∈ E ↔ z ∈ E := by
    filter_upwards [ho.mem_nhds hz, localSigns] with x hx hs
    rw [hdesc x hx, hdesc z hz, funext hs]
  by_cases h : z ∈ E
  · apply (mem_interior_iff_notMem_frontier h).mp
    exact mem_interior_iff_mem_nhds.mpr (hmem.mono fun _ he ↦ he.mpr h)
  · rw [← frontier_compl E]
    apply (mem_interior_iff_notMem_frontier (show z ∈ Eᶜ from h)).mp
    exact mem_interior_iff_mem_nhds.mpr (hmem.mono fun _ he hx ↦ h (he.mp hx))

/-- No open patch of the specified clock graph lies in a boundary described locally
by any finite Boolean condition on signs of real trivariate polynomials. -/
theorem clockLeaf_escapes_sign_boundary {ι : Type*} [Fintype ι] {c : ℝ} (hc : c ≠ 0)
    (p : ι → MvPolynomial (Fin 3) ℝ) (accept : (ι → SignType) → Prop)
    {E V : Set (Fin 3 → ℝ)} (hV : IsOpen V)
    (hdesc : ∀ x ∈ V, x ∈ E ↔ accept (fun i ↦ SignType.sign (MvPolynomial.eval x (p i))))
    {U : Set (ℝ × ℝ)} (ho : IsOpen U) (hmeets : ∃ x ∈ U, 0 < x.1 ∧ 0 < x.2)
    (inside : ∀ x ∈ U, 0 < x.1 → 0 < x.2 →
      let α := Real.log 3 / (Real.log 2 + Real.log 3)
      ![x.1, x.2, c * x.1 ^ α * x.2 ^ (1-α)] ∈ V) :
    let α := Real.log 3 / (Real.log 2 + Real.log 3)
    ∃ x ∈ U, 0 < x.1 ∧ 0 < x.2 ∧
      ![x.1, x.2, c * x.1 ^ α * x.2 ^ (1-α)] ∉ frontier E := by
  classical
  let A (i : ι) := if p i = 0 then 1 else p i
  let P := ∏ i, A i
  have hP : P ≠ 0 := Finset.prod_ne_zero_iff.mpr (by intro i _; dsimp [A]; split <;> simp_all)
  obtain ⟨x,hx,h₁,h₂,hout⟩ := clockLeaf_escapes_polynomial hc P hP ho hmeets
  refine ⟨x,hx,h₁,h₂,notMem_frontier_of_local_signs p accept hV hdesc (inside x hx h₁ h₂) ?_⟩
  intro i hi
  simp only [P, map_prod, Finset.prod_ne_zero_iff] at hout
  simpa [A, hi] using hout i (Finset.mem_univ i)


end IrrationalClockLeaf

#print axioms IrrationalClockLeaf.exponentPair_injective
#print axioms IrrationalClockLeaf.exists_separating_slope
#print axioms IrrationalClockLeaf.coefficients_zero_on_open
#print axioms IrrationalClockLeaf.coefficients_zero_on_open_fintype
#print axioms IrrationalClockLeaf.polynomial_zero_on_log_patch
#print axioms IrrationalClockLeaf.polynomial_zero_on_power_graph
#print axioms IrrationalClockLeaf.log_three_div_log_two_irrational
#print axioms IrrationalClockLeaf.clockWeight_irrational
#print axioms IrrationalClockLeaf.clockLeaf_escapes_polynomial
#print axioms IrrationalClockLeaf.notMem_frontier_of_local_signs
#print axioms IrrationalClockLeaf.clockLeaf_escapes_sign_boundary

