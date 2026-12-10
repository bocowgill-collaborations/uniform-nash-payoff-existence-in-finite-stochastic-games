# Selecting decisions by their influence on trial success

Consider a finite public trial with independent actions, success event $E$, honest leaf law $\mu$, and $p=\mu(E)>0$. All unilateral actions have physical continuations. The tree depth and leaf set may grow along a sequence. This note gives a finite test for the [monitored repetition argument](monitored-relative-exit-trials.md) and selects actual supported decisions when that test fails. Probabilities used in selecting a decision describe play in the original game.

## Exact test for nonnegative scores

Fix player $i$. For each pure unilateral plan $b$, let $\mu_b$ be its leaf law, $r_b=\mu_b(E)/p$, and $\ell_b(\omega)=\mu_b(\omega)/\mu(\omega)$ at leaves of positive honest mass. Seek $A\ge0$ with $\mathbb E_\mu A=p$ and $\mathbb E_b A\le\mu_b(E)$ for every $b$. The inequalities extend by mixing to all behavioral deviations. Setting $A=0$ at honest-null leaves preserves feasibility. The success indicator so modified gives a feasible score.

The minimum of $\|A\|_2/p$ equals

$$
R=\sup_{\lambda_b\ge0}
\frac{(1-\sum_b\lambda_b r_b)_+}
{\|(1-\sum_b\lambda_b\ell_b)_+\|_{L^2(\mu)}}.
$$

Zero denominators can be discarded: feasibility precludes a positive numerator there. The minimum variance is $p^2(R^2-1)$. For the minimum of $\|A\|_\infty/p$, replace the denominator's $L^2$ by $L^1$.

Indeed, write $a=A/p$. The nonnegative $L^2$ ball of radius $R_0$ is compact and convex in this finite space. Its moment vectors $(\mathbb Ea,(\mathbb E[\ell_b a])_b)$ must meet $[1,\infty)\times\prod_b(-\infty,r_b]$. A feasible first coordinate above one can be scaled down. Separation says that intersection holds exactly when, for each $k\ge0$ and $\lambda\ge0$,

$$
k-\lambda\cdot r\le R_0\|(k-\textstyle\sum_b\lambda_b\ell_b)_+\|_2.
$$

The right side is the support function of the nonnegative ball. The case $k=0$ is automatic. Divide by $k>0$ for the formula. The nonnegative $L^\infty$ ball has the asserted $L^1$ support function.

For one simultaneous move the least-variance score is $A_i=\Pr(E\mid a_i)$ on honest actions. Supported pure-action constraints bind separately since their honest weighted average binds. Conditional Jensen attains the minimum. Unsupported actions can be assigned their physical conditional success probabilities. Across players the centered own-action projections are orthogonal and their variances sum to at most $p(1-p)$. With a fixed finite action table and variance at least $cp$ along $p\downarrow0$, some supported action $a$ has mass times squared conditional hazard $q_a^2$ at least $cp/|A_i|$, where $|A_i|$ here denotes the number of available actions. Its mass times $q_a$ is at most $p$, so its mass is of order $p$ and $q_a\ge c/|A_i|$. A subsequence fixes its label and limiting rivals. Continuity gives positive physical success from that unilateral move at the limit.

## A common veto defeats nonnegative scores

In a fixed two-date trial, two players independently enter with probability $t$. Joint entry opens a public gate, at which any of an arbitrary finite number $n$ of players can veto. Honest players approve. All other root tuples and any veto end in failure. Honest success has probability $p=t^2$. For each player, keeping its honest root play and vetoing at the gate has zero success and agrees with honesty on every closed-gate record. Every nonnegative calibrated score therefore vanishes on the closed-gate records. Its minimum variance is exactly $p(1-p)$ for every player. Nobody can produce success against the limiting initial rivals.

If every player independently approves with probability $1-t$, all voting actions have full support and $p=t^2(1-t)^n$. The same veto forces variance at least $p^2(t^{-2}-1)\sim p$. Yet each player's honest own-action projections of eventual success have total variance $O(t^3)=o(p)$: the first-date projection has variance at most $t^3$, and the voting projection has conditional variance at most $t$ when the gate opens. If the gate is a solved physical successor, declaring its entry as progress changes this to a one-date trial, with initial own-action variance $t^3(1-t)$. The next result keeps the original success event.

## Scores with different bounds on successful and failed leaves

The common-surplus argument in the [repetition theorem](monitored-relative-exit-trials.md) prices live failure at $W_i(s')=m_i(s')+z_i$, with $z_i\ge0$. At a live cutoff the player actually gets $m_i(s')$. For a score measuring $z_i(p-A_i)$, it therefore suffices that

$$
A_i\ge0\quad\text{on genuine success},\qquad A_i\ge-1\quad\text{on live failure}.
$$

Just before the final trial its player's cumulative score is at most the alarm threshold $h$. A success adds at most $z_ip$. A final live failure adds at most $z_ip+z_i$, and paying the actual floor then subtracts exactly $z_i$ from the benchmark. Earlier failures where the process continues have passed all alarms. This works even if another player's alarm or the risk budget stops play. Under the remaining hypotheses of the repetition theorem, one-sided calibration with honest equality and $z_i^2\operatorname{Var}_\mu A_i=o(p)$ suffice with these two bounds.

Let $V_h$ be the honest chance of eventual success, with prescribed continuations even off path. Given $i$'s action $a$ at $h$, write $V_a=\mathbb E[V_{h'}\mid h,a]$ against honest rivals and true transitions. Set $D(h,a)=V_a-V_h$, write $S_t$ for the accumulated $D$, and let

$$
v_i=\sum_h\Pr_\mu(h)\sum_a x_i(a\mid h)D(h,a)^2.
$$

Under honesty $S_t$ is a martingale with terminal second moment $v_i$. Every calibrated score, even one-sided with honest equality, has variance at least $v_i$. At a reached history change only the player's current action to a supported pure action and then resume honesty. The honest mixture of these deviations forces equality in each constraint. Thus a calibrated score minus the success indicator has the same conditional mean at each supported action as before that action. Conditioning and summing gives covariance $v_i$ between the score and $S_T$, which proves the lower bound. The unrestricted signed statistic $p+S_T$ attains the minimum and is unbiased under all unilateral strategies by telescoping. In particular $v_i\le p(1-p)$ using the success indicator as a competitor.

There is a score satisfying both leaf bounds, equality under every deviation, and $\operatorname{Var}_\mu A_i\le C\sqrt{p v_i}$ for a universal constant $C$. When $v_i>0$, let $\delta=(v_i/p)^{1/4}$. Start capital at $M_0=1+\delta$. While active, add $V_a-V_{h'}$ only if $|S_{\rm prev}+D(h,a)|\le\delta$. At the first breach skip this increment and freeze forever. The decision whether to take the increment uses only the history and the player's current move. The increment has conditional mean zero given those data under every unilateral deviation, by independent rival randomization. This includes honest-null histories. On each active prefix,

$$
M=1+\delta+p+S-V_h\in[0,1+2\delta+p].
$$

Freezing retains the previous capital. Thus $\mathbb E_b M_T=1+\delta$ under every deviation. The score $A_i=\mathbf1_E-1+M_T/(1+\delta)$ obeys both leaf bounds and is unbiased. Off the breach event, $A_i-p=[S_T+\delta(\mathbf1_E-p)]/(1+\delta)$. Its honest breach probability is at most $v_i/\delta^2$ by the martingale maximal inequality; on that event the score is uniformly bounded. Its variance is at most $2v_i+2\delta^2p+C_0v_i/\delta^2$, as claimed. If $v_i=0$, take $\delta=0$; the account never freezes honestly, giving the constant $p$.

Consequently $z_i^2v_i=o(p)$ is necessary and sufficient for suitable two-bound scores at bounded surplus, since $z_i^2\sqrt{v_i/p}=|z_i|\sqrt{z_i^2v_i/p}$. The shared veto no longer obstructs monitoring. Strategic variance can still be of order $p$ for several players, as shown by a one-stage union of two rare independent successes.

## Identifying an actual supported action when the test fails

Let $L_h$ be the least success probability $i$ can obtain, against the prescribed rivals, using only its honestly supported actions after $h$. This is attained by physical backward induction. Put $C_h=V_h-L_h$. For each supported action define

$$
X(h,a)=\mathbb E[L_{h'}\mid h,a]-L_h,\qquad J(h,a)=V_a-L_h.
$$

Then $0\le X\le J\le1$, and $D(h,a)=\mathbb E[C_{h'}-C_h\mid h,a]+X$. Define $\nu(h,a)=\Pr_\mu(h)x_i(a\mid h)X(h,a)$. From every honest history, the total expected future weight $X$ equals $C_h$, by telescoping $L$ up to its terminal value $\mathbf1_E$. Thus $\nu$ has total mass $C_{\rm root}\le p$.

Jensen gives $D^2\le\mathbb E[(C_{h'}-C_h+X)^2\mid h,a]$. Summing yields

$$
v_i\le -C_{\rm root}^2+\sum_{h,a}\nu(h,a)[2J(h,a)-X(h,a)]\le2\int J\,d\nu .
$$

Indeed $\mathbb E[C_{h'}-C_h\mid h]=-\mathbb E[X\mid h]$, so telescoping $C^2$ yields total expected squared increments $-C_{\rm root}^2+2\sum\mathbb E C_h X$. The mixed terms cancel those from expanding the Jensen bound. The remaining integrand is $2\mathbb E[C_{h'}\mid h,a]+X=2J-X$. At terminal leaves $C=0$.

If $v_i\ge cp$, supported decisions with $J\ge c/4$ have $\nu$-mass at least $cp/4$. Each such action followed by honest play raises success probability by at least $c/4$ relative to an attainable supported suppression plan from the same history. The tree depths can be unbounded along the sequence. Let $\tau$ first reach a history admitting such an action. The weight of all these decisions is at most $\mathbb E[\mathbf1_{\{\tau<\infty\}} C_\tau]\le\Pr(E,\tau<\infty)$, so their histories occur on a fixed share of honest successes.

Suppose the trial has bounded terminal payoffs and regret $r_j=o(p)$ for every player. Let $U_j(h)$ be its honest conditional payoff, $K_j(h)$ its full unilateral best-response value against fixed rivals, and $Z_j=K_j-U_j$. Each $Z_j$ is an honest nonnegative supermartingale starting at $r_j$. The nonnegative loss $K_i(h)-\mathbb E[K_i(h')\mid h,a_i]$ integrates to $r_i$ under honest occupation. Since $X\le1$, its mean on high-$J$ decisions under normalized $\nu$ is $o(1)$.

The mass of high-$Z_j$ starting histories with $Z_j>e$ is at most $r_j/e$: the chance of a first hit is at most $r_j/e$, and the conditional expected future total weight is at most one. The weight of edges with high-$Z_j$ successors is at most $2r_j/e$, including the first entering edge with weight at most one and all subsequent weight. Edges from a chosen $(h,a)$ are sampled using the actual conditional law of $h'$. Divide by the high-$J$ mass and then take $e$ to zero. Boundedness shows that the mean of each $Z_j(h)$ and $Z_j(h')$ vanishes there. Hence the marked supported action followed by honesty preserves its actor's actual conditional trial payoff to $o(1)$ in mean absolute difference. One can select a sequence of actual decisions with the fixed progress gap, that actor's payoff tie, and the small predecessor and conditional expected successor regret gaps for all players.

## Selecting a suppressing plan that preserves its player's payoff

One can modify the tested player's prescription before selecting the decision. Suppose $v_i\ge cp$ along a sequence with $p\to0$ and $r_i=o(p)$. Keep all rivals' prescriptions fixed. At each reached history put

$$
\ell(h,a)=K_i(h)-\mathbb E[K_i(h')\mid h,a]\ge0 .
$$

There is always some pure action with zero loss, including at honest-null histories. Choose $\delta\downarrow0$ with $r_i/\delta=o(p)$. In the modified policy sample $i$'s originally prescribed action. If taking it would push the sum of the actual losses $\ell$ on this path over $\delta$, replace it by a fixed zero-loss action; keep the sum of losses on the actions actually taken. This is an independent behavioral prescription: each new action distribution is the pushforward of a known honest marginal, and its accumulated cost depends only on the public history. Every action in its support keeps the total loss within $\delta$. Consequently, against the unchanged rivals, every continuation that selects only actions in this modified support pays $i$ between $K_i(h)-\delta$ and $K_i(h)$ from any history reached in the modified tree. The expected sum of losses telescopes to the difference between those payoffs and the best-response value.

The old and new honest trials can be coupled with probability $e\le r_i/\delta=o(p)$ of any attempted correction along their common path. Until the first attempted correction their actions and realized transitions agree. Under the old prescription its nonnegative total loss has expectation $r_i$, so an attempted correction has the claimed probability by Markov's inequality.

The influence $v_i$ is stable under this coupling even when the trial depth is large. Realize both trials using a common independent array of uniforms for players and chance at each date, padding after terminal leaves. Each original or modified action depends only on its own current uniform and its respective physical history. Let $\mathcal F_{t-1}$ contain all past uniforms and let $\mathcal F_{t,i}$ add just the tested player's date-$t$ uniform. On this common probability space, the difference of conditional expectations for these two nested sigma-fields is an orthogonal projection $P_t$. Its ranges are mutually orthogonal over dates by independence and the filtration. For either honest profile, applying $P_t$ to its own success indicator gives the prescribed $D$ on its realized history and action. In particular the squared norm of the sum of these projections is its $v_i$. The two success indicators differ on probability at most $e$, so contraction and the reverse triangle inequality give

$$
\big|\sqrt{v'_i}-\sqrt{v_i}\big|\le\sqrt{e}.
$$

Also $|p'-p|\le e$. Thus $v'_i\ge c'p'$ for any fixed $c'<c$ eventually. Apply the preceding decision-selection result to the modified profile. From a selected history a supported action followed by the repaired prescription gives probability of progress at least $c'/4$ above that of a supported suppression plan. Both options pay the tested player within $\delta$ of its original $K_i(h)$ against the original rivals.

One can choose the history and selected action in the original honest support, with original conditional regret vanishing for every player whose original root regret was $o(p)$. Indeed the same array couples the modified high-mark observations to original ones until the first attempted correction. Their mark weight on and after that time is at most $2e$: the crossing edge has $X\le1$, and the conditional expected subsequent total weight is $C_{h'}\le1$. For any fixed $b>0$, the probability that the modified trajectory visits an original gap $Z_j(h)>b$ is at most $e+r_j/b$, by coupling up to the first correction and the original supermartingale bound. Its mark weight is at most that quantity at starting nodes and at most twice that on entering edges. Normalize by the high-mark mass of order $p$. This proves the assertion by first fixing $b$, then taking $b$ to zero. In particular the two physical options preserve the player's original conditional honest payoff at the selected history up to $o(1)$.

Both continuations can use only actions in the **original support throughout**. In the repair, use instead $K_i^\circ(h)$, the best-response value restricted to old supported actions against the same rivals. Its root gap from honesty is at most $r_i$, and some old supported action now has zero loss at every history. The preceding budget and coupling proofs are unchanged. Both policies pay in $[K_i^\circ(h)-\delta,K_i^\circ(h)]$. Remove high marks at histories with $Z_i(h)>\delta$; their total weight is at most $e+r_i/\delta=o(p)$. On the remaining marks $0\le K_i(h)-K_i^\circ(h)\le Z_i(h)\le\delta$. Both policies there pay between $K_i(h)-2\delta$ and $K_i(h)$. The set of all marked opportunities is a fixed event after selecting the finite tree; its positive share of honest successes also transfers to the original law up to $e=o(p)$.

This still leaves incentive comparisons for the rivals whose continuation payoffs the switch changes. The tested player is the only one whose future action distribution has been repaired. The argument neither bounds all other players' best responses to the repaired prescription nor supplies physical routing to its history or agreement of surplus vectors across restart states. The full conjecture remains unresolved.

In fact rival regret after the repair can stay one with identical honest laws. At the root player 2 chooses Safe or Challenge, prescribing Safe. After Safe, player 1 chooses Probe with probability $p$ and otherwise passes. Probe is the designated success, and either outcome pays $(0,0)$. After Challenge, player 1 chooses between $(0,0)$, its prescription, and $(1,1)$. These latter leaves can be designated successes. Original regrets are zero from the root, with $v_1=p(1-p)$. A loss budget below one switches the off-path Challenge response to $(1,1)$. The honest laws agree but player 2 can now profit by one. For a full-support version prescribe Challenge with probability $t=o(p)$, and prescribe the $(1,1)$ response there with probability $t$. Both original regrets are $t(1-t)$. The correction probability is at most $t$, the success probability is asymptotic to $p$, and choosing Challenge surely against the repaired response gains $1-t$. Thus keeping the original response only at previously unreachable histories cannot generally restore rival comparisons.

The finite separation formula, veto example, stopped-capital argument, influence estimate, and supported payoff repair received an independent paper check. No computation or Lean build was run.
