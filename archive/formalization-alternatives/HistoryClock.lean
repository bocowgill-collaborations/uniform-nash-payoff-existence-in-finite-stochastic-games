module

public import DeterministicGame.AugmentedTable
public import Mathlib.Data.Fintype.Vector
public import Mathlib.Data.Fintype.Sigma

/-! # Finite clock slices of the public history space -/

@[expose] public section

open StochasticGame
open scoped ENNReal

namespace DeterministicGame

noncomputable section

variable {I S : Type} (G : Game I S)

/-- All feasible histories at an exact public clock date. -/
abbrev HistoryAt (n : ℕ) := {h : G.History // h.length = n}

variable [Fintype I] [Fintype S]

def historyAtRecord (n : ℕ) (h : HistoryAt G n) : List.Vector G.Stage n × S :=
  (⟨h.val.past, h.property⟩, h.val.current)

omit [Fintype I] [Fintype S] in
theorem historyAtRecord_injective (n : ℕ) : Function.Injective (historyAtRecord G n) := by
  intro h k eq
  have hrec := congrArg (fun z : List.Vector G.Stage n × S ↦ z.1.val) eq
  have hcur := congrArg Prod.snd eq
  apply Subtype.ext
  apply Subtype.ext
  rcases h with ⟨⟨⟨hs, ht⟩, hf⟩, hn⟩
  rcases k with ⟨⟨⟨ks, kt⟩, kf⟩, kn⟩
  change hs = ks at hrec
  change ht = kt at hcur
  cases hrec
  cases hcur
  rfl

instance historyAtFinite (n : ℕ) : Finite (HistoryAt G n) := by
  classical
  have st : Fintype G.Stage := inferInstance
  exact Finite.of_injective (historyAtRecord G n) (historyAtRecord_injective G n)

def eraseHistoryAt (θ : ℝ≥0∞) (hθ : θ ≤ 1) (hlt : θ < 1) (n : ℕ)
    (h : HistoryAt (tableGame G θ hθ) n) : HistoryAt G n :=
  ⟨physicalHistory G θ hθ hlt h.val, by
    change (h.val.past.map (physicalStage G θ hθ)).length = n
    rw [List.length_map]
    exact h.property⟩

#print axioms historyAtFinite
#print axioms eraseHistoryAt

end

end DeterministicGame
