# A history-dependent uniform equilibrium with no stationary approximation

The equal-weight proportional-winner game with singleton table
$$
 A=\begin{pmatrix}0&-102&1&100\\-1&0&-200&2\\200&-1&0&-1\\-2&1&-2&0\end{pmatrix}
$$
has an exact terminal-payoff equilibrium alternating the pairs $12,34$. Each pair mixes independently on its scheduled dates. Every player can quit on every date. This profile works for every sufficiently long horizon for each accuracy, and the payoff vector is its expected vector of terminal prizes from the starting phase. The same terminal profile works for arbitrary bounded live rewards. At live reward $-1$ for each player, the [stationary and certain-quitter exclusions](four-luce-unanchored-path.md) and the [collision necessity proof](luce-path-required-collision.md) apply. The table therefore illustrates how the ordinary Nash existence question can require both time dependence and simultaneous moves.

## The physical comparisons

For each player $i$, let $j$ be her scheduled partner and $k,l$ the opposite pair. For odds $x_b>0$ an active player quits with probability $x_b/(1+x_b)$. Abbreviate $a=-A_{ij}>0,\ x=x_j,\ y=x_k,\ z=x_l,\ Y=A_{ik},\ Z=A_{il}$, and put
$$
 h=(1+y)(1+z),\qquad b=Yy+Zz+(Y+Z)yz/2 .
$$
A player who quits in her scheduled phase receives $V=-ax/(2(1+x))$. If $W$ is her value in the opposite phase, waiting in her own phase yields $(-ax+W)/(1+x)$, so exact indifference requires $W=ax/2$. Waiting in the opposite phase returns $(b+V)/h$. The four equalities are therefore exactly $f_i=0$, where
$$
 f_i=\tfrac12 ax\{h+1/(1+x)\}-b .
$$
On this zero set, the remaining action inequality, which allows the player to quit in the opposite phase, is
$$
 P_i=3ax\{h-1/(1+x)\}-(Y+Z)yz\ \ge0 .
$$
Indeed the opposite-phase quit has numerator $Yy/2+Zz/2+(Y+Z)yz/3=b/2+(Y+Z)yz/12$ over denominator $h$. Substitute $W=ax/2$ and the equation for $b$ into the difference $h(W-Q)$ to obtain $P_i/12$.

## Rational existence certificate

In player order $1,2,3,4$, let $c$ have rational coordinates
$$
 (0.616448599477,\ 1.919511109888,\ 0.01665374299954,\ 101.122840280244).
$$
Let $r=10^{-7}$, use the maximum norm and write $M=Df(c)^{-1}$. The [rational checker](four_luce_two_phase_certificate.py) verifies by fractions the following bounds on the entire closed box of radius $r$:
$$
 \|Mf(c)\|_\infty<r/50,\qquad
 \sup_u\|I-MDf(u)\|_\infty<1/100,\qquad
 (P_1,P_2,P_3,P_4)>(60000,520,1190,1)
$$
coordinatewise in the last test. For the derivative estimate, row $i$ has partner derivative $a[h+(1+x)^{-2}]/2$, opposite derivative in $y$ equal to $ax(1+z)/2-Y-(Y+Z)z/2$, its swapped counterpart, and zero own derivative. Rowwise variation in the first of these is bounded by $ar(4+y_c+z_c+r)/2$, using that $(1+x)^{-2}$ has Lipschitz constant 2 on the positive axis. In the second it is bounded by $r[a(1+z_c+x_c+r)+|Y+Z|]/2$, and likewise after swapping $y,z$. Multiplying these row-sum bounds by $|M|$ verifies the displayed norm bound. The passive margins use lower and upper box corners with signs respected. The script also checks $M Df(c)=I$. Reproduce with $\texttt{python3 four_luce_two_phase_certificate.py}$ from this directory. It uses only the standard library, three CPU seconds soft limit, four hard and a 1 MB file-size cap. The floating candidate search in [alternating_luce_test.py](alternating_luce_test.py) supplies no proof premise.

The map $u\mapsto u-Mf(u)$ is a contraction mapping this complete box into itself by the mean value inequality. Its fixed point has $f=0$ and all four passive margins are strictly positive. All odds in the box are strictly positive and finite. Thus the two physical actions satisfy the Bellman maximum equations at both phases for each player. Iterating these equations gives the unrestricted best-response bound: for each player at least one opponent has fixed positive quit probability in each two-date block, independently of that player's entire behavioral policy. The survival probability has a common geometric upper bound and the expected time until absorption is bounded under honesty and all unilateral deviations. The honest Bellman equalities therefore price the terminal payoffs, and the Bellman inequalities upper bound every deviation. At horizon $N$ the error in replacing any average by its terminal payoff is bounded by the payoff range times the expected absorption time divided by $N$, including any bounded transition-date reward. Absorbing initial states have their own fixed payoffs. The strict passive margins and local contraction also persist for a sufficiently small perturbation of the singleton table under the same equal-weight rule.

A separate reviewer reconstructed the active equalities and the inactive inequalities from coalition payoffs. The rational calculation certifies this particular root and box; universal existence for all four-player proportional games remains open.
