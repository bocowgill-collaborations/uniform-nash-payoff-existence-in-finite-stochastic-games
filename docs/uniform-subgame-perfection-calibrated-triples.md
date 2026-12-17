# Triple returns at a zero fifth payoff

Consider the positive fifth-only receipt game at $b=1/100000$ and $M=3600$. There are four core players in a directed ring, with opposite partners. Write $p_i(t)$ for their independent quit probabilities and $f_t$ for the fifth player's. Let $H_t$ be the probability of at least one core quit, $X_t$ the probability of at least two, and $U_i(t)$ the honest terminal value at phase $t$. Put $\kappa=1/3601$. [Game and payoffs](uniform-subgame-perfection-positive-reset.md)

**Theorem.** Suppose an exact periodic terminal equilibrium has $U_5(t)=0$ at every phase, or equivalently $H_t=3601X_t$ at every phase. Then, up to rotation, there is one fixed triple $L,J,R$ of consecutive core players. The only phase supports among the core are $\{L,J,R\}$ and $\{J,R\}$, with the triple occurring at least once. The lead $L$ and middle $J$ have strictly negative quotes throughout. No such equilibrium exists if $f_t\le1/50$ throughout, if $f_t$ stays in $[1/50,1/20]$, or if $f_t\ge1/31$ throughout. In particular the fifth hazard cannot be constant. Over any period of length $T$, a necessary condition is
$$
\left(\prod_{t=1}^T(1-f_t)\right)^{1/T}\ge\frac{30}{31(1-\kappa)}.
$$
In particular the mean fifth hazard is at most $1-30/[31(1-\kappa)]=119/3720$. The companion return argument uses this support reduction to exclude all phasewise zero fifth payoffs. [Calibrated return exclusion](uniform-subgame-perfection-calibrated-return.md)

An exact equilibrium has no certain quitter, at least one core exit phase, and at most three core quitters at any phase. These bounds follow from the results for vanishing-regret schedules, taking the sequence constant. Every nontrivial periodic profile absorbs almost surely. The fifth's honest recursion is $U_5(t)=H_t-3601X_t+(1-f_t)(1-H_t)U_5(t+1)$, which gives the equivalence in the theorem. If the fifth mixes at every phase, its own comparison implies the same condition. The algebra below also applies to bounded exact forward quotes with nonnegative aggregate core quote and $U_i\ge-1$ for the core. [Hazard bounds](uniform-subgame-perfection-positive-reset.md#the-collision-bound-for-growing-periods) · [Fourth-hazard bound](uniform-subgame-perfection-triple-hazards.md#a-fourth-hazard-cannot-have-a-positive-limit)

## Active comparisons and opposite negatives

At a given phase let $C=1-H$ and $P_i=\prod_{j\ne i,\,j\le4}(1-p_j)$. Write $B_i$ for the raw receipt from waiting on a nonempty core rival quitting set and $S_i=10p_{i-1}-30\sum_{j\notin\{i,i-1\},\,j\le4}p_j$ for the raw joining adjustment. The immediate Quit receipt is $Q_i=B_i+S_i$. With a prime for the next phase, the exact comparisons are
$$
U_i\ge Q_i,\qquad
U_i=B_i+P_i(fb+(1-f)U'_i).
$$
When $p_i>0$ they give $U_i=Q_i$ and $P_i(fb+(1-f)U'_i)=S_i$. Always waiting guarantees at least $-1$, and the aggregate honest core quote is positive since every terminal outcome gives the core a positive sum. At a triple the largest core hazard $p$ is at most $1/21$. Some other active player is distinct from the largest quitter's successor and has $S_i\le-20p$ and $P_i\le1-p$. The effective continuation is at least $-1$, so mixing gives $20p\le1-p$.

On any nonempty phase with $H=3601X$, the conditional collision share is $\kappa$. It is nondecreasing in each individual hazard. Indeed, after removing one player, let $h$ and $w$ be the remaining union and collision probabilities. The exactly-one probability is at least $(1-h)h$, since its formula is $(1-h)$ times the sum of odds, and this sum exceeds or equals the sum of hazards, which exceeds or equals $h$. Thus $w\le h^2$. Adding a hazard $p$ gives collision share
$$
\frac{p h+(1-p)w}{p+(1-p)h},
$$
whose derivative has the sign of $h^2-w$ and whose value is at most $h$. Consequently, at any nonempty phase,
$$
3602uv\le u+v\quad\text{for each pair of core hazards }u,v,
\qquad P_i\le1-\kappa\quad\text{for every core player }i.
$$
The first inequality is the calibration bound applied to the conditional collision share of two players. For an inactive core player, $B_i$ equals five times the probability its partner quits alone. Its baseline of $-1$ on singleton exits and $3600$ on collisions cancels.

At a triple write $L,J,R$ for its consecutive actors, with hazards $x,y,z$, and $W$ for the spectator. The immediate payments are
$$
Q_L=-31y-26z+3597yz,\qquad
Q_J=9x-31z+3602xz,\qquad
Q_R=-26x+9y+3597xy.
$$
The pair inequalities bound these respectively by $-30y-25z$, $10x-30z$, and $-25x+10y$. Thus $L$ is negative and remains so at the next date. Also $Q_L+Q_R<0$. The opposite pair $J,W$ cannot both be negative, since the aggregate core quote is nonnegative.

If opposite players $L,R$ are both negative, they stay negative at the next date, and the product of their negative magnitudes grows by at least $(30/31)(30/26)>1$. The first magnitude is at most $31(y+z)$ and its next value is at least $30(y+z)$. For the last actor, $Q_R<0$ implies $y<26x/9$, so its joining term is negative and its next magnitude is at least
$$
30x-10y\ge(30/26)(26x-9y)\ge(30/26)|Q_R|.
$$
At a pair, opposite negatives persist and grow in product by at least $405/403$. An empty core phase cannot have a negative quote, since immediate Quit gives each core player zero. There are no singleton phases with $H=3601X$. Therefore opposite negatives would persist and grow without bound. This excludes them at every phase. In particular, the last actor in every triple is nonnegative, and every active pair is adjacent. [Opposite negative quote lemma](uniform-subgame-perfection-negative-pairs.md#opposite-negative-quotes)

Every nonempty core phase leaves at least one negative quote at the next date. At a triple use its lead. At an adjacent pair use its predecessor, whose joining term is strictly negative. An exact periodic equilibrium thus has no empty core date. Two consecutive pairs must have the same edge. At an edge $A\to B$ the negative quote of $A$ persists, while $U_B=9p_A\ge9\kappa>b$ and its next quote is at least $(10/9)U_B$. The other edges would give $A$ a positive quote, $B$ a negative quote, or $A$ and its opposite negative quotes. The positive quote grows geometrically during a pair run, so no such run is infinite. There must be infinitely many triples in the forward sequence.

## A fixed spectator through triple returns

The bound $Q_L+Q_J+Q_R\le-15x-20y-55z$ makes the spectator's quote positive at every triple. Its quote is also positive at the next phase. Subtracting its raw receipt, at most $5y$, and its fifth-only contribution, at most $b$, from its current quote leaves at least $15(x+y+z)-b>0$ since $x+y+z\ge\kappa$. The old lead remains negative. If the next date is a triple, its lead must stay the same. Advancing one place would make the old lead a negative spectator. Advancing two would create opposite negatives. Retreating one place would make the old positive spectator a negative lead.

The old spectator $W$ is also inactive at a pair immediately following the triple. An edge from $W$ to the old lead $L$ would make $L$ positive, and an edge from the old last actor $R$ to $W$ would make $R$ negative opposite $L$. Opposite active pairs have already been excluded. The next pair run thus consists of $J\to R$ or $L\to J$. The old lead $L$ stays negative across the run and at the next triple. Its own joining term is negative when active, and its raw receipt is nonnegative when passive. As a result, the next triple lead can only be $L$ or $W$. If the run is $J\to R$, the negative predecessor $J$ also stays negative at the next triple, so its opposite $W$ cannot become the next lead.

For a run of $L\to J$ pairs, compare inactive players $W$ and $R$. The exact triple calibration identity and the two-player bound give
$$
3602(xy+xz+yz)=x+y+z+7203xyz,qquad 3602xz\le x+z.
$$
The negative of the three active quotes at the old triple is then
$$
16x+21y+56z+5y(x+z)-7203xyz
\ge16x+21y+56z+3y(x+z).
$$
Aggregate nonnegativity bounds $U_W$ below by this expression. At the old triple put $r=1-f$. Subtract the active equation for $R$ from the passive equation for $W$ to obtain
$$
rC(U'_W-U'_R)=U_W-B_W-(1-z)(10y-30x)\ge44x+6y+56z.
$$
Here $B_W=5y(1-x)(1-z)$ and $46-30z\ge44$ since $z\le1/21$. Let $c$ be the successor's hazard at the first pair. The old lead's next quote is $-31c$, so its active equation at the old triple gives
$$
5c rC=(150/31)(y+z)(1-x)+(5/31)Cf b<44x+6y+56z.
$$
The last inequality uses $y+z\ge\kappa$ and $(6-150/31)\kappa>(5/31)b$. Thus the first pair starts with $U_W-U_R>5c$. For a single pair with hazards $a,c$, the difference in these players' raw receipts is $5(c-a)\le5c$, so their next quote difference is positive.

For a run with at least two pairs, set $u=1/a$, $v=1/c$ at the first pair. Calibration implies $u+v=u'+v'=3602$. The active comparisons at the first pair give
$$
u'=\frac9{10}(u-1)\frac{1-f}{1-fb(u-1)/10},\qquad
v'=\frac{31}{30}(v-1)\frac{1-f}{1+fb(v-1)/30}.
$$
Each fractional term is at most one since $u,v<3602$. Therefore $(9/10)(u-1)+(31/30)(v-1)\ge3602$, or $u\le886$. It follows that $a>c$ at the first pair. As the positive successor's quote increases through the pair run, $a$ increases and calibration forces $c$ to decrease. The raw receipt difference $B_W-B_R=5(c-a)$ is negative at every pair, so $U_W-U_R$ stays positive at the next triple. In either case this rules out $W$ as the next lead, since that would make $W$ negative and $R$ the positive spectator. Induction fixes the spectator and hence the support of every triple.

## The remaining edge and fifth-hazard bounds

With a fixed spectator the middle actor $J$ must be active at every date because both adjacent pairs inside $L,J,R$ contain $J$. At a triple the lead $L$ stays negative at the next phase, so its opposite $R$ has a nonnegative next quote. This implies $10y-30x\ge0$ and $y\ge3x$. Put $A=x/(1-x)$, $D=y/(1-y)$, and $E=z/(1-z)$. Since $D\ge3A$,
$$
\frac{AE+D(A+E)}{A+D+E}\ge\frac{27}{10}\frac{AE}{A+E}.
$$
After cross multiplication this reduces to $D(10A^2-7AE+10E^2)\ge17AE(A+E)$. Substituting the lower bound $D\ge3A$ suffices since $30A^2-38AE+13E^2>0$. The calibration identity in odds is $3600(e_2+e_3)=e_1$ for the elementary symmetric sums of $A,D,E$. Hence $3600AE/(A+E)\le10/27$. The middle actor's raw Wait receipt is
$$
B_J=-x-z+3602xz
=-(1-x)(1-z)(A+E-3600AE)
\le-\tfrac{17}{27}(x+z-2xz)
\le-\tfrac58(1-P_J).
$$
The last inequality follows from $3602xz\le x+z$, which implies $(x+z-2xz)/(1-P_J)\ge3600/3601$. At a pair the ratio of $B_J$ to $1-P_J$ is $-1$, since the sole core rival is a nonpartner.

If $f_t\le F$ at every date, the middle actor's Wait receipt including fifth-only exits, divided by its exit hazard, is at most
$$
\frac{B_J+P_J f_t b}{1-P_J(1-f_t)}
\le b-\frac58\frac{\kappa}{\kappa+F}.
$$
Its exact Wait recursion gives the same upper bound on its quote. The bounded surviving remainder vanishes because $P_J\le1-\kappa$. Taking $F=1$ makes the bound negative, so the middle actor can never have the positive quote on $L\to J$. The remaining pair is $J\to R$. The lead $L$ stays negative at all phases after a triple, hence at all phases of a periodic equilibrium.

For $F=1/50$, the same upper bound is strictly below $-31/3681$. At a triple, $Q_J\ge-31z$ now forces $z>1/3681$. The bound $y\le1/21$ implies $y/(4+3597y)\le1/3681$. Thus the lead's raw Wait receipt $4z-y+3597yz$ is positive. At $J\to R$ pairs the lead is passive and has nonnegative raw receipt. Iterating its own Wait recursion, with $P_L\le1-\kappa$, gives a nonnegative quote, a contradiction.

Suppose instead $1/50\le f_t\le1/20$ at every phase. Taking $F=1/20$ gives $z\ge z_*=[(5/8)\kappa/(\kappa+1/20)-b]/31$ at every triple from $Q_J\ge-31z$. The current negative magnitude of the lead is $31y+26z-3597yz\le D(y+z)$, where $D=\max\{26,31-3597z_*\}$. Its next magnitude is at least $30(y+z)/(1-f_t)$. Since $(1-1/50)D<30$, this grows by a fixed factor greater than one at every triple. At $J\to R$ pairs the passive lead's magnitude grows by at least $1/(1-f_t)$. This contradicts boundedness. The three exclusions cover all constant fifth hazards.

Finally put $m_t=\max_i(-U_i(t))_+>0$. At a triple the last actor is nonnegative. Either active negative magnitude, if positive, is at most $31(y+z)$, while the lead's next magnitude is at least $30(y+z)/(P_L(1-f_t))$. An active negative at a pair has the same comparison using its rival's hazard in place of $y+z$. Any passive negative magnitude grows by at least $1/(1-f_t)$ since its raw receipt is nonnegative. It follows that
$$
m_{t+1}\ge\frac{30}{31(1-\kappa)(1-f_t)}m_t .
$$
Multiplication around the period proves the geometric-mean bound. This inequality also gives uniform exponential growth if $f_t\ge1/31$ everywhere, since the factor is then at least $1/(1-\kappa)>1$.

These exclusions apply to vanishing-regret sequences with uniformly vanishing $H_t-3601X_t$ and the corresponding fifth-hazard bound. Shift to a phase with three substantial core hazards and take a diagonal forward limit. The limit satisfies exact calibration, the local equations, and the same quote and hazard bounds. The arguments require only bounded forward quotes. When $f_t\ge1/31$ throughout, the one-date fifth gains $f_t C_t U_5(t+1)$ and $-(1-f_t)C_tU_5(t+1)$ both stay below the regret bound. Survival factors are bounded away from zero, so $U_5$ and then $H_t-3601X_t$ vanish uniformly. The return argument excludes vanishing regret and vanishing calibration error together with no restriction on the fifth hazards. The [degree proof](uniform-subgame-perfection-safe-degree.md) gives periodic calendars with vanishing regret for the unrestricted benchmark. [Period-independent third-hazard theorem](uniform-subgame-perfection-triple-hazards.md) · [Calibrated return exclusion](uniform-subgame-perfection-calibrated-return.md)
