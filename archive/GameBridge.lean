module

public import FormalConjecturesForMathlib.GameTheory.StochasticGame.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Probability.ProbabilityMassFunction.Integrals

/-!
# The cyclic quitting game in the frozen stochastic-game model

The game has one live state and seven absorbing states, indexed by the nonempty
set of first quitters. Each absorbing action space is a singleton. The first
quit marks the beginning of its terminal reward stream. The frozen API is
Formal Conjectures PR 7964 at 326cddb8eee07ae19c82d4adee81af8288eac55b.
-/

@[expose] public section

open StochasticGame MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace GameBridge

set_option backward.isDefEq.respectTransparency false

noncomputable section

abbrev Player := Fin 3
abbrev State := Option {q : Finset Player // q.Nonempty}

abbrev Action (_ : Player) : State → Type
  | none => Bool
  | some _ => Unit

instance (i : Player) (s : State) : Fintype (Action i s) := by
  cases s <;> unfold Action <;> infer_instance

instance (i : Player) (s : State) : Nonempty (Action i s) := by
  cases s <;> unfold Action <;> infer_instance

def quitters (a : Player → Bool) : Finset Player := Finset.univ.filter (fun i ↦ a i)

def nextState : (s : State) → (∀ i, Action i s) → State
  | none, a => if h : (quitters a).Nonempty then some ⟨quitters a, h⟩ else none
  | some q, _ => some q

def prize (i : Player) (q : Finset Player) : ℝ :=
  if i ∈ q then 1 else if i + 2 ∈ q then (if i + 1 ∈ q then 3 / 2 else 3) else 0

abbrev game : Game Player State where
  Action := Action
  actionFintype := inferInstance
  actionNonempty := inferInstance
  transition s a := PMF.pure (nextState s a)
  reward i s a := match s, a with
    | none, a => prize i (quitters a)
    | some q, _ => prize i q.val

@[simp] theorem nextState_continue : nextState none (fun _ ↦ false) = none := by
  simp [nextState, quitters]

theorem transition_eq (s : State) (a : game.JointAction s) :
    game.transition s a = PMF.pure (nextState s a) := rfl

/-- Feasibility is checked by the PR's own transition-positive-history predicate. -/
theorem feasible_continue (n : ℕ) :
    Game.RawHistory.feasiblePast game
      (List.replicate n (⟨none, fun _ ↦ false⟩ : game.Stage)) none := by
  induction n with
  | zero => trivial
  | succ n ih =>
    rw [List.replicate_succ']
    apply Game.RawHistory.feasiblePast_append_singleton game ih
    change PMF.pure (nextState none (fun _ ↦ false)) none ≠ 0
    simp

abbrev live (n : ℕ) : game.History :=
  ⟨⟨List.replicate n (⟨none, fun _ ↦ false⟩ : game.Stage), none⟩, feasible_continue n⟩

theorem live_clock (n : ℕ) : (live n).length = n := by
  simp [Game.History.length, Game.History.past]

/-- The live continuation and each possible quitting coalition have the product
mass of the three behavioral choices at the actual history. -/
theorem joint_live (σ : game.Profile) (n : ℕ) (a : Player → Bool) :
    game.jointPMF σ (live n) a =
      σ 0 (live n) (a 0) * σ 1 (live n) (a 1) * σ 2 (live n) (a 2) := by
  exact (game.jointPMF_apply σ (live n) a).trans (Fin.prod_univ_three _)

/-- Every step in the PR's Markov chain selects the prescribed next state. -/
theorem next_state_pmf (σ : game.Profile) (x : game.Turn) :
    (game.nextTurn σ x).map (fun y ↦ y.1.current) = PMF.pure (nextState x.1.current x.2) := by
  let s := nextState x.1.current x.2
  have hs : game.transition x.1.current x.2 s ≠ 0 := by
    change PMF.pure s s ≠ 0
    simp
  have hnext : game.nextTurn σ x = game.initialTurn (x.1.extend x.2 s hs) σ :=
    PMF.pure_bindOnSupport s _
  rw [hnext, Game.initialTurn, PMF.map_comp]
  apply PMF.map_const

/-- The live state is reached exactly for the all-continue action. -/
theorem next_live_iff (a : Player → Bool) : nextState none a = none ↔ a = fun _ ↦ false := by
  classical
  simp only [nextState]
  split_ifs with hn
  · simp only [false_iff]
    intro he
    subst a
    simp [quitters] at hn
  · simp only [true_iff]
    funext i
    cases h : a i
    · rfl
    · exact False.elim (hn ⟨i, by simp [quitters, h]⟩)

theorem previous_live {s : State} (a : ∀ i, Action i s) (hn : nextState s a = none) :
    s = none := by
  cases s with
  | none => rfl
  | some _ => cases hn

/-- All feasible live histories have exactly the canonical public record at that date. -/
theorem unique_live_history (h : game.History) : h.current = none → h = live h.length := by
  induction h using Game.History.induction with
  | init s =>
    intro hs
    change s = none at hs
    subst s
    rfl
  | step h a s hp ih =>
    intro hs
    change s = none at hs
    subst s
    have hn : nextState h.current a = none := by
      by_contra hh
      apply hp
      change PMF.pure (nextState h.current a) none = 0
      simp [PMF.pure_apply, Ne.symm hh]
    have he := ih (previous_live a hn)
    generalize h.length = m at he
    subst h
    have ha := (next_live_iff a).1 hn
    subst a
    rw [Game.History.length_extend, live_clock]
    apply Subtype.ext
    dsimp [Game.History.extend, Game.History.past]
    rw [List.replicate_succ']
    rfl

/-- The next state under independent actions, viewed directly from a public live history. -/
theorem joint_live_survival (σ : game.Profile) (n : ℕ) :
    ((game.jointPMF σ (live n)).map (nextState none)) none =
      ∏ i, σ i (live n) false := by
  classical
  simp only [PMF.map_apply]
  have he (a : Player → Bool) : none = nextState none a ↔ (fun _ ↦ false) = a :=
    (eq_comm.trans (next_live_iff a)).trans eq_comm
  simp only [he, tsum_ite_eq']
  rfl

/-- Every coordinate of the frozen trajectory law advances by its actual turn kernel. -/
theorem marginal_succ {I S : Type} [Fintype I] [Fintype S] (G : Game I S)
    (h : G.History) (σ : G.Profile) (n : ℕ) :
    (G.lawFrom h σ).map (fun ω ↦ ω (n + 1)) =
      G.nextKernel σ ∘ₘ (G.lawFrom h σ).map (fun ω ↦ ω n) := by
  let μ := G.lawFrom h σ
  let π := Preorder.frestrictLe (π := fun _ : ℕ ↦ G.Turn) n
  let ev := fun z : Finset.Iic n → G.Turn ↦ z ⟨n, Finset.mem_Iic.mpr le_rfl⟩
  have hπ : Measurable π := by dsimp [π]; fun_prop
  have hev : Measurable ev := by dsimp [ev]; fun_prop
  have hpair : μ.map π ⊗ₘ G.turnKernel σ n = μ.map (fun ω ↦ (π ω, ω (n + 1))) :=
    Kernel.map_frestrictLe_trajMeasure_compProd_eq_map_trajMeasure (X := fun _ : ℕ ↦ G.Turn) (κ := G.turnKernel σ)
      (μ₀ := (G.initialTurn h σ).toMeasure) (a := n)
  have hk : G.turnKernel σ n = G.nextKernel σ ∘ₖ Kernel.deterministic ev hev := by
    rw [Kernel.comp_deterministic_eq_comap]
    apply Kernel.ext
    intro x
    rfl
  calc
    _ = (μ.map (fun ω ↦ (π ω, ω (n + 1)))).snd :=
      (Measure.map_map measurable_snd (hπ.prodMk (measurable_pi_apply _))).symm
    _ = G.turnKernel σ n ∘ₘ μ.map π := by rw [← hpair, Measure.snd_compProd]
    _ = G.nextKernel σ ∘ₘ (μ.map π).map ev := by
      rw [← Measure.deterministic_comp_eq_map hev, Measure.comp_assoc, ← hk]
    _ = _ := by rw [Measure.map_map hev hπ]; rfl

/-- The actual zero-coordinate expected reward of a fresh start at any live history. -/
theorem expected_at_live (σ : game.Profile) (n : ℕ) (i : Player) :
    ∫ ω, game.stageReward i (ω 0) ∂(game.lawFrom (live n) σ) =
      ∑ a : Player → Bool, (∏ j, σ j (live n) (a j)).toReal * prize i (quitters a) := by
  classical
  let : MeasurableSpace (Player → Bool) := ⊤
  let : MeasurableSingletonClass (Player → Bool) := ⟨fun _ ↦ trivial⟩
  let put := fun a : Player → Bool ↦ (⟨live n, a⟩ : game.Turn)
  let f := game.stageReward i
  have hf : Measurable f := game.measurable_stageReward i
  have hput : Measurable put := measurable_of_countable _
  let joint : PMF (Player → Bool) := game.jointPMF σ (live n)
  calc
    _ = ∫ x, f x ∂((game.lawFrom (live n) σ).map (fun ω ↦ ω 0)) :=
      (integral_map (measurable_pi_apply 0).aemeasurable hf.aestronglyMeasurable).symm
    _ = ∫ x, f x ∂(joint.toMeasure.map put) := by
      rw [game.map_zero_lawFrom, PMF.toMeasure_map _ _ hput]
      rfl
    _ = ∫ a, f (put a) ∂joint.toMeasure :=
      integral_map hput.aemeasurable hf.aestronglyMeasurable
    _ = _ := by rw [PMF.integral_eq_sum]; rfl

abbrev liveTurn (n : ℕ) (a : Player → Bool) : game.Turn := ⟨live n, a⟩

theorem initial_turn_atom (σ : game.Profile) (n : ℕ) (a : Player → Bool) :
    game.initialTurn (live n) σ (liveTurn n a) = game.jointPMF σ (live n) a := by
  classical
  rw [Game.initialTurn, PMF.map_apply]
  have he (b : game.JointAction (live n).current) :
      liveTurn n a = ⟨live n, b⟩ ↔ a = b := sigma_mk_injective.eq_iff
  simp only [he, tsum_ite_eq']

theorem only_predecessor (σ : game.Profile) (n : ℕ) (a : Player → Bool) (x : game.Turn)
    (hx : liveTurn (n + 1) a ∈ (game.nextTurn σ x).support) :
    x = liveTurn n (fun _ ↦ false) := by
  have hh := (game.nextTurn_history_of_mem_support σ x _ hx).1
  rcases x with ⟨⟨⟨past, s⟩, hfeas⟩, b⟩
  change List.replicate (n + 1) (⟨none, fun _ ↦ false⟩ : game.Stage) = past ++ [⟨s, b⟩] at hh
  rw [List.replicate_succ', List.append_singleton_inj] at hh
  obtain ⟨rfl, he⟩ := hh
  cases he
  rfl

open scoped Classical in
theorem live_next_atom (σ : game.Profile) (n : ℕ) (a : Player → Bool) (x : game.Turn) :
    game.nextTurn σ x (liveTurn (n + 1) a) =
      if x = liveTurn n (fun _ ↦ false) then game.jointPMF σ (live (n + 1)) a else 0 := by
  classical
  split_ifs with hx
  · subst x
    let b : game.JointAction (live n).current := fun _ ↦ false
    have hs : game.transition (live n).current b none ≠ 0 := by
      change PMF.pure (nextState none (fun _ ↦ false)) none ≠ 0
      simp
    have he : (live n).extend b none hs = live (n + 1) := by
      apply Subtype.ext
      dsimp [Game.History.extend, Game.History.past]
      rw [List.replicate_succ']
      rfl
    have hnext : game.nextTurn σ (liveTurn n b) = game.initialTurn ((live n).extend b none hs) σ := by
      unfold Game.nextTurn
      simp only [game, PMF.pure_bindOnSupport, b]
      congr 1
    rw [hnext, he, initial_turn_atom]
  · by_contra hn
    exact hx (only_predecessor σ n a x ((PMF.mem_support_iff _ _).2 hn))

/-- The exact probability of the finite all-continue prefix followed by action mask a
at date n, under the original play law from the live state. -/
def atom (σ : game.Profile) (n : ℕ) (a : Player → Bool) : ℝ≥0∞ :=
  ((game.law none σ).map (fun ω ↦ ω n)) {liveTurn n a}

theorem atom_zero (σ : game.Profile) (a : Player → Bool) :
    atom σ 0 a = game.jointPMF σ (live 0) a := by
  unfold atom Game.law
  rw [game.map_zero_lawFrom, PMF.toMeasure_apply_singleton _ _ (MeasurableSet.singleton _)]
  exact initial_turn_atom σ 0 a

theorem atom_step (σ : game.Profile) (n : ℕ) (a : Player → Bool) :
    atom σ (n + 1) a = atom σ n (fun _ ↦ false) * game.jointPMF σ (live (n + 1)) a := by
  classical
  let μ := (game.law none σ).map (fun ω ↦ ω n)
  let y := liveTurn (n + 1) a
  have hk (x : game.Turn) : game.nextKernel σ x {y} =
      if x = liveTurn n (fun _ ↦ false) then game.jointPMF σ (live (n + 1)) a else 0 := by
    change (game.nextTurn σ x).toMeasure {y} = _
    rw [PMF.toMeasure_apply_singleton _ _ (MeasurableSet.singleton _)]
    exact live_next_atom σ n a x
  change ((game.lawFrom (Game.History.initial none) σ).map _) {y} = _
  rw [marginal_succ, Measure.comp_eq_sum_of_countable, Measure.sum_apply _ (MeasurableSet.singleton _)]
  simp only [Measure.smul_apply, smul_eq_mul, hk, mul_ite, mul_zero, tsum_ite_eq]
  rfl

/-- The product over all past dates and players, followed by the chosen current mask.
The formula holds for every behavioral profile at every finite date. -/
theorem law_live_atom (σ : game.Profile) (n : ℕ) (a : Player → Bool) :
    atom σ n a = (∏ k ∈ Finset.range n, ∏ i, σ i (live k) false) *
      ∏ i, σ i (live n) (a i) := by
  induction n generalizing a with
  | zero => simpa using atom_zero σ a
  | succ n ih => rw [atom_step, ih, Finset.prod_range_succ]; rfl

/-- The survival probability through the first n decisions in the actual infinite
trajectory law. The event is precisely the all-continue public history at date n. -/
theorem law_survival (σ : game.Profile) (n : ℕ) :
    game.law none σ {ω | (ω n).1 = live n} =
      ∏ k ∈ Finset.range n, ∏ i, σ i (live k) false := by
  classical
  let e : (Player → Bool) ↪ game.Turn := ⟨liveTurn n, fun _ _ he ↦ sigma_mk_injective he⟩
  let turns := Finset.univ.map e
  have hset : {ω : ℕ → game.Turn | (ω n).1 = live n} =
      (fun ω ↦ ω n) ⁻¹' (turns : Set game.Turn) := by
    ext ω
    change (ω n).1 = live n ↔ ω n ∈ Finset.univ.map e
    generalize ω n = x
    rcases x with ⟨h, a⟩
    constructor
    · intro he
      change h = live n at he
      subst h
      exact Finset.mem_map.2 ⟨a, Finset.mem_univ _, rfl⟩
    · intro hx
      obtain ⟨b, _, hb⟩ := Finset.mem_map.mp hx
      exact (congrArg Sigma.fst hb).symm
  have hnorm : (∑ a : Player → Bool, ∏ i, σ i (live n) (a i)) = 1 := by
    let joint : PMF (Player → Bool) := game.jointPMF σ (live n)
    have hn := joint.tsum_coe
    rw [tsum_fintype] at hn
    exact hn
  rw [hset, ← Measure.map_apply (measurable_pi_apply n) turns.measurableSet,
    ← sum_measure_singleton]
  change (∑ x ∈ Finset.univ.map e, _) = _
  rw [Finset.sum_map]
  change ∑ a, atom σ n a = _
  simp only [law_live_atom, ← Finset.mul_sum, hnorm, mul_one]

theorem continue_probability (q : PMF Bool) : (q false).toReal = 1 - (q true).toReal := by
  have hh := q.tsum_coe
  rw [tsum_fintype, Fintype.sum_bool] at hh
  have hr := congrArg ENNReal.toReal hh
  rw [ENNReal.toReal_add (q.apply_ne_top _) (q.apply_ne_top _), ENNReal.toReal_one] at hr
  exact eq_sub_of_add_eq' hr

/-- The real-valued survival product used in the scalar obstruction, expressed
with quitting hazards and multiplied by player before date. -/
theorem law_survival_real (σ : game.Profile) (n : ℕ) :
    (game.law none σ {ω | (ω n).1 = live n}).toReal =
      ∏ i, ∏ k ∈ Finset.range n, (1 - (σ i (live k) true).toReal) := by
  rw [law_survival]
  simp only [ENNReal.toReal_prod]
  rw [Finset.prod_comm]
  apply Finset.prod_congr rfl
  intro i _
  exact Finset.prod_congr rfl fun k _ ↦ continue_probability (σ i (live k))

#print axioms law_survival_real
#print axioms unique_live_history
#print axioms law_survival
#eval Lean.versionString
#print axioms law_live_atom
#print axioms live_next_atom
#print axioms marginal_succ
#print axioms expected_at_live
#print axioms game
#print axioms joint_live_survival
#print axioms next_state_pmf

end
end GameBridge
