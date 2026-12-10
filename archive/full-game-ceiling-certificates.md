# A smooth Bellman alternative for uniform Nash payoff existence

Fix a finite stochastic game with public states and actions, simultaneous moves, and independent behavioral randomization. Fix an initial state $s_0$. Let $m_i(s)$ be player $i$'s uniform upper minmax against independent opponents. Choose $M$ strictly larger than the absolute value of every physical stage reward, put $K=[-M,M]^n$, and set $K_s=\{w\in K:w\ge m(s)\}$. All vector comparisons below are coordinatewise. The theorem applies to any bounded running rewards and any physical transition probabilities.

**Theorem.** A uniform Nash payoff exists from $s_0$ if and only if the infimum of the finite-tree costs in (2) below is zero. It fails to exist from $s_0$ if and only if there are smooth functions satisfying (3) with $\inf_{w\in K_{s_0}}p_{s_0}(w)>0$. For a prescribed target $v\in K$, add $\|w_{\rm root}-v\|_\infty$ to the cost and replace positivity by $\inf_{w\in K_{s_0}}(p_{s_0}(w)+\|w-v\|_\infty)>0$.

The menus and local inequalities are explicit in the physical game. Existence for every initial state follows exactly when the free-target infimum vanishes separately at each state. Each start can select a convergent subsequence of its honest payoff vectors. For each tolerance the public initial state selects its corresponding profile, and the maximum of the finitely many thresholds works at all starts. This gives one target vector indexed by state and player and one ordinary profile working against every unilateral behavioral deviation at every sufficiently large horizon.

## Regional continuations

For a product mixed action $x$ at $t$ write $P_{a_i,x_{-i}}$ for the physical successor law with the indicated own action. Its escape bound for player $i$ is
$$
 c_i(t,x)=\max_{a_i}P_{a_i,x_{-i}}m_i .
$$
The finite-horizon upper minmax recursion and convergence give $m_i(t)\le c_i(t,x)$. Uniform upper-minmax punishments are available at every state. [Neyman, §1.1 and Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf)

For a nonempty state set $C$, form pairs $(b,d)\in K^2$, with $d\ge b$, by the following conditions.

1. There is a probability mixture of pairs $(t,x)$, $t\in C$. Each product has $P(C\mid t,x)=1$ and $c_i(t,x)\le d_i$ for all $i$. The mixture has mean stage reward $b$, and its marginal on states equals its mean successor distribution.
2. For each nonempty proper subset $B\subset C$, some product with the same closure and cap properties at some $t\in B$ has $P(C\setminus B\mid t,x)>0$.

Write $G_C$ for the closure of this set of pairs and $G_s=\bigcup_{C\ni s}G_C$. Put $H_s=\{b:(b,b)\in G_s\}$. These sets are compact and semialgebraic with the physical data and $m$ as parameters. For the first condition, Carathéodory applied to $(g(t,x),P(\cdot\mid t,x)-e_t)$ requires at most $n+|C|$ atoms. The flow coordinates sum to zero. Condition 2 has finitely many witnesses, and closure is definable by real quantifiers. Every $d$ in a represented pair dominates $m(t)$ throughout $C$. For a singleton this follows from an occupied product. For a larger $C$ apply the cut condition to each singleton. The inequalities persist under closure.

For every $(b,d)\in G_C$ and every $\eta>0$, from any state of $C$ there is one ordinary continuation with honest payoff within $\eta$ of $b$ and all unilateral payoffs at most $d_i+\eta$ for all sufficiently large horizons. The finite products crossing the cuts supply a strongly connected exploration graph. Mix a small exploration flow into the balanced occupation, approximate the resulting statewise weights by deterministic visit counters, monitor the resulting physical actions, and punish a detected deviation by the actual successor minmax. The coordinatewise estimate in the occupation proof bounds each deviator by $\max(b_i,d_i)+\eta=d_i+\eta$. For a pair in the closure first use a nearby represented pair. The finite actions used to approximate the occupation are implemented by independent moves at each public history. [Occupation and bridge proof, §§2–5](survival-occupation-bridges.md) · [Coordinatewise ceiling estimate](subsequence-equilibrium-transfer.md)

## The finite trees

A finite public tree starts at the actual state. At an internal node of state $s$ and ceiling $w\in K_s$, choose a product $x$ and a child ceiling $Z(a,t)\in K_t$ for every joint action and possible successor. Histories reached only by a deviator are included. Require
$$
 E_{a_i,x_{-i}} Z_i\le w_i\quad\text{for every }i,a_i,\qquad
 l=\sum_i(w_i-E_x Z_i). \tag{1}
$$
The expectations integrate over the physical successor and the indicated action law. The running charge $l$ is nonnegative.

A **good leaf** at $s$ selects $b\in H_s$ with $b\le w$. Its honest comparison payoff is $b$ and its charge is $\sum_i(w_i-b_i)$. A **timeout leaf** at $s$ has honest comparison payoff $m(s)$ and charge $1+\sum_i(w_i-m_i(s))$. Let $q$ be the honest probability of timeout and $u$ the honest expected comparison payoff. The expected total of the running and leaf charges is exactly
$$
 q+\sum_i(w_{{\rm root},i}-u_i). \tag{2}
$$
This follows by telescoping over the honest tree. At a good leaf the raw upper bound on a deviator is $b$; at a timeout it is $m(s)$. Backward induction using the maximum over an own action at each internal node gives the canonical ceiling $D$. It dominates the honest comparison payoff in expectation and it is no larger than any feasible ceiling on that same tree. It dominates the physical minmax at every node by (1)'s one-step lower floor $c_i(s,x)\ge m_i(s)$, applied inductively from the leaf floors. Thus canonical ceilings are feasible and lie in the bounded box.

**Implementation when (2) tends to zero.** Use the prescribed finite prefix. At a good leaf install the regional continuation. At a timeout use public attribution on the event of reaching a timeout and punish the labeled player at the observed state. Under any unilateral deviation the unconditional probability of reaching a timeout with a wrong label is $O_n(\sqrt q)$, with arbitrarily small slack. Apply the deterministic identification theorem to the stopped tree padded with fixed moves. Chance can be represented by a public participant acting after the joint action, and its label can be reassigned. The assigned label on a padded terminal path depends only on its finite prefix. There are finitely many leaves. With a common continuation tolerance $\eta$, all continuations and punishments meet their bounds once the residual horizon exceeds a common threshold. For total horizon $N$, the finite prefix and its variation in length cost at most $O(MT/N)$, where $T$ is the maximum tree depth. Honest payoff differs from $u$ by at most $\eta+2Mq+O(MT/N)$. Each deviator's payoff is at most $w_{{\rm root},i}+\eta+O_n(M\sqrt q)+O(MT/N)$, by (1) and the endpoint guarantees. Choose the tree before the horizon threshold. Sending the costs to zero proves the forward implementation, with a convergent subsequence for a free target. For a fixed target, (2) bounds $\|u-w_{\rm root}\|_\infty$, so its additional cost gives $u\to v$. [Alon et al., Theorem 2.6](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf) · [Finite-tree implementation](minmax-timeout.md)

**Extraction from a physical witness.** Temporarily allow a good leaf with honest payoff $b$, raw upper bound $d$, and $w\ge d$, for any $(b,d)\in G_s$. The leaf charge is still $\sum_i(w_i-b_i)$, so (2) remains exact. Take a fixed ordinary profile from $s_0$ whose regret is at most $a$ along a common diverging sequence of horizons. Along a subsequence its honest payoff has limit $y$. The continuation-account and regional-cell proof gives bounded accounts $B(h)$ for honest expected payoffs, harmonic under the honest law, and $D_i(h)$ for unilateral upper bounds, superharmonic against every $i$-deviation. They satisfy $B({\rm root})=y$, $D_i({\rm root})\le y_i+a$ and $D_i(h)\ge m_i(s_h)$ even off the honest tree. [Subsequence transfer, continuation accounts and recurrent cells](subsequence-equilibrium-transfer.md)

For any sufficiently small $\xi>0$, partition paths into finitely many cells by their recurrent state set and by bins of width $\xi$ for the limiting occupation and upper-bound accounts. At a sufficiently late fixed pre-action date $T$, outside an event of honest probability $\xi$, the state belongs to the recurrent set of a cell with conditional probability at least $1-\xi$. At each such good endpoint $h$, the cell gives $(b_E,d_E)\in G_{s_h}$ with
$$
 \|b_E-B(h)\|_\infty=O_M(\xi),\qquad d_{E,i}\le D_i(h)+O_M(\xi).
$$
Indeed the conditional cell mean gives a balanced closed occupation, the upper edge of the ceiling bin bounds its caps, and typical crossings of every recurrent cut furnish closed connecting products with arbitrarily small extra cap slack. The closure defining $G_C$ absorbs this last slack. The bound $|g_i|<M$ with a common positive margin also leaves room for bin endpoints and these perturbations. The conditional probability bound controls the honest mean through the martingale $B$; supermartingale domination of the conditional mean of the limiting $D_i$ gives the displayed ceiling comparison. These assertions hold at each selected endpoint, including those a deviator can deliberately reach. Endpoints of zero honest probability and all unselected endpoints use timeout.

The canonical root ceiling of this tree is at most $D({\rm root})+O_M(\xi)$. To see this use the endpoint bounds, $m_i(s_h)\le D_i(h)$ at timeouts, and iterate the original superharmonic inequality on the finite prefix. Its honest comparison payoff differs from $y$ by $O_M(\xi)$. Thus (2) is at most $na+O_{M,n}(\xi)$. Uniform physical witnesses give $a\to0$ with $y$ approaching the required target. This argument does not assert that the limiting ceiling in each recurrent cell equals its honest payoff.

**Removing positive terminal slack.** Suppose a tree with these larger menus has cost $e\to0$. By nonnegativity and telescoping, the honest expectation of $\sum_i(d_i-b_i)$ over good leaves is at most $e$. Replace any leaf with $\sum_i(d_i-b_i)>\sqrt e$ by timeout. Their combined honest probability is at most $\sqrt e$, and their individual upper bounds decrease because $m(s)\le d$. At the remaining good leaves compactness of $G_s$, uniformly over the finite state set, gives pairs $(b',b')\in G_s$ within $o(1)$ of $(b,d)$. Otherwise a subsequence of such pairs of vanishing slack would converge in one $G_s$ to a diagonal pair at positive distance from the diagonal menu. A state with empty diagonal eventually contributes no remaining good leaf. Replacing each remaining leaf by $b'$ increases its upper bound by at most $o(1)$ and alters its honest payoff by at most $o(1)$. The change in the honest mean at replaced timeouts is $O(M\sqrt e)$. Backward induction propagates the uniform upper bound error without a depth multiplier. The new canonical ceiling lies between the new honest mean and the old ceiling plus $o(1)$, hence it approaches the same target as the old root. The new timeout probability and (2) tend to zero. If $e=0$ exactly, classify positive-slack leaves as timeouts directly; they have zero honest probability. This proves necessity with the stated menus $H_s$.

## Smooth lower certificates

Seek real functions $p_s$ smooth on open neighborhoods of $K_s$, one per physical state, satisfying
$$
\begin{aligned}
 p_s(w)&\le 1+\sum_i(w_i-m_i(s)) &&(w\in K_s),\\
 p_s(w)&\le \sum_i(w_i-b_i) &&(b\in H_s,\quad b\le w\in K_s),\\
 p_s(w)&\le l+E_x p_{s'}(Z(a,s')) &&(\text{every assignment (1)}).
\end{aligned} \tag{3}
$$
Iteration over finite trees bounds $p_{s_0}(w)$ above by their cost. Strict positive infimum at $s_0$, or strict positive infimum after the stated target penalty, therefore certifies the relevant nonexistence. No positivity assumption is required at other states.

For completeness, extend ceilings to $w\in m(s)+[0,\infty)^n$, leaving all actual menus $H_s$ fixed. Denote the infimum of finite-tree costs with that root ceiling by $V_s(w)$. It lies between zero and the immediate timeout cost. It is Borel measurable. At each finite depth the sublevel with strict cost bound is the projection of finitely many finite-dimensional semialgebraic sets describing the tree, its labels, prescriptions and ceilings. Take the countable union over depths. The unbounded version has the same infimum over roots as the bounded version. For any tree replace all ceilings by its canonical ones. At the root this subtracts $\sum_i(w_i-D_i)$ from (2), at least the possible increase in $\|w-v\|_\infty$ for the prescribed-target variant. Every canonical ceiling lies in $K$. Thus if the appropriate bounded infimum is $d_*>0$, then $V_{s_0}(w)\ge d_*$ throughout its orthant in the free case and $V_{s_0}(w)+\|w-v\|_\infty\ge d_*$ in the prescribed case. Concatenating approximate child trees at the finitely many children gives (3) with $V$ on the enlarged orthants.

Choose a smooth probability density $k$ compactly supported in $(\delta,2\delta)^n$, using the same density at every state. On $w_i>m_i(s)-\delta$ put
$$
 p_s(w)=\int\left[V_s(w+y)-\sum_i y_i\right]k(y)\,dy .
$$
Local boundedness and convolution give smoothness. Translating the parent and every child by the same $y$ preserves every deviation comparison and the running charge. Subtracting $\sum_i y_i$ on both sides and integrating gives the internal inequality. Each leaf remains feasible at $w+y$, and its cost increases by exactly $\sum_i y_i$. Thus the leaf inequalities also hold. In the free case $p_{s_0}\ge d_*-2n\delta$. In the prescribed case $p_{s_0}(w)+\|w-v\|_\infty\ge d_*-(2n+2)\delta$. A sufficiently small $\delta>0$ proves the claimed strict positivity.

For rational physical data, $m$ is definable over the rationals using the finite discounted upper-minmax Bellman system and the quantifiers for its limit as the discount weight decreases to zero. Contraction determines each discounted vector uniquely. Each bounded-depth strict-cost test is therefore decidable in the first-order theory of real closed fields, also for a specified rational or real algebraic target. The resulting arithmetic upper bound for existence is $\forall k\ge1\ \exists T$ such that some depth-$T$ tree has cost below $1/k$. The argument gives no stopping bound for the depth search.

This is a paper proof. The established regional-controller and fixed-profile transfer results are its game-theoretic inputs. No exact positive smooth certificate or general argument excluding such certificates has been found for the full conjecture.
