# Rotating triples in the four-player partner game

Use the [cyclic reward table](generic-partner-pair-cycle.md) with $c=1/10$, $B=K=1$, and vary the last quitter's triple reward $H$. Here $K$ is the triple outsider's reward. The two-date alternating-pair profile in that note holds exactly up to $H_* = 1+[3-2c+c/(1+t)]/t$, where $t$ is its common positive odds. This is the point where the high outsider is indifferent. It is below $21/5$ since $t>892/1000$ by substitution into the defining increasing polynomial-rational expression.

**Result.** For every real $H$ this game has an ordinary uniform Nash payoff. The adjacent-pair cycle covers $H\le H_*$. On $209/50\le H\le43/10$ a three-date calendar works, and on $43/10\le H\le24/5$ a four-date calendar works. A stationary profile covers the remaining higher rewards. Substitution in the pair equation gives $0.892<t<0.896$, so $209/50<H_*<21/5$ and the intervals overlap. At the test reward $H=21/5$ neither fixed oriented triple rotation works. The three-date solution instead uses three distinct triples, and one player participates on every date. This result settles this parameter family only.

### The three-date equilibrium

The three successive triples are $\{0,1,2\},\{2,3,0\},\{1,2,3\}$. Repeat them indefinitely. Each designated player uses its own phase-specific positive finite quit odds, giving nine unknowns $u$. All other players wait. The following check proves existence simultaneously at every real $H\in[209/50,43/10]$.

Multiply every payoff by ten during the calculation and write $h=10H$. For a player $i$ in phase $k$ form polynomials in the nine odds and $h$. For every subset $C$ of its active rivals let $u_C$ be the product of their odds that phase, with $u_\varnothing=1$. Define

$$
D_k=\sum_C u_C,\qquad J_k=\sum_C 10 r_i(C\cup\{i\})u_C,\qquad
C_k=\sum_{C\ne\varnothing}10r_i(C)u_C,\qquad L_k=J_k-C_k .
$$

Each quantity here also depends on $i$. Quitting pays $J_k/D_k$, and waiting pays $(C_k+v_{k+1})/D_k$ for the scaled continuation $v_{k+1}$. Thus whenever $i$ participates its continuation must be $L_k$. If it participates again on the next date, assign this active coordinate the equation $F=L_kD_{k+1}-J_{k+1}=0$. If it is instead inactive for that date, it participates again two dates later. The active equation is then $F=(L_kD_{k+1}-C_{k+1})D_{k+2}-J_{k+2}=0$. At any inactive date the inequality is $J_{k+1}-L_k D_{k+1}\ge0$, since that player participates on the following date. These formulas give nine active equations and three inactive inequalities. They are multiaffine, since different dates have distinct odds and every reward enters linearly.

The exact block certificate uses twelve consecutive closed parameter intervals $[4.18+a/100,4.18+(a+1)/100]$, $a=0,\ldots,11$. The odds order is $(0,1,2)$ in the first phase, $(2,3,0)$ in the second and $(1,2,3)$ in the third. The following two vectors, divided by $10^7$, determine all centers by linear interpolation at the block midpoint and rounding each coordinate to the nearest multiple of $10^{-7}$:

$$
\begin{aligned}
 &(10049147,9268716,213294,6405863,11356132,2429956,7235985,11058830,2380464),\\
 &(9905225,8983462,76022,6658528,11041062,2373085,7329028,10774097,2330774).
\end{aligned}
$$

Each odds cube has common sup-norm radius $r=3/1000$. All its coordinates are strictly positive. For each cube centered at $a_0$ the checker constructs a rational $9\times9$ matrix $K$, using a rounded numerical inverse only to propose its entries. It then proves, by outward-rounded **integer** bounds on the explicit monomials, that throughout all twelve cubes and parameter intervals

$$
 \|I-K\partial_u F\|_\infty\le223471751574655450/10^{18}<1/4,\qquad
 \|KF(a_0,h)\|_\infty\le1455226390883182/10^{18}<3/2000 .
$$

For the second bound the endpoints of the parameter interval suffice since $F$ is affine in $h$. Every cleared inactive margin is at least $60452941868694/10^{12}>50$. The [standalone exact checker](check_three_phase_interval.js) generates each polynomial directly from the coalition table and schedule, includes all endpoint operations and returns those integer numerators. Run `node check_three_phase_interval.js` in this directory. No external packages are required.

For any fixed parameter in a block the map $u\mapsto u-KF(u,h)$ sends the closed cube strictly into its interior, since $3/2000+r/4<r$, and its Lipschitz constant is at most $1/4$. Its unique fixed point solves $F=0$: the verified derivative bound implies that $K\partial_uF$ and hence $K$ are invertible. This step treats the whole parameter interval, rather than sampled numerical roots. The three strict inactive comparisons hold at the resulting point. Assign the current quit value at each active date, and the actual wait value with that next quit value at an inactive date. The nine equations give the exact recursion and both pure actions' comparisons. Every phase contains at least two positive-hazard rivals of any unilateral deviator. A geometric tail bounds the time to absorption uniformly against all behavioral deviations. Iterating the comparison and then comparing terminal with finite averages gives the full horizon-uniform Nash assertion on this interval, with the permanent rewards from all absorbing initial states. For each parameter these strictly regular three-date equilibria also persist under sufficiently small independent perturbations of all the coalition rewards.

### The four-date equilibrium

In a phase numbered $i$ let $i,i+1,i+2$ quit with respective odds $x,y,z>0$ and let $i+3$ wait. Indices are modulo four. The following phase is $i-1$. Write $Q_j$ for the current payoff to role $j$ from quitting immediately. Thus

$$
 Q_0=c\left(1-\frac1{(1+y)(1+z)}\right),\quad
 Q_1=c\left(1-\frac1{(1+x)(1+z)}\right),\quad
 Q_2=\frac{c(x+y)+Hxy}{(1+x)(1+y)}.
$$

For a supported quitter, the payoff from waiting and following the calendar must equal its $Q_j$. Clearing the positive rival survival probability expresses the next value as a sum over nonempty sets of rival quitters, multiplying each product of odds by the player's reward from joining minus the reward from waiting. The first, middle and last roles thereby require the respective next values

$$
 L_0=(1+c)y-(4-c)z-(1-c)yz,\quad L_1=(1+c)(x+z),\quad
 L_2=-(4-c)x+(1+c)y+(H-1)xy.
$$

The backwards rotation makes these next roles 1, 2 and 3. Thus $L_0=Q_1$, $L_1=Q_2$, and the outsider's value $A_3=L_2$ must solve

$$
 A_3 (1+x)(1+y)(1+z)=Q_0-x+4y-z+xy+cxz+yz+xyz .
$$

The first two equalities yield

$$
 y=\frac{Q_1+(4-c)z}{1+c-(1-c)z},\qquad
 H=\frac{(1+c)(x+z)(1+x)(1+y)-c(x+y)}{xy}.
$$

For the claimed interval take $9/20\le x\le4/5$ and $1/5\le z\le13/50$. All displayed denominators are positive. To verify existence using exact small polynomials put

$$
\begin{aligned}
 S&=(1+x)(1+z), &Y&=39z S+S-1, &J&=(11-9z)S, &T&=J+Y,\\
 N&=11(x+z)(1+x)T-xJ-Y, &
 W&=11(x+z)(1+x)T-40xJ+10(1-x)Y .
\end{aligned}
$$

Then $y=Y/J$, $H=N/(10xY)$, $A_3=W/(10J)$. Clearing its recursion gives

$$
V=SW T^2(1+z)-J^2[T(1+z)-J]+J^2T(1+z)(10x+10z-xz)
      -10JYT(1+z)(4+x+z+xz)=0.
$$

On the stated rectangle $V(x,1/5)<0<V(x,13/50)$ and $\partial_z V>0$. Thus for each $x$ there is a unique root $z(x)$ in the interval and this root is continuous in $x$. At $x=9/20$ the root lies between $251/1000$ and $252/1000$, throughout which $43xY-N>0$. At $x=4/5$ it lies between $212/1000$ and $214/1000$, throughout which $N-48xY>0$. The intermediate value theorem gives all $H$ in the claimed interval. These sign checks are finite polynomial identities. For a rectangle with one axis $[a/d,b/d]$, replace its variable by $(a+bv)/(d(1+v))$ and clear the factor $d^m(1+v)^m$, with $m$ the degree on that axis. Applying the substitution twice to each signed polynomial gives strictly positive coefficients, including all limiting endpoints. The [exact checker](check_triple_calendar.py) lists the nine inputs and uses integer binomial coefficients.

The remaining player prefers waiting. The difference, after multiplying by the positive rival odds denominator, is

$$
 Q_0-(1+c)(x+z)+(4-c)y+(1-c)xy-(H-1)yz+(1-c)xyz .
$$

Indeed the empty rival coalition gives the next value $Q_0$ and the three rival singles give $-(1+c),4-c,-(1+c)$ in role order. The adjacent rival pair of middle and last players gives the last-join premium $H-1$. For $H\le24/5$ the displayed expression is bounded below by $(3.9-3.8\cdot0.26)y-1.1(0.8+0.26)>0$, since $y\ge 3.9(0.2)/1.1>0.70$. The supported equalities and this strict inequality prove all the one-stage comparisons against the genuine next values. Under honesty and any single behavioral deviation at least two rivals use positive finite hazards at every stage. Thus time to absorption is bounded by a geometric tail independent of that deviation. Iteration validates the terminal payoffs against every deviation; bounded live rewards give uniform $O(1/N)$ passage to Cesàro evaluations, including at the decision date. This is the required uniform Nash payoff for this game.

For a stationary profile with all four odds equal to $r>0$, the common payoff upon quitting is $[3cr+(H+2c)r^2+cr^3]/(1+r)^3$. Always waiting yields $[2+(2+c)r+r^2]/(3+3r+r^2)$. They agree when

$$
 H=\frac{(1+r)^3[2+(2+c)r+r^2]}{r^2(3+3r+r^2)}-3c/r-2c-cr.
$$

At $r=2$ this is less than $24/5$. As $r\to\infty$ the expression tends to $+\infty$. Continuity and the same geometric bound give an exact stationary terminal equilibrium and the required uniform payoff for all higher $H$.

### Failure at a specific intermediate reward

At $H=21/5$, a backwards-rotating triple of the prescribed form would give a common zero of $V$ and $N-42xY$. Indeed $L_0=Q_1>0$ forces $1+c-(1-c)z>0$, so clearing the denominator loses no solution. Also $Q_2=(1+c)(x+z)\le H$, so $0<x<42/11$. Their Sylvester resultant in $z$, after stripping the zero-root factors in $x$, has degree 33 and no real zero on $[0,42/11]$. The integer signed-remainder Sturm calculation gives six sign changes at each endpoint. The checker includes a separately stated exact resultant/root-count test. A forward rotation to $i+1$ instead gives $L_1=Q_0\le c(y+z)$ and $L_2=Q_1\le c(x+z)$. Hence $y\ge11x+10z$ and $1.1 y\le4x+0.1z$ when $H\ge1$, incompatible with positive odds.

### The two-date branch at the entering outsider

At $H_*$ two phase-specific outsiders become indifferent in the alternating-pair cycle. The direct attempt to let each of them begin mixing produces a branch for *lower* $H$. For the branch preserving the simultaneous rotation of roles by two and shift by one date, use odds $(x,y,z,0)$ in a phase and their translate by two in the next phase. The same $Q_0,Q_1,Q_2$ and $L_0,L_1,L_2$ as above now satisfy $L_0=Q_2$, $L_2=Q_0$ and $L_1=A_3$. The outsider's next role is 1. With $u=x+z$, $v=xz$ and $S=(1+x)(1+z)$, these reduce to

$$
\begin{aligned}
 G&=[(1+c)y-(4-c)z-(1-c)yz](1+x)(1+y)-4x+y-xy-Q_0=0,\\
 D&=(1+c)u S(1+y)+u-cv-c(1-1/S)-y(4+u+v)=0,\\
 H&=1+[Q_0+(4-c)x-(1+c)y]/(xy).
\end{aligned}
$$

At $z=0$, $x=y=t$. Write $a=1.1t(1+t)-4-t$ and $b=1.1(1+t)(1+2t)+1-t-c/(1+t)^2$. The $(x,y)$ derivative of $(G,D)$ has rows $(a,b)$ and $(b,a)$. The defining equation gives $0.89<t<0.90$. Differentiating the implicit branch in $z$ gives right side $(d,-e)$, where $d=(3.9+0.9t)(1+t)^2+c/(1+t)$ and $e=1.1(1+t)^3+1-ct-c/(1+t)-t(1+t)$. Substitution of the rational endpoints into these formulas bounds $a$ between $-3.1$ and $-3.0$, $b$ between $5.84$ and $5.95$, $d$ between $16.8$ and $17.1$, and $e$ between $6.55$ and $6.76$. In particular the matrix is nonsingular. Its inverse gives $0.3<x'<0.7$ and $2.8<y'<3.5$ at zero. Therefore $(xy)'>0$, while

$$
 [Q_0+3.9x-1.1y]' \le c\,3.5/(1+0.89)^2+c/(1+0.89)+3.9\cdot0.7-1.1\cdot2.8<0 .
$$

The numerator is positive at the crossing. Hence $H'(0)<0$.

This also excludes a nearby asymmetric two-phase repair to the right of $H_*$. The four active odds at the crossing are positive and regular by the Jacobian in the [pair proof](generic-partner-pair-cycle.md). The other two inactive coordinates remain strict. Eliminate the four regular active equations by the implicit function theorem while allowing the two entering odds to vary independently as $z_1,z_2$. Let $B_1,B_2$ be the two resulting ordinary one-stage wait-minus-quit comparisons. At the crossing the two $H$ derivatives are equal and strictly negative: with the entering odds both zero, all four continuing active probabilities are constant in $H$ and each outsider may raise its immediate reward by its positive probability of facing a double. Rotation plus phase shift permutes the entering coordinates and comparisons. The pair of partial derivatives in $z_1,z_2$ therefore has matrix with diagonal $a_0$ and off-diagonal $b_0$. Differentiating $B_1=0$ on the symmetric interior branch gives $a_0+b_0=-(\partial_H B_1)H'(0)<0$. The first-order expansion of $B_1+B_2$ now has strictly negative coefficients on each of $H-H_*,z_1,z_2$. For $H>H_*$ sufficiently close, all three increments are nonnegative and at least one positive, contradicting the two required nonnegative wait-minus-quit comparisons in any nearby equilibrium (the entering odds remain finite). Thus no small change of the prescribing probabilities continues this two-date solution past the crossing.

### Every longer cycle on the two complementary adjacent pairs

Suppose the active pair alternates between $\{0,1\}$ and $\{2,3\}$, with both players mixing on each date. Give the first and second players in each pair finite positive odds $x_n,y_n$. An exactly individually optimal periodic calendar of this form has $x_n=y_n=t$ at *every* date. This leaves no solution at $H=21/5$ on these supports at any period. Deterministic all-wait dates can be omitted from this terminal comparison.

Write $u=1+c$, $P_n=x_n+y_n$, $q_n=x_n y_n$, $D_n=(1+x_n)(1+y_n)$, $d_n=x_n-y_n$, and $p_a=a/(1+a)$. Indifference of the two active players gives

$$
 u y_n D_{n+1}=c p_{y_{n+2}}+4 x_{n+1}-y_{n+1}+q_{n+1},
 \qquad
 u x_n D_{n+1}=c p_{x_{n+2}}+4 y_{n+1}-x_{n+1}+q_{n+1}.
$$

Their sum implies $M=\max P_n<2$. In fact for $P=P_{n+1}\le1.8$ their right-hand sum divided by $D_{n+1}$ is at most $(0.2+3P+2q)/(1+P+q)\le2$. For $P\ge1.8$ the same ratio is decreasing in $q$, so is at most $(0.2+3M)/(1+M)$. If $M\ge2$, both bounds are strictly smaller than $uM$, contradicting the maximum. Therefore $D_n\le(1+P_n/2)^2<4$. Subtracting the two equalities gives

$$
   5d_{n+1}=-uD_{n+1}d_n+c d_{n+2}/D_{n+2}.
$$

The maximum of $|d|$ is zero since $4u+c<5$. Writing the equal odds as $t_n$ gives

$$
 t_n=\frac{c t_{n+2}/(1+t_{n+2})+3t_{n+1}+t_{n+1}^2}{u(1+t_{n+1})^2}.
$$

On $0<t_j<1$ the right side is increasing in both arguments. In the $t_{n+1}$ argument its derivative has the sign of $3-t_{n+1}-2c p_{t_{n+2}}>0$. Comparing minimum and maximum with the diagonal recursion and using the strictly increasing $f$ from the pair theorem gives $\min_n t_n\ge t\ge \max_n t_n$. This argument uses true terminal Nash only along histories of positive probability. Every phase has positive honest survival, so a profitable one-date change there would improve the initial payoff. It does not exclude schedules that switch between overlapping active pairs or three or more active actors.

### Every quadratic moment test passes at $H=21/5$

Use the physical jump generator in the [ordinary quitting-game criterion](hybrid-quitting-flux.md). Its argument before a move is the expected payoff $v$ in a one-shot Nash game with the physical absorbing rewards and remaining continuation $w$. A strict polynomial certificate for nonexistence must have strictly positive generator $(P(w)-P(v))/h$ on every such move, where $h$ is the honest quitting probability. **At $H=21/5$, no polynomial of total degree at most two can do this.** The following calculation gives a finitely supported probability measure exactly satisfying every linear and quadratic moment equation. This measure need not satisfy any higher-degree test.

Let $s=371/180$, $k=11/25$. In each of three moves, players 0 and 1 use positive odds $x,y$ and players 2 and 3 wait. Impose $xy=k(x+y)$. Use the following rational triples:

| $x$ | $y$ | $e$ |
|---:|---:|---:|
| $9/10$ | $99/115$ | $3/5$ |
| $1$ | $11/14$ | $0$ |
| $11/10$ | $11/15$ | $0$ |

Put $L=s-(1+c)(x+y)$, $b=eL$, $d=(1-e)L$, $D=(1+x)(1+y)$, and

$$
\begin{aligned}
w&=((1+c)y,(1+c)x,b,d),\\
v&=(cy/(1+y),cx/(1+x),(b+4x-y+xy)/D,(d+4y-x+xy)/D).
\end{aligned}
$$

The two active equalities hold by construction. The inactive wait-minus-quit numerators $b+(4-c)x-(1+c)y-(H-1)xy$ and $d-(1+c)x+(4-c)y+(1-c)xy$ are respectively $(5459/34500,80584/25875)$, $(73/140,872/315)$ and $(451/500,2723/1125)$. The true individual minmaxs are zero: quitting immediately pays nonnegatively against anyone, and perpetual waiting by all opponents caps any reply by zero. In each row $w$ belongs to the absorbing hull. Give mass $11/36$ to the double $\{2,3\}$ and assign the remaining mass to the singleton marks using $A^{-1}(w-11r(\{2,3\})/36)$, with $A$ the singleton matrix. The four numerators over a common denominator in the three cases are $(97541,90619,245951,255889)/993600$, $(5207,5833,14117,16843)/60480$ and $(3823,3497,9565,13115)/43200$. Each is nonnegative and the weights sum to $25/36$. Both $w$ and $v$ dominate the minmax floor, and $v$ is in the hull by the physical one-step averaging. In every case the two endpoint payoff sums equal $s$: the total mean conditional absorbing reward is $[2(x+y)+(2+2c)xy]/(x+y+xy)=s$.

For each row define

$$
 g=\left(\sum_i(w_i^2-v_i^2),\ w_0w_2+w_1w_3-v_0v_2-v_1v_3\right).
$$

Direct substitution gives the three vectors

$$
\left(\frac{-311436469439}{5466010202500},\frac{37761110692}{1366502550625}\right),
\quad \left(\frac{-277507}{27562500},\frac{976}{65625}\right),
\quad \left(\frac{32465411}{558967500},\frac{-8238263}{223587000}\right).
$$

Each consecutive determinant, including the third with the first, is strictly negative. The negatives of the determinants of the *other two* vectors, taken in cyclic order, therefore form strictly positive rational coefficients $\alpha_j$ with $\sum_j\alpha_j g_j=0$ by the two-dimensional determinant identity. Assign mass proportional to $\alpha_j h_j/4$ to each of the four physical rotations of move $j$, where $h_j=1-1/D_j$. Dividing the generator by $h_j$ cancels this hazard. Rotating a quadratic test averages it to a cyclically invariant polynomial. On the fixed hyperplane of payoff sum $s$, every such quadratic is a linear combination of a constant, the square sum and the opposite-pair product sum: the adjacent-pair sum is obtained by expanding the square of the total. Both remaining generator integrals vanish by the determinant identity. In fact allowing coefficients to be arbitrary functions of the total payoff sum has no effect, since every chosen endpoint has the same sum.

The arguments for arbitrary strategies and horizons are on paper. The nine signs and the resultant/Sturm calculation were checked by exact integer arithmetic in JavaScript, with [a Python/SymPy checker](check_triple_calendar.py) expressing the same tests. The moment calculation uses the rational data displayed in this section. The three-date continuous interval was separately verified by the JavaScript integer checker. No Lean theorem is claimed for these calculations. The previously unresolved test reward $H=21/5$ is covered by the three-date equilibrium. General collision rewards and the original finite stochastic game question remain unresolved.
