# Target and sources

**December 14, 2026.** Schiffner's theorem gives an affirmative answer to the frozen question below. The [independent replay](../verification/fc7957/README.md) proves the exact Lean proposition from the pinned FC source, along with its equivalent joint Cesàro and discounted formulation. The [current working target](uniform-subgame-perfection.md) adds uniform continuation incentives.

## The original question

Fix a nonempty finite set of players $I$, a nonempty finite set of states $S$, nonempty finite action sets $A_i(s)$, real stage payoffs $g_i(s,a)$, and transition laws $P(\cdot\mid s,a)$. Players see the current state and choose actions simultaneously. The realized actions and successor state are public. At every feasible public pre-action history, each player can use an arbitrary distribution over their available actions. The players' choices are conditionally independent given that history. The public record contains the game observations, with no added public signal or external correlating device.

Let $\Sigma_i$ be player $i$'s behavioral strategy space and $\Sigma=\prod_i\Sigma_i$. Write

$$
\gamma_i^N(s,\sigma)=\mathbb E_{s,\sigma}\!\left[\frac{1}{N}\sum_{t=1}^N g_i(s_t,a_t)\right].
$$

For every such game, the question asks whether

$$
\exists v\in\mathbb R^{I\times S}\quad\forall\varepsilon>0\quad
\exists \sigma^\varepsilon\in\Sigma\quad\exists N_\varepsilon\in\mathbb N_{\ge 1}\quad
\forall s\in S,\ i\in I,\ N\ge N_\varepsilon,\ \tau_i\in\Sigma_i,
$$

$$
\left|\gamma_i^N(s,\sigma^\varepsilon)-v_i(s)\right|\le\varepsilon,
\qquad
\gamma_i^N(s,\tau_i,\sigma^\varepsilon_{-i})\le\gamma_i^N(s,\sigma^\varepsilon)+\varepsilon.
$$

The payoff vector is fixed across tolerances. At each tolerance the same profile works at every sufficiently large horizon. The unilateral deviation may depend on the horizon and use the full history. The Nash tests start from each public initial state. Subgame perfection would add incentive tests following later histories. [Formal Conjectures #7957](https://github.com/google-deepmind/formal-conjectures/issues/7957)

**Initial-state pasting.** If each prescribed initial state $s$ admits its own fixed vector $v(s)$ and family of witnesses, a single profile can read the first state from the public history and use the corresponding witness on each history. A unilateral deviation cannot change this first state, so the opponents still use that witness. The maximum of the finitely many thresholds works for all states. Existence from one state supplied by an existence theorem only settles that state's test.

**Neyman's convention.** Definition 11 instead requires the honest payoff to be at least $v_i(s)-\delta$ and every deviation payoff at most $v_i(s)+\delta$. Taking the honest strategy as the deviation bounds the honest payoff above and gives regret at most $2\delta$. Conversely the FC inequalities at tolerance $\delta$ give the target-vector bounds at tolerance $2\delta$. Definition 12 also allows the target to vary with the tolerance. In a finite game these targets lie in a uniformly bounded box as the tolerance tends to zero, by the lower honest bound and the upper bound with the honest strategy as deviation. A converging subsequence then supplies one fixed target, with the distance to it added to the precision error. [Neyman, *Robust Optimization in Stochastic Games*, arXiv:2611.01151v1, §3.6](https://arxiv.org/html/2611.01151v1#S3.SS6)

**Joint Cesàro and discounted formulation.** For discount rate $0<\lambda<1$ use weights $\lambda(1-\lambda)^{t-1}$. Abel summation gives

$$
\gamma_i^\lambda(s,\sigma)=\sum_{N\ge1}N\lambda^2(1-\lambda)^{N-1}\gamma_i^N(s,\sigma).
$$

These weights sum to one. The sum of weights on $N<N_\varepsilon$ tends to zero as $\lambda$ decreases to zero. If all stage payoffs have absolute value at most $C$, then all honest and deviation averages lie in $[-C,C]$. A uniform payoff target also lies in that interval coordinatewise, by applying witnesses at arbitrarily small tolerances. Thus $2C$ bounds the short-horizon payoff error and deviation gain, uniformly over states, players, and deviations. Apply the Cesàro witness at tolerance $\varepsilon/2$ and bound the contribution from the short horizons by $\varepsilon/2$ using one sufficiently small discount threshold. This gives the joint witness at tolerance $\varepsilon$, with the same profile on both ranges of horizons and discounts. The reverse implication keeps the Cesàro part. The equivalence concerns this joint requirement. A family of unrelated stationary discounted equilibria, one per discount rate, does not supply that witness. [Issue formulation](https://github.com/google-deepmind/formal-conjectures/issues/7957) · [Renault and Ziliotto, arXiv:1407.3028v2, §2](https://arxiv.org/pdf/1407.3028v2)

## Frozen Lean statement

The open issue links to [the statement PR #7964](https://github.com/google-deepmind/formal-conjectures/pull/7964). The research model is frozen at commit `326cddb8eee07ae19c82d4adee81af8288eac55b`, which incorporates [the stochastic game API PR #7962](https://github.com/google-deepmind/formal-conjectures/pull/7962) at `1702d6f450e9158cfee70f24a9908b48eb497670`. The December 9 GitHub metadata check found both PRs open at those heads. The pinned statement is a `research open` question and ends in `sorry`. The qualification `fun _ _ ↦ True` permits every behavioral profile. [Pinned problem file](https://github.com/google-deepmind/formal-conjectures/blob/326cddb8eee07ae19c82d4adee81af8288eac55b/FormalConjectures/Arxiv/2611.01151/UniformEquilibrium.lean)

| Pinned definition | Meaning |
| --- | --- |
| [`Game`, `History`, `Strategy`, `jointPMF`, `revise`, `lawFrom`](https://github.com/google-deepmind/formal-conjectures/blob/326cddb8eee07ae19c82d4adee81af8288eac55b/FormalConjecturesForMathlib/GameTheory/StochasticGame/Basic.lean) | Finite nonempty action sets, legal histories with positive-probability recorded transitions, behavioral strategies, product action law, unilateral replacement, and the trajectory measure. |
| [`expectedAverage` and `expectedAverageFrom`](https://github.com/google-deepmind/formal-conjectures/blob/326cddb8eee07ae19c82d4adee81af8288eac55b/FormalConjecturesForMathlib/GameTheory/StochasticGame/Payoffs.lean#L56-L61) | Expected Cesàro payoff under the trajectory measure, with initial history `History.initial s` for the state-indexed payoff. |
| [`UniformWitness` and `HasUniformPayoffs`](https://github.com/google-deepmind/formal-conjectures/blob/326cddb8eee07ae19c82d4adee81af8288eac55b/FormalConjecturesForMathlib/GameTheory/StochasticGame/Equilibrium.lean#L42-L53) | The threshold and both inequalities, with the payoff vector before the tolerance. |
| [`hasUniformPayoffs_iff_joint`](https://github.com/google-deepmind/formal-conjectures/blob/326cddb8eee07ae19c82d4adee81af8288eac55b/FormalConjecturesForMathlib/GameTheory/StochasticGame/UniformDiscount.lean#L138-L148) | The joint equivalence with a tolerance-independent profile admissibility predicate, which includes the always-true predicate. |

## Literature boundaries

The December 9, 2026 source check preceded Schiffner's release. The sources below record the earlier existence boundaries. Earlier checks and campaign discussion are recorded in the [original research handoff](../archive/HANDOFF.md).

| Source | Scope and boundary |
| --- | --- |
| [Vieille, *Two-player stochastic games I*](https://doi.org/10.1007/BF02810663) and [*II*](https://doi.org/10.1007/BF02810664) | Uniform equilibrium payoff existence for finite two-player stochastic games. The reduction to positive absorbing recursive games and the existence proof there are for two players. |
| [Neyman, arXiv:2611.01151v1, introduction, §3.6 and Theorem 5](https://arxiv.org/html/2611.01151v1) | The unmediated robustness characterization uses uniform approximate equilibrium payoffs. The unconditional mediated result permits external recommendations. The introduction explicitly lists finite general-sum existence as open beyond established classes, including three-player absorbing and perfect-information games. |
| [Solan and Vieille, *Stochastic games* (2015)](https://pmc.ncbi.nlm.nih.gov/articles/PMC4653174/) and [*Correlated Equilibrium in Stochastic Games* (2002)](https://doi.org/10.1006/game.2001.0887) | The survey summarizes the known unmediated cases. The general correlated theorem uses an autonomous device. Using its signals in a construction for the FC model would require a legitimate implementation with incentives preserved. |
| [Vieille, *Solvable States in n-Player Stochastic Games*](https://doi.org/10.1137/S0363012998345937) and [Flesch and Solan, arXiv:2208.12096v1](https://arxiv.org/abs/2208.12096v1) | A solvable state or a subgame admitting an equilibrium does not cover every initial state. Flesch and Solan give all-history minmax acceptability and an extensive-form correlated equilibrium for bounded Borel payoffs, as well as an ordinary equilibrium in some subgame. Acceptability alone does not bound gains over the honest continuation. |
| [Simon, Solan and Tomkowicz, arXiv:2611.07184v1](https://arxiv.org/abs/2611.07184v1) | Discrete-time stopping games with conditionally atomless filtration, and three-player stopping games without that condition. The unique surviving history at each date of an ordinary deterministic quitting game provides no atomless public innovations. The bound on player count or the filtration hypothesis therefore matters. |
| [Ashkenazi-Golan, Krasikov, Rainer and Solan, *The APS approach for undiscounted quitting games*](https://doi.org/10.1007/s00182-026-00982-6) | A recursive description of a subset of subgame-perfect approximate equilibrium payoffs in quitting games. The description does not supply a nonempty attainable set for the full finite stochastic game class. |

## The WeSolve attempt

[Econ-1-A1, revision r1](https://we-solve.github.io/contributions/equilibrium-payoffs-in-finite-multiplayer-stochastic-games/attempt-1/r1/) is an October 9, 2026 exploration. It has a conditional state-flat vanishing-discount theorem, examples against additive-eigenpair and exact-block arguments, and a finite-deviation condition for the expected *pathwise* liminf payoff. The latter evaluates a bounded-duration deviation by the infinite tail payoff after returning to the prescribed strategy. It produces a separate profile for each cutoff. The unresolved step is one profile working for every cutoff at the given tolerance. The one-player wait-until-$K$ example has tail payoff one for each $K$ and tail payoff zero in the pointwise limit. Expected pathwise liminf, liminf of expected averages, and the FC inequalities are different tests.

The campaign's [WeSolve comparison](../archive/wesolve-finite-deviation-comparison.md) gives a paper argument for a corresponding test for the exact FC target. All players evaluate the same selected empirical occupation. The auxiliary bounded stopping test uses the maximum of the planned continuation value and the physical minmax at the stopping state. It passes every fixed cutoff with a cutoff-dependent profile. For this proof route, the remaining requirement was a simultaneously valid profile with a common physical occupation and control of minmax steering. See the [occupation transfer](../archive/borel-occupation-transfer.md) and the [block-state-law obstruction](../archive/subsequence-block-state-law.md).
