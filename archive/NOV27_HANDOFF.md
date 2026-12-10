# FC #7957 research handoff, November 27, 2026

**Paused, unresolved.** At 07:14 Eastern the weekly meter reached 5% remaining. No reset or credits were used. Resume only on explicit authorization.

## Target and progress

The target is a payoff vector indexed by player and initial state. For each tolerance a single independent behavioral profile must achieve that vector within tolerance and have at most that much unilateral regret at every sufficiently large horizon and every initial state. Deviations can use the entire public history and depend on the horizon. The [research log](RESEARCH_PROGRESS.md) records the frozen sources and the [proof tree](proof-tree.md) records the dependencies.

1. The [subsequence transfer paper](subsequence-equilibrium-transfer.md) reduces existence to finding a fixed profile per tolerance with small regret along an unbounded sequence of horizons common to the players at each root. The construction can replace the profile. It also stabilizes expected state-action frequencies. See the [independent reconstruction](subsequence-assembly-review.md) and [calibration audit](subsequence-calibration-audit.md). The [alternative tail-payoff formulation](borel-occupation-transfer.md) requires existence from every initial state. Existence in a single subgame can select a state that is already absorbing.
2. For the heterogeneous one-live-state quitting branch, the [scaled trial](zero-price-scaled-trial.md) uses an attainable continuation with positive timeout probability. A continuous equilibrium absorption path among the players whose continuation equals their solo quitting payoff suffices for a fixed proportional decrease in timeout with vanishing regret. The [multistate complementarity test](multistate-timeout-complementarity.md) supplies necessary restrictions at an unsolved positive minimum.
3. [Singleton individually rational occupation payoffs](singleton-ir-blocks.md) give a multistate existence case. The full-game results still require a proof for games with several attainable payoff vectors.

## What failed and where to resume

* Joining exact finite-horizon equilibria can leave regret at least one half at every late horizon. The [example](subsequence-block-state-law.md) rules out this route to the missing fixed profile.
* At an all-wait equilibrium, extending exact finite lookahead reproduces the same local complementarity obstruction. A [three-player example](minimal-timeout-face-audit.md) nevertheless allows vanishing regret through many small quitting probabilities. See the [finite-lookahead argument](lookahead-timeout-obstruction.md).
* On explicit resumption, start with the last section of the [scaled-trial proof](zero-price-scaled-trial.md). At a genuine positive minimum, the construction still needs to handle strictly positive continuation surpluses for every player, or a tied set whose restricted matrix lacks the required absorption path. Try an approximate multistage trial using actual successor continuations and bound every rival's gain while obtaining a timeout decrease bounded away from zero. A general proof must also cover the multistate branch. None of the failed constructions supplies a counterexample against unrestricted strategies.
