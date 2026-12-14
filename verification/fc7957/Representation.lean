import UniformEquilibrium.Game
import FormalConjecturesForMathlib.GameTheory.StochasticGame.Equilibrium
import Mathlib.Probability.ProbabilityMassFunction.Integrals

/-! Translating the feasible histories and the independent behavioral strategies of the
Formal Conjectures game API to the real tables used in Schiffner's proof. -/

noncomputable section

open scoped ENNReal
open Finset MeasureTheory ProbabilityTheory

namespace FC7957Replay

variable {I S : Type} [Fintype I] [Fintype S]

def lawOfPMF {T : Type} [Fintype T] (p : PMF T) : UE.Law T where
  mass t := (p t).toReal
  pos _ := ENNReal.toReal_nonneg
  total := by
    rw [← ENNReal.toReal_sum (fun t _ ↦ p.apply_ne_top t)]
    simpa only [tsum_fintype, ENNReal.toReal_one] using
      congrArg ENNReal.toReal p.tsum_coe

def pmfOfLaw {T : Type} [Fintype T] (p : UE.Law T) : PMF T :=
  PMF.ofFintype (fun t ↦ ENNReal.ofReal (p.mass t)) (by
    rw [← ENNReal.ofReal_sum_of_nonneg (fun t _ ↦ p.pos t), p.total, ENNReal.ofReal_one])

@[simp] theorem pmfOfLaw_toReal {T : Type} [Fintype T] (p : UE.Law T) (t : T) :
    (pmfOfLaw p t).toReal = p.mass t := ENNReal.toReal_ofReal (p.pos t)

@[simp] theorem pmfOfLaw_lawOfPMF {T : Type} [Fintype T] (p : PMF T) :
    pmfOfLaw (lawOfPMF p) = p := by
  ext t
  exact ENNReal.ofReal_toReal (p.apply_ne_top t)

variable (G : StochasticGame.Game I S)

/-- The source orders the action indices by state first. -/
abbrev Actions (s : S) (i : I) : Type := G.Action i s

/-- Completed stages are stored in reverse chronological order in the source. -/
def history (h : G.History) : UE.History (Actions G) := h.past.reverse

omit [Fintype I] [Fintype S] in
@[simp] theorem history_initial (s : S) :
    history G (StochasticGame.Game.History.initial s) = [] := rfl

omit [Fintype I] [Fintype S] in
@[simp] theorem history_extend (h : G.History) (a : G.JointAction h.current)
    (s : S) (hp : G.transition h.current a s ≠ 0) :
    history G (h.extend a s hp) = ⟨h.current, a⟩ :: history G h := by
  simp [history, List.reverse_append]

/-- Restrict a source strategy to the histories feasible in the FC game. -/
def decodeStrategy {i : I} (σ : UE.Strategy (Actions G) i) : G.Strategy i :=
  fun h ↦ pmfOfLaw (σ (history G h) h.current)

def decode (σ : UE.Profile (Actions G)) : G.Profile :=
  fun i ↦ decodeStrategy G (σ i)

/-- Extend an arbitrary FC strategy, with a default only at impossible histories. -/
def encode {i : I} (τ : G.Strategy i) : UE.Strategy (Actions G) i := by
  classical
  exact fun past s ↦
    if h : (⟨past.reverse, s⟩ : G.RawHistory).Feasible G then
      lawOfPMF (τ ⟨⟨past.reverse, s⟩, h⟩)
    else lawOfPMF (PMF.pure (Classical.choice (G.actionNonempty i s)))

omit [Fintype I] [Fintype S] in
@[simp] theorem decodeStrategy_encode {i : I} (τ : G.Strategy i) :
    decodeStrategy G (encode G τ) = τ := by
  classical
  funext h
  obtain ⟨⟨past, s⟩, hh⟩ := h
  unfold decodeStrategy encode
  have hp : (⟨past.reverse.reverse, s⟩ : G.RawHistory).Feasible G := by
    simpa only [List.reverse_reverse] using hh
  change pmfOfLaw (if h : (⟨past.reverse.reverse, s⟩ : G.RawHistory).Feasible G then
    lawOfPMF (τ ⟨⟨past.reverse.reverse, s⟩, h⟩) else _) = τ ⟨⟨past, s⟩, hh⟩
  rw [dite_eq_left hp]
  let act (l : {l : List G.Stage // (⟨l, s⟩ : G.RawHistory).Feasible G}) :
      PMF (G.Action i s) := τ ⟨⟨l.1, s⟩, l.2⟩
  change pmfOfLaw (lawOfPMF (act ⟨past.reverse.reverse, hp⟩)) = act ⟨past, hh⟩
  rw [pmfOfLaw_lawOfPMF]
  exact congrArg act (Subtype.ext (List.reverse_reverse past))

variable [DecidableEq I]

omit [Fintype I] [Fintype S] in
@[simp] theorem decode_update (σ : UE.Profile (Actions G)) (i : I)
    (τ : UE.Strategy (Actions G) i) :
    decode G (Function.update σ i τ) = G.revise (decode G σ) i (decodeStrategy G τ) := by
  funext j
  by_cases hj : j = i
  · subst j
    simp [decode]
  · simp [decode, hj]

/-- The same physical game, with real transition masses and the FC common reward bound. -/
def game : UE.Game (Actions G) where
  move s a := lawOfPMF (G.transition s a)
  reward s a i := G.reward i s a
  B := G.rewardBound
  nonneg := G.rewardBound_nonneg
  bounded s a i :=
    G.norm_stageReward_le i ⟨StochasticGame.Game.History.initial s, a⟩

omit [Fintype S] in
@[simp] theorem jointPMF_toReal (σ : UE.Profile (Actions G)) (h : G.History)
    (a : G.JointAction h.current) :
    (G.jointPMF (decode G σ) h a).toReal =
      (UE.productLaw σ (history G h) h.current).mass a := by
  rw [G.jointPMF_apply, ENNReal.toReal_prod]
  simp [decode, decodeStrategy, UE.productLaw]

end FC7957Replay
