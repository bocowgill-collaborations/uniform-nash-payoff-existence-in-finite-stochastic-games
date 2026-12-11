# A three-clock game whose efficient equilibrium requires an exact frequency relation

Use the thirteen-player quitting game of the [three-clock guard construction](three-rigid-clocks-and-an-affine-viability-guard.md), varying its three gains \(g_1,g_2,g_3>1\) and leaving the guard threshold \(1/8\) fixed. The singleton matrix depends affinely on the three gains. Normalize a phase to the circle \(\mathbb R/\mathbb Z\), putting zero at its designated peak; put \(\omega_k=1/(3\log g_k)\). The reference gains are \(2,3,\exp(\log2\log3/(\log2+\log3))\). Write
\[
 D=\omega_1+\omega_2-\omega_3 .
\]

**Theorem.** In an open neighborhood of the reference gains, the following conditions are equivalent.

1. There is a bounded continuation path.
2. The physical quitting game has an ordinary uniform Nash payoff attaining the feasible welfare maximum of one.
3. \(D=0\).

The neighborhood and constants below do not depend on the direction of the perturbation. Away from \(D=0\) there is a strictly positive gap between efficient payoffs and arbitrarily accurate Nash behavior. Yet the infimum terminal regret among honest profiles achieving welfare exactly one is at most \(C\exp(-c/|D|)\) for constants \(C,c>0\). Thus detecting the loss of exact efficiency can require incentives far more accurate than the payoff perturbation itself. All claims concern unrestricted independent behavioral strategies and one profile across all sufficiently long horizons.

## Which phase changes prevent bounded play?

For every gain triple in this neighborhood the original linear auxiliary-row calculation, discounted-integral representation and forced triangular cycles give a necessary and sufficient test. Choose three starting phases \(\phi_k(0)\). Evolve \(\phi_k(t)=\phi_k(0)+\omega_k t\bmod1\). Then the unique auxiliary guard stock must have
\[
 H_g(\phi(t))=\sum_{k=1}^3\ell_k(x_{g_k}(\phi_k(t)))-1/8\ \ge0\qquad(t\ge0).
\]
Here \(x_g\) is the triangle stock vector and \(\ell_k\) sums its two off-peak coordinates. All other nonnegative stocks, zero active coordinates and the differential equations are supplied by the three cycles. Conversely the guard's nonnegativity makes these stocks a bounded path. The formula is valid when several clocks switch at the same instant. The triangular formulas make \(H_g\) jointly continuous in normalized phases and in \(g_k>1\), including edge endpoints; at the triple peak \(H_g(0)=-1/8\).

Set \(\xi=\phi_1+\phi_2-\phi_3\bmod1\). At the reference, all phases with \(\xi=1/2\) have \(H_g>0\). At least one phase has circle distance \(\ge1/6\) from its peak, at which that clock's off-peak stock is at least \(\sqrt{g_k}-1>1/8\). Compactness and continuity give a fixed \(\rho>0\) such that \(H_g>0\) for all nearby gains and phases with \(d(\xi,1/2)\le\rho\). In addition, for some fixed \(\eta>0\), \(H_g<0\) when all three phases have circle distance at most \(4\eta\) from zero. If \(D=0\), \(\xi\) is constant, and starting anywhere on the strictly feasible level \(\xi=1/2\) gives a bounded path.

At the reference the first two frequencies have irrational ratio. Their forward orbit from zero is dense in the phase two-torus. Choose a fixed finite time \(L\) such that the orbit segment of length \(L\) is an \(\eta/2\)-net in the supremum circle metric; denseness and compactness supply this finite time. By continuous dependence of the linear flow on its frequencies on the finite interval, after shrinking the gain neighborhood the same segment is an \(\eta\)-net for each perturbed pair, even when its ratio is rational. Translations preserve the net property, so it holds from every initial pair and at every starting time.

Now suppose \(0<|D|<\eta/L\), as holds off resonance in a smaller neighborhood. From any initial triple, \(\xi(t)=\xi(0)+Dt\bmod1\) reaches zero by some time \(t_0\le1/|D|\), then stays within \(\eta\) of zero throughout \([t_0,t_0+L]\). At some time in that interval the first two phases are both within \(\eta\) of zero. The third phase is then within \(3\eta\) of zero, contradicting the guard. This proves the path classification, with a finite bound \(1/|D|+L\) on time to a violation for *every* initial triple.

## Consequences for equilibrium and near-equilibrium

The physical game pays \(-1\) per live date, the indicated singleton column at a solo exit and zero at a joint exit. Give the three members of group \(k\) each a welfare weight of \(1/(g_k-1)\), the other four players weight zero. Each triplet solo yields exactly one and every other type of outcome yields at most zero. The [physical extraction and implementation](three-clock-affine-guard-equilibrium-payoffs.md) use only this payoff gap, the zero reward to each actual quitter, the structural auxiliary equations and the clock verification above. They apply at every nearby gain triple. In particular, any sequence of independent behavioral profiles for which terminal regret vanishes and terminal welfare tends to one yields a bounded path by that extraction. Conversely any feasible path has a uniform implementation with the given initial stocks and welfare one. A finite-horizon uniform profile gives the corresponding terminal inequalities by sending \(N\) to infinity for each fixed deviation, since expected bounded average payoffs converge to terminal payoffs for fixed strategies. Thus exact welfare-one uniform existence is equivalent to path existence. This neither assumes nor requires subgame perfection. The game also has a welfare-zero equilibrium for every gain triple: everyone quits immediately, leaving at least two rival quitters after any unilateral change.

To quantify the off-resonant gap, write \(R(\sigma)\) for the largest terminal-payoff gain from any unilateral behavioral deviation, and \(W(\sigma)\) for honest terminal welfare. For fixed nonzero \(D\),
\[
 \inf_{\sigma}\max\{R(\sigma),1-W(\sigma)\}>0 .
\]
Otherwise a sequence would contradict the preceding extraction. For the upper bound choose initial phases with \(\xi(0)=1/2\) and let \(T=\rho/|D|\). The true detuned orbit has nonnegative guard stock throughout \([0,T]\). Split at all switches and at \(T\), then subdivide into positive intervals of lengths \(s\le h\le1\). The three currently active players each get one solo trial, one per successive physical date, assigning unconditional within-interval mass \(a=(1-e^{-s})/3\) to each, by hazards \(a,\ a/(1-a),\ a/(1-2a)\). If nobody has quit after \(T\), prescribe a certain triplet solo and arbitrary play after surprise refusal.

With the *virtual* boundary payoff equal to the detuned stocks at \(T\), each honest interval boundary payoff is exactly the corresponding stock: the prescribed three singleton masses and remaining survival \(e^{-s}\) are the true integrated three-clock rates. After an earlier trial fails, conditioning deletes probability at most \(2a\) from the boundary's honest lottery. All payoff coordinates along the virtual calendar are therefore at least \(-C_0h\), uniformly in \(T,g\). For each scheduled player, all three active columns pay it zero, by the own zero diagonal and the zero triplet cross terms. Its stock is zero throughout the interval, including both endpoints, so both actions on its own date give identical expected continuation. On rival dates waiting preserves the honest conditional stock; a deviating quit pays exactly zero even on collision, and any excess of at most \(C_0h\) is charged once. Auxiliary players have no scheduled date and satisfy the same one-stop comparison. Finite telescoping bounds virtual regret by \(C_0h\) against every unilateral strategy.

For any deviator at least two honest rivals have trials in each complete interval, with conditional hazards at least \(a\). Consequently the chance of surviving to \(T\) is at most
\[
 \exp\!\left(-2\sum a\right)\le \exp\bigl(-2(1-e^{-1})T/3\bigr).
\]
Replacing the virtual boundary by the actual ending costs at most a bounded payoff range times this probability, for honesty and separately for every deviation. Honest play has exactly welfare one since every honest outcome is a triplet solo. Sending \(h\downarrow0\) yields the asserted terminal regret bound \(C\exp(-c/|D|)\). One can fix \(h\) at that scale to obtain a single calendar. The physical prefix has finitely many dates \(K\); normalized average payoffs through \(N\) differ from the terminal comparison by \(O(K/N)\) on absorbed histories, while arbitrary continuation after an early failure of the final prescribed solo costs at most the already bounded survival probability. Thus an all-large-horizons version follows at the same exponential scale. A [finite-window incentive and phase comparison](exact-incentive-cost-of-clock-detuning.md) gives a matching lower bound and computes the exact logarithmic rate.

## Implications for exact finite criteria

Near the reference, the bounded-path acceptance locus is the graph
\[
 g_3=\exp\!\left(\frac{\log g_1\log g_2}{\log g_1+\log g_2}\right).
\]
It contains no relatively open patch on which a nonzero real polynomial \(F(g_1,g_2,g_3)\) vanishes. For suppose otherwise and fix \(g_1=a>1\) in such a patch such that \(F(a,X,Z)\) is a nonzero polynomial; finitely many exceptional \(a\) can be discarded. The identity \(F(a,x,f_a(x))=0\) extends by real analyticity from an interval to all \(x>1\). Here
\[
 f_a(x)=a\exp\!\left(-\frac{(\log a)^2}{\log x+\log a}\right),\qquad
 a-f_a(x)\sim\frac{a(\log a)^2}{\log x}.
\]
Write \(F(a,x,z)=\sum_{j=0}^{d}x^j p_j(z)\) with \(p_d\) nonzero. Since \(f_a(x)\) stays bounded as \(x\to\infty\), the identity implies \(p_d(f_a(x))=O(1/x)\). But its absolute value is bounded below by a constant times \((\log x)^{-k}\), where \(k\) is the finite vanishing order of \(p_d\) at \(a\). This contradiction proves the claim.

Restrict to a patch over an open rectangle small enough for the local theorem. Any semialgebraic subset of this graph lies in a proper real polynomial zero set because it has empty ambient interior. Each such zero set meets the graph in a relatively closed nowhere dense set, by the preceding argument. Baire's theorem rules out a countable semialgebraic cover of the patch. Thus even allowing arbitrary fixed real constants, addition, subtraction, multiplication, division and order tests, there is no machine that halts affirmatively on exactly the positive instances of bounded path existence throughout this local family: the inputs traversing any finite accepting branch form a semialgebraic set, and there are countably many branches. This concerns *any* bounded path. The earlier [two-clock arithmetic test](arithmetic-of-semialgebraic-viability.md) concerned existence of an *exact semialgebraic viable set*. This new obstruction applies also to uniform Nash existence **at welfare one** in the completed games. It is a result for real input and does not by itself establish undecidability on rational input or obstruct unrestricted Nash existence.

**Periodic perturbations can still approach on the permitted surface.** Take positive integers \(q\to\infty\) and \(p\) closest to \(q\log2/\log3\). Put \(m_1=p(p+q),m_2=q(p+q),m_3=pq\), so \(1/m_3=1/m_1+1/m_2\). Let \(k=\lceil m_2/\log3\rceil\) and \(t=1+1/k\). All three rational gains \(t^{m_j}\) have commensurate log periods, satisfy the exact frequency relation, and converge to the reference. Indeed \(m_2\log t\to\log3\) and \(m_1/m_2\to\log2/\log3\), with the third determined by the displayed relation. On the strict feasible level they have periodic bounded paths made up of finitely many straight legs. They coexist with an open dense set of nearby triples with no bounded path. Perturbing only \(g_3\) at the reference destroys every bounded path in either direction. At the reference itself the two fixed clocks have irrational period ratio, so a periodic bounded path is impossible. Along this affine one-parameter family of singleton matrices a bounded path therefore exists at an isolated parameter yet *no* matrix in its neighborhood admits a periodic bounded path, even with arbitrary real coefficients and freely redesigned calendars. This directly rules out periodic approximation along a prescribed transverse coefficient family.

The phase classification, its economic application and the real-arithmetic obstruction were independently reconstructed as paper arguments. No new Lean result is claimed. Existing Lean checks cover parts of the original guard example, including its local irrational-power obstruction; they do not formalize the local gain classification or its exponential incentive estimate. [Original Lean scope](irrational-clock-leaf-lean-scope.md)
