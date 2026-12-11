# A matching test for pure equilibrium plans

Fix a finite publicly observed stochastic game with independent behavioral randomization. Write $m_i(s)$ for the uniform upper minmax of player $i$ and $P_{s,a}$ for the distribution of the next state. At each state form the finite normal-form game with payoff $P_{s,a}m_i$ to player $i$. Its best-response set against the pure rivals $a_{-i}$ is $B_{i,a_{-i}}$. Its set of pure Nash profiles is $E$. All the objects in the next paragraph refer to this one state.

For each pair $F=(i,a_{-i})$ form a vertex of capacity $|B_F|-1$. Join a profile $a\in E$ to its vertex $(i,a_{-i})$ for each $i$. Consider whether every member of $E$ can be assigned to a neighboring vertex without exceeding any capacity.

**Theorem.** If this assignment is impossible at every state, the game admits a uniform Nash payoff in the sense of FC #7957. Its honest play follows one pure stationary joint policy for every tolerance. Its off-path punishments can depend on the tolerance and history. States with a single possible tuple, including terminal states modeled with singleton actions, meet the test.

**Matching and tie breaking.** An assignment exists exactly when it is possible to select one $b_F\in B_F$ at each vertex so that no action tuple satisfies $a_i=b_{i,a_{-i}}$ for every $i$. In one direction, charge each original pure equilibrium destroyed by the selections to one disagreeing vertex. Different profiles charged to the same vertex have distinct own actions, all different from its selected action. In the other direction, an assigned vertex can retain a best action different from all the actions charged to it. Every original pure equilibrium is then destroyed. No new fixed tuple can arise outside $E$. Thus the theorem's condition amounts to finding at each state a subset $T\subseteq E$ with

$$
 |T|>\sum_{F\text{ adjacent to }T}(|B_F|-1).
$$

This is the capacitated Hall criterion, obtained by making one copy of each vertex per unit of capacity. An ordinary maximum-flow computation decides it given the physical best-response sets. Empty $E$ allows an empty assignment, so the sufficient condition fails there.

**Discounted proof.** Write $m_i^\lambda$ for the discounted upper minmax with current-stage weight $\lambda$. The discounted Bellman equation minimizes over independent rival mixtures and maximizes over own actions. Neyman's finite-game uniform-minmax theorem gives $m_i^\lambda\to m_i$ and a fixed profile of opponents capping future average payoffs at $m_i(z)+\eta$ from each $z$, for every sufficiently long future horizon and every behavioral policy of $i$. The opponents may condition their choice of punishment on the publicly observed initial state of the punishment. [Neyman, Section 1.1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

Let $B_i^\lambda(s,a)=\lambda g_i(s,a)+(1-\lambda)P_{s,a}m_i^\lambda$. With finitely many states and actions these scores converge uniformly to $P_{s,a}m_i$. For all sufficiently small $\lambda$, every pure best response to pure rivals in the discounted score game belongs to the corresponding physical best-response set. Select one discounted best response for every vertex. The lack of a matching makes some tuple a fixed point of these selections, hence a pure Nash equilibrium of the discounted score game. Choose such a tuple at every state. There are finitely many resulting stationary policies, so one, $\pi$, occurs on a common sequence $\lambda_n\downarrow0$.

At every selected discount, against the particular rivals $\pi_{-i}(s)$ the best-response score is at least the minimum over all rival products. Consequently

$$
 \lambda g_i^\pi+(1-\lambda)P^\pi m_i^\lambda\ \ge\ m_i^\lambda .
$$

Iterating the fixed-policy discounted Bellman operator gives $v_i^{\pi,\lambda}\ge m_i^\lambda$. A finite Markov chain's expected Cesàro and Abel means converge to the same $u_i$, with $P^\pi u_i=u_i$. Taking the chosen subsequence gives $u_i\ge m_i$. For each alternative action $d$ the discounted best-response comparison also yields in the limit

$$
 P_{s,d,\pi_{-i}(s)}m_i\le P_s^\pi m_i\le P_s^\pi u_i=u_i(s).
$$

**Uniform deviation bound.** Follow $\pi$ until the first observed mismatch. After that action and the actual successor $z$, start the identified actor's $\eta$-punishment. Settle multiple mismatches arbitrarily. Only one player can cause a mismatch under a unilateral deviation. Let $M$ bound absolute stage payoffs. For all remaining lengths $k$ and all $z$, a deviator's expected total reward during punishment is at most $k(m_i(z)+\eta)+C_\eta$ for a constant $C_\eta$, by the uniform punishment and the trivial bound on the finitely many short lengths. Similarly, the honest expected total of $n$ stages from $s$ is at least $n(u_i(s)-\eta)-C'_\eta$ uniformly in $n,s,i$, by convergence for the fixed finite chain.

Couple honest and deviating plays identically up to the first mismatching action. At its date let $s$ be the current state and $n$ the number of stages remaining including this date. Conditional on the realized mismatch action $d$, fresh honest randomness after this history has its ordinary continuation law. The deviating continuation, including the current stage, earns at most $M+(n-1)(u_i(s)+\eta)+C_\eta$ by the preceding successor comparison. The honest continuation earns at least $n(u_i(s)-\eta)-C'_\eta$. Their difference is at most $2M+2n\eta+C_\eta+C'_\eta$. On paths without a mismatch during the horizon, rewards agree. Divide by $N$ to bound the gain of every deviation by $2\eta+(2M+C_\eta+C'_\eta)/N$. The honest means converge to the fixed vector $u$ simultaneously across the finitely many starting states. Choosing $\eta$ and then one threshold gives both inequalities of #7957.

**A local table without a strict pure equilibrium.** Consider the following successor scores. They can be realized by moving to an absorbing state paying the displayed pair.

| Row action | $x$ | $y$ |
| --- | --- | --- |
| $a$ | $(2,0)$ | $(-1,-1)$ |
| $b$ | $(2,1)$ | $(1,1)$ |
| $c$ | $(0,0)$ | $(1,2)$ |

The four equilibria are $(a,x),(b,x),(b,y),(c,y)$. Each has at least one indifferent best responder. The row player's two vertices have capacities $1,1$ and the column player's three have capacities $0,1,0$. Their combined capacity is three. All four equilibria cannot be destroyed, even though neither player has a strictly dominant action. This calculation illustrates the local test. The resulting one-step absorbing game also has a direct equilibrium proof.

**Scope.** The test provides an explicit finite sufficient condition for the earlier [discounted security-menu theorem](security-ties-and-transitions.md). A pure equilibrium of the limiting score game by itself does not suffice for this argument. A covering matching exhibits tie selections with no common fixed tuple. It does not show that the game's actual discounted scores make those selections, or that its uniform equilibrium payoff fails to exist. The theorem and example are paper proofs.
