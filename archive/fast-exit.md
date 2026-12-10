# Uniform equilibrium from fast absorption in finite equilibria

Let a finite public stochastic game have a set $F$ of absorbing states with action-independent rewards $r(f)$. All other stage rewards and transitions are unrestricted. Fix an initial state $s$. Let $m_{i,k}(z)=\inf_{\sigma_{-i}}\sup_{\tau_i}\gamma_i^k(z,\tau_i,\sigma_{-i})$, with independent opponents, and let $m_i(z)$ be their limit. Finiteness and perfect monitoring give this convergence and, for any positive tolerance, one independent punishment profile capping the player's payoff by $m_i(z)$ plus the tolerance at **every sufficiently large horizon**. The opponents can coordinate their choice of behavioral strategies before play. Their randomizations at a history remain independent. [Neyman, *Stochastic Games: Existence of the Minmax*](https://ratio.huji.ac.il/files/dp295.pdf)

**Fast-absorption theorem.** Let $N\to\infty$ along a sequence. Suppose $x_N$ is a Nash profile of the $N$-stage game up to regret $e_N\to0$. Write $d_N$ for the expected fraction of the first $N$ stages spent outside $F$ under $x_N$ from $s$. If $d_N\to0$, every accumulation point of the prescribed payoffs is a uniform Nash equilibrium payoff from $s$.

**Occupation criterion.** For each deterministic stationary policy $\pi$ of a single controller of the joint action, let $\mu_s^\pi$ be the Cesàro limit of its expected state-action occupations from $s$. Let $K_s$ be the convex hull of these finitely many arrays. Suppose that
$$
 \mu\in K_s,\qquad g_i(\mu)\ge m_i(s)\quad( i\in I )
 \quad\Longrightarrow\quad \mu(F)=1.
 \tag{1}
$$
Then the original uniform payoff set from $s$ is exactly the set of accumulation points of vanishing-regret finite-horizon Nash payoffs from $s$. This set is nonempty. If the criterion holds for every initial state, a single profile per tolerance meets the two inequalities of #7957 simultaneously for all states. The same implication follows using the larger polytope of normalized invariant occupation measures on states reachable from $s$. The stronger test with $K_s$ retains restrictions on reachable proportions imposed by chance.

## Proof of the fast-absorption theorem

Bound all absolute payoffs by $M$, including the upper minmaxs. Take a subsequence along which the honest payoff tends to $v$. Put $T=\lceil N\sqrt{d_N+1/N}\rceil$. Eventually $T<N$, $T/N\to0$, and the probability $q$ of still being live after $T$ stages is at most $Nd_N/T\to0$. Indeed remaining live that long requires the first $T$ states to be live.

Stop a finite prefix on entry to $F$ or at time $T$. Give it terminal payoff $r(f)$ on entry and $m(z)$ at any live cutoff state $z$, ignoring the stage rewards inside the prefix. For prescribed play the prefix payoff differs from $\gamma^N(s,x_N)$ by at most $2M(T/N+q)$ coordinatewise. For a deviator, extend any prefix strategy to an $N$-stage deviation. At a live cutoff history choose a best response to the particular opponents' continuation specified there by $x_N$. It pays at least $m_{i,N-T}(z)$, including when the honest profile assigned zero probability to that history. At an absorbing hit the remaining payoff is fixed. Thus every prefix-deviation payoff is bounded above by the extended payoff plus $2MT/N+\delta_N$, where $\delta_N=\max_{i,z}|m_{i,N-T}(z)-m_i(z)|\to0$. It follows that the prefix profile has terminal Nash regret at most $a_N=e_N+4MT/N+2Mq+\delta_N$.

Extend this same prefix to the original infinite game. On its public event of timeout, use the deterministic finite-horizon blame function for that event and punish the player it selects at the actual state reached. For any $q'>q$, the probability under any unilateral deviation of both timeout and incorrect attribution is at most $b=2\sqrt{|I|q'}$. To apply the identification theorem, represent the transition as a separate chance player moving after the joint action using the prescribed kernel. Inactive half-turns have dummy moves. The chance outcome is exactly the publicly observed successor state, so the feasible histories carry the original information, and any blame assigned to chance can be reassigned to a strategic player. The blame function only needs the prefix. [Alon, Gunby, He, Shmaya and Solan, Theorem 2.6 and Remark 2.10](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

Fix a tolerance $h>0$ for these punishments. For any new horizon $n$ beyond $T$ plus the maximum punishment threshold, the prescribed average differs from its prefix payoff by at most $2M(T/n+q)$. Every unilateral average payoff is at most its prefix-deviation payoff plus $2MT/n+h+2Mb$. This holds conditionally at each correctly blamed timeout history by the uniform upper minmax bound. In particular the deviation may depend on $n$ and on all past observations. Combining with $a_N$ bounds regret at the new horizon. Choose $N$ first to control $a_N,q,b$ and the honest target error, then choose $h$ and a threshold for all $n$ to control the remaining errors. The prefix and its punishment continuation are fixed for every $n$ above that threshold.

## Proof of the occupation criterion

We include a derivation of the cooperative outer bound because a stationary occupation on a merely reachable state can overstate the probability of reaching it. For a real scalar reward $u$ on joint state-actions, the cooperative decision process has a deterministic stationary optimal policy for every discount factor. There are finitely many such policies. Their normalized discounted values are rational functions of the discount parameter $\lambda$ weighting the current stage. The comparisons between the finitely many values have fixed signs sufficiently near zero. Thus a single policy is optimal there, from all states. Write its unnormalized value as $U_\lambda=w/\lambda+h+O(\lambda)$. The pole is at most simple by bounded rewards. For a finite Markov chain $w(z)$ equals the limiting Cesàro reward, by the usual Abel identity and existence of its Cesàro occupation limit.

For every state-action, the discounted Bellman inequality reads $U_\lambda(z)\ge u(z,a)+(1-\lambda)P_aU_\lambda(z)$. Hence $w(z)\ge P_aw(z)$, and wherever equality holds, $w(z)+h(z)\ge u(z,a)+P_a h(z)$. Finiteness permits a constant $B\ge0$ such that the latter inequality holds everywhere after replacing $h$ by $h'=h+Bw$. For actions with strict first inequality increase $B$ to cover the finitely many remaining deficits. Telescoping and the supermartingale bound $\mathbb E w(S_t)\le w(s)$ now show that under every profile
$$
 \mathbb E_s\frac1N\sum_{t=1}^N u(S_t,A_t)
 \le w(s)+\operatorname{span}(h')/N.
$$
Here $w(s)=\max_\pi u(\mu_s^\pi)$. Separation in the finite-dimensional state-action space therefore places every limit of finite-horizon expected occupations in $K_s$, even for profiles that change with the horizon. This use of a cooperative controller only supplies an upper bound on possible occupations.

Each $N$-stage Nash profile of regret $e_N$ pays at least $m_{i,N}(s)-e_N$ to player $i$, by its best-response inequality. Hence every limiting occupation is individually rational and, by (1), puts zero mass on the live states. Compactness implies $d_N\to0$. The fast-absorption theorem proves inclusion of the cluster points in the uniform payoff set. In the other direction take a witness at each tolerance tending to zero and restrict it at one sufficiently large, increasing horizon. These are vanishing-regret finite-horizon Nash profiles with payoffs approaching the target. Existence of finite-game Nash profiles follows by backward induction using mixed one-stage Nash at each finite public history. Finally, separately selected payoffs and profiles from each initial state combine by conditioning on the publicly recorded initial state and taking the largest of finitely many thresholds.

## A finite certificate and its scope

With the minmax floors given, (1) is a finite linear program. Equivalently there is $\lambda\ge0$ such that every vertex occupation $\mu_s^\pi$ obeys
$$
 \mu_s^\pi(F^c)+\lambda\cdot[g(\mu_s^\pi)-m(s)]\le0.
$$
This follows by finite linear programming duality applied to maximization of the live mass subject to the minmax floors. The feasible set is nonempty by the finite-game occupation argument above. Any certified lower bounds on the minmaxs may replace them to get a sufficient test. Applying the scalar estimate with $u=\mathbf1_{F^c}+\lambda\cdot g$ also gives $d_N\le C_s/N+\sum_i\lambda_i(m_i(s)-m_{i,N}(s)+e_N)$ for a finite $C_s$.

If some states already have known original uniform payoff vectors $v(f)$, one can replace them by absorbing rewards $v(f)$ before the test. Starting at the first entry into such a state, use an original witness of sufficiently small tolerance. A remaining horizon below its threshold $H$ changes the total average by at most $2MH/n$, and above that threshold honest play and every unilateral deviation satisfy the original continuation bounds. Thus a uniform equilibrium in the reduced game lifts to the original game even when a future path can leave those states.

A strictly individually rational absorbing mixture and any feasible live occupation in $K_s$ violate (1) when mixed with sufficiently small positive live weight. Even both players having live reward strictly below minmax does not suffice: with live rewards zero, single quits paying $(1,0),(0,1)$ and joint quitting paying $(2,2)$, the minmax vector is $(1,1)$. For even $N$ a finite equilibrium waits half the horizon and then quits jointly. The gain from an early solo quit is at most its prescribed payoff. The game separately has an immediate equilibrium. [Quitting applications and stronger necessary inequalities](fast-exit-quitting.md)

The unmet premise for arbitrary games is an equilibrium selection that exits quickly, or another construction for the individually rational occupations that spend positive time in live components. The occupation test alone cannot decide which of these outcomes is sustainable.
