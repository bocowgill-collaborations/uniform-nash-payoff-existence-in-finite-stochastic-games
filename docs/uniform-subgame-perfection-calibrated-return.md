# No return at a uniformly zero fifth payoff

In the positive fifth-only receipt game at $b=1/100000$ and $M=3600$, write $H_t$ for the core exit hazard, $X_t$ for the core collision probability, and $f_t$ for the fifth hazard. Put $\kappa=1/3601$ and $Z_t=H_t-3601X_t$. The zero fifth continuation case has $Z_t=0$ at every phase. The support reduction for this case applies to bounded exact forward continuation quotes, with hazards below one, at most three core actors, each core quote at least $-1$, and nonnegative aggregate core quote. Once there is a nonempty core phase, it gives a tail on one fixed triple $L,J,R$ and its adjacent edge $J\to R$. Both $L$ and $J$ have negative quotes throughout that tail. [Game and support reduction](uniform-subgame-perfection-calibrated-triples.md)

**Theorem.** There is no bounded exact forward sequence under these hypotheses with a nonempty core phase and $Z_t=0$ at every phase. In particular there is no exact periodic terminal equilibrium with zero fifth payoff at every phase, even with varying fifth hazards.

## A ratio with a uniform decline

On the fixed-support tail put $\ell=-U_L$, $j=-U_J$, and
$$
\Psi=\frac{b+j}{b+\ell}.
$$
The negative magnitudes satisfy $0<j,\ell\le1$. Primes refer to the next date. At a triple write $x,y,z$ for the hazards of $L,J,R$, let $P_L=(1-y)(1-z)$ and $P_J=(1-x)(1-z)$, and define
$$
s=30z-10x,\qquad t=30(y+z),\qquad D=x+z-3602xz,\qquad B_L=4z-y+3597yz.
$$
The active equations give $j=s+D$, $\ell=t-B_L$, and
$$
\Psi'=\frac{b+s/P_J}{b+t/P_L}.
$$
The same factor $1-f$ cancels from both shifted quotes. Since $y\ge3x$, $P_L\le P_J$. The numerator $b+s/P_J=(1-f)(b+j')$ is positive. Also $t>s$, so
$$
\Psi'\le\frac{bP_J+s}{bP_J+t}\le\frac{b+s}{b+t}.
$$
The numerator after cross multiplying the difference between $\Psi$ and the last ratio is
$$
D(b+t)+B_L(b+s).
$$
Here $D\ge(5/8)(1-P_J)\ge(5/8)\kappa$ and $t\ge30\kappa$ by the calibrated support estimates. If $B_L\ge0$, the numerator is at least $(5/8)\kappa\cdot30\kappa$.

If $B_L<0$, then $z<y/(4+3597y)\le1/3681$, since $y\le1/21$. Thus $D\ge z$ and $x\ge\kappa-z$, using $x+z\ge1-P_J\ge\kappa$. Also $y>4z$ and $y\ge3x$ give $y\ge3\kappa/4$. Since $B_L\ge-y$ and $b+s>0$, the cross-product is at least
$$
z(b+t)-y(b+s)=b(z-y)+30z^2+10xy
\ge \frac{3\kappa}{4}\bigl(10(\kappa-1/3681)-b\bigr)>0.
$$
The last constant is positive because $10(\kappa-1/3681)=800/13255281>b$. The denominator of this difference is $(b+\ell)(b+t)\le(1+b)(20/7+b)$. This gives a uniform positive decline at every triple.

At a $J\to R$ pair write $y,z$ for its two hazards and $P=(1-y)(1-z)$. The inactive lead has raw waiting receipt $B_L=5z(1-y)$. The middle has $j=31z\le1$, and the active and passive equations give
$$
\Psi'=\frac{30z(1-y)+Pb}{\ell+B_L+Pb}.
$$
The cross-product for $\Psi-\Psi'$ equals
$$
\ell[(1+30y)z+(1-P)b]+(31z+b)B_L+bz(1-y)(1-31z).
$$
At any triple the lead magnitude is at least $25(y+z)\ge25\kappa$. It stays at least $25\kappa$ on intervening pairs, because its next magnitude on a triple is at least $30\kappa$ and it grows when passive on a pair. Also $z\ge\kappa$ on every pair. Hence the cross-product is at least $25\kappa^2$. The denominator is at most $(1+b)(6+b)$.

The minimum of the three positive numerator bounds divided by their respective denominator bounds is a uniform positive decrease for $\Psi$ at each date. The nonnegative ratio cannot decrease by this amount forever. $\square$

## Nonzero fifth continuation within a bounded number of dates

Fix $a>0$. There exist $J\in\mathbb N$ and $\delta,\varepsilon_0>0$ such that in any periodic calendar of all-phase terminal regret at most $\varepsilon_0$, a phase with $H_t\ge a$ is followed within $J$ dates, including its own date, by a phase $s$ with $|Z_s|\ge\delta$. Otherwise choose calendars of regret tending to zero and shift their starting phase to such an anchor, with $Z$ tending uniformly to zero on growing forward intervals. A diagonal limit gives bounded exact forward quotes starting at $H_0\ge a$, with $Z=0$ throughout. The period-independent hazard bounds keep every hazard below one and eliminate a positive fourth core hazard. The one-stage inequalities and honest quote recursion pass to the limit. The uniform core bound $U_i\ge-1-\varepsilon$ follows from always waiting. The aggregate core quote is nonnegative since every nontrivial finite periodic calendar absorbs almost surely and all terminal outcomes have positive core total. This limit contradicts the theorem. [Period-independent hazard bounds](uniform-subgame-perfection-positive-reset.md#the-collision-bound-for-growing-periods) · [Fourth-hazard bound](uniform-subgame-perfection-triple-hazards.md#a-fourth-hazard-cannot-have-a-positive-limit)

The same window contains a fifth quote at least $\delta/2$ if one includes the phase immediately after $s$ and takes a sufficiently small regret bound. In fact the one-date Quit comparison gives $U_5\ge-\varepsilon/d$, where $d>0$ is a uniform lower bound on honest one-stage survival. Since $Z_s=U_5(s)-(1-f_s)(1-H_s)U_5(s+1)$, either sign of $Z_s$ gives the claimed positive quote once $\varepsilon/d\le\delta/2$. At its preceding phase, say $q$, the one-date Wait gain is $f_q(1-H_q)U_5(q+1)$. Thus $f_q\le2\varepsilon/(d\delta)$. In particular no vanishing-regret sequence has the fifth hazard bounded below by one positive constant at every phase. There are anchors with substantial $H$ because low regret requires a phase with three substantial core hazards. [Third-hazard bound](uniform-subgame-perfection-triple-hazards.md)

This rules out calibration as an equilibrium construction. In particular, the vanishing-regret calendars from the [degree argument](uniform-subgame-perfection-safe-degree.md) must have nonzero fifth continuations near substantial core hazards.
