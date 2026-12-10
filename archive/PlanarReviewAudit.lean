import Lean

open Lean Elab Command

run_cmd do
  let challenge ← liftIO (importModules #[{ module := `Challenge }] {})
  let solution ← liftIO (importModules #[{ module := `Solution }] {})
  let headline := `PlanarQuitting.planar_uniform_payoff
  let some question := challenge.find? headline
    | throwError "Challenge does not expose the headline."
  let some theoremInfo := solution.find? headline
    | throwError "Solution does not expose the headline."
  unless question.levelParams.length == theoremInfo.levelParams.length do
    throwError "The theorem universe arities differ."
  let levels := (List.range question.levelParams.length).map (fun n ↦ Level.param (.num .anonymous n))
  unless (question.type.instantiateLevelParams question.levelParams levels).eqv
      (theoremInfo.type.instantiateLevelParams theoremInfo.levelParams levels) do
    throwError "The Challenge and Solution headline types differ.\nChallenge: {repr question.type}\nSolution: {repr theoremInfo.type}"
  unless !challenge.contains `PlanarQuitting.stationary_comparisons_or_cycle do
    throwError "Challenge imports the construction."
  let definitions := [
    `PlanarQuitting.Game, `PlanarQuitting.Profile, `PlanarQuitting.Legal,
    `PlanarQuitting.Profile.legal, `PlanarQuitting.Profile.revise,
    `PlanarQuitting.coalitionProb, `PlanarQuitting.liveProb, `PlanarQuitting.accruedPrize,
    `PlanarQuitting.expectedAverage, `PlanarQuitting.HasUniformPayoff,
    `PlanarQuitting.PlanarSingletons, `PlanarQuitting.PlanarExistence]
  for d in definitions do
    let some q := challenge.find? d | throwError "Challenge is missing {d}."
    let some s := solution.find? d | throwError "Solution is missing {d}."
    unless q.type == s.type && q.levelParams == s.levelParams && q.value? == s.value? do
      throwError "The declarations differ at {d}."
  logInfo "Separate environments agree on the full theorem type and all twelve target declarations."
