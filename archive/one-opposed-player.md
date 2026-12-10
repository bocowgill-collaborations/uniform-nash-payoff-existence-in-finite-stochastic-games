# Uniform Nash payoffs with one unrestricted terminal utility

**Theorem.** Consider a finite stochastic game with one live state and absorbing states that pay individual constants at every stage. Moves are simultaneous, states and actions public, and behavioral randomizations independent. Fix one player $j$. For all remaining players assume the reward at absorbing state $f$ has the form $b_i+s_i\theta(f)$, with $s_i\ge0$ and a common real label $\theta$. The exceptional player may have any terminal reward $\psi(f)$. All live rewards and transitions may depend arbitrarily on the joint move. Then a uniform Nash equilibrium payoff exists, with one profile and threshold for every sufficiently large horizon and every initial state. In particular the theorem covers opposite preferences on a common line when at most one player strictly prefers lower labels.

## Published ingredients

Use Theorem 4.5, pp. 675–676, and Lemmas 5.1–5.3, pp. 677–678, of Solan (1999). Theorem 4.5 gives local data in every finite absorbing game with unrestricted player count. The lemmas implement their respective sufficient conditions against arbitrary unilateral behavioral deviations. The equilibrium condition in §3, pp. 673–674, controls honest payoffs near the same vector and all deviating payoffs from above at every sufficiently large horizon. Using half the desired accuracy yields the two finite-horizon comparisons in issue 7957. Random absorbing successors can be represented by their conditional mean payoff because subsequent rewards are fixed by the realized absorbing state. Under any profile the live history retains all previously observed actions, and all remaining terminal payoff contributions after absorption have the same conditional expectations. [Solan, *Three-Player Absorbing Games*](https://www.math.tau.ac.il/~eilons/three.pdf)

First assume every $s_i>0$. Positive affine changes of the entire payoff function of each $i\ne j$ make its terminal payoff $\theta$, while preserving uniform equilibrium existence after the tolerances are rescaled. The exceptional player's payoffs stay in their original units. For a single player the result also follows directly from the finite Markov decision process theorem, so assume that at least one player $i\ne j$ exists.

The first two alternatives of Theorem 4.5 give equilibrium payoffs by Lemmas 5.1 and 5.2. In the remaining alternative 4.5(b)(iii), let $x$ be the nonabsorbing base, $g$ the local payoff vector, and $\mu$ the distribution on minimal absorbing neighbors. A neighbor $e=(S_e,a^e_{S_e})$ produces positive absorption against $x_{-S_e}$, while each proper subset of its changes gives zero absorption. Write $(t_e,r_e)$ for its conditional mean of $(\theta,\psi)$ upon absorption. Define
$$
  L=\max_{i\ne j}g_i,\qquad G=g_j,\qquad
  (\bar t,\bar r)=\sum_e\mu_e(t_e,r_e),\qquad
  Q=[L,\infty)\times[G,\infty).
$$

The average condition (iii)(2) says $(\bar t,\bar r)\in Q$. Part (a) bounds every player's one-action deviation followed by minmax punishment by $g_i$. Thus any exit mixture whose mean pair lies in $Q$ meets the first condition of Lemma 5.3. The second condition requires that each positive-weight singleton neighbor give its owner the same payoff as the chosen mixture gives that owner.

For each player-action pair $(i,a)$ let $C(i,a)$ be the set of supported neighbors specifying $a_i^e=a$ with $i\in S_e$. Each action occurring as a change in a minimal neighbor lies outside the support of $x_i$. Indeed, if it were in the support, removing it would preserve positive absorption. A singleton action occurs in no other minimal neighbor, since it would already be an absorbing proper subset. The vanishing-action equation (iii)(3), conditional on a nonempty $C(i,a)$, says
$$
  \mathbb E_\mu[t_e\mid C(i,a)]=g_i\quad(i\ne j),\qquad
  \mathbb E_\mu[r_e\mid C(j,a)]=G.
  \tag{1}
$$
In particular every singleton owner is indifferent between its own neighbor and $g_i$. When some inequality in (iii)(2) is strict, (iii)(4) supplies nonnegative action degrees $d_i(a)$ with
$$
         \sum_{i\in S_e}d_i(a_i^e)=1\qquad(\mu_e>0).
  \tag{2}
$$

## Selecting a uniform payoff

If (iii)(2) holds with equality in every coordinate, the original distribution $\mu$ satisfies both conditions of Lemma 5.3 by (1). Suppose some inequality is strict, so (2) is available. Let $H$ be the convex hull of the points $(t_e,r_e)$ of supported neighbors with at least two changing players. The hull is empty when there are no such neighbors. Apply the following choices in order.

1. If $H$ intersects $Q$, choose any multi-player exit mixture realizing a point of the intersection. The singleton condition is vacuous.
2. If $j$ has a supported singleton with $t_e\ge L$, use that singleton alone. Equation (1) gives $r_e=G$, and the owner receives its own terminal payoff.
3. In every remaining case use $\mu$ itself.

To justify choice 3, consider any nonempty $C(j,a)$. If this contains a singleton, it consists only of that singleton, which has $t_e<L$ by the failure of choice 2. Otherwise the $\mu$-conditional law on $C(j,a)$ is supported on multi-player neighbors. Its mean lies in $H$ and its $r$ coordinate equals $G$ by (1). Since $H\cap Q=\varnothing$, its $t$ coordinate is strictly below $L$. Consequently
$$
 \mathbb E_\mu[t_e\mid C(i,a)]\ \le L
$$
for every nonempty player-action class, strictly when $i=j$. For $i\ne j$ this follows from (1) and the definition of $L$.

Multiply these inequalities by the nonnegative numbers $d_i(a)\mu(C(i,a))$ and sum. By (2) the weights sum to one and the left side sums to $\bar t$. The average condition gives $\bar t\ge L$, so equality holds. Every positive-weight class attains $L$. At any supported singleton, its own class has positive mass and its degree is exactly one by (2). Therefore the owner is some $i\ne j$ and $t_e=g_i=L=\bar t$. This proves the singleton equality required in Lemma 5.3 for every singleton used by $\mu$. Its mean is in $Q$, completing choice 3.

For any players having $s_i=0$, perturb their terminal rewards to $b_i+\delta\theta(f)$ and keep every live-stage payoff fixed. For $\delta\downarrow0$ the perturbed games have the same strategy space and satisfy the case already proved. Every profile, deviation, state and horizon has expected average payoff within $\delta\max_f|\theta(f)|$ of the original payoff. Take a convergent subsequence of the bounded equilibrium payoff vectors and call its limit $v$. For each $\varepsilon>0$, choose a member with both the perturbation bound and the payoff-vector distance at most $\varepsilon/4$, and take its $\varepsilon/4$-equilibrium witness. In the original game its payoff is within $3\varepsilon/4$ of $v$, and its maximal unilateral gain is at most $3\varepsilon/4$ for every horizon past the same threshold. From each absorbing initial state every profile pays the specified reward vector. Thus one profile suffices from all initial states. $\square$

This selection also applies to any particular exceptional tuple with several exceptional players who share the same terminal utility $\psi$ and the same local promise $G$, after positive affine normalization. Then every conditional exceptional action still yields mean $r=G$. When there are heterogeneous promises on both sides, a realizable discounted branch can defeat every such fixed-base selection; see [the four-player example](terminal-team-selection-obstruction.md).

**Verification and open dependency.** An independent reviewer reconstructed the opposed-slope argument and its perturbation proof, then found the extension to arbitrary $\psi$. The author of this note independently reconstructed the extension using (1)–(2). These are pen-and-paper arguments. The proof covers one live state. Repeated application across several interacting live states requires control of continuation rewards at returns.
