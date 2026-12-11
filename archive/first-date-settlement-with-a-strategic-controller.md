# Individual exercise rights and the probability of settling at a switching state

Two actors may each have a genuine immediate guarantee at a live state. Whether both can be paid by an equilibrium that settles immediately also depends on the incentives of the actors who determine the terminal allocation. The following exact calculation tests that step in the [price-occupation argument](logarithmic-price-occupation-obstructions.md).

## Two recipients and an indifferent controller

At the live state write $a,b,c$ for the two recipients' absorbing receipt vectors when only 1 claims, only 2 claims, or both claim. Hold fixed the indifferent controller's independent first move, taking expectations over its draw and the physical transition in each row. On two waits, let $d_i$ be the expectation of the true upper minmax of $i$ at the resulting public state.

A pure immediate settlement is implementable at arbitrarily small uniform regret precisely when its corresponding comparisons hold:

* Both claim if $c_1\ge b_1$ and $c_2\ge a_2$.
* Only 1 claims if $a_1\ge d_1$ and $a_2\ge c_2$.
* Only 2 claims if $b_2\ge d_2$ and $b_1\ge c_1$.

These comparisons concern the given terminal table with fixed post-entry continuations, as in an absorbing receipt game. A unilateral action that changes the entry to a history with selectable continuation can instead be punished there; then that off-path comparison must use the actual prescribed post-deviation continuation. In the absorbing game the necessity of the two-wait bound follows by separately best responding after each observed physical successor, using convergence of finite upper minmax values. For sufficiency punish the sole designated claimant on two waits. Its identity is known. Other unilateral changes terminate immediately. The first date's payoff cost vanishes uniformly with the horizon. With a fixed indifferent controller, any independent mixed profile settling surely has a pure claimant. If the other mixes, its mixing requires indifference between the two terminal receipts, and the sure claimant's incentive is affine in the other's probability using the best available two-wait punishment. One of the endpoints satisfies the same inequality. Thus a pure settlement exists whenever one-date certain settlement is possible. In particular, if $a_1\ge d_1$ and $b_2\ge d_2$, the three tests always include a solution. If either joint-claim inequality fails, the corresponding sole-claim alternative works.

## A strategic controller

The game has one live state. Recipients 1 and 2 choose Claim or Wait and player 3 simultaneously chooses a bit $r$. Two waits pay $(-1,-1,0)$ and return to the live state. Any other row immediately and permanently pays the corresponding vector:

| Claimants | Player 1 | Player 2 | Controller |
| --- | ---: | ---: | ---: |
| Only 1 | $0$ | $3/4+r$ | $1-r$ |
| Only 2 | $7/4-r$ | $0$ | $r$ |
| Both | $1$ | $1$ | $1-r$ |

Both recipient upper minmax values from live are zero. Immediate claiming secures zero against every profile. An always-waiting rival caps the claimant at zero when confronting its best reply, since waiting then pays minus one and a solo claim pays zero. The controller's floor is also zero by perpetual waiting of both rivals. Actions and the deterministic transition are public.

**Theorem.** For any sequence of horizon-$N$ Nash profiles with regret tending to zero and $N\to\infty$, the limsup probability of immediate absorption is at most $7/8$. This is sharp even for ordinary profiles whose limiting regret vanishes uniformly at all long horizons. For every fixed integer $T$, the liminf probability of still being live after date $T$ along the first sequence is at least $8^{-T}$.

Write $p,q,r$ for the independent first-date probabilities of claim, claim and bit one (here $r$ is a probability). A recipient can replace just its intended claim draws by waiting and, on survival in this branch, claiming next date. This is an ordinary unilateral deviation: a private tentative draw and its dependent future continuation have a realization-equivalent behavioral strategy against the fixed rivals. The alternative receipt on two waits is at least $-1/N$. Against the other's claim the improvement from replacing a claim is $3/4-r$ for player 1 and $r-1/4$ for player 2. The old solo receipt was zero. Adding both gains gives $pq/2\le 2e+2/N$ for regret $e$. In every limiting first product $pq=0$.

Pass to a convergent subsequence. If $q=0$, a controller who would have played one receives at most $1-p$, since any claim by 1 gives it zero with that bit. Substituting bit zero on just these draws gives at least $p$. Hence $r(2p-1)\le e$ before taking limits. For $p>1/2$ necessarily $r=0$ in the limit. Player 2 can claim for at least $p$. Its honest receipt in the limit is at most $3p/4+(7/4)(1-p)$, by the upper bound on all its stage payoffs. This yields $p\le7/8$. If $p=0$ and $q>1/2$, the event of only 2 claiming has probability $(1-p)q$ before taking the limit. Switching bit zero to one guarantees the controller at least that probability and abandons a payoff at most its complement. Thus the limiting bit is one and the same argument for player 1 gives $q\le7/8$. The first-date result follows by compactness, including both probabilities zero.

For a fixed $T$, pass to a subsequence on which all history probabilities through date $T$ converge. At each live public history of positive limiting probability the continuation has vanishing normalized finite-horizon regret. A player can follow the original profile up to that history and change its continuation only there. Its continuation regret is bounded by the root error divided by the probability of that history and by the remaining-horizon fraction. This remains true for unrestricted deviations. At every such node the one-date bound applies. Summing the conditional survival bounds at each level gives $8^{-T}$. This proof imposes no subgame-perfect requirement at histories with vanishing or zero probability.

## Sharpness

With a fixed hazard $1/2$ for 1, player 2 waiting and bit zero, the limiting honest payoff is $(0,3/4,1)$. Player 1 cannot earn more than zero at any horizon and the controller cannot exceed one. For player 2 the probability of remaining live after $t$ is at most $2^{-t}$ even under deviation. In the terminal formulation, waiting has value $3/4$, while claiming gives $1/2$. The bound on the expected waiting time gives the same best-reply comparison up to $O(1/N)$ at every horizon.

To approach the upper bound choose $0<h<1/2$ and let $L$ be the largest integer with $u=(1-h)^L\ge h$. After surviving the initial date use $L$ dates where 1 claims at hazard $h$, 2 waits and the controller chooses one. Then use the stationary tail above. If the controller uses a wrong bit and play survives, both recipients wait forever. Honesty gives player 2 the conditional terminal mean $V=7/4-u$ at the start of these $L$ dates. It always prefers waiting to claiming on such a date: claiming earns $h$, whereas the honest continuation is at least $3/4$. The controller's honest terminal mean with $j\le L$ such dates remaining is $(1-h)^j\ge h$; using the other bit now earns at most $h$ even with optimal future moves, because the no-claim branch then pays the controller zero forever. Induction rules out every controller stopping rule. Player 1's returns remain nonpositive against its honest rivals.

On the initial date prescribe bit zero, wait for 2, and probability $p=V/(V+1/4)$ of a claim by 1. Player 2 earns $3p/4+(1-p)V=p$, exactly its immediate-exercise value. Player 1 can earn at most zero under any deviation and receives zero in terminal expectation. The controller obtains at least $p$ and gains nothing from switching its first bit, which loses on any claim and triggers zero on survival. With the fixed finite prefix, every unpunished tail against a player-2 or controller deviation reaches absorption in bounded expected time; a surviving controller violation pays it zero immediately thereafter. Player 1's deviation has the direct stagewise bound. These estimates give vanishing regret for each fixed calendar as the horizon increases, using the same profile at every horizon. Since $h\le u<h/(1-h)$, the initial claim probability tends to $7/8$ as $h$ tends to zero.

**Scope.** This game itself has a uniform Nash payoff. A pair of separate genuine guarantees cannot justify replacing a contested history by a certain immediate settlement with the controller's incentives suppressed. A real continuation after two waits is valuable even at the sharp first-date bound. The [subsequent deadline theorem](sharp-settlement-deadline.md) gives the exact finite-date minimum survival for arbitrary changes of claimant and controller. The proofs were independently reconstructed on paper.
