# A finite backward-induction trap and its exact equilibrium

This is a failed counterexample to the original assertion. Its resolution illustrates why finding a global equilibrium requires considering promises that the terminal finite-horizon recursion never visits.

## Complete table

Use four players in the cycle $1,2,3,4$. Partners are $1,2$ and $3,4$. All live rewards are $-1$. A sole quitter gets zero. A continuing player facing one quitter gets 4 when they are partners and $-1$ otherwise. A continuing player facing at least two quitters gets $K=3600$. Against a nonempty set $T$ of rival quitters the player's payoff from *joining* equals that player's nonquitting payoff against $T$ plus $\sum_{j\in T}d_{ij}$, where $d_{ij}=10$ if $i$ is the cyclic successor of $j$, and $d_{ij}=-30$ for every other rival. All payoffs apply from the quitting stage forever.

In the one-shot game with continuation $v$ and independent stopping probabilities $p$, the gain from quitting instead of continuing is exactly
$$
 \Delta_i=-v_i\Pi_{-i}+\sum_{j\ne i}d_{ij}p_j,\qquad
 \Pi_{-i}=\prod_{j\ne i}(1-p_j).
$$
The bonus cancels since its trigger depends only on the other players. It can still change equilibrium continuation payoffs. For all $v_i\ge1$, using $d_{ij}+d_{ji}\le-20$ and $\Pi_{-i}\ge1-\sum_{j\ne i}p_j$ gives
$$
 \sum_i p_i\Delta_i\le-\sum_i p_i-18\sum_{i<j}p_ip_j.
$$
At Nash every $p_i\Delta_i\ge0$. Thus unanimous continuation is the unique equilibrium throughout this region.

## The last stage of the terminal game

At $v=(-1,-1,-1,-1)$ the unique equilibrium has equal stopping probabilities $h$, where $(1-h)^3=50h$ and $1/60<h<1/50$. Here is a direct verification of uniqueness. All-continue is unstable. If $p_i=1$, let $\ell$ be its successor. Either $p_\ell=1$ or $\Delta_\ell\le0$ forces $\sum_{j\ne i,\ell}p_j\ge1/3$. Hence $\sum_{i<j}p_ip_j\ge1/3$. For at least one certain stopper, $\sum_i p_i\Pi_{-i}\le1$, contradicting $0\le\sum p_i\Delta_i\le1-20/3$. A singleton mix cannot be indifferent. If only two consecutive players mix, the successor's gain against the first is $1-p+10p>0$. If the opposite pair mixes, indifference gives $p=1/31$ for both; an inactive successor then has gain $(30/31)^2-20/31>0$.

For three positive coordinates rotate to support $1,2,3$. Their probabilities are strictly below one. The first row gives $p_2+p_3\le1/30$. The third row gives $31p_1=1+p_2(9+p_1)$, so $p_1\ge1/31$. The second row gives $(31-p_1)p_3=1+9p_1$, whence $p_3\ge40/961>1/30$, a contradiction. For interior equilibria let $D=(d_{ij})$ with diagonal zero. Its circulant Fourier eigenvalues have absolute values $50,50,10,50$, so $\|D u\|_2\ge10\|u\|_2$. The map $p\mapsto(\Pi_{-i})_i$ is 3-Lipschitz on the cube, since each row and column of its Jacobian has absolute sum at most 3. Hence $Dp=-\Pi$ has at most one solution. The equal-$h$ profile is one by direct substitution. Its payoff to each player equals its continuing payoff whose base is at least $-1$, plus the expected bonus $3600h^2(3-2h)>2$. Every coordinate exceeds 1.

Consider the truncated **terminal** game, with dates $1,\ldots,L,\infty$, where all waiting gives $c=(-1,-1,-1,-1)$. At the last date the unique equilibrium just found puts the continuation payoffs in the positive region. At each earlier date the unique one-stage equilibrium is all-continue and returns exactly the same payoff. Thus every subgame-perfect backward solution of this truncation waits to the last date at every $L$. In the original game, a finite extra date $L+1$ compared to never yields exactly $(1-h)^3$ to any player in gain, since all three rivals wait with that probability and one's sole payoff is 0 instead of $-1$. Never was in support at the last date, so this is also the gain over the prescribed payoff. This is a terminal truncation result. It is not a claim that a finite $L$-stage average-reward game has the same backward recursion.

## Unrestricted positive solution to the test game

**Equilibrium.** Players 1 and 3 each quit independently with probability $1/31$ at every live stage. Players 2 and 4 always continue. The live limiting vector is
$$
        (-1,\ 3690/61,\ -1,\ 3690/61).
$$
Players 1 and 3 are nonpartners with reciprocal joining adjustments $-30$. Either one continuing indefinitely gets $-1$ when the other quits. If it quits now its payoff averages $0\cdot30/31-31/31=-1$. Both actions therefore satisfy the one-stage equality at value $-1$. For an inactive player, conditional absorption weights for the two solo events and the double event are $30:30:1$. The value of continuing is $(30\cdot4-30+3600)/61$. The gain from quitting is $-20/31-(30/31)^2(3690/61)<0$. Thus the bounded pre-action value process stopped at absorption is a supermartingale against every unilateral deviation and a martingale on the profile. Every such deviation leaves at least one independent opponent with hazard $1/31$, hence absorption occurs almost surely with expected waiting time at most 31. Dominated convergence or optional sampling yields the terminal best-response bound. For each player and deviation the discrepancy between terminal and expected $N$-stage average is at most $31R/N$, with $R$ the full payoff range. This supplies both FC bounds with a common threshold. Other initial states are singleton-action absorbing states.

The same mechanism works whenever a pair $i,j$ have $r_i(\{i,j\})<r_i(\{j\})<s_i$ in both directions and all other players prefer staying out. Let $p_j=(s_i-r_i(\{j\}))/(s_i-r_i(\{i,j\}))$, and use the symmetric formula for $p_i$. Each active player is indifferent between waiting for the other to quit and quitting now. Large rewards to nonparticipants at ties can make the spectator inequalities easier. They do not raise the payoffs that the two active participants can guarantee.

## The repaired table is also positive

Keep partners fixed, but order the bonus cycle as $1,3,2,4$. Every nonpartner pair now has one positive joining direction, removing the explicit two-player stationary solution. The same last-stage trap calculation applies, since the strategic advantage matrix is just relabeled at $v=c$.

Nevertheless this entire construction, including the repaired table, is an **escape game** in the sense of Robert Simon. Normality holds: if all other players continue, player $i$'s best payoff is $s_i=0$, so the infimum over opponents of its best-response payoff is at most zero. Add 1 to all payoffs to place the live reward at the author's zero if desired. For every $v_i>s_i=0$, at any nonzero product $p$ one has
$$
\sum_i p_i\Delta_i=-\sum_i v_i p_i\Pi_{-i}
   +\sum_{i<j}(d_{ij}+d_{ji})p_ip_j <0.
$$
If just one stopper is active the first term is strictly negative; with at least two the second is strictly negative. Thus all-continue is unique above the solo vector, for *every* continuation there. Take $Q=[-B,B]^4$ with $B$ strictly exceeding the absolute rewards. A one-stage payoff with continuation in $Q$ remains in $Q$ by convexity. Each point in $Q$ on the boundary $\{v_i\ge0,\ \min v_i=0\}$ connects inside $Q$ to $B\mathbf1$. Above the boundary, the only equilibrium payoff equals the continuation itself. These are all the escape hypotheses. Simon's theorem gives arbitrarily small ordinary terminal Nash regret, and [the terminal transfer](finite-certificates.md) gives precisely a uniform FC witness vector by compactness. No explicit profile for the repaired table is obtained from this application. [Simon (2007), journal article](https://doi.org/10.1016/j.aam.2006.07.002) · [Primary manuscript, §5.1 and Theorem 4](https://citeseerx.ist.psu.edu/document?doi=91fdeb84e4c9a0b447e635c38560439ddc0555ec&repid=rep1&type=pdf)

More generally, given positive weights $b_i$, consider the sum of the *joining* gains $\sum_{i\in S}b_i[r_i(S)-r_i(S\setminus\{i\})]$ of each $|S|\ge2$. If these are all nonpositive and the players are normal, the game has a uniform Nash payoff. To prove this, take $r(\varnothing)=v>s$, for which the corresponding singleton sums are strictly negative. The expectation of the realized coalition sum at product $p$ equals $\sum_i b_i p_i\Delta_i$, nonnegative at Nash. A nontrivial equilibrium would therefore have to have probability zero of a singleton stop. This implies at least two certain stoppers: otherwise a positive-probability singleton is obtained by letting every other uncertain player continue. With at least two certain stoppers no one can avert first-stage absorption by deviating, so the same profile yields a bona fide immediate equilibrium in the original game. In the remaining case all-continue is unique whenever $v>s$, so Simon applies as above. This test is distinct from comparing a quitter's payoff to its *solo* reward.

## Why the repaired table requires nonstationarity

Assume first a stationary terminal Nash equilibrium. If any player quits with certainty, every player except that player and its successor faces rivals with total joining gain at most $10-30<0$ and must continue. The successor then strictly prefers quitting, which in turn makes the original stopper strictly prefer continuing. Unanimous continuation fails because the flow is $-1$. With exactly one active player, that player's nonpartner successor obtains $-1$ by waiting and can earn at least zero by quitting immediately. With two partner mixers, waiting yields 4 whereas quitting earns at most 0. With two nonpartner mixers, the member who gains 10 from joining can earn positive payoff by quitting, while indefinite waiting pays $-1$.

If all four mix, choose $j$ of maximal stopping probability and take its partner $k$. If $k$ waits forever, eventual absorption is certain. The three singleton probabilities per stage, after dividing by the positive probability of no rival stopping, are proportional to the odds $p_i/(1-p_i)$. Hence the contributions $4$ from $j$ and $-1$ from its two other rivals sum to a strictly positive quantity. Rival ties contribute positively. Yet indifference at $k$ requires $v_k\Pi_{-k}=\sum_i d_{ki}p_i\le -20p_j<0$, a contradiction.

Finally three active players form a directed chain $A\to B\to C$, with $A,C$ partners. Write their odds $a,b,c>0$. The value to $A$ of waiting for an opponent is $(-b+4c+Kbc)/(b+c+bc)$. Its indifference equation makes this equal to $-30b-30c-60bc<0$, so $c<1/K$. Player $B$'s waiting payoff must likewise satisfy
$$
       (-a-c+Kac)/(a+c+ac)=10a-30c-20ac .
$$
The left side is strictly less than $-c/(a+c+ac)$. Thus $a<3c/(1-2c)<4c$. Consequently the left side is less than $-1/6$ whereas the right side exceeds $-30c>-1/120$, a contradiction.

This also excludes arbitrarily accurate stationary approximate equilibria. If a sequence of stationary profiles with regret tending to zero has a limit with at least two active players, the on-path payoff, immediate-quit payoff and wait-forever payoff are all continuous there. Against stationary opponents with positive hazard the best response is the better of immediate quitting and waiting for absorption, by summing the geometric tail (or the one-state Bellman equation). The limit would therefore be a stationary equilibrium. A single positive limiting hazard gives the nonpartner successor limiting compliant payoff $-1$ and strictly profitable immediate quitting instead. For a sequence of hazards all tending to zero, exclude the always-continue profile and let $y$ be any limit of their normalization by the sum of hazards. Eventual absorption is certain, ties have vanishing probability conditional on absorption, and the limiting payoff is $v_i=5y_{\mathrm{partner}(i)}+y_i-1$. Immediate quitting guarantees $v_i\ge0$ in the limit. If some $y_j=0$, its partner must have unit mass, leaving players in the other pair with payoff $-1$. Thus $0<y_i<1$ for all $i$. Waiting for others to stop then has limiting payoff $v_i/(1-y_i)$, so vanishing regret forces every $v_i=0$. This contradicts $\sum v_i=2$.

This repaired table has a strictly positive regret infimum among stationary profiles but zero unrestricted regret infimum by the escape theorem. Further variants imposing negative weighted join gains throughout the positive orthant repeat this failure. The whole route is retired as a route to a counterexample.
