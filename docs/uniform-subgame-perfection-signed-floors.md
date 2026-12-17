# Signed prizes, live rewards and lower bounds on continuation values

Consider the [finite public model](target-and-sources.md). At a live state $s\in S$ the current tuple $a$ earns an arbitrary vector $g_s(a)$, including on the date of exit. The successor law is $P_s(a,t)$. At a permanent state $t$ the prize $R(t)$ is paid forever. The prizes may be signed. A **protected set** is a nonempty set of live states with a pure tuple at each of its states keeping every unilateral change, including compliance, inside the set almost surely.

We first assume there is no protected set. [Section 6](#6-solving-a-protected-set-first) allows one to solve the largest such set separately, including with heterogeneous strategic rewards. An empty live set is immediate. With a nonempty live set and no protected set, there are permanent states. A player with a choice has at least two actions in some live state. The tests cover all of that player's live states, including those with just one action.

## 1. A Bellman test on the original game

For a scalar vector $l$ on live states put
$$
 T_i^l(s,b,y)=\sum_{t\in S}P_s(b,y,t)l(t)
           +\sum_{t\notin S}P_s(b,y,t)R_i(t),
$$
where $b$ is a pure action of $i$, $y$ is an independent product of rival mixtures, and rows are evaluated by expectation. Define $l_i^0(s)=\min_{t\notin S}R_i(t)$ at every live state and
$$
 l_i^{n+1}(s)=\min_y\max_b T_i^{l_i^n}(s,b,y),\qquad
 l_i(s)=\lim_n l_i^n(s).
$$
The operator is monotone and nonexpansive in sup norm. The iterates increase and are bounded by the largest permanent prize to $i$. Their limit is the least fixed point above $l_i^0$.

**Theorem (paper proof).** The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds if for each player with a choice there is a state vector $B_i$ such that, whenever row $(s,d,y)$ of this player has zero probability of immediate absorption,
$$
  g_{s,i}(d,y)
  \le\max_b T_i^{l_i}(s,b,y)
       +B_i(s)-\sum_{t\in S}P_s(d,y,t)B_i(t).                     \tag{1}
$$
The test includes $B_i=0$. For instance an alternative guaranteeing immediate absorption at a conditional prize at least the live reward of each safe row suffices. The bias difference in (1) allows individual live dates to earn more, provided the excess cancels over recurrent play.

One can replace $l_i$ in (1) by the larger **credible lower bound** $m_i$ defined in Section 3. A still more general test in Section 4 needs to consider only rows along which the player's own continuation value stays constant. We prove these assertions together using the [nonnegative recursive theorem](uniform-subgame-perfection-positive-descent.md).

## 2. Positive terminal prices and honest absorption

Choose constants $c_i<\min_{t\notin S}R_i(t)$. Use an auxiliary game with the same transition law and actions, zero live rewards and strictly positive permanent prizes $R_i(t)-c_i$. For terminal evaluation it pays these prizes on absorption and zero on infinite survival. For every $\epsilon>0$ there is a profile with terminal regret at most $\epsilon$ from every feasible history, by the nonnegative recursive theorem. Indeed, for each fixed history and fixed full deviation, bounded convergence in its Cesàro comparison gives the terminal inequality. The same bound holds for all deviations because it is independent of that fixed deviation.

**Claim.** Every sufficiently accurate such terminal profile absorbs honestly almost surely from every live history.

Let $S_0=S$, and let $S_{j+1}$ consist of the states of $S_j$ having a pure tuple whose unilateral changes all stay in $S_j$ almost surely. The decreasing iteration reaches the empty set, by absence of a protected set. There is $\rho>0$ such that at any state removed in a round, against any prescribed product, some player has a row reaching the complement of the current $S_j$ with probability at least $\rho$. Take a most probable pure tuple and use the unilateral change witnessing its failure. The prescribed rivals match that tuple with probability bounded below by the reciprocal of the product of the action set sizes, and there is a minimum positive transition probability.

Let $0<r\le A$ bound all shifted prizes from below and above. Begin with the lower bound $p_0=1$ on honest eventual absorption at permanent states. If this probability is at least $p_j>0$ after every history outside $S_j$, the indicated player can deviate once and then comply to get at least $\rho r p_j$ in the auxiliary game. The honest expected payoff is therefore at least $\rho r p_j-\epsilon$. Take $p_{j+1}=\min(p_j,\rho r p_j/(2A))$ and impose $\epsilon\le\rho r p_j/2$ at each of the finitely many rounds. We obtain a uniform strictly positive lower bound on honest eventual absorption after every live history.

For any starting record, the probability of future absorption strictly after date $N$ is at least this lower bound times the probability of survival through $N$. The former tends to zero, proving the claim.

For such a profile let $U_i(h)$ be the honest terminal expectation in the auxiliary game plus $c_i$, and $D_i(h)$ the supremum terminal expectation over deviations of $i$ plus $c_i$. At permanent states both are the original prize. At live histories $U_i$ is the true expected signed prize because honest absorption is certain. We have
$$
 U_i(h)\le D_i(h)\le U_i(h)+\epsilon,\qquad
 D_i(h)=\max_d\mathbb E_{d,x_{-i}(h)}D_i(h').                    \tag{2}
$$
Here $h'$ includes the realized action tuple and successor, and $x$ is the prescribed product. The identity follows by conditioning and pasting arbitrarily good responses at each of the finitely many children, including unsupported records. On an infinite nonabsorbing path the shifted-back terminal criterion used to define $D_i$ pays $c_i$. We use (2) to bound **finite** prefixes ending at the actual labels.

## 3. Credible lower bounds

Let $X_s$ be the set of limiting vectors $U(h)$ over histories ending at $s$ along sequences of auxiliary terminal profiles with all-history regret tending to zero. Allow varying histories and profiles. At a permanent state use the singleton true prize. These sets are nonempty and compact by boundedness, diagonal selection and Section 2. A continuation rooted at a given history can also be used from its state as an original start, retaining the earlier record in the public strategy. Thus these are lower bounds from profiles credible at every continuation.

Set $m_i(s)=\min_{u\in X_s}u_i$. Then $m_i(s)\ge l_i(s)$. Indeed $D_i(h)\ge U_i(h)\ge l_i^0(s)$ by honest absorption. Induction using (2) gives $D_i(h)\ge l_i^n(s)$ at every live history for every $n$, and passage to the limit gives the assertion.

For a one-stage game at $s$, assign a price $u_e\in X_t$ to each feasible public record $e=(a,t)$ after that date, including those of prescribed probability zero. Take a Nash product $x$ for these prices and denote its expected vector by $u$. Call this a decomposition when $u\in X_s$. Every limit of the prescribed products and honest prices at a live node and its immediate children in profiles of vanishing terminal regret is a decomposition. Indeed honest prices obey the exact expectation recursion, and (2) differs from the same recursion for the best row evaluated at the honest child prices by at most $\epsilon$. All such decompositions form a compact set at each state. In each one,
$$
                   u_i\ge\max_b T_i^{m_i}(s,b,x_{-i}).           \tag{3}
$$

For example, let player 1 have actions Wait and Quit and player 2 have actions $A,B$. At $(\mathrm{Wait},A)$ stay live with reward one for both. At $(\mathrm{Quit},A)$ exit to $-1$ for both. Either tuple with $B$ exits to two for both. Give zero live-date rewards on exit. Player 2 can force two by choosing $B$, so both credible prices are two, since their terminal payoffs are identical. The lower Bellman iteration for player 1 stays at $-1$ since the rival can choose $A$. The bias difference at the safe row is zero. Thus (1) fails for $l_1$ and holds for both players using $m$.

## 4. A test at a fixed continuation value

**Stronger theorem.** For a player $i$ and a real number $p$, consider the following rows, allowing every live state $s$ and every decomposition there.

* The current value is $u_i=p$.
* Against $x_{-i}$ the pure action $d$ has zero immediate absorption probability, and every child price reached with positive probability under that action has $i$-coordinate $p$.

Give such a row its reward $g_{s,i}(d,x_{-i})$ and its live successor probabilities $P_s(d,x_{-i},t)$. An occupation is a probability measure $\lambda$ on these rows, retaining the current state and the decomposition as part of the row. It is stationary if
$$
 \int {\bf1}_{\{s=t\}}\,d\lambda
           =\int P_s(d,x_{-i},t)\,d\lambda
                     \qquad(t\in S).                              \tag{4}
$$
Suppose every such stationary occupation has mean reward at most $p$, for each fixed $p$ and each player with a choice. Then the unrestricted target holds.

The condition follows from (1) with $m_i$ in place of $l_i$, by (3) and cancellation of the bias in (4). The bound $m_i\ge l_i$ gives the original theorem as well. In this occupation test one may use a different bias for each $p$, since each comparison is at a single price. One can also restrict the decompositions to the compact set of subsequential limits along any one fixed sequence of accurate auxiliary profiles, provided the same sequence is used for every player and state.

## 5. Proof by occupation under a deviation

Choose a sequence of the auxiliary profiles with $\epsilon\downarrow0$, accurate enough for Section 2. Pass to a subsequence along which all initial signed honest price vectors converge, fixing the target before the tolerance. We show that the positive part of
$$
 \frac1N\sum_{j=1}^N
 \mathbb E\!\left[{\bf1}_{\{s_j\in S\}}
       \big(g_{s_j,i}(d_j,x_{-i}(h_j))-D_i(h_j)\big)\right]         \tag{5}
$$
tends to zero as the profile index and $N$ both tend to infinity, uniformly over live starting histories and unilateral policies of $i$. On date $j$, $h_j$ is the preceding record, $s_j$ the current state and $d_j$ the actual action of $i$. The expected flow uses the prescribed rivals conditional on that own action.

Under any such policy $D_j=D_i(h_j)$, held at the true prize after exit, is a bounded supermartingale by (2). Take $K>0$ bounding all absolute prices, uniformly across the profiles. For every horizon,
$$
\begin{aligned}
 \mathbb E\sum_{j=1}^N(D_{j+1}-D_j)^2
 &=\mathbb E(D_{N+1}^2-D_1^2)
       +2\sum_{j=1}^N\mathbb E[D_j(D_j-D_{j+1})]\\
 &\le K^2+2K\,\mathbb E(D_1-D_{N+1})\le5K^2 .
\end{aligned}                                                       \tag{6}
$$
The middle inequality uses nonnegative conditional drift of $D_j-D_{j+1}$. The expected sum of conditional exit probabilities over reached live dates is at most one.

If (5) stayed bounded below by some positive number, take witnessing profiles, horizons tending to infinity, histories and policies. Average the laws of
$$
       (s_j,U(h_j),x(h_j),(U(h_je))_e,d_j)
$$
over the $N$ dates, counting only live dates and dividing by $N$. These are subprobability measures on a finite union of compact spaces. Here $h_je$ appends the action and successor record. Take a weak limit $\lambda$. It is nonzero, since the integral of $g_{s,i}(d,x_{-i})-u_i$ is positive by (5) and $|D_i-U_i|\le\epsilon$. It is supported on decompositions by Section 3 and compactness. By the exit bound and (6) it is also supported on rows with zero hazard and
$$
 \mathbb E_{d,x_{-i}}\big[(u_{e,i}-u_i)^2\big]=0.
$$
Indeed the integral of this continuous nonnegative function is bounded before passage to the limit by $10K^2/N+8\epsilon^2$, using (2) at the two endpoints. Thus all positive-probability children have the same own price as the current record.

For each $t\in S$ and continuous scalar function $f$ of the own price, the limit satisfies
$$
   \int f(u_i)\big[{\bf1}_{\{s=t\}}-P_s(d,x_{-i},t)\big]\,d\lambda=0.
                                                                    \tag{7}
$$
Indeed telescope the expected quantities $f(U_i(h_j)){\bf1}_{\{s_j=t\}}$, with zero contribution at absorbed dates. The endpoint terms divided by $N$ vanish. The child term uses $f(u_{e,i})$, which equals $f(u_i)$ on every reached child in the limit.

Equality (7) identifies equal finite measures on the price coordinate, so it holds with indicators of Borel price intervals as well. Normalize $\lambda$ to mass one. For partitions of the bounded price range into intervals of mesh tending to zero, choose at each mesh a cell of positive mass whose conditional mean of $g_{s,i}(d,x_{-i})-u_i$ is at least its strictly positive overall mean. Its normalized restriction still satisfies (4) by (7). Take a subsequence on which the cells shrink to a single price $p$ and the restricted measures converge weakly. The closed support conditions persist, and the continuous excess has positive integral. We obtain a stationary occupation at price $p$ violating Section 4. This proves the uniform claim for (5).

For a given tolerance, choose the profile index sufficiently large that the price errors at the original roots and the terminal regret are small and (5) is small for all sufficiently large $N$. At every history the expected average of the pre-action $D_j$ is at most the starting $D_1$. On absorbed dates the physical reward equals $D_j$. Thus adding (5) bounds the deviating physical average above by $U_i(h_1)+\epsilon$ plus the error in (5). Under compliance the physical averages converge to $U_i(h_1)$ by almost sure absorption and bounded convergence. Take the honest cutoff at each history, then a common cutoff over the finitely many original starts and players. This proves the stronger theorem and (1). $\square$

## 6. Solving a protected set first

The union $K$ of all protected sets is protected whenever nonempty, since at each state one can use the witness of a member containing it. Suppose there is a fixed price $p(s)$ for each $s\in K$ and profiles on $K$ giving the target there with all unilateral changes staying in $K$. Require this at every feasible record within $K$. For example the following stationary conditions suffice. At each $s\in K$ choose a product $x_s$ having that closure property. For every player and own row $d$ against these rivals assume
$$
\begin{aligned}
 \mathbb E_{d,x_{s,-i}}p_i(t)&\le p_i(s),\\
 g_{s,i}(d,x_{s,-i})-p_i(s)
     &\le B_i(s)-\mathbb E_{d,x_{s,-i}}B_i(t),
\end{aligned}
$$
with equality in both lines on averaging over $x_{s,i}$. Here $t$ is the actual successor in $K$ and $B_i$ is a bounded state vector. Under compliance the prices form a martingale and the expected average differs from the initial price by at most $2\|B_i\|_\infty/N$. Under any unilateral policy the prices form a supermartingale and summing the second inequality gives the same upper error bound.

Freeze $K$ at $p$ and apply any of the tests above in the remaining game. It has no protected set, since one there would already have been protected in the original game disjoint from $K$. If there are no remaining live states the profiles on $K$ suffice. Use the outside profile until entry into $K$ and then start the prescribed profile at the entering state. After an off-path joint move out of $K$, restart the outside profile at the actual successor. This gives a prescription after every history.

For a comparison starting outside, condition on the full record of the first entry into $K$ under the policy being evaluated. Under compliance or any unilateral deviation the process then remains there. For a suffix at least as long as the common root cutoff in $K$, the honest expected suffix average is within the chosen accuracy of the replacement price, and a deviating average is at most that price plus twice the accuracy. A shorter suffix contributes an error bounded by a constant times the cutoff divided by the full horizon. The outside comparison therefore transfers by choosing the component accuracies small and then the horizon large. Inside $K$ use the profile's actual continuation cutoff. The fixed root prices combine the outside targets and $p$ on $K$. $\square$
