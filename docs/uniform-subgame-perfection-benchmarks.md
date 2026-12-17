# Continuation payoffs and the one-live-state benchmark

The unrestricted Cesàro question in [FC #7960](uniform-subgame-perfection.md) remains unresolved here. All games below use the [model independently replayed for FC #7957](../verification/fc7957/README.md). An absorbing state has a constant payoff vector and no exit. Timing conventions at the last live stage are specified where they affect a finite-horizon estimate. All results are analytic.

## The payoff promised after an unsupported action

Let $x$ be the prescribed product at the parent, $a$ the observed joint action, and $t$ the actual successor. If $a$ is outside the support of $x$, at least one coordinate $k$ has $x_k(a_k)=0$. If a unilateral change gives $a$ positive probability, its owner must be $k$. The proof installs the $\xi$-cap at $t$ for $k$. The cap gives one profile and one cutoff above which every unilateral continuation of $k$ has payoff at most

$$
 m_k(t)+\xi\ \le\ W_k(a,t)+e.
$$

Here $m$ is the upper minmax obtained as the limit of the discounted upper minmaxes, $W(a,t)$ is the parent quotation, and the inequality on the right is `hoff`. The test term added in the conclusion is nonnegative. The off-support branch requires an upper bound only for the person who could have reached it unilaterally. [Cap definition](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/Cap.lean#L9-L17) · [Cap construction](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/VariationPunishment.lean#L12-L17) · [`child_profiles`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/OfferJoin.lean#L41-L79)

`offer_join` takes the maximum of the finitely many child thresholds. A full deviation restricts to a continuation deviation at the actual $(a,t)$. The parent comparison averages over the deviator's first-round product and its induced successor law. The pure-action inequality `hbest` extends to the deviator's first-round mixture by linearity. Removing the first stage changes an average over $n+1$ stages by at most $2B/(n+1)$ when $|g_i|\le B$. In the caller, `Feasible.omitted` bounds the expected successor minmax of each omitted pure action by $Y_i+6\eta$. The shifted quotation at an unsupported action is $m_i(t)-7\eta$. With the caller's precision arguments the actual cap is $m_i(t)+\xi/2$, and the shifted quotation plus its common allowance is $m_i(t)+\delta+\xi/2$. Repricing this child requires changing both its cap comparison and the earlier expected-payoff comparisons that use it. The proof also uses the cap at test leaves through `Label.offer` and `Cap.stop`, where the judge can select a player to punish. [`offer_join`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/OfferJoin.lean#L93-L156) · [`future_close`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/Continuation.lean#L122-L152) · [`CostRecursion`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/CostRecursion.lean#L20-L152) · [`Cap.stop`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/Offer.lean#L57-L77)

## A root payoff that cannot be preserved

In the common-payoff test from the question, player 2 can give both players $1$ every stage from every history. Thus a continuation satisfying the $\varepsilon$-incentive test for player 2 gives both players at least $1-\varepsilon$ at all sufficiently long horizons. Player 2 can also hold player 1 to zero, so player 1's upper minmax is zero. If a parent expects to deter a deviation by quoting this live child at zero, its expected deviation payoff must be recomputed.

This can exclude an entire root payoff, even in a one-live-state game with a geometric absorption bound under every policy. Both players receive zero in the live state. Write $b_r$ for an absorbing state where both players receive $r$. Use the following successor law.

| Player 1 | Player 2 offers | Player 2 blocks |
| --- | --- | --- |
| Wait | $b_{1/2}$ | $b_0$ |
| Risk | $b_1$ with probability $1/2$, live otherwise | $b_0$ |

The ordinary uniform Nash target is $1/2$ for both players at the live root, and $r$ for both at $b_r$. Prescribe Wait everywhere for player 1 and Offer at the live root for player 2. If Risk survives, prescribe Block. Under any player 1 deviation, Wait gives $b_{1/2}$ while Risk gives the lottery between $b_1$ and eventual $b_0$. Each gives $(N-1)/(2N)$ from the root at horizon $N$. Against Wait, player 2 can only choose between the payoffs of $b_{1/2}$ and $b_0$. Thus Nash holds at the root at every horizon, and its payoff tends to $1/2$. The absorbing starts have trivial incentives. The minmax of player 1 from live is zero by Block.

Now take any profile satisfying the $\varepsilon$-continuation inequalities at every feasible history, where $0<\varepsilon<1/14$. Under every profile the conditional hazard of absorption is at least $1/2$ while live. Write $U(h)$ for the honest expected absorbing payoff at a live history $h$. Honest and deviating average payoffs converge to their expected absorbing payoffs for each fixed continuation. Passing to the limit in the inequality at each $h$ therefore gives the terminal regret bound $\varepsilon$ there. This requires only the individual threshold at $h$.

Let $q(h)$ be player 2's probability of Offer. Let $F(h)$ be the terminal payoff when player 2 offers now and resumes the profile. The terminal payoff upon Block is zero. Independence gives $U(h)=q(h)F(h)$. Also $F(h)\ge 1/2$, since Wait receives $1/2$ and Risk receives $1$ with probability $1/2$ and has a nonnegative continuation. Player 2's one-stage override therefore gives $(1-q(h))F(h)\le\varepsilon$, so $q(h)\ge1-2\varepsilon$.

Let $m_*=\inf_{h\text{ live}} U(h)$, including the zero-probability histories. Player 1 can play Risk and follow the profile at the actual surviving child. This gives $U(h)+\varepsilon\ge q(h)(1+m_*)/2$ at every live $h$. Taking the infimum yields

$$
 (1+2\varepsilon)m_*\ge 1-4\varepsilon,\qquad m_*\ge1-6\varepsilon.
$$

In particular the root approximation to $1/2$ is impossible at the stated tolerance, since $1-6\varepsilon>1/2+\varepsilon$. After surviving Risk, preserving the old quote near zero would also violate the continuation bound directly. The earlier quotation of the live child can change the Risk comparison at the parent from $1/2$ to at least $1-3\varepsilon$ if its original product is kept.

The game itself satisfies the exact target with live payoff $1$, using Risk and Offer at every live history. Honest play absorbs geometrically at $b_1$ with mean live duration $2$, so its expected average is at least $1-2/N$. Every deviation pays at most $1$ at every horizon. This example refutes the proposed preservation of the ordinary Nash payoff.

## One player selects whether to attempt absorption

The [one-stopper theorem](uniform-subgame-perfection-one-stopper.md) now covers this entire class and a finite-state extension. The earlier alignment proof below gives the special case with one common weight.

Consider one live state and a designated player $c$. Each of their safe actions keeps play live against every joint action of the other players. Each of their attempt actions $k$ has a positive success probability $\rho(k,j)$ against every tuple $j$ of the other players' actions. Write $\underline\rho>0$ for the minimum of these probabilities. The probability of success and the absorbing-state lottery on success can both depend arbitrarily on the full joint action. Stage payoffs are arbitrary. If there are no attempts, a stage Nash equilibrium suffices. If there are no safe actions, the uniform transience argument below applies. Assume both action types are available.

For a product $x$, let $p_0$ be its attempt probability and $q$ its product of the other players' marginals. Write $y,z$ for $c$'s conditional safe and attempt mixtures when defined. Let $A_i$ be the mean live flow under $y,q$ and $B_i$ the mean prize conditional on success under $z,q$. Write $R_i(k,j)$ for the mean prize on success at $(k,j)$, so $B_i=\mathbb E_{z,q}[\rho R_i]/\mathbb E_{z,q}[\rho]$.

For $c$, the score of a safe action is its mean flow against $q$, and the score of an attempt action is its mean prize conditional on success against $q$. For $i\ne c$ and pure action $d_i$ define $a_i(d_i)$ to be the mean safe flow under $y,d_i,q_{-i}$, and set

$$
 H_i(d_i)=\mathbb E_{z,d_i,q_{-i}}\,[\rho(R_i-B_i)].
$$

Use the score $(1-p_0)a_i(d_i)+p_0 H_i(d_i)$. Here $q_{-i}$ ranges only over the remaining nonstoppers. The safe term is affine in the unconditional safe masses of $x_c$, giving zero at $p_0=1$. The attempt term is continuous on $p_0>0$, and its bounded factor $H_i(d_i)$ gives continuity at $p_0=0$ when the term is extended by zero. The scores for $c$ are continuous because their denominators are at least $\underline\rho$. The correspondence returns for each player the simplex of mixtures supported on their maximizing pure actions at $x$. It has a closed graph and nonempty compact convex values. Kakutani gives a fixed point. When attempts succeed surely, this fixed-point condition agrees with Nash equilibrium of the static game paying safe flows and conditional prizes.

**Theorem.** The exact target holds if a fixed point of this correspondence has $p_0=0$ or $p_0=1$, or if it has $0<p_0<1$ with $B_i\ge A_i$ for all $i\ne c$ or $B_i\le A_i$ for all $i\ne c$. It holds in particular for every two-player game of this form.

Fix the selected product and bound stage and prize payoffs in absolute value by $B$. Under any play, the expected number of attempts through $N$ is at most $1/\underline\rho$, since their conditional success probabilities are at least $\underline\rho$ and at most one attempt can succeed. Thus replacing receipts on attempt dates by any receipts bounded by $B$ changes the expected average by at most $2B/(\underline\rho N)$, uniformly over all profiles and continuations.

If $p_0=0$, prescribe the safe mixture $y$ and $q$ everywhere. Nonstoppers best respond to the live stage game and cannot absorb. If $p_0=1$, always attempt with $z$ against $q$. Against a nonstopper deviation there are at most $1/\underline\rho$ live dates in expectation, and the fixed-point comparison gives $H_i(d_i)\le0$ for every action since its $q_i$-mean is zero. Thus the mean prize at each success is at most $B_i$ under any such deviation, and equals $B_i$ honestly. These are the respective live targets $A_i$ and $B_i$. For $c$ at either endpoint, all its alternative scores are bounded by its fixed-point score $v_c$, and the supported labels have score $v_c$. Replace the receipt on its failed attempts by $v_c$, and on a successful attempt date by the prize. Against stationary $q$, the conditional mean on any safe choice is at most $v_c$, and the conditional prize mean at success is at most $v_c$ for every label given the public past. Hence $c$ is also bounded by $v_c$ under arbitrary deviation, with equality honestly in these receipts. The physical error is $O(1/N)$ uniformly at all histories.

Suppose $0<p_0<1$. Set $\beta=(1-p_0)/p_0$. The best-response inequality for each nonstopper $i$ and action $d_i$ is

$$
 H_i(d_i)\le-\beta(a_i(d_i)-A_i).
$$

The inequality follows because $\mathbb E_{q_i}H_i=0$, so the honest score is $(1-p_0)A_i$. The stopper's best response now gives $A_c=B_c$. Every supported safe action and attempt label has this score, and every other label scores at most $A_c$. Against stationary $q$, the preceding stopper receipt comparison therefore works at every horizon whenever the stopper uses these same conditional label mixtures, even with history-dependent attempt probabilities.

For $i\ne c$ set the live target $M_i=\max(A_i,B_i)$. The profile keeps $q,y,z$ fixed across tolerances. Choose $0<\delta\le1$. Take $d=\delta$ if all $B_i\ge A_i$, and $d=-\delta$ otherwise. With $j$ denoting the realized tuple of nonstopper actions, set

$$
 u(j)=d+\sum_{i\ne c}(a_i(j_i)-A_i),\qquad |u(j)|\le D,
$$

where $D=1+\sum_{i\ne c}\max_{j_i}|a_i(j_i)-A_i|$. At a live history the stopper uses a public balance $m\ge K$, starting at $K$ at the root, for a real $K\ge2D$. Attempt with probability $p=m^{-2}$, using $z$ on attempt and $y$ otherwise. Conditional on survival set $m'=\max(K,m-u(j))$, including after a failed attempt. Each nonstopper uses $q_i$ at every live history. This recursion applies to every feasible recorded history. The balance after $h$ is a finite number $m(h)$. All players randomize independently given the history.

Fix an arbitrary unilateral behavioral deviation of a nonstopper $i$, starting from any live $h$. Index dates by $t\ge1$ after $h$. Set $I_t=\mathbf 1_{\{\text{live at start of }t\}}$, and write $p_t=m_t^{-2}$, $u_t=u(j_t)$ at live dates. The success hazard is at least $\underline\rho p_t$, so $\mathbb E\sum_{t\le k} I_t p_t\le1/\underline\rho$ for every $k$. For this comparison use an auxiliary receipt equal to the actual stage reward on a safe action, the $y$-mean of the safe reward given $j_t$ on failure, and the realized prize on a successful attempt date. Call its expected average $\widetilde\gamma_i^N$.

To compare to $M_i$, first credit the safe reward at each date starting live, using its $y$-mean at any attempt. Then also credit the prize on a success date $t$ for all remaining $N-t+1$ dates. This double counts a receipt at most once, on the success date. The excess of the credited flow above $M_i$ has conditional mean $a_i(j_{i,t})-M_i$ before the other nonstoppers act. The expected excess of the credited prize is bounded by $p_tH_i(j_{i,t})$ per remaining date, since $B_i\le M_i$. Removing the extra success-date flow measured relative to $M_i$ costs at most $2B$. Consequently

$$
 N(\widetilde\gamma_i^N-M_i)
 \le \mathbb E\sum_{t\le N} I_t(a_i(j_{i,t})-M_i)
 +\sum_{t\le N}(N-t+1)\,\mathbb E[I_t p_tH_i(j_{i,t})]+2B.
\tag{1}
$$

Conditional on the past and $i$'s own chosen action, the other nonstoppers' contributions to $u_t$ have mean zero. Thus $a_i(j_{i,t})-A_i=\mathbb E[u_t\mid h_t,j_{i,t}]-d$. In (1) this bounds the flow term by $N\delta+\mathbb E\sum I_tu_t$ and the prize term by $\beta\delta N/\underline\rho-\beta\sum_{t\le N}(N-t+1)\mathbb E[I_t p_t u_t]$. The comparison permits deviations that change the success probability, the absorption date, and the successor distribution.

To bound the score terms, also compute the hypothetical reflected update on a success date for bookkeeping, and freeze the counter thereafter. Let $e_t=(K-m_t+u_t)_+$ on a live date. Then $m_{t+1}-m_t=-u_t+e_t$. Here $e_t\le D$, and $e_t>0$ requires $m_t<K+D$, hence $p_t\ge(K+D)^{-2}$. Telescoping and the success count give

$$
 \mathbb E\sum_{t\le N}I_tu_t
 \le m(h)-K+\frac{D(K+D)^2}{\underline\rho}.
\tag{2}
$$

To bound the weighted prize term, use $f(m)=1/m$. Since $m-u\ge m/2>0$, reflection and the identity for the reciprocal difference give

$$
 f(\max(K,m-u))-f(m)
 \le f(m-u)-f(m)
 = \frac1{m^2}\left(u+\frac{u^2}{m-u}\right)
 \le p\left(u+\frac{2D^2}{K}\right).
$$

The same success-date update and freeze give, for every $k$,

$$
 \mathbb E\sum_{t\le k}I_t p_tu_t
 \ge -\frac1K-\frac{2D^2}{K\underline\rho}.
\tag{3}
$$

The weights $N-t+1$ sum the $N$ prefix sums in (3). Dividing (1) by $N$ gives

$$
 \widetilde\gamma_i^N
 \le M_i+(1+\beta/\underline\rho)\delta+\frac{\beta(1+2D^2/\underline\rho)}{K}
 +\frac{m(h)-K+D(K+D)^2/\underline\rho+2B}{N}.
\tag{4}
$$

The honest $u(j_t)$ has mean $d$ at every live history. When $d=\delta$, consider the counter along an infinite sequence of independent draws from $q$, continuing its updates hypothetically beyond any success. By the strong law, this counter visits $[K,K+D]$ infinitely often almost surely. If it eventually stayed above this interval it would never reflect again and the cumulative increments $-u(j_t)$ would take it below $K$. Conditional on this sequence, the probability of never succeeding is zero, because the success hazard at each such visit is at least $\underline\rho/(K+D)^2$. At each honest live date, conditional on success the mean prize is $B_i$, by the definition using success weights. Hence the honest expected average tends to $B_i=M_i$ at every live history.

When $d=-\delta$, choose $K\ge 4D^2/\delta$. The conditional mean reciprocal increment at each live date is at most $-\delta p_t/2$. The stopped reciprocal bound then gives $\mathbb E\sum_{t\le N} I_t p_t\le 2/(\delta m(h))$. The probability of ever absorbing is at most $2/(\delta K)$ since the success hazard is at most $p_t$. Apply the same crediting calculation as in (1) honestly with signed errors bounded by absolute values. The flow credit has exact mean $A_i$ per live start, and the prize credit per remaining date has exact mean $B_i$ conditional on success. Correcting for the extra success-date flow gives

$$
 \bigl|\widetilde\gamma_i^N-A_i\bigr|
 \le \frac{2|A_i-B_i|}{\delta K}+\frac{2B}{N}.
$$

In particular the estimate holds from zero-probability histories, since $m(h)\ge K$ everywhere.

The target vector is fixed by the chosen product. To meet any $\varepsilon>0$, first make $(1+\beta/\underline\rho)\delta\le\varepsilon/8$, then choose $K$ to make the $1/K$ term in (4) and, in the applicable case, the honest absorption losses each at most $\varepsilon/8$. At each $h$, choose $N_{\varepsilon,h}$ so that the $1/N$ term in (4) and the physical receipt error are each at most $\varepsilon/8$ for all $N\ge N_{\varepsilon,h}$. In the low-absorption case also bound the honest $2B/N$ term by $\varepsilon/8$. In the almost-sure absorption case increase the threshold until the honest auxiliary payoff error is at most $\varepsilon/8$, using convergence at that $h$. Fill in each absorbing coordinate with the permanent prize. Taking maxima over players at each $h$ and then over initial states for the root threshold verifies the requested Nash and approximation inequalities. The threshold depends on the recorded balance and, when applicable, the honest stopping time law. It is independent of the deviation. $\square$

## Further finite-state cases

**Uniformly transient live states.** Suppose there are $L\ge1$ and $\alpha>0$ such that the probability of absorption within $L$ stages is at least $\alpha$ from every live state under all joint policies. The same bound holds at every subsequent history. Iteration gives expected live duration at most $L/\alpha$, uniformly over deviations. In a finite game this condition holds whenever no nonempty set of live states admits, at each of its states, a joint action whose transition support stays in the set. To see this, start with the set of all live states and iteratively retain states having a joint action supported on the previous set. These are exactly the states admitting sure survival for the indicated number of steps, by finite backward induction. The decreasing sequence reaches the empty set under the hypothesis. Maximizing the corresponding finite-horizon survival probability now gives a uniform maximum strictly below one.

For a stationary product $x$, let $V_i^x$ denote the expected prize in each state. This function is continuous in $x$, since the uniformly geometric tail bound gives uniform approximation by finite-stage prize evaluations. As in discounted best response, the correspondence that returns the product of the simplexes of one-step maximizing actions with continuation $V^x$ has a closed graph and convex nonempty values. A Kakutani fixed point makes $V_i^x(s_t)$ a martingale under the profile and a supermartingale under any unilateral behavioral continuation. Here the relevant one-step equation is $V_i^x=P_xV_i^x$, and each alternative row has $P_{a_i,x_{-i}}V_i^x\le V_i^x$. Thus averaging expected $V_i^x(s_t)$ gives the honest value exactly and caps deviating payoffs evaluated this way. Physical payoffs can differ only on live dates. For $|g_i|\le B$ the resulting average error is at most $2BL/(\alpha N)$ under either profile. This gives one stationary profile and a single cutoff at each tolerance for all histories, with fixed targets $V_i^x$. $\square$

**One fixed transition controller.** The exact target holds in every finite game in which the whole transition kernel depends on the action of one fixed player $c$ alone. All live stage payoffs can depend on all actions. This hypothesis concerns the successor law, so the result also applies with several live states and several safe actions per state.

For each normalized discount rate $\lambda>0$, select a stationary discounted Nash product $x^\lambda$. For existence, given any stationary product $x$, evaluate its discounted values by the fixed-chain discounted series, continuous in $x$ by uniform convergence at fixed $\lambda$. Return, for each player and state, the simplex of mixtures over the actions maximizing that player's one-step discounted score with this continuation value. This correspondence on the product of simplexes has a closed graph and nonempty convex compact values, so Kakutani supplies a fixed point. At a fixed point the value satisfies the best-response Bellman equations. Iterating the inequalities with the discounted terminal term tending to zero validates the best response against arbitrary behavioral deviations.

Take a sequence $\lambda_n\downarrow0$ with $x^n=x^{\lambda_n}\to x$. For $i\ne c$, the transition term is independent of $i$'s action. Thus $x_i^n(s)$ is a one-stage best response in every state, and the same holds at $x$ by continuity. With $x_{-i}$ stationary, changing $i$'s policy cannot change the state law. The one-stage inequalities then imply zero regret against all deviations at all horizons.

Against $x_{-c}^n$, replacing $x_c^n$ by $x_c$ preserves the discounted optimum at $\lambda_n$ for all large $n$. Indeed $\operatorname{supp}(x_c(s))\subseteq \operatorname{supp}(x_c^n(s))$ eventually at each state, and every supported action attains the Bellman equality. The controller's discounted optimal values against $x_{-c}^n$ and $x_{-c}$ differ by at most the sup norm difference of their one-stage expected reward tables. Their transition kernels for every controller action are identical, so this estimate follows by applying the discounted Bellman contraction. The same reward error bounds the difference in the evaluation of the fixed stationary policy $x_c$. It follows that the discounted optimality gap of $x_c$ against $x_{-c}$ tends to zero along $\lambda_n$.

The finite-MDP argument needed to pass from this gap to all horizons is as follows. In the fixed MDP against $x_{-c}$, a deterministic stationary policy is discounted optimal from all states at each $\lambda_n$, by taking maximizing actions in the Bellman equations. Pass to a subsequence with one such policy $f$ at every retained $\lambda_n$. Its stationary normalized discounted value is rational in $\lambda$, given by the matrix resolvent $\lambda(I-(1-\lambda)P_f)^{-1}r_f$. It is bounded, so it has an expansion $v+\lambda b+O(\lambda^2)$ at zero. Taking limits in the optimal Bellman inequalities along the subsequence gives $P_a v\le v$ at each state for each action. At an action satisfying equality, comparing the coefficients of $\lambda$ gives $r_a+P_a b\le v+b$. At the remaining actions shift $b$ to $b'=b+L v$ for one sufficiently large finite $L\ge0$. The finitely many strict gaps $v(s)-P_a v(s)>0$ pay the change needed to give $r_a+P_a b'\le v+b'$ everywhere.

Under any behavioral deviation, condition on each public history and apply these inequalities to its action distribution. The expected gain $v(s_t)$ is nonincreasing, and the bias differences telescope. The resulting expected average is at most $v(s_1)+2\|b'\|_\infty/N$. For any fixed stationary chain, the same resolvent expansion is an equality, giving its honest gain and bias and the two-sided $O(1/N)$ estimate by the same telescoping. In particular the controller's honest gain at $x$ is $v$, by the vanishing discounted gap along the subsequence. Taking the honest gains at $x$ for the other players supplies the fixed value vector. All the estimates start from the current state and are uniform over the complete recorded history. The argument also proves the common-payoff case by treating each pure joint action as a centralized MDP action and prescribing the coordinates of a single maximizing stationary policy. $\square$

**Two-player constant-sum games.** Schiffner's weighted-exit proof gives a continuation bound with a finite correction for the initial recorded balance. In the notation of `Control`, choose its precision $\delta>0$ and use sign $-1$. Let $\gamma_0>0$ be its initial schedule step, $L=2B+\delta$, and $u(h)\ge0$ its balance at $h$. The opponent's selector imposes the discounted Bellman inequality at every feasible history for every choice of the targeted player, so its hypotheses persist under arbitrary deviations. The finite-horizon inequality `sum_bound` gives

$$
 \gamma_i^N(h,\tau_i,\sigma_{-i})
 \le m_i(s(h))+3\delta+\frac{L u(h)+L/\gamma_0}{N}.
$$

In detail, the lower potential in that inequality is $(1+\gamma_0N)P-\gamma_0(Lu+2N\delta)-(B+\delta)$. Its value is bounded above by $-\gamma_0N\gamma_i^N$. The estimates $P\ge-m_i(s(h))-\delta$ and $P\ge-B$ follow from the discounted value bounds and the nonnegative potential correction at $u\ge0$. These give the displayed bound. The balance is computed from the full public history and is zero at each root. A deviation beginning at $h$ extends arbitrarily outside $h$'s continuations to apply the bound. [Discounted tracker](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/DiscountedUniform.lean#L42-L76) · [All-history estimate and selector](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/DiscountedUniform.lean#L128-L230)

Combine the cap of player 1 used by player 2 and the cap of player 2 used by player 1. The discounted values for a two-player constant-sum game sum to the constant by finite-matrix minimax in the discounted Bellman equations. Thus their limits $m_i$ sum to the same constant. The honest payoff of each player is bounded below by their $m_i$ minus the other player's cap error, by the constant-sum identity. Take $\delta=\varepsilon/8$ and at each history choose the horizon so that both balance terms are at most $\delta$. Then each deviation exceeds the honest payoff by at most $8\delta=\varepsilon$, and the honest payoff is within $4\delta$ of the fixed vector $m$. The maximum root cutoff works for all starts. $\square$

## Where the unrestricted comparison remains open

An exact terminal-payoff subgame-perfect profile can fail the Cesàro continuation test. Use a live state with zero flow and two absorbers paying player 1 $+1$ and $-1$, respectively. Player 2 always earns zero. Player 1 has actions Wait and Try. Player 2 can Allow, Delay, or Execute. Against Allow, Try pays the positive prize with probability $1/2$ and otherwise stays live, and Wait stays live. Delay keeps play live against either action. Execute sends play to the negative absorber. Prescribe Wait and Allow until the first realized failed Try against Allow at date $t$. Then player 2 delays until date $t^2+1$ and executes from that date on, ignoring all subsequent actions when computing that date. With terminal evaluation assigning zero to perpetual live play, any player 1 deviation before the first lottery pays zero in expectation. After failure all its possible continuations pay $-1$. At histories where player 2 has already deviated, the same rule reads the actual first failed lottery, so these comparisons remain valid. Player 2 is indifferent everywhere. Yet from the root, Try at $t=\lceil\sqrt N\rceil$ then Wait yields $(N-t)/(2N)$ for large $N$, while the honest average is zero. The loss after failure is beyond the horizon. Prescribing Delay at every live history yields a uniform subgame-perfect profile in this game.

One sufficient bridge is available with constant live flow $c_i$. If a terminal profile has regret at most $\eta$ at every history and its honest terminal value at every live history is at least $c_i-d$, take any $N$-specific deviation and, for each $t\le N$, consider the terminal deviation that agrees through $t$ and then follows the profile at the actual history. Its terminal payoff is at least the expected receipt that pays the prize on absorption by $t$ and $c_i$ on survival, minus $d$. The terminal Nash comparison bounds this receipt by the honest initial terminal value plus $\eta+d$. Average over $t$. This yields the upper bound at every $N$, with an added $2B/N$ if the actual exit stage pays differently. Honest averages converge to the honest terminal value at each history by bounded convergence. The missing general lemma would need to furnish credible continuations and an upper bound uniform over deviations on the *truncated* payoff, including a live-flow estimate when a deviation postpones absorption. Terminal equilibrium alone and a credible replacement of the old minmax cap with the old promises both fail.

The alignment hypothesis cannot be removed by using either sign of drift with the same selected product. Consider one stopper and two nonstoppers choosing $z_2,z_3\in\{-1,1\}$. Continue keeps play live and pays $a$. An attempt stops surely and gives the prize $b$.

$$
 a(z)=(0,\ 3+z_2+2z_2z_3,\ z_3-2z_2z_3),\qquad
 b(z)=(z_2,\ -z_2+2z_2z_3,\ 3-z_3-2z_2z_3).
$$

For any prescribed attempt probability $p_0$ in the static game, set $s=1-2p_0$. The nonstoppers' best responses are determined by the signs of $s+2\mathbb E z_3$ and $s-2\mathbb E z_2$, respectively. If either is pure, the other has a strict best response. With two pure actions their responses would require $z_2=z_3$ and $z_3=-z_2$ because $|s|\le1$. Thus both mix, with $\mathbb E z_2=s/2$ and $\mathbb E z_3=-s/2$. The stopper's best response forces $p_0=1/2$: zero and one would give strictly profitable overrides, while an interior mixture requires $\mathbb E z_2=0$. The unique static product has $A_2=3>B_2=0$ and $A_3=0<B_3=3$.

At this product, the balance used above has increment score $d+z_2+z_3$. With $d=\delta>0$, player 2 can switch to mean $z_2=-2\delta$, making absorption have probability at most $2/(\delta K)$ by the same reciprocal calculation. Its live mean is then $3-2\delta$, compared with the honest terminal payoff zero. With $d=-\delta<0$, player 3 can switch to mean $z_3=2\delta$, forcing almost-sure absorption with mean prize $3-2\delta$, compared with its honest long-run payoff at most $6/(\delta K)$. These tests use $0<\delta<1/2$ and $K\ge4D^2/\delta$. They give gains approaching three in both directions as $\delta\downarrow0$ and $K\delta\to\infty$. The estimates use the same capped chance of absorption and bounded receipt correction as above.

This table has a different uniform subgame-perfect payoff. Set $z_3=1$ everywhere, let player 2 play a fair independent sign, and have the stopper use score $u=3z_2-\delta$ with the same balance and attempt probability. The stopper always gets zero in expectation because player 2 is fair. Honest absorption has probability at most $2/(\delta K)$ from every live history. Against a player 2 deviation, the prize $b_2=z_2$ is at most the live target $3$, while the flow excess above $3$ is $3z_2$. Inequality (2), with $\underline\rho=1$, bounds that excess by $\delta+O_h(1/N)$ in average, including the bounded success-date correction. Against a player 3 deviation, the score and absorption chance are unchanged. The expected live reward is at most $1$ since player 2 stays fair, and any prize effect is bounded by the small absorption probability. Honestly the live rewards have means $(0,3,1)$, with the same absorption error. Thus this is a fixed root target, and taking $\delta$ small, $K$ large, then the history-specific horizon threshold gives the exact inequalities.

A concrete next test is to add $4z_3$ to player 2's prize $b_2$ in this three-player table. The static test has the same unique product, because the added prize is independent of player 2's action. The two small-drift deviations at that product have the same expected prizes, since player 3 is fair in the first deviation and the second deviation concerns player 3. The modified prize $4+z_2$ against $z_3=1$ exceeds the live target $3$ of the alternative construction, so the comparison against player 2 now needs a new bound on both the stopping probability and the selected prize. Establishing such a bound or finding a different credible payoff for this finite table is the next test.

The [follow-up proof](uniform-subgame-perfection-credible-caps.md#the-three-player-test) solves this test and extends the construction to several live states.
