# A phase-shift index test for periodic quitting

The [local index calculation](periodic-local-index.md) covers the restrictions of the periodic complementarity normal map to the fixed spaces of subgroups of the cyclic time-shift group $C_k$. Under its homogeneous isolation assumption, write $d$ for the local degree at all-wait at period one. For any subgroup $J\subset C_k$, repeated calendars fixed by $J$ reduce to the shorter period $k/|J|$. Each restricted local degree is consequently $d$, and each restricted global degree is one.

Even the joint use of these fixed-space indices gives no additional discrepancy when $d=1$. On the integral Burnside ring of $C_k$ the fixed-point marks are jointly injective. Indeed on the orbit $C_k/H$ the $J$-mark is $[C_k:H]$ if $J\subset H$ and zero otherwise. Ordering subgroups by decreasing size makes this matrix triangular with nonzero diagonal. Thus the ordinary finite-group equivariant degree having these marks is $d$ times the class of the one-point trivial orbit locally and the one-point class globally. When $d=1$ they agree in the ring itself. A player permutation combined with a phase shift only helps if the corresponding period-one player symmetry already changes the restricted degree, by the orbit calculation in the linked note. This argument concerns forcing by these index discrepancies. It does not exclude periodic equilibria whose indices sum to zero.

## Two-player interior test

For player $i$ in a two-player ordinary quitting game let $a,b,c$ be its solo, other-solo and double-quit rewards. For all-wait continuation price $w$ and the opponent's quit probability $q$, indifference reads $(1-q)a+qc=(1-q)w+qb$. The regular interior branch therefore has
$$
 q=\frac{a-w}{a+b-c-w},\qquad F(w)=\frac{ab-cw}{a+b-c-w}.
$$
At an undiscounted stationary interior fixed point, $(w-a)(w-b)=0$ and $q>0$ force $w=b$. The derivative there is $(b-c)/(a-c)=1-q\in(0,1)$. This precludes an interior period-doubling eigenvalue there. Even at positive impatience, composing this map with the affine discounted all-wait price leaves a scalar fractional linear transformation. If its representing matrix $M$ is invertible and a point of exact period two exists, then $\operatorname{tr} M=0$. Indeed Cayley–Hamilton shows that $M^2v$ collinear with $v$ implies $(\operatorname{tr} M) Mv$ collinear with $v$; exact period two means $Mv$ is not collinear with $v$. Then $M^2$ is scalar and every locally admissible point is fixed by the second iterate. A constant map cannot have a nontrivial two-cycle. Thus the single regular fully mixed branch produces no isolated two-cycle this way. With a proper admissible interior point, strict local inequalities persist on an open interval. The two-player calculation was reconstructed independently. Multiple players, singular branches and support changes require other arguments.

## A three-player game where the other stationary indices force a two-cycle

**Theorem.** There is a three-player ordinary quitting game whose all-wait degree is one at every period and whose proper stationary equilibria do not realize a particular strictly positive common payoff, even in the limit of stationary approximate equilibria. At period two, an index count forces a nonstationary equilibrium realizing a new payoff. We compute the cycle explicitly.

Number players cyclically. For player $i$ put $j=i+1,k=i+2$ modulo three. Whenever $i$ quits, it gets $+1$ if $j$ waits and $-1$ if $j$ quits, irrespective of $k$. If $i$ waits, it receives $0$ on $j$ quitting alone, $b$ on $k$ quitting alone, and $-b$ when both rivals quit. At an all-wait stage pay $-1$ to each, and pay the terminal prize permanently from absorption. Take $b=3$. The cyclic permutation of players is a genuine symmetry of the whole game.

Restrict the period-$K$ domain to probabilities $p_t$ equal across players at a given date. Players still use independent coins, and equality of the three individual Bellman comparisons lifts each such solution to the unrestricted game when absorption is guaranteed against every unilateral deviation. Write $x_t=1-2p_t$ for the expected payoff of quitting now. In an interior solution the honest value at $t$ equals $x_t$. The wait action then requires
$$
 x_t=bp_t(1-2p_t)+(1-p_t)^2x_{t+1},\qquad
 x_{t+1}=g_b(x_t)=\frac{(4-2b)x_t+2b x_t^2}{(1+x_t)^2}.
$$
At $b=3$, the only constant interior solution is $x=0$: the fixed-point equation has roots $0,1,3$. The two boundary constant hazards are all-wait, the singular corner of the terminal normal map, and all-quit, a strict equilibrium because $-1>-3$.

For the local index at $p_t=1/2$, let $E_t$ be the actual advantage of a single wait over an immediate quit followed by honest continuation. The true honest value $V_t$ solves $V_t=x_t+(1-p_t)E_t$, so throughout an open neighborhood of this proper calendar,
$$
 E_t-(1-p_t)^2(1-p_{t+1})E_{t+1}
       =(1-p_t)^2[x_{t+1}-g_b(x_t)] .
$$
The cyclic left linear transformation acting on the vector $E$ has determinant $1-\prod_t(1-p_t)^3>0$. The diagonal multiplier on the right is positive. The normal map of the earlier index calculation has local field a positive factor times $E$ on interior policies. At the root, its Jacobian determinant therefore has the sign of the determinant of the derivative of $p\mapsto(x_{t+1}-g_b(x_t))_t$. Since $dx_t/dp_t=-2$, this is the sign of $\det(g_b'(0)I-S)=g_b'(0)^K-1$, with $S$ the $K$-cycle shift. Here $g_3'(0)=-2$, so the index is $-1$ at period one and $+1$ at period two.

At all-wait the symmetric core has its only entry $b-2>0$ (sum of the solo columns relative to own solo reward), so its degree is $+1$ at both periods by the all-wait calculation. In the full player cube the core also has degree one: a row of its matrix compares $(b-1)$ times the preceding hazard with the next hazard, in cyclic order. A nonnegative homogeneous complementary solution with any vanished coordinate must be zero by cycling the inequalities. A strictly positive one requires $(b-1)^3=1$ by multiplying the equalities. At $b=3$ this is impossible. At positive test offset one, there is no supported singleton, a two-player support contains a row with only a positive off-diagonal, and the unique full equalities solution is constant $-1/(b-2)$. Only the empty support contributes. At all-quit strictness makes the restricted normal-map local degree $+1$ at both periods. Thus at period two the restricted stationary zeros contribute $1+1+1=3$ whereas the global degree is one. The remaining zero set has total index $-2$ by additivity. Every such nonstationary zero is physical, since at any date with positive common hazard every player faces rival quitting with positive probability. The residual normal-map inequalities then imply full incentive compatibility from every phase by iterating the Bellman inequalities.

There are no off-diagonal boundary roots in the symmetric period-two cube. A phase with $p=0$ has the value of its successor, because all players wait. A deviator quitting there gets one. If the other phase is interior, its value $1-2p$ is strictly less than one; if it has $p=1$, its value is $-1$. Either possibility violates the wait inequality at the all-wait phase. A phase with $p=1$ and an interior successor requires $g_3(x)=-1$ at the interior phase; this is $7x^2+1=0$. Thus every forced off-diagonal root is interior.

For the explicit two-cycle, put
$$
 x=\frac{4+\sqrt{65}}{49},\qquad y=\frac{4-\sqrt{65}}{49}.
$$
The two numbers have sum $8/49$ and product $-1/49$. Substituting into $g_3$ gives $g_3(x)=y$ and $g_3(y)=x$. Both lie in $(-1,1)$. Thus the symmetric product with alternating rates $(1-x)/2$ and $(1-y)/2$ is a proper two-phase equilibrium with positive common payoff $x$ when started in its first phase. Each rival pair forces absorption with a geometric tail uniform over all unilateral behavioral deviations. Comparing every horizon to its terminal payoff costs at most a constant divided by the horizon, as the expected number of live stages is uniformly bounded. The same alternating profile therefore witnesses the uniform Nash payoff $x$.

No stationary sequence can witness that common payoff. Otherwise choose a subsequence of stationary $\varepsilon$-equilibria with honest limiting terminal payoffs tending to $(x,x,x)$ and errors tending to zero. Such a terminal comparison follows from the horizon inequalities by taking the horizon to infinity separately for each profile and deviation. Extract a limit of the stationary hazards. If all limiting hazards vanish then immediate quitting gives each player a payoff tending to one, contradicting $x<1$. At any nonzero limiting hazard, the limiting honest terminal values are continuous by the geometric formula. The one-stage deviation tests of quitting or waiting and reverting to the profile pass to the limit because their returns use only those continuous honest values. The honest value averages the two one-stage action values, so any player with positive limiting quit probability must have its quit payoff exactly $x$. This forces its successor's quit probability to be $(1-x)/2$, strictly between zero and one. Propagation gives this same hazard for all three. The interior Bellman equations would give $g_3(x)=x$, contradicting $g_3(x)=y\ne x$.

The cycle arises by a flip on the symmetric interior branch. For the family $A=4-2b,B=2b$, subtracting and adding the two equations $g_b(x)=y$ and $g_b(y)=x$ for $x\ne y$ gives
$$
 x+y=-\frac{(B+2)(1+A)}{(B+1)^2},\qquad
 xy=\frac{1+A}{(B+1)^2}.
$$
Conversely these identities give both equations by addition and subtraction whenever $x,y\ne-1$. For $b>5/2$ sufficiently close to $5/2$, the product is negative and the two distinct real roots converge to zero. For $b<5/2$ sufficiently close, the discriminant is negative because the sum is first order in $1+A$ and the product is positive of that order. This identifies an actual bifurcation in the physical interior.

An independent researcher constructed the three-player example and the nearby period-two roots and then checked the stationary exclusion and the Jacobian orientation. At the singular corner we use the unnormalized polynomial terminal field of the linked local-index proof. Its index depends only on the singleton prizes. The actual physical live reward is $-1$. This is a paper argument without formal verification. The construction shows that counting the signatures of *other* stationary components can force a new periodic equilibrium and payoff even when the all-wait index equals one. There is already a proper stationary equilibrium at $p=1/2$ and another at $p=1$. The argument does not yet force a first proper equilibrium in the class where all-wait exhausts the degree.
