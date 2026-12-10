# Removing public draws from a finite equilibrium program

A finite public tree in a finite stochastic game can be implemented with ordinary independent behavioral strategies when its public draws reveal sufficiently little about the players' continuation values. The bound below is uniform in the depth, branching, transition probabilities, and action sets. It fixes the draws on the entire tree before any player acts, so every deviator can anticipate their outcomes. A cutoff imposed before a large change in continuation value controls this extra information.

The earlier [public payoff variation argument](fixing-public-payoff-innovations.md) uses the martingale of an honest infinite-path payoff and then repairs the selected strategy. Here the martingale increments come from canonical best-response ceilings on a finite tree. A cutoff before a proposed jump gives an explicit tree-cost bound and preserves each retained physical product. That preservation is what permits the atom test below.

## Construction and bound

Use the [physical finite-tree theorem](full-game-ceiling-certificates.md) and allow [finite public draws](convex-bellman-public-splits.md). Work from a specified public starting state and with genuine good leaves or statewise minmax timeouts. Suppose the payoff box is \([-M,M]^n\). At each node write \(D\) for the vector of canonical unilateral best-response ceilings, pricing a good leaf at its actual payoff and a timeout at its actual floor. At a physical step \(D_i\ge E_{d_i,x_{-i}}D'_i\) for every own action. At a public draw \(D=ED'\) since its outcome is observed before the next decision. Let \(u\) be the honest mean comparison payoff and \(q\) the honest timeout probability. Define
\[
 e=q+\sum_i(D_i(\mathrm{root})-u_i),\qquad
 V=\mathbb E_{\rm honest}\sum_{\rm public\ draws}\|D'-D\|_2^2.
\]
Thus public variation \(V\) weights every possible draw by the probability that the honest program reaches it.

**Theorem.** For any \(b>0\), there is a finite ordinary tree of free cost at most
\[
 B=e+nb+(1+2nM)V/b^2.
\]
For a prescribed target \(v\) its cost including the target term is at most \(2B+\|D(\mathrm{root})-v\|_\infty\). Before any new timeout all physical product actions and physical successor laws are exactly the ones in the retained branches of the original program.

Sample independently one outcome with its assigned law for every public draw node, including nodes reached only under deviations. After the sample has been fixed, all branch choices are deterministic functions of physical history. Keep a public vector \(S\) initially zero. At a draw with selected child \(D'\), calculate \(S+D'-D\). If any coordinate would exceed \(b\), substitute a timeout in the current state **before** moving to the selected child. Otherwise update \(S\) by this increment. Ordinary physical steps leave \(S\) unchanged. The construction uses finite data; consecutive deterministic public nodes can be suppressed.

For each fixed sample assign provisional ceilings \(C=D+b\mathbf1-S\). On passing an accepted draw these are unchanged. At every physical node all unilateral Bellman inequalities still hold, since every immediately following child is assigned the same additive vector \(b\mathbf1-S\). Along every possible history \(C\ge D\). A real payoff at a good leaf, an original timeout, and the actual state floor at a newly triggered timeout are therefore no greater than the provisional ceilings there. This last comparison uses \(D_i(h)\ge m_i(s_h)\) even after a deviation. Backward canonicalization gives ordinary ceilings in the original bounded box. At the root they obey
\[
 u_i^\xi\le D_i^\xi\le D_i(\mathrm{root})+b
\]
for every fixed sample \(\xi\). These Bellman bounds hold even for a deviation deliberately steering toward the first new timeout.

In the joint honest law of samples and physical play, run the original uncut tree. The cumulative vector of draw increments alone is a martingale, with zero increment at physical nodes and conditional mean-zero increments at draw nodes. Its terminal second moment is \(V\). The maximal inequality gives probability at most \(V/b^2\) that any coordinate ever exceeds \(b\). Until the cutoff the coupled honest plays coincide. Thus the sample-averaged honest timeout increases by at most \(V/b^2\) and each honest payoff changes by at most \(2MV/b^2\). The nonnegative random quantity
\[
 A_\xi=q^\xi+\sum_i[D_i(\mathrm{root})+b-u_i^\xi]
\]
has mean at most \(B\). Choose a sample with \(A_\xi\le B\). Its ordinary cost is at most \(A_\xi\). Also \(D_i(\mathrm{root})+b-A_\xi\le D_i^\xi\le D_i(\mathrm{root})+b\), so \(\|D^\xi-D(\mathrm{root})\|_\infty\le B\). This proves both statements. For \(V=0\) take \(b\downarrow0\); for \(V>0\) the simple choice \(b=V^{1/3}\) bounds the cost by \(e+(n+1+2nM)V^{1/3}\).

Consequently, existence of an ordinary uniform Nash payoff is equivalent to the existence of publicly split finite trees along which both \(e\) and \(V\) tend to zero. The same holds for a specified payoff with its root target term. The ordinary-to-public implication uses no draws. In the other direction the physical finite-tree theorem attributes a rare timeout and installs true original minmax punishments. Consequently a square-root timeout error can enter the *physical* Nash tolerance. Choose the finite tree, its continuations and then a horizon threshold at each requested accuracy. Use a common payoff subsequence over the finitely many public starts for the free assertion. This separates the bound on finite-tree cost from the subsequent all-horizons implementation.

## Why spreading each quitting attempt over more dates does not suffice

In the [four-player partner game](required-atom.md) a sole quitter gets zero, its partner four, and the other two minus one. For a concrete completion set all multiple-quitter rewards to zero and perpetual waiting to minus one. All live upper minmax payoffs equal zero; immediate quitting guarantees zero and forever-waiting opponents cap the player's terminal payoff at zero. The only honestly closed live product is joint waiting and its flow is minus one, below every unilateral cap, so there is no live diagonal regional leaf. Absorbers can be collapsed to their real prizes in canonical programs: their only receipts and floors coincide, and treating arrival as good only reduces cost. The cited paper argument gives positive constants \(\eta_0,\delta_0\) such that any ordinary terminal \(\eta_0\)-equilibrium has a date at which unconditional absorption probability is at least \(\delta_0\).

Suppose publicly split trees from the live state have \(e\to0\) and a common bound on their per-date conditional honest exit hazards tending to zero. Then \(\liminf V>0\). Otherwise pass to a subsequence with \(V\to0\) and apply the theorem. In the retained prefix the unconditional honest absorption probability on a given date is bounded by the original conditional hazard bound. All new or existing honest timeouts together have probability at most \(B\to0\), so continuing after them can add at most \(B\) to any one date's unconditional atom. Physical minmax implementation gives ordinary uniform regret tending to zero, hence terminal regret tending to zero: for each fixed profile and deviation let the horizon tend to infinity and use bounded convergence. The two conclusions contradict the required atom. The public-signal construction of Solan and Solan subdivides individual trials; this calculation shows why a bound on trial size alone cannot establish vanishing public variation. The example has a physical equilibrium with all four players quitting immediately, so it tests this proof mechanism only. [Solan and Solan, §§3.3.5–3.4](https://arxiv.org/pdf/1707.02598#page=29)

This is a paper proof. The fixed-sample inequalities, selection of a single sample, and four-player application were independently reconstructed. The open question is whether arbitrarily cheap programs with vanishing public variation can always be selected, allowing genuinely simultaneous attempts and the full menus of physical continuations.
