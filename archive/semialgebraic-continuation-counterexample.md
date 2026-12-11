# A bounded continuation path whose unique compact viable set is not semialgebraic

December 10, 2026. Research note for Formal Conjectures #7957.

The counterexample has ten actors. Nine are indexed by pairs of phases of two three-player quitting cycles. The tenth earns a premium whenever the two cycles occupy the designated phases together. Both cycles run on the same time axis. The joint continuation values recover the two phases, which determine the observer's entire future payoff. A section of that payoff has infinitely many corners. The proof below concerns the existence of exact viable sets in continuation-payoff space.

## The statement and the matrix

For a real zero-diagonal matrix $A$, a bounded continuation path consists of a bounded, nonnegative, locally absolutely continuous $v:[0,\infty)\to\mathbb R^n$ and a measurable rate $q$ such that, almost everywhere,

$$
q\in\Delta_n,\qquad q_i v_i=0,\qquad v'=v-Aq.
\tag{1}
$$

A nonempty compact set $K$ is viable if every point in $K$ starts a solution of (1) that stays in $K$ for all future time. A semialgebraic set may use arbitrary real coefficients and arbitrary finite Boolean combinations of polynomial inequalities. These are the definitions in the [previous certificate test](finite-bounded-path-certificates.md).

**Theorem.** There is a ten-by-ten integer zero-diagonal matrix admitting a bounded continuation path for which the unique nonempty compact viable set is not semialgebraic. The same failure occurs for a rational 22-player matrix with strictly negative within-block and strictly positive between-block singleton payoffs.

Take indices modulo three. Let $C_g$ give $g$ to the successor and $-1$ to the predecessor of its column index, with zero diagonal. Use nine actors $(i,j)$ and one observer $o$. For any strictly positive three-by-three table $R$ put

$$
A_{(k,l),(i,j)}=(C_2)_{ki}+(C_3)_{lj},\qquad
A_{(k,l),o}=-1,\qquad A_{o,(i,j)}=R_{ij},\qquad A_{oo}=0.
\tag{2}
$$

For the integer example take $R_{ij}=1+\mathbf1_{\{(i,j)=(0,0)\}}$. The diagonal of (2) vanishes. We will also prove that for **every** strictly positive $R$ the unique compact viable set is semialgebraic **if and only if** $R_{ij}=p_i+s_j$ for some vectors $p,s$.

## 1. Every bounded path has two forced marginal paths

For every time $t$, integration of $(e^{-t}v)'=-e^{-t}Aq$ and boundedness give

$$
v(t)=\int_0^\infty e^{-u}Aq(t+u)\,du.
\tag{3}
$$

If $v_o(t)=0$, positivity of $R$ forces all future joint-actor rates to vanish almost everywhere. Then (3) makes every joint actor's value at $t$ equal to $-1$. Thus $v_o$ is strictly positive at all times and $q_o=0$ almost everywhere.

Write $r_i=\sum_j q_{ij}$ and $c_j=\sum_i q_{ij}$. Define $x(t),y(t)$ by the discounted integrals (3) of $C_2r$ and $C_3c$. They are bounded, locally absolutely continuous and satisfy $x'=x-C_2r$, $y'=y-C_3c$. Linearity and the column sums give

$$
v_{ij}=x_i+y_j,\qquad \sum_i x_i=1,\qquad \sum_j y_j=2.
\tag{4}
$$

The smallest joint value is $\min x+\min y$. It is nonnegative everywhere and zero almost everywhere, since some joint actor is used. It is therefore zero everywhere by continuity. The marginals are supported on the respective minimizers almost everywhere.

We must prove that the two separate minima are zero. Fix either factor, write its value as $u$, its marginal as $d$, its parameter as $g$, and $m=\min_i u_i$. The minimum is locally absolutely continuous. On $\{m<0\}$ there are at most two tied minimizers because $\sum u_i=g-1>0$. Two tied minima, say $i,i+1$, must have equal derivatives almost everywhere on their tie set. This is the elementary fact that the derivative of an absolutely continuous real function vanishes almost everywhere on each level set, applied to $u_i-u_{i+1}$. The only possible rates are $d_i,d_{i+1}$. Equality of their instantaneous receipts would give $-d_{i+1}=g d_i$, impossible for nonnegative rates summing to one. With finitely many pairs the negative minimum is unique almost everywhere on $\{m<0\}$. There its rate is pure, and zero diagonal gives $m'=m$. On every negative component the integrating factor makes $e^{-t}m(t)$ constant. Continuity rules out a finite right endpoint, and boundedness rules out an infinite one. Hence each factor minimum is nonnegative. Their sum is zero, so both are zero at every time.

The projection in §1 now has a separate [Lean check of the marginal minimum argument](two-clock-marginal-minimum-lean-scope.md). It starts from the three-coordinate marginal equations and proves nonnegativity on the full nonnegative time axis.

## 2. A three-player factor is a rotation with a prescribed speed

For $g>1$ let $B_g$ be the boundary, relative to its affine plane, of the triangle $\{u\ge0:\sum_i u_i=g-1\}$. The preceding step places each factor in $B_g$, with rates supported on zero coordinates. On the interior of the edge $u_i=0$ only actor $i$ can be active. While that edge is followed, $u_{i+1}'=u_{i+1}-g<0$ and $u_{i-1}'=u_{i-1}+1>0$. Its next vertex is reached in finite time.

At a vertex with $u_{i+1}=g-1$, the other two coordinates are zero. On a short interval to the right $u_{i+1}$ stays positive. If $u_i$ were positive anywhere on that interval, on its open component the only possible active index would be $i-1$. This gives $u_i'=u_i-g$ with zero value at the component's left endpoint, a contradiction. Thus $u_i$ stays zero locally. Its zero derivative gives $d_{i-1}=0$, hence $d_i=1$ almost everywhere there. This proves uniqueness at the vertex, including when it is the initial value. From this vertex the edge at elapsed time $s$ has coordinates

$$
u_i=0,\qquad u_{i+1}=g-e^s,\qquad u_{i-1}=e^s-1,\qquad 0\le s\le\log g.
\tag{5}
$$

The next phase relabels $i$ as $i+1$. The three edges, including the switch rule, specify a rotation of period $3\log g$. They parametrize $B_g$ homeomorphically by phase modulo that period. In particular both marginals of $q_{ij}$ are point masses almost everywhere. A probability matrix with such marginals puts all its mass on their one common cell. This conclusion covers arbitrary measurable rates.

## 3. Every bounded path is dense in the same graph

Write $a=\log 2$, $b=\log 3$. Let $I(\theta)$ and $J(\phi)$ denote the current phase labels with their cyclic schedules of leg lengths $a,b$, respectively. Use right-continuous labels at the finitely many switches on compact time intervals. Let $X(\theta)\in B_2$ and $Y(\phi)\in B_3$ have the phase coordinates in (5). Equations (2) and (3) force the observer value to be

$$
H_R(\theta,\phi)=\int_0^\infty e^{-u}R_{I(\theta+u),J(\phi+u)}\,du.
\tag{6}
$$

Conversely, for every pair of starting phases, let time advance in both factors at unit speed and put all rate on their current cell. Use joint values $X_i+Y_j$ and observer value (6). The joint stocks are nonnegative and the active stock is zero. Formula (6) shifted in time is locally absolutely continuous with derivative $H_R-R_{I,J}$ almost everywhere, by the fundamental theorem of calculus for its discounted tail. The observer's value is positive and its rate is zero. This verifies (1) and covers all initial points of the graph.

The function (6) is continuous in both phases. For converging phases, their labels stabilize at almost every future $u$ since the limit schedules have only countably many switch times. Dominated convergence applies with bound $e^{-u}\max R$. The phase ratio $a/b$ is irrational, since a rational ratio would give $2^h=3^k$ for positive integers $h,k$. Every forward orbit is dense in the product of phase circles. Indeed, restricting to the successive visits to any fixed phase of the first factor yields the irrational rotation by $3a$ modulo $3b$ in the second factor. The elementary density fact follows, for example, by pigeonholing multiples modulo one to obtain arbitrarily small nonzero rotations, whose successive forward multiples form arbitrarily fine nets in either orientation.

Consequently all bounded paths have the same compact closure $\Gamma_R$, the image of the phase torus under $(\theta,\phi)\mapsto ((X_i(\theta)+Y_j(\phi))_{ij},H_R(\theta,\phi))$. It is viable by the explicit construction. Any nonempty compact viable $K$ contains a path and its closure, and every point of $K$ starts a bounded path, so $K=\Gamma_R$. All stocks of the two factors can be recovered from this graph by affine formulas,
$$
x_i=(\textstyle\sum_j v_{ij}-2)/3,\qquad y_j=(\textstyle\sum_i v_{ij}-1)/3.
\tag{7}
$$
Thus $\Gamma_R$ is indeed a graph over the two triangles' boundaries, even in the original ten payoff coordinates.

## 4. A section with infinitely many corners

Define the cyclic mixed difference
$$
D_{ij}=R_{ij}-R_{i-1,j}-R_{i,j-1}+R_{i-1,j-1}.
\tag{8}
$$
Suppose $D_{ij}\ne0$. Fix the first factor at the beginning of its $i$ phase at time zero. Start the second factor an elapsed time $\phi\in(0,b)$ into its $j$ phase. Write $H(\phi)$ for (6) on this section. The future switches of the second factor are at $t_k=kb-\phi$, $k\ge1$. As $\phi$ increases, each boundary moves left with unit speed. Define
$$
L_k(u)=e^{-u}\bigl(R_{I(u),j+k}-R_{I(u),j+k-1}\bigr),
$$
using the chosen first-phase origin and cyclic indices. The right derivative of $H$ is $\sum_{k\ge1} L_k(t_k-)$, and the left derivative is $\sum_{k\ge1} L_k(t_k+)$. To verify the right formula directly, compare $\phi$ and $\phi+h$ with $h>0$ smaller than $b$, $t_1$ and the distance to the end of the open phase. Only disjoint intervals $[t_k-h,t_k)$ change their second label. Their contributions to the increment are the integrals of $L_k$ on those intervals. The left formula follows by using $[t_k,t_k+h)$ for the backwards difference. In both cases the absolute difference quotient contributed by interval $k$ is bounded locally by $2\max R\,e^{-kb+\phi+|h|}$, summable in $k$. Each one-sided limit therefore commutes with the sum even when far-future switches come arbitrarily close together.

For each positive integer $m$ put $n=\lceil ma/b\rceil$ and retain it when
$$
\phi_m=3nb-3ma\in(0,b).
\tag{9}
$$
The irrational rotation by $a/b$ visits the interval $(2/3,1)$ of fractional parts infinitely often, producing infinitely many distinct such $\phi_m$. Now $t_{3n}=3ma$, an upward phase change $i-1\to i$ of the first label at the exact instant of a change $j-1\to j$ of the second. No other $t_k$ is a first-factor boundary. Indeed $kb-\phi_m=\ell a$ would imply $(k-3n)b=(\ell-3m)a$, so irrationality forces $k=3n$ and $\ell=3m$. The one-sided derivative difference is exactly
$$
H'_+(\phi_m)-H'_-(\phi_m)=-e^{-3ma}D_{ij}.
\tag{10}
$$
For the specified integer example $D_{00}=1$, so this difference is $-2^{-3m}$, nonzero for every selected $m$. For example $m=3$, $n=2$ has $e^{\phi_m}=3^6/2^9=729/512\in(1,3)$ and jump $-1/512$.

The open second edge has the affine stock parameter $z=e^\phi\in(1,3)$ by (5). If $\Gamma_R$ were semialgebraic, substitute the fixed first stock and the second stock $(0,3-z,z-1)$ in the appropriate cyclic order into its joint coordinates from (4), leaving the observer coordinate free. This affine substitution in a semialgebraic set gives a semialgebraic graph of the continuous function $z\mapsto H(\log z)$. The logarithm does not enter the defining polynomial formulas.

A continuous semialgebraic function on a real interval is differentiable except at finitely many points. One elementary proof is to discard identically zero polynomials from a finite sign description of its graph. At each graph point at least one remaining polynomial vanishes, since otherwise all signs would be constant in a ball. Thus their product vanishes on the graph. Remove factors depending only on $z$ outside their finitely many zeroes and use the square-free product of the remaining distinct irreducible factors. As a polynomial in the vertical variable over $\mathbb R(z)$, this product is separable in characteristic zero. Away from finitely many zeroes of its leading coefficient and discriminant every root is simple. The implicit function theorem and continuity of the chosen root make the function differentiable there. This also covers real, nonrational coefficients. Since $e^\phi$ is smooth with nonzero derivative, (10) contradicts this finiteness. No compact semialgebraic viable set exists.

If every $D_{ij}$ is zero, each row's difference from the preceding row is constant across columns. Telescoping gives $R_{ij}=p_i+s_j$. Conversely that form makes all mixed differences zero. In this case (6) is affine in the factor stocks. Indeed $C_g$ is invertible since $\det C_g=g^3-1$, so the discounted future marginal occupation vectors are $C_2^{-1}x$ and $C_3^{-1}y$ by definition. The observer value is $p^\mathsf{T} C_2^{-1}x+s^\mathsf{T}C_3^{-1}y$. The graph over the nine edge products is a union of nine compact polytopes. This proves the classification for all positive tables.

For the integer example there is also a direct check in the affine stock coordinate. Set $w=e^{-u}$ so discounted mass becomes ordinary length in $(0,1]$. When the first label begins phase zero, its future zero-phase set in $w$ is
$$
E=\bigcup_{m\ge0}[2^{-(3m+1)},2^{-3m}].
$$
Let $F(w)$ be the length of $E\cap[0,w]$. For $1<z=e^\phi<3$, the observer premium on the section is
$$
F(1)-F(z/3)
+\sum_{n\ge1}\left[F(z/3^{3n})-F(z/3^{3n+1})\right].
$$
Here the first interval for the second zero phase is $[z/3,1]$ and the later intervals are $[z/3^{3n+1},z/3^{3n}]$. The function $F$ is 1-Lipschitz. Its right slope minus its left slope at $2^{-3m}$, $m\ge1$, is $-1$. For a retained $m$ in (9), the stock $z_m=3^{3n}/2^{3m}$ makes exactly one moving endpoint a switch of $E$, by uniqueness of prime factorization. The summable Lipschitz bounds for the terms allow both one-sided slopes to pass through the series. Their difference at $z_m$ is exactly $-3^{-3n}$. In particular the integer example has infinitely many corners at rational positions on a straight section of the payoff set. At $z=729/512$ the jump in the $z$ coordinate is $-1/729$, consistent with the jump in the $\phi$ coordinate in (10).

## 5. Benchmark games and the strict sign restriction

| Game | Check |
| --- | --- |
| Original eight-player game | Its three-coordinate reduction gives $+1/2$ to the successor and $-1/4$ to the predecessor. The triangle boundary has sum $1/4$. At a vertex the prescribed volunteer moves the beneficiary at rate $-1/4$ and the harmed player at $+1/4$. The three segments lift to a compact rational viable set. |
| Synchronized eight-player game | Its two independent marginal cycles have no joint observer. The product of their triangle boundaries, scaled by $1/2$ in each factor, is a viable union of nine rational rectangles. Irrational periods alone allow a semialgebraic certificate. |
| Earlier ten-player ring | Its four-coordinate reduction has column sum $1/4$, pays $+3/4$ to the opposite vertex and $-1/4$ to each neighbor. A bounded path has total stock $1/4$. At a positive time with mixed-parity zeros, reverse time briefly and use only the columns of those zeros. Two adjacent zeros lose weighted stock at rate at least $1/4$ from zero, and for three consecutive zeros the weights $(1,5,1)$ give receipt $-1/2$ on each allowed column. Both possibilities violate nonnegativity. The parity containing zeros must therefore be constant on the connected positive time axis. The other parity's sum satisfies $Y'=Y+1/2$, violating boundedness. The previous analytic mesh obstruction already rejects 128 cells in the reduced coordinates. |
| New ten-player game | It admits a bounded path for every initial phase pair. The sole compact viable set is semialgebraic exactly for an additive observer table. Giving the observer one extra unit in cell $(0,0)$ violates that criterion. |

The former [eight- and ten-player reductions](bounded-path-tests-after-block-failure.md) and [synchronized eight-player calculation](finite-bounded-path-certificates.md) give the matrices and their lifts. A second eight-player benchmark in the former notes has all reduced off-diagonals negative and already fails the nonnegative endpoint condition.

For the strict sign restriction, apply the [pair embedding, §2](bounded-path-tests-after-block-failure.md#2-exact-reduction-for-dense-two-block-games) to the specific integer matrix $A/6$. All its off-diagonal entries are strictly below one since those of $A$ are at most five. Scaling a matrix scales continuation payoffs by the same positive constant. For a ten-dimensional reduced input, the embedding uses ten pairs in the first block and one pair in the second, hence 22 players. Every bounded lifted path has equal values within pairs, zero value on the last pair, and projects to a reduced path by multiplying a first-block representative's value by three. Conversely the lift divides first-block values by three, assigns $q_p/6$ to each member of first-block pair $p$, and puts rate $1/3$ on each last-block actor. These linear maps are inverse on the subspace containing every bounded path. A compact viable set upstairs therefore gives one downstairs, and semialgebraicity is preserved by substitution in the linear embedding. This transfers the counterexample to the strictly signed class.

## 6. Scope, failures, and pickup

- Taking the closure of a bounded orbit always gives a compact viable set here. Taking its semialgebraic envelope fails in the example since every admissible initial observer payoff is already uniquely determined by the two phases. A larger fiber adds a point with no bounded future. A smaller closed set loses the dense orbit.
- Irrational periods alone did not defeat semialgebraic certificates in the eight-player product. A readout additive in the two current labels also fails to defeat them. The exact obstruction is a nonzero mixed difference in (8). Truncating the integral at any fixed time sees only finitely many switches, so finite truncations cannot prove the infinite-corner result.
- The full-payoff semialgebraic certificate test remains a sound sufficient condition. It is incomplete already for ten-player integer matrices. This result does not rule out finite descriptions in other coordinates, finite acceptance by other methods, or approximate certificates. Here the clocks, the joint label rule and the integral give such a finite symbolic description.
- There is one active joint actor at almost every time in the unlifted example, with finitely many switches on every bounded operational time interval. The cumulative absorption clock $1-e^{-t}$ and the active zero payoff give the continuous-equilibrium interpretation, including the right derivatives at switches. A finite repetition of phases with positive remaining survival fraction would yield a common positive operational period for both factor clocks. A last positive-length phase consuming all remaining mass would force an eventually constant active actor. Neither can occur. This strengthens the [previous finite-period example](finite-bounded-path-certificates.md) to single-actor phases. The source question follows Example 5.7, and its right-derivative incentives are Definition 4.13. [Ashkenazi-Golan, Krasikov, Rainer and Solan](https://link.springer.com/article/10.1007/s10107-022-01807-6)
- The ordinary, independently randomized, all-sufficiently-long-horizons Nash payoff question in #7957 remains open in this campaign. A next approach is to certify just the coordinates that determine incentives, recover passive values from their future receipts, and prove uniform approximation for the recovered coordinates. The new example gives an exact test for such a proposed method, including nonadditive receipts.

## Verification and reproduction

Independent paper reviews reconstructed the marginal minimum argument, the forced switch at a vertex, the unique viable graph and the mixed-difference classification. The old ten-player ring rejection was rechecked analytically, including its finite 128-cell bound.

The [Lean source](ObserverSwitchCorner.lean) proves the exact discounted mass of the overlap of two half-lines, the unequal one-sided derivatives at a crossing even after a differentiable background is added, differentiation of a series at a point under a summable bound on nearby secant slopes, and the uniqueness of a displacement of the $\log 2$ and $\log 3$ integer grids. The [second Lean file](ObserverSectionSeries.lean) now constructs the full clipped dyadic integral series on the affine section, proves its exact slope jumps and proves that infinitely many corners lie in the open interval. The identification with the game's observer payoff, the game reduction, the density and semialgebraicity arguments, and their assembly are paper proofs. The [series verification record](observer-section-series-verification.md) gives exact scope, transitive axioms, resource usage and reproduction. The [final replay](observer_switch_corner_replay.jsonl) used Lean 4.33.1 and mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`. The transitive axioms of the five audited declarations are `propext`, `Classical.choice` and `Quot.sound`.

From this note's directory, the lightweight commands are

~~~sh
python3 -B check_observer_witness.py
python3 -B check_bounded_path_mesh.py
python3 -B replay_lean.py --project $FC_PROJECT --source ObserverSwitchCorner.lean --log /private/tmp/fc7957-observer-verify.jsonl
~~~

The Python checks ran serially with a combined 10-second CPU and 15-second wall limit. The new script builds (2), checks diagonal, extrema, and harmful columns, and calculates the slope jumps of a finite 32-period section at ten rational corners with $1\le m\le32$. The first is $729/512$, with stock-coordinate jump $-1/729$. Equations (8)–(10) establish the infinite result. The older checker replays the eight-player rational mesh samples, endpoint checks, and principal supports. The ten-player ring conclusion uses the analytic rejection proof in the benchmark table and linked notes.

The successful Lean replay used one compiler worker, a 55-second CPU cap, 75-second wall cap and a 2,200 MB Lean allocation limit. The final compiler consumed 1.305 CPU seconds. All seven compiler process groups exited. No solver or proof server was started for this investigation.
