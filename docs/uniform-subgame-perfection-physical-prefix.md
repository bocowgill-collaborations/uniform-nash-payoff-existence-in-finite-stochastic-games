# A finite iteration obstruction for unrestricted FC #7960

**Theorem.** If the [unrestricted target](uniform-subgame-perfection.md#exact-target) fails for a finite game, a finite number of applications of the operator below to the full payoff box empties at least one state's menu. The first application gives exactly the ordinary uniform Nash payoff menus, nonempty by the [independently replayed #7957 theorem](../verification/fc7957/README.md). Each later application tests whether compatible prices can be maintained while actual play already passes the physical average tests from a fixed cutoff.

The iteration is finite in the number of applications needed to witness failure. One application quantifies over arbitrarily long finite trees. The argument supplies no computable upper bound on their lengths.

## The cutoff tree for the exact problem

Let $B\ge1$ bound absolute rewards. For a fixed profile from state $s$ let $U_i(h,n)$ and $D_i(h,n)$ be respectively the honest and optimal unilateral expected **totals** for the next $n$ dates at a feasible history $h$. Both start at zero for $n=0$. For $U_i(h,n+1)$ take the expectation of $g_i+U_i(h',n)$ under the prescribed product and actual successor law. For $D_i(h,n+1)$ maximize the analogous expectation with $D$ over the current pure actions of $i$, with the same opponents. In particular an unsupported action uses the subtree at the actual $h'=(h,a,s')$. Backward induction proves the $D$ recursion against all behavioral deviations since after each public observation the deviator can choose an optimal residual plan. Both totals are continuous functions of finitely many prescribed probabilities. Perpetual play contributes the actual stage rewards.

For tolerance $q>0$, use the following root test at cutoff $k_0$, with some vector $x\in[-B,B]^I$:
$$
n(x_i-q)\le U_i(s,n)\le D_i(s,n)\le n(x_i+q)\qquad(n\ge k_0). \tag{1}
$$
At every feasible history of depth $j\ge1$ require $D_i(h,n)-U_i(h,n)\le 2qn$ for all $n\ge k_j$. A common cutoff at a given depth is equivalent to separate cutoffs there because that depth is finite.

Form the tree of finite cutoff strings $(k_0,\ldots,k_d)$ for which one profile and one root vector pass the listed tests through depth $d$. Include the empty string. At fixed cutoffs this is a closed condition on a compact product of simplexes and a box, by the finite recursions. In particular a string is feasible if every finite horizon truncation of its tests is feasible. An infinite branch has a simultaneous witness by nested compactness.

The exact target holds if and only if all states' trees have infinite branches for arbitrarily small common $q$. In one direction the original root bounds at tolerance $q/2$ imply (1). In the other take a common convergent subsequence of root vectors as $q\downarrow0$. Paste the profiles by recorded initial state and take the maximum root cutoff. The payoff error is at most $q$ plus the subsequence error, and the regret is at most $2q$ everywhere.

If the target fails, at some fixed tolerance a state tree is well-founded. There is then a strictly decreasing ordinal along **every** extension, the rank
$$
r(t)=\sup_{t^\frown k\ {\rm feasible}}(r(t^\frown k)+1),
$$
with empty supremum zero. Every such rank is countable by countable branching. Give a node on an infinite branch rank $\infty$, above every countable ordinal. Trees and ranks are monotone under relaxing the tolerance.

Every finite depth $d$ is feasible. Install the #7957 witness at the actual state at depth $d$ with error $q/4$. Back up the preceding stages by mixed Nash equilibria for the expected terminal prices, using the #7957 targets at depth $d$. The expected price under any unilateral plan is at most the backed-up price by induction, with equality under compliance. Starting at depth $j\le d$, for $n-(d-j)$ above the #7957 cutoff the error in (1) at the backed-up price is at most $q/2+2B(d-j)/n$. This gives the required finite list of cutoffs but allows its first entry to grow with $d$.

## The physical prefix operator

For a finite family of nonempty compact menus $X_s\subset[-B,B]^I$, define $\mathcal F(X)_s$ by the following test for $x\in[-B,B]^I$. For each $\eta>0$ there must be a cutoff $K_0$ and arbitrarily large $T\ge K_0$ with these data.

* Prescribe a product at every pre-action node of the actual $T$-stage public tree from $s$. At each leaf $h$ choose a price $z_h\in X_{s_h}$. Different occurrences of a successor may use different prices.
* In the game paying just this terminal vector, regret is at most $\eta$ at **every** node against every unilateral plan through the leaf. The honest expected leaf vector $y$ at the root satisfies $\|y-x\|_\infty\le\eta$.
* For each $K_0\le n\le T$, the physical $n$-stage totals at the root satisfy (1) with $q=\eta$ and target $y$.

All choices apart from $K_0$ may depend on $T$. At a fixed length the terminal test uses the same backward recursions as the physical test with zero stage rewards and the chosen vector at each leaf. This includes leaf prices after histories of probability zero. The [unsupported-child step of #7957](uniform-subgame-perfection-benchmarks.md#the-payoff-promised-after-an-unsupported-action) uses $m_i(s')+\xi\le W_i(a,s')+e$. In the prefix test a candidate price at the actual successor enters **all** current action comparisons. This allows a change in the admissible continuation to change the earlier promise as well.

Put $X^0_s=[-B,B]^I$ and $X^{m+1}=\mathcal F(X^m)$, stopping on the first empty state menu. The following properties justify the iteration.

1. The operator is monotone and has compact values, allowing the empty set. Closedness follows by using a nearby passing point at half the requested tolerance. Thus the iterates decrease.
2. $X^1_s$ is exactly the ordinary uniform Nash payoff set from $s$. Given such a payoff use it at every leaf, with an ordinary profile at sufficiently small tolerance. Conversely take passing prefixes of unbounded length at fixed tolerance with one cutoff and extract a pointwise limit of prescriptions, extending beyond each tree arbitrarily. All physical tests for a fixed $n\ge K_0$ pass to the limit at $x$ with error at most $2\eta$ in (1). This gives arbitrary accuracy at $x$.
3. For decreasing nonempty compact menus $Z^m$ with intersection $Z$, one has
   $$
   \mathcal F(Z)_s=\bigcap_m\mathcal F(Z^m)_s.
   $$
   For the nontrivial inclusion take $m$ so large that every point of every $Z^m_t$ lies within $\eta/4$ of $Z_t$. Such an $m$ exists by compactness and finiteness of the state set. Use the test at tolerance $\eta/4$ for $Z^m$ and replace each terminal vector by a nearby point of $Z$. Each honest or deviating terminal expectation moves by at most $\eta/4$ independent of the length and node. The physical totals are unchanged, and their reference $y$ moves by at most $\eta/4$. This preserves the test at $\eta$ with the same cutoff.

Hence if all finite iterates survive, the compact nonempty menus $X^\infty_s=\bigcap_m X^m_s$ satisfy $\mathcal F(X^\infty)=X^\infty$.

## Assembling one profile on all branches

In fact any nonempty compact family $X$ with $X\subseteq\mathcal F(X)$ suffices. Choose any $v(s)\in X_s$ once. For each tolerance choose strictly positive $\delta_j$, $j\ge0$, with $6\sum_j\delta_j<\varepsilon$. For generation $j$ cover every menu by a finite $\delta_j/2$-net of its members. Take the largest of the physical prefix cutoffs for these members at tolerance $\delta_j/2$, denoted by $K_j$. All these integers can be fixed before choosing any lengths. A generation-$j$ price $x\in X_s$ can now be served by a prefix with honest terminal vector $y$ within $\delta_j$ of $x$ and with both tests at precision $\delta_j$. Choose its length $T$ large enough that
$$
T\ge K_j,\qquad 2B K_{j+1}/T\le\delta_j.
$$
Start at the chosen root prices. At each leaf install a generation-$j+1$ prefix for its assigned price, including after an unsupported action. Continue on the full tree. The prescription is one behavioral profile because every history records its initial state and all intervening actions and states. No draw of a net point is used.

Let $e_j=3\sum_{k\ge j}\delta_k$. At every generation-$j$ start and all $n\ge K_j$, (1) holds for its assigned $x$ with error $e_j$. Prove this simultaneously for every generation by strong induction on $n$. For $n\le T$ the physical prefix bound and the distance to $y$ cost at most $2\delta_j$. For $n>T$ the first $T$ stages have that same bound under the restriction of any deviation. If $n-T\ge K_{j+1}$, induction bounds the remaining average at the actual leaf by its assigned price with error $e_{j+1}$ on the honest lower and deviation upper sides. The terminal test costs at most $\delta_j$ more on the upper side, and the price distance costs $\delta_j$. Take the length-weighted average of the two estimates. If $n-T<K_{j+1}$, the uncontrolled remainder instead costs at most $2B K_{j+1}/n\le\delta_j$ in the whole average. These bounds prove the induction, including a deviation choosing its continuation after observing the leaf.

At any internal history with $l$ stages left in the prefix, take its honest expected terminal price. For $n\ge l+K_{j+1}$ its error in (1) is at most
$$
\delta_j+e_{j+1}+2Bl/n.
$$
The terminal regret test is imposed at that very history. This bound permits a history-dependent cutoff. It also handles deviations that avoid an intended exit forever, since every realized path still traverses finite prefixes and the induction uses the physical stage rewards even on those paths. The same $K_0$ works at all initial states. This proves the claimed implication by contraposition.

## Strength and scope

Survival of the iterates is equivalent to the following stronger property. At every accuracy one can require (1) with that accuracy and some vector at **each** history, retaining a fixed root vector across accuracies. The preceding construction proves sufficiency. For necessity let $A_s$ be the compact set of possible limiting root prices in this stronger problem from $s$, taking sequences of arbitrarily accurate witnesses. Compactness follows by diagonal choice. The prices of all histories in such witnesses are uniformly $o(1)$-close to the menus $A_{s_h}$ as accuracy tends to zero. Otherwise restrict to the offending histories, pass to a common final state and a convergent sequence of their prices, and obtain a member of that state's menu.

Given a witness at accuracy $q$, truncate at any $T$ and pay its recorded depth-$T$ prices at the leaves. From every node the honest expected terminal price is within $2q$ of the node's own price, and any unilateral plan's expected terminal price is at most its price plus $2q$. Indeed follow that plan up to depth $T$, resume the witness at the realized leaf and send the horizon to infinity in (1) at the node and at the finitely many leaves. Thus terminal regret is at most $4q$. Replacing the leaf prices by nearby menu members adds $o(1)$ uniformly over $T$. The physical tests through $T$ use the original root cutoff with the correspondingly enlarged error. This gives $A\subseteq\mathcal F(A)$, hence $A\subseteq X^\infty$ by monotonicity. The construction gives the reverse inclusion.

For games in which every honest continuation has a convergent expected average, in particular ordinary quitting games, this stronger property follows from the original target by taking the honest continuation limits and shrinking the tolerance. The full target permits oscillation at nonroot histories. In that model an empty iterate by itself would refute the stronger property. Nonemptiness for every finite iterate in every game would prove unrestricted FC #7960.

### A necessary second application under the exact target

The [subsequence transfer](../archive/subsequence-equilibrium-transfer.md) gives a sharper test even if honest continuation payoffs oscillate. Assuming that paper lemma, **every** unrestricted #7960 root vector lies in $X^2$. For each witness at tolerance $\varepsilon$, choose a single increasing subsequence of horizons on which all honest expected averages converge at all feasible histories, by countable diagonal extraction. Denote the resulting prices by $u_h$. For every fixed finite tree, terminal regret with these leaf prices is at most $\varepsilon$ at every node. Indeed apply the history's deviation bound to a prefix deviation followed by resumption, let the common horizons tend to infinity, and use that subtracting a fixed prefix length changes bounded averages by $o(1)$. The honest terminal expectation equals $u_h$ by the same argument.

All the $u_h$ in these witnesses are uniformly $o(1)$-close to the corresponding $X^1_{s_h}$ as $\varepsilon\to0$. Otherwise restrict to offending histories along a sequence with a common last state and convergent prices. At each such history the profile has subsequential regret at most $\varepsilon$ and the chosen subsequential payoff. The transfer lemma supplies ordinary uniform witnesses there at these prices with errors tending to zero. Their limiting price belongs to $X^1$ at that state, a contradiction. Thus replace the terminal prices by nearby members of $X^1$. The cost is $o(1)$ in each terminal expectation independently of the tree size. The original root price and its subsequential value differ by at most $\varepsilon$, so the physical comparison holds with vanishing error and the original cutoff for every $T$ above it. This proves membership in $X^2$.

### A necessary one-stage recursion

Write $\mathcal N(X)_s$ for the set of Nash payoff vectors in one-stage games with scores
$$
\sum_{s'} P(s'\mid s,a) z(a,s'),\qquad z(a,s')\in X_{s'}.
$$
Whenever the iterates survive, $\mathcal N(X^\infty)=X^\infty$. To see this use the characterization by $A$ above. Paste arbitrarily accurate child witnesses below a Nash product of the scores to obtain a root witness. The extra first stage costs at most $2B/n$, and all child tests continue to hold. Conversely, take converging products and child prices in increasingly accurate witnesses from $s$. The terminal comparison just proved with $T=1$ shows that the limiting product is Nash at those prices and has the specified root payoff. Every limiting child price belongs to $A$.

## A limitation of the recursion

The fixed-point condition $\mathcal N(X)=X$ and ordinary Nash attainability alone do not guarantee a passing prefix. In the [strict five-player game](uniform-subgame-perfection-safe-degree.md) take only $r=(b,b,b,b,0)$ at the live state and the actual permanent prizes at absorbers. At timeout $r$ the effective core timeout is always $b$ in every coordinate, forcing all core players to wait by the weighted joining inequality. Any fifth mix is Nash and returns $r$. This gives $\mathcal N(X)=X$. The vector is an ordinary uniform Nash payoff. Prescribe a sure fifth Quit at the first date and two sure core quits after survival. A deviating fifth then earns $-3600$ on that later exit, while a core deviation at the first date can only replace $b$ by zero. The finite prefix costs vanish in average.

For clarity, this example excludes the prefix inference even with small **positive** terminal tolerance. At every live node the terminal core values are at least $b-O(\eta)$ uniformly in $T$. In detail set $a=b/4$. Starting at any last date with some terminal core quote below $a$, all later live quotes are at least $a$. On this suffix including that date, the [positive-receipt estimate](uniform-subgame-perfection-positive-reset.md#a-bound-on-fifth-player-quitting) gives
$$
\sum_t L_t H_t\le8\eta/a
$$
for $\eta\le a^2/88$, since forcing Wait until the leaf is an allowed deviation. Here $L_t$ is honest live survival from the chosen date. Suppressing all core quits on the suffix gives every core player exactly $b$ whether the fifth quits or the leaf is reached. The payoff change is at most $16B\eta/a$, contradicting the low quote for sufficiently small $\eta$. Thus all quotes are at least $a$ and the same estimate applies from the root. It gives the claimed bound from every date. Also $H_t\le4\eta/a$ at every date by the one-stage estimate.

With player 5 waiting throughout, the probability of a collision before any finite horizon is at most $24\eta/a$, by $X_t\le6H_t^2$ and summation with core survival weights. The physical payoff of that deviation at $n=T$ is at least $1-3601(24\eta/a)-2B/T$, since perpetual play and core singletons pay one. The fifth's expected terminal price at the root is at most $8\eta/a$, since it gets zero without a core exit. These violate the physical prefix test for all sufficiently small fixed $\eta$ and large $T$. This refutes using an arbitrary fixed point of $\mathcal N$ in place of the physical prefix test. The game itself has the positive degree proof.

## Missing implication

A proof by this route needs to exclude a first empty $\mathcal F(X^m)_s$ with $X^m$ generated by the preceding physical tests. One concrete test is whether $\mathcal F(X^1)$ survives adding a strategic pause at every state of a solved game, with an unchanged upper minmax for the owner. The [one-live-state proof](uniform-subgame-perfection-freeze.md) covers arbitrary rewards in this case. Its finite-state extension needs (6) for a comparison at the actual successor. The two-state example violates (6) and forces the initial price to change. A proof must allow joint reselection of the labels and predecessor actions. The [exact-label example](uniform-subgame-perfection-exact-labels.md) shows why fixing every internal quote to a common-subsequence menu can be too restrictive.
