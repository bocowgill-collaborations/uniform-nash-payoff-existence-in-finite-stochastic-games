# December 14 findings and extensions

## Verified resolution of #7957

Yannik Ole Schiffner's *Uniform equilibrium in finite stochastic games* proves existence with one payoff vector and one profile at each accuracy, valid from all public starts at all sufficiently long horizons against arbitrary unilateral behavioral deviations. The independent replay rebuilt 246 upstream Lean modules and matched the exact statement in Formal Conjectures PR #7964. Nanoda checked 69,243 declarations without errors. The ordinary and joint Cesàro–discounted FC conclusions use only `propext`, `Classical.choice`, and `Quot.sound`. [Pinned upstream source](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/tree/9c93bc389c495acb735b50c60b9b61b27c2cc965) · [Replay, Lean bridge and logs](../verification/fc7957/README.md)

The evidence for the original theorem and the follow-up targets now lives in separate sections of this handoff. The [working target](uniform-subgame-perfection.md) is uniform subgame perfection on the same model.

## Consequences for the remaining FC questions

### Liminf of expected averages

This branch of [#7958](https://github.com/google-deepmind/formal-conjectures/issues/7958) follows with the same target $v$ and the same profile at each tolerance. Write $u_i^e(s,\sigma)=\liminf_N\gamma_i^N(s,\sigma)$. Beyond a single threshold, the prescribed averages are in the closed interval $[v_i(s)-\varepsilon,v_i(s)+\varepsilon]$. Their lower limit lies in the same interval. For each unilateral strategy $\tau_i$, eventual domination gives

$$
\liminf_N\gamma_i^N(s,\tau_i,\sigma^\varepsilon_{-i})
\leq
\liminf_N\gamma_i^N(s,\sigma^\varepsilon)+\varepsilon.
$$

This is a direct paper corollary of the replayed theorem.

### Other refinements

| Question | Status and next obligation |
| --- | --- |
| [#7958, expected pathwise liminf](https://github.com/google-deepmind/formal-conjectures/issues/7958) | The [paper occupation transfer](../archive/borel-occupation-transfer.md) gives a route from a uniform witness to a profile with small pathwise-liminf regret. The next check is the honest lower bound and the deviating upper bound through false alarms and punishment continuations. |
| [#7958, convergent expected averages](https://github.com/google-deepmind/formal-conjectures/issues/7958) | Once the prescribed averages converge for each witness, the uniform inequalities give the payoff approximation and the limsup deviation bound. Actual convergence of prescribed averages is the remaining requirement for this transfer. |
| [#7959, private finite memory with a clock](https://github.com/google-deepmind/formal-conjectures/issues/7959) | The replay allows unrestricted behavioral strategies. A controller construction must realize the witnesses against all opponent profiles. Analyze the monitors and punishment phases, which can retain growing counts. |
| [#7960, subgame perfection](https://github.com/google-deepmind/formal-conjectures/issues/7960) | The unrestricted uniform branch remains open. The strict five-player benchmark has a finite-test characterization. The next step is a level-one endpoint graph with the triple-mass crossing bound. [Exact target](uniform-subgame-perfection.md) · [Current handoff](current-campaign.md#next-test) |
| [#7961, all-history minmax acceptability and finite-prefix deviations](https://github.com/google-deepmind/formal-conjectures/issues/7961) | The pathwise-liminf subgame-perfect branch would imply it. A direct proof would need the two requirements for the same profile and all prefix lengths. [Finite-deviation comparison](../archive/wesolve-finite-deviation-comparison.md) |

Neyman's Theorem 5 also now applies to every game in #7957. It gives finitely many neighborhoods covering the space of profiles of nonincreasing normalized time weights, with one robust approximate Nash profile per neighborhood. Neyman's question about using a common strategy across nearby transition laws is a separate zero-sum problem. [Neyman, Theorem 5 and §8](https://arxiv.org/html/2611.01151v1)

## Hidden states

Chatterjee, Lurie, Saona and Ziliotto give a finite-state approximation for two-player zero-sum games under a Doeblin condition on beliefs. Their payoff comparison is uniform in the evaluation horizon. A multiplayer reduction needs one lift of the entire prescribed profile and, for each physical deviation, a witness deviation in the finite game with the other players held fixed. Any auxiliary simulated history used by those players must be available from actual observations with the required independence. [Chatterjee et al., v2, §4 and Lemma 4.3](https://arxiv.org/html/2602.06480v2#S4)

The Doeblin class and the #7957 class differ in both information and dynamics. For instance, the two point-mass beliefs at distinct fully observed absorbing states stay at distance two in the paper's norm. These two starts violate the common reset requirement of Definition 3.1. The same paper's Theorem 6.4 shows that forgetting along histories feasible from both priors alone is insufficient even for the zero-sum uniform value. [Definition 3.1 and Theorem 6.4](https://arxiv.org/html/2602.06480v2)

One candidate extension containing the full #7957 class keeps a finite public component with unrestricted transition structure. It adds a finite hidden component whose successor value is publicly revealed after each move with a probability bounded below conditional on the past and the joint move. Strategies see the realized actions and public signals. The candidate uses no additional private information. Taking a one-point hidden component recovers #7957, including its multiple absorbing classes. The open transfer must control the entire deviation comparison through the unrevealed intervals and repeated revelations.

### A transfer for blind games with uniform forgetting

**Paper corollary.** Take finite hidden states and finite action sets that are the same at every hidden state, a publicly known initial prior, simultaneous moves, and publicly observed actions as the only information arriving during play. Suppose that for each $\eta>0$ there is $L$ such that two priors evolved under any common word of $L$ joint actions have resulting beliefs at distance at most $\eta$ in $\ell^1$. Then the hidden game has a uniform Nash payoff. The profile, threshold, and payoff can be chosen independently of the initial prior.

Normalize each player's rewards to $[0,1]$. Choose a block length $B>L$ and a reference prior. In a finite observable model, a state records the joint action word since the beginning of the block. On the next joint move, update the word and calculate each player's stage reward by integrating the original reward against the reference prior evolved along that word. After $B$ moves the word resets to empty. The true game uses its actual hidden transition throughout.

Both games have the same observable joint action histories. Reading the word from that history transfers behavioral profiles and arbitrary deviations in either direction. At any given public action history, the true current belief is obtained by applying the within-block action word to the true belief at the beginning of the block. The two predictions are within $\eta$ after the first $L$ moves of each block, by the hypothesis and the contraction of stochastic matrices in $\ell^1$. Thus the expected average rewards under any common profile differ by at most $\eta+L/B+L/N$, for every prior and horizon $N$. The last term covers an incomplete block. The action-history laws are identical under the common profiles, which gives the same error bound when any one player deviates.

At an abstract equilibrium, the transfer adds at most twice this approximation bound to regret and at most once to payoff error. Choose $\eta$ small and $B$ large, then use Schiffner's theorem on that finite model and increase the horizon threshold. To obtain one fixed payoff across precisions, take a convergent subsequence of the bounded payoff vectors and absorb the distance to its limit in each requested error tolerance. The bounds hold for every prior and no strategy in the construction reads it. For the zero-sum background on blind ergodic games, see [Chatterjee et al., Definition 3.3 and Theorem 3.5](https://arxiv.org/html/2602.06480v2#S3.SS2).

## Borel payoffs from a prescribed start

Approximate Nash equilibrium from each prescribed initial state for arbitrary bounded Borel path payoffs is the broader existence question. Flesch and Solan guarantee a subgame with an approximate equilibrium. The corresponding two-player result for finite games and bounded Borel shift-invariant payoffs covers prescribed starts. [General-payoff theorem](https://arxiv.org/abs/2208.12096) · [Two-player shift-invariant theorem](https://arxiv.org/abs/2203.14492)

The campaign's [paper occupation-transfer argument](../archive/borel-occupation-transfer.md) gives the implication toward #7957. On each path choose one empirical state-action cluster point by a Borel shift-invariant rule and evaluate all players using that same occupation vector. Approximate Nash for these Borel payoffs from every prescribed start supplies the tail comparison needed by the transfer. Compactness across tolerances and the finitely many starts then give the fixed target required by #7957. This implication uses the paper transfer in the archive.
