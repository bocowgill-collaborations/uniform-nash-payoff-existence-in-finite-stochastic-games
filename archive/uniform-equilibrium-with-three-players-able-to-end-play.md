# Uniform Nash equilibrium when at most three players can end play

**Theorem.** A finite stochastic game has one live state. Every player has a nonempty finite set of safe actions. At most three players, called owners, also have a nonempty finite set of exercise actions. If everyone chooses a safe action, play stays at the live state. Otherwise play ends at a permanent prize. Live rewards and the conditional mean of every permanent prize may depend arbitrarily on the complete action tuple. All actions and states are public, and behavioral randomization is independent across players conditional on public history. Then the game has a uniform Nash equilibrium payoff.

More precisely, there is a payoff field $v$ such that for every $\varepsilon>0$ one profile and one $N_0$ give honest expected average payoffs within $\varepsilon$ of $v$ and unilateral gain at most $\varepsilon$, for every $N\ge N_0$ and every initial state. Permanent prizes may be lotteries over finitely many absorbing states. We count their expected payoff from the exercise date inclusive. Changing the exercise-date reward changes an $N$-stage comparison by $O(1/N)$. There are no restrictions on the number, actions or preferences of the players who always choose safe actions. With no owners, repeat any mixed Nash equilibrium of the live stage game.

The proof builds on the [common calibration for three binary owners and one selector](three-exercise-owners-and-one-strategic-selector.md) and the [monitoring argument for owners with several safe actions](uniform-existence-with-strategic-safe-actions-and-three-affordable-owners.md). Here a single physical player can change its safe actions, exercise date and exercise action together.

## A security bound with both safe and exercise actions

Let $m_i$ be player $i$'s physical uniform upper minmax. This gives a profile of its independent opponents that caps its expected average payoff at $m_i+\delta$ for all sufficiently large horizons and all its behavioral responses. The physical discounted upper minmax $m_i^\lambda$ at stage weight $\lambda$ tends to $m_i$ as $\lambda\downarrow0$. These statements hold with product opponent actions under perfect monitoring. [Neyman, Corollary 1(a) and the preceding paragraph](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

Fix product safe marginals $w$ and, for each owner $j$, a marginal $u_j$ on its exercise actions. Write $g_i(w)$ for the mean all-safe flow and $r_i^J(w,u)$ for player $i$'s mean prize when exactly $J$ exercises. In this expectation actors in $J$ use their exercise marginals and the others their safe marginals. Write $r_i^j$ for a singleton. For an owner $i$, let $s_i(w_{-i})$ be its **largest** mean solo prize over its exercise actions when its rivals use their safe marginals. This is independent of $w_i$.

Give player $i$ a matrix with columns its safe actions and rows the live outcome and the single exercise by each rival owner $j\ne i$. Entries are its receipts against the given rival marginals. For a player who cannot exercise include all owner singleton rows. Let $b_i$ denote the maximum, over its safe mixtures $z_i$, of their least row payoff. Then
$$
m_i\le\max\{s_i(w_{-i}),b_i\}\quad\text{for an owner},\qquad
m_i\le b_i\quad\text{otherwise}.
\tag{1}
$$
Indeed, matrix minimax gives a lottery $\theta$ on these rows that caps the payoff to each safe action at $b_i$. Use independent stationary exercise odds $t\theta_j$ for the rival owners, with conditional exercise and safe marginals $u_j,w_j$. If $\theta_*>0$ is the live weight, take $t=\lambda/\theta_*$. Against these fixed opponents write $S_{-i}$ for the one-date survival if $i$ always plays safe and $P_{-i}(J)$ for the probabilities of exercising rival sets. The value of any fixed safe marginal $x$ played forever by $i$ is
$$
\frac{\lambda S_{-i} g_i(x,w_{-i})+
\sum_{\varnothing\ne J}P_{-i}(J) r_i^J(x,w_{-i},u)}
{\lambda S_{-i}+1-S_{-i}} .
\tag{2}
$$
The unnormalized weights have common factor $S_{-i}$ and are $\lambda$ on the live row, $t\theta_j$ on a singleton and $O(t^2)$ in total on larger rows. Thus (2) tends uniformly in $x$ to the matrix payoff against $\theta$. For $\theta_*=0$, use $t=\sqrt\lambda$ instead. The same ratio tends to the singleton lottery alone. The choice $\theta_*=1$ gives all rivals safe. An immediate exercise by $i$ earns at most $s_i(w_{-i})+O(t)$. In this one-state discounted control problem the optimal behavioral value is the maximum of the best immediate exercise and the best safe action played forever. To see it, each safe Bellman alternative has the same continuation coefficient $(1-\lambda)S_{-i}<1$, and every exercise alternative is terminal. For a player without exercise actions only the safe alternatives occur. Taking $\lambda\downarrow0$ proves (1).

## The auxiliary fixed point

Fix $0<\lambda<1$ and $\eta>0$, eventually tending to zero. The variables are the owners' exercise probabilities $p_i$, their conditional exercise marginals $u_i$, and three safe marginals $y_i,z_i,w_i$ for each physical player. Let $P(J)$ be the probabilities of the owner coalitions under independent probabilities $p_i$, $S=P(\varnothing)$ and $e=1-S$. Choose a continuous $t=t_\lambda(e)$ equal to one for $e\le\sqrt\lambda$, zero for $e\ge2\sqrt\lambda$, and linear in between. At a fixed point every physical marginal satisfies
$$
w_i=t z_i+(1-t)y_i .
$$
Rivals are evaluated at their actual product of calibrated marginals $w_{-i}$ in all the following updates. An input is held fixed except where the particular decision variable is explicitly varied.

1. The update for $z_i$ maximizes the least live or rival-singleton row payoff defining $b_i$ above.
2. The update for $y_i$ maximizes player $i$'s **physical** discounted payoff (2) conditional on always playing safe against the other players' input probabilities and marginals. For a player without exercise actions this is its entire discounted response.
3. For every owner, update $u_i$ to maximize its immediate exercise payoff against the entire input product of opponents' physical actions, including rival exercises. This comparison is required even when $p_i=0$.
4. For owner $i$ put $s_i=s_i(w_{-i})$, and set $d_i=\min(1,\max(0,1+(s_i-m_i)/\eta))$. Replace its live flow by
$$
\widetilde g_i=(1-d_i)g_i(w)+d_i(s_i-1).
$$
With $u,w$ held fixed, update $p_i$ to maximize its stationary discounted payoff as its exercise probability varies in $[0,1]$, using physical terminal prizes and this modified live flow. The quotient is
$$
\frac{\lambda S \widetilde g_i+\sum_{J\ne\varnothing}P(J)r_i^J(w,u)}
{\lambda S+e}.
\tag{3}
$$
5. Update each $w_i$ by the displayed interpolation.

All values and coefficients are continuous. The maximizers in the first update form a convex set because a minimum of affine functions is concave. The next two updates maximize affine functions after clearing a fixed positive denominator, and (3) is a ratio of affine functions of $p_i$ with positive denominator. Its maximizers also form a convex set. All update sets are nonempty compact with closed graph. Kakutani gives a simultaneous fixed point on the finite product of simplices and intervals. Optimization of (3) is the one-state discounted choice between the fixed safe and exercise marginals. Any type used with positive probability is a Bellman maximizer for this two-choice problem. Independent exercise/safe draws conditional on each owner's type implement an ordinary physical mixed action; the auxiliary variables give no actor access to a common random draw.

### All owners wait at a fixed point

If $e=0$, then $w_i=z_i$ for every $i$. By update 3 an owner earns $s_i$ by its proposed exercise. Therefore $s_i\ge m_i$ is impossible: (3) would prescribe waiting for $s_i-1$ instead of exercising for $s_i$. All owners have $s_i<m_i$. By (1), $g_i(w)\ge m_i$ for every player. For each owner its best solo exercise mean is below $g_i(w)$.

Prescribe fresh independent safe marginals $w$ forever and monitor every player's safe actions. For player $i$ the score of its observed action $a_i$ is $g_i(a_i,w_{-i})-g_i(w)$. At the end of each survived block of lengths $B+1,B+2,\ldots$, start a physical uniform punishment of a player whose mean score exceeded a tolerance $\delta$ in that block, with fixed priority for ties. An honest player's all-safe score tape is independent, centered and bounded. Hoeffding's inequality and summation over block lengths make the probability of any honest alarm arbitrarily small by increasing $B$, also under a rival's adaptive safe changes or exercise time (couple its honest tape until its first alarm). Bounded payoffs control the effect of such false alarms.

Against a deviator, completed passing blocks contribute at most $\delta$ times their lengths in cumulative score. Up to horizon $N$ the one current incomplete or first failing block has length $O(B+\sqrt N)$. Until alarm or cash the deviator's expected current excess is the expected safe score, by independence of the fresh rivals' actions. A first cash earns mean at most $s_i\le g_i(w)$ on the whole remaining horizon, since all rivals are still safe. A punishment of the deviator on a sustained residual horizon returns at most $m_i+\delta\le g_i(w)+\delta$; a residual horizon below the fixed punishment threshold costs at most a constant times that threshold divided by $N$. These estimates give the uniform payoff $g(w)$. This branch also covers players who cannot cash.

### A positive limiting hazard

Otherwise take fixed points with $e>0$ along a sequence $\lambda,\eta\downarrow0$. Pass to limits of the marginals and $t$. If $\lim e>0$, eventually $t=0$ and $w=y$. The limiting stationary value equals the expected terminal prize $V$ of the limiting product because the discounted live weight tends to zero. Passing the Bellman inequalities of update 4 to the limit gives both type comparisons, using $V_i$ on continuation. Update 3 covers every physical exercise label. For a physical safe action update 2 maximizes the numerator of (2). The continuation term in a one-stage Bellman comparison is independent of $i$'s chosen safe label. Replacing physical live flows in that numerator by any of the bounded modified flows changes the comparison by $O(\lambda)$ before division. Thus every individual safe label satisfies the limiting terminal comparison as well, including if the rival hazard tends to zero. The same physical comparisons for players without exercise actions follow directly from update 2.

With two positive limiting owner probabilities the expected absorption time is bounded even under any unilateral deviation. Iteration of the terminal comparisons proves exact terminal Nash. All sufficiently long horizon payoffs and regrets differ from their terminal counterparts by $O(1/N)$. With one positive limiting owner $j$, its payoff $V_j$ is its best solo price $s_j(w_{-j}^*)$ by update 3 and vanishing rival hazards. This is at least $m_j$. Indeed, if it were less, then eventually $d_j=0$, $t=0$ and $w_j=y_j$. Steps 2–4 would give the full physical discounted best response against the fixed opponents, hence its payoff would be at least $m_j^\lambda\to m_j$, a contradiction. Follow the limiting product through a finite deadline $K$. If the game is still live then, punish $j$ at its physical minmax. Under honesty and any deviation by another player the chance of the deadline is at most $(1-p_j^*)^K$; their terminal comparisons apply up to this event. Before the deadline, a cash by $j$ yields at most $V_j$ even after arbitrary past safe actions, and refusal throughout gives at most $m_j$ plus the punishment error. Choosing $K$ large first gives the required uniform payoff $V$ after accounting for the bounded physical prefix.

## Small exercise probabilities

Suppose $e\to0$. Use stars for limits. The conditional probability of two or more exercises given some exercise is $O(e)$ by independence. Pass to a limiting probability vector $\theta$ of the singleton identities conditional on exit. At every fixed point let $F_i$ be player $i$'s actual conditional mean terminal prize. Then
$$
F_i\ \longrightarrow\ f_i=\sum_j\theta_j r_i^j(w^*,u^*).
$$
The immediate best cash value for any owner is $s_i(w_{-i})+O(e)$. Update 3 ensures $r_i^i(w^*,u^*)=s_i(w_{-i}^*)$ even when that owner is absent from $\theta$. Write $s_i^*=s_i(w_{-i}^*)$.

If $s_i^*<m_i$, eventually $d_i=0$ and the live flow in (3) is physical. By (1), every rival singleton and the live row give at least $m_i$ when the owner uses $z_i$ against the input $w_{-i},u_{-i}$. In (2) the conditional fraction of rival collisions among rival exits is $O(e)$, also when the rival hazard is much smaller than $e$. This follows from the union bound on pairs of rival hazards divided by the chance of at least one rival cash; with zero rival hazard only the live row remains. Thus always waiting with $z_i$ yields at least $m_i-O(e)$. Its value with $y_i$ is at least as large, by update 2. Formula (2) is affine in player $i$'s own safe marginal. Hence waiting with $w_i$ yields at least $m_i-O(e)$ too. Immediate cash is strictly inferior eventually, and update 4 consequently sets $p_i=0$. In particular $\theta$ is supported on $U=\{i:s_i^*\ge m_i\}$. For a player unable to exercise, the same argument gives its full physical discounted value under $w_i$ at least $m_i-O(e)$.

### Calibration tends to one

Suppose $t\to1$, so $w^*=z^*$. We claim $f_i\ge s_i^*$ for each owner. On indices where $s_i(w_{-i})<m_i$, (1) implies that each rival singleton row against $z_i$ covers $m_i$. Replacing $z_i$ by $w_i$ costs $o(1)$ since $t\to1$. The owner's own singleton row earns $s_i(w_{-i})+O(e)$ by update 3. Conditional collision mass vanishes. On the remaining indices $d_i=1$ and its live flow in (3) is $s_i-1$. Optimality against immediate cash gives, for a uniform constant $C$,
$$
e(F_i-s_i)\ \ge\ -Ce^2+\lambda S(1-Ce).
$$
For small $e$ this implies $F_i\ge s_i-Ce$, proving the claim on both sets of indices.

On $U$ let $A_{ij}=r_i^j(w^*,u^*)-s_i^*$. This matrix has zero diagonal and $A\theta\ge0$ on the rows in $U$. With at most three owners, the [finite-dimensional classification and its proof](three-owners-with-a-strategic-prize-selector.md#a-finite-alternative-on-the-singleton-columns) give a bounded nonnegative locally absolutely continuous path
$$
v'=v-Aq,\qquad q(t)\in\Delta(U),\qquad q_i(t)v_i(t)=0\quad\text{a.e.}
$$
Here the classification applies just to the square matrix on $U$: a nonnegative column works; otherwise the three full-support columns have cyclic gain and loss and the proof there constructs the positive-period or constant path. For these owners set $V_i(t)=s_i^*+v_i(t)$. For every other player set $V_i(t)$ equal to the exponentially weighted integral of its future singleton receipts $\sum_j q_j(t+a)r_i^j(w^*,u^*)$ against $e^{-a}\,da$ on $a\ge0$. Because the limiting $z_i^*=w_i^*$ remains a maximizing protective mixture, (1) shows that each singleton used by the path pays every such player at least $m_i$. For outside owners this also exceeds $s_i^*$. Thus every $V_i$ on the path covers its physical minmax. Each owner's price also covers its best solo reward, and each owner with positive rate has price equal to its solo reward a.e. on that rate's support.

### Calibration stays below one in the limit

If $t^*<1$, then $e>\sqrt\lambda$ eventually, so $\lambda/e\to0$. The discounted values in (3) and the conditional terminal means have the same limits, since modified flows are uniformly bounded. Every owner can immediately exercise, hence $f_i\ge s_i^*$. For $\theta_i>0$, eventually its exercise is used and update 4 makes its immediate exercise optimal, hence $f_i=s_i^*$. For an owner with $s_i^*<m_i$ the full waiting-value bound above and $p_i=0$ give $f_i\ge m_i$. The discounted value bound for every player without exercise actions also gives $f_i\ge m_i$. For every other owner the cash comparison already provides $f_i\ge s_i^*\ge m_i$.

Take the constant identity rates $q=\theta$ and constant price field $V=f$. They satisfy the same price, support and physical minmax conclusions as in the preceding branch. Each player's protection was tested against the **same actual calibrated product of its opponents**. The calculation uses affinity only in that player's own safe marginal, so simultaneous interpolation by many independent actors introduces no correlation assumption.

## Implementing either small-hazard path

In either case set $R_i^j=r_i^j(w^*,u^*)$, with the same physical marginals throughout the calendar. The fields satisfy $V_i'=V_i-\sum_jq_jR_i^j$, including on the constant branch. They are bounded and Lipschitz. Fix operational time $T$ and partition it into short cells of lengths $\ell\le h\le1/2$. Within a cell starting at $a$, assign singleton $j$ mass $\int_0^\ell e^{-b}q_j(a+b)\,db$, and order all positive masses into consecutive physical trials. At its trial give $j$ its assigned mass divided by the surviving probability at that point of the cell as its exercise probability $p$. On exercise $j$ draws $u_j^*$; otherwise every safe actor, including a waiting $j$, uses $w_i^*$. Each trial probability is at most $1-e^{-\ell}\le h$ because the remaining trial masses together with the final survival multiply by the inverse preceding survival. Total log survival loss in the cell is $\ell$ and $\sum p\le T$ over the calendar.

Give the virtual endpoint the price $V(T)$. The honest cell recursion yields exactly $V(a)$ at each cell start. Interior prices $W$ differ by $O(Mh)$ from prices anywhere in their cell, since its preceding mass is at most $h$, survival is at least $e^{-h}$, and every price and prize is bounded in absolute value by $M$. The preceding ODE gives a fixed Lipschitz bound. Every physical minmax and own solo floor is therefore covered up to $O(Mh)$ at each trial. At a positive trial of $j$ its price and its next price both equal $s_j^*+O(Mh)$, by complementarity somewhere in that cell.

At a trial of $j$ assign the safe action $a_i$ of each $i\ne j$ the score
$$
p\,[r_i^j(a_i,w_{-i}^*,u_j^*)-R_i^j].
$$
Assign no score to the scheduled owner and stop at the first cash. If a player's cumulative score first exceeds $\xi>0$ on a surviving date, punish that player from the next date at its physical uniform upper minmax. Fix a public priority for ties. For each honest actor the all-safe independent tape has centered scores with total variance at most $4M^2Th$. The probability of any false alarm by an honest actor is $O(M^2Th/\xi^2)$ per actor by the martingale maximal inequality. Coupling the complete tapes gives the same bound under another player's adaptive choices of actions and cash date. Score updates at nonsurviving dates need not be observed for punishment; an analytical final score is included when bounding deviations.

For a deviating safe action of $i\ne j$, the conditional expected excess over the current nominal price, using the nominal next price on survival, is exactly its score. For a safe action by $j$ the excess is $p$ times the difference between its next price and $s_j^*$, at most $O(Mh)p$. At any first cash, any exercise label earns at most $s_i^*+O(Mh)$, because on a solo the rivals' current safe marginals are fixed and independent and a rival exercise has probability at most $h$. This gives an excess $O(Mh)$, charged once. Telescoping until the first cash, alarm or endpoint bounds the excess by $\xi+O(Mh+MTh)$, plus false-alarm error and punishment tolerance. Indeed the safe scores through that stopping time overshoot $\xi$ by at most $2Mh$, and a punishment substitutes a value no higher than the next nominal price up to $O(Mh)$ and its chosen tolerance. These comparisons condition on the full public history and allow the same owner to alter every safe label, its exercise probabilities and its exercise labels.

If at least two owners have infinite total rate, survival up to $T$ is small under every unilateral deviation as $T\to\infty$. In each cell the rival trials' sum of log survival losses is at least their original assigned mass, hence at least $e^{-h}$ times the integrated rival rates. All surviving paths reach the same next trial before an alarm or cash, so the bound holds when an owner suppresses all its own chances; a deviator's alarm instead starts its punishment. An arbitrary actual continuation can replace the endpoint at this small probability. If $j$ alone has infinite total rate, append a certain $j$ exercise with $u_j^*$ against the same $w_{-j}^*$. If $j$ refuses, punish it from the following live date at $m_j\le s_j^*$. Its exercise earns $s_j^*$, and even its best alternative exercise label earns no more. This endpoint bounds its continuation by the nominal price plus the punishment tolerance. Every other deviator and honesty reach it with probability tending to zero. False alarms have already been bounded separately.

For the physical average-payoff estimates, first fix $T$ to make the necessary survival tails small. Then choose $\xi$ and $h$ for the excess and false-alarm bounds, and finite punishment profiles at the needed accuracy. The resulting calendar length $K$ is finite before the horizon is chosen. Prefix flows and the difference between the full horizon and any residual horizon cost $O(MK/N)$. Taking $N$ larger than $K$ plus the largest punishment threshold therefore validates all the splicings simultaneously for all deviations. Honest play approaches the common target $V(0)$, with errors only from alarms, endpoint replacement and the physical prefix. At absorbing starts take the actual permanent values. This proves the theorem.

The proof uses the three-owner restriction in the finite-dimensional path classification and the single live state in both the security matrix and the calendar construction. It gives a sufficient class for the full uniform-payoff existence question in Formal Conjectures #7957. The general theorem here is a paper proof.
