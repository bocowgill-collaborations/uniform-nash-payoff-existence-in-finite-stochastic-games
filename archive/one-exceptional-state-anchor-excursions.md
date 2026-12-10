# Excursions from one exceptional live state

Consider a finite stochastic game with zero running payoffs in live states and bounded permanent terminal rewards. Their conditional means given a live state, the action tuple and true absorption are nonnegative. Moves are simultaneous and public. Fix a live state $a$. The **anchor game** keeps the physical actions at $a$, the probability and conditional receipt of true absorption for every tuple there, and returns directly to $a$ on survival. Other physical live states are not outcomes of the anchor game. Write $m_i^a$ for its terminal upper minmax against independent behavioral opponents.

## The transfer theorem

Prescribe a stationary product of safe actions at each physical state other than $a$, so that when followed it reaches $a$ almost surely from every live state without any intervening true absorption. Suppose, for each player $i$ at each of these states, that every unilateral action against the routing opponents either has zero absorption probability or yields conditional own terminal receipt at most $m_i^a$. If the anchor game has an ordinary uniform Nash payoff $v$, the physical game has an ordinary uniform Nash payoff equal to $v$ from every live state. True terminal initial states retain their own payoffs.

A special case allows just one state with unprotected unilateral exits, with no restrictions on its safe components. At every other live state it suffices that a single pure routing tuple be safe against all unilateral changes. Arbitrary simultaneous changes by several players may cause genuine absorption there, with arbitrary rewards, since they are never reached under the prescription or any one deviator. If all stationary selections of safe rows are irreducible and a safe row exists at the anchor, the required almost-sure honest return follows by completing the routing choices by one such row at $a$. Otherwise honest return is a separate condition. The theorem requires neither return under a unilateral deviation nor a bound on the duration of an honest excursion. Only actual conditional means at $a$ need be coplanar to invoke the [one-live-state planar positive recursive theorem](planar-positive-recursive-localization-audit.md). For an anchor with no rectangular safe component one can instead use the positive recursive theorem of [Solan and Vieille](https://arxiv.org/html/2512.04306v1).

### Proof

For a small $\eta>0$, choose one uniform anchor profile $\sigma$ of precision $\eta$. Every fixed profile or deviation has expected averages converging to its expected terminal receipt, taking zero on infinite waiting. Thus $\sigma$ has terminal Nash regret at most $\eta$, with honest terminal payoff within $\eta$ of $v$. After every public anchor history $h$ recording all anchor tuples and their survival, let $U_i(h)$ be $i$'s supremum of terminal payoffs against the anchor opponents from $h$. This value lies above $m_i^a$ for every $h$ by the definition of upper minmax, regardless of how likely $h$ was under $\sigma$. It is nonnegative and bounded. It satisfies the Bellman upper bound on the payoff of choosing any current action and receiving $U_i$ of the extended history on survival. Concatenating approximately optimal continuations after the finitely many possible tuples proves that bound.

Run this profile at the successive visits to $a$, with opponents using fresh independent behavioral draws conditional only on the anchor history. On a surviving tuple append it to $h$ immediately, whether the next live state is $a$ or a routing state. Keep $h$ fixed through the excursion. For an initial routing state the pending history is empty. Almost-sure honest return preserves the anchor terminal law, starting from any live state. This holds also through countably many excursions because each individual excursion has conditional nonreturn probability zero. Infinite anchor play and perpetual true survival pay zero.

Against an arbitrary behavioral deviation by $i$, assign the same potential $U_i(h)$ to all routing stages in a given excursion. Conditional on the entire physical past at an anchor, the current honest opponents' law is the product prescribed at $h$, and the Bellman upper bound holds for every deviating action. At a routing step with true hazard $p$ and unconditional terminal receipt $B_i$ against the prescribed opponents, the expected current receipt plus retained potential is $B_i+(1-p)U_i(h)\le U_i(h)$. The inequality includes zero hazard. Iterate to each finite physical time and discard the nonnegative remaining potential. Bounded convergence bounds the deviator's entire expected terminal payoff by $U_i(\varnothing)$. Nonreturn induced by the deviator pays zero. The extra public states, actions and duration may inform the deviator about past outcomes. They do not reveal opponents' future random draws, or change the continuation rule. Honest terminal regret is consequently at most $\eta$.

For any horizon-dependent deviator the expected finite average is bounded above by that deviation's own terminal expectation. Conditional on the absorption date and absorbing action tuple, the expected permanent receipt, multiplied by a factor in $[0,1]$, is no greater than the terminal expectation. A bounded exceptional transition-date convention adds only $O(1/N)$. The honest expected average for the single chosen physical profile converges to its honest terminal payoff. Finite maxima over starting states and players give one threshold at the requested accuracy after choosing $\eta$ sufficiently small. In the protected subclass only anchor absorption is possible under honesty or a unilateral deviation, so the terminal sign condition is needed only on those possible receipts.

## The exact price of a routing excursion

For fixed routing opponents, let $s$ be an excursion entry state. For a unilateral policy used in the excursion, let $q$ be the probability of reaching $a$ before true absorption and let $z$ be the expected true terminal reward times the indicator of physical absorption before return. Perpetual wandering contributes zero to both. The exact response against a constant return promise $u\ge0$ is

$$
F_i^s(u)=\sup_{\text{unilateral policies}}\{z+qu\}.
$$

Honest routing gives $q=1,z=0$. Thus $F_i^s(u)=u$ exactly when

$$
u\ge\kappa_i(s),\qquad
\kappa_i(s)=\sup_{q<1}\frac{z}{1-q},
$$

with the empty supremum imposing no restriction. This follows by rearranging every inequality $z+qu\le u$. A deviation that can avoid both return and absorption is included. This ratio bound is sharp for the single excursion with the stipulated constant return option; it makes no assertion about a counterexample to equilibrium existence.

There is an equivalent finite collection of superharmonic inequalities for testing a given $u$. At routing states seek nonnegative potentials $V(t)$ with $V(s)\le u$ and, for every unilateral pure action $d$ at $t$,

$$
B_i(t,d)+P(a\mid t,d)u+
\sum_{y\ {\rm live},\, y\ne a} P(y\mid t,d)V(y)\le V(t).
$$

Here $B_i(t,d)$ and the live probabilities average over the fixed routing opponents. Iterating proves sufficiency. For necessity take $V(t)=F_i^t(u)$. Its one-step Bellman bounds follow by concatenating near-optimal policies at the finitely many successors. The finite bound on rewards and on $u$ bounds $V$. Honest return ensures $F_i^t(u)\ge u$. One can also obtain $F$ by iterating the finite-horizon dynamic program with zero live timeout and passing to the monotone limit.

Consequently the transfer theorem permits routing chosen separately at each pending macrohistory $h$, with almost-sure honest return and $\kappa_i(s)\le U_i(h)$ for all players at each possible entry $s$. Include all initial live states at $h=\varnothing$ and every live successor possible under unilateral anchor play thereafter. Use $F_i^t(U_i(h))$ in place of the constant physical potential inside an excursion. It is at most the anchor promise at its possible entry and satisfies the physical Bellman inequalities throughout. This also permits a heterogeneous risk along the way which would fail a bound imposed separately at every intermediate state. A stationary safe selection meeting the common bound $\kappa_i(s)\le m_i^a$ on all admissible entries works at all anchor histories. Checking just that each state individually has a cheap safe tuple still requires a joint choice with almost-sure honest return.

A further variant permits an identifiable action outside the prescribed support at a routing state to trigger a punishment. Write $m_i(t)$ for the physical upper minmax of terminal receipts from state $t$. For that action and the prescribed opponents, require

$$
B_i(s,d)+\sum_{t\ {\rm live}} P(t\mid s,d)m_i(t)\le U_i(h).
$$

The action is a public deviation on survival. Begin a fresh physical punishment which caps the deviator at $m_i(t)+\delta$. On the triggering date true absorption receives its actual physical reward. Under unilateral play the triggering player can be identified, and an honest or a different deviating player never faces this trigger on account of an honestly supported action. At most one punishment starts. Stopping the earlier comparison on that branch charges the error $\delta$ once. Supported moves at a safe product have zero hazard. Other allowed routing actions can use the ordinary stepwise cap above. This gives a sufficient version with actual physical successor floors even when the conditional true payoff on a detected action alone exceeds the local promise.

## A common root price is insufficient

Two players have live states $a,b$, zero live rewards, and positive terminal receipts. Player 1 has no choice at $a$. Player 2 can wait or quit for $(1,1)$ or $(1/4,1)$. Its wait moves to $b$. At $b$, player 2 has no choice; player 1 may return to $a$ or absorb for $(1/2,1)$. The unique safe stationary rule alternates $a,b$ and is irreducible. In the one-state anchor game prescribe that player 2 tries the high quit with probability $1/2$ at its first date and always takes the low quit on the next date after survival. This is exact terminal Nash, with root $w=(5/8,1)$. Every unilateral routing exit lies weakly below this root entrywise. Physical player 1 can nevertheless collect $1/2$ at $b$ after the first anchor survival, against a promised conditional $1/4$, gaining exactly $(1/2)(1/2-1/4)=1/8$ at the root. The honest and deviating finite averages converge to their corresponding payoffs. The post-survival best response is below the common root price, explaining the failed comparison. Changing the anchor prescription can resolve this game. This example rules out the stated pasting rule.

Positivity also matters if nonreturn under deviation is possible. For a signed example give the anchor one action which absorbs for $-1$ with probability $1/2$ and otherwise visits a routing state. The honest routing choice returns immediately, but the player can also remain there forever. All routing absorption hazards vanish. The anchor payoff is $-1$ while escape on first survival yields $-1/2$.

An independent reviewer reconstructed the physical-time Bellman proof, the one-time punishment charge, the treatment of routing signals and the signed nonreturn obstruction. The excursion ratio and finite certificate are direct value comparisons. No computation or build was run. This proves a reduction for the stated class, leaving multiple exceptional recurrent states open.
