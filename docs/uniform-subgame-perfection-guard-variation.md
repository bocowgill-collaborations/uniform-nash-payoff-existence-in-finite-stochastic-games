# Uniformly bounded variation under failure in binary quitting games

**Theorem.** Suppose the unrestricted target fails for a finite ordinary binary quitting game. Then the total variation of the successive payoff vectors along **every finite chain of exact backward Nash steps** in the payoff box has one common bound. It is independent of the starting timeout, the products selected and the number of steps.

Every infinite backward chain consequently converges. If its summed exit hazard is finite, its limiting vector supports unanimous Wait. Otherwise the limit is the solo prize of one player who strictly prefers the live flow and every rival singleton to its own solo prize. The sum of that player's rival hazards is finite. For any fixed $\beta>0$, only a bounded number of quotes in any chain can pay any such player at most $-\beta$ after normalization. In particular the [negative endpoints required at every block length](uniform-subgame-perfection-rival-floors.md#a-uniform-obstruction-at-every-block-length) would have to occur at dates depending on the chain.

The proof works by contraposition. Long movement away from the specified solo vectors, or long exposure to rival exits near one of them, forces a repeatable block. A finite list of products can be read in reverse order to implement the block with one small error at the join.

## Setup and constants

Normalize each player's own solo receipt to zero. Write $R(S)$ for the permanent prize vector in expectation at the nonempty quitting set $S$, and $c$ for the live flow. Take $B\ge1$ bounding absolute rewards, prizes and timeouts, and $n\ge2$ players. Put
$$
 D=\{d:c_d>0,\ R_d(\{j\})>0\text{ for all }j\ne d\},\quad
 b^i=R(\{i\}),\quad S_*=\{b^d:d\in D\}.
$$
If the target fails, there exists $0<e\le1$ for which no periodic calendar has terminal regret at most $e$ at every phase. Indeed periodic solutions at vanishing errors would give the target by the [physical comparison and subsequence argument](uniform-subgame-perfection-bounded-period.md#repetition-and-the-bound). Terminal evaluation pays $c$ on perpetual survival. The proof uses just this fixed failure at error $e$.

At step $t$ take a Nash product $p(t)$ for the one-stage game with timeout $w^{t-1}$ on unanimous Wait, and let $w^t$ be its expected vector. Start at an arbitrary $w^0\in[-B,B]^n$. Write
$$
 H_t=1-\prod_i(1-p_i(t)),\qquad q_{i,t}=1-\prod_{j\ne i}(1-p_j(t)).
$$
All vectors remain in the box. Use the sup norm. If $D\ne\varnothing$, put $m=\min_{d\in D,\,j\ne d}R_d(\{j\})>0$, so distinct members of $S_*$ have separation at least $m$. Choose any $0<\delta\le m/8$. When $D$ is empty take $\delta=1$. Fix
$$
 \tau=\frac{\min(e,\delta)}{100B},\qquad
 \lambda=\frac{e\tau}{100},\qquad
 P=\left\lceil\frac{2B}{\lambda}\right\rceil^n .
$$

## A close return forces one dominant player

Suppose $s<t$, $\|w^s-w^t\|\le\lambda$ and $\sum_{u=s+1}^t H_u\ge1$. Repeat products $t,t-1,\ldots,s+1$ in that chronological order. The quote before product $u$ is $w^u$ and its surviving timeout $w^{u-1}$. At each date any unilateral action has expected prize or surviving timeout at most the current quote in its coordinate. Compliance gives equality. Conditioning at each reached live record telescopes these tests through any finite number of dates. The one join per traversal costs at most $\lambda$ times the probability of reaching it alive.

Honest survival over a period is at most $\exp(-1)$, so from any phase the honest terminal vector is within $2\lambda$ of its quote. For every player $i$ with $\sum_{u=s+1}^t q_{i,u}\ge\tau$, any unilateral continuation survives one period with probability at most $\exp(-\tau)$, regardless of the initial phase. Thus the bounded final quote vanishes in the limit, and the deviation payoff is bounded by the starting quote plus $\lambda/(1-\exp(-\tau))\le2\lambda/\tau$. These bounds follow by summing a geometric series even if the first join is immediately after the starting date. If all players met this rival test, the regret at every phase would be at most $2\lambda+2\lambda/\tau<e$.

Hence some player $i$ has summed rival hazard below $\tau$. Its own summed hazard is at least $1-\tau$ since $H_u\le p_i(u)+q_{i,u}$. Delete all its rivals' attempts, retaining its own calendar. In a coupling the probability of any change to the exit before or at its first planned quit is at most
$$
 \frac{\tau}{1-\exp(-(1-\tau))}<2\tau
$$
from every phase. The solo calendar gives $b^i$, hence every phase quote satisfies
$$
                   \|w^u-b^i\|\le 2\lambda+4B\tau <\delta.            \tag{1}
$$

We verify that $i$ must belong to $D$. Pick any phase with $p_i=\alpha>0$. A rival $j$'s immediate Quit payoff against $i$ alone is $\alpha R_j(\{i,j\})$. Deleting the other hazards changes its original immediate payoff by at most $2B\tau$, and the Nash comparison bounded that original payoff by the phase quote. Thus
$$
       \alpha R_j(\{i,j\})\le b^i_j+2\lambda+6B\tau .
$$
Repeat just the stationary hazard $\alpha$ of $i$ alone. Every rival's planned quit date gives a mixture of that immediate payoff and $b^i_j$, including the option never to quit. Randomized continuations are mixtures of these plans on the unique live record. If $c_i\le0$, the owner cannot improve on zero. Otherwise, if $i\notin D$, some $j\ne i$ pays it $R_i(\{j\})\le0$. Give that $j$ a stationary hazard $\tau\alpha$. For honesty and every rival's deviation the extra hazard costs at most $2B\tau$ on each side by coupling up to $i$'s first attempt. A deviating $i$ receives at most zero if the added rival exits earlier, and the probability of a tie at its own planned quit date is at most $\tau\alpha$. Waiting forever leads to rival exit almost surely. Thus its regret is at most $3B\tau$, including the change of its honest payoff from zero. All these bounds are strictly below $e$, contradicting failure.

We have proved that every such block has a $d\in D$ satisfying (1) and $\sum_{u=s+1}^t q_{d,u}<\tau$.

## What can accumulate in one chain

Partition the box into $P$ cells of sup diameter at most $\lambda$. Classify each output $y=w^t$ as near $d$ if $\|y-b^d\|<\delta$ and as far if no such $d$ exists. Near labels are unique. Define a charge
$$
                    z_t=
 \begin{cases}
   q_{d,t} &\text{near }d,\\
   H_t &\text{far}.
 \end{cases}
$$
For each cell the sum of $H_t$ on its far dates is at most two. Otherwise the interval after the first such date up to and including the last has summed hazard at least one, contradicting (1) at its last date. Likewise, for each cell and each $d$ the sum of $q_{d,t}$ over dates near $d$ in that cell is at most two. Otherwise the same choice of interval gives summed hazard at least one. Its dominant player must be $d$ by (1) at the last date and separation. This contradicts the interval's rival sum of at least one. Hence
$$
                        \sum_t z_t\le 2P(1+|D|).                      \tag{2}
$$
In particular if $D$ is empty all hazard is bounded and $\sum_t\|w^t-w^{t-1}\|\le 4BP$.

For the negative-quote assertion take $\delta\le\beta$. All guard coordinates of every $b^d$ are nonnegative, so any current output paying some guard at most $-\beta$ is far. Immediate Quit gives that guard at least $-Bq_{g,t}$, hence $H_t\ge\beta/B$. There are at most $2BP/\beta$ such dates in the entire chain, plus possibly the initial timeout.

## Total variation and the limit

Suppose $D$ is nonempty. Let $r(x)=\operatorname{dist}(x,S_*)$, $A=2B/\delta$ and $C=2B(1+A)\max(1,6B/m)$. We claim at each step $x=w^{t-1}\to y=w^t$ that
$$
              \|y-x\|\le A\big(r(x)-r(y)\big)+Cz_t .                 \tag{3}
$$
Always $\|y-x\|\le 2BH_t$. Since $r$ is one-Lipschitz this proves (3) on far dates. On a date near $d$, if $r(x)>2\delta$, then $r(x)-r(y)>\delta$ and the first term alone suffices.

If $r(x)\le2\delta$ and a nearest vector is $b^j$ with $j\ne d$, then $x_d\ge m-2\delta\ge m/2$. If $p_d(t)>0$, the Nash inequality gives
$$
              Bq_{d,t}\ge Q_d\ge W_d\ge x_d-2Bq_{d,t},
$$
where $Q_d,W_d$ are the two pure action values. Thus $H_t\le(6B/m)q_{d,t}$. If $p_d(t)=0$ then $H_t=q_{d,t}$. In both cases use the same Lipschitz bound as on far dates.

In the remaining case $r(x)=\|x-b^d\|$. The singleton outcome for $d$ contributes zero after subtracting $b^d$, so
$$
 y-b^d=(1-H_t)(x-b^d)+v,\qquad \|v\|\le2Bq_{d,t}.
$$
Consequently $H_t r(x)\le r(x)-r(y)+2Bq_{d,t}$ and $\|y-x\|\le H_t r(x)+2Bq_{d,t}$. Since $r(x)-r(y)\ge-2Bq_{d,t}$ and $A\ge1$, these give (3).

Summing (3) and applying (2) bounds the total variation by $2BA+2CP(1+|D|)$. Every infinite chain converges, say to $w^\infty$. When $\sum_t H_t<\infty$ the products tend to unanimous Wait, which is Nash at $w^\infty$ by continuity, so $w^\infty\ge0$. Otherwise choose arbitrarily small fixed $\delta$ in (2). If $w^\infty\notin S_*$ every sufficiently late date would be far for some such $\delta$. Hence $w^\infty=b^d$ for some $d\in D$ and (2) gives $\sum_t q_{d,t}<\infty$. $\square$
## One limiting obstruction with a stationary tail price

Under the same failure assumption there is a guard $g$, a constant $\beta>0$, and an infinite sequence of **chronologically** ordered products $p_0,p_1,\ldots$ with bounded labels $u_0,u_1,\ldots$ such that

* $u_{0,g}\le-\beta$,
* $p_j$ is Nash with survival timeout $u_{j+1}$ and has expected output $u_j$ for each $j$,
* $\sum_j\|u_j-u_{j+1}\|<\infty$, and $u_j\to z$ for a vector $z$ supporting an exact one-stage self-loop.

Indeed select the [negative-endpoint blocks](uniform-subgame-perfection-rival-floors.md#a-uniform-obstruction-at-every-block-length) using $G=D$ and all exact roots. Take lengths tending to infinity, pass to a common offended guard, and read each block from its last backward step toward its first. Compactness and a diagonal subsequence give the stated one-stage comparisons by continuity. Every finite portion satisfies the same variation bound when read in the backward direction. Letting its length increase proves convergence. Any cluster product is Nash at $z$ with output $z$ by the one-stage equalities and inequalities.

As before, if the total hazard is finite, $z$ is nonnegative and unanimous Wait supplies the loop. If it is infinite, (2) on all initial portions gives $z=b^d$ and summable rival hazards for some $d\in D$. In either case all guard coordinates of $z$ are nonnegative. Every core lower bound $m_i$ used for the initial boxes in that block test also holds at $z$, by preservation along each exact block. Thus the sequence can be approximated by finite departures from a single stationary input. Start at $z$, make any number of self-loops, pay one join discrepancy $\|u_j-z\|$, and follow the exact steps from $u_j$ down to $u_0$. That discrepancy tends to zero. The claim concerns the quoted terminal comparisons. Identifying $z$ with the physical payoff of staying live would require a separate argument.
