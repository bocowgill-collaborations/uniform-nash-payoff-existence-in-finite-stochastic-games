# Exact recurrent-class errors when freezing a discounted equilibrium

## Finite-state identity

Let a finite stochastic game have a branch of stationary discounted Nash equilibria with stage weights $\lambda(1-\lambda)^{t-1}$. Write $x^\lambda\to x$, $W_i^\lambda\to W_i$, and put $P=P_x$, $P_\lambda=P_{x^\lambda}$. Let $\Pi$ be the Cesàro limit of powers of the fixed stochastic matrix $P$. The honest stationary Cesàro payoff is $u_i=\Pi g_i(x)$. Define the signed per-state error
$$
 e_i^\lambda=(P-P_\lambda)W_i^\lambda.
$$
Then
$$
 u_i-W_i=\lim_{\lambda\downarrow0}\frac{1-\lambda}{\lambda}\Pi e_i^\lambda . \tag{1}
$$
In particular, freezing preserves the limiting payoff from every initial state iff $\sum_{s\in K}\pi_K(s)e_i^\lambda(s)=o(\lambda)$ for each recipient and each recurrent class $K$ of $P$, where $\pi_K$ is its invariant probability.

Indeed $R=(I-(1-\lambda)P)^{-1}=\lambda^{-1}\Pi+O(1)$. On the range of $\Pi$, $P$ is the identity. Its invariant complementary subspace $\ker\Pi$ contains no fixed vector and $I-P$ is invertible there. This argument allows periodic classes. The discounted equations give
$$
 \lambda R g_i(x)-W_i^\lambda
  =\lambda R(g_i(x)-g_i(x^\lambda))+(1-\lambda)R e_i^\lambda .
$$
The first term tends to zero since $\lambda R$ is stochastic. In the second term the bounded remainder times $e_i^\lambda\to0$ tends to zero. On each recurrent class the rows of $\Pi$ equal $\pi_K$, and from transient states they are convex combinations of the class laws with hitting probabilities. This proves (1) and the equivalence.

If $u=W$, then $u_i$ dominates the physical uniform upper minmax $m_i$ because each discounted equilibrium payoff dominates the discounted upper minmax. Passing to the limit in all the equilibrium Bellman inequalities yields $P_{d_i,x_{-i}}u_i\le u_i$ for every pure action in every state, with equality on the support. The gain satisfies $Pu_i=u_i$. Along honest play $N^{-1}\sum_{t\le N}(g_i(s_t,a_t)-u_i(s_t))\to0$ almost surely by the finite Markov chain ergodic theorem, class by class. Given a small positive tolerance $h$, choose a public surplus threshold $C+hN$ whose probability of ever being crossed on honest play is at most $h$. Use the Alon–Gunby–He–Shmaya–Solan deviator-identification theorem at the first crossing and start uniform upper-minmax punishment at the actual next state. The expected stopped account $u_i$ can only decrease under every unilateral behavioral deviation, including deviations chosen for a particular horizon. The surplus up to crossing has overshoot bounded by twice the reward bound. For any remaining length $L$ a correct punishment caps its expected total by $L(u_i(s')+h)+O(H_h)$, where $H_h$ is the common uniform punishment horizon. An identification error costs at most a bounded multiple of $\sqrt{nh}$ in expected average. Summing the stopped-account bounds at deterministic dates gives a uniform Nash profile after taking $h$ small and then one large common threshold. See the complete alarm calculation and primary references in [two-discount-test.md](two-discount-test.md). This is a sufficient test for all bounded-payoff finite games.

It is also enough to solve one recurrent class $K$ if its honest limiting gain meets every one-step minmax cap from unsupported actions, including at every state of the class. On such a class all supported unilateral changes stay inside $K$, because they have positive probability under the honest product. Use the constant account $u_i(K)$ until first unsupported action and replace it there by the original expected successor minmax cap. Use the same alarm for supported but history-dependent alterations and the actual minmax at a correct identification following a surplus alarm. This last argument requires $u_i(K)\ge m_i(s)$ at all class states as well. If the class meets both tests it yields a uniform equilibrium starting anywhere in the class, irrespective of the signed errors elsewhere.

## Routing within the persistent support

Take a sequence of small discounts with fixed action supports, and let $B$ be a bottom communicating class of their common positive-transition graph. Let $K$ range over recurrent classes of $P_x$ contained in $B$. Set
$$
 c_i(B)=\max_{s\in B}\max\bigl(m_i(s),\max_{d_i}P_{d_i,x_{-i}}m_i(s)\bigr).
$$
If $\operatorname{conv}\{u(K):K\subset B\}$ contains some vector $b\ge c(B)$, every initial state in $B$ has uniform Nash payoff $b$.

Fix a small positive branch discount $\delta$ such that all the corresponding successor caps with rivals $x_{-i}^\delta$ are at most $c_i(B)+h$. Route using $x^\delta$, whose chain is irreducible on $B$. Visit in a deterministic cycle one base state of each class appearing in the chosen convex combination. After hitting a base, play $x$ for a deterministic number of stages in proportion to the desired weight. For fixed $\delta$, every routing block has uniformly bounded mean. At the start of each cycle the physical state and program phase are fixed. Renewal reward and the Cesàro ergodic theorem on the selected classes imply that for sufficiently long blocks the honest common gain of the finite controller is within $h$ of $b$. This holds for any start in $B$, including the initial route to the first base. A supported unilateral change under either prescription keeps play in $B$, since $B$ is closed under every supported tuple. Install the surplus alarm at the common gain, and the off-support alarm with priority, using the actual successor minmax. For supported crossings every successor in $B$ has minmax bounded by $c$. For unsupported moves under either prescription the expected successor minmax is bounded by $c+h$ conditional on the actor's action and the pre-action history. This yields the required bounds at all sufficiently large horizons by the finite-controller argument detailed in [full-game-obstruction.md](full-game-obstruction.md). Let $h\to0$, always targeting the same vector $b$.

For any start $s\in B$, a subsequential limit of $q^\lambda=\lambda\delta_s(I-(1-\lambda)P_\lambda)^{-1}$ is supported on $B$ and invariant under $P_x$, by its finite flow equation. Thus $W(s)$ belongs to the displayed convex hull. Limiting Bellman inequalities and $W_i\ge m_i$ also give $c_i(B)\le\max_{s\in B}W_i(s)$. Consequently the test passes when a single state in $B$ maximizes every player's limiting discounted payoff on $B$. This includes a branch constant on $B$. A class wholly consisting of previously solved or genuinely absorbing states furnishes no progress in an induction on live states.

## Rank-one transition rows

Suppose $P_s(a)=P_s^0+p_s(a)D_s$, for a scalar multiaffine extension $p_s$ of the finite action array. If $x^\lambda$ is selected semialgebraically, each of its support sets stabilizes for small positive $\lambda$. At a fixed state and player whose mixture varies along the branch, choose any persistent support action $a_i^0$. For each persistent support action $d_i$ discounted indifference gives
$$
 (p_s(d_i,x_{-i}^\lambda)-p_s(a_i^0,x_{-i}^\lambda))D_s W_i^\lambda
 =-\frac{\lambda}{1-\lambda}(g_i(d_i,x_{-i}^\lambda)-g_i(a_i^0,x_{-i}^\lambda)).
$$
For $\alpha_{s,i}$ the order at zero of $|D_s W_i^\lambda|$, and $b_{s,i}>0$ the order of $\lVert x_i^\lambda(s)-x_i(s)\rVert$, put $\alpha=\infty$ or $b=\infty$ for identically zero data. Differences of the two scalar probabilities are $O(\lambda^{(1-\alpha_{s,i})_+})$, including the trivial uniform bound when $\alpha\ge1$ or is infinite. The same is true if the scalar row is a bounded real array instead of a probability.

Coordinatewise eventual monotonicity gives $O(\lambda^{b_{s,i}})$ total variation of the player's actions on $(0,\lambda]$. Apply the chain rule to $p_s(x^t)$ and integrate, subtracting the reference-action coefficient in each simplex tangent. The row probability error is the sum over moving influential actors of $O(\lambda^{b_{s,i}+(1-\alpha_{s,i})_+})$. Here a globally irrelevant actor has zero contribution, and the bound remains valid if its persistent support directional derivative vanishes identically. Multiplying by the slope of recipient $j$ proves $e_j^\lambda(s)=o(\lambda)$ provided
$$
 b_{s,i}+(1-\alpha_{s,i})_++\alpha_{s,j}>1
 \tag{2}
$$
for all moving influential actors $i$ and recipients $j$ of nonzero slope. Equation (1) only needs this absolute sufficient bound on recurrent rows. Even on recurrent rows cancellation across different states may establish (1) directly.

There is a separate minmax-based construction. Select local Nash actions for $\lambda g_i+(1-\lambda)P_s m_i^\lambda$, using the physical discounted upper minmax, whose Bellman operator is minimum over products of the other players followed by maximum over own actions. Each honest subsolution dominates $m_i^\lambda$ componentwise in its one-stage inequality. If every influential actor has $D_s m_i\ne0$, the same integration gives $p_s(x^\lambda)-p_s(x)=o(\lambda)$. Replacing the action profile by its limit in the honest Bellman subsolution then loses $o(\lambda)$ per stage. Resolvent iteration gives $u_i\ge m_i$. Each supported action has the honest successor row against the limiting rivals, by limiting indifference and the nonzero own slope (irrelevant actors change no row). Unsupported actions satisfy $P_{d_i,x_{-i}}m_i\le P_xm_i\le P_xu_i=u_i$. The alarm with an immediate minmax punishment for unsupported moves thus applies. In the actual-payoff construction of (1) the player's discount equation gives the account inequality even when the row changes under supported actions.

## Sharp obstruction with two states

State $A$ is live. State $B$ is absorbing with payoff $(0,1)$. At $A$ player 1 chooses Flag or Wait and always earns zero. Player 2 chooses C or D, earning zero on C and $c\in(0,1)$ on D. Only (Flag,C) moves to $B$. At small $\lambda$ let player 1 choose Flag with probability $p=\sqrt\lambda$ and player 2 choose C surely. Under this stationary profile, player 2's honest payoff at $A$ is $W=(1-\lambda)p/[\lambda+(1-\lambda)p]\to1$. Switching to D at the current state yields $\lambda c+(1-\lambda)W$, strictly less than $W$ for small $\lambda$. Player 1 is indifferent. These are discounted equilibria. They are also local equilibria for the minmax-based construction since $m_2^\lambda(A)=c$, $m_2^\lambda(B)=1$, and C exceeds D there by $(1-\lambda)p(1-c)-\lambda c>0$. The upper minmaxs follow from D guaranteeing $c$ and Wait capping at $c$.

Freezing gives (Wait,C), player 2's honest value zero at $A$, and the fixed deviation always D gains $c$ in every horizon. A correct off-support minmax punishment still cannot deter always D. At the live class, $e_2^\lambda=-p(1-W)\sim-\lambda$, so (1) gives $u_2-W_2=-1$. In (2) player 1's branch exponent is $1/2$, their own slope vanishes identically, and player 2's slope order is $1/2$. The strict inequality becomes equality. The game itself has a uniform equilibrium (Wait,D). This refutes unrestricted freezing of an arbitrarily selected discounted branch.

These are paper calculations. No Lean claim or counterexample to FC #7957 is made. An unresolved step is to construct alternative legal branches or public continuations in games where every available stationary branch has harmful order-$\lambda$ recurrent drift. The pre-existing [discount-obstruction.md](discount-obstruction.md) gives a more stringent failure witness for discounted-action prescriptions.
