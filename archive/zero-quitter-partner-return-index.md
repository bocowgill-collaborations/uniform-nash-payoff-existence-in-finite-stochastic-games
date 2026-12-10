# An alternating equilibrium for four-player partner quitting games

## Statement

There are four players and one live state. Every nonempty quitting set $S$ leads to a permanent terminal prize $r(S)$. Live and transition-stage payoffs may be arbitrary bounded numbers. Subtract each player's own solo prize from all her payoffs, so $A_{ij}=r_i(\{j\})$ has diagonal zero. Players are paired by the partner involution $P=(13)(24)$. Each player receives a strictly positive prize when her partner quits alone and a strictly negative prize when either nonpartner quits alone. Fix the alternating schedule $E=\{1,2\}$, $O=\{3,4\}$. Let $k(i)$ be the other member of $i$'s scheduled pair. Set
$$
a_i=-A_{i,k(i)}>0,\qquad c_i=r_i(\{i,k(i)\}),\qquad d_i=a_i+c_i.
$$
Assume $d_i>0$. When $i$ joins any nonempty subset of the opposite scheduled pair, assume her own receipt is nonpositive. All nonsignatory receipts at multiple quits are unrestricted, as are receipts in four-player quitting coalitions.

1. If $\ell>0$ satisfies $\ell^\top A>0$ coordinatewise, the game has an exact terminal-payoff equilibrium in which precisely the scheduled pair mixes strictly at each date, alternating forever until absorption. It is an equilibrium after every surviving history. Its payoff is a uniform Nash payoff in the finite-horizon formulation.
2. For arbitrary partner and nonpartner magnitudes satisfying the sign assumptions, a uniform Nash payoff exists. This existence conclusion extends to weak singleton signs and $d_i\ge0$. In particular, the result covers games in which every quitter receives her solo prize regardless of the other quitters.

The strict conclusion in part 1 permits an alternative passive-participation test. The formula below determines the waiting price of each passive player. It suffices to find an interior fixed point at which each passive player's expected joining receipt is at most this price. Without the global nonpositivity bounds, existence of such a fixed point requires a separate argument.

## The two-phase map

Write $x_j$ for the scheduled player's actual quit odds in phase $E$, so her probability is $x_j/(1+x_j)$. In the following formulas $j$ ranges over the two scheduled players. For a player $i\in O$, write $y_i$ for the quit odds of her scheduled counterpart in phase $O$. Conditional on reaching phase $O$, her quitting earns $c_i y_i/(1+y_i)$. Continuing earns $(u_i-a_i y_i)/(1+y_i)$, where $u_i$ is her before-value in phase $E$. These agree precisely when $u_i=d_i y_i$. Her own before-value in $O$ is then $c_i y_i/(1+y_i)$. Writing $E=\{j,k\}$, put
$$
h=(1+x_j)(1+x_k),\qquad b_i=A_{ij}x_j+A_{ik}x_k+r_i(E)x_jx_k .
$$
The phase-$E$ waiting identity is $h u_i=b_i+c_i y_i/(1+y_i)$. Define $F_E(x)_{k(i)}=y_i$, the unique nonnegative solution of
$$
d_i h y_i-\frac{c_i y_i}{1+y_i}=[b_i]_+ .
$$
This definition incorporates the switch from counterpart odds to actual participant odds. Define $F_O$ with the pairs exchanged.

For fixed $h\ge1$ the left side starts at zero, tends to infinity, and has derivative at least $\min(a_i,d_i)>0$. Continuity and uniqueness follow. Since $[b_i]_+/h$ is bounded, $y_i$ is bounded uniformly in $x$ by $(\sup_x[b_i]_+/h+|c_i|)/d_i$. Near $x=0$, the derivative bound first gives $y_i=O(\|x\|)$. Expanding the equation then gives uniformly on the quadrant
$$
a_i y_i=\left[\sum_{j\in E}A_{ij}x_j\right]_++O(\|x\|^2).
$$

## Counting boundary fixed points

For $I=E,O$ define $L_I(x)=\sum_{j\in I}\ell_{k(j)}a_{k(j)}x_j$. For $J=I^c$, use $[s]_+\ge s$ to obtain
$$
L_J(F_I(x))\ \ge\ L_I(x)+\sum_{j\in I}(\ell^\top A)_j x_j-O(\|x\|^2).
$$
This follows since for each column $j\in I$ the contribution from $I$ is exactly $-\ell_{k(j)}a_{k(j)}$. With a positive margin on the four column totals, there is $\delta>0$ such that $L_J(F_I(x))\ge(1+\delta)L_I(x)$ near zero. Consequently $G=F_O\circ F_E$ strictly expands $L_E$ near zero in the quadrant.

On an axis $x_j>0,x_{k(j)}=0$, exactly one raw numerator is positive: it belongs to the partner $Pj$ of $j$. All other outsider numerators are strictly negative. Thus $F_I$ sends that axis into the strictly positive ray on the axis $k(Pj)$. Applying the permutation twice returns to $j$. Along every compact positive axis segment, a neighborhood has the same strictly negative numerator, so $G$ has identically zero transverse coordinate there. Its positive axial component may depend on the transverse coordinate.

Extend $G$ to the plane by $G^*(u)=G(u^+)$ coordinatewise. Boundedness gives global degree $+1$ of ${\rm id}-G^*$ on any sufficiently large ball, by straight-line homotopy to the identity. At zero the local degree is zero: translating $G^*$ by $\theta(1,1)$ for small $\theta>0$ creates no fixed point on or inside a small circle. Any fixed point of the translated map is nonnegative, where the strict expansion of $L_E$ forbids it. For $\theta=0$ only the origin can be fixed in this neighborhood.

On each axis let $g(s)$ be the axial component of $G$. Choose $0<r<R$ so that $g(r)>r$, $g(R)<R$, and all positive axial fixed points lie in $(r,R)$. This is possible by expansion at zero and boundedness. Take a sufficiently thin rectangular neighborhood of this segment on which the transverse component of $G^*$ vanishes. Along the homotopy replacing the argument $(u,v)$ of $G^*$ by $(u,(1-\theta)v)$ in axis coordinates, fixed points must stay on the axis; neither end can be fixed. The degree on the rectangle is therefore the one-dimensional degree of $s-g(s)$, which is $+1$ by the two end signs, times the transverse identity degree $+1$. This argument also treats continua or multiple axial fixed points.

The origin and the two disjoint axial rectangles account for degree $0+1+1=2$. Additivity and global degree $1$ force another fixed point, of residual total degree $-1$. Any fixed point of $G^*$ is nonnegative. All boundary fixed points have been accounted for, so the new one is strictly interior. Its intermediate image under $F_E$ must also be interior, since an axis maps into an axis and zero maps to zero. Every clipped numerator is consequently strictly positive, and every displayed untruncated physical identity holds.

## Dynamic incentives and horizon uniformity

At both phases the two participants are indifferent between quitting and waiting. Each outsider's physical before-value is $d_i y_i>0$; her terminal receipt from joining is at most zero under the hypotheses (including the event where she quits alone). Accordingly the two physical identities form Bellman equalities for the prescribed play and inequalities for either action of every player. Every unilateral strategy faces at least one rival with fixed positive quit probability at each stage. For $\kappa$ the smallest of the four prescribed probabilities, conditional survival for $n$ more dates is at most $(1-\kappa)^n$, uniformly over all histories and deviations. Iterating the inequalities to a finite deadline and letting the tail vanish proves terminal optimality against arbitrary behavioral play. With all rewards bounded in absolute value by $K$, the expected difference between an $N$-stage average and the terminal receipt is at most $2K/(\kappa N)$, also for deviators. The same profile works at all sufficiently large horizons.

## The remaining singleton matrices

Write $P$ also for its permutation matrix. The diagonal entries of $PA$ are positive. Put $D={\rm diag}((PA)_{ii})$, $H=D^{-1}(D-PA)$. $H\ge0$ is irreducible, since the directed arcs between the two original partner pairs are all strictly positive in both directions. Let $\rho$ be its Perron root and $b>0$ a left Perron vector. Then $\ell^\top=b^\top D^{-1}P>0$ satisfies $\ell^\top A=(1-\rho)b^\top$.

If $\rho<1$, part 1 applies. If $\rho=1$, a positive right Perron vector $v$ satisfies $Av=0$. Give player $i$ stationary quit probability $p_i=t v_i$ for small $t>0$. Against her rivals, the unconditional prize from waiting on a rival exit is $C_i=(Ap)_i+O(t^2)=O(t^2)$. The rival hazard $h_i$ is bounded below by a positive multiple of $t$. The payoff $Q_i$ from quitting immediately is $O(t)$, since solo quitting pays zero. Against stationary opponents, terminal receipts under arbitrary strategies are bounded in absolute expectation by $\max(|Q_i|,|C_i|/h_i)$: condition on first termination, partitioning by whether the player quits on that date or waits for a rival exit. Thus all such payoffs are $O(t)$. Fixed $t$ gives geometric tails under all deviations; choosing $t$ first gives uniform payoff zero.

If $\rho>1$, every column total $(\ell^\top A)_j$ is strictly negative. For stationary probabilities $p\in[0,1]^4$, use the same $Q_i,C_i,h_i$. Put $S_i(p)=C_i-h_iQ_i$. Let $\pi$ indicate coordinatewise projection onto the cube. The map $T(x)=x-\pi(x)+S(\pi(x))$ has global degree $+1$ on a large ball, since it is a bounded perturbation of identity. Near zero,
$$
T(x)=n_A(x)+O(\|x\|^2),\qquad n_A(x)=x-x^++Ax^+ .
$$
For $n_A(x)=0$ we have $Ax^+\ge0$; the strictly negative column totals force $x^+=0$, hence $x=0$. By positive homogeneity $\|n_A(x)\|\ge c\|x\|$ for some $c>0$. Also $n_A$ misses $\theta{\bf1}$ for every $\theta>0$, since $Ax^+\ge\theta{\bf1}$ is impossible. Homotopy on a small sphere to $n_A$, then to $n_A-\theta{\bf1}$, shows that the local degree of $T$ at zero is zero. There is another root, whose projection $p$ is nonzero (a root projecting to zero equals zero). Its coordinate conditions are $S_i\ge0$ when $p_i=0$, $S_i=0$ when $0<p_i<1$, and $S_i\le0$ when $p_i=1$. For every player facing a positive rival hazard these prescribe an optimal stationary mixture, since waiting indefinitely pays $C_i/h_i$ and quitting pays $Q_i$. The expected receipt under any strategy is between these two numbers by the first-termination partition. Two or more positive quitters give the uniform result by geometric absorption.

If $j$ is the sole positive quitter, her honest terminal payoff is zero. After $T$ consecutive waits, ask her nonscheduled nonpartner to quit immediately and with certainty. This player's solo exit gives $j$ a negative reward; if $j$ joins, she receives a nonpositive reward by passive-participation. Thus $j$'s terminal payoff under any deviation is at most zero. For each other player, reaching the timeout under any deviation has probability at most $(1-p_j)^T$. The modification and any benefit from deviant play at the timeout therefore cost $O(K(1-p_j)^T)$. All terminations against $j$'s own deviations occur within $T+1$ stages, and against a different deviant, any failure of the designated punisher at timeout has probability at most $(1-p_j)^T$. One can prescribe that $j$ also return to her original stationary law from the following date, removing even that tail for a deviation by the designated punisher. The terminal estimate then gives an $O(K(T+1+1/p_j)/N)$ uniform finite-horizon error. Taking $T$ first proves the stationary branch's limiting honest payoff is uniform.

For weak singleton signs and $d_i\ge0$, add $\delta>0$ to every partner singleton receipt and subtract $\delta$ from every nonpartner singleton receipt. Keep all nonsingleton entries and own solo payoffs fixed. The singleton signs and $d_i+\delta>0$ in the perturbed game are strict. For any strategy profile and any horizon, the change in expected average payoff is bounded by $\delta$. Select a convergent subsequence of the equilibrium payoff vectors of the perturbed games. The corresponding approximate profiles witness the limit in the original game, with the approximation chosen before the horizon. This closure gives existence; it need not preserve a strictly mixed two-phase profile.

## Relation to the literature and remaining question

Solan and Vieille's Theorem 1.2 already proves cyclic approximate equilibrium in the zero-quitter, live $-1$ case after translating by $+1$. Their paragraph after Assumption A.2 attributes the extension to own solo receipt weakly dominating every coalition the player joins to János Flesch. Their §3 constructs a two-period equilibrium of one specific game. Here the index forces the designated two-phase equilibrium across all nonsignatory prizes in the positive-weight partner chamber. A positive $c_i$ can violate A.2 and even their Proposition 2.2, as the following table shows. [Solan and Vieille, *Quitting Games* (2001), Theorem 1.2, Proposition 2.2, §2.6, §3](https://www.math.tau.ac.il/~eilons/quitting19.pdf).

Set every partner singleton prize to $4$, every nonpartner singleton prize to $-1$, and the live prize to $-1$. All own solo prizes are zero. At a nonsingleton $S$, set an $E$-participant's prize to $1$ if her scheduled peer is present, and zero otherwise. A nonparticipating $E$-player gets $-100$. An $O$-participant receives $-100$ if any $E$-player participates, and zero otherwise. A nonparticipating $O$-player gets $-1$. Every column sum of $A$ is $2>0$. All the shifted two-period conditions hold.

Consider the one-shot continuation game with payments $-1$ on $E$ and $9$ on $O$ if everyone continues. Let $p$ be the probability either $E$-player quits. If $p>1/100$, an $O$-player's quitting pays $-100p<-1$, whereas waiting pays at least $-1$. Both $O$-players must wait. Against two waiting $O$-players, each $E$-player strictly prefers quitting, irrespective of her $E$-peer. If $p\le1/100$, an $O$-player $i$ who quits with positive probability must receive at least her waiting payoff, which is at least $10(1-p)(1-p_{k(i)})-1$. Her quitting payoff is nonpositive. It follows that $p_{k(i)}\ge1-1/(10\cdot0.99)>0.89$. If either $O$-player quits with positive probability, both do so with probability exceeding $0.89$. Then each $E$-player's waiting payoff is at most $-100(0.89)^2+4(1-(0.89)^2)<0$, and her quitting payoff is nonnegative. Hence $p=1$, a contradiction. If neither $O$-player quits then both $E$-players must quit, also a contradiction. Thus there is a unique one-shot equilibrium, in which precisely the two $E$-players quit, each receiving $1$.

Adding $1$ to all payoffs puts the example in the source normalization: live zero, solo quitting $1$, continuation vector $(0,0,10,10)$ in the source's set $W$. Both participants in the unique equilibrium receive $2>1$, contradicting the hypothesis of Proposition 2.2(ii). The example itself also has the pure stationary equilibrium in which the two $E$-players quit. Its role is to separate hypotheses. Necessity of a nonstationary construction in this particular example does not follow.

This proof is on paper. The independent audit checked the inversion, the axial degree, physical continuation indifference and the lone-quitter timeout. The full FC question still allows arbitrary state spaces, transition kernels and payoff matrices. Even for this sign pattern, a positive joining payoff in the passive phase can exceed the computed wait price; then the index alone supplies no incentive inequality for that deviation.
