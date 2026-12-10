# Looking one date ahead with two exceptional quitting payoffs

Use the opposite-sign pair in [the two-player premium theorem](two-player-joint-premiums.md). The exceptional players are A,B, with joint own receipts $b,d>0$, $r_A(B)<b$, and $c'=r_B(A)>d$. Every ordinary player's own quitting receipt is nonpositive. All solo own receipts are zero.

**Deleting a willing waiter.** If an ordinary player $j$ has true upper minmax $m_j>0$, every receipt $r_j(S)$ for an outsider coalition $S\ne\varnothing$ is at least $m_j$. Indeed, if those outsiders quit surely, quitting against them gives at most zero. Against rivals who wait forever the upper bound on $j$'s best payoff is $\max(c_j,0)$, so $c_j\ge m_j$. More generally, whenever all these waiting receipts and $c_j$ are nonnegative, prescribe waiting forever and delete $j$. An arbitrary deviation by $j$ can differ in payoff only when it first quits. Conditional on reaching that date, the subsequent reward from quitting is nonpositive, whereas every subsequent reward on the coupled waiting path is nonnegative. Other players' payoffs are exactly their reduced-game payoffs under any of their unilateral deviations. Bounded payoffs on the decision date itself affect expected averages by at most a constant divided by the horizon. Iterate the deletion, recomputing minmaxs, before testing the sign of B's floor.

For each fixed extended profile, every deleted player's average payoff converges by bounded convergence, since each realization eventually has a fixed absorbing or perpetual live reward. A common subsequence in these finitely many omitted coordinates, followed by an increase of each horizon threshold, supplies the fixed target required for the original game.

**One-date estimate.** In the backwards restricted stage game force one player to quit with probability at least $t$. Each date prioritize an ordinary, unconstrained positive quitter as the forced player on the preceding date. This includes a previously forced actor if its probability exceeds $t$. At an all-exceptional date with at least one actual date following it before the terminal benchmark, the next date had no freely active ordinary. At that next date the only possible ordinary hazard is a forced probability $t$. B can always choose pure Quit even under its own lower bound, and earns at least $-Mt$ by doing so, since the B and AB outcomes pay 0 and $d$. Consequently the actual child satisfies $w_B\ge-Mt$. If B freely quits with positive probability at the all-exceptional date, its waiting comparison gives

$$
(c'-d)p_A\le -(1-p_A)w_B\le Mt .
$$

Hence B's actual quit price $d p_A$ is small. If instead B is forced to quit with probability exactly $t$, the active A's actual quit price is at most $bt$. The argument does not apply when an ordinary is forced exactly at $t$ at the current date and freely active outsiders at the next date give B a genuinely negative receipt.

**Explicit essential ordinary.** Let the live payoff be $(1,-1/2,-1)$ and use the following absorbing table in coordinate order A, B, P.

| Quitters | A | B | P |
|---|---:|---:|---:|
| A | 0 | 2 | -1 |
| B | 1 | 0 | -1 |
| P | 1 | -1/2 | 0 |
| AB | 2 | 1 | 30 |
| AP | 10/9 | -1/2 | -2 |
| BP | 1 | -1/2 | 0 |
| ABP | 2 | -1/2 | 0 |

The true floor is $(1,-1/2,-1)$. A guarantees one by waiting and is capped by all-wait. B's rewards are bounded below by $-1/2$, achieved as a ceiling by P quitting certainly. P guarantees $-1$ by waiting and is capped there by A quitting certainly. At this vector $(p_A,p_B,p_P)=(1/2,0,9/10)$ is an exact independent stage equilibrium with before-payoff $w=(1,-3/8,-1)$. Both A and P are indifferent. B's quit alternative pays $-2/5$.

The priority rule selects P to be forced at the preceding date. For all sufficiently small $t>0$ this constrained game at $w$ admits the product $p_P=t,\ p_A=3/11$ with $v=p_B$ determined by

$$
(1-t)(2v-1)+t(1+8v)/9=0 .
$$

Here $v\to1/2$; the equation makes A indifferent, and B is indifferent because on every P exit either B action yields $-1/2$. P's waiting payoff is $31p_Av-1$, tending to $31\cdot 3/22-1>3$, and its quit comparator is $-2p_A(1-v)$. It is strictly constrained. Both freely active players receive positive payoffs bounded away from zero. Each sole volunteer gives a negative receipt to a rival who could otherwise quit alone earlier. This is an attainable failure of the price estimate with a nonredundant ordinary, starting from the exact physical minmax. Other strategy selections remain possible. Three-player absorbing games have a uniform equilibrium by [Solan (1999)](https://doi.org/10.1287/moor.24.3.669).

The outstanding case has a forced small ordinary move, substantial incentives of both exceptional players, and a future essential ordinary punisher. No solver or build was used.
