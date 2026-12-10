# Stationary strategies in Simon’s four-player partner game

The [periodic equilibrium proof](simon-periodic-proof.md) settles this example. The analysis below records the restrictions that led to its construction.

The players are indexed modulo four. A player who waits gets $H$ if her opposite partner quits and zero otherwise. A player who quits gets $-1$ if her successor quits, $H-1$ if her successor waits and her predecessor or partner quits, and one if she quits alone. Infinite nonabsorption pays zero. Simon takes $H=100$. [Simon, *A Topological Approach to Quitting Games*, pp. 2–3](https://doi.org/10.1287/moor.1110.0524)

**Proposition.** For every fixed $H>3$, the infimum of Nash regret over all stationary profiles is strictly positive. At $H=3$ symmetric stationary profiles with hazards tending to zero have regret tending to zero. For $0\le H<3$ there is an exactly optimal symmetric stationary profile against unilateral deviations. Payoffs here are expected terminal rewards.

## Interior stationary equilibria

Write $p_i$ for player $i$'s stationary quit probability, $t_i=1-p_i$, and $k_i=\prod_{j\ne i}t_j$. If no player quits with certainty and every player quits with positive probability, an equilibrium makes player $i$ indifferent between quitting immediately and waiting forever. The latter strategy earns $H(1-t_{i+2})/(1-k_i)$. Immediate quitting earns $Ht_{i+1}-1-(H-2)k_i$. Thus

$$
t_{i+2}=F(t_{i+1},k_i),\qquad
F(x,k)=1-(1-k)(x-1/H-(1-2/H)k).
$$

We show all four $t_i$ are equal for $H\ge3$. Put

$$
A=(t_1+t_3)/2,\ B=(t_2+t_4)/2,\ P=t_2t_4,\ Q=t_1t_3,
\quad x=t_1-t_3,\ y=t_2-t_4.
$$

Subtract the equations for opposite players. Expanding $F$ gives

$$
(1-b_1)x=a_1y,\qquad (1-b_2)y=-a_2x,
$$

where $a_1=1-PA,\ a_2=1-QB$,

$$
b_1=P[B+1-3/H-2(1-2/H)PA],\qquad
b_2=Q[A+1-3/H-2(1-2/H)QB].
$$

Both $a_j$ are positive. Since $t_{i+2}\le1$, the equation for $F$ implies $t_{i+1}\ge1/H+(1-2/H)k_i$. Averaging the two relevant equations gives $B\ge1/H+(1-2/H)PA$, and hence $b_1\ge0$. The same argument gives $b_2\ge0$.

If $b_1\ge1$, then $P>1/2$ since its bracket is strictly less than two. Also $PA<3/4$, since otherwise its bracket is at most $2-3/H-(3/2)(1-2/H)=1/2$. It follows that $b_1\le P(1+B-2PA)$. Since $Q\le A$ and $B\le1$,

$$
1+a_1a_2-b_1\ge(1-P)[2-(1+2P)A]+PA^2>0.
$$

For $A\le2/3$ the bracket is nonnegative. For $A>2/3$ the first term is at least $(1-P)(1-2P)\ge-1/8$, and the last term exceeds $2/9$. Interchanging the two pairs proves $1+a_1a_2-b_2>0$ when $b_2\ge1$. The determinant $(1-b_1)(1-b_2)+a_1a_2$ is therefore positive. Indeed, if just $b_1$ exceeds one, then $0\le1-b_2\le1$, and the determinant is at least $1-b_1+a_1a_2$. The other mixed case is symmetric. Thus $x=y=0$.

Put $t_1=t_3=a$, $t_2=t_4=b$. The two remaining equations are $a=F(b,ab^2)$ and $b=F(a,a^2b)$. Set $\bar k=(ab^2+a^2b)/2$ and $d=(a+b)/2+1-3/H-2(1-2/H)\bar k$. As above, averaging $b\ge1/H+(1-2/H)ab^2$ and $a\ge1/H+(1-2/H)a^2b$ gives $d\ge0$. Subtraction now gives $(\bar k+dab)(a-b)=0$. Hence $a=b$.

At a symmetric profile with common wait probability $t\in(0,1)$, immediate quitting and perpetual waiting pay

$$
Q_H(t)=2t^3-1+H(t-t^3),\qquad W_H(t)=H/(1+t+t^2).
$$

At $H=3$, $(Q_3-W_3)(1+t+t^2)=(t-1)(4+2t-2t^3-t^4)<0$. Also $W_H-Q_H$ is strictly increasing in $H$, since $t(1+t)(1-t^3)\le 2t(1-t^3)\le(3/2)4^{-1/3}<1$. Thus every interior candidate fails for $H\ge3$. For $0\le H<3$, $Q_H-W_H$ is positive at $t=1$ and negative at $t=0$, giving an interior crossing. For stationary opponents with positive quit probability the expected payoff from any deterministic quitting date lies between $Q_H$ and $W_H$, by the geometric survival formula. A randomized date averages these values. This proves exact optimality at the crossing and vanishing regret as $t\uparrow1$ when $H=3$.

## Boundary profiles and sequences

Suppose now $H>3$. Any equilibrium with a certain quitter $j$ would force her opposite partner to wait for $H$, and her predecessor to wait to avoid $-1$. Player $j+1$ must then quit for $H-1$ rather than wait for zero. But now $j$ receives $-1$ and can wait for a nonnegative reward.

With a single positive hazard, the quitter’s successor gets zero and can quit immediately for at least one. For two adjacent positive hazards $i,i+1$, player $i+1$ earns zero from waiting forever and at least one from quitting immediately, so cannot mix. For two opposite hazards, waiting forever earns $H$, strictly more than quitting. For three positive hazards rotate so that $p_4=0$. Player two's perpetual waiting earns zero, so indifference requires

$$
p_3=\frac{1+(H-2)p_1}{2+(H-2)p_1}>1/2.
$$

Player one's perpetual waiting pays at least $Hp_3>1+(H-2)p_3$, the latter being an upper bound on her immediate quitting payoff.

Finally suppose a sequence of stationary profiles has regret tending to zero and extract convergent hazards. If two or more limiting hazards are positive, every player faces uniformly positive rival absorption. Honest, immediate-quit and perpetual-wait payoffs then converge continuously. Since stationary rivals make a deterministic quit date a convex combination of the immediate-quit and perpetual-wait payoffs, these inequalities give an exact stationary equilibrium in the limit, excluded above. If only $j$ has positive limiting hazard, the honest payoff of $j+1$ tends to zero whereas her immediate quit pays at least one in the limit.

It remains to consider hazards tending to zero. Identically zero profiles have regret one. Pass to positive total hazard and extract $y_i=\lim p_i/\sum_jp_j$. Since multiple quits have probability of smaller order, the limiting honest payoff is $v_i=y_i+Hy_{i+2}$, and immediate quitting implies $v_i\ge1$. A singleton support for $y$ violates this inequality at a neighbor, so $y_i<1$ for all players. Waiting forever implies $v_i\ge Hy_{i+2}/(1-y_i)$. Substitution gives $y_i(1-v_i)\ge0$. Consequently every positive share satisfies $y_i+Hy_{i+2}=1$. Its opposite share must also be positive, since otherwise $y_i=1$. Both shares on each supported opposite pair must therefore equal $1/(H+1)$. One or two such pairs cannot sum to one when $H>3$. This excludes the last possible limit and proves the proposition.

The argument concerns stationary hazards. With several positive hazards the same terminal calculations are limits of Cesàro payoffs for the fixed profile and fixed deviations used in the exclusion.
