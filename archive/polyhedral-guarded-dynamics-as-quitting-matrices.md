# Encoding polyhedral mode constraints in a zero-diagonal quitting matrix

Let \(a_1,\ldots,a_J\in\mathbb Q^d\) be a nonempty finite list of mode centers. Fix rational affine forms \(\ell_k(z)=b_k+d_kz\), \(1\le k\le m\). Mode \(j\) is available on the closed polyhedron
\[
                 D_j=\{z:\ell_k(z)\ge0\ \text{for every }k\in I_j\}.
\]
A guarded trajectory is a bounded, locally absolutely continuous \(z:[0,\infty)\to\mathbb R^d\) with a measurable simplex rate \(r\in\Delta_J\) satisfying
\[
       z'=z-\sum_j a_jr_j,\qquad r_j>0\ \Longrightarrow\ z\in D_j
       \quad\text{almost everywhere}.                                      \tag{1}
\]
Thus a trajectory can mix available modes, including at boundaries shared by several polyhedra. A common closed polyhedral domain can be intersected with every guard. A finite union of such domains can be distributed over the modes, using additional copies with the same center. A mode permitting centers in a rational polytope can likewise be replaced by its vertices with identical guards. Indeed its center admits measurable barycentric weights, for instance by a finite triangulation with a fixed order on the simplices at ties.

**Theorem.** One can construct an explicit rational zero-diagonal matrix \(A\) and an affine stock projection such that the projections of its bounded continuation paths are exactly the trajectories of (1). The matrix path has nonnegative bounded stocks \(v\), measurable simplex rates \(q\), and satisfies \(v'=v-Aq,\ q_iv_i=0\) almost everywhere. The equivalence includes trajectories that remain on a guard boundary for a positive amount of time. Clearing the matrix denominators and rescaling the stocks gives an integer version.

## Actors and receipts

Compile all guards as inequalities with sign \(\ge0\), introducing the form \(-\ell\) whenever the opposite sign is needed. Set \(\beta=1/(m+1)\). The following **base actors** carry all rates on a bounded path.

* Mode \(j\) has one copy \((j,k)\) for each \(k\in I_j\). If \(I_j\) is empty, give it one dummy copy \((j,*)\). Let \(N_j=\max(1,|I_j|)\), \(Q_j\) be the sum of its copy rates, and \(Q=\sum_j Q_j\).
* Each form \(k\) has two readout actors \(k^+,k^-\), both with identically zero receipt rows. With \(K_k=\max(1,\max_j|\ell_k(a_j)|)\), define the linear forms
\[
 B_k(q)=\frac{K_k}{\beta}(q_{k^+}-q_{k^-}),\qquad
 L_k(q)=\frac1\beta\sum_j\ell_k(a_j)Q_j .
\]
  The receipt row of mode copy \((j,k)\) on the base columns is \(B_k(q)\). The row of a dummy copy is zero.

Add two **passive actors** for each form, with receipt rows \(B_k(q)\) and \(B_k(q)+L_k(q)\) on the base columns. To read out \(z\) itself, add a passive actor for each coordinate \(h\). With \(C=1+\max_{j,h}|a_{j,h}|\), give it the row \(\beta^{-1}\sum_j(C+a_{j,h})Q_j\) on the base columns. All mode, readout and passive rows have zero entries in every nonbase column.

The remaining actors enforce homogeneous equalities on the base rates. Take successive differences of the copy rates within each mode in any fixed order. Also take \(q_{k^+}+q_{k^-}-Q\) for each \(k\). Call this list of linear forms \(E_\alpha\), adding \(E=0\) if the list is empty. For each \(\alpha\) create two **enforcer actors** with rows \(+E_\alpha\) and \(-E_\alpha\) on the base columns. In the column of every passive or enforcer actor each enforcer receives \(-1\), except that its own diagonal is zero. This specifies every matrix entry. In particular the diagonal of a tested mode copy is zero because its row only reads the two separate readout columns.

## Every matrix path obeys the guards

Boundedness and the differential equation give the discounted tail identity
\[
                  v(t)=\int_0^\infty e^{-s}Aq(t+s)\,ds.                     \tag{2}
\]
Sum the enforcers' rows. Every base column cancels. Each nonbase column has strictly negative sum since there are at least two enforcers. Nonnegativity and (2) imply that every enforcer stock is identically zero and all nonbase rates vanish almost everywhere. Substituting into the individual enforcer equations gives \(E_\alpha=0\) almost everywhere. Thus the copy rates for each mode are equal and each readout pair has total rate \(Q\). The simplex identity gives \(Q=\beta\), and \(r_j=Q_j/\beta\) is a simplex vector. Each pair can choose its split freely with \(|B_k(q)|\le K_k\).

Subtract \(C\) from the stocks of the coordinate readers to obtain \(z\). By (2),
\[
       z(t)=\int_0^\infty e^{-s}\sum_j a_j r_j(t+s)\,ds.
\]
In particular \(z\) is bounded and solves the differential equation in (1). For form \(k\), denote its two passive stocks by \(u_k^-,u_k^+\) in the order of the displayed receipt rows. Their difference is the discounted tail of \(L_k\), hence
\[
                       u_k^+(t)-u_k^-(t)=\ell_k(z(t)).
\]
Here the affine constant is preserved because the mode rates \(r_j\) sum to one. Each tested mode copy \((j,k)\) has stock \(u_k^-\) by (2). If \(r_j>0\), all its copies have positive rate. Complementarity gives \(u_k^-=0\) for every \(k\in I_j\), and \(u_k^+\ge0\) gives the required guard. The continuity of \(z\) and closedness of \(\bigcup_jD_j\) keep it in that union also at exceptional times.

## Every guarded path lifts, including sliding paths

Given (1), put \(H_k=\ell_k(z)\) and \(a_r=\sum_j a_jr_j\). Then
\[
             H_k'=H_k-\ell_k(a_r),\qquad
             u_k^-=\max(-H_k,0),\qquad u_k^+=\max(H_k,0).
\]
The desired value of \(B_k\) is \(u_k^--(u_k^-)'\). It equals \(-\ell_k(a_r)\) on \(H_k<0\) and zero on \(H_k\ge0\) almost everywhere. In particular the derivative of an absolutely continuous function is zero almost everywhere on its zero set. This covers a sliding trajectory whose used modes have nonzero, canceling normal components. The bound \(|B_k|\le K_k\) holds everywhere after modifying a null set.

Give every copy of mode \(j\) rate \(\beta r_j/N_j\). Assign readout rates
\[
                    q_{k^\pm}=\frac{\beta}{2}(1\pm B_k/K_k).
\]
All nonbase rates are zero. The rates are measurable, nonnegative, sum to one, and satisfy every enforced equality. Give a tested mode copy the stock \(u_k^-\), its two passive readers the stocks \(u_k^-,u_k^+\), and each coordinate reader stock \(C+z_h\). Give the dummy copies, readout actors and enforcers zero stocks. Bounded solutions of (1) are discounted averages of \(a_r\), so the coordinate-reader stocks are positive. The construction of \(B_k\) gives the first passive stock equation. Adding \(H_k'=H_k-L_k\) gives the second. The coordinate equations follow from (1) and the enforcer equations from \(E_\alpha=0\). A positive tested copy rate uses an available mode and hence has \(u_k^-=0\). This verifies every stock equation and complementarity condition.

The independent readout pairs are essential to this proof at boundaries. Assigning positive and negative normal receipts separately to the modes on each side would require the normal contributions on each side to cancel separately during sliding. Equation (1) only requires their total to cancel.

For example, in one dimension take center \(1\) on \([0,1/2]\) and center \(-1\) on \([-1/2,0]\). At zero, equal rates on the two modes give the constant path. The two center contributions to the normal are nonzero and opposite. The canonical positive and negative stocks of the coordinate guard are both zero, and the readout pair realizes \(B_k=0\) there. Under a pure-mode convention a path staying in this domain would instead satisfy \((|z|)'=|z|-1\le-1/2\) almost everywhere away from zero. Its zero set has measure zero since the pure derivative there has magnitude one. Such a pure path cannot continue indefinitely.

## Removing a diagonal in other encodings

The explicit matrix above already has zero diagonal. More generally, an intermediate rational matrix \(B\) with arbitrary diagonal and the same stock and rate rules can be converted to zero diagonal. Replace each original actor \(i\) by two base twins, enforce \(q_{i,1}=q_{i,2}\) using the enforcer pairs above, and put zero in all twin rows on the enforcer columns. Against either twin of a *different* actor \(j\), each twin of \(i\) receives \(B_{ij}\). Set the own diagonal to zero and the receipt from the other twin of \(i\) to \(2B_{ii}\). Once the enforcers vanish, each twin has instantaneous receipt \(\sum_j B_{ij}r_j\), with \(r_j=q_{j,1}+q_{j,2}\). Their bounded stocks coincide by (2). Equal splitting and projection give both directions of the path equivalence.

## Scope

The rational construction gives a free-start reduction for closed polyhedral guards, the common linear drift \(z\), and convex mixing of the available centers. If only pure modes are legal, an extra argument must show that the relaxed system has the same existence answer. Overlapping interiors and sliding can change the answer under a pure switching convention. A source problem asking for a designated initial point also needs a separate free-start reduction before an undecidability claim about free-start paths follows.

Earlier clock constructions use rate-enforcing rows and affine readouts of a specified rotating system. The construction here allows a separate linear inequality to control mode availability through complementarity, with a freely chosen split implementing its negative part on bounded trajectories. The specified-payoff stopping-game machine construction concerns a different decision problem. [Affine clock guards](three-rigid-clocks-and-an-affine-viability-guard.md) · [Rate-enforcing rows](nine-actor-resonance-test.md) · [Specified-payoff machine construction](specified-payoff-stopping-undecidability.md)

[GuardedNegativePart.lean](GuardedNegativePart.lean) checks the exact negative-part calibration, including equality on a positive-measure zero set, for locally absolutely continuous functions. The [scope and replay](guarded-negative-part-lean-scope.md) list the six audited declarations and their transitive axioms. The matrix compilation and the machine embedding are paper proofs.
