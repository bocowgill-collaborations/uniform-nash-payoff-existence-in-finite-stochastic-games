# Uniform equilibria for two alternating protected cycles

**Theorem.** Two teams have sizes $m_A,m_B\ge2$, possibly different. Each team forms a directed cycle, and $p(i)$ denotes player $i$'s predecessor. There are two live states. Each protects one entire team. Unanimous continuation yields zero flow and switches states. A sole quitter earns 1. A protected quitter earns 1 against every set of rival quitters. A player continuing against a nonempty quitting set earns $K_i$ when her predecessor quits and zero otherwise. An unprotected quitter against a nonempty set of rival quitters earns one less than she would earn by continuing against those rivals. Perpetual continuation pays zero.

For every vector of real rewards $K_i$ this game has an ordinary uniform equilibrium payoff from both live states. When all $K_i>1$, the construction gives either a two-state stationary exact terminal equilibrium, an exact periodic terminal equilibrium with a period $2\operatorname{lcm}(m_A,m_B)$, or a stationary family whose terminal payoffs tend to $\mathbf1$ and whose regrets tend to zero. For each $\varepsilon>0$, one strategy profile gives honest expected $N$-stage average payoffs within $\varepsilon$ of the stated target and gives every unilateral behavioral deviation gain at most $\varepsilon$, simultaneously at every sufficiently large $N$. The [six-player example](checkpoint-guards.md) gives an explicit instance of the periodic construction.

## A protected player with $K_i\le1$

Suppose a team contains at least one such player. In its protected state, put all players of that team with $K_i\le1$ into a set $S$. For each consecutive run of players with $K_i>1$ after a member with $K_i\le1$, put a player in $S$ exactly when her predecessor lies outside $S$. This defines $S$ around the entire cycle. Precisely $S$ quits with certainty.

A player with $K_i\le1$ receives 1, an upper bound on all her payoffs including perpetual continuation. A player with $K_i>1$ who joins $S$ has a continuing predecessor. If she withdraws, at least one other player quits because $S$ already contains a player with $K_i\le1$. Withdrawal would pay zero. A protected player outside $S$ receives $K_i>1$ from her quitting predecessor. Every unprotected player receives zero by continuing and $-1$ by joining the other team's quitters.

Write $v$ for this state's absorbing payoff. In the other state select a mixed Nash equilibrium of the finite one-stage game paying $v$ on unanimous continuation. These two prescriptions constitute an exact subgame-perfect equilibrium. In the first state, if $|S|\ge2$, every unilateral action still results in absorption. If $S=\{i\}$, player $i$ has $K_i\le1$ and can never gain more than the 1 she earns by immediate quitting. Every other player still faces certain absorption there. Thus continuation from the first state can never improve on $v$ for a deviator. The one-stage Nash property then gives the asserted incentive bound in the other state.

Honest play absorbs within two stages. With zero live flow the finite-$N$ honest payoffs approach the terminal payoffs uniformly over the two starting states. Against a deviation in the first state, the same terminal upper bound on average reward is exact for every $N$. This uses the bound 1 for the unique possible player able to prevent absorption. From the other state, on unanimous first-stage continuation the upper bound from the next state is multiplied by $(N-1)/N$. Changing the finite stage game's continuation by this factor changes every expected payoff by $O(1/N)$. Thus the constructed equilibrium supplies uniform payoffs.

## The derivative test when all $K_i>1$

All sums and products below span both teams unless a team is specified. Let $d$ be the unique solution of
$$
 d_i+K_i d_{p(i)}=1 \qquad\text{for every }i,\qquad D=\sum_i d_i.
 \tag{1}
$$
Indeed, the map taking the coordinate at $p(i)$ to $(1-d_i)/K_i$ maps the unit cube into itself with sup-norm Lipschitz constant at most $1/\min_iK_i<1$. At its fixed point each coordinate is at most $1/\min_iK_i<1$, hence strictly positive.

For $0<H\le1$, solve
$$
 \rho_{p(i)}=1-\frac1{K_i}+\frac{H}{K_i\rho_i},\qquad H\le\rho_i\le1.
 \tag{2}
$$
The right side maps $[H,1]^{m_A+m_B}$ into itself. In logarithmic coordinates its absolute derivative with respect to $\log\rho_i$ is
$$
 \frac{H/\rho_i}{K_i-1+H/\rho_i}\le\frac1{K_i}
$$
throughout the box. Thus (2) has a unique solution. The solutions are continuous for $H>0$: at any converging sequence of positive parameters, every subsequential limit solves the equation in the limiting compact box and uniqueness identifies it. Also $\rho_i(H)$ is bounded away from zero as $H\downarrow0$, directly by (2). At $H=1$ all coordinates equal one. The Jacobian of the fixed-point map with respect to $\rho$ there has norm at most $1/\min_iK_i<1$, so the implicit function theorem gives a differentiable extension about $H=1$. Its derivative $\rho'_i(1)=d_i$ satisfies (1).

Consequently $G(H)=\prod_i\rho_i(H)-H$ has $G(1)=0$, $G'(1)=D-1$, and $\liminf_{H\downarrow0}G(H)>0$.

## $D>1$: both teams mix during their protected turns

Here $G(H)<0$ just below one. Choose an interior zero. Equation (2) and $H<1$ imply $\rho_i>H$ for all $i$ and then $\rho_i<1$ for all $i$. Whenever protected, player $i$ waits with probability $\rho_i$. All unprotected players wait. Write $b_i=\prod_{j\text{ on the other team}}\rho_j$.

The values for $i$ are 1 at her protected state and $b_i$ at the other state. At her protected state quitting pays 1, and continuing against this prescription pays
$$
 K_i(1-\rho_{p(i)})+\left(\prod_{j\ne i,\;j\text{ on }i\text{'s team}}\rho_j\right)b_i
 =K_i(1-\rho_{p(i)})+H/\rho_i=1 .
$$
At her unprotected state, continuing gives $b_i$. Quitting pays $2b_i-1\le b_i$, since every possible rival quitter is from the other team. These bounded values satisfy the honest Bellman equations and both unilateral action inequalities. At every stage at least one rival mixes with positive quit probability, even when the given player deviates. Survival has a geometric tail uniformly over her strategies. Iterating the inequalities proves exact terminal subgame perfection, and the same tail proves uniformity for sufficiently large finite horizons.

## $D=1$: diffuse stationary play

For $0<\eta<1$, set $\rho_i=1-\eta d_i$. Player $i$ uses this waiting probability whenever protected and waits surely otherwise. Let $H=\prod_i\rho_i$, and define $b_i$ by the other-team product as above. Assign test continuation values $v_i=1$ in her protected state and $v_i=b_i$ in her unprotected state. At the unprotected state these values solve both inequalities exactly as in the preceding case. At the protected state quitting gives 1. Evaluated against the test continuation, waiting gives
$$
 K_i\eta d_{p(i)}+\frac{H}{\rho_i}
 =1+\eta[K_i d_{p(i)}-(D-d_i)]+O(\eta^2)
 =1+O(\eta^2).
$$
The remainder is uniform in $i$ and state because this expansion uses finitely many fixed polynomials. The honest Bellman identity has error at most $C\eta^2$; the payoff of either action followed by the test continuation exceeds the current test value by at most $C\eta^2$.

Let $d_*=\min_i d_i>0$. Every date has a protected rival of a potential deviator, since each team has at least two members. Thus the probability of remaining live $n$ stages under any unilateral deviation is at most $(1-\eta d_*)^n$. Iterating the Bellman inequality, the total expected upper error is at most $C\eta^2/(\eta d_*)$. The two-sided honest estimate gives the same bound on the absolute discrepancy between honest and test payoffs. Honest terminal payoffs converge to $\mathbf1$ in both states and root regret is $O(\eta)$, even when measured from either state.

For fixed $\eta$, the expected absorption time under any unilateral deviation is at most $1/(\eta d_*)$. Taking $\eta$ small and then the evaluation horizon large proves that $\mathbf1$ is a uniform equilibrium payoff.

## $D<1$: a periodic calendar with one potential quitter per date

Use $L=2\operatorname{lcm}(m_A,m_B)$ slots $0,\dots,L-1$, designating $a_{k\bmod m_A}$ at slot $2k$ and $b_{k\bmod m_B}$ at slot $2k+1$. Label each team's cycle in predecessor order. For slot $t$ designating $i$, let $g_i$ be twice her team's size. Her next slot is $t'=t+g_i\bmod L$, allowing $t'=t$ after a full turn. Let $J_t$ be the $g_i-1$ slots strictly between these consecutive designations in forward cyclic order. Exactly one is occupied by her predecessor, at $s=t+g_i-2\bmod L$. The map from $t$ to $s$ permutes the slots: within each team parity it is a fixed cyclic translation. We seek a calendar in which only the designated player randomizes. Let $H\in(0,1)$ denote survival through a full period and $q_j$ the unconditional probability of first quitting in slot $j$ of the first period, starting at slot zero. A common normalization will give $\sum_jq_j=1-H$.

Viewed immediately after slot $t$, the first-quitting mass at each $j\in J_t$ is proportional to $q_j H^{\mathbf1_{j\le t}}$. Assign continuation value 1 if this interval is survived to $t'$. To make the value immediately after $t$ also equal to one, compare each intervening quit with that assigned continuation. The predecessor's quit pays $K_i$, and all other intervening slots pay zero. This gives
$$
 (K_i-1)q_s H^{\mathbf1_{s\le t}}
 =\sum_{j\in J_t\setminus\{s\}} q_j H^{\mathbf1_{j\le t}},\qquad s=t+g_i-2\bmod L .
 \tag{3}
$$
Define a nonnegative matrix $A(H)$ on slots. Its entry in row $s$, column $j$ is $H^{\mathbf1_{j\le t}-\mathbf1_{s\le t}}/(K_i-1)$ for $j\in J_t\setminus\{s\}$, and zero otherwise. The row contains a positive entry in column $s+1\bmod L$, the last slot before $t'$. Thus $A(H)$ is irreducible.

At $H=1$ let $\lambda$ and $u>0$ be its Perron eigenvalue and eigenvector. Aggregate slot masses by player, setting $S_i=\sum_{t\text{ designating }i}u_t$ and $S=\sum_iS_i$. Sum the eigenvector equations over all intervals between consecutive designations of a fixed player $i$. Those intervals partition all slots other than $i$'s own, and their predecessor slots cover every designation of $p(i)$ exactly once. Hence
$$
 \lambda(K_i-1)S_{p(i)}=S-S_i-S_{p(i)}.
$$
Define the smaller nonnegative matrix $B$ on players by $(Bx)_{p(i)}=\sum_{j\ne i,p(i)}x_j/(K_i-1)$. The aggregated positive vector satisfies $B(S_i)_i=\lambda(S_i)_i$. But $(Bd)_{p(i)}=d_{p(i)}+(D-1)/(K_i-1)<d_{p(i)}$, by (1). The positive-vector comparison bound gives $\lambda\le\rho(B)<1$, establishing $\rho(A(1))<1$ even for unequal cycle sizes.

As $H\downarrow0$, conjugate $A(H)$ using $q_j=H^{j/L}z_j$. In row $s$, the exponent of $H$ in each nonzero entry becomes $(\operatorname{dist}(t,j)-\operatorname{dist}(t,s))/L$, where $\operatorname{dist}$ is forward cyclic distance. At $j=t+1\bmod L$ this exponent is $(3-g_i)/L<0$, since $g_i\ge4$ and $\operatorname{dist}(t,s)=g_i-2$. Every row sum of the conjugated matrix tends to infinity. Comparison with the all-ones vector sends its spectral radius, which equals that of $A(H)$, to infinity. Continuity gives some $H\in(0,1)$ with spectral radius one. Perron–Frobenius supplies $q>0$ satisfying (3). Normalize it to sum to $1-H$.

Put $s_j=1-\sum_{k<j}q_k$ and let slot $j$'s designated player wait with probability $r_j=(s_j-q_j)/s_j$. These probabilities are strictly between zero and one. They realize the $q_j$ and have $\prod_j r_j=H$. Starting in the second live state amounts to starting at an odd slot. With the same calendar thereafter the following checks apply to every phase.

For each player assign value 1 to every own slot $t'$ and compute backwards in each preceding interval $J_t$ with that endpoint value. Equation (3) gives $V(t+1)=1$ in each interval. At its preceding own slot $t$ the recursion returns $V(t)=(1-r_t)+r_tV(t+1)=1$, agreeing with the assigned endpoint of the previous interval. The assembled bounded values solve the honest Bellman equations, whose solution is unique by $H<1$. At slots $t+1,\ldots,t+g_i-3$, read in cyclic order, the designated player is neither herself nor her predecessor. Thus $V(j)=r_jV(j+1)$. Starting with $V(t+1)=1$ gives $V(j)\ge1$ through the predecessor's slot $s=t+g_i-2\bmod L$. At the sole remaining slot in this interval, $j=t'-1\bmod L$, $V(j)=r_jV(t')=r_j$, and she is unprotected there.

At her own slots immediate quitting and continuing both give 1. At other protected slots, continuing is prescribed and gives at least 1, which is her quitting payoff. At every unprotected slot $j$, her quitting payoff is $2r_j-1$, since the only potential quitter belongs to the other team. Her continuation value is at least 1 except just before an own slot, where it equals $r_j>2r_j-1$. This verifies all unilateral action inequalities.

Under any unilateral deviation by $i$, survival through a complete period has probability at most the product of $r_j$ over all slots designating players other than $i$, which is strictly less than one. Iterating the inequalities and letting the residual survival probability vanish proves exact terminal subgame perfection. For either exact construction with $K_i>1$, the geometric bound is uniform over phases and deviations. If $\tau$ is the absorbing stage and terminal payoffs have absolute value at most $M$, the difference between expected terminal and $N$-stage Cesàro rewards is at most $M\mathbb E[\tau]/N$ under zero live flow. Applying this estimate to both honest play and every unilateral deviation at every $N\ge N_0$ proves the target criterion. The same calculation for the diffuse family at each fixed $\eta$ yields its asserted uniformity.
