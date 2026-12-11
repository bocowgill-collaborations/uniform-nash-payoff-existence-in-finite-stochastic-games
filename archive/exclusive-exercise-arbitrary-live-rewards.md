# Uniform Nash payoffs with exclusive exercise rights and arbitrary live rewards

Fix a finite simultaneous-move stochastic game with public states and actions and independent behavioral strategies. At every live state all players have nonempty safe action sets. Every all-safe tuple stays within the live states. At most one player at that state has additional actions, called exercise actions. Each guarantees absorption, with an arbitrary permanent prize vector depending on the entire simultaneous tuple and on the physical transition. The owner and its exercise menu may change with the state; some states may have no owner. The safe stage rewards and transition probabilities are arbitrary functions of all current actions. There is a finite bound $K$ on the expected hitting time of each live state from every live state under **every** safe joint policy. Increase $K$ to cover positive return times as well. This is a communicating class that cannot be split by strategic safe play. Chance is optional.

**Theorem.** Every such game has a uniform Nash payoff in the original behavioral strategy class. One profile per accuracy works from all initial states, at all sufficiently long horizons, against all unilateral behavioral deviations. The honest target can be selected independently of accuracy. In particular the live payoffs need not be constant or have policy-independent means. Only the permanent receipts after an exercise matter on the terminating date up to an $O(1/N)$ error, so we use those receipts beginning on that date.

The proof uses finite Nash and Kakutani fixed points, finite-state Markov chains and discounted MDPs, strict finite-dimensional separation, bounded martingale estimates, and the independent-opponent uniform upper minmax. Write $m_i(s)$ for that physical minmax. It is the limit of the discounted upper minmax values, and one strategy profile of the other players enforces it within any given positive error at every sufficiently long horizon. Finite states permit common thresholds. The rivals randomize independently conditional on public history. [Neyman, §1.1 and Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf)

## 1. Cash caps and the first solved state

Use the finite auxiliary exercise games in the [initial exclusive-exercise proof](exclusive-exercise-with-strategic-selectors.md#an-actual-terminal-payoff-for-each-owner). For each owner $i$ they provide rival safe selectors at every site of $i$ against which its largest expected cash reward over all its sites and labels is $c_i$. At a used site $z_i$ it can cash for $c_i$ with every rival a safe best reply for that conditional terminal game. These selector products can be prescribed simultaneously at all sites because the exercise owner is unique at each one. Call the resulting safe baseline $x^0$. For players with no exercise rights use $c_i=-\infty$ just in comparisons.

For every pair of live states,

$$
m_i(s)\le\max\{c_i,m_i(t)\}.
$$

Rivals follow the cap selectors while travelling to $t$, then start a uniform punishment there. An early cash by $i$ pays at most $c_i$. Expected travel until that cash or arrival is uniformly bounded by coupling up to arrival to a safe path. Live payoffs cost $O(K/N)$, and a short remaining punishment horizon costs at most its length times a bounded range divided by $N$. Take the physical minmax limit. If $m_i(t)\le c_i$ anywhere for an exercising player, then $m_i(s)\le c_i$ everywhere. Prescribe the conditional cash equilibrium at $z_i$, and punish $i$ at the actual successor state if it refuses. This solves $z_i$. Freezing that solution as a terminal mark and using the [proper stopped-game propagation](exclusive-exercise-with-strategic-selectors.md#propagation-from-one-solved-state) solves all starts. In that proof the expected time to any cash or arrival at $z_i$ is uniformly bounded even under joint deviations. Bounded live rewards contribute only a vanishing term.

Henceforth all live minmaxs for each player are the same number $m_i$, and $m_i>c_i$ for each owner. For nonowners the same constancy follows by travel alone.

## 2. A fixed point of safe policies and terminal selectors

Fix $e>0$. Let $x_i(s)$ be a stationary safe action distribution and let $y_s$ be a distribution on the cash actions of the owner at an owned state $s$. Write $G_i(x)$ for the mean safe reward under $x$. Its invariant distribution is unique with full support by the hitting assumption, so this mean is independent of the live start and depends continuously on $x$. Let $R_i^s(x,y_s)$ be the expected terminal reward if the owner at $s$ uses $y_s$ while every other player uses its safe marginal there. Write $D_i$ for the largest actual mean cash receipt for owner $i$ over all its sites and its cash labels against $x_{-i}$, and use $-\infty$ for nonowners.

There exists a product $(x,y)$ with these two properties:

1. Each $y_s$ maximizes its owner's cash reward against the other players' current safe selectors.
2. Each $x_i$ maximizes $G_i$ against $x_{-i}$ subject to $R_i^s\ge m_i-e$ at every site owned by another player, using the given $y_s$ there.

At each such site some pure safe response of $i$ gets at least $m_i$: its opponents can cash with those specified marginals from the current starting state, and then that one move is the entirety of its best response. The constraint is linear in $i$'s local marginal and has a point with slack at least $e$. The nonempty compact feasible sets are Cartesian products of polytopes; each constraint is imposed at a different state. They vary continuously as correspondences. For lower hemicontinuity, move an arbitrarily small distance towards the local strict point before perturbing the other marginals. For the mean-payoff maximization the maximizers have a closed graph by this continuity and continuity of $G_i$.

For clarity the optimal stationary marginals have convex values despite the dependence of state frequencies on actions. Against fixed opponents the individual problem is a finite-state MDP whose admissible mixed actions are these local polytopes. Their finitely many vertices serve as actions. A stationary average optimal policy and a bias $b$ for a constant scalar gain $g$ satisfy $g+b(s)=\max_a[w(s,a)+P_a b]$. To derive this equation, fix a deterministic discounted-optimal vertex policy along a sequence of discounts tending to zero; for that fixed irreducible chain its unnormalized discounted value is $g/(1-\beta)+b+o(1)$ as the discount factor $\beta\uparrow1$, by the finite Markov resolvent. Pass its optimality equations to the limit. A stationary policy is optimal if and only if its local choices have zero Bellman slack everywhere: the invariant distribution has strictly positive mass on each state. The maximizers are therefore a product of convex local faces. Cash-label maximization also has convex nonempty values and closed graph. Kakutani on the finite product of simplices proves existence of $(x,y)$.

## 3. The occupation comparison

Fix a player $i$ for whom $D_i<m_i$. We prove that the safe payoff maximized in step 2 is at least $m_i$. Freeze all other players' safe marginals and their cash distributions. Let $\mu(s,a)$ range over balanced, nonnegative, unit-mass occupations of player $i$'s safe MDP. All these occupations have $\mu_s=\sum_a\mu(s,a)>0$. Indeed normalizing their actions on positive states and completing elsewhere gives a stationary policy with that invariant distribution, and all its states communicate. Let $w_i(s,a)$ denote the expected safe reward there and $r_i^s(a)$ the expected cash reward at a rival-owned site with $i$'s indicated safe action. Put

$$
G(\mu)=\sum_{s,a}\mu(s,a)w_i(s,a),\qquad
Z_s(\mu)=\sum_a\mu(s,a)(r_i^s(a)-m_i)
$$

for each rival-owned site $s$. The goal is a single $\mu$ with $G(\mu)\ge m_i$ and all $Z_s(\mu)\ge0$.

For arbitrary nonnegative finite prices $k_s$ at rival-owned sites, set $k_s=0$ elsewhere. In the physical game let the other owner at $s$ cash with probability $\lambda k_s$ using $y_s$, conditional on being there. With the remaining probability that owner plays its fixed safe marginal. Use sufficiently small discount weights $\lambda>0$. Only one player's move is changed per state, so this is a genuine independent stationary profile. For a fixed deterministic safe reply by $i$, write $P,w,r$ for the resulting safe kernel, safe reward and expected prize at the possible rival stops. Its normalized discounted value obeys

$$
V_\lambda(s)=(1-\lambda k_s)[\lambda w(s)+(1-\lambda)(PV_\lambda)(s)]+\lambda k_s r(s).
$$

Every accumulation vector is harmonic for $P$, hence constant by irreducibility. Multiply the displayed equation by the invariant distribution of $P$, sum, divide by $\lambda$, and pass to any such limit. For the associated occupation $\mu$ the resulting unique constant is

$$
A(\mu)=\frac{G(\mu)+\sum_s k_s\sum_a\mu(s,a)r_i^s(a)}{1+\sum_s k_s\mu_s}.
$$

The optimal safe-only discounted reply is deterministic stationary. There are finitely many such policies, so its value converges, at every state, to the same maximum $A_*$ of these constants. Restoring $i$'s own exercise alternatives cannot increase its limiting best reply beyond $\max(D_i,A_*)$. In fact, adding $(D_i-\min_s V^{\rm safe}_\lambda(s))_+$ to the safe optimal vector gives a supersolution at all states. Own cash has value at most $D_i$ since no rival can cash there; continuation weights on safe rows are at most $1-\lambda$. For a nonowner the safe value is already the full best reply.

The physical discounted upper minmax is at most that best reply. Since its limit is $m_i>D_i$, we have $A_*\ge m_i$. Clearing the positive denominator yields

$$
\max_\mu\left[G(\mu)-m_i+\sum_s k_s Z_s(\mu)\right]\ge0
\qquad\text{for every }k\ge0.
$$

The image of the occupation polytope under $(G-m_i,(Z_s)_s)$ is convex and compact. If disjoint from the closed nonnegative orthant, it has a strictly negative maximum under some nonzero nonnegative linear form. A positive coefficient on the first coordinate contradicts the last inequality after rescaling. A zero first coefficient gives the same contradiction by perturbing it to a small positive number, since the image is bounded. The desired occupation exists. Its normalized local policy meets every terminal constraint even at level $m_i$, so the maximizing choice at the fixed point has $G_i(x)\ge m_i$. This argument uses the unnormalized state masses in the price terms; conditioning terminal receipts without those factors does not give the discounted comparison.

## 4. Physical implementation when no owner has an affordable cash

If every $D_i<m_i$, use $x$ on the safe path. All $G_i=G_i(x)$ are at least $m_i$ by step 3. For its irreducible safe chain choose biases $b_i$ with $G_i+b_i=g_i(x)+P_x b_i$. For a safe action $a$ of $i$ at $s$, its publicly calculable score is

$$
z_i(s,a)=g_i(s,a,x_{-i})-G_i+P_{a,x_{-i}}b_i-b_i(s).
$$

At each state the conditional mean under the prescribed marginal is zero. Monitor the partial sums of each player's own safe scores. After the first score sum above $B+\eta t$ at a safe date $t$, assign a player attaining the crossing (break ties deterministically) and start its uniform physical minmax punishment at the actual successor. For each prescribed actor its score before a first alarm or exercise is a bounded martingale difference even when another player changes the state distribution: it depends only on the current state and that actor's own action. On a date of unilateral cash, the monitoring calculation may sample honest safe actions before termination and disregard that final test. Under unilateral safe actions or cash decisions of the deviator, current honest actions are independent of the deviator's current draw. A bounded-difference exponential martingale, or a union bound using Azuma at each date, makes the probability that any honest player's score ever crosses arbitrarily small for fixed $\eta>0$ and large $B$. This holds under honesty and under every single deviation.

Against a deviator $i$, prior to a first alarm or cash, the expected safe payoff excess over $G_i$ equals its expected cumulative scores up to that stop, plus a telescoping bias difference bounded by $\operatorname{osc} b_i$. This follows by conditioning on its own action before the others' draws and including the safe date that triggers an alarm. The stopped score sum through $N$ is at most $B+\eta N+\max|z_i|$. A unilateral cash pays at most $D_i\le G_i$ in conditional expectation. A correctly assigned punishment pays at most $m_i$ plus arbitrarily small error in long residuals; the finitely bounded short residuals cost $O(H/N)$ with a fixed threshold $H$. Wrong alarms cost only the bounded range times their small probability. Honest averages under the unmonitored $x$ tend uniformly to $G$ by the same bias identity, and rare honest alarms change them only by their probability times the range. These estimates give the required all-horizon profile.

## 5. Physical implementation of a terminal contact

If some $D_j\ge m_j$, let $s_*$ be one of its maximizing sites and put $v_i=R_i^{s_*}(x,y_{s_*})$. Then $v_j=D_j\ge m_j$ and $v_i\ge m_i-e$ for every other player. We implement this vector to error $O(e)$ plus arbitrarily small additional slack. At all other sites use the baseline $x^0$ from step 1. At $s_*$ use the selected safe marginals $x$ and let $j$ cash independently with probability $h$ on each visit, playing $y_{s_*}$ conditional on cash. After $L=\lceil h^{-1}\log(1/h)\rceil$ survived target trials punish $j$. Monitor the nonowners of this site only at the target trials. On a surviving trial sum each such player's score

$$
z_i(a_i)=r_i^{s_*}(a_i)-v_i.
$$

Here the expectation defining $r_i^{s_*}$ fixes the other selectors and the cash-label distribution irrespective of whether the actual trial succeeds. On the first survived trial where a cumulative score exceeds $B=h^{-3/4}$, punish a player crossing the threshold. Prioritize this alarm over timeout at the last trial. All tests, trials and punishments use only the observed play and ordinary simultaneous moves.

For an honest selector the score remains centered even conditional on a survived target trial under any single opponent deviation. The available number of trials is at most $L$; the probability that any honest selector crosses is $O(L/B^2)=o(1)$ by the stopped martingale maximal inequality. For fixed $h$, the expected time until first exercise, alarm or timeout is bounded by $O(KL)$ uniformly under all deviations. Extend play safely up to each next target by coupling until the first exit. Each inter-visit time has conditional mean bounded by $K$ under that extension. An early exercise costs at most one extra date. If $j$ is honest, the chance of reaching timeout is at most $(1-h)^L$; it may be large when $j$ deviates, which is why timeout is assigned to $j$.

For $j$ itself, every early exercise at $s_*$ pays at most $v_j$ and any own exercise outside the target pays at most $c_j<m_j$. On a timeout its actual punishment pays at most $m_j$ plus slack. An erroneous selector alarm costs only $o(1)$ times the range. Finite travel delays contribute $O(KL/N)$ to normalized payoffs even if $j$ never exercises. Thus $j$ cannot profit by withholding its attempts or changing its route or cash label.

For a different deviator $i$, any own exercise before a target cash takes place away from $s_*$, and pays at most $c_i<m_i\le v_i+e$. For a nonowner there is no such move. At $s_*$ it can change its safe selector. The expected excess above $v_i$ contributed by a target cash is bounded by $h(B+\max|z_i|)/(1-h)$. To see this for the undiscounted terminating outcome, at every reached trial condition on the past and $i$'s action before the independent current owner draw. An honest cash contributes expected excess $h z_i(a_i)$; the same score on a survived trial contributes expectation $(1-h)z_i(a_i)$. Sum over the at most $L$ trials. The cumulative realized score on survived trials never exceeds $B+\max|z_i|$, including any last crossing. A correctly assigned alarm invokes $m_i\le v_i+e$; wrong alarms and timeout for this deviation have combined probability $o(1)$. For the physical horizon comparison first replace pretermination flow by its terminal accounting at a cost $O(KL/N)$: the fraction of dates before the random stop has this expected upper bound, including the event of a stop beyond $N$. Use the genuine uniform punishment at the observed successor for any correctly assigned label; short residuals cost $O(H/N)$. All comparisons hold for every unilateral deviation, including horizon-dependent ones. Under honesty target cash has its prescribed mean at every attempted visit, and timeout and honest alarms are rare, so actual honest averages are within $o_h(1)+O((KL+H)/N)$ of $v$.

Along $e\downarrow0$ take a subsequence of the resulting bounded payoff vectors or fields converging to one target. Select one index, all profiles, and one maximum threshold for each requested tolerance. In the contact branch choose $h$ after $e$ and then the horizon threshold. In the safe branch choose $\eta,B$ and punishment accuracies before the horizon threshold. This restores exactly the FC quantifiers. All absorbing starts receive their given prizes.

**Scope.** This theorem permits simultaneously strategic live payoffs, transition control, and prize selection by every participant. It assumes exclusive power to cause absorption at each state and uniform reachability during safe play. If two players can exercise at the same state, the pricing hazards cease to be disjoint, and a player may join another's certain cash. If a coalition of safe controls can keep play in a smaller class, the constant-floor and positive-occupation-mass arguments require replacement. Both occur in the general FC problem. The proof is on paper and its minmax, separation, fixed point, and monitoring steps were independently reconstructed. [Lean](rare-hazard-accounting-verification.md) verifies the invariant-measure accounting and its limit conditional on coordinatewise convergence to a common scalar. The remaining proof, including extraction of that common scalar, is on paper.
