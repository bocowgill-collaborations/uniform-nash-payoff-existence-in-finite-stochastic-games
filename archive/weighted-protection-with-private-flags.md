# Protection of an efficient sum against unilateral deviations

For a group $P$ of players with fixed positive weights write $G=\sum_{i\in P}w_i g_i$ and let $W(x)$ be its cooperative optimal mean at state $x$. The remaining players $R$ have arbitrary prescribed behavioral baselines. Fix a root $s$ satisfying
$$
 W(s)=\sum_{i\in P}w_i m_i(s).
$$
Individual cooperative ceilings need not equal individual upper minmaxs. For every tolerance there is one physical product profile of $P$ that secures $W(s)$ up to that tolerance in expected pathwise liminf and in expected averages at every sufficiently large horizon, under any unilateral behavioral deviation from the residual baselines. Honesty is included. The threshold is common to the deviations. The claim here is about the *sum*.

At every state $W\ge\sum w_i m_i$ by taking a finite-horizon Nash payoff and passing to limits. Stop at the first state of strict inequality, paying $m_i$ to $i\in P$ there forever. Before this boundary the stopped game's individual upper floors are at least the originals (extend opponents by upper punishment) and the stopped cooperative ceiling for $G$ is at most the original $W$ (extend by a physical policy attaining $W$). Finite-horizon Nash in the stopped game also bounds its cooperative ceiling below by its weighted floors. Consequently each retained state's floors for $P$ and cooperative ceiling for $G$ remain the original ones, and equality holds there and at every stopped terminal.

**The finite-block construction.** At the beginning of a hypothetical $2n$-stage game each residual player receives an independent private Bernoulli flag of parameter $\lambda$. Unflagged players carry out their prescribed policy from the current physical history, including all its fresh randomness. Flagged players may choose their own moves to minimize $G$. The protectors receive their ordinary rewards, observing only the physical history. Fix a finite Bayesian Nash equilibrium. Write $W^{2n}$ for the stopped cooperative $2n$-stage optimum for $G$ and $m_i^{2n}$ for the stopped finite-horizon upper floor. Against any given protector, the mixture over flags is exactly realizable by independent physical opponents, since each residual actor's flag and private strategy randomization are independent of the others at the start. Their ex ante mixtures have realization-equivalent behavioral policies under perfect recall. A protected best response thus obtains at least $m_i^{2n}(x)$ in the prior average. The equilibrium's expected aggregate deficit from $W^{2n}(x)$ is at most
$$
 B_n(x)=W^{2n}(x)-\sum_i w_i m_i^{2n}(x)=O(n^{-a})
$$
uniformly in $x$ for some $a>0$. This rate concerns the physical stopped game alone, independent of the baselines. Each individual flag pattern, even after a unilateral replacement, has *nonnegative* expected deficit, by the cooperative upper bound. Conditional on player $j$'s flag being on, equilibrium expected deficit is at most $B_n(x)/\lambda$. This player is maximizing that deficit. Replacing its whole type-on policy therefore cannot increase the conditional deficit. On the subevent that all other flags are off, the conditional probability is $(1-\lambda)^{|R|-1}$ regardless of its policy. Nonnegativity of every component gives the singleton-replacement deficit bound
$$
 \frac{B_n(x)}{\lambda(1-\lambda)^{|R|-1}}.
$$
Take, for instance, $\lambda=1/|R|$ when $|R|>1$ and $\lambda=1$ when $|R|=1$. This uses a fixed private type per actor for the finite calculation. The physical profile plays only the independent protectors' public-history policies. No residual flags are sampled during implementation.

Apply the [first-half, bias, and calendar proof](mixed-baseline-root-protection.md) with a *single* cooperative gain equal to the stopped $W$, stage reward $G$, and the above error. It uses the first half of each $2n$ strategy, a summably accurate increasing calendar with negligible relative final block length, and nonnegative cooperative bias losses. It gives the expected all-horizon bound and pathwise convergence in the stopped game against each residual unilateral deviation. To lift, complete each stopped path that hits a bad state $b$ by one physical cooperative policy attaining $W(b)$. This gives
$$
 \mathbb E[1_{\rm hit}(W(b)-\sum_i w_i m_i(b))]\le W(s)-\mathbb E\lim_N\overline G_N^{\rm stop}.
$$
Divide by the smallest positive gap to bound bad-hit probability uniformly over all such deviations. Any physical continuation there costs at most the range times this probability. This completes the claimed aggregate guarantee. If the protected coordinates themselves have individual cooperative ceilings equal to their minmaxs, those ceilings applied to the *same* occupation selection or to every finite horizon give individual expected bounds, as in the preceding paper.

**What this does not give by itself.** When individual cooperative ceilings exceed $m_i$, an increase for a deviating protector may be funded by a different protector's loss while preserving $G$. The theorem controls the aggregate when *residual* players deviate. Incentives of the protectors and the selection of the residual baselines remain separate obligations. The finite-block flag estimate and its infinite-horizon transfer were reconstructed independently on paper. No Lean build was needed for these results.
