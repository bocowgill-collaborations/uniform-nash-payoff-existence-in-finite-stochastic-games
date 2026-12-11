# Reachable good payoffs and localization of continuation ceilings

Use the [physical finite-tree criterion](full-game-ceiling-certificates.md). Let $B_s$ be the union of the compact diagonal good-reward menus at all states physically reachable from $s$ by a positive-probability path under some choice of actions, including $s$ itself. Write $H_s=\operatorname{conv}(B_s)$, taking the hull of the empty set to be empty. These sets are compact in finite dimensions. Fix an initial state $s_0$ and use the sup norm on the payoff box $[-M,M]^n$.

**Pruning.** At a positive-honest-probability history $h$ in an actual finite feasible tree, let $C_h$ be the conditional expected total charge of its subtree, starting with the charge at $h$ itself. Let $q_h$ denote the conditional timeout probability and $b$ the final comparison receipt (the diagonal good reward or the timeout state's floor). If $w_h$ is the ceiling there, telescoping and each coordinate's honest supermartingale inequality give

$$
 C_h=q_h+\sum_i(w_{h,i}-E_h b_i),\qquad w_h\ge E_h b .
$$

Let the original undiscounted nominal tree charge, plus any prescribed root discrepancy, be at most $e$. The nonnegative process $C_h$ is an honest supermartingale: its current value equals the current charge plus its expected successor value. Stop immediately before executing the first instruction with $C_h>\delta$, where $0<\delta<1$. The honest probability of a cut is at most $e/\delta$, by the maximal inequality (equivalently sum the original expected charges in the disjoint cut subtrees). Mark any first zero-honest-probability child for timeout as well. Put the physical state floor at every new timeout. This preserves every unilateral upper bound at its parent because the old assigned ceiling dominated the floor. All still-relevant deviation-only children are thereby covered.

The extra expected charge caused by an honest cut is at most $1+2nM$ times its probability. At a nonroot cut with old ceiling $w$, the new timeout costs one and reducing the child ceiling to $m(s)$ raises its parent's expected running charge by the honest weight times $\sum_i(w_i-m_i(s))$. The old subtree charge removed was nonnegative. This gives total charge at most $e+(1+2nM)e/\delta$, with the same target convention. If the root itself is cut, lowering its ceiling can increase root discrepancy by at most $\sum_i(w_i-m_i(s_0))$, already covered by the same bound. Null cuts have zero honest cost.

At a retained history $q_h\le C_h\le\delta<1$, so its conditional good-leaf mean $g_h$ exists and belongs to $H_{s_h}$. Since $\|E_h b-g_h\|_\infty\le 2M q_h$ and $\|w_h-E_h b\|_\infty\le C_h-q_h$, one obtains

$$
 \operatorname{dist}(w_h,H_{s_h})\le\max(1,2M)C_h .
$$

Both the supermartingale and this estimate refer to the original tree at retained histories. The pruning keeps their original internal ceilings.

**Minimal face at a prescribed target.** For any sequence of feasible trees of total charge plus root discrepancy tending to zero at $v$, put $H=H_{s_0}$. The preceding root estimate implies $v\in H$. Let $F$ be the smallest face of $H$ containing $v$, the intersection of all such faces. Every nonempty face $E$ of a closed finite-dimensional convex set is closed: take $y$ in its relative interior and $x$ in its closure. The closure lies in the original set, while $y+\epsilon(y-x)\in E$ for sufficiently small $\epsilon>0$. The face property on the segment through $y$ gives $x\in E$. Thus $F$ is compact.

Every probability law on $H$ of mean $v$ is supported on $F$. If a Borel event has probability strictly between zero and one, the barycenters conditional on that event and its complement lie in $H$. Since their strictly weighted mean belongs to $F$, both lie in $F$. Events of probability one have barycenter $v$. A countable family of closed balls disjoint from $F$ covers $H\setminus F$. The barycenter on any positive-probability such ball would also lie in that closed convex ball, a contradiction.

Conditional on reaching a good leaf, the laws of its reward in the original trees have mean tending to $v$, by the root estimate and $q_{\rm root}\to0$. By weak compactness on $H$, and continuity of distance to $F$, this implies

$$
 A_0=E[\mathbf1_{\rm good}\operatorname{dist}(b,F)]\longrightarrow0 .
$$

Indeed any subsequential weak limit of the conditional good laws has mean $v$ and is supported on $F$. Define $A_h$ as the corresponding conditional expectation using the original tree. It is an honest nonnegative martingale up to termination. Apply the same stopping rule to $C_h+A_h$, choosing $\delta\to0$ so that $(e+A_0)/\delta\to0$, for example the square root of $e+A_0$ when positive. A sequence of positive thresholds tending to zero handles indices with $e+A_0=0$. The expected cut charge is now at most $(1+2nM)(e+A_0)/\delta$. On the original subtree from a retained node replace the comparison receipt of a good leaf by a nearest point in $F$, and that of a timeout by an arbitrary point in $F$. Convexity puts the mean of these replacements in $F$, so

$$
 \operatorname{dist}(w_h,F)
 \le A_h+2M q_h+(C_h-q_h)
 \le A_h+\max(1,2M) C_h .
$$

These replacements are used only in this estimate. The physical tree keeps its genuine good option or timeout. Thus every retained internal price approaches $F$ uniformly. It also approaches its own $H_{s_h}$ uniformly. For each state whose intersection $F\cap H_s$ is nonempty, compactness upgrades these two estimates to uniform convergence of distance to $F\cap H_s$: otherwise a violating subsequence of ceilings would have a limit in the intersection. For a state with $F\cap H_s=\varnothing$, once the pruning threshold is small no positive-honest-probability node at that state is retained. There are finitely many states, so these conclusions hold together. Floor prices on stopped and off-path histories can lie outside this face.

**Rate for a polytope.** Suppose $H$ is a polytope and $F$ is a proper face. Choose a linear functional $a$ exposing $F$, let $\beta=a\cdot v$, and let $g>0$ be the minimum deficit $\beta-a\cdot x$ among vertices outside $F$. For $b\in H$, any convex decomposition into vertices puts at most $(\beta-a\cdot b)/g$ weight outside $F$. Moving that weight to a fixed point of $F$ gives $\operatorname{dist}(b,F)\le\operatorname{diam}(H)(\beta-a\cdot b)/g$. The conditional good mean differs from $v$ by at most $\max(1,2M)e$ by the root estimates. Thus $A_0=O(e)$, where the constant may depend on $H,F,a,M$. Choosing $\delta$ of order $\sqrt{e}$ gives distance $O(\sqrt{e})$ to $F$ at every retained node and adds $O(\sqrt{e})$ to total charge. This includes games whose only good rewards reachable from the root form a finite set.

**Extreme targets and exact ceilings.** If $v$ is an extreme point of $H$, then $F=\{v\}$ and all retained internal ceilings lie uniformly close to $v$. Exact replacement by $v$ can fail even for two players. In the [two-player quitting game with growing visit mass](why-the-mass-of-finite-bellman-balances-must-grow.md) the only reachable good rewards are $(0,0)$ and $(1,1)$, and the extreme target $v=(0,0)$ is a uniform Nash payoff. At a live mode with exact ceiling $(0,0)$, either player's unilateral quit would secure a positive expected reward whenever the rival quits with positive probability. Both players must therefore wait. Any finite tree with exact zero at every internal live node can only time out under honest play and costs at least one. The attainable increasingly thin localization is compatible with the strictly positive small ceilings needed by the honest exit attempts.

This gives a dimension restriction for a specified boundary target and an obstruction to replacing that restriction by exact projection. For targets in the relative interior of $H$ the minimal face is all of $H$. The argument supplies no general method for constructing the required trees. An independent paper reviewer checked the pruning bound, the floor at cut histories, the barycentric support proof for nonexposed faces, and the uniform conclusion for retained prices. No solver or Lean build was run.
