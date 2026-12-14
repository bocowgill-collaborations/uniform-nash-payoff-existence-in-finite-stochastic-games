# Working target: uniform subgame-perfect Nash payoffs

**December 14, 2026.** The proposed working target is the unrestricted Cesàro branch of [Formal Conjectures #7960](https://github.com/google-deepmind/formal-conjectures/issues/7960). It strengthens the verified answer to [#7957](https://github.com/google-deepmind/formal-conjectures/issues/7957) on the same finite-game class. Use the [frozen game model](target-and-sources.md) and the [independent replay](../verification/fc7957/README.md) as the starting point.

## Exact target

Retain all of #7957. For every finite game, choose a state-indexed payoff vector $v$ before the tolerance. For every $\varepsilon>0$, choose one behavioral profile $\sigma^\varepsilon$ and one root threshold $N_\varepsilon$ that satisfy the original payoff approximation and Nash inequalities for all initial states.

Add this requirement to that same profile. For each feasible public history $h$, there is an integer $N_{\varepsilon,h}\geq 1$ such that for every player $i$, every $N\geq N_{\varepsilon,h}$, and every unilateral behavioral continuation $\tau_i$,

$$
\gamma_i^N(h,\tau_i,\sigma^\varepsilon_{-i})
\leq \gamma_i^N(h,\sigma^\varepsilon)+\varepsilon.
$$

Both averages start immediately after the recorded history. Continue from its final state with the actual recorded history retained, even when the profile assigns that history probability zero. All unilateral deviations may use the full continuation history. Players draw independently conditional on the public history. The thresholds may vary with $h$. Payoff approximation to $v$ is required at the original initial states only.

## First proof obligation

Trace where Schiffner's witnesses enter a punishment continuation and identify the upper payoff bound that entry must preserve for the deviator. Determine whether the continuation can be replaced by one that also satisfies incentive tests for the players administering the punishment. The same bound must hold when a continuation deviation changes the date of entry or the recorded successor. Work first with one live state and finitely many absorbing payoff vectors. Test any proposed replacement inequality from every feasible entry history. [Schiffner's source at the replayed commit](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/tree/9c93bc389c495acb735b50c60b9b61b27c2cc965) · [Absorption-path and subgame-perfect payoff constructions](https://doi.org/10.1007/s00182-026-00982-6)

The verified Nash result guarantees an attainable payoff from each physical state. A continuation selected just for being Nash can pay the named deviator more than the earlier incentive comparison permits. A successful replacement proof needs both the payoff bound and continuation incentives. A failure of a particular replacement test is evidence about that test.

## A test for one-stage deviation arguments

Consider a one-state repeated game with two players and two actions, $A$ and $B$. The state stays fixed and each player receives $1$ for choosing $A$ and $0$ for choosing $B$. Prescribe $A$ for both players until an observed $B$, and $B$ for both thereafter.

From the initial state the profile earns the maximal payoff $1$ for each player at every horizon. At any history after a $B$, following the profile yields $0$. A one-stage deviation followed by a return to the profile gains $1/N$ over a horizon of length $N$, since the recorded $B$ remains in the history. Choosing $A$ forever instead gains $1$ at every horizon. Thus even vanishing regret against one-stage deviations at every history leaves the unrestricted continuation test unsettled. This game itself admits a uniform subgame-perfect equilibrium by choosing $A$ after every history.

## Dependencies and status

- The base case is a checked theorem for all finite games, with the exact FC payoff and deviation definitions. [Replay](../verification/fc7957/README.md)
- The [common-occupation transfer](../archive/borel-occupation-transfer.md) and the [bounded-prefix test](../archive/wesolve-finite-deviation-comparison.md) are paper tools for root incentive comparisons. Extending their tests to arbitrary continuation histories is a separate obligation.
- The pathwise-liminf branch of #7960 would imply [#7961](https://github.com/google-deepmind/formal-conjectures/issues/7961). Continuation Nash at every feasible history gives each player their upper minmax floor up to the tolerance. At the prescribed start, a finite-prefix deviation followed by a return at the actual history is a permissible unilateral deviation. This implication concerns the pathwise-liminf branch.
- General Borel games have counterexamples to approximate subgame perfection. The target here uses finite states and stage rewards with expected averages. [Flesch and Solan, introduction](https://arxiv.org/abs/2208.12096)
