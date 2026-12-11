# Matching local continuation prices at the same physical state

The [finite price balance hierarchy](finite-price-balances-for-uniform-nash-existence.md) has an alternative with a single metric error. It permits an arbitrarily large total visit count at each resolution. Its resource is the sum of price mismatches weighted by their full visit counts.

Take finitely many physical feasible entries (moves or leaves) with nonnegative weights $\mu_e$, honest child law $P_e$, parent $(s_e,w_e)$, and honest charge $c_e$ as in the [finite tree criterion](full-game-ceiling-certificates.md). Let
$$
 A=\sum_e\mu_e\delta_{(s_e,w_e)},\qquad B=\sum_e\mu_e P_e.
$$
A matching is a nonnegative finite measure $\pi$ on pairs $((s,w),(s,z))$ with the same physical state in each pair. Its second marginal is $B$ and its first marginal $A'$ is dominated by $A$. The unused parent mass $\rho=A-A'$ must be a probability supported on a prescribed physical root $s_0$. Measures here are finite atomic and the matching amounts to an ordinary nonnegative matrix. Define
$$
 J=\int\|w-z\|_1\,d\pi((s,w),(s,z)).
$$

**Equivalence.** The game has a uniform Nash payoff from $s_0$ if and only if these finite data can achieve $\sum_e\mu_e c_e+J\to0$. The specified-payoff version for $v$ adds $\int\|w-v\|_\infty\,d\rho(s_0,w)$ to the objective. If the residual may instead be anywhere on a fixed nonempty set of live states, the free-payoff version is equivalent to existence at some state of that set.

True finite trees supply the necessity direction. Pair every nonroot entry with the identical posted price assigned to it by its actual parent using the child's honest reach. The entire residual is the unit mass at the actual root and $J=0$.

For sufficiency, failure at $s_0$ would give a bounded statewise Lipschitz Bellman certificate $f$, with $f_{s_0}(w)\ge\alpha>0$ for all legal root prices and $f(z_e)-P_ef\le c_e$ at each entry, interpreting $P_e=0$ for leaves. Let $L$ be a common Lipschitz constant with respect to $\ell^1$ in price. Then
$$
 \int f\,d\rho=
 \int f\,d(A-B)+\int [f_s(z)-f_s(w)]\,d\pi
 \ \le\ \sum_e\mu_e c_e+LJ .
$$
The left side is at least $\alpha$, a contradiction as the costs tend to zero. For a prescribed payoff the certificate bound is $f_{s_0}(w)+\|w-v\|_\infty\ge\alpha$. Integrating gives the same contradiction with its extra penalty. If every state of a specified nonempty live set failed, the pointwise maximum of its finitely many root-specific certificates satisfies every Bellman and leaf inequality, is uniformly Lipschitz, and is uniformly positive at all candidate roots and their prices. This proves the last assertion.

The weights in $J$ are absolute visit counts. Merely requiring a typical match to have a small distance after normalizing the occupation by its total mass does not suffice. Neither smooth interpolation of a changing test nor an upper bound on total occupation is needed: one fixed failed-root certificate would witness failure for the entire sequence. The pairing is an accounting device. A statewise matching alone does not prescribe a physical strategy to a player who arrives at an unmatched price after a deviation. The established certificate equivalence yields the full behavioral equilibrium consequence. Finiteness here applies to each candidate array; the theorem supplies no ceiling on its number of entries across accuracies.

The [drift-count criterion](a-unit-bound-on-the-expected-number-of-continuation-price-increases.md) is a concrete way to leave nonnegative root mass near concentrated reference prices. Repeated price increases in the one-state [row example](first-price-moments-with-one-live-state.md) obstruct the unchanged source. The unresolved step for the full conjecture is to construct arbitrarily cheap physical entries and matchings in an arbitrary finite game. This is a paper equivalence derived from the smooth Bellman certificate theorem.
