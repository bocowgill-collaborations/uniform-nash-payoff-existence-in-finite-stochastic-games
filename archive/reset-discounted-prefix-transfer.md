# Transferring a discounted equilibrium with rapid honest absorption

Consider a finite public stochastic game with live states $C$, permanent absorbing prizes, bounded physical flows and prizes of absolute value at most $M$, and common physical uniform upper-minmax vector $m$ on $C$. After each genuine surviving move, an auxiliary game independently replaces its natural live successor with a draw from $\nu$ with probability $\eta$. At normalized discount odds $\alpha>0$ suppose $x$ is an ordinary stationary discounted Nash equilibrium of this auxiliary game, with statewise values $V_i(s)\ge m_i-e$. Each statewise marginal under $x$ uses independent behavioral randomization. Normalize terminal payoffs to their true prizes on permanent states. Let
$$
 Q^\eta=(1-\eta)Q+\eta(1-h)\nu,\quad
 K=Q^\eta+h\nu,\quad \pi K=\pi,\quad q=\pi h
$$
under $x$; here $h_s$ is its actual exit hazard and $Q$ its substochastic natural live kernel. We take $q>0$ and full-support $\nu$ for each fixed parameter. Along the limiting sequence assume $\alpha/q\to0$, $e\to0$.

**With a reusable physical bit.** Suppose honest closed, arbitrarily $m$-affordable routes can join every pair of live states and can reach a reusable sampling row as in the [physical bit and compiler lemma](endogenous-rare-routing.md). It suffices, at any positive routing tolerance, to have one honestly closed and cap-affordable row with either two nonconstant independent action marginals or nondegenerate physical chance conditional on a supported joint action. If $\inf\min_s\nu(s)>0$, every subsequential limit of the value vectors $V(s)$ is a uniform Nash payoff from the respective physical states.

**Without a physical bit.** Under $(\alpha+\eta)/q\to0$ and $\inf\min_s\nu(s)>0$, the same statewise transfer holds in the physical game, with no navigation assumption. For existence alone, in either formulation the lower bound on $\min_s\nu(s)$ can be removed when common-floor routes are available: the resulting physical equilibrium has the same selected limiting payoff at each starting state.

## Honest duration and the finite deviation comparison

Starting at $\nu$, true absorption occurs with finite mean. For example, under fixed $q>0,\eta>0$, the fully redirected chain is irreducible and reaches a state with positive true hazard, and the killed live chain has no closed live class. The stationarity equation gives $\pi(I-Q^\eta)=q\nu$, so
$$
 E_\nu\tau=\nu(I-Q^\eta)^{-1}{\bf1}=1/q,\qquad
 E_s\tau\le1/[q\nu(s)].
$$
Here $\tau$ counts live decision stages through and including the truly absorbing decision. The bound is required only on honest play. Fix a deterministic integer $T\ge1$. Let the finite virtual game pay the actual true prize on genuine absorption by $T$ and $m$ on a live timeout. Transient flow is omitted in this finite comparison.

At every virtual live state the discounted optimality inequalities, including all own pure actions $b$, imply
$$
 B_i(s,b)+Q^\eta(s,b)V_i\le V_i(s)+\alpha[V_i(s)-g_i(s,b)]
            \le V_i(s)+2M\alpha .
$$
At the honest row the first inequality is equality. Stop and telescope through time $T$. If the live leaf paid $V_i$ every deviating behavioral policy would have receipt at most $V_i(s)+2M\alpha T$, and the honest receipt would differ from $V_i(s)$ by at most $2M\alpha T$. Repricing the live leaf at $m_i$ adds at most $e$ to any upper comparison. Its absolute cost on honest paths is at most $2M \Pr_s(\tau>T)$. Thus the finite-tree regret is at most $4M\alpha T+e+2M\Pr_s(\tau>T)$, even if a deviator keeps the game alive for the entire prefix. Integer rounding in the choices below has vanishing impact since $\alpha\to0$.

Take $T=\lceil1/\sqrt{\alpha q}\rceil$. Then $\alpha T\to0$, $qT\to\infty$ and $\Pr_s(\tau>T)\le1/[qT\nu(s)]$ by Markov's inequality. Fix this finite tree before compiling each surviving step. Use the physical bit and route protocol to approximate the joint law of the reset flag and destination, retaining exactly the official information structure for future honest prescriptions. Finite-depth backward induction gives each player's best physical receipt at most its virtual best receipt plus an arbitrarily small error: after a live branch its virtual best-response value is at least the constant physical floor, by the physical terminal Bellman inequality and the fact that replacement stays live. A physical sampler can censor a branch only at the price of a true minmax settlement; the approximately fair conditional label subprobabilities control the other branches. Unsupported actions use their actual expected successor minmax, including any genuine terminal prize. Use deterministic attribution at an unattributed honestly rare live cutoff and punish the assigned player at the actual state. At each fixed precision the physical prefix length is bounded before choosing the large physical horizon, so its stage payoffs dilute uniformly. The [finite comparison transfer](minmax-timeout.md) gives the claimed horizon-uniform result.

## Suppressing resets in the original transition law

Use $T=\lceil1/\sqrt{(\alpha+\eta)q}\rceil$. Run the same stationary prescriptions on physical moves, with the natural successor on every survival. In any pure-action Bellman inequality or honest equality, replacing $Q^\eta V_i$ by $QV_i$ changes a stage's expectation by at most $2M\eta$. Thus the same drift bounds hold with $\alpha+\eta$ in place of $\alpha$, before any history-dependent choice of the next move. Alternatively an honest virtual trajectory and the physical one can use identical actions and transitions up to the first reset. The probability of any such reset through $T$ is at most $T\eta$. Consequently the honest physical timeout probability is at most $1/[qT\nu(s)]+T\eta=o(1)$. These two bounds separately control unrestricted deviations and the honest timeout. Pay $m$ at the live deadline of the finite comparison and apply deterministic public attribution and the physical finite-tree transfer as above. A deviator's influence on absorption time is unrestricted.

## Collapsing reset laws

If $\min_s\nu(s)\to0$, select $r$ with $E_r\tau\le1/q$, which exists from the $\nu$-average. The preceding arguments then apply from $r$ without the factor $1/\nu(s)$. Extract subsequences for its value vector (and its identity if desired). For each initial state first navigate to that designated state using a common-floor-capped genuine route with an honest-rare finite deadline. A supported deviation may delay arrival, at which point the true floor is at most $V_i(r)+e$; an unsupported move has the same bound on its expected actual successor floor up to the routing tolerance. After arrival use the finite comparison just constructed. All routes, microprotocols and deadlines are chosen before the horizon threshold. This gives one actual profile for every sufficiently large physical horizon, from all starting states. For simultaneous original state-specific limits with changing $\nu$, it also suffices directly that $\max_s E_s\tau=o(1/\alpha)$ with a sampler, or $o(1/(\alpha+\eta))$ without one. For the former, $\max_s E_s\tau\le 1/\eta+1/q$ by stopping at the first true exit or spontaneous refresh, so $\alpha=o(\min\{\eta,q\})$ is enough even with collapsing reset laws.

These are transfers from an auxiliary discounted equilibrium satisfying the displayed hypotheses. In particular, a stationary auxiliary profile with $q$ only of order $\alpha$ need not have both small honest timeout probability and $\alpha T=o(1)$. The proof uses true physical reward and state-dependent public actions, permits every unilateral behavioral deviation, and uses no external correlating source in the physical game. No solver or Lean build was run.
