# What joint rewards do to a three-pair rotation

There are three pairs $p\in\mathbb Z/3$ of contestants, each choosing Wait or Quit. Every quitter receives zero. When a single contestant quits, its partner gets $-1$, both contestants in $p+1$ get $g=3/4$, and all others get zero. Play stops at the first nonempty quitting coalition. General existence for zero participant receipts is covered by Solan and Vieille and the Flesch observation following their Theorem 1.2. The question here concerns the strategies implementing equilibrium when outsiders' payoffs on simultaneous quits can be negative. This complements the [earlier rotation](rotating-partner-pairs.md) and the [necessity of collisions](necessary-simultaneous-quits.md). [Solan and Vieille, Theorem 1.2 and §2.6](https://www.math.tau.ac.il/~eilons/quitting19.pdf#page=4)

**Symmetric joint receipts.** Suppose a simultaneous quit by both members of $p$ pays both members of $p+1$ the same real number $U$, and both members of $p-1$ the same real number $V$, independent of $p$. Then an exact terminal equilibrium cycles through the pairs, with both partners trying at the same positive finite odds $x$. An outsider who joins such a coalition gets zero. The other outsider payoffs in the full table and the live payoffs are arbitrary.

In backward evaluation of a phase, each partner is indifferent if its payoff on joint waiting equals the opposite partner's odds: waiting pays zero in expectation because the rival's solo receipt to it is $-1$. Thus an active pair whose two child values are $x$ is reset to zero. Write $D=(1+x)^2$. At a phase of $p$, a child value $z$ for a member of $p+1$ changes to $(z+2gx+Ux^2)/D$; for $p-1$ it changes to $(z+Vx^2)/D$.

If $V\ge0$, process the pairs in the backward order $p,p+1,p+2$. The current pair has child value $x$, the previously processed pair $p-1$ has zero, and $p+1$ has $y$. The rotated vector is reproduced when
$$
y=Vx^2/D,\qquad D^2=(2g+Ux)D+Vx.
$$
If $V<0$, reverse the order, so $p+1$ is the zero pair and $p-1$ holds $y$. The equations now are
$$
y=xD-Vx^2,\qquad D^2=2g+Ux+VxD.
$$
In both cases the right side minus the left side of the second equation is $2g-1>0$ at zero and tends to $-\infty$ at infinity. A positive finite root exists. The first equation gives $y\ge0$ in each case. All three phase values are therefore nonnegative. Waiting is optimal for outsiders because an immediate quit pays zero, while volunteers are indifferent. In forward physical order these Bellman comparisons bound every behavioral deviation by iteration: at every phase at least one honest rival attempts with probability $x/(1+x)$. This same uniform geometric survival bound controls the transient term in the long-horizon averages for any live payoff. The periodic profile is an ordinary uniform equilibrium payoff witness.

**An asymmetric table.** Label the contestants of each pair $a,b$. If the two members of $p$ quit together, give $p+1$ the vector $(-K,0)$ and $p-1$ the vector $(2K,-1)$ in that order, where $K=10^9$. Set every remaining unspecified reward to zero and every live reward to $-1$. No exact terminal Nash equilibrium uses exactly two players with positive quitting probability on every reached live date, even when their identities and probabilities are allowed to depend on the date. The assertion leaves open the use of dates with a single volunteer, or dates with more than two. For this particular completion all six quitting immediately is an exact equilibrium, since each unilateral move then yields zero.

To prove the exclusion, at every reached live date the continuation payoff of any player is nonnegative: it can quit immediately for zero. An exact root-Nash test applies at any reached date by following the original profile until then. If two active actors lie in different groups, one receives $g$ from the other's solo. Replacing an own quit by waiting and quitting for zero on the following date gains strictly for that actor. If one of two partners quits certainly, its partner must also quit certainly, since waiting pays $-1$. Then the $b$ contestant of $p-1$ gets $-1$ and can gain by joining. Consequently every live date has two interior volunteers belonging to the same pair and every finite waiting history has positive probability.

The two volunteers' before-phase values are zero. Denote their after-phase values upon joint waiting by $x_t,y_t$. These are the odds of the *opposite* volunteer, since a unilateral wait must also give zero. A pair cannot volunteer on two successive dates, since its after-phase values must be positive. If $p-1$ volunteered right after $p$, the $b$ contestant of $p-1$ would receive zero upon joint waiting, zero at either solo of $p$, and $-1$ on the joint quit by $p$. Its before-phase value would be negative. Hence the forward order is forced to be $p,p+1,p+2,\ldots$.

Put $S_t=x_t+y_t$, $H_t=x_ty_t$, $W_t=K H_t$ and $D_t=(1+x_t)(1+y_t)$. At date $t$ the next pair has zero child values. Its before-phase values are therefore $(gS_t-W_t,gS_t)/D_t$, both nonnegative. The two intervening phases between consecutive appearances of the group active at $t$ give the exact recursions
$$
D_{t+1}x_t=(gS_{t+2}-W_{t+2})/D_{t+2}+2W_{t+1},\qquad
D_{t+1}y_t=gS_{t+2}/D_{t+2}-H_{t+1}.
$$
Since $K x_t y_t\le g(x_t+y_t)$, we have $\min(x_t,y_t)\le 2g/K$. The inequalities $S_t/D_t\le1$ and $H_t/D_t\le\min(x_t,y_t)$ give $x_t\le5g$, $y_t\le g$, $D_t\le9$, $H_t\le6/K$.

Suppose $S_t>1/5$ at any $t\ge4$. The second recursion gives $y_{t-2}\ge S_t/108-6/K>0.0018$, so $x_{t-2}\le1.5/K$. Both summands on the right of the first recursion are nonnegative. Applying it at $t-2$ gives $W_{t-1}\le7/K$ and $W_t\ge gS_t-121.5/K>0.149$. Applying it at $t-1$ gives $x_{t-1}\ge 2W_t/9>0.03$. Now $y_{t-3}\ge S_{t-1}/108-6/K>0.0002$, forcing $x_{t-3}\le1.5/K$. The first recursion at $t-3$ instead gives $W_{t-1}\ge gS_{t-1}-121.5/K>0.02$, a contradiction.

Thus $S_t\le1/5$ and $D_t\le1.21$ on this tail. Add the two recursions and sum over $4\le t\le T$. The left side is at most $1.21\sum S_t$. The right side is at least
$$
(2g/1.21)\sum_{t=4}^T S_{t+2}
 +(2K-1)\sum_{t=4}^T H_{t+1}-K\sum_{t=4}^T H_{t+2}.
$$
The last two terms together are at least $-K H_{T+2}$, uniformly bounded below. The shifted and unshifted sums of $S$ differ by a bounded amount. Since $2g/1.21>1.21$, the partial sums of $S$ are bounded. Hence $\sum_t S_t<\infty$. Honest perpetual survival has positive probability, because its value is $\prod_t D_t^{-1}$ and $\log D_t\le S_t$. A player can follow until a sufficiently late live date and then quit for zero. Its unconditional gain tends to the positive probability of perpetual survival, since the probability of a finite first quit beyond that date tends to zero and all receipts are bounded. This contradicts exact Nash equilibrium.

The proof excludes an exact two-active prescription at every surviving date. It gives no lower bound on the regret of all such prescriptions as their number of phases varies.
