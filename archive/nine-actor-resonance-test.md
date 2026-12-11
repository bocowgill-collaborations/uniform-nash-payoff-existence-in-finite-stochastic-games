# A nine-actor resonance test for existence of a bounded continuation path

**Theorem.** There is a rational affine three-parameter family \(M(g,h,c)\) of zero-diagonal \(9\times9\) matrices, \(g,h>1\), with the following exact test for existence from some initial stock. Write \(a=\min(g-1,h-1)\). If \(\log g/\log h\) is irrational, a bounded path exists exactly for \(c\le0\). Otherwise write \(g=b^m,\ h=b^n\) for \(b>1\) and coprime positive integers \(m,n\). A bounded path exists exactly for
\[
 c\le c_{\max}(g,h)=\min\{a,b^{3/2}-1\}.
\]
In particular a bounded rational affine line of nine-actor matrices indexed by \(0<t<1\) accepts exactly \(t=2^{-k}\), \(k=1,2,\dots\). No predicate definable in an o-minimal expansion of the real ordered field can decide bounded-path existence on all rational nine-actor matrices, even if its defining parameters are real. The displayed family nevertheless has a terminating decision algorithm using exact ordered-field arithmetic, including on arbitrary real inputs.

A bounded path means a bounded, locally absolutely continuous \(v:[0,\infty)\to\mathbb R^9_{\ge0}\) and a measurable \(q:[0,\infty)\to\Delta_9\) satisfying \(v'=v-Mq\) and \(q_i v_i=0\) almost everywhere. The initial stock is free. This is a path-existence question about a matrix, which appears as an intermediate criterion in research on uniform Nash equilibria.

## 1. Two clock factors and a single guard

Use two triplets \(T_1,T_2\) and three additional actors \(u,v,o\). The rows of \(T_1\) see only their own columns through \(C_g\), and the rows of \(T_2\) see only their own columns through \(C_h\). The \(j\)th column of \(C_g\) gives \(g\) to the successor and \(-1\) to the predecessor in cyclic order. Its diagonal is zero. Let \(Q_k=\sum_{j\in T_k}q_j\). Specify the two enforcer rows by
\[
 (Mq)_u=Q_1-Q_2-q_v-q_o,\qquad (Mq)_v=Q_2-Q_1-q_u-q_o.
\]
In each triplet designate one peak coordinate; let \(\ell_k(x)\) be the sum of the other two. On the \(j\)th column of triplet \(k\), row \(o\) pays \(2\ell_k(C_{g_k}e_j)-c\) with \(g_1=g,g_2=h\). It pays zero on the three special columns. These formulas define every entry, all rational affine in \((g,h,c)\).

The bounded solution identity \(v(t)=\int_0^\infty e^{-s} Mq(t+s)\,ds\) follows by integration of \(e^{-t}v(t)\). The sum of the two enforcer rows is \(-q_u-q_v-2q_o\). The two enforcer stocks are nonnegative, so their sum is zero identically and all three special rates vanish almost everywhere. The two individual equations now force \(Q_1=Q_2=1/2\) almost everywhere. Rescale stocks and rates in each triplet by two. Its equation becomes \(x'=x-C_{g_k}r\) with \(r\in\Delta_3\). The sum of its stocks is \(g_k-1\) by discounted integration, and the minimum is identically zero by complementarity, almost everywhere first and then continuously.

For clarity, at an edge with unique zero \(i\), its label is the sole active one. At the vertex with peak \(i+1\), that peak remains positive locally. If coordinate \(i\) made a positive excursion from zero, its other zero neighbor \(i-1\) would be the sole active one there, giving \(x_i'=x_i-g_k\le-1\) almost everywhere on the excursion. This is impossible by integration. Thus \(x_i=0\) locally, and its own equation forces \(r_{i-1}=0\) and \(r_i=1\) almost everywhere there. Successive vertices follow the same rule. With elapsed leg time \(s\in[0,\log g_k]\), the old peak is \(g_k-e^s\) and the increasing neighbor is \(e^s-1\). Conversely the concatenation gives a bounded clock from every phase, including at simultaneously switching vertices. [Triplet rigidity proof](semialgebraic-continuation-counterexample.md#2-a-three-player-factor-is-a-rotation-with-a-prescribed-speed)

Write \(\theta\) for elapsed time modulo \(P_g=3\log g\), starting at the designated peak, and let \(f_g(\theta)=\ell_1(x)\) on this circle. For \(L=\log g\),
\[
 f_g(t)=
 \begin{cases}
 e^t-1 & 0\le t\le L,\\
 g-1 & L\le t\le2L,\\
 g-e^{t-2L} & 2L\le t\le3L .
 \end{cases}
\]
In particular its sole zero is phase zero. Define \(f_h\) similarly. The row of \(o\) integrates to the stock \(f_g(\theta_1)+f_h(\theta_2)-c\). Thus a bounded path exists if and only if an orbit advancing both phases at unit speed avoids the strict sublevel \(f_g+f_h<c\) for all forward times. This equivalence accounts for every measurable choice of \(q\), not just the piecewise pure paths used for the converse.

## 2. Exact threshold, including equality

If the two periods have irrational ratio, every forward orbit is dense in the full two-torus: successive first-clock returns produce a dense irrational rotation on the second circle, and advancing by a fixed time covers any other first phase. Every orbit therefore comes arbitrarily close to the simultaneous designated peaks. The minimum over its closure is zero. When \(c>0\) it visits the strict forbidden sublevel; when \(c\le0\) the guard holds everywhere.

For commensurable periods put \(D=3\log b\), so \(P_g=mD\) and \(P_h=nD\). The residue \(\xi=\theta_1-\theta_2\bmod D\) is invariant. Its fiber is one full periodic orbit: solvability of the two phase congruences for a common time follows by Bézout from \(\gcd(m,n)=1\), and adding \(mnD\) makes this time nonnegative. Put \(d=\operatorname{dist}(\xi,D\mathbb Z)\in[0,D/2]\), taking any real representative. We claim
\[
 \min_{\text{orbit } \xi}(f_g+f_h)=\min\{a,e^d-1\}. \tag{1}
\]

Every orbit takes its first clock to its peak, where \(f_g=0,\ f_h\le h-1\), and takes its second clock to its peak, where \(f_h=0,\ f_g\le g-1\). Hence its minimum is at most \(a\). It remains to test \(0<c\le a\). In the strict sublevel each individual deficiency is strictly smaller than its own plateau. A deficiency of at most \(u<g-1\) is located between signed times \(-B_g(u)\) and \(A(u)\) around its peak, where
\[
 A(u)=\log(1+u),\qquad B_g(u)=-\log(1-u/g).
\]
The inverse functions follow from the first and last leg formulas. For a strict sublevel point set \(u=f_g(t_1)\), \(v=f_h(t_2)\); then \(v<c-u\). The largest possible representative of \(t_1-t_2\) using the indicated near-peak intervals is at most \(A(u)+B_h(v)\), strictly less than \(A(u)+B_h(c-u)\). For \(0\le u\le c\le h-1\) the function
\[
 A(u)+B_h(c-u)=\log \frac{h(1+u)}{h-c+u}
\]
is nondecreasing, since the derivative of the ratio has the sign of \(h-c-1\). Its endpoint value is \(\log(1+c)\). The opposite difference obeys the same bound with \(g,h\) interchanged. Conversely all signed differences strictly between \(-\log(1+c)\) and \(\log(1+c)\) occur in the strict sublevel: put one phase at its peak and place the other on its initial outgoing leg. This works also at \(c=a\), since only strict interior differences must be realized.

Thus the image of the strict forbidden set in the phase-difference circle is exactly the image of that open interval modulo \(D\). The orbit of residue \(\xi\) meets it precisely when \(d<\log(1+c)\). This proves (1), including \(d=0\) and \(d=\log(1+c)\), by testing all \(0<c\le a\) and using the upper bound \(a\). At the maximizing residue \(D/2\) the right side is \(\min(a,e^{D/2}-1)\), proving the theorem. At its endpoint an allowed orbit may touch the guard. Its special rates already vanish by the independent enforcer rows.

Consequently some \(c>0\) works precisely for commensurable gains. For rational gains, allowing only rational \(c>0\) yields the same predicate because every positive threshold contains an interval of positive rationals below it. If one instead projected a putative semialgebraic predicate known correct only on rational triples, its isolated irrational \(c\)-values could yield false positives. The defensible projection asks whether its positive \(c\)-fiber contains a nonempty open interval. In an accepting rational gain fiber it contains all rational points of an interval and therefore contains a subinterval by one-dimensional semialgebraicity; in a rejecting rational gain fiber it contains no positive rational points and has empty interior. The next section avoids all such projection issues.

## 3. A single bounded affine line

Fix \(g=2\) and \(c=3/4\). If \(h=2^{p/q}\), \(p,q\) positive coprime integers, then \(b=2^{1/q}\). At \(q\ge2\) its resonance contribution satisfies
\[
 b^{3/2}-1\le 2^{3/4}-1<3/4,
\]
the strict bound following from \(2^3<(7/4)^4\). For \(q=1\), \(h=2^p\ge2\), the exact threshold is \(1\). An optimal orbit has a strict \(1/4\) guard margin. Incommensurable \(h\) fail at any positive \(c\). Thus the exact acceptance set even on **real** \(h>1\) is \(\{2^k:k\in\mathbb N,\ k\ge1\}\). As small checks, \(h=2,4\) both give threshold \(1\), \(h=\sqrt2\) fails the \(3/4\) guard, and \(h=3\) has threshold zero. No search or numerical approximation enters these conclusions.

Write \(M(2,h,3/4)=A+hB\) with rational \(A,B\). Positive scaling preserves bounded paths in both directions, by scaling \(v\) by the same factor and retaining \(q\). Hence for \(0<t<1\) the rational affine line \(B+tA=tM(2,1/t,3/4)\) has exact positive set \(\{2^{-k}: k\ge1\}\). Its entries remain bounded. The strict margin above is for the unscaled parametrization; its rescaled stock margin is \(t/4\), still positive at each accepting parameter.

A definable subset of the line in an o-minimal expansion is a finite union of points and intervals. If such a subset agrees with this test on rational \(t\), it must contain every dyadic \(2^{-k}\). It cannot contain a nondegenerate interval inside \((0,1)\), since every such interval contains rational points requiring rejection. This excludes semialgebraic tests, including fixed first-order formulas with real auxiliary variables and finite-format real certificates, even under the rational-input promise. The rational-parameter line suffices; its coefficients can be read in any o-minimal expansion using parameters. For an integer-input-only predicate \(S\), form the definable predicate that \(S(rA')\) holds for all sufficiently large real \(r>0\). For rational \(A'\) the one-variable truth set is eventually constant, and its truth is determined by the unbounded positive integer multiples clearing denominators. Such a predicate would therefore decide the original rational-matrix problem, which is impossible.

Optionally rescale the bounded line by one fixed positive rational factor so every off-diagonal entry is strictly less than one. The [two-block embedding](bounded-path-tests-after-block-failure.md#2-exact-reduction-for-dense-two-block-games) is affine in these entries, preserves existence in both directions and gives 20 actors with strictly negative within-block and strictly positive between-block off-diagonals. Additional unused actors can be appended before this embedding by giving each zero receiving row and a negative entry in one enforcer row on its column: the summed enforcer stock then forces every such rate to vanish. This permits the same comparison in larger dimensions.

## 4. Exact decision procedure for this family

For \(c\le0\) accept; for \(c>\min(g-1,h-1)\) reject. In the remaining case \(c>0\), enumerate all pairs of positive integers \(m,n\) satisfying
\[
 (1+c)^{2m}\le g^3,\qquad (1+c)^{2n}\le h^3 .
\]
The lists terminate because \(1+c>1\); their ends can be determined by repeated multiplication and order comparisons. Accept if any such pair has \(\gcd(m,n)=1\) and \(g^n=h^m\). Otherwise reject. In fact any matching pair can be reduced to lowest terms without losing its bounds. The exponential equality gives \(b=g^{1/m}=h^{1/n}>1\). The two power inequalities express \(c\le b^{3/2}-1\), proving exactness by (1). The algorithm uses integer counters and only ordered-field operations on its input. Thus it works on exact rational representations and in the exact real-arithmetic model on **all** real inputs to this family, without primitives for roots or logarithms. There is no uniform bound on the discrete work as \(c\downarrow0\).

For rational \(g,h\), another implementation compares the integer prime-valuation vectors of the two reduced fractions. The ratios agree everywhere with \(g,h>1\) precisely when \(g=b^m,h=b^n\) with coprime positive \(m,n\) and rational \(b>1\); rationality of \(b\) follows by Bézout. The remaining test is \(c\le a\) and \((1+c)^2\le b^3\). Distinguish decidability for this family from the unrestricted matrix problem.

## Relation to the earlier examples

Every accepting member here also has a compact semialgebraic viable set. For \(c\le0\) the product of both entire triangle boundaries, with the two enforcer stocks zero and the observer given by its affine graph, suffices. For \(c>0\) take a single allowed periodic orbit. It has finitely many switch times in a period. Between successive switches all its stock coordinates are affine functions of the same scalar \(e^t\), so its compact image is a finite union of straight segments. This statement concerns existence of some certificate for an individual accepting matrix; the number of segments may vary with the input.

The [twelve-actor free-start theorem](parameter-locus-bounded-path.md) proved a rational section with a continuous boundary and infinitely many derivative jumps. The present affine one-dimensional obstruction gives the same impossibility of a semialgebraic decision predicate already at nine actors, with an exact arithmetic criterion for its family. It does not produce the earlier continuous-corner graph. The [eight-player synchronization example](weighted-synchronization-of-two-quitting-cycles.md) admits a compact polyhedral viable set. The [ten-player integer example](semialgebraic-continuation-counterexample.md) has bounded paths but no compact semialgebraic viable set. Those concern certification for individual matrices. Here all accepted positive-threshold paths can be chosen periodic; the irregularity occurs as the input matrix varies. No optimality claim about the smallest possible number of actors is made. This paper-level result concerns bounded paths and does not settle FC #7957. No Lean computation or numerical experiment was used for this note.
