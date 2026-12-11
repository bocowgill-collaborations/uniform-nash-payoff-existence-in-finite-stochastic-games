# Uniform equilibria on an odd cycle of two-player roles

There are $n\ge3$ roles indexed modulo $n$, each containing two players called siblings. At each live date every player independently chooses quit or wait conditional on the public history. An all-wait date pays everyone $-1$ and repeats the state. The first nonempty coalition $J$ of quitters fixes the permanent payoff. A quitter earns zero. A waiting player of role $i$ earns
$$
 -{\bf1}_{\{\text{its sibling is in }J\}}
 +|J\cap\{\text{role }i+1\}|
 -c\,{\bf1}_{\{\text{both members of role }i-1\text{ are in }J\}},
 \qquad 0<c<1 .
$$
The three summands apply together on the same realized coalition. Terminal evaluation means the permanent prize on absorption and the live payoff on perpetual waiting. The finite-horizon evaluation is the expected stage average.

**Theorem.** For every $n\ge3$ this game has an $n$-phase uniform Nash equilibrium. The periodic calendar and its strict outsider incentives persist in a neighborhood admitting independent perturbations of every player's receipts on every quitting coalition. For odd $n$, every stationary product has terminal regret bounded below by a positive number depending only on the game. No sequence of stationary profiles implements a uniform Nash payoff with vanishing regret. For even $n$, the positive-hazard stationary terminal equilibria of the displayed game are exactly the two alternating pure products. Every sufficiently accurate ordinary equilibrium in the displayed game has an appreciable simultaneous quit, in the precise sense given below.

## The periodic calendar

Schedule the roles in descending cyclic order. At its own phase both members quit independently with probability $p\in(0,1)$. Everyone outside that role waits. Write $r=1-p$. A scheduled player's quit value is zero. Waiting against its sibling gives $-p+rW$, where $W$ is its value after no exercise on that date. Indifference therefore requires $W=p/r$ and its phase-start value is zero. The next phase $i-1$ contributes $-cp^2$. The last phase before its own turn, $i+1$, contributes $2p$ with zero continuation on returning to its own phase. Its probability of reaching that last phase from phase $i-1$ equals $r^{2(n-2)}$. Thus
$$
 W=-cp^2+2p r^{2(n-2)},\qquad \frac1r+cp=2r^{2(n-2)}.
$$
The left side in the second equation increases strictly from one to infinity while the right side decreases strictly from two to zero. This specifies $p$ uniquely. At every off-role phase its value is positive: it is $2p$ at $i+1$, positive after multiplying this number by the required neutral-phase survival factors, and $p/r$ at $i-1$. An off-role exercise pays zero. The honest values are the actual terminal expectations since survival over successive phases decays geometrically. The one-step inequalities iterate against all behavioral deviations, and every player still faces at least one rival hazard $p$ on every date. The expected absorption time is at most $1/p$ uniformly over unilateral deviations. Bounded receipts give $O(1/N)$ errors from replacing terminal evaluations by expected averages. This proves the full horizon-uniform payoff guarantee from the live state; absorbing starts have their own fixed rewards.

## Perturbing every coalition payoff independently

Give each individual $\ell$ a variable hazard $p_\ell$ on its own phase, keeping all unscheduled players waiting. If $\ell$ has sibling $m$, define its tentative value at its own phase to be its payoff from immediate exercise,
$$
 Q_\ell=(1-p_m)R_\ell^{\{\ell\}}+p_mR_\ell^{\{\ell,m\}}.
$$
Starting at that value, propagate the usual coalition-payoff recursion backward over the other $n-1$ phases to obtain its continuation $W_\ell$ right after waiting through its own phase. Its required indifference equation is
$$
 \frac{Q_\ell-p_m R_\ell^{\{m\}}}{1-p_m}-W_\ell=0 .
$$
The system is smooth in the hazards and in all pure coalition receipts near the solution above. At any interior zero it gives one consistent price at every phase for every player, and geometric survival identifies these prices with their true terminal expectations.

At the displayed game $Q_\ell$ is identically zero in the hazards. The two members of each role have identical $W_\ell$ even when within-role hazards differ: $W_\ell$ excludes their own phase, and every contributing outsider term involves symmetric probabilities of the other roles' actions. In the Jacobian, the subspace of antisymmetric within-role perturbations is invariant and has eigenvalue $-r^{-2}$. Indeed the sibling's hazard contributes $p_m/(1-p_m)$ and every other role's contribution has zero first variation along an antisymmetric pair at equal hazards.

On the subspace of equal hazards $p_i$ in each role, the equations are
$$
 F_i=\frac{p_i}{1-p_i}+c p_{i-1}^2
       -2p_{i+1}\prod_{k\ne i,i+1}(1-p_k)^2=0 .
$$
At the common root put $t=4p r^{2n-5}$. For an $n$th root of unity $z\ne1$ the eigenvalue on the vector $(z^i)_i$ is
$$
 (r^{-2}-t)+2cp z^{-1}-(2r^{2(n-2)}+t)z .
$$
Its imaginary part is $-(2cp+2r^{2(n-2)}+t)\operatorname{Im}z$, hence it is nonzero unless $z=-1$. For $z=-1$ it equals $r^{-2}+2r^{2(n-2)}-2cp=r^{-2}+r^{-1}-cp>0$. For $z=1$ differentiate $p[1/r+cp-2r^{2(n-2)}]$ at its positive root to get $p[r^{-2}+c+4(n-2)r^{2n-5}]>0$. Thus the full $2n$-variable Jacobian is invertible for either parity.

The implicit function theorem supplies nearby positive hazards for all independently perturbed coalition receipts. Each unscheduled player's strict preference to wait persists by continuity over the finite set of player-phase pairs. There is still a positive lower bound on the rival hazard every date. Consequently the perturbed calendar again gives exact terminal incentives and $O(1/N)$ horizon-uniform regret, even when players observe the full public history. This argument permits arbitrary bounded live payoffs for *existence of this calendar* since all such deviations absorb with uniformly bounded expected waiting. The nonstationarity and collision conclusions below use the displayed negative live flows or a sufficiently small payoff perturbation of the entire displayed table.

## Stationary products and parity

At a stationary product, denote the two hazards per role by $x_i,y_i$, put $d_i=x_i+y_i$, $t_i=x_i y_i$ and $D_i=d_{i+1}-c t_{i-1}$. For the first sibling the unconditional one-date rival-exit receipt from waiting is $D_i-y_i$; it is $D_i-x_i$ for the other. The immediate quit receipt is zero. If some rival hazard is positive, always waiting yields the former receipt divided by the positive rival-exit probability. The best-response payoff is the larger of the quit-now and always-wait receipts. If they coincide, either action is optimal at every live history. This follows from the one-state Bellman comparison or by conditioning on the first planned own quit date. At a positive-hazard stationary equilibrium, $x_i>0$ therefore forces $y_i\ge D_i$, and $x_i<1$ forces $y_i\le D_i$. These weak implications also hold for a sole volunteer since then its rival-exit receipt and $D_i$ are zero. Interchanging the siblings gives the analogous restrictions for $y_i$. If $x_i>y_i$, then $x_i>0$ and $y_i<1$ would force $y_i\ge D_i\ge x_i$. Thus $x_i=y_i=p_i$ in each role.

Whenever $p_i>0$ we now have $2p_{i+1}\le p_i+cp_{i-1}^2<2$. When $0<p_i<1$ the weak inequality is an equality. If every role is positive, summing would give $\sum_i p_i\le c\sum_i p_i^2<\sum_i p_i$. Hence at least one role is zero. At a zero role $2p_{i+1}\ge cp_{i-1}^2$, so a zero following a positive must be followed by a positive. A positive immediately before a zero must equal one, since an interior hazard there would equal $-cp_{i-1}^2$. A one must itself have a zero predecessor by the strict upper bound on the successor of any positive role. It follows that every positive run and every zero run has length one, and all positive roles have hazard one. This requires even $n$. Conversely, for even $n$ each alternating pure product satisfies the displayed comparisons and every individual has a rival exercising for certain. Both products are stationary uniform equilibria. The all-zero product is never an equilibrium of the displayed game since exercise improves $-1$ to zero.

We also rule out stationary approximation for odd $n$. Suppose a sequence of stationary products had terminal Nash regret tending to zero. After a subsequence the products converge. If the limit has positive total hazard, honest terminal values are continuous there. Each player's quit-now and wait-forever payoffs are likewise continuous whenever it has a positive rival hazard in the limit. Consequently the limit obeys the best-response signs above; a sole-volunteer coordinate satisfies the weak signs automatically. This contradicts the parity conclusion.

If total hazard tends to zero, discard all-zero profiles and pass to limiting singleton shares $\theta_\ell$, with sum one. The fraction of collisions conditional on exit vanishes by independence. Honest limiting payoff to sibling $\ell$ in role $i$ is $v_\ell=q_{i+1}-\theta_m$, where $m$ is its sibling and $q_i$ is its role's total share. Immediate exercise ensures $v_\ell\ge0$. A single player cannot have share one, since its sibling would earn $-1$. Thus every player has positive limiting rival share. If $\theta_\ell>0$, refusing all own exercises changes the limiting terminal receipt to $v_\ell/(1-\theta_\ell)$, since the omitted own singleton paid zero. Vanishing regret forces $v_\ell=0$. In a role with positive share both siblings must then have positive share: if $\theta_\ell>0$ and $\theta_m=0$, contact gives $q_{i+1}=0$ and hence $v_m=-\theta_\ell<0$. Contact for both siblings now gives $\theta_\ell=\theta_m=q_{i+1}$ and $q_i=2q_{i+1}>0$. Propagation around the cycle is impossible. This excludes the small-hazard sequence.

It follows by contradiction that terminal regret of every stationary product is bounded below by a common positive constant for odd $n$. A fixed profile uniform over all sufficiently large horizons also bounds its terminal regret at the same accuracy: for each fixed behavioral deviation the expected average converges by bounded convergence to its terminal evaluation, including perpetual waiting. Independent payoff perturbations of size $\eta$ change every honest or deviating terminal receipt by at most $\eta$. Thus the positive stationary regret gap persists in a neighborhood.

## Simultaneous quitting

The singleton matrix $A$ harms each quitter's sibling by one and awards one to both members of the preceding role. Other singleton receipts are zero. The limiting-share proof establishes the $R_0$ property: the only nonnegative $z$ with $Az\ge0$ and $z_\ell(Az)_\ell=0$ for all $\ell$ is zero, by normalizing a prospective nonzero $z$ to $\theta$. One can also directly exclude a bounded continuation path $v'=v-Aq$ with $v\ge0$, $q$ on the simplex and $q_\ell v_\ell=0$. For the two siblings, $D=v_{i1}-v_{i2}$ satisfies $D'=D-(q_{i1}-q_{i2})$. On a positive component $q_{i1}=0$ almost everywhere, so $D'\ge D$, incompatible with future boundedness; apply the same argument to $-D$. Hence the stocks and rates of each pair coincide. On the positive-rate set of any role its common stock is zero and has derivative zero almost everywhere there. Its positive total rate must therefore halve at its successor, which again cannot persist around a cycle.

The [simultaneous-quitting theorem](necessary-simultaneous-quits.md) applies. Its harmful cycles are the sibling pairs, all other inter-role singleton receipts are nonnegative and common in sign within the receiving pair, every quitter receives zero, and live payoffs are negative. Hence for some $\varepsilon_0,\delta>0$ every terminal $\varepsilon_0$-Nash profile has a date on which the unconditional probability of *first* absorption by at least two players is at least $\delta$. This includes uniform equilibria of that accuracy. Because perturbing receipts does not change the action and exit laws of a given profile, every sufficiently accurate terminal equilibrium of every sufficiently close table also satisfies the displayed game's $\varepsilon_0$ test and the same collision conclusion.

The earlier [three-group construction](three-harm-cycles-calendar.md) allows groups of arbitrary size and a different range of collision tables. Its two-member, three-group case overlaps with this example. Here an explicit table works for any cycle length, the odd-cycle stationary obstruction is proved, and the Jacobian proves persistence under unrestricted small perturbations of all coalition receipts. This is a paper proof. It does not resolve the unrestricted uniform equilibrium existence problem.
