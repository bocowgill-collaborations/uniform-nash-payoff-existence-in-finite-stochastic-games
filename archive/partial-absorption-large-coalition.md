# A stationary branch in an absorbing game with several exit actions

Consider a finite stochastic game with one live state. Fix a pure joint action $b$ from which the state stays live with probability one. Every unilateral change from $b_i$ at $b_{-i}$ has a strictly positive probability of absorption. For each player suppose one change $q_i$ has strictly higher conditional absorbing reward to that player than every other such change. By an additive normalization set this best own solo reward to zero. Write $a_j>0$ for the actual absorption probability of the solo change $q_j$.

For each set $T$ of changed players, let $a(T)$ be the actual probability of absorption at the tuple consisting of $q_j$ for $j\in T$ and $b_j$ otherwise. Let $U_i(T)$ denote the conditional mean absorbing reward of player $i$ at this tuple when $a(T)>0$. Use zero for the product $a(T)U_i(T)$ when $a(T)=0$. Write $A_{ij}=a_j U_i(\{j\})$, so $A_{ii}=0$. No condition is imposed on the live-stage reward.

Consider tables where a *single* conditional absorbing reward diverges, all remaining conditional rewards of all pure joint actions staying bounded. A fixed set $S$ of size $k\ge2$ has $a(S)>0$. A participant $i\in S$ receives $U_i(S)=L$, or an outsider $i\notin S$ receives $U_i(S)=-L$. All transition probabilities, solo conditional rewards and actions stay fixed as $L\to\infty$. It suffices that these requirements hold for actual conditional rewards, even when different moves can enter the same absorbing state.

**Theorem.** Suppose there is $y\ge0$ with $Ay\ge e_i$ and $y_j((Ay)_j-(e_i)_j)=0$ for every $j$. Write $I=\{j:y_j>0\}$. Require $A_{II}$ invertible, strict slack on the unused coordinates, $|I|\ge2$, and $S\setminus\{i\}\subset I$. Then for all sufficiently large $L$ the physical game admits a stationary uniform Nash payoff. Its positive exit probabilities have support $I$ and, with $\delta=L^{-1/(k-1)}$, satisfy $p/\delta\to b_*(y)^{-1/(k-1)} y$, where

$$
b_*(z)=\begin{cases}
a(S)\displaystyle\prod_{j\in S}z_j,&i\notin S,\\[5pt]
\dfrac{a(S)}{a_i}\big(\displaystyle\sum_{j\ne i}a_j z_j\big)
\displaystyle\prod_{j\in S\setminus\{i\}}z_j,&i\in S .
\end{cases}
$$

Here $i\in I$ in both cases: otherwise $A_{II}y_I=0$, contrary to its invertibility and $y_I>0$. Thus $b_*(y)>0$ by the assumptions. The conditions are finite tests on the primitive game and one support.

## True one-stage equations

Prescribe $q_j$ with probability $p_j$ and $b_j$ otherwise. Given a pure move of $j$, the rivals use their product without alteration. Let $C_j$ and $h^0_j$ be the unconditional absorbing reward contribution and the absorption probability when $j$ uses its base move. When it uses $q_j$, let $D^1_j$ and $h^1_j$ be the corresponding quantities. In particular $h^1_j\to a_j>0$ as $p\to0$. The relevant physical residual is

$$
F_j=C_j-h^0_j D^1_j/h^1_j.
$$

For $p=\delta z$ on every fixed compact set near a nonnegative $z$ the functions satisfy

$$
\delta^{-1} F(\delta z)\ \longrightarrow\ Az-e_i b_*(z)
$$

uniformly with their first derivatives in $z$. For the bounded coefficients the singleton term of $C_j$ is $(Ap)_j$ and the remaining error is $O(\|p\|^2)$. The bounded-coefficient part of $D^1_j$ vanishes at zero by the own solo normalization, and $h^0_j=\sum_{l\ne j}a_l p_l+O(\|p\|^2)$. For the exceptional outsider, $C_i$ contains precisely $-L a(S)$ times the rival probability of $S$. For the exceptional participant, $D^1_i$ contains $L a(S)$ times the rival probability of $S\setminus\{i\}$. Substitution of $p=\delta z$ and $L\delta^{k-1}=1$ gives the displayed polynomial. The same estimates on first derivatives follow by expanding the finite product probabilities and using the positive lower bounds on each $h^1_j$. Uniformly bounded but nonconvergent remaining coefficients affect only terms tending to zero.

Put $z_*=b_*(y)^{-1/(k-1)}y$. Its active coordinates solve $A_{II}z_I=e_i b_*(z)$ with the inactive coordinates held at zero, where $e_i$ is restricted to $I$. Its unused coordinates have strictly positive residual. The restricted derivative has determinant $(1-k)\det A_{II}$. Indeed $A_{II}^{-1}e_i=y_I$, and homogeneity of $b_*$ gives $\nabla b_*(z_*)\cdot y=k$. The rank-one determinant formula applies. The nonzero local degree on the active coordinates therefore persists under the displayed convergence in a small ball about $z_{*,I}$. Taking the ball small enough for all active coordinates to stay positive and for all inactive comparisons to remain strict gives an exact physical complementarity root there. The only zero of the limiting active system in that closed ball is $z_{*,I}$ by the inverse function theorem, so the resulting roots converge to that point as claimed.

## Other actions and horizon uniformity

Each player faces a uniformly positive absorption probability per stage under every own action in this *fixed* large-$L$ game. Its base move can meet a sole active rival $j$ (there is one because $|I|\ge2$) while everyone else plays base, and $a_j>0$. An alternative own action has positive solo hazard when all rivals play base. The lower bound is allowed to shrink as $L$ increases.

At the constructed root the true stationary payoff of player $j$ is $V_j=C_j/h^0_j$, since an active player satisfies $C_j/h^0_j=D^1_j/h^1_j$ and an inactive player always uses its base. In particular $V_j\ge D^1_j/h^1_j\ge-o(1)$. The second inequality uses bounded coefficients, the normalized best solo of zero, and the positive sign of the possible exceptional term when a chosen quitter earns it. For any *other* own pure action $d$ distinct from $b_j,q_j$, the conditional absorbing reward against the prescribed rivals converges to its strictly lower solo conditional reward. This follows from the positive solo hazard of $d$, the bounded conditional rewards on these altered pure tuples and $p\to0$. Thus its conditional reward is strictly below $V_j$ for large $L$. With absorption probability $h$ and unconditional contribution $D$, the one-stage deviation comparison with continuation $V_j$ is exactly $D+(1-h)V_j\le V_j$.

Iterating the finite collection of one-stage inequalities gives terminal optimality against each unilateral behavioral deviation. The strictly positive lower bound on each deviator's rival-or-physical absorption hazard gives a geometric tail under every such deviation. The difference between the terminal payoff and each expected $N$-stage average is accordingly $O_L(1/N)$ uniformly in all deviations; delaying the absorbing payment by one date adds at most another bounded date. Every absorbing initial state pays its fixed value. This establishes the original uniformity over all sufficiently large horizons for the physical game in the theorem.

The selected regular complementarity solution need not exist for a specified action-dependent high reward. A second live base move with zero unilateral absorption can also matter: its induced reward against rival exits can exceed $V_j$ even though it has no solo conditional reward to compare. These cases remain outside this result. The binary-game [large-receipt sphere argument](mandatory-coalition-receipt.md) supplies a different existence test when no regular branch has been selected. An independent reader reconstructed the scaled coefficient, the comparisons for every unselected action, and the horizon estimate. This proof uses no solver or formal verification.
