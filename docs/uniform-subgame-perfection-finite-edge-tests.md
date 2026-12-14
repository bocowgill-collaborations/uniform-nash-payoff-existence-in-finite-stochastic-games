# Obtaining quantitative constants for the marked edge test

Use the strict five-player benchmark, $b=1/100000$ and $M=3600$. The [marked relation](uniform-subgame-perfection-marked-relation.md) reduces a negative answer for this game to an acyclic finite graph, given quantitative recurrence and collision constants. This note gives terminating searches for those constants using exact finite real arithmetic. It does not decide whether the marked relation itself has a path.

## Rational bounds for the original calendars

Take $B=3600$, which bounds all absolute terminal and live rewards. Write $C=1-H$ for core survival. At every sufficiently accurate phase one has $C\ge c_0=\gamma^4$, where $\gamma=1/(B+30)$. To see this, suppose a core player $i$ quits with probability at least $1-\gamma$. For each core rival other than its cyclic successor, the advantage from immediately quitting instead of waiting is at most $10-30(1-\gamma)+B\gamma=-19$. Each of those rivals thus quits with probability at most $\varepsilon/10$, by the gain from forcing Wait on this date. The successor's advantage from Quit is then at least $10(1-\gamma)-6\varepsilon-B\gamma>8$ if $\varepsilon\le1/6$. The successor quits with probability at least $1-\varepsilon/8$. Since the successor of $i$ is distinct from its predecessor, the same upper comparison for $i$ now gives a Quit advantage at most $-20+(B+30)\varepsilon/8\le-19$ when $\varepsilon\le8/(B+30)$. This contradicts $p_i\ge1-\gamma$ for $\varepsilon\le1/6$.

The [positive-receipt barrier proof](uniform-subgame-perfection-positive-reset.md#a-bound-on-fifth-player-quitting) excludes an all-core quote at least $2a$ at any phase, for $0<2a\le b$, if
$$
\varepsilon\le a^2/88,
\qquad 16B\varepsilon<a^2,
\qquad \varepsilon\bigl[1+(8+24(M+1))/a\bigr]<1.
$$
Use these requirements at $a=b/4$ and $a=b/32$. If the fifth hazard is at least $\bar f=(1+b/4)/(1+b)<1$, then each effective continuation $fb+(1-f)U'_i$ is at least $b/4-\varepsilon\ge4a$ at $a=b/32$, provided $\varepsilon\le b/8$. The one-stage bound from that proof gives $H\le4\varepsilon/a$. Suppressing core quits at the stage then gives $U_i\ge4a-8B\varepsilon/a\ge2a$ if $\varepsilon\le a^2/(4B)$, a contradiction. Take $\varepsilon_*$ to be half the minimum of all the rational upper bounds on $\varepsilon$ just used, including the two bounds for $c_0$. For any physical calendar of regret at most $\varepsilon_*$, honest per-stage survival is at least $d_0=(1-\bar f)c_0>0$, and some core quote at every phase is below $b/2$.

The same lower bound on survival can be weakened uniformly after merging dates. Consider an interval with $\sum H\le b/(32B)$ and fifth survival $r_I=\prod(1-f_t)$. Suppressing the core quits inside it gives the core payoff $b+r_I(U_{i,\mathrm{end}}-b)$, which differs from the honest quote by at most $2B\sum H$. If $r_I\le b/(8B)$, all starting core quotes are at least $3b/4-b/16>b/2$, a contradiction. Thus after applying the [compression](uniform-subgame-perfection-marked-relation.md#compressing-a-marked-block-at-fixed-precision) to a physical prefix, both old and merged dates have honest one-stage survival at least
$$
d_* = \min\{d_0,c_0 b/(8B)\},
$$
provided the grouping threshold is at most $b/(32B)$ and $1-c_0$. This argument uses core-only suppression on the block. It preserves the full recorded live path when no one quits.

## Finite prefix tests

The following two tests have only rational constants and finitely many real variables at each integer parameter $n\ge2$. Set $S=n+1$, $T=8S+2$, and choose
$$
\theta_n=\min\left\{b/(32B),\ (1-c_0)/2,\ 1/(64BTn),\
 1/[32n(3601\cdot8S+2BT+1)]\right\}.
$$
Set $J_n=\lceil 2S/\theta_n\rceil+2$ and $\varepsilon_n=\min\{\varepsilon_*,1/(16n),d_0/(96\cdot3601 n)\}$. In each test allow lengths from $1$ to $J_n$. Use quit probabilities in $[0,1]$, terminal quotes $U,D\in[-B,B]^5$, and $K\in[0,1]$. At every date and at the boundary require $0\le D_i-U_i\le 1/n$. At interior dates impose
$$
\begin{aligned}
U_i(t)&=\mathbb E_p[\mathbf1_{Q\ne\varnothing}R_i(Q)+\mathbf1_{Q=\varnothing}U_i(t+1)],\\
D_i(t)&=\max_{a_i\in\{\mathrm{Wait},\mathrm{Quit}\}}\mathbb E_{a_i,p_{-i}}[\mathbf1_{Q\ne\varnothing}R_i(Q)+\mathbf1_{Q=\varnothing}D_i(t+1)],\\
K(t)&=X_t+C_tK(t+1).
\end{aligned}
$$
Here $Q$ is the full quitting coalition, $R(Q)$ is the permanent prize from the specified game, and each expectation is a sum over independent action tuples. Encode the maximum by the two inequalities and a disjunction of the two equalities. Also require $C_t\ge c_0$, $(1-f_t)C_t\ge d_*$, $\sum_t H_t\le S$, and $\prod_t C_t\le2^{-n}$. All conditions are polynomial equalities, inequalities, and finite disjunctions. No equilibrium condition is imposed beyond the stated boundary quote.

From any chosen phase of a sufficiently accurate physical calendar, take the prefix ending immediately after its accumulated core hazard first reaches $n$. A positive core hazard somewhere in the period ensures this is possible. The cumulative hazard is at most $S$ and the core-only survival is at most $e^{-n}<2^{-n}$. Compress by the grouping proof with threshold $\theta_n$, preserving the opening date whether or not it is marked, and use the physical quotes at the endpoint. The number of merged dates is at most $J_n$. The compression preserves the product of core survivals and does not increase total core hazard. For regret at most $\varepsilon_n$ the honest quote changes at retained boundaries by at most $1/(32n)$, the new regret is at most $1/(8n)$, and $K$ weakly increases by at most $1/(32n)$. The new upper gap of $D_5$ from $1-3601K$ increases by at most $1/(32n)$. The new lower gap remains nonnegative by the always-Wait recursion and the inherited endpoint comparison. These bounds follow by substituting the displayed $\theta_n$ into the compression estimates.

### A positive collision floor

In the first test add only $K(0)\le1/n$. If it is infeasible, every phase of a physical calendar of regret at most $\varepsilon_n$ has $K>1/(4n)$. Otherwise starting from a phase with $K\le1/(4n)$, the compressed physical prefix just constructed would satisfy the test.

This test is infeasible for all sufficiently large $n$. If there were feasible prefixes for arbitrarily large $n$, their core-only collision probability inside the prefix would be at most $K(0)\le1/n$. The fifth player's always-Wait payoff with the boundary $D_5$ would be at least $1-3601/n-(B+1)2^{-n}$. Its honest quote is at most $1/n$ below that. The fifth's honest payoff is at most one on any core exit, zero on a fifth-only exit, and at most $B$ on surviving to the boundary, which has probability at most $2^{-n}$. Its honest fifth-only mass is therefore at most $1-U_5(0)+(B-1)2^{-n}$ and tends to zero. Honest core collisions also have probability at most $1/n$ by coupling. Apart from the boundary survival, all remaining mass is on solo core quits.

Apply the [mass interpolation proof](uniform-subgame-perfection-triple-hazards.md#a-collision-phase-of-positive-size-is-necessary), treating the boundary mass as one final interval with the quoted payoff. That interval has length tending to zero. Every stage interval of length bounded below therefore has a single core actor in the limit, by the same exceptional-mass argument as in the [collision floor proof](uniform-subgame-perfection-triple-hazards.md#a-positive-collision-probability-from-every-phase). The atom endpoint comparisons and the short-interval comparisons use only the one-date deviations tested by $D$. The deviation that suppresses a selected set of quit probabilities and then resumes also has gain at most $1/n$, since its finite boundary payoff $U$ is bounded by the ending $D$. Thus the interpolation gives the same forbidden singleton path. This contradiction proves eventual infeasibility. Trying successive $n$ with an exact decision procedure for real closed fields therefore terminates with rational $c=1/(4n)$ and regret threshold $\varepsilon_c=\varepsilon_n$ for the collision floor.

### Cumulative hazard to another marked triple

In the second test, use the certified $c$ and require at every date and at the endpoint
$$
c\le K\le\kappa+1/n,\qquad
0\le D_5-(1-3601K)\le1/n,\qquad
U_i\ge-1-1/n\ (i\le4),\qquad \sum_{i\le4}U_i\ge-1/n.
$$
At each interior date also require the third core hazard to be at most $1/n$, encoded by requiring at least two of the four core hazards to be at most $1/n$. If this test is infeasible, then all calendars with regret at most $\min(\varepsilon_c,\varepsilon_n)$ reach a phase with third hazard at least $\delta=1/(4n)$ within cumulative core hazard $A=n$ from every phase. Indeed if such a mark is missing, there is no original phase in the prefix with third hazard at least $1/(4n)$. Preserved dates satisfy the upper test, and the merged dates have each core hazard at most $\theta_n<1/n$. The other constraints are preserved by the compression bounds, including $K\ge c$ by monotonicity. The physical core quotes before compression are at least $-1-\varepsilon_n$ and have nonnegative aggregate.

To prove eventual infeasibility, suppose there are such prefixes for arbitrarily large $n$. Their accumulated $H$ tends to infinity, since $-\log C_t\le H_t/c_0$ and $\prod C_t\le2^{-n}$. Use $K(0)\ge c$ to get a phase with second core hazard at least $c/12$ before spending cumulative hazard $\log(2/c)+1$, as in the [marked recurrence proof](uniform-subgame-perfection-triple-hazards.md#reaching-a-triple-from-every-phase). Shift to it. Because the remaining cumulative hazard tends to infinity, the remaining number of dates does also. A diagonal limit gives bounded exact local quotes with at most two core actors and an initial pair. The core quotes have nonnegative aggregate and the fifth hazard is bounded below one by the one-stage survival condition. If the fifth always waits in this limit, the initial pair gives the opposite-pair or adjacent-lock contradiction.

Otherwise the original prefixes have a fifth hazard bounded below along a subsequence at some fixed date after the shift. The one-stage Wait comparison there makes $U_5(t+1)$, hence $D_5(t+1)$, at most $o(1)$. The constraint $D_5\ge1-3601K$ gives $K(t+1)\ge3\kappa/4$ for large $n$. From that date a prefix of cumulative hazard at most $\log(4/\kappa)+1$ gives a phase with $X/H\ge\kappa/2$, by iterating $K_t=X_t+C_tK_{t+1}$ and bounding the terminal $K$ by one. Shift again to this phase. The new exact limit begins with a pair, since $X/H\ge\kappa/2$ keeps two hazards positive and the third vanishes. For an adjacent pair its successor quote is at least $9\kappa/2>b$, and an opposite pair again has two negative quotes. The [forward exclusions for pairs and singletons](uniform-subgame-perfection-negative-pairs.md) give the contradiction with arbitrary fifth hazards. Hence the second search also terminates. Its first infeasibility certificate supplies rational $A,\delta$ and a common regret threshold as claimed.

With these constants, enumerate rational precisions and covers for the [compressed graph test](uniform-subgame-perfection-marked-relation.md#compressing-a-marked-block-at-fixed-precision). If the benchmark is negative, exact edge feasibility comparisons eventually certify acyclicity. The searches here specify finite encodings and establish termination of the two preliminary searches. No feasibility or acyclicity result for a particular graph is used.
