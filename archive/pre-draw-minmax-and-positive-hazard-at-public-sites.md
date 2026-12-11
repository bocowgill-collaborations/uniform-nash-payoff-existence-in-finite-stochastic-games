# Before and after a public draw of the next live site

In a finite stochastic game, suppose that after each surviving date the next live decision site is sampled independently from the same full-support law $\rho$. The current site $s$ is public before moves. At a product at that site, let $h_s$ be the probability of absorption, $B_{i,s}$ the unconditioned permanent-payoff contribution, and $g_{i,s}$ the current-stage expected reward. All may depend on the site and action tuple. There is also a true permanent payoff vector at each terminal state. The statements below use independent behavioral strategies and allow deviations to observe every public site, action and transition.

## Pre-draw minmax

For a fixed player $i$, an auxiliary game has one live state. On each live date each player chooses a complete table of actions for all sites. Its expected current reward, absorption probability and joint terminal law are the $\rho$-averages of the corresponding table entries. Write $m_i(s)$ for the physical upper minmax conditional on the initial site and $\overline m_i$ for the upper minmax of this auxiliary game. Then
$$
                     \overline m_i=\sum_s \rho_s m_i(s).
$$
This is a statement about payoffs. It does not identify equilibria of the two extensive games: the auxiliary game can reveal table entries at sites that were not drawn.

For discount weight $\lambda$, define
$$
 T_{s,\lambda}(p,a;u)=\lambda g_{i,s}(p,a)+(1-\lambda)\big[B_{i,s}(p,a)+(1-h_s(p,a))u\big],
$$
where $p$ is an independent product of the other players' site marginals and $a$ is an action of $i$. At any current site, the discounted upper minmax satisfies the Bellman equation with right side $\min_p\max_a T_{s,\lambda}(p,a;u)$, where $u$ is the mean of the site-specific discounted minmax values. This follows directly by discounted finite backward induction: the opponents can choose a minimizing product separately after each public history, the maximizing player can reply to each such product, and the bounded continuation operator is a contraction. The same induction applies in the table game. Its scalar Bellman operator at $u$ is
$$
 \min_{\text{independent rival tables}}\max_{f_i}\sum_s \rho_s T_{s,\lambda}(p_s,f_i(s);u)
       =\sum_s \rho_s\min_{p_s}\max_{a_s} T_{s,\lambda}(p_s,a_s;u).
$$
The terminal conditional means depend only on the site marginals, a pure maximizing table may choose each entry separately, and any collection of sitewise rival products is attainable by independent rival tables (players may sample their entries independently). The fixed points therefore agree at every discount. Discounted upper minmax convergence in both finite games gives the identity. [Neyman, Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

Consequently, after an alarm on a surviving date which is determined independently of the *next* site conditional on the current date's actions and survival, the designated actor can be punished at expected value at most $\overline m_i$ plus arbitrarily small uniform tolerance. Once the next site is sampled, use that site's true upper-minmax punishment. The next site is public before the punished player acts.

## Positive limiting hazard

Let $x_s$ be independent actual products at each site. Write $h=\sum_s\rho_s h_s(x_s)>0$, and $G_i=\sum_s\rho_s B_{i,s}(x_s)/h$. Suppose $G_i\ge\overline m_i$. Suppose also that for every complete pure action table of player $i$ against the actual stationary rivals,
$$
 \sum_s\rho_s[B_{i,s}(a_s,x_{-i,s})-h_s(a_s,x_{-i,s})G_i]\le0.       \tag{1}
$$
These are precisely the physical one-step inequalities in the positive-hazard limiting branch of a table-price argument. Write
$$
 k_{i,s}=B_{i,s}(x_s)-h_s(x_s)G_i,\qquad W_i(s)=G_i+k_{i,s}.
$$
Then $\sum_s\rho_s k_{i,s}=0$. Test (1) by the mixed table that plays $a$ at $s$ and the honest marginal at all other sites. Subtract the zero honest mean. At every site and every own action,
$$
 B_{i,s}(a)+(1-h_s(a))G_i\le W_i(s),
$$
and equality holds at each action in honest support by averaging at that same site. This inequality is important when a player can wait for a favorable site before exiting. The actuarial value $G_i$ before a draw need not equal the value $W_i(s)$ once the initial site is specified.

**Physical conclusion.** $W$ is a uniform Nash payoff field. Repeat the products for a fixed finite number $T$ of dates, stopping on genuine absorption or the public live deadline. On the latter temporarily price continuation at the scalar $\overline m_i$. At each visited site, the expected price after the action, valuing the next site at $W_i$ on survival and a terminal at its true receipt, is at most $W_i$ at the current site. This holds conditional on every history and the deviator's actual next action. Summing across the bounded test gives a terminal payoff at most $W_i(s)$ for any unilateral strategy: at the live deadline substitution of $\overline m_i\le G_i$ can only decrease the pre-draw continuation price. For the honest profile the equalities hold before substitution and failure to absorb by $T$ has probability at most $(1-h)^{T-1}$ uniformly over the initial site. Its expected provisional payoff converges to $W_i(s)$. The [finite public identification and timeout transfer](minmax-timeout.md) assigns a player to blame on the rare live event. Its guarantee permits the game's fresh public chance moves as well as independent behavioral action draws. Apply it for each specified first site to the history through survival at date $T$, before the following site's draw. Use the true site-specific punishment at that next independent site. Fixed $T$, then a common sufficiently large physical horizon, gives the two original inequalities, including every deviation and all live starting sites. The finitely many public starts can be combined by conditioning on the observed initial site. Initially terminal states pay their permanent vector.

## Starting a safe limiting construction at a specified site

Suppose a different branch has supplied physical uniform approximate equilibria *from a pre-draw start* approaching a single payoff $r$. Suppose a safe limiting product $x$ is given and
$$
 B_{i,s}(a,x_{-i,s})+(1-h_s(a,x_{-i,s}))\overline m_i \le r_i
 \qquad\text{for all }s,i,a .                                            \tag{2}
$$
Then the constant live field $r_i(s)=r_i$ is physically uniform from every initial site. On the first date at announced site $s$, play $x_s$. On surviving off-support actions punish the actor on the next independent draw. After supported actions restart the chosen physical pre-draw witness. Every joint support tuple is safe since $\rho$ has full support. Following the first date as prescribed therefore yields the limiting $r$, and any supported override can alter only the bounded first-date flow. A first off-support action is capped by (2) and the pre-draw punishment bound. The remainder of any deviation in a supported branch is covered by the uniform physical pre-draw hypothesis, which concerns actual observed sites. In particular, if pre-draw clipped probes give $\sum_s\rho_s[B_{i,s}(a_s)-h_s(a_s)G_i]\le0$ at the safe baseline with $G_i\ge\overline m_i$ and $r_i\ge G_i$, the probe changing just one site isolates its term since $h_s(x_s)=B_{i,s}(x_s)=0$ at all sites. This gives (2). General equilibrium transfer still requires a **physical** pre-draw construction in the vanishing-hazard branches; table minmax equality by itself does not supply that strategy.

These are paper proofs. They require no computation or Lean replay.
