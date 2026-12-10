# Uniform Nash equilibrium at the security level of an independently randomizing team

Consider a finite stochastic game with public states and simultaneous publicly observed actions. Each member of a nonempty team $I$ receives a common scalar stage reward $g$, and a single opponent receives $-g$. Individual positive affine transformations of these payoffs are allowed. Let $U_N(s,x,y)$ be the team's expected average payoff from start $s$, where the team profile $x=(x_i)_{i\in I}$ uses independent behavioral strategies and the singleton uses $y$. Normalize $|g|\le1$.

**Theorem.** Suppose all live states pay zero and every absorbing state pays the team a constant of the same weak sign, either all nonnegative or all nonpositive. Then the team security payoff $m(s)$, assigned with a minus sign to the singleton, is a uniform Nash equilibrium payoff. This holds for arbitrarily many interacting live states and arbitrary finite actions and transitions. Every accuracy uses one profile for all sufficiently large horizons, all starts, and all unilateral behavioral deviations. The proof uses no common randomization device and no assumption of subgame perfection.

More generally, the same conclusion holds for a given initial state if the expected averages $U_N(s,\rho)$ are nondecreasing in $N$ for every full profile $\rho$, or if they are all nonincreasing. The direction of monotonicity must be common to the profiles from that start.

## Security and the finite-horizon lemma

The team security $m(s)$ is the negative of the singleton's uniform upper minmax for its own payoff $-g$. Fix $s$ and $0<\eta<1$. Neyman's uniform upper-minmax theorem supplies a single product profile $x$ and $N_0$ such that
$$
             U_N(s,x,y)\ge m(s)-\eta
             \quad\text{for all }y,\ N\ge N_0 .
$$
The finite-horizon security quantities
$$
              V_N(s)=\max_{z\ {\rm product}}\min_y U_N(s,z,y)
$$
converge to $m(s)$ by the two response bounds in the same theorem. Increasing $N_0$ gives $V_N(s)\le m(s)+\eta$ for every $N\ge N_0$. Here taking the product over players is essential; the argument uses the uniform upper minmax of one physical player against the other players' independent strategies. [Neyman, *Stochastic Games: Existence of the MinMax*, §1.1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

**Lemma.** For any such $N$ there is a singleton response $y_N$ satisfying
$$
      U_N(s,d_i,x_{-i},y_N)\le m(s)+4\sqrt{\eta}
            \qquad\text{for every }i\in I\text{ and every }d_i .
      \tag{1}
$$
The team profile $x$ here is the same for every $N$.

**Proof.** Work in the finite $N$-stage strategic form. Give a maximizing tester the pure choices $(i,d_i)$ of a team member and a complete pure deviation plan for that member. The singleton chooses any pure full opponent plan. The tester's payoff uses $d_i$, the other team members' fixed independent strategies and the singleton's plan. Fix a distribution for the tester, write $\alpha_i$ for its probability of picking $i$, and let $d_i$ now denote its conditional mixed plan whenever $\alpha_i>0$.

Perturb the team independently. Each member $i$ switches to $d_i$ with probability $t\alpha_i$, and otherwise uses its original strategy, where $0<t\le1$. The resulting product of mixed full plans is realization-equivalent to product behavioral strategies by perfect recall. In particular a singleton observing past actions gets exactly the same distribution of histories under either realization. No player observes another player's switch coin.

Compare this team to the auxiliary lottery using $x$ with probability $1-t$ and exactly one tester-selected deviation with probability $t$. The actual independent switches have probability $t\alpha_i\prod_{k\ne i}(1-t\alpha_k)$ of selecting $i$ alone. They have probability at least $1-t$ of making no switch. The total mass missing from the lone-switch outcomes is at most
$$
      \sum_i t\alpha_i\sum_{k\ne i}t\alpha_k\le t^2 .
$$
This bounds the total variation distance between the two switch patterns, including patterns with multiple switches. Therefore, uniformly over singleton strategies, the independent product's payoff differs by at most $2t^2$ from
$$
            (1-t)U_N(s,x,y)+t\sum_i\alpha_i U_N(s,d_i,x_{-i},y).
$$
Since the independent product is a feasible team strategy, some $y$ holds its payoff to at most $V_N(s)$. Against this $y$, the first term uses $U_N(s,x,y)\ge m(s)-\eta$. Rearranging gives
$$
     \sum_i\alpha_i U_N(s,d_i,x_{-i},y)
        \le m(s)+\frac{(2-t)\eta}{t}+2t .
$$
Take $t=\sqrt\eta$. The upper bound is independent of the tester distribution. The finite zero-sum minimax theorem gives a single mixed singleton plan $y_N$ satisfying (1) against every pure tester choice. Realization equivalence converts it to a behavioral strategy; mixing the pure deviations covers all behavioral deviations. $\square$

The exact finite normal-form existence of team-maxmin equilibria was proved by von Stengel and Koller. The perturbation estimate allows the prescribed $x$ to be uniformly near-optimal, rather than exactly optimal for the finite strategic form at a given horizon. [von Stengel and Koller, *Team-Maxmin Equilibria*](https://ai.stanford.edu/~koller/Papers/vonStengel%2BKoller%3AGEB97.pdf)

## One response for all horizons

Let $Y$ be the compact product of the singleton's mixed-action simplexes over all public histories. For $K\ge1$ let $F_K\subseteq Y$ be the set of responses satisfying (1) at horizon $K$. It is closed because each finite-horizon expected payoff is continuous in the finitely many singleton coordinates up to $K$, and taking the intersection over admissible deviations preserves closedness. A finite plan can be extended arbitrarily to an infinite behavioral strategy.

If $U_K\le U_N$ at each fixed full profile whenever $K\le N$, then $F_N\subseteq F_K$. To see this for an arbitrary $K$-stage deviation, extend it to an $N$-stage deviation before applying the inequality. Every $F_N$ for $N\ge N_0$ is nonempty by the lemma. Compactness supplies one $y$ in their intersection. If $U_K\ge U_N$ instead, then any $y\in F_{N_0}$ already belongs to every $F_N$, $N\ge N_0$.

For a nonnegative recursive scalar reward, on each realized play the running average is zero until absorption and then increases to the nonnegative terminal scalar; plays that never absorb have constant zero average. Thus the first case applies. For nonpositive terminal scalar rewards the averages decrease and the second case applies. The statements remain true after any common constant is added to the scalar stage reward.

Against the resulting singleton $y$, the honest scalar payoff lies in $[m(s)-\eta,m(s)+4\sqrt\eta]$, since following $x_i$ is itself an admissible tester choice. By (1) every unilateral team deviation gains at most $4\sqrt\eta+\eta$. For the singleton, Neyman's team guarantee gives $U_N(s,x,y')\ge m(s)-\eta$ for every deviating $y'$, so its gain for $-g$ is also at most $4\sqrt\eta+\eta$. Take $\eta$ sufficiently small for the requested accuracy. Run this construction separately at the finitely many starts. Condition the policies on the publicly recorded initial state and take the largest threshold. This is a single behavioral profile satisfying the FC quantifiers. $\square$

An approximately monotone version follows from the same proof. Suppose $U_K(s,\rho)\le U_N(s,\rho)+b(K)$ for every full profile and every $N\ge K$, where $b(K)\to0$. For each finite list of horizons take $N$ beyond its maximum. The response $y_N$ satisfies all their closed upper bounds with the added errors $b(K)$, giving the finite intersection property. Compactness yields a simultaneous response, and the error vanishes at large horizons. Reversing the inequality with $U_N\le U_K+b(K)$ uses one sufficiently large starting horizon. The bound $b(K)$ must hold uniformly over profiles.

## Remaining obstacle

In a game with both positive and negative absorbing rewards, postponing an adverse absorption can make a short-horizon average higher than a later one, while postponing a favorable absorption can make it lower. Neither compactness argument automatically yields the all-horizon response. Equation (1) still supplies the same team profile across horizons, but the singleton responses can depend on $N$. The same difficulty persists with unrestricted live rewards. Brice et al. study limit-sure team reachability and safety with independent randomization, a security question that does not by itself address the deviations of individual teammates at a full range of security levels. [Brice et al., *Limit-sure Winning in Team Games without Shared Randomness*, §1](https://arxiv.org/abs/2610.13569)

**Verification.** An independent reviewer reconstructed the finite-plan perturbation bound, both monotonicity arguments, and the assembly over initial states. This is a paper proof. No Lean or build job was started.

## Stationary team strategies in the recursive cases

In both one-sign cases the team's uniform security witness can be chosen stationary. For nonnegative terminal rewards, fix a small $\lambda>0$ and let $x^\lambda(s)$ maximize the discounted scalar security Bellman expression over product mixed actions at each state. The singleton upper-minmax recursion with signs reversed gives these selectors, and the corresponding discounted security value $v_\lambda$ converges to $m$. Repeated application of the Bellman inequality shows the stationary team secures $v_\lambda(s)$ against all behavioral singleton strategies under the normalized $\lambda$-discounted evaluation. Along every path the stage reward sequence $r_t$ is nondecreasing in $[0,1]$, so its normalized discounted sum is at most $r_T+(1-\lambda)^T$. It follows that under the same stationary team, $\mathbb E r_T\ge v_\lambda(s)-(1-\lambda)^T$ for all singleton behaviors. For every $N\ge T$, $\mathbb E\gamma^N\ge (1-T/N)\mathbb E r_T$. Taking first $\lambda$ small, then $T$ large, then every $N$ sufficiently large gives the required uniform lower bound with this one stationary team strategy. [Neyman, minmax Bellman operator and finite-game convergence](https://ratio.huji.ac.il/files/dp295.pdf)

For nonpositive terminal rewards, let the discount tend to zero in the same Bellman recursion. Uniform convergence on the finite state set gives $m(s)=\max_{x\ {\rm product}}\min_y \mathbb E[m(S')\mid s,x,y]$. Choose a stationary maximizing selector. Against all singleton behaviors $m(S_t)$ is a bounded submartingale. At every date the physical team reward is at least $m(S_t)$: it is zero at a live state, where $m\le0$, and equals $m$ at an absorbing state. Therefore this selector secures at least $m(s)$ in every finite horizon. The stationary team strategy in either case may be used in the finite-horizon lemma and compactness proof above. The singleton strategy constructed there may depend on public history.
