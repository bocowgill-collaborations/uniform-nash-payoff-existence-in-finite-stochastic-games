# A public lottery near a closed product

Two players can use rare, publicly observed continue actions to implement a lottery over actual continuations. Each supported action gives the same conditional expected next promise, even on histories reached by a deviator. Under honest play the process selects a child with probability tending to one. A deviator can suppress selection, so the payoff at a cutoff matters.

## Binary selection at one live state

Let $s$ have a product $x$ of continue actions. Two distinct players each have an additional continue action outside their respective supports. Every profile of supported actions and either, both or neither additional action stays at $s$ surely. Actions are public after simultaneous play. Other actions may quit or have stochastic successors. Cut immediately at their actual successors, paying the true reward at an absorber and $m$ at a live successor. Let $c_i$ cover $m_i(s)$ and player $i$'s expected payment on each such unilateral action against $x_{-i}$. This includes alternatives of players who do not generate signals. The game is finite and payoffs are bounded.

Suppose two actual limiting zero-regret prefix summaries $(v^0,r_0)$ and $(v^1,r_1)$ are available at $s$. Write $V(z)=(1-z)v^0+zv^1$. Fix $0<t<1$. If $V(t)\ge c$ coordinatewise, then
$$
             \bigl(V(t),(1-t)r_0+tr_1\bigr)
$$
is an actual limiting zero-regret summary at $s$. Either child may fall below a routing cap. Equality at the mean is allowed. For $t=1/2$ the honest public choice is asymptotically fair.

**Physical protocol.** Fix a small $0<\delta<1/4$. Each signaler independently chooses her additional action with probability $\delta$ and otherwise samples her baseline action. Everyone else plays the baseline product. The public indicators of the two additional actions are $a,b\in\{0,1\}$. Initialize $z=t$. Before each trial choose $j=1$ if $z\ge t$, and $j=0$ otherwise. After observing both flags put
$$
             z'=z+(j-z)\frac{(a-\delta)(b-\delta)}{(1-\delta)^2}.
$$
A double flag gives $z'=j$ and immediately selects actual child $j$ from $s$. On other outcomes continue with $z'$, except that crossing $|z'-t|\ge d$ or reaching the trial cap $T$ ends at the actual minmax cutoff at $s$. One may use $d=\delta^{1/3}$, $T=\lceil\delta^{-3}\rceil$. Take $\delta$ small enough that the band enlarged by $2\delta$ lies in $[0,1]$. Every one-step increment on a nondouble outcome is bounded by $2\delta$ while the scalar is in the band.

**Incentives.** Conditional on any history and any one player's admitted pure action, the mean of $(a-\delta)(b-\delta)$ is zero. For a signaler the other flag has mean $\delta$ and is independent of her current action. For anyone else both flags have their prescribed product distribution. Consequently $z$ and every coordinate of $V(z)$ have exactly zero conditional drift for each admitted action before the terminal payment is substituted. This applies to randomized, adaptive deviations by conditioning on their current choice.

At a band exit or deadline the actual $m_i(s)$ exceeds the accounting value $V_i(z')$ by at most $|v_i^1-v_i^0|(d+2\delta)$, since $m_i(s)\le V_i(t)$. At an unsupported unilateral move the actual expected cutoff against the perturbed rivals exceeds $c_i$ by at most $O(\delta)$, by boundedness and the probability of a rival novelty. The current reference is within $|v_i^1-v_i^0|d$ of $V_i(t)$. Hence this deviation can increase the conditional payment over the current reference by at most $O(d+\delta)$. Both kinds of cutoff end the parent, so this allowance is charged once. On selection, use a finite realization of the actual child with honest payoff, best-response ceiling and timeout within $\eta$ of its summary. Conditional telescoping up to the bounded stopping time gives every unilateral deviation a payoff of at most $V_i(t)+O(d+\delta)+\eta$. The cutoff can be common under a deviation.

**Honest concentration.** A double flag has probability $\delta^2$ on every trial. Conditional on its absence, the mean increment and second moment satisfy
$$
 \mathbb E[z'-z\mid z,\mathrm{no\ double}]
       =\frac{\delta^2(z-j)}{1-\delta^2},
 \qquad \mathbb E[(z'-z)^2\mid z,\mathrm{no\ double}]\le C\delta^3 .
$$
The first identity follows from the zero unconditional drift and the change $j-z$ on a double. For the second, a single flag has probability $O(\delta)$ and increment $O(\delta)$. Zero flags give increment $O(\delta^2)$. Our public choice of $j$ makes $(z-t)(z-j)\le0$. The expected growth of $(z-t)^2$ on a nondouble step is therefore at most $C\delta^3$.

Construct the same honest law by drawing the first double-flag trial $G$ geometrically with parameter $\delta^2$, independently of a chain of nondouble flag pairs drawn from their conditional law. Let $H$ be the first band crossing in that chain. Given $G$, stop the chain at $H\wedge(G-1)\wedge T$. Summing its expected squared-distance growth gives
$$
 d^2\Pr(H\le G-1,\ H\le T)
   \le C\delta^3\mathbb E[\min(G-1,T)]\le C\delta.
$$
Thus the honest probability $e$ of cutting before selecting is at most $C\delta/d^2+(1-\delta^2)^T$, which tends to zero. The geometric variable appears only in the proof.

Keep the scalar $z'$ as an accounting value even on a cutoff. Optional stopping under honest play gives $t=\Pr(\mathrm{select\ }1)+\mathbb E[z'\mathbf1_{\mathrm{cut}}]$. Since $0\le z'\le1$, $\Pr(\mathrm{select\ }1)\in[t-e,t]$ and $\Pr(\mathrm{select\ }0)\in[1-t-e,1-t]$. Bounded payoffs and child errors then give the claimed honest payoff and timeout as $\delta,\eta\to0$. The same accounting identity holds for admitted-action deviations, with their own cutoff law. In particular neither child's *unconditional* probability can increase above its intended share. An actor always suppressing her own flag reaches a cutoff surely. Conditional label frequencies given selection can then be biased or undefined. The construction supplies payoff incentives and bounds for a lottery permitting aborts. It does not force delivery of an unbiased bit under every deviation.

## Physical examples and scope

In a four-player game, the first two players have continue actions $C,F$, and the last two can wait or cash. Player 1 also has two terminal actions $L,R$, which have priority over cash. They pay the last two players $(0,1)$ and $(1,0)$, respectively. If neither is played, any cash pays $(2/5,2/5)$, and otherwise the state persists. All live flows and the first two players' rewards are zero. Each of the last two players has minmax zero because player 1 can select the terminal action paying that player zero. Each prescribed terminal action is an actual exact child at the live state, since play ends regardless of the last two players' moves and player 1 is indifferent. At the all-$C$, wait baseline, each child misses one cash cap. Their fair mean covers both. The protocol uses the two extra $F$'s and reaches the two actual children in asymptotically equal proportions. In this example one simultaneous pair of fair continue bits also suffices.

Strict loss on every unilateral exit can hold at a genuine timeout minimum even when the actual menu has no cheap children. Give two players the actions $C,F,Q$. Both continue actions stay live, live flows are zero, and each quitter earns $-1$ while each nonquitter earns zero. Continuing guarantees zero against any opponent, hence $m=0$. For every finite prefix the sum of regrets is at least the expected number of quitters at absorption, which is at least the honest absorption probability. Every limiting zero-regret menu pair consequently equals $(0,1)$. In the stationary timeout-price test, $U=0,p=1$ satisfies the honest recursions, and a unilateral quit strictly loses one for its actor (the priced inequality holds for every $0<h<1$). The game has an ordinary uniform equilibrium in continued play. The full reduction collapses this state. The example disproves the inference from this stationary strictness to the existence of different attainable children or a timeout saving. [Stationary timeout-price test](stationary-timeout-penalty.md)

At a minimizing state, both actual children at that state already have timeout at least its minimum. Convexification alone cannot lower that number. Moreover, the stationary array $U$ in the timeout-price test is an endpoint-hull vector. Membership in that hull supplies neither a pair of actual child summaries with mean $U$ nor the two extra safe actions. If a desired mean has strictly positive margins over every current cap, sufficiently small perturbations of that mean preserve the inequalities by continuity. A coordinate binding at its cap must still satisfy its own mean inequality. The one-time cutoff estimate above permits weak inequalities throughout.

The earlier reserve convexification transfers children individually covering the route caps. In a single live state their transfer is unnecessary. The earlier joint-exit repetition theorem already handles a mean of physical pair endpoints that covers all caps even when those endpoints individually miss a cap. Designating either internal child at the same double flag gives the present payoff-set implication by that route as well. The additional conclusion here is the explicit scalar public process, the exact conditional equality for every admitted action, and the upper bounds on each selected label under any admitted-action deviation. The general bounded lottery theorem for two biased coins guarantees near-correct output laws when one continues to produce prescribed symbols. A physical quit supplies an additional payoff option during that mechanism. The calculation here prices that option and the actual cutoff. [Reserve convexification](vector-payoff-selection.md) · [Joint-exit repetition](structural-exit-selection.md) · [Solan, Solan and Solan, §§2–3](https://www.math.tau.ac.il/~eilons/JointlyPublished.pdf)
