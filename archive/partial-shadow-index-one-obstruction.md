# An index-one obstruction to partial artificial stopping

The [partial-shadow argument](partial-shadow-common-hazard-audit.md) converts a positive-hazard stationary ratio root into an implementable local block. The following example rules out forcing such a root by tuning how often a physical multiple-quitter failure is replaced by artificial stopping. At zero perturbation the [three-player quitting results](luce-coalition-reduction.md) give a uniform Nash payoff. The obstruction concerns stationary ratio roots of the proposed construction.

Index three players cyclically. There are two actions per player, continue and quit. Let $A_{ii}=0,\ A_{i,i+1}=10,\ A_{i,i-1}=-1$. At every nonempty quitter set $J$, the true conditional absorption receipt is $2+\sum_{j\in J}A_{ij}/|J|$ for player $i$, so every coordinate is positive. The sole physically safe pure tuple is unanimous continuation, with live flow zero. Physical absorption probability is one for a singleton and $1-\delta$ whenever at least two players quit, $0\le\delta<1$. Use the strictly high price $w=(5,5,5)$, the mean of the three singleton reward vectors. Rivals waiting forever cap each player's minmax by the solo receipt 2.

For each multiple-quitter $J$ let $\theta_J\in[0,1]$ be the fraction of physical failure probability converted to a shadow stopping event paying $w$. Thus its shadow absorption probability is $1-\delta+\theta_J\delta$, and its unconditional reward vector is $(1-\delta)r(J)+\theta_J\delta w$. Singletons and unanimous continuation are unchanged.

**Proposition.** There exists $\delta_0>0$ such that for every $0\le\delta<\delta_0$ and every vector of fractions $\theta$, the shadow has no stationary ratio-map root of positive shadow absorption. Its single safe component has local index one.

**Proof.** First take $\delta=0$. At a proposed positive root pick $s$ with largest quit probability $p_s>0$. A stationary player facing positive rival absorption probability $h$ compares waiting forever and immediately quitting. Their terminal payoff difference is $\sum_{j\ne i} A_{ij}v_j$, with
$$
 v_j=\mathbb E[\mathbf1_{j\in J} f(|J|)],\qquad
 f(k)=\frac1{hk}-\frac1{k+1}>0
$$
for the set $J$ of current rival quitters, using zero contribution on the empty event. The common translation by 2 cancels because both tested plans absorb almost surely. Comparing two rivals conditional on all other actions shows that $v_j-v_l=(p_j-p_l)\mathbb E[f(1+|J\setminus\{j,l\}|)]$ for $j\ne l$. In the row of $s-1$ the favorable component $10v_s$ strictly exceeds the adverse term $v_{s+1}$, hence any equilibrium sets $p_{s-1}=0$. Player $s+1$ then faces only the unfavorable $s$ and strictly prefers to quit immediately, hence $p_{s+1}=1$. Now $s$ likewise faces only a favorable rival, contradicting $p_s>0$. In these comparisons against stationary opponents, the honest payoff is a mixture of immediate quitting and perpetual waiting receipts, with strictly positive weight for an action taken with positive probability. A positive-hazard ratio root satisfies the associated stationary optimality inequalities, since the stage Bellman inequality iterates for every deviation and a nonterminating path earns zero. Hence no such root exists.

There is also no vector $v\ge0,\ \sum v_i=1,\ Av\ge0,\ v_i(Av)_i=0$. Indeed take $s$ maximizing $v_s>0$. Then $(Av)_{s-1}=10v_s-v_{s+1}>0$, hence $v_{s-1}=0$; now $(Av)_{s+1}=-v_s<0$.

Suppose contrary to uniformity that $\delta_k\to0$ and some choices $\theta_k$ give positive ratio roots $p^k$. Take a convergent subsequence of the $p^k$. If the limit is nonzero the hazards, unconditional rewards and ratio score differences converge to those at the unperturbed table. The limit is a positive root, already excluded. If $p^k\to0$, put $L_k=\sum_i p_i^k>0$. For player $i$ the unnormalized wait-minus-quit score at $p=p^k$ is
$$
 D_i=\widehat h(p)[\widehat B_i(C,p_{-i})-\widehat B_i(Q,p_{-i})]
       -\widehat B_i(p)[\widehat h(C,p_{-i})-\widehat h(Q,p_{-i})]
     =(Ap)_i+O(L_k^2).
$$
Here $\widehat h(p)=L_k+O(L_k^2)$, $\widehat B_i(p)=2L_k+(Ap)_i+O(L_k^2)$. Forcing a quit yields hazard $1+O(L_k)$ and reward $2+O(L_k)$; forcing a wait gives both quantities $O(L_k)$. All constants are uniform over $\theta,\delta$ since the tables are bounded and the singleton rows stay fixed. At each small root all players support waiting, so $D_i\ge0$, with equality whenever $p_i>0$. Normalize by $L_k$, pass to a subsequence, and obtain the forbidden homogeneous vector. This completes the exclusion. The global index is one on the compact convex strategy product and the safe profile is the only fixed point, so its local index is one. $\square$

The perturbation argument even allows bounded, cell-dependent receipts on artificial stops, provided the bound is fixed before $\delta\to0$. It concerns existence of a root in that more permissive mathematical family. Physical simulation of a fraction strictly between zero and one would itself require a supported randomization mechanism. The all-or-nothing stopping rule on an observed multiple departure is directly implementable. For every $0<\delta<\delta_0$ the affected cells have genuine physical failure probability, so the failure of this stationary-index repair persists where varying the stopping fractions changes the table. An independent reader checked the continuous residual, its uniform first-order expansion and both compactness cases. No numerical search or Lean computation was used.
