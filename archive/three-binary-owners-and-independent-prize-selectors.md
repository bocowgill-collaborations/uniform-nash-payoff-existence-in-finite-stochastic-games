# Uniform Nash payoffs with three binary owners and independent strategic prize selectors

**Theorem.** There is one public live state. Each of at most three owners chooses wait or exercise. An arbitrary finite number of other players, called selectors, simultaneously choose actions from their respective nonempty finite sets. Every nonempty exercising coalition leads to a permanent payoff vector, whose mean can depend arbitrarily on the coalition and the entire selector action profile. All waiting leaves the state live and earns a bounded payoff vector that can likewise depend on all selectors' actions. States and actions are public. The game has a uniform Nash equilibrium payoff under independent behavioral strategies. For each tolerance the same strategy profile works against all unilateral behavioral deviations, from every initial state and at every sufficiently large average-payoff horizon.

Each owner has two actions, including exactly one waiting action. Each selector has only nonexercising actions. With zero owners a stationary repetition of a mixed Nash equilibrium of the finite selector stage game suffices. Below there is at least one owner.

Let $I$ be the owner set and $K$ the selector set. Write $r_i^J$ for the cash-date permanent mean on absorption by $J$, $g_i$ for the live flow, $s_i=r_i^{\{i\}}$ for each owner's own singleton, and $m_i$ for each participant's physical uniform upper minmax against independent opponents. Use $r_i^j$ for a singleton. At a product of selector marginals $w=(w_k)_{k\in K}$ these functions mean their multilinear expectations. A unit delay in starting the permanent payment changes expected averages by $O(1/N)$ uniformly. An initially absorbing state's payoff is its permanent vector.

## Security of one selector against the other selectors' actual product

For each $k\in K$, with other selectors' product $u_{-k}$ held fixed, put
$$
 D_k(u_{-k})=\{z_k\in\Delta(A_k):
  g_k(z_k,u_{-k})\ge m_k,\quad
  r_k^j(z_k,u_{-k})\ge m_k\quad\text{for every }j\in I\}.
$$
This set is nonempty for every $u_{-k}$. To prove this, fix a lottery $\beta$ over the live row $0$ and singleton rows $j$, initially with $\beta_0>0$. Hold the other selectors at iid draws from $u_{-k}$. At stage discount weight $\lambda>0$, have each owner $j$ independently use stationary exercise odds $\lambda\beta_j/\beta_0$. If $S$ is one-date survival, exercise by exactly $j$ has probability $S\lambda\beta_j/\beta_0$, and nonsingleton exercise has probability $O_\beta(\lambda^2)$. The exit law does not depend on $k$'s current choice, and the opponents use the same product after every history. Its best discounted payoff against these opponents is therefore
$$
 \max_{a_k}
 \frac{\lambda S g_k(a_k,u_{-k})+
       \sum_{J\ne\varnothing}P(J)r_k^J(a_k,u_{-k})}
      {\lambda S+1-S}.
$$
This bounds the discounted upper minmax from above. Letting $\lambda\downarrow0$ gives
$$
 m_k\le\max_{a_k}\left[
  \beta_0g_k(a_k,u_{-k})+\sum_j\beta_jr_k^j(a_k,u_{-k})\right].
$$
Here the discounted independent-opponents' upper minmax converges to the uniform upper minmax in a finite perfect-monitoring game. The endpoint $\beta_0=0$ follows by continuity. Finite matrix minimax, with $\beta$ as the minimizing player's simplex, now gives $D_k(u_{-k})\ne\varnothing$. This uses separate independence of the owners and of the other selectors. [Neyman, Corollary 1(a) and its preceding paragraph](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

The finitely many inequalities defining $D_k$ are affine in $z_k$ and jointly continuous in $(z_k,u_{-k})$. Its values are compact and convex, and its graph is closed. In particular the set
$$
 {\cal D}=\{w:w_k\in D_k(w_{-k})\text{ for all }k\}
$$
is nonempty by Kakutani. For arbitrary numbers of owners a sufficient hypothesis for this proof is
$$
 \left|\{i\in I:s_i(w)\ge m_i\}\right|\le3
 \qquad\text{for every }w\in{\cal D}. \tag{1}
$$
Thus the bound applies only to owners who can be asked to exercise alone at a possible common security product. When there is just one selector, the security correspondence has no opponents' argument and its selection can be fixed in advance; it suffices in that case that one such mixture has at most three affordable owners. With several selectors the existence of one product with that cardinality by itself does not select it as a limit of the calibrated fixed points. Another sufficient condition is a fixed product $z$ with at most three affordable owners such that $z_k\in D_k(u_{-k})$ for every $k$ and every $u_{-k}$; one may then use $z_k$ throughout the calibration instead of choosing it from $D_k$. These two sufficient hypotheses and the unconditional theorem with at most three owners are the scope of the result proved here.

## Fixed point with independent physical marginals

Fix $\lambda,\eta>0$ tending to zero, and write $p=(p_i)$ for independent owner probabilities, $P(J)$ for the one-stage quitting-coalition law, $S=P(\varnothing)$ and $e=1-S$. Choose $t=t_\lambda(e)$ continuous, equal to one for $e\le\sqrt\lambda$, zero for $e\ge2\sqrt\lambda$, and affine between. The auxiliary variables for each selector are a security selection $z_k$, an unconstrained proposal $y_k$, and the physical marginal $w_k$. Use the following correspondences on the product of all simplexes and owner marginal intervals.

- Each $z_k$ is chosen from $D_k(w_{-k})$.
- Each $y_k$ maximizes over the whole own simplex the expected numerator
  $$
  \lambda Sg_k(y_k',w_{-k})+\sum_{J\ne\varnothing}P(J)r_k^J(y_k',w_{-k}).
  $$
- Update each $w_k$ to the singleton value $t z_k+(1-t)y_k$. All physical labels are drawn from the **product** of these actual marginals.
- Each owner facing the input rivals chooses its stationary hazard to maximize
  $$
  \frac{\lambda S b_i^\eta(w)+\sum_{J\ne\varnothing}P(J)r_i^J(w)}{\lambda S+e}.
  $$
  For this response hold $w$ fixed. Here $b_i^\eta(w)$ is $s_i(w)-1$ if $s_i(w)\ge m_i$, $g_i(w)$ if $s_i(w)\le m_i-\eta$, and the continuous linear interpolation of those two values across that strip (weight $\max(0,\min(1,1+(s_i(w)-m_i)/\eta))$ on the former).

The proposal objective is affine in the actor's own marginal on a fixed compact simplex. Security selection is a separate feasibility correspondence. No maximization over $D_k(w_{-k})$ and no lower semicontinuity of that correspondence are needed. The owners' objectives are ratios of affine functions in their own marginal with positive denominators. All response sets are nonempty compact convex and all graphs are closed. The singleton updates are continuous. Kakutani gives a fixed point. The calibration constructs an auxiliary product of marginals; it introduces no common random draw between the selectors. [Kakutani (1941)](https://doi.org/10.1215/S0012-7094-41-00838-4)

## The owner comparisons and the three possible limiting regimes

The owner arguments of the [one-selector theorem](three-exercise-owners-and-one-strategic-selector.md) apply at every fixed physical product $w$. All their unilateral cash prices depend on this single product, whatever the current designated volunteer. Specifically, if $s_i(w)<m_i$, then $g_i(w)\ge m_i$ and $r_i^j(w)\ge m_i$ for every rival $j$. Opponents can cap $i$ by fixing $w$ and waiting forever, or by fixing $w$ and having just $j$ exercise at a small stationary rate. These caps are respectively $\max(s_i,g_i)$ and, up to a vanishing collision and finite-horizon error, $\max(s_i,r_i^j)$.

If $e=0$ at any fixed point, $t=1$ and $w\in{\cal D}$. Every owner is strictly unaffordable because an affordable owner would prefer cash to $s_i(w)-1$. An all-wait profile has $g_i(w)\ge s_i(w)$ for the owners and $g_k(w)\ge m_k$ for all selectors. The monitoring argument below implements it.

Otherwise pass to a convergent subsequence of positive-hazard fixed points, including all marginals and $t$. A star denotes a limit.

1. **Positive limiting hazard.** Eventually $t=0$ so $w_k=y_k$ for each selector. Each selector satisfies the actual one-step terminal best-response inequalities against the other selectors' actual product. For owners, the bounded auxiliary live flow drops out of the limiting Bellman comparison. The stationary terminal payoff is consequently superharmonic under every pure unilateral override, scoring survival at that payoff. With two positive owner hazards, every deviator faces a geometric absorption bound and iteration gives terminal Nash and $O(1/N)$ average-payoff errors. With a single positive owner $i$, its terminal receipt is $s_i(w^*)$. This price covers $m_i$: if it were strictly below, its auxiliary live flow would eventually be physical and its optimal discounted value against the fixed physical product would be at least the physical discounted upper minmax tending to $m_i$. Run the stationary product for a fixed long prefix, then punish $i$ if the state is still live. Against every other unilateral deviator the tail probability is at most $(1-p_i^*)^T$. Against $i$ a cash before the deadline pays $s_i(w^*)$ in conditional expectation and its punishment caps the residual average by $m_i$ plus tolerance. This is the [positive-hazard transfer](three-exercise-owners-and-one-strategic-selector.md#if-the-limiting-hazard-is-positive).
2. **Vanishing hazard and $t^*=1$.** In either vanishing-hazard case let $\theta$ denote the limiting singleton identity lottery conditional on exit. Joint exercise given exit has probability $O(e)$. For conditional terminal receipt $F_i$ the owners have $F_i\ge s_i(w)-O(e)$. If $s_i(w)<m_i$ this follows from the rival-singleton caps above. Otherwise cash now gives at least $s_i(w)-Ce$ and the stationary live flow is $s_i(w)-1$. Clearing the positive denominator in the discounted comparison gives $e(F_i-s_i(w))\ge-Ce^2+\lambda S(1-Ce)$. Strictly unaffordable limit owners have physical live flow eventually and value at least the physical discounted upper minmax; cash now cannot be optimal and hence is absent eventually. Thus $\theta$ is supported on affordable owners and $\sum_j\theta_jr_i^j(w^*)\ge s_i(w^*)$ for each owner. In this regime $w_k^*=z_k^*\in D_k(w_{-k}^*)$ by closed graph, even if $t$ was strictly below one before the limit. By (1) there are at most three affordable owners. On their rows and columns the zero-diagonal matrix $r_i^j(w^*)-s_i(w^*)$ has a nonnegative feasible lottery. The [three-owner classification](three-owners-with-a-strategic-prize-selector.md#a-finite-alternative-on-the-singleton-columns) constructs a constant pure volunteer, a constant complementary lottery, or a complementary three-phase cycle. An omitted owner's future prices are discounted means of singleton rewards each at least $m_i>s_i(w^*)$. Every selector's singleton prices individually cover its floor. The [finite path calendar](freezing-a-strategic-prize-selector.md#lifting-the-gradual-branch) with the selector monitoring described below implements the resulting payoff vector.
3. **Vanishing hazard and $t^*<1$.** Now $e>\sqrt\lambda$ eventually and $\lambda/e\to0$. Thus $u_i=\sum_j\theta_j r_i^j(w^*)$ covers $s_i(w^*)$ for every owner and equals it whenever $\theta_i>0$ by the immediate cash comparison at a supported action. For each selector, dividing its proposal comparison by $e$ gives
   $$
   \sum_j\theta_jr_k^j(y_k^*,w_{-k}^*)\ \ge\
   \sum_j\theta_jr_k^j(z_k^*,w_{-k}^*)\ \ge\ m_k .
   $$
   The second inequality uses closed graph of security selection. Both $z_k^*$ and $y_k^*$ now cover the floor against the **same** product of opposing actual marginals. Since payoffs are affine in $k$'s own marginal, $u_k=\sum_j\theta_jr_k^j(w^*)\ge m_k$. Multilinearity in the entire product introduces no comparison of mixed cross terms. Repeat short cells that allocate each singleton its exact conditional share $\theta_j$. At a cell boundary every nominal future payoff equals its respective $u$. Within a cell of operational length $h$ it differs by $O(Mh)$ for bounded absolute payoffs $M$. Thus every selector's price is at least $m_k-O(Mh)$ even where particular singleton rows fall below its floor. The owner comparisons, endpoint, and horizon conversion are the [complementary-lottery transfer](three-exercise-owners-and-one-strategic-selector.md#if-the-calibration-stays-away-from-one).

The bound (1) enters only in case 2. In particular, case 3 allows arbitrarily large support of a complementary lottery.

## Monitoring several selectors

At a trial for designated owner $j$, each selector uses fresh independent $w_k^*$. For the test of selector $k$, use the score of its own reported action
$$
 d_{kj}(a_k)=r_k^j(a_k,w_{-k}^*)-r_k^j(w^*).
$$
It is bounded and has mean zero under $w_k^*$. Monitor each actor separately, punishing the first detected selector at its physical uniform upper minmax after a surviving date. Fix any ordering to resolve simultaneous detections. The scores depend on the actor's own observable action and the public trial, not the other actors' realized labels. In particular a deviation by $k$ cannot contaminate an honest selector's test.

For the all-wait case use $g_k(a_k,w_{-k})-g_k(w)$ and growing deterministic blocks of lengths $B+b$, $b=1,2,\ldots$. Reject on a block mean above tolerance. For an honest actor the block tail probabilities are summable and their sum vanishes as $B\to\infty$ by bounded iid concentration. A union bound handles the finite number of actors, including against an owner stopping on past labels. Under a selector deviation, its gain in completed passed blocks is bounded by tolerance times their length. The first rejected or last incomplete block uses $O(B+\sqrt N)$ dates. Conditional expected payoffs can be replaced by the own-action score using independence of the other current labels. More explicitly, the sum of differences between actual flows and their conditional expectations has mean zero when stopped just after the rejected block, the horizon, or the first alarm, since whether a given date is reached depends only on the past. Wrong-target alarms have vanishing total probability and the continued punishment is bounded at every long residual horizon. This proves the same all-wait transfer as for one selector.

For a finite absorbing calendar through operational time $T$, the existing single-actor score estimates apply separately. For clarity, in a trial with honest exit probability $p$ use increment $p\,d_{kj}(a_k)$. Split trials if needed so that the maximum $p$ is at most $h$. The cumulative nominal hazards before the endpoint are bounded in terms of $T$ (for example, their sum is at most $T$ if $T$ is the sum of their negative log-survival probabilities). Stop at the first upper crossing of a chosen threshold $b>0$ by a selector's cumulative score on surviving trials. One may pre-sample each honest selector's entire tape along the deterministic all-wait calendar. Its centered score partial sums have total variance at most $4M^2Th$. The maximal inequality bounds its crossing probability by $4M^2Th/b^2$, including against another selector or an owner who chooses when to quit using earlier labels. Sum these bounds over the honest selectors. An alarm on the final absorbing date has no continuation effect.

For a deviating selector $k$, before stopping, all owner exercise coins are prescribed and independent of every current label. Conditional on the public past and $a_k$, the mean cash reward at the designated owner's possible quit is $r_k^j(a_k,w_{-k}^*)$. Thus the expected one-date gain over the nominal continuation, assigning the surviving child its nominal price before substituting a punishment, equals the expected own-action score increment. Sum these equalities over dates reached before stopping, including the date of the crossing or absorption; the indicator of reaching any such date is determined before its fresh draws. The pathwise total of increments up to this stopping point is at most $b+2Mh$. A correct punishment following survival substitutes a continuation at most $m_k$ plus its accuracy for a nominal price at least $m_k-O(Mh)$. In the cyclic case singleton security gives the floor throughout, up to the finite-calendar approximation. A wrong-target alarm costs at most $2M$ times its small probability. Under an owner deviation, all selectors are honest and the same union bound controls any change caused by an alarm. Before such a change the owner sees only past labels; a fresh product $w^*$ is used on every trial. Its conditional solo alternative therefore remains $s_i(w^*)$ on every trial. These comparisons handle arbitrary behavioral timing.

As in the cited calendar proofs, with at least two infinite volunteers any deviator reaches the finite endpoint with vanishing probability as $T$ increases; the selector cannot alter owner survival. With one infinite volunteer use a final certain cash offer to that owner and punish its public refusal at its physical floor. The other participants reach this exceptional date with vanishing probability. For each tolerance choose the finite operational endpoint first, the score threshold and sufficiently fine trials next, and the physical horizon threshold last. The finite prefix contributes $O(M\,\mathrm{length}/N)$, and only finitely many possible punishment targets require a common long-residual-horizon bound. This gives both original uniform inequalities with one fixed payoff vector from the selected branch. No external device and no subgame-perfect punishment are used.

This is a paper proof. The full multiple-selector theorem and fixed point have no Lean formalization here. The [Lean block estimates](rare-trial-monitoring-verification.md) verify the indicated single-block scalar inequalities; the independence, stopping, fixed-point, and equilibrium arguments above are mathematical proofs. Games with several live states and general games with four or more affordable exercise owners remain outside this result.
