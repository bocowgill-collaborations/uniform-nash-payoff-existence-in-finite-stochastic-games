# The set of matrices admitting a bounded continuation path is not semialgebraic

Fix the definition of a bounded continuation path in the [ten-player counterexample](semialgebraic-continuation-counterexample.md). Let $\mathcal V_n$ be the set of zero-diagonal real $n$-by-$n$ matrices for which a path exists from **some** nonnegative initial stock. Existence of a compact semialgebraic invariant for an individual matrix is a separate question.

**Theorem.** $\mathcal V_{18}$ has a two-parameter rational affine section whose free-start acceptance region is the hypograph of a continuous function with infinitely many corners. Already $\mathcal V_{12}$ has such a section parametrized by rational functions. For both dimensions no semialgebraic predicate in the entries agrees with the existence question even just on rational matrices. The obstruction also occurs within strictly signed two-block games.

## An affine family with a fixed pair of clocks

Start with the nine ordinary actors $(i,j)$ that control a $C_2$ clock $X$ and a $C_3$ clock $Y$, together with three more actors that control a copy $Z$ of the $C_3$ clock. See [the marginal and edge proofs](semialgebraic-continuation-counterexample.md). Each ordinary column pays twice the usual receipts to the actors of its own family and pays the other family zero. The clock coordinates below use the original, undoubled stock scale. Add four observers and guards $a,b$, for 18 actors in all. The rows of all clock actors are zero on every special column. With $Q_A,Q_B$ the total rates of the nine and the three, respectively, specify the two guard rows by
$$
(Aq)_a=Q_A-Q_B-q_b-\sum_o q_o,\qquad (Aq)_b=Q_B-Q_A-q_a .
$$
All observer rows are zero on special columns. The diagonal is zero. The bounded discounted-tail identity $v(t)=\int_0^\infty e^{-s}Aq(t+s)\,ds$ shows that the sum of guard stocks is the negative integral of the total special rate. Thus both guard stocks vanish identically, all special rates vanish almost everywhere, and the guard equations give $Q_A=Q_B=1/2$. Normalizing the two families separately makes each clock run at unit speed. This reasoning allows every measurable simplex rate and an arbitrary starting stock. In particular the $Y$ and $Z$ phases have a fixed relative shift while $X$ and $Z$ run densely on their phase torus.

Fix $1<z<3$ and $0<c<1$. Write $H(X,Y)$ for the discounted occupation of joint label $(0,0)$ from the phases of $X,Y$, and $D=32(3-X_1-Z_1)$. Specify the four observer stocks
$$
D-Y_0,\qquad D+Y_2-(z-1),\qquad D-Y_2+(z-1),\qquad D+H(X,Y)-c .
$$
To specify the rows explicitly, replace a constant by that receipt on each ordinary column, $X_k$ and $Y_l$ by $2(C_2)_{ki}$ and $2(C_3)_{lj}$ on a joint column $(i,j)$ and zero on a copy column, and $Z_l$ by $2(C_3)_{ls}$ on a copy column $s$ and zero on a joint column. Replace $H$ by $2{\bf1}_{i=j=0}$ on a joint column and zero on a copy column. Discounted integration gives precisely the displayed stocks. Every entry of this matrix is affine in $(z,c)$ with integer coefficients.

At the simultaneous phase-zero vertices $p$ of $X,Z$, the peak coordinates satisfy $X_1=1,\ Z_1=2$, so $D=0$. The closure of every candidate bounded path reaches $p$ by irrationality of $\log2/\log3$. The observed functions are continuous in the phases, and the $Y$ phase is determined by the $Z$ phase and its fixed shift. Hence the first three observer inequalities force $Y_0=0$ and $Y_2=z-1$ at $p$. Since $\sum Y_l=2$, the whole $Y$ stock is $(0,3-z,z-1)$. This is the unique open phase-zero-edge stock with elapsed time $\log z$. The fourth observer imposes $c\le H(0,\log z)$.

Conversely let $c\le H(0,\log z)$ and choose the shift of $Y$ relative to $Z$ to give that stock at $p$. Let $d_X,d_Z$ be circular time distances to the corresponding vertices. The [peak and Lipschitz bounds](reverse-viability-observer.md#an-integer-construction-with-a-second-copy-of-one-clock) give
$$
D\ \ge\ (64/3)(d_X+d_Z),\qquad
|H(X,Y)-H(0,\log z)|\ \le\ 4(d_X+d_Z).
$$
Each $Y$ coordinate changes at speed at most 3, so its deviation from the selected value is at most $3d_Z$. Thus all four observer stocks are nonnegative everywhere on this orbit. Put half of the rate on the current joint actor and half on the current copy actor, with zero special rates. The clock stocks, four discounted observer stocks, and zero guard stocks give the required bounded path. This proves the exact free-start criterion. A fifth observer with stock $D-H(X,Y)+c$ replaces the hypograph by the equality graph.

The [straight-section calculation](semialgebraic-continuation-counterexample.md#4-a-section-with-infinitely-many-corners) gives infinitely many distinct rational $z_m=3^{3n}/2^{3m}\in(1,3)$ at which $H(0,\log z)$ has right minus left derivative $-3^{-3n}$. Both $H$ and $1-H$ are strictly positive, since an orbit enters the interiors of the designated label pair and of its complement. The restriction $0<c<1$ retains the entire graph.

## Twelve actors by varying one clock

In the nine joint-actor construction keep $C_2$ and replace $C_3$ by a three-actor clock of column sum 2. Column $j$ gives $2+h_j$ to the successor, $-h_j$ to the predecessor, and zero to itself, with
$$
h_0=\frac{2}{t-1},\qquad h_1=\frac{2t}{9-t},\qquad h_2=1,\qquad 2<t<3 .
$$
The joint receipts are the usual sums of the two clock entries and are zero on the three special columns. Add one observer and two guards with rows $(Aq)_a=-q_b-q_o$ and $(Aq)_b=-q_a$, and zero observer receipts on all special columns. Against a joint column $(i,j)$ give the observer $32(3-(C_2)_{1i}-C_{1j})+{\bf1}_{i=j=0}-c$, where $C$ is the variable clock. Thus its stock is $D+H-c$ with $D=32(3-X_1-Y_1)$. These rational functions send rational $(t,c)$ to rational matrices.

The guards again force all special rates to vanish. The proof that each marginal minimum equals zero uses only positive column sums and strictly opposite signs across an adjacent pair of possible active indices. On any negative minimum there is a unique minimizer almost everywhere, so $m'=m$ there, contrary to boundedness. The vertex rule also persists. At a vertex with stock 2 at $j+1$, that stock stays positive locally. On any open component where $Y_j$ became positive the only possible active actor would be $j-1$, giving $Y_j'=Y_j-(2+h_{j-1})$ from zero, impossible. Thus $Y_j=0$ and its derivative forces rate $j$ alone. During this leg the predecessor stock increases from zero as $h_j(e^s-1)$ and the successor stock decreases from 2 by the same amount. The leg lengths are consequently $\log t,\log(9/t),\log3$. The period stays $3\log3$. The irrational-density argument applies for every $t$.

For these parameter values $4/7<h_j<2$. From the beginning of phase zero the peak deficit in coordinate 1 is at least $(4/7)$ times the circular distance on both incident edges, by integrating the corresponding coordinate speed. On the opposite edge the deficit is 2 and the maximum distance is $(3/2)\log3$. The same $(4/7)$ bound holds for $X$. All switch gaps exceed or equal $\log2$ in both factors, so changing a phase by circular distance $d$ changes $H$ by at most $4d$. For a displacement of magnitude $u\le(\log2)/2$, the changed future times lie in strips of width $u$ adjacent to switches and their discounted lengths sum to at most $ue^u/(1-1/2)\le4u$. Subdivide a longer arc. These bounds give $D\ge(128/7)(d_X+d_Y)$, sufficient to dominate the variation of $H$. The density and nonnegativity argument now shows that the matrix admits a path exactly for $c\le H_t$, where $H_t$ is the overlap from the simultaneous phase-zero vertices.

Use the dyadic occupation primitive
$$
F(w)=\bigl|[0,w]\cap\bigcup_{m\ge0}[2^{-(3m+1)},2^{-3m}]\bigr|.
$$
The variable clock uses label zero on $[3n\log3,3n\log3+\log t]$ in ordinary time. Changing to discounted length gives
$$
H_t=\sum_{n\ge0}\bigl[F(27^{-n})-F(27^{-n}/t)\bigr].
$$
This converges uniformly. At $t=8^m/27^n\in(2,3)$ the moving endpoint of term $n$ is $8^{-m}$. No other moving endpoint is a dyadic switch, by uniqueness of prime factorization. At $8^{-m}$ the right slope of $F$ is zero and its left slope is one. Since $27^{-n}/t$ decreases with $t$, the right minus left slope of $H_t$ is $27^{-n}/t^2$. The termwise one-sided computation follows from the summable local secant bounds $27^{-n}/4$. Irrational rotation of $m\log 8/\log27$ modulo one gives infinitely many distinct such $t$ by taking $n=\lfloor m\log8/\log27\rfloor$ when the fractional part belongs to $(\log2/\log27,\log3/\log27)$. For example $t=64/27$ has slope jump $27/4096$. As before $0<H_t<1$.

## Rational inputs and what finite tests remain possible

Suppose a semialgebraic predicate in the matrix entries agreed with free-start bounded-path existence on rational matrices. On either parameter rectangle its pullback is semialgebraic and agrees on rational parameter pairs with the indicated hypograph. Clear the positive parameter denominators. At each real point on the continuous boundary graph every neighborhood contains rational parameter pairs on both strict sides. Hence at least one nonzero polynomial in a sign description of the pullback vanishes at that point. Their product vanishes on the entire boundary graph. A continuous univariate graph contained in the zero set of a nonzero bivariate polynomial has only finitely many points of nondifferentiability on its domain. Indeed, remove factors in the horizontal coordinate away from their finitely many roots, take the square-free product over the rational function field in that coordinate, and apply the implicit function theorem away from the finitely many leading-coefficient and discriminant zeros. This contradicts the displayed corners. The argument permits arbitrary real coefficients.

The contradiction also excludes a fixed semialgebraic predicate $S$ agreeing on all **integer** matrices. Consider the semialgebraic set of matrices $A$ for which $rA\in S$ for all sufficiently large real $r$. On a rational matrix $A$, the one-variable semialgebraic predicate $rA\in S$ is eventually constant; its eventual truth is therefore determined by the unbounded sequence of positive integer multiples clearing the denominators of $A$. Positive scaling preserves path existence by scaling stocks. The new predicate would agree on every rational matrix, which has just been ruled out.

The twelve-actor family extends to every $n\ge12$. Give each additional actor a zero row and put a $-1$ in guard $a$'s row of its column, with zeros elsewhere in that column. The summed guard equation forces all the extra rates to vanish. The new stocks are zero and the old bounded paths extend in both directions of the equivalence.

On each rectangle all matrix entries stay uniformly bounded. Multiply by a single sufficiently small positive rational constant so that every off-diagonal entry is less than one. The [pair embedding](bounded-path-tests-after-block-failure.md#2-exact-reduction-for-dense-two-block-games) preserves existence in both directions and depends affinely on the scaled entries. It gives the same impossibility within the class of strictly negative within-block and strictly positive between-block off-diagonals, in every even dimension $2n+2\ge26$. Positive multiplication also preserves the strict sign class, so the integer observation applies there.

A fixed first-order formula over ordered real fields, including a bounded-format real certificate checked by polynomial inequalities, defines a semialgebraic set by quantifier elimination. No such formula decides this question for all rational inputs in these dimensions. Whether a terminating algorithm using unbounded discrete work can decide free-start existence remains open. The earlier unbounded sequence of finite rejection tests remains valid. These results concern the bounded-path route to equilibrium. They do not disprove or resolve FC #7957.

**Verification.** Separate paper reconstructions checked the affine phase pinning, the two strict sides in the rational-input argument, and the twelve-actor variable-clock switch lengths, peak bounds and termwise derivatives. The positive-jump parameters are dense throughout $(2,3)$ by the same irrational rotation. The proofs in this note are analytic. No numerical search or formal verification of the parameter-locus theorem was used.

**Failed shortcuts.** Varying the initial phase in a single viable matrix changes a payoff section but says nothing about which matrices admit *some* path. The calibrated copies and the unequal-leg construction both put the parameter into actual matrix entries. Using only the equality $c=H_t$ would give no rational data on the boundary without a separate arithmetic theorem about $H_t$. The hypograph has dense rational points on both strict sides, which is sufficient. Changing one leg length without compensating on another can change the entire period and lose irrational density at special parameter values. The product of the three leg multipliers stays exactly 27 in the twelve-actor proof.
