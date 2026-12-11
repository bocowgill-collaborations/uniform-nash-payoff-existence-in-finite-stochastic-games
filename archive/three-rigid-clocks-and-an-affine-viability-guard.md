# Three rigid quitting clocks and one affine viability constraint

**Theorem.** There is a 13-player real zero-diagonal singleton matrix admitting bounded continuation paths and no nonempty compact semialgebraic viable set. The obstruction persists in the projection to the nine active stocks. In this example every stock, including the passive observable, is affine in the individual clock stocks. Failure of semialgebraicity comes from the invariant relation between the three clocks. This complements the [ten-player integer example](semialgebraic-continuation-counterexample.md), where the observable itself has infinitely many corners.

Use exactly the continuation equations \(v'=v-Mq,\ v\ge0,\ q\in\Delta,\ q_iv_i=0\) almost everywhere, with bounded locally absolutely continuous stocks. A nonempty compact set is viable if each of its points starts such a path remaining there. Write \(C_g\) for the three-cycle matrix that pays \(g>1\) to the next row on a column and \(-1\) to the previous one. Take
\[
 g_1=2,\quad g_2=3,\quad
 g_3=\exp\!\left(\frac{\log 2\log 3}{\log 2+\log 3}\right),
 \qquad P_k=3\log g_k .
\]
There are three disjoint triplets, three auxiliary coordinates \(u_1,u_2,u_3\), and one coordinate \(o\). All indices of auxiliary rows cycle modulo three. For a rate vector \(q\), let \(Q_k\) be the sum of rates in triplet \(k\). The triplet rows have \(C_{g_k}\) on their own columns and zero elsewhere. The next rows are
\[
 (Mq)_{u_j}=Q_j-Q_{j+1}-\sum_{\ell\ne j}q_{u_\ell}-q_o.
\]
Within each triplet designate a peak coordinate, say coordinate 1, and let \(\ell_k\) sum the other two coordinates. In row \(o\), a column \(a\) of triplet \(k\) pays \(3\ell_k(C_{g_k}e_a)-1/8\); each auxiliary column and \(o\)'s own column pay zero. This specifies the entire matrix with zero diagonal. The 13-player construction uses the real number \(g_3\); the integrality assertion in the linked ten-player theorem is separate.

**Forced dynamics.** Every bounded solution satisfies \(v(t)=\int_0^\infty e^{-s}Mq(t+s)\,ds\). The three auxiliary rows sum to \(-2\sum q_{u_j}-3q_o\). The left-hand side after integration is nonnegative, forcing all four auxiliary rates zero almost everywhere. The auxiliary stocks are identically zero. Their equations now give \(Q_1=Q_2=Q_3=1/3\). In triplet \(k\) put \(x_k=3v^{(k)}\) and \(r_k=3q^{(k)}\). Then \(x'_k=x_k-C_{g_k}r_k,\ r_k\in\Delta_3\); the weighted column sums give \(\sum x_k=g_k-1\). Each stock is nonnegative and the minimum is always zero since \(r_k\) is a simplex rate supported on zero coordinates.

Consequently \(x_k\) travels around the boundary of the triangle \(\{x\ge0:\sum x=g_k-1\}\) in a fixed direction. On a leg with zero coordinate \(i\), the only active label is \(i\); starting at the vertex with peak \(i+1\), the beneficiary stock is \(g_k-e^s\), and the harmed neighbor stock is \(e^s-1\) at elapsed time \(s\in[0,\log g_k]\). At a vertex the outgoing direction is forced: the peak coordinate stays positive locally, so only the two zero coordinates can be used. A positive excursion of the outgoing zero coordinate would require the other zero actor to be solely active, pushing the excursion coordinate strictly down from zero. Its zero derivative on the remaining tie then rules out that alternative rate almost everywhere. Equivalently apply the [forced-vertex proof for \(C_g\)](semialgebraic-continuation-counterexample.md#2-a-three-player-factor-is-a-rotation-with-a-prescribed-speed) separately to each triplet. Simultaneous switches in different triplets do not couple their rates. Let \(\theta_k\) be the phase, measured in time modulo \(P_k\), with phase zero at its designated vertex. All three advance at unit speed.

The observable is uniquely determined on any bounded path:
\[
 v_o=\sum_{k=1}^3\ell_k(x_k)-1/8 .
\]
This follows directly by integrating its row, including the constant on the triplet columns whose total rate is one. Conversely any phase trajectory along which this expression stays nonnegative yields a bounded path by the specified triplet rates and zero auxiliary rates. In particular the guard can never volunteer, even at equality.

**Existence and exclusion.** The invariant phase coordinate is
\[
 \xi=\theta_1/P_1+\theta_2/P_2-\theta_3/P_3\pmod1 .
\]
Indeed \(1/P_3=1/P_1+1/P_2\). Every forward orbit is dense in its entire level set: the first two normalized phases have irrational frequency ratio \(\log 3/\log 2\); the third normalized phase on a level set is their sum minus \(\xi\). On \(\xi=1/2\) at least one normalized phase has distance at least \(1/6\) from zero in the unit circle. A triangle at such a phase has \(\ell_k(x_k)\ge\sqrt{g_k}-1\), using the outgoing and incoming half-legs and the opposite full edge. Since \(g_3>\sqrt2\) and \(2^{1/4}-1>1/8\), this whole level set satisfies the guard strictly. In particular it supplies bounded paths. The triple of designated vertices has guard value \(-1/8\), excluding it.

**No semialgebraic viable set.** Suppose one exists. Project it to the three triplet stocks and multiply by three; this preserves compactness and semialgebraicity. Identify the product of three triangle boundaries with the phase torus, giving a nonempty closed set \(E\). From every point of \(E\) the only projected forward trajectory is its clock orbit. The whole level set of \(\xi\) through that point therefore belongs to \(E\). The excluded triple makes \(E\) a proper subset of a connected torus. Its nonempty relative boundary is also saturated by entire level sets: \(E\) is invariant under all translations by the kernel subtorus of \(\xi\), which are homeomorphisms and transitively permute each level set. In particular some entire invariant two-dimensional level set belongs to this boundary.

Take a small open box away from all switch lines meeting that level set. The local elapsed-time coordinates \((\theta_1,\theta_2,\theta_3)\) differ from the respective leg times by constants. Put \(X=e^{\theta_1},Y=e^{\theta_2},Z=e^{\theta_3}\). The map from this positive box to the stock chart is affine with an affine inverse on its image, by the explicit leg formula. Thus in this chart the projected set and its relative boundary are semialgebraic. Every patch of the level set has the equation
\[
 Z=c X^\alpha Y^{1-\alpha},\qquad
 \alpha=P_3/P_1=\frac{\log 3}{\log 2+\log 3}\notin\mathbb Q,\quad c>0 .
\]
Irrationality follows from multiplicative independence of 2 and 3. No nonzero real polynomial vanishes on an open patch of this graph: its separate monomials \(X^pY^qZ^r\) restrict to nonzero multiples of \(X^{p+\alpha r}Y^{q+(1-\alpha)r}\) with distinct exponent pairs. In the logarithms of \(X,Y\) these are exponentials of distinct linear forms. Restrict to a short line segment with direction avoiding their finitely many equal-slope directions. Successive derivatives give a nonsingular Vandermonde system. In contrast, the boundary of a semialgebraic set in an open box is contained in the zeros of a nonzero polynomial: take the product of the nonzero polynomials in a finite Boolean sign description of the set, since away from their zeros all signs are locally constant. The two assertions contradict one another. \(\square\)

**Why the hypotheses matter.** Omitting the guard leaves the full product of triangle boundaries viable, although individual orbit closures on it have the irrational local equation. Thus finding a nonsemialgebraic orbit closure alone does not refute existence of a semialgebraic viable set. Two incommensurate rigid clocks instead fill their whole phase torus; when all stocks reset on a phase cell the [finite-cover argument](two-rigid-clocks-with-no-passive-observer.md) gives polyhedral viability. The [eight-player weighted synchronization theorem](weighted-synchronization-of-two-quitting-cycles.md) likewise retains nine polytopes. This 13-player example is about the exact viability criterion; the physical uniform Nash existence assertion remains open.

The clock-rate enforcement, explicit bound \(1/8\), saturation and local algebraic obstruction have been independently reconstructed on paper. Lean independently verifies the exact exponent and the local polynomial sign-boundary obstruction, including finite families containing zero polynomials. The matrix, forced dynamics and reduction to that local statement are paper proofs. The [verification record](irrational-clock-leaf-lean-scope.md) gives the precise scope, axioms and replay command. The [quitting-game application](three-clock-affine-guard-equilibrium-payoffs.md) identifies an exposed subset of ordinary uniform Nash payoffs realizing these same stocks.
