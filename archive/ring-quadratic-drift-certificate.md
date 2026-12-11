# A quadratic obstruction for the earlier ten-player ring

The ten-player signed ring has the four-dimensional reduced matrix with first column \((0,-1/4,3/4,-1/4)\) and cyclic rotations. Its exact reduction is in [the block-failure proof](bounded-path-tests-after-block-failure.md). Write \(y=4x\) for a reduced stock and \(B\) for four times the reduced matrix. A bounded path would have nonnegative, locally absolutely continuous \(y\), simplex rate \(q\), \(q_jy_j=0\) almost everywhere, and \(y'=y-Bq\).

Put \(S=\sum y_i\), \(P=y_0-y_1+y_2-y_3\), and
\[
H(y)=5(S-1)^2+2P^2-5\sum_i y_i^2.
\]
On the face \(y_0=0\) write \(b=y_1,c=y_2,d=y_3,e=b+d\). Against the first column, the derivatives of \(S\) and \(P\) are \(S-1\) and \(P-5\). The derivative of the squared norm is \(2(b^2+c^2+d^2+e-3c)\). Substitution gives the identity
\[
\nabla H(y)\cdot(y-Be_0)
 =4(S-5/4)^2+15/4+4ce+20bd\ \ge 15/4 .
\]
Cyclically permuting coordinates preserves \(H\), including when it reverses the sign of \(P\). The same bound holds for column \(j\) on the whole nonnegative face \(y_j=0\). Since every positive component of \(q\) uses such a face, linearity gives the same bound for \(y-Bq\). On every bounded time interval the composition \(H\circ y\) is absolutely continuous, so \(H(y(t))\ge H(y(0))+15t/4\). This contradicts boundedness of \(y\). This argument allows arbitrary measurable mixing and needs no support classification or time mesh.

The older [128-cell argument](bounded-path-tests-after-block-failure.md) and this quadratic refute bounded paths for the same ring. In the original eight-player positive example, integrating any proposed strict increase on a whole lap of its [closed three-leg path](finite-bounded-path-certificates.md) gives an immediate contradiction. In the distinct [ten-player integer observer game](semialgebraic-continuation-counterexample.md) every path stays bounded, so the same integration rules out every globally strict drift polynomial, despite the absence of any compact semialgebraic viable set. These are tests of continuation paths. They do not decide the full stochastic-game question.

**Lean verification.** [RingQuadraticDrift.lean](RingQuadraticDrift.lean) proves the cyclic identity, mixture bound, and absence of a bounded locally absolutely continuous path in the reduced four-coordinate system, with dynamics required only almost everywhere. All five public declarations depend only on propext, Classical.choice and Quot.sound. The [verification scope and replay](ring-quadratic-drift-lean-scope.md) identify the remaining paper reduction and the sixteen exited compiler and wrapper processes.
