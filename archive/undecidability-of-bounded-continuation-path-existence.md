# Undecidability of bounded continuation path existence for rational quitting matrices

**Theorem.** There is no algorithm which, on every finite rational zero-diagonal square matrix \(A\), decides whether a bounded, nonnegative, locally absolutely continuous path and measurable simplex rates exist on \([0,\infty)\) with
\[
v'=v-Aq,\qquad q_i v_i=0\quad\text{almost everywhere.}
\]
The initial point is free. The same holds for integer matrices by clearing denominators with a common positive factor. For rational matrices rejection is recursively enumerable, by the [strict polynomial drift characterization](polynomial-drift-certificates-for-path-rejection.md). Thus acceptance is not recursively enumerable: there cannot be a sound and complete effectively checkable finite acceptance certificate. The proof uses a reduction from a free-start discrete dynamical problem. It gives no counterexample to existence of ordinary uniform Nash equilibrium payoffs.

## The input problem and normalization

Kari's mortality problem asks whether a rational partial map of the plane, affine on each of finitely many disjoint compact unit squares with integer corners, has a point all of whose forward iterates are in its domain. This free-start existence question is undecidable. The source is the mortality problem for Turing machines on arbitrary tape configurations. [Jarkko Kari, *On the Undecidability of the Tiling Problem*, §2, pp. 75–76](https://pageperso.lis-lab.fr/~shantanu.das/imdseminar/papers/Kari2008.pdf#page=3)

Apply one rational affine change of coordinates to put the squares inside \([0,1]^2\), and use the conjugate map \(F\). Write
\[
G_j=\{(x,y):x\in D_j,\ y=F_j(x),\ y\in[0,1]^2\}.
\]
These are compact rational polytopes. Discard empty ones. If all are empty the input rejects, and one can output the two-player table with both off-diagonal receipts \(-1\). Keeping only the displayed pieces preserves exactly all infinite orbits. The use of compact pieces will enforce graph membership even at a single clock date.

## A clock and two stored vectors

The intermediate system has state \((X,U,V)\), with \(X\in\mathbb R^3\) and \(U,V\in[0,1]^2\). Its controls are convex mixtures of finitely many centers, admissible in the indicated compact rational polyhedral regions. A center \(a\) defines velocity \(z-a\); a mixed velocity is \(z-\sum_j p_j a_j\). A positive weight may only be placed on a mode containing the current state. All three centers for the clock coordinate are columns of the rational three-cycle \(C_2\) paying 2 to a successor, minus 1 to a predecessor, and zero to the mover. The admissible regions for clock label \(i\) belong to its closed edge \(X_i=0\) of the unit simplex. The clock therefore satisfies exactly the [rigid three-cycle equations](semialgebraic-continuation-counterexample.md#2-a-three-player-factor-is-a-rotation-with-a-prescribed-speed) irrespective of other controls. It travels among three rational vertices \(P,Q,R\), in order, in time \(L=\log 2\) per edge. At a common vertex it cannot stay or reverse, including under mixtures of the incident labels. In particular every forward trajectory reaches \(P\) in finite time and returns periodically.

The permitted bank pairs at \(P\) are the union, over \((x,y)\in G_j\), of the points
\[
 U=x,\qquad V=y/2 .
\]
At \(Q\) impose the single linear copy constraint
\[
 U=V/4,\qquad V\in[0,1]^2.
\]
At \(R\) use the entire bank box. Each vertex slice is thus a finite union of compact rational polytopes, each embedded with its own fixed clock coordinates. On each closed clock edge, for each pair of pieces at its two endpoints use their convex hull as a permitted region. Its slice at either endpoint equals exactly the piece there: a convex combination producing a vertex of the clock triangle can place positive weight only on that vertex. Take the union of these regions, keeping a separate mode for each hull. In particular different graph branches have not been convexified at a test vertex.

On the edge \(P\to Q\) force the \(V\)-center to zero, so \(V'=V\), while allowing the \(U\)-center to range in \([-2,2]^2\). On the two edges \(Q\to R\to P\) force \(U'=U\) and allow the \(V\)-center to range in that same box. Implement each allowed control box by giving its finitely many rational extreme points as centers on that hull, with the indicated fixed clock column. Convex mixtures at overlaps have no effect on which bank must coast in the interior of each clock edge. The clock spends zero time at vertices. All regions and centers have finite rational descriptions computable from the input.

**Every bounded trajectory yields an immortal point.** Start observing at its first visit to \(P\), and let \(x=U(P)\). Then \(x\) is in the domain and \(V(P)=F(x)/2\). At \(Q\), coasting gives \(V(Q)=2V(P)=F(x)\). The copy constraint gives \(U(Q)=F(x)/4\). At the next \(P\), \(U=4U(Q)=F(x)\), and the new graph test requires domain membership of this iterate. Iterating proves immortality. Although admissibility is imposed almost everywhere by the modes, the full trajectory is continuous and the finite union of allowed regions is closed. The tests therefore hold on the actual vertex dates.

**Every immortal point yields a bounded trajectory.** Write its orbit \(x_0,x_1,\ldots\). At successive \(P\)'s prescribe \((U,V)=(x_k,x_{k+1}/2)\); at the following \(Q\) prescribe \((U,V)=(x_{k+1}/4,x_{k+1})\). On the short arc and then on the long arc use the constant writable-bank center
\[
 a=(kp-z)/(k-1)
\]
to move from its given initial bank \(p\) to the desired terminal bank \(z\), with \(k=2\) and \(k=4\) respectively. Each coordinate of \(a\) lies in \([-2,2]\). The coasting bank reaches its prescribed endpoint exactly. Within the arc, each bank coordinate at elapsed time \(s\) equals \(a+(p-a)e^s\) with its respective center, thus stays between its two endpoint values. On each edge the clock is affine in \(e^s\) as well. Consequently the full trajectory on each edge lies in the segment between its endpoint states. This is inside the allowed convex hull of the appropriate endpoint pieces. The intermediate \(R\) is allowed since both banks are in their box. Mixtures of the extreme writable centers realize the prescribed constant controls. This constructs a bounded infinite trajectory.

## Compiling the finite polyhedral system into a zero-diagonal matrix

The [guarded dynamics representation](polyhedral-guarded-dynamics-as-quitting-matrices.md) supplies the general lemma. Here are its ingredients so the reduction can be checked independently. For each mode take one physical copy for each guard inequality defining its closed polytope, and add a zero-row dummy copy if necessary. Force the copies within each mode to be used at equal rates. Allocate in total a fixed positive fraction to the mode copies, allowing normalized mode shares \(p\) to range over the full simplex. Define the latent \(z\) by the discounted future integral of \(a_p=\sum p_j a_j\). Every bounded prescribed dynamics trajectory has this very integral representation, with \(z'=z-a_p\).

For each guard \(\ell(z)=b+d\cdot z\ge0\) allocate a fixed positive total rate to two actors with identically zero stocks. The division between them independently controls a receipt \(B_\ell\) in \([-K,K]\), where \(K\ge1+\max_j |b+d\cdot a_j|\). The stock of the mode's corresponding test copy is the future discounted integral \(w\) of \(B_\ell\), and a passive additional actor has stock \(w+\ell(z)\). These are linear receipts in the physical rates, since the allocated totals are fixed and \(b\) is a constant on the normalized mode shares. When the mode is used its test stock is zero and the passive actor's nonnegativity forces the guard. Conversely on any guarded trajectory choose \(w=(-\ell(z))_+\), \(B_\ell=w-w'\). Where \(\ell(z)<0\) this receipt is \(-b-d\cdot a_p\); elsewhere it is zero almost everywhere by absolute continuity. Thus it is feasible even on sliding boundaries. The stocks satisfy all requirements and give a lift.

All imposed rate equalities are rational homogeneous linear equations in the nonpassive rates, after expressing the fixed ratios with their common sum. To impose equations \(L_j(q)=0\) use two enforcers per equation with rows \(\pm L_j(q)\) on the nonpassive columns, summed across pairs by cancellation. Give each of these rows \(-1\) on every other enforcer and on passive test columns, and zero on its own column. The sum of the enforcer stocks is the integral of a nonpositive expression strictly penalizing every passive or enforcer rate. Hence those rates vanish, all enforcer stocks vanish, and the individual stock equations give the equalities. At least two enforcers can always be included by a redundant scalar equation. Main test rows receive their control only from their auxiliary pair; control-pair rows are zero. Passive rows require no own-column receipt. Thus every diagonal entry can be zero. This proves equivalence, not just simulation from one engineered starting point.

## Scope and tests

The source may vary in number of squares, so this proof of *free-start* undecidability allows dimension to vary. It gives no such undecidability claim at nine or ten players. The [nine-actor winding example](nine-actor-resonance-test.md) even has an arithmetic decision procedure, despite its infinite sequence of isolated accepting parameters. The [eight- and ten-player benchmark games](semialgebraic-continuation-counterexample.md#5-benchmark-games-and-the-strict-sign-restriction) retain their explicit answers. A different [ten-player counterexample](semialgebraic-continuation-counterexample.md) already rules out exact semialgebraic viable witnesses at a single integer input. The present result excludes every recursively enumerable, effectively verifiable complete acceptance scheme on general rational inputs. It is a paper argument; the existing Lean files on the clock and ring examples do not verify this machine reduction.

The [guard calibration in Lean](guarded-negative-part-lean-scope.md) now checks the exact locally absolutely continuous negative-part equation on positive-measure zero sets, as well as control bounds and measurability. All six audited declarations use only propext, Classical.choice and Quot.sound. A [fixed-format interpreter](fixed-format-immortality-interpreter.md) strengthens free-start undecidability to a fixed rational affine matrix family. A [separate periodic-orbit reduction](semialgebraic-viability-is-undecidable-even-with-a-bounded-path.md) shows that even the promise of a bounded path does not make existence of an exact compact semialgebraic viable set decidable. Both computational-complexity theorems remain paper proofs.
