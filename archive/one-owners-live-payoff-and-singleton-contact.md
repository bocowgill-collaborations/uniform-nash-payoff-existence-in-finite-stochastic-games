# Depressing one owner's live payoff in a quitting game

Consider a finite game with one live state. Each owner has one exercise action and finitely many safe labels. Additional players have only safe labels. Any exercise causes permanent absorption. Everyone observes the realized actions, and current randomizations are independent. Write $s_i$ for owner $i$'s constant receipt from exercising alone. The other singleton receipts, the receipts on multiple exercise, and the original live payoffs can depend arbitrarily on the full action tuple. Permanent receipts may be conditional means. The discount calculation uses the convention that the exercise-date payoff is the permanent receipt; either convention has the same uniform-average conclusion.

Let $m_l$ be participant $l$'s original independent-opponent uniform upper minmax. Set $U=\{i:\ i\text{ is an owner and }m_i\le s_i\}$, and fix $k\in U$. A *passive participant* in this note means any participant outside $U$. Some of these participants own an exercise action. For a product $y$ of safe labels write $R_l^j(y)$ for $l$'s expected permanent receipt from a singleton exercise by $j$, averaging the other players' labels; $R_j^j(y)=s_j$. Write $R_l^j(a_l,y_{-l})$ if $l\ne j$ chooses safe label $a_l$ instead. No row-proportionality assumption is used here.

## The alternatives

Replace only the all-safe live flows, leaving every permanent receipt unchanged. Give passive participant $l$ its constant $m_l$, owner $i\in U\setminus\{k\}$ its constant $s_i$, and owner $k$ its constant $s_k-1$. For each current-stage discount weight $\lambda\downarrow0$ take a stationary Nash equilibrium of this auxiliary finite discounted game. Existence follows by the usual finite discounted fixed point: stationary values are continuous, the statewise greedy best reply sets are convex with closed graph, and the discounted Bellman comparisons at a fixed point bound arbitrary behavioral replies.

If some owner has a positive limiting exercise probability along a subsequence, the original game has a uniform Nash payoff by the finite-prefix argument below. On every remaining subsequence all exercise probabilities tend to zero. After further extraction there are safe marginals $y$, singleton shares $\theta\in\Delta(U)$, and a finite number $\rho\ge0$. Define $b_l=\sum_j\theta_jR_l^j(y)$. Then

$$
\begin{aligned}
&b_l\ge m_l &&(l\notin U),\\
&b_i-s_i\ge \rho\,\mathbf1_{\{i=k\}} &&(i\in U),\\
&b_i-s_i= \rho\,\mathbf1_{\{i=k\}} &&(i\in U,\ \theta_i>0).
\end{aligned}
\tag{1}
$$

All participants' safe labels are best replies to the same weights on rival singleton exits. For an owner $l$ omit $j=l$ in the following sum, and for a player without exercise use all $j$:
$$
\max_{a_l\ {\rm safe}}\sum_{j\ne l}\theta_j R_l^j(a_l,y_{-l})
  =\sum_{j\ne l}\theta_j R_l^j(y). \tag{2}
$$

If $\theta_k=0$ or $\rho=0$, these data give an original uniform Nash payoff $b$. Thus failure of free existence would require, for *each* choice of $k\in U$, a rare-exercise limit with $\theta_k>0$, $\rho>0$, and $b_k>s_k$. The other participating owners break even relative to their exercise receipts. Different choices of $k$ can give different $y$ and $\theta$. This necessary condition does not decide whether such remaining games have a uniform payoff.

## Why the passive floors are preserved

Fix a passive $l$ and any product of its rivals' current actions. For an own pure action $a$ let $B(a)$ be the expected value of $\mathbf1_{\{\mathrm{exit}\}}(r_l-m_l)$ on that date. Some $a$ satisfies $B(a)\ge0$. Otherwise, as $l$ has a safe action, rivals have strictly positive probability of exercising. Freeze their product independently at every live date in the *original* game. There is a $\delta>0$ such that $B(a)\le-\delta$ for every $a$. Absorption occurs in bounded expected time even if $l$ always waits. Every response has terminal expectation at most $m_l-\delta$: sum the conditional excess contributions until absorption, counting the first date with weight one. The average-payoff error tends uniformly to zero by the geometric survival bound. This contradicts the definition and finite-horizon convergence of the original upper minmax. [Neyman, Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

Against any prescribed auxiliary opponent strategies, at each live history choose an action with $B(a)\ge0$ for their conditional product. All-safe play now receives $m_l$ exactly. The sum of the nonnegative expected excess contributions from first absorption, weighted by the remaining horizon fraction or discounted tail weight, is nonnegative. Hence $l$ can best respond for at least $m_l$, at every horizon and discount. In particular each auxiliary discounted equilibrium gives $V_l^\lambda\ge m_l$. This argument uses the infimum over rival profiles followed by a best response. It does not require a single self-security strategy against all rival profiles.

## The exercise and discount scales

Write $p_i$ for owner $i$'s current exercise probability, $S=\prod_i(1-p_i)$, $e=1-S$, $P_J$ for the one-date probability of exactly $J$ exercising, and
$$
D=\lambda S+e.
$$
Every symbol in this section, including the safe marginals $y^\lambda$, can depend on $\lambda$. Conditional on a positive probability of remaining safe, an owner's label has its conditional safe marginal. In the rare limit all owners have this marginal well defined. Let $\bar r_l^J$ be the conditional expected receipt on $J$ whenever its probability is positive. For the auxiliary live constant $d_l$ the exact discounted value is
$$
D V_l^\lambda=\lambda S d_l+\sum_{J\ne\varnothing}P_J\bar r_l^J. \tag{3}
$$
This follows by conditioning on the first date and moving $(1-\lambda)S V_l^\lambda$ to the left side. Fix a uniform bound $C$ on differences between receipts, increasing it when necessary. Immediate exercise by any owner $i$ gives $s_i+O(e)$, since the chance of some *rival* exercise is at most $e$. Consequently $V_i^\lambda\ge s_i-Ce$, with $|V_i^\lambda-s_i|\le Ce$ whenever $p_i>0$. If $e=0$, owner $k$ gets $s_k-1$ forever but can obtain $s_k$ immediately. Thus $e>0$ for every equilibrium. If $e\to0$, every owner outside $U$ eventually has $p_i=0$ since its equilibrium value is at least $m_i>s_i$.

The ratio $\lambda/e$ must not be discarded. The depressed owner's comparison supplies the needed upper bound. Equation (3) with $d_k=s_k-1$, together with the preceding lower bound and $\bar r_k^J-s_k\le C$, gives
$$
-CeD\ \le\ D(V_k^\lambda-s_k)\ \le\ -\lambda S+Ce,
\qquad
\lambda S(1-Ce)\le e(C+Ce). \tag{4}
$$
Thus on a rare-exercise subsequence $\lambda S/e$ is bounded above. In particular the *total* exit probability cannot be $o(\lambda)$ for this fixed one-unit depression. Individual positive hazards can be $o(\lambda)$, and (4) supplies neither a lower bound on each owner's share nor the conclusion $\lambda/e\to0$. Extract $\lambda S/e\to\rho\in[0,\infty)$.

In the rare regime $\sum_i p_i\le n e$, multiple exits have probability $O(e^2)$, and normalized singleton probabilities $P_{\{j\}}/e$ converge along a subsequence to shares $\theta_j$ summing to one. Take $y^\lambda\to y$ as well. Under conditional solo $j$, all other owners use exactly their conditional safe marginals, so $\bar r_l^{\{j\}}=R_l^j(y^\lambda)$, including arbitrary dependencies on rivals' safe labels. Divide (3) centered at $s_i$ by $e$:
$$
(D/e)(V_i^\lambda-s_i)
=-(\lambda S/e)\,\mathbf1_{\{i=k\}}+
\sum_j(P_{\{j\}}/e)(R_i^j(y^\lambda)-s_i)+O(e). \tag{5}
$$
By (4), $D/e$ is bounded. The left side has nonnegative lower limit and tends to zero when $\theta_i>0$, proving the owner statements of (1). Centering (3) at $m_l$ for passive $l$ instead makes the live term vanish identically. Since $V_l^\lambda\ge m_l$, division by $e$ gives its first inequality in (1). In particular a passive owner's limiting singleton payoff is strictly above its own exercise receipt.

For a safe response by $l$, the all-safe current flow, chance of all-safe continuation, and stationary value on returning to the live state are independent of its choice of safe label. Best responding among safe labels therefore maximizes the expected receipt from a rival exit on this date, inclusive of its one-date probability. The incumbent safe marginal is a maximizer: extras always play safely and every owner plays safely with positive probability in the rare regime. For owner $l$ the one-rival singleton probabilities in this comparison are $P_{\{j\}}/(1-p_l)$ for $j\ne l$; for extras they are $P_{\{j\}}$. Multiple rival exits contribute $O(e^2)$ uniformly in the proposed safe label. Dividing the finite list of comparisons by $e$ and passing to the limit proves (2).

## Returning to the original uniform evaluation

For a rare limit with $\theta_k=0$ or $\rho=0$, every supported owner has $b_i=s_i$. Use the constant safe marginals $y$ and independent exercise odds $t\theta_i$ for the owners at each live date, with $t>0$ small. Honest terminal receipts converge to $b$ because singleton relative weights are exactly $\theta$ and conditional collision probability is $O(t)$. Against any player $l$ with positive rival total share $1-\theta_l$, the rivals' hazard is positive independently of its behavior. For every safe label, the expected receipt conditional on a rival exit and own waiting is at most
$$
\frac{\sum_{j\ne l}\theta_j R_l^j(y)}{1-\theta_l}+O(t)
$$
by (2). Here take $\theta_l=0$ for an extra. The expression equals $b_l+O(t)$ since $\theta_l=0$ or $b_l=s_l=R_l^l(y)$. If $l$ owns an exercise action, exercising earns at most $s_l+O(t)\le b_l+O(t)$. Conditioning on its actions and the first exit now caps every adaptive deviation's terminal payoff by $b_l+O(t)$. For fixed $\theta$ with at least two positive shares, the expected time to exit is uniformly bounded against each unilateral response for each fixed $t$, giving one all-horizon threshold. The constants in the $O(t)$ bounds may depend on the fixed positive rival shares.

If a single owner $j$ has all the share, choose a fixed deadline large enough that its honest survival probability is small. On survival at the deadline start an original uniform minmax punishment of $j$. It belongs to $U$ and its price is $b_j=s_j$. Whenever $j$ exercises before the deadline its solo payoff is $s_j$; its safe flows through the fixed deadline have total effect $O(T/N)$. Every non-$j$ deviator reaches punishment with vanishingly small probability as $T$ increases at fixed $t$. At the deadline one can choose $N$ so that every remaining horizon is long enough for the chosen punishment. This proves the original uniform assertion for $b$ after choosing $t$, then $T$, then one threshold. Already absorbing states have their fixed receipts.

For completeness, if some limiting $p_i>0$, take limiting stationary decisions and values in the auxiliary discounted recursion. The one-stage pure deviation inequalities persist on taking limits: each permanent receipt is used on absorption and the limiting value on survival; the auxiliary live term vanishes. With two positive limiting hazards, absorption is uniformly geometrically fast even against a unilateral deviator, so iteration bounds all deviations for terminal payoffs and conversion to the original averages costs $O(1/N)$. With a sole positive limiting owner $j$, its value tends to $s_j$ by the cash indifference and vanishing rival exercise probabilities. Any outside owner always receives at least $m_j>s_j$ in the auxiliary equilibria, so $j\in U$. Iterate the same one-stage inequalities to a fixed deadline, then use $j$'s original uniform punishment as in the sole-share case. This separate argument does not divide by $e$ or require lower bounds on other players' exercise probabilities.

The same proof permits several exercise labels for an owner if every label pays it the same own solo constant $s_i$. Extract the conditional cash-label mixture for each owner along the chosen subsequence (arbitrary when its hazard is zero). Average $R_l^j$ over that cash-label mixture for the exercising $j$, in addition to the other players' conditional safe marginals. Prescribe those same cash-label mixtures at the new odds. Bounds for every pure exercise label of the deviator remain $s_i+O(t)$. More general own solo prices depending on other players' choices require a separate argument.

In the strict residual case of (1), owner $k$ supplies positive exercise share and would lose $\rho$ relative to the proposed singleton mixture by an immediate solo quit. This requires another owner with positive share whose singleton pays $k$ more than $s_k$, since $R_k^k=s_k$. The total exit probability satisfies $e/\lambda\to1/\rho$ in this regime. The constant-rate installation then lacks its own indifference comparison. This identifies a failure of that construction and leaves open other strategies, time-dependent trial rates, and full equilibrium existence. The proof is on paper. It uses the actual public-label and independent-randomization model, and complements the [three-affordable-owner theorem](uniform-existence-with-strategic-safe-actions-and-three-affordable-owners.md) and [singleton-lottery test](singleton-lotteries-and-owner-preemption.md).
