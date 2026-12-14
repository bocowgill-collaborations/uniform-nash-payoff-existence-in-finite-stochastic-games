import Bridge

namespace StochasticUniformEquilibrium

theorem uniform_equilibrium :
    ∀ (I S : Type) [Fintype I] [Nonempty I] [Fintype S] [Nonempty S]
      (G : StochasticGame.Game I S), G.HasUniformPayoffs (fun _ _ ↦ True) := FC7957Replay.uniform_equilibrium

#print axioms uniform_equilibrium

end StochasticUniformEquilibrium
