# A sharp limit on choosing player-specific discount rates

Consider the [four-player partner game](coalition-face-test.md). Pair the players as $12,34$. When player $j$ quits alone it receives zero, its partner receives four and its nonpartners receive minus one. Let $A$ be this matrix of singleton payoffs, with rows indexing recipients. All live rewards are $-1$. Every multiple-quitter payoff can be chosen arbitrarily, once and for all. The exit reward applies from the quitting date onward. All simultaneous hazards are independent.

**Theorem.** For every sufficiently small vector of positive player-specific discount rates there is a stationary equilibrium branch tending to no quitting. This branch exhausts the stationary equilibria that tend to no quitting as all discount rates tend to zero. Optimizing over every choice of relative rates, including any hierarchy of vanishing scales, its smallest limiting worst-player terminal regret is exactly $1/7$. This is also the limit of its worst-player long-horizon Cesàro regret, taking the horizon to infinity at each fixed rate vector first. The statements concern this branch. Other stationary or history-dependent equilibria may solve the original game.

Write $p_i$ for a stationary hazard, $h_i$ for the probability of a rival quit, $Q_i$ for the unconditional expected reward from quitting now, $C_i$ for the unconditional contribution of rival exits when waiting now, and $F_i=C_i-h_i Q_i$. These depend on $p_{-i}$. If $i$ mixes at discount rate $\delta_i$, its discounted payoff equals $Q_i$, and choosing Wait gives
$$
 F_i(p)=\delta_i(1-h_i)(1+Q_i).
$$
If $p_i=0$, the same left side is at least the right side by the discounted value of always waiting against these stationary rivals. All these expressions are polynomial. At zero $Q_i=0$ and the Jacobian in $p$ of the displayed difference is $A$. This matrix has eigenvalues $2,6,-4,-4$. The implicit function theorem gives a unique analytic zero near $p=0,\delta=0$,
$$
              p=A^{-1}\delta+O(\|\delta\|^2).
$$
Let $D=\sum_i\delta_i,\ d_i=\delta_i/D$. For $d$ on the closed simplex and $z=A^{-1}d$, put $x=d_i+d_{i'}$ for the total on $i$'s pair. Directly solving the two pair-sum equations gives $\sum_j z_j=1/2$ and
$$
             2z_i=(2-x)/12+(x-d_i)/2 .
$$
Thus $z_i\ge1/24$ uniformly. Every small positive $\delta$ produces genuinely interior hazards, however much smaller some coordinates may be than others. All four discounted equalities give stationarity against arbitrary behavioral deviations by discounted Bellman iteration.

Conversely, on any stationary equilibrium branch with hazards tending to zero all four probabilities cannot be zero, since immediate solo quitting beats perpetual continuation. Eventually $p_i<1,\ Q_i>-1$ for all $i$, so $F_i\ge0$. Normalize $p$ by its sum and take a subsequential limit $v$. It lies in the simplex and $Av\ge0$ by first-order expansion. If any $v_i$ vanishes, its partner's inequality forces both outside coordinates to vanish. An outside inequality then rules out the remaining mass on the partner. Consequently all coordinates are positive, and by compactness every sufficiently small branch point is interior. Local uniqueness now applies.

Write $a=1-\prod_i(1-p_i)=D/2+O(D^2)$. On any subsequence with a limiting $d$, the true conditional terminal payoff is $u_i=2d_i+o(1)$, since the singleton contributions give $(Ap)_i/a$, and the conditional probability of a multiple quit is $O(D)$. Player $i$'s honest quitting share tends to $\theta_i=2(A^{-1}d)_i$. Quitting immediately pays $Q_i=o(1)$. Always waiting instead gives $2d_i/(1-\theta_i)+o(1)$: remove the honest $i$-singleton mass, which paid zero in this coordinate, with all joint quit probabilities contributing $o(1)$. Every behavioral deviation against stationary rivals is equivalent to a distribution of planned own quit dates, including infinity. The payoff from a deterministic date is a convex combination of the immediate-quit and always-wait payoffs, by the memoryless rival hazards. Its maximal terminal gain thus tends to
$$
                  \frac{2d_i\theta_i}{1-\theta_i}.
$$
At each fixed positive $\delta$, all players' rivals force absorption in bounded mean time uniformly against every behavioral deviation, so the worst Cesàro gain tends to its terminal counterpart as the horizon tends to infinity.

Choose a pair with $x\ge1/2$ and its larger discount share $d\in[x/2,x]$. For this player let $\theta=(2-x)/12+(x-d)/2$. Its gain $f(d)=2d\theta/(1-\theta)$ is concave on that interval since it is $2d/(1-(2-x)/12-x/2+d/2)-2d$. The endpoint values are
$$
 f(x/2)=\frac{x(1+x)}{5-x}\ge\frac16,\qquad
 f(x)=\frac{2x(2-x)}{10+x}\ge\frac17.
$$
The last inequality is equivalent to $(2x-1)(10-7x)\ge0$. Thus every relative rate vector incurs a maximal limiting gain of at least $1/7$. Give half the weight to one member of each pair and none to its partner. In the limit the two positive-weight players have $\theta=1/8$, so their gains equal $1/7$, while the others' gains vanish. Strictly positive discount vectors can converge to this configuration.

**Obstruction to the proof route.** The [one-fast-player test](essential-exit-actors.md) detects a discounted-to-terminal discrepancy for an essential quitter. The example above shows that choosing all relative rates jointly still cannot remove that discrepancy, even if the choice is informed by every collision reward. Its first-order algebra and the sharp bound are independent of those rewards. When pair joiners' rewards are nonnegative, the [coalition-face exclusion](coalition-face-test.md) also forces positive honest collision probability in every vanishing-regret sequence for this table. Every small discounted branch has collision probability tending to zero. A proof via discounts would have to find a branch with nonvanishing hazards or use more information to redesign the physical play. With all joint payoffs zero, for example, everyone quitting immediately is a separate exact equilibrium.

**General inverse-positive obstruction.** In any ordinary quitting game center each player's coordinate at its own solo level, let $A$ be the resulting singleton matrix and suppose every centered live payoff $c_i$ is strictly negative. If $A$ is invertible with every entry of $A^{-1}$ strictly positive, precisely the same proof gives a unique absorbing stationary discounted branch near the origin for every sufficiently small positive rate vector. Put $r_i=-c_i\delta_i$, set $d=r/\sum r$, and define $z=A^{-1}d,\ S=\sum z,\ \theta_i=z_i/S$. Exhaustion follows because $Av\ge0$ for a normalized nonzero limiting hazard vector implies $v=A^{-1}(Av)>0$. The limiting centered terminal payoff is $d_i/S$, and the limiting terminal regret is $(d_i/S)\theta_i/(1-\theta_i)$. On the compact simplex, $S$ is bounded above and each $\theta_i$ is bounded away from zero and, for at least two players, from one. At least one $d_i\ge1/n$. Thus even optimizing all relative rates leaves a strictly positive worst-player regret determined solely by the singleton matrix. The partner table evaluates its sharp constant.

An independent reader reconstructed the partner analytic branch, the unconstrained-deviation comparison and the sharp optimization. This is a paper proof without a computation or formalization.
