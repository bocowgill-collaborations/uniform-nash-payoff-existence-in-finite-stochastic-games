# A four-player two-phase equilibrium with one freely variable payoff direction

Use the [four-player partner game and its previously verified two-date cycle](generic-partner-pair-cycle.md). Opposite players are partners. Phases alternate between active pairs $\{0,1\}$ and $\{2,3\}$. A solo pays its quitter zero, its partner four, and its two other opponents minus one. An active adjacent pair's joint exit gives $c=1/10$ to its members and $B=1$ to the outsiders. The full table, including triples, is needed for the previously checked strict incentives of the outsiders to wait. Each active player independently exercises with probability $p$. Write $s=1-p$, active value $A=cp$, and inactive value $I=(1+c)p/(1-p)$. The pricing equations give $1+c=2s^2+s+cs^3$. The right side is strictly increasing and comparison at $s=1/2,3/5$ shows $2/5<p<1/2$. Every unilateral deviation faces a positive rival hazard in each phase.

At a small perturbation $w$ of the continuation price in a given phase, indifference for active player $i$ sets its peer's probability to $p_{\rm peer}=w_i/(1+c+w_i)$. The active player's stage value is $cp_{\rm peer}$. These equations are regular and the strict unused-action bounds persist. Put

$$
L=s^2/(1+c),\qquad a=cL,\qquad b=s^2.
$$

In the ordering of pairs $(0,1)\mid(2,3)$ the two derivatives of the stage payoff maps are

$$
D_0=\begin{pmatrix}aI&0\\ C&bI\end{pmatrix},
\qquad
D_1=\begin{pmatrix}bI&C\\0&aI\end{pmatrix},\qquad
C=L\begin{pmatrix}-1-2p-sA&4-2p-sA\\4-2p-sA&-1-2p-sA\end{pmatrix}.
$$

For example, inactive player 2 gets four when only its partner 0 exercises and minus one when only 1 exercises. Both exercising gives one, and both waiting yields $w_2$. Differentiating its expected return first in the two hazards and then in the peer's price gives this row of $C$. Omitting the cross dependence of a player's hazard on the other active player's price reverses the two entries.

On the symmetric and antisymmetric axes within each pair, $C$ has eigenvalues $d_+=L(3-4p-2sA)$ and $d_-=-5L$. For either $d$ the full-period product has trace $d^2+2ab$, determinant $(ab)^2$, and positive eigenvalues (equivalently, these are the squares of the roots of $t^2-dt-ab=0$). The smaller eigenvalue is at most $ab<0.012$. The larger exceeds one exactly when $|d|>1-ab$. Now $|d_-|>25/22>1$ and $0<d_+<0.46$. Thus the period derivative has three stable directions and precisely one unstable direction. All bounds use the displayed interval for $p$; no numerical root search is involved.

The [continuation theorem](hyperbolic-continuations-in-quitting-games.md) now applies. In any finite collection of live states let the four core owners keep their ordinary wait/exercise actions. Every exercise absorbs. Permit arbitrary state and joint-action dependence of the owners' terminal rewards within a sufficiently small neighborhood of the base table, arbitrary bounded live rewards, arbitrarily many additional strategic actors with arbitrary payoffs, and arbitrary physical live transitions after unanimous core waiting. The game has an exact terminal Nash profile with $O(1/N)$ physical regret. From each initial live state the starting projection on the one-dimensional unstable direction can be prescribed in a nontrivial interval. The remaining three core coordinates and the added actors' payoffs are selected by the proof. The base game has no stationary terminal Nash and has a positive stationary regret gap; the theorem does not assert that every multistate replica retains this gap.

The [Lean verification](partner-cycle-multipliers-verification.md) proves the four scalar root bounds and exhausts all real roots, starting from the interval for the hazard. The identification with the two phase matrices and the equilibrium application are paper proofs.

Solan and Vieille already constructed a four-player quitting game requiring nonstationarity and implemented a two-date cycle. The reference here is the explicit partner table in the linked previous note. The calculation here concerns the derivative of its full payoff cycle and the multistate continuation it supports. No assertion of publication priority is made. [Solan and Vieille, *Quitting Games*, §3](https://www.math.tau.ac.il/~eilons/quitting19.pdf)
