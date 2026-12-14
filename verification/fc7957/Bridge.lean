import UniformEquilibrium
import PayoffCorrespondence
import FormalConjecturesForMathlib.GameTheory.StochasticGame.UniformDiscount

/-! Schiffner's existence theorem in the exact stochastic-game definitions of
Formal Conjectures PR #7964. See the replay record for the frozen sources. -/

noncomputable section

open MeasureTheory

namespace FC7957Replay

variable {I S : Type} [Fintype I] [Fintype S] [DecidableEq I]
variable (G : StochasticGame.Game I S)

/-- The horizon-indexed averages agree, including for the source extension of any deviation. -/
theorem expectedAverage_decode (s : S) (σ : UE.Profile (Actions G)) (i : I) (N : ℕ) :
    G.expectedAverage s (decode G σ) i N = UE.avg ((game G).stream s σ i) N := by
  simp only [StochasticGame.Game.expectedAverage, StochasticGame.Game.expectedAverageFrom,
    BoundedPayoffs.Process.expectedAverage_eq, expected_stage, history_initial,
    StochasticGame.Game.History.current_initial, UE.Game.stream, UE.avg, div_eq_mul_inv]
  exact mul_comm _ _

/-- The identical proposition of `StochasticUniformEquilibrium.uniform_equilibrium` in #7964. -/
theorem uniform_equilibrium :
    ∀ (I S : Type) [Fintype I] [Nonempty I] [Fintype S] [Nonempty S]
      (G : StochasticGame.Game I S), G.HasUniformPayoffs (fun _ _ ↦ True) := by
  classical
  intro I S _ _ _ _ G
  obtain ⟨v, _, h⟩ := (game G).uniform_equilibrium (R := G.rewardBound) (game G).bounded
  refine ⟨fun i s ↦ v s i, fun ε hε ↦ ?_⟩
  obtain ⟨σ, N, _, hN, _, _, witness⟩ := h ε hε
  refine ⟨decode G σ, trivial, N, hN, fun s i n hn ↦ ?_⟩
  rw [expectedAverage_decode]
  refine ⟨((witness s).1 n hn i).1, fun τ ↦ ?_⟩
  have hrevised := decode_update G σ i (encode G τ)
  rw [decodeStrategy_encode] at hrevised
  rw [← hrevised, expectedAverage_decode]
  exact ((witness s).1 n hn i).2 (encode G τ)

/-- The equivalent joint Cesàro and discounted formulation in the same FC API. -/
theorem joint_uniform_equilibrium :
    ∀ (I S : Type) [Fintype I] [Nonempty I] [Fintype S] [Nonempty S]
      (G : StochasticGame.Game I S), G.HasJointUniformPayoffs (fun _ ↦ True) := by
  intro I S _ _ _ _ G
  exact (G.hasUniformPayoffs_iff_joint (fun _ ↦ True)).mp (uniform_equilibrium I S G)

#print axioms FC7957Replay.expectedAverage_decode
#print axioms FC7957Replay.uniform_equilibrium
#print axioms FC7957Replay.joint_uniform_equilibrium

end FC7957Replay
