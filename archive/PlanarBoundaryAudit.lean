module

import Solution

open PlanarQuitting

example (g : Game (Fin 0)) : ∃ u, HasUniformPayoff g u :=
  planar_uniform_payoff _ g ⟨0, 0, 0, fun i ↦ i.elim0⟩

example (g : Game (Fin 1)) : ∃ u, HasUniformPayoff g u := by
  apply planar_uniform_payoff _ g
  refine ⟨g.prize {(0 : Fin 1)}, 0, 0, fun i j ↦ ?_⟩
  have hj : j = 0 := Subsingleton.elim _ _
  simp [hj]

example {I : Type*} [Fintype I] [DecidableEq I] (g : Game I) (hp : PlanarSingletons g) :
    ∃ (u : I → ℝ), ∀ ε : ℝ, 0 < ε → ∃ (σ : Profile I) (H : ℕ), σ.legal ∧ 1 ≤ H ∧
      ∀ N : ℕ, H ≤ N → ∀ i,
        |expectedAverage g σ i N - u i| ≤ ε ∧
          ∀ q, Legal q → expectedAverage g (σ.revise i q) i N ≤ expectedAverage g σ i N + ε :=
  planar_uniform_payoff I g hp
