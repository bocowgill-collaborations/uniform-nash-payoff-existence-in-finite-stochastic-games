# The spectator's quote at a triple is positive

Consider the [positive fifth-only receipt game](uniform-subgame-perfection-positive-reset.md) at $b=1/100000$ and $M=3600$. Three positive core hazards form a triple. Its spectator is the fourth core player.

**Theorem.** In an exact forward limit of periodic calendars whose all-phase terminal regret tends to zero, the spectator has a strictly positive quote at every triple. The conclusion allows either sign of the fifth player's expected receipt from core exits. For every $\theta>0$ there are $c_\theta,\varepsilon_\theta>0$, independent of the period, such that any calendar of all-phase terminal regret at most $\varepsilon_\theta$ has the following property. At a phase with third largest core hazard at least $\theta$, the player with the smallest core hazard has a quote at least $c_\theta$.

## Local comparisons

Write $L,J,R$ for the triple actors in cyclic order and $W$ for the spectator. Their hazards are $x,y,z$ and zero. Put $k=3597$, $\ell=3602$, and $\kappa=1/3601$. Let $C$ be core survival, $H=1-C$, $X$ the core collision probability, and $Z=H-3601X$. The immediate Quit values of the actors are
$$
Q_L=-31y-26z+kyz,\qquad
Q_J=9x-31z+\ell xz,\qquad
Q_R=9y-26x+kxy .
$$
These are their exact current quotes. Their respective joining adjustments are $-30(y+z)$, $10x-30z$, and $10y-30x$. An active actor's adjustment is its core rival survival times the effective next quote $fb+(1-f)U_i^+$, where $f$ is the fifth hazard. Here $U_i^+$ always denotes the next quote. For the spectator the raw waiting receipt on core exits is
$$
B_W=5y(1-x)(1-z)-Z .
$$
The core quotes are at least $-1$, their aggregate is at least $4b$, and the largest hazard at a triple is at most $1/21$. No opposite pair of core players has two negative quotes. In particular all active pairs are adjacent. [Local equations](uniform-subgame-perfection-negative-pairs.md#local-equations) · [Opposite negative quotes and triple bounds](uniform-subgame-perfection-triple-transitions.md#opposite-negative-quotes-cannot-persist-in-the-limit)

The fifth quote $F=U_5$ lies in $[0,1]$, and its exact comparison gives $fF^+=0$. Its recursion is thus $F=Z+CF^+$. Equivalently $K=(1-F)/3601\in[0,\kappa]$ satisfies $K=X+CK^+$. In particular at consecutive dates,
$$
X+CX^+\le\kappa ,
$$
where $X^+$ is the second date's collision probability. [Fifth comparison and collision bound](uniform-subgame-perfection-positive-reset.md#the-collision-bound-for-growing-periods)

If $Z\ge0$, every two hazards $u,v$ in the triple satisfy $\ell uv\le u+v$. Indeed the full conditional collision share $X/H$ is at most $\kappa$ and is no smaller than the share $uv/(u+v-uv)$ from those two hazards alone. To check monotonicity when a hazard $p$ is added, let $h,w$ be the exit and collision probabilities before adding it. Independence gives $w\le h^2$ because the exactly-one probability is $(1-h)$ times the sum of the hazards' odds, at least $(1-h)h$. The derivative of $[ph+(1-p)w]/[p+(1-p)h]$ has the sign of $h^2-w$. Applying the pair bounds in the Quit formulas yields
$$
Q_L+Q_J+Q_R\le -15x-20y-55z .
$$
Thus the aggregate lower bound implies $U_W>0$ whenever $Z\ge0$.

## A nonpositive spectator requires a large collision

Suppose $U_W\le0$. The preceding comparison makes $Z<0$. Since $F\ge0$, the fifth recursion implies $F^+>0$ and $f=0$. The raw receipt $B_W>0$ implies $U_W^+=(U_W-B_W)/C<0$, including when $U_W=0$. The first actor $L$ has $U_L^+<0$ by its mixing comparison. The absence of opposite negatives gives $U_J^+,U_R^+\ge0$, so
$$
y\ge3x,\qquad x\ge3z .
$$
The aggregate bound and $U_W\le0$ give $Q_L+Q_J+Q_R>0$. Expanding this sum and using $k<\ell$ yields
$$
\ell\bigl[y(x+z)+xz\bigr]\ge17x+22y+57z .
$$

Write $u=y/x\ge3$, $v=z/x\in(0,1/3]$, $T=u(1+v)+v$, and $A=22u+17+57v$. The preceding inequality reads $x\ge A/(\ell T)$. The following bounds hold:
$$
A\ge\tfrac{33}{2}T,\qquad uA\ge70T,\qquad (u+v)A\ge78T .
$$
For the first, the coefficient $22-\tfrac{33}{2}(1+v)$ of $u$ in the difference is nonnegative and the remaining terms are positive. The second difference is $22u^2-53u-13uv-70v$, which increases in $u$ and is at least $39-109v>0$ at $u=3$. The third is $22u^2-61u+uv-61v+57v^2$, which increases in $u$ and is at least $15-58v+57v^2\ge2$ at $u=3$. Consequently
$$
x\ge\frac{33}{2\ell},\qquad y\ge\frac{70}{\ell},\qquad y+z\ge\frac{78}{\ell}.
$$

Because $x\le y/3\le1/63$ and $uv/T\le1/4$, the actual collision probability satisfies
$$
X=x^2(T-2uvx)\ge\frac{125}{126}\frac{A^2}{\ell^2T}.
$$
For fixed $v$ the ratio $A^2/T$ increases in $u\ge3$. Its derivative has the sign of
$(1+v)(22u-17-57v)+44v>0$.
At $u=3$ its derivative in $v$ has the sign of $10+228v>0$. The infimum is therefore $A^2/T=6889/3$ at $u=3,v=0$. It follows that
$$
X\ge\frac{125}{126}\frac{6889}{3\ell^2}>\frac{7}{40000}.
\tag{1}
$$

Let $n_L=-U_L^+$ and $n_W=-U_W^+$. The first-actor comparison gives
$$
n_L=\frac{30(y+z)}{(1-y)(1-z)}>\frac{16}{25},\qquad y+z\le\frac1{30},
$$
where the upper bound on $y+z$ uses $n_L\le1$. Also
$$
n_W\ge B_W\ge3601X+3y>\frac{17}{25}.
\tag{2}
$$
Here $H\le x+y+z\le(13/9)y$, so $5(1-x)(1-z)y-H\ge[5(20/21)^2-13/9]y>3y$. The last bound in (2) follows from (1) and $y\ge70/\ell$.

We will also use a comparison between the negative magnitudes. Expanding $3601X$ gives
$$
3601X=ky(x+z)+\ell xz+4y(x+z)-xz-7202xyz.
$$
Since $xy\le X\le\kappa$ and $x\le1/21$, the last two subtractions are at most $3z$. Using the active sum bound and (2), obtain
$$
n_W\ge17x+25y+54z>27(y+z)>\frac{26}{31}n_L .
\tag{3}
$$
The middle strict inequality follows from $17x>2y$, using $x\ge33/(2\ell)$ and $y\le1/30$. The last uses $(1-y)(1-z)\ge29/30$, so $(26/31)n_L\le (780/31)(30/29)(y+z)$.

Finally the former last actor has a small nonnegative next quote:
$$
0\le U_R^+=\frac{10y-30x}{(1-x)(1-y)}
\le \frac{1/3-495/\ell}{(20/21)^2}<\frac{11}{50}.
\tag{4}
$$

## The next support is impossible

At the next date $W,L$ are adjacent negative players. An empty core phase would give each an immediate Quit payoff of zero. Only $J$ can be a singleton, since $W,L$ have nonzero quotes and singleton $R$ would give its successor $W$ a positive immediate Quit. The only allowed adjacent pair is $L\to J$. The pairs $W\to L$ and $R\to W$ would give a negative player a positive tail quote, and $J\to R$ would make $J$ negative opposite $W$. The only possible triples are $L,J,R$ and $W,L,J$. In any triple the last actor has positive current quote. Its first actor always remains negative at the next date, so the absence of opposite negatives gives $y\ge3x$ in that triple's own hazards and hence $Q_R>0$. The two other triples would put $W$ or $L$ in the last position.

- If $J$ is the singleton with hazard $p$, the former spectator $W$ can quit for $-26p$. Accordingly $p\ge n_W/26$, and the successor $R$ can quit for $9p$. Then $U_R^+\ge 9n_W/26>11/50$, contrary to (4).
- If the pair is $L\to J$ with hazards $a,c$, its first actor's quote is $-31c$, so $c=n_L/31>31/k$. Player $W$ can quit for $-31a-26c+kac\ge-26c$ and thus $c\ge n_W/26$. Player $R$ can quit for $-26a+9c+kac\ge9c$. This again contradicts (4).
- If the next triple is $L,J,R$, its spectator $W$ is negative. Bound (1) would apply on both dates. Since the original core survival is at least $(20/21)^3$, this violates $X+CX^+\le\kappa$.
- If the next triple is $W,L,J$, write its hazards in that order as $p,q,r$. The last actor's next quote is nonnegative, so $q\ge3p$. The middle quote is $-n_L=9p-31r+\ell pr$, giving $r\ge n_L/31>31/k$ and $r>1/50$. The lead quote is $-n_W=-31q-26r+kqr$. Subtracting the negative magnitudes gives
  $$
  n_L-\frac{31}{26}n_W=-9p-\ell pr+\frac{31}{26}(kr-31)q
  \ge p\left[\left(\frac{93}{26}k-\ell\right)r-\left(\frac{2883}{26}+9\right)\right]>0 .
  $$
  The last bracket is positive since its slope in $r$ exceeds $9000$, its subtracted constant is less than $120$, and $r>1/50$. This contradicts (3).

The contradiction proves strict positivity. If the approximate assertion failed, use calendars of regret at most $1/n$ with third hazard at least $\theta$ and the smallest-hazard player's quote below $1/n$ at a marked phase. Shift to the marks and take a bounded diagonal forward limit. The three lower hazard bounds survive, the fourth vanishes, and its quote is nonpositive, contrary to the theorem. The result concerns the spectator's quote at the triple itself. It leaves open support changes after the triple and unrestricted recurrence.
