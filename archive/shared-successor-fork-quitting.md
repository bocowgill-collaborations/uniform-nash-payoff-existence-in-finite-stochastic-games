# A four-player quitting game with two players harmed by the same successor

## Statement

Label four players $a,b,c,d$. Center each coordinate at its owner's solo payoff. The first two players benefit from each other's solo quits, are both harmed by $c$, and both benefit from $d$. Player $c$ benefits from $a,b$ and is harmed by $d$. Player $d$ is harmed by $a,b$ and benefits from $c$. The magnitudes of all twelve entries can vary independently, subject to those strict signs. Then a uniform Nash equilibrium payoff exists with independent behavioral strategies, arbitrary bounded live rewards, and arbitrary bounded simultaneous-quit rewards. The proportional-winner games in this class are particular cases.

Positive row scaling preserves payoff comparisons and scales tolerances by fixed positive factors. Scale the centered singleton rows so their values on nonnegative masses $(x,y,z,t)$ of $a,b,c,d$ are
$$
 -z+rt+sy,\qquad -z+Rt+Sx,\qquad
 ux+vy-t,\qquad z-Ux-Vy .
$$
All eight parameters are strictly positive. Interchange the first two players if needed so that $r\le R$. Define
$$
 \alpha=ru-U,\quad \beta=Rv-V,\quad
 \xi=s+rv-V,\quad \zeta=S+Ru-U,\qquad
 E=s-(R-r)v,\quad E'=S+(R-r)u .
$$
Thus $\xi=\beta+E$ and $\zeta=\alpha+E'$, with $E'>0$.

## Three-player schedules and the omitted player's price

If $\alpha>0$, schedule actors $a,c,d$ in repeating order. In one period normalize $c$'s unconditional first-absorption mass to one and give $a,d$ masses $1/U,1/r$, respectively. Multiply each successive period's masses by $Q=U/(ru)\in(0,1)$. Overall normalization is immaterial. For an active player, paying attention to the interval just after its own slot, the two subsequent nonzero receipts have zero weighted sum:
$$
 -1+r(1/r)=0,\qquad
 -(1/r)+u Q/U=0,\qquad
 -U Q/U+Q=0
$$
for $a,c,d$ respectively. Each receives its loss first and its gain second. Hence its honest continuation is nonnegative at every phase and equals zero at an own slot. The remaining player $b$ has only one negative singleton on this path, that of $c$. Its worst unnormalized suffix starts at a $c$ slot, in the sense that all its other suffixes are nonnegative if the complete period starting at $c$ is nonnegative. That period pays $-1+R/r+S Q/U=E'/(ru)\ge0$. The inequality at this worst slot implies all other inequalities, since the remaining two outcomes before the next $c$ give nonnegative $b$ receipts.

Similarly, if $\beta>0$ and $E\ge0$, use the order $b,c,d$ with within-period masses $1/V,1,1/R$ and period survival $Q=V/(Rv)$. The outsider $a$'s numerator over the period starting at $c$ is $-1+r/R+sQ/V=E/(Rv)\ge0$. The three owner equalities follow by interchanging labels in the preceding calculation.

An actor attempts at a prescribed slot with hazard equal to its mass divided by total remaining mass. Subdividing each slot into many small independent attempts by the same actor preserves every slot's absorption mass and its owner's indifference. Each player's intervening continuation payoff is between the two slot-boundary values. An unscheduled quit hence gains at most a fixed reward range times the maximum subslot hazard and such a gain can occur only once. Each deviator faces two or three other active actors, ensuring a fixed positive absorption probability per full period under every unilateral deviation. For a fixed subdivision the finite expected absorption time uniformly bounds the discrepancy between expected terminal and horizon-$N$ payoffs by $O(1/N)$. This proves the horizon-uniform Nash conclusion in both calendar cases. In Luce games the unsubdivided calendar even satisfies the exact terminal comparisons, because at each positive outsider singleton a joint quit dilutes that receipt and at each negative singleton the associated joint quit pays at most zero. [Calendar and subdivision proof](cyclic-interval-quitting.md)

## The degree reduction

Let $B$ be the displayed four-row singleton matrix. A nonzero homogeneous complementarity solution $v\ge0$, $Bv\ge0$, $v_i(Bv)_i=0$ would give the rare stationary alternative. Every column harms some rival, so it has at least two supported owners. Otherwise $B$ is $R_0$ and has a local complementarity degree $d(B)$, the Brouwer degree of $Bz^+-z^-$ at zero. The physical cube-normal-map calculation gives a uniform equilibrium if $d(B)\ne1$. A sole positive physical root, if present, is repaired by assigning an arbitrarily small extra stationary hazard to a rival that harms its owner; every row here has such a rival. Full planned-date and horizon comparisons for these two alternatives are given in the companion proof. [Physical alternative](cyclic-interval-quitting.md)

Here this four-dimensional local degree reduces to that of
$$
 M=\begin{pmatrix}\alpha&\xi\\ \zeta&\beta\end{pmatrix}.
$$
To see this, use the offset convention $w=h+B(x,y,z,t)^\top\ge0$ and require each active coordinate's slack to vanish. An arbitrarily chosen positive generic reduced offset $(H_a,H_b)$ can be realized as
$$
 H_a=h_a+h_d+r h_c,\qquad
 H_b=h_b+h_d+R h_c
$$
with $h_c,h_d$ sufficiently small and all four $h_i>0$. In every nonempty complementary support, an active twin requires $z>0$ by its row; an active $c$ requires $t>0$ by its row; an active $d$ requires at least one positive twin by its row. Thus every nonempty support includes $c,d$ and at least one twin. The two equalities there give $t=h_c+ux+vy$ and $z=Ux+Vy-h_d$. Substitution yields precisely the reduced slacks $(H_a,H_b)^\top+M(x,y)^\top$.

Conversely each nonempty complementary solution of the reduced game lifts via these formulas. Indeed one of its active rows gives $x+y\ge\min(H_a,H_b)/\max_{ij}|M_{ij}|$ if $M$ has any nonzero entry. Choosing $h_d$ below this bound times $\min(U,V)$ makes $z>0$, while $t>0$ automatically. If $M=0$ there is no such solution. A nonzero homogeneous solution for $M$ similarly lifts, now with $t=ux+vy$ and $z=Ux+Vy$ positive. Thus $B$ being $R_0$ implies $M$ is $R_0$.

On each support containing $c,d$, their principal pivot block is $\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)$ with determinant $+1$. Its Schur complement on the active twins is precisely their principal submatrix of $M$. Consequently corresponding regular preimages have the same Jacobian sign under the normal map; inactive coordinates contribute identity columns. The zero support contributes $+1$ for each positive offset. One may choose the reduced positive offset away from the finitely many lower-dimensional exceptional cones for the piecewise linear map, with $h_d,h_c$ as above. Since homogeneous $R_0$ maps are proper, these signed preimage counts give their degrees. It follows that $d(B)=d(M)$.

## The remaining parameters

By arbitrarily small reward perturbation one may first suppose $\alpha\ne0$ and $\beta\ne0$. The previous schedules settle $\alpha>0$, and also $\beta>0,E\ge0$. The other cases have $\alpha<0$.

If $\beta<0$ and some off-diagonal of $M$ is nonpositive, one row of $M$ is nonpositive. The image of the reduced normal map avoids any vector strictly positive in that row, so the degree of the $R_0$ map is zero. Otherwise both off-diagonals are positive. At any generic positive offset there are both singleton preimages, each having negative sign. There is one empty preimage of positive sign and at most one regular full-support preimage. If the full matrix is singular a generic offset avoids its image. The degree is at most zero in all cases.

If $\beta>0$ and $E<0$, one has $\xi<\beta$ and $\zeta>\alpha$. Choose $H_b>H_a>0$. At every nonnegative $(x,y)$ the second reduced slack exceeds the first by
$$
 (H_b-H_a)+(\zeta-\alpha)x+(\beta-\xi)y>0 .
$$
Consequently a complementary solution must have $y=0$. The empty preimage contributes $+1$ and the $a$-only preimage $x=-H_a/\alpha$ contributes $-1$. Both are regular and no other preimages occur. The resulting degree zero supplies the physical root. This exhausts the parameters. To recover $\alpha=0$ or $\beta=0$, perturb $U,V$ slightly, retain the strict sign pattern, and use a convergent subsequence of the resulting target vectors. The sup norm change in the physical reward table bounds the change in every honest and unilateral expected average uniformly in the horizon. Thus a single perturbed-game profile transfers at each tolerance.

## A four-player sign corollary

Suppose the harm graph is strongly connected, exactly one pair $a,b$ has two favorable reciprocal entries, and every other reciprocal pair has opposite strict signs. Orient an arc $i\to j$ when $i$ is harmed by a solo quit by $j$. Removing the favorable pair leaves an oriented complete graph minus its $a,b$ edge. Each of $a,b$ must have an incoming and an outgoing arc among $c,d$. If the two orientations are opposite, the four vertices form a directed Hamilton cycle. Its arcs are unreciprocated and the previous singleton is therefore favorable at every row. The cyclic-interval theorem applies. If their orientations coincide, relabel $c,d$ so that $a,b\to c$ and $d\to a,b$. Strong connectivity forces $c\to d$. This is precisely the fork just proved. The conclusion allows arbitrary joint-quit rewards.

An independent paper reviewer checked the triangle incidence sums, the outsider inequalities, the four-to-two dimensional degree calculation, the signs of the remaining degrees and the horizon transfer. The result does not select an equilibrium for every four-player sign pattern; in particular a mutually harmful reciprocal pair permits additional support comparisons and may spoil the omitted player's cycle. External priority has not been determined. No computation or Lean build was used.
