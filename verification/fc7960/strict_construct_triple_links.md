# Two restrictions on triple returns in the positive-receipt benchmark

Use the five-player positive fifth-only receipt game at $b=1/100000$ and $M=K=3600$. Label the core cyclically $D,A,B,C$, with opposite players partners. Write $U_i$ for a phase's honest terminal quote and $U_i^+$ for the next quote. The exact local comparisons apply to exact periodic equilibria and to shifted forward limits of independent periodic products with all-phase terminal regret tending to zero. In both cases the core quotes are bounded below by $-1$ and their aggregate is positive. Every player's hazard is less than one. [Game and quote bounds](../../docs/uniform-subgame-perfection-positive-reset.md) · [Forward limits and signed quotes](../../docs/uniform-subgame-perfection-triple-transitions.md)

At a triple $D,A,B$ let $d,a,c$ be the respective core hazards, $f$ the fifth hazard, and $P_i$ the probability that all core rivals of $i$ Wait. Set $k=3597$ and $\ell=3602$. The active quotes are
$$
Q_D=-31a-26c+kac,\qquad Q_A=9d-31c+\ell dc,\qquad Q_B=9a-26d+kad.
$$
The next quotes of these players satisfy
$$
P_D(fb+(1-f)U_D^+)=-30(a+c),\qquad
P_A(fb+(1-f)U_A^+)=10d-30c,\qquad
P_B(fb+(1-f)U_B^+)=10a-30d.
$$
All three hazards are at most $1/21$. Indeed a largest hazard $p$ has an active rival other than its successor, whose joining adjustment is at most $-20p$ and whose rival survival is at most $1-p$. Its effective next quote is at least $-1$, so $20p\le 1-p$. [Local equations](../../docs/uniform-subgame-perfection-negative-pairs.md#local-equations)

## Consecutive triples with different supports

Suppose a triple is followed immediately by a triple whose first actor is one place forward or backward in the cyclic order. At the receiving triple, let $H$ be the probability of at least one core exit and $X$ the probability of a core collision. The two respective necessary bounds are
$$
\frac{X}{H}>\frac{17}{7187}\quad\text{and}\quad\frac{X}{H}>\frac{11}{3591}.
$$
The first actor cannot move two places, at any collision share.

Suppose the receiving share is at most $\theta/(3602-\theta)$. Every pair of receiving hazards $u,v$ then has conditional collision share $uv/(u+v-uv)\le \theta/(3602-\theta)$. To see the monotonicity under adding another independent quitter, consider initial union and collision probabilities $h,w$. Then $w\le h^2$ because the probability of exactly one exit is $(1-h)$ times the sum of the odds, which is at least $(1-h)h$. Adding a hazard $p$ changes the collision share to $[p h+(1-p)w]/[p+(1-p)h]$, whose derivative has the sign of $h^2-w$. Thus $\ell uv\le \theta(u+v)$. For the receiving triple with hazards $x,y,z$ in directed order, its active quotes satisfy
$$
Q_{\mathrm{first}}\le -(31-\theta)y-(26-\theta)z,\qquad
Q_{\mathrm{middle}}\le(9+\theta)x-(31-\theta)z,\qquad
Q_{\mathrm{last}}\le(9+\theta)y-(26-\theta)x.
\tag{1}
$$

Rotate the sending triple to $D,A,B$. Write $r=1-f$, $\Lambda=-U_D^+>0$ and $g=(21/20)^2$. The sending indifferences imply $a/r\le \Lambda/30$ and $U_B^+\le g\Lambda/3$. If the receiving triple is $A,B,C$, suppose $\theta=17/2$. Put $N=-U_A^+>0$, so $(31-\theta)y\le N$ by (1). The aggregate receiving quote is at most
$$
-N-\Lambda+(2\theta-17)x-(31-\theta)z+(9+\theta)y<0,
$$
using $9+\theta<31-\theta$. If the receiver is $C,D,A$, suppose $\theta=11$. Its middle quote is $-\Lambda$ and its spectator quote is at most $g\Lambda/3$. Its aggregate is at most
$$
(2\theta-22)y-(26-\theta)(x+z)-(1-g/3)\Lambda<0.
$$

If the receiver is $B,C,D$, its last actor has quote $-\Lambda<0$. However, at any triple the lead has a strictly negative next quote. The absence of opposite negative quotes makes the last actor's next quote nonnegative. The last actor's indifference therefore gives $10y-30x\ge0$ for receiving hazards $x,y,z$. Its current quote is $9y-26x+kxy\ge y/3>0$, a contradiction. The collision-share bounds concern the receiving phase. The fifth player's constraint bounds a survival-weighted share over an entire suffix, which permits individual phases above these thresholds. $\square$

## One triple followed by adjacent pairs and a rotation

Consider a repeated sequence of blocks. A block starts with a triple $D,A,B$, followed by $n\ge1$ pairs $A\to B$. Rotate all core labels one place forward in each successive block, retaining the same probabilities. The fifth Waits at the triple and all pairs except the last, where it has positive hazard. Such a calendar is impossible in an exact periodic terminal equilibrium.

Write $x_t,y_t$ for the pair hazards of $A,B$. At the first pair, $U_A=-31y_1$ and $U_B=9x_1$. The triple indifferences give $d<3c$ and $a>3d$. In particular $Q_B>0$. The next $D$ quote is
$$
J_D=-\frac{30(a+c)}{(1-a)(1-c)}.
$$
Between pair dates the fifth Waits and the $B$ indifference gives $x_{t+1}=10x_t/[9(1-x_t)]$. Hence $\sum_{t=1}^n x_t\le10 x_n$.

Write $F$ for the fifth quote at the first pair. It is nonnegative by the fifth comparison at preceding phases. The preceding block's positive fifth hazard forces a zero fifth quote at the triple. Let $H,X$ be the triple core exit and collision probabilities and $C_T=1-H$. The fifth recursion is
$$
0=H-(K+1)X+C_T F.
$$
In particular $H\ge1/(K+1)$ by $X\le H^2$ and $H>0$. Since $H\le a+c+d\le(4/3)(a+c)$, it follows that $|J_D|\ge(45/2)/(K+1)>b$.

At every phase where a core player $i$ is inactive, the exact recursion for $U_i+U_5$ has nonnegative raw receipt. It is $5$ times the probability of an exit by its sole core partner, plus the nonnegative fifth-only contribution. The survival coefficient is the same for both players. Physical $C$ is inactive throughout this block, and its next block quote becomes the original $Q_B>0$ under rotation. Its initial quote $V_C$ is therefore positive because its initial fifth quote is zero and its survival through the block is positive. Physical $D$ is inactive at the pairs. Its unconditional pair receipt is $4y_t-x_t+kx_ty_t\ge -x_t$, and its quote at the next triple becomes $V_C>0$. Consequently $|J_D|\le\sum_{t=1}^n x_t\le10x_n$.

Let $r$ be one minus the final fifth hazard. The last pair's successor $B$ becomes the middle actor in the rotated triple, so its indifference gives $10x_n/(1-x_n)=(1-r)b+r Q_A$. Since $|J_D|>b$ and $r>0$, this implies $Q_A\ge |J_D|$. The initial triple cannot meet that bound. Indeed $a>3d$, $a\le1/21$, and $|J_D|\ge30(a+c)$ give
$$
Q_A-|J_D|\le \ell dc-81d-61c<0,
$$
using $d<1/63$ and $\ell/63<61$. $\square$

The second argument uses the placement of the fifth hazard and the rotation of a block with just one triple. Inserting further triples in a block changes both the intermediate inactive quotes and the link between the negative predecessor and the final pair. The first restriction applies to any consecutive triple support change, including those in such enlarged calendars.
