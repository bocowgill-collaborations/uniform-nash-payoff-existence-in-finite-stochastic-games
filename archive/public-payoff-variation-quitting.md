# Public payoff variation in diffuse quitting games

Consider a finite quitting game with terminal vector $r(S)$ if the nonempty set $S$ quits first, and constant live payoff $c$. Subtract each player's own solo receipt from all of that player's payoffs. Put $A_{ij}=r_i(\{j\})$, so $A_{ii}=0$. Actions are public, moves simultaneous, and players randomize independently conditional on the observed history. An external public signal before a stage is allowed in the necessary condition. A profile and its deviations may depend on all observed signals. All estimates below are paper proofs.

**Theorem.** Suppose a sequence of profiles has terminal Nash regret tending to zero, honest nonabsorption probability tending to zero, and $\lambda=\mathbb E\sum_t H_t h_t^2\to0$ in the notation below. Let $W$ be a positive diagonal matrix such that $B=WA$ is symmetric. Then $P=\{x\in\Delta: Ax\ge0\}$ is nonempty. Put $m=\min_{x\in P}x^\top Bx$. The variation of the conditional eventual solo shares satisfies

$$
\liminf\left[-\sum_{t\ge1}\mathbb E H_t(1-h_t)^2\,
             \Delta x_{t+1}^{\top} B\Delta x_{t+1}\right]\ge 2m .
\tag{1}
$$

Here $\Delta$ denotes the innovation from the *new public signal after unanimous continuation*. The initial signal is observed before $x_1$ is recorded. If some $c_i<0$, vanishing terminal regret implies the nonabsorption hypothesis. Uniform horizon regret implies terminal regret by dominated convergence for each fixed behavioral deviation and then taking the supremum.

For the four-player matrix with partners $1,2$ and $3,4$, partner receipts $4$, and nonpartner receipts $-1$, let $\Pi_-$ be orthogonal projection onto the span of $(1,-1,0,0)$ and $(0,0,1,-1)$. Let $V_t$ be the honest conditional actual terminal payoff. Then

$$
\liminf \sum_{t\ge1}\mathbb E H_t(1-h_t)^2
                   \|\Pi_-\Delta V_{t+1}\|_2^2\ \ge\ 4/3 .
\tag{2}
$$

The constant is attained in the limit for every fixed bounded table of simultaneous-quit and live rewards. The attaining profiles use public signals. In the original game of FC #7957 such signals are unavailable.

## The survival law

Sample public signals along the counterfactual history in which all players continue, using the signal law at that history. This is the ghost probability space; $\mathbb E$ below denotes its expectation. Let $\mathcal F_t$ contain its signals through date $t$. The quitting probabilities $p_{it}$ are $\mathcal F_t$-measurable, $h_t=1-\prod_i(1-p_{it})$, $\rho_t=1-h_t$, and $H_1=1$, $H_{t+1}=H_t\rho_t$. The actual probability of reaching a date-$t$ ghost event $D\in\mathcal F_t$ while alive is $\mathbb E[H_t1_D]$. Conditional on all players continuing, the next signal has the ghost transition law. At histories with $H_t=0$ values may be assigned arbitrarily.

Designate a representative from the first quitting coalition, using any fixed conditional tie-breaking rule, and a fixed default player if nobody ever quits. This is bookkeeping and requires no observed extra randomization. Let $b_t$ be the representative's conditional distribution given absorption now, arbitrary at $h_t=0$. Let $x_t$ be its conditional distribution given arrival alive after the current signal. With $\mathbb E_t$ conditional ghost expectation and $\Delta f_{t+1}=f_{t+1}-\mathbb E_t f_{t+1}$,

$$
x_t=h_tb_t+\rho_t\mathbb E_t x_{t+1}.
\tag{3}
$$

Write $Y_t=x_t^\top Bx_t$. Squaring (3), taking expectations and summing gives the exact finite identity

$$
\begin{aligned}
2\sum_{t=1}^T\mathbb E H_th_tb_t^\top Bx_t
={}&\mathbb E Y_1-\mathbb E H_{T+1}Y_{T+1}
+\sum_{t=1}^T\mathbb E H_{t+1}h_tY_{t+1}\\
&+\sum_{t=1}^T\mathbb E H_th_t^2 b_t^\top Bb_t
+\sum_{t=1}^T\mathbb E H_t\rho_t^2\Delta x_{t+1}^\top B\Delta x_{t+1}.
\end{aligned}
\tag{4}
$$

Indeed the pointwise identity before telescoping is $2h b^\top Bx=Y+h^2 b^\top Bb-\rho^2\mathbb E_tY'+\rho^2\mathbb E_t[\Delta x'^\top B\Delta x']$. The sum of the absolute expectations of the last terms is finite: reveal the actual coalition and then, upon survival, the next public signal, and form the bounded vector martingale of conditional mean representative indicators. Its contribution to total squared variation from these signal revelations is $\sum\mathbb E H_t\rho_t\|\Delta x_{t+1}\|^2\le1$ by orthogonality. The bound with $\rho_t^2$ follows since $\rho_t^2\le\rho_t$. The absolute endpoint in (4) is bounded in the limit by $\|B\|\Pr(\text{no absorption})$.

## Individual incentives and the two occupation measures

Fix a profile with ex ante terminal regret at most $\varepsilon$ for every player. On live histories let $U_{it}$ be player $i$'s best-response value against the prescribed opponents, $V_{it}$ the honest value, and $Q_{it}$ the value of quitting now. Put $g_{it}=U_{it}-V_{it}\ge0$. In a quitting game the response problem is a stopping problem. Measurable values and approximate optimal responses can also be obtained by optimizing up to a finite date and requiring never to quit thereafter. Any given strategy is approximated pointwise in realized payoff by these truncations under a common-randomness coupling: on paths with finite first quit the play eventually agrees, and on paths with nobody quitting the payoff agrees throughout. Dominated convergence gives the infinite-horizon supremum. The countable sequence of finite-date values gives measurable history-dependent approximate maximizers.

At each live history $U_i\ge Q_i$. It is also at least the value of continuing now and then responding optimally. Subtract the honest recursion from this Bellman inequality, retaining the slack on the honest quit action. This gives
$g_{it}\ge p_{it}(U_{it}-Q_{it})+\rho_t\mathbb E_t g_{i,t+1}$.
Consequently

$$
\sum_t\mathbb E H_t p_{it}(V_{it}-Q_{it})_+\le\varepsilon .
\tag{5}
$$

At the first live history with $g_{it}>\alpha$, switch to an approximately optimal response. The conditional gain at that point is at least $\alpha$ up to arbitrary approximation error, so the actual probability of any such visit is at most $\varepsilon/\alpha$. In particular if $c_i<0$, the nonabsorption probability is at most $\varepsilon/(-c_i)$. On actual paths with perpetual survival, $V_{it}\to c_i$ by bounded martingale convergence, and $h_t\to0$ almost surely there: the ghost law of these paths has density $H_\infty$ and $\prod_t(1-h_t)>0$ requires $\sum_t h_t<\infty$. Hence $Q_{it}\to0$ there, $g_{it}\ge Q_{it}-V_{it}$, and one may let $\alpha\uparrow-c_i$.

Let $F$ be the actual terminal vector (equal to $c$ on perpetual survival), $Z=Ae_J$ the singleton vector of the representative $J$, and $D$ the event of a tie or perpetual survival. Since $p_{it}\le h_t$ for each player, the product law bounds the tie probability by $\binom n2\lambda$. Thus $d=\Pr(D)\to0$. Write $e_t=\Pr(D\mid\text{alive, current history})$. Then $|V_{it}-(Ax_t)_i|\le C e_t$ and $|Q_{it}|\le C h_t$, with a constant depending only on the game. The latter inequality uses own solo payoff zero and the probability at most $h_t$ of a rival quit against a current deviation. The probability of ever visiting a live history with $e_t>\alpha$ is bounded by $d/\alpha$ by conditioning at first entrance. The probability of ever reaching $h_t>\alpha$ is at most $\lambda/\alpha^2$ by summing the live occupation bound.

For fixed $\alpha>0$ let a history be bad if any of $g_{it},e_t,h_t$ exceeds $\alpha$. Its first-visit probability is $o(1)$. At all other histories $(Ax_t)_i\ge -C'\alpha$, since $V_{it}\ge Q_{it}-g_{it}$. Bad histories also have mass $o(1)$ under each of the following measures:

- The root distribution and the measure $\mathbb E\sum_tH_th_t1_{\{\text{bad at }t\}}$ each give at most the first-visit probability, the latter by sampling the actual date of absorption.
- The measure $\mathbb E\sum_tH_{t+1}h_t1_{\{\text{bad at }t+1\}}$ gives at most twice the first-visit probability. At first visit the preceding charge is at most one. After first visit, the expected remaining charge is at most one conditional on that history, since $H_{t+1}h_t\le H_th_t$ and the absorption probabilities sum to at most the surviving mass. Formally, condition on the disjoint live first-visit stopping events and apply the same inequality to each future ghost subtree.

It follows from the root bound and compactness of the simplex that $P$ is nonempty. By compactness, the minimum of $x^\top Bx$ on the simplex with $Ax\ge-C'\alpha$ tends to $m$ as $\alpha\downarrow0$. The total mass of the second-date measure is $1-\Pr(\text{no absorption})-\lambda\to1$. Thus the root term and the successor occupation term in (4) each have limit inferior at least $m$.

It remains to bound the left side. The inequality $h_t b_{it}\le p_{it}$ holds for every representative rule. For $W=\operatorname{diag}(w_i)$, positivity and (5) give

$$
\sum_t\mathbb E H_th_t b_t^\top Bx_t
\le \sum_i w_i\varepsilon+
C\sum_t\mathbb E H_th_t(e_t+h_t) .
$$

Indeed $h b_i(Ax)_i\le p_i(V_i-Q_i)_++C h b_i(e+h)$. The last expression tends to zero by the first-date bad-history estimate, $\sum\mathbb E H_th_t\le1$, and $\lambda\to0$, taking $\alpha\downarrow0$. The remaining $h_t^2$ term in (4) is $O(\lambda)$. These estimates in (4) prove (1).

The same public innovation operator is stable for the actual payoff. The martingale of conditional means of $F-Z$ has total squared variation at most $\mathbb E\|F-Z\|^2=O(d)$. Keeping just the public-signal increments gives
$\sum_t\mathbb E H_t\rho_t^2\|\Delta V_{t+1}-A\Delta x_{t+1}\|^2=O(d)$.
By the triangle inequality in weighted $L^2$, projected payoff-variation norms therefore change by $o(1)$ upon this substitution.

## The partner matrix

Take $W=I$. If $u=Ax\ge0$, then $\sum_i u_i=2$. Put $s=u_1+u_2$ and $t=x_1+x_2=(s+2)/6$. The differences satisfy $x_1-x_2=-(u_1-u_2)/4$ and $x_3-x_4=-(u_3-u_4)/4$. Therefore

$$
x^\top Ax
=\frac{ts+(1-t)(2-s)}2
-\frac{(u_1-u_2)^2+(u_3-u_4)^2}{8}
\ge\frac16+\frac{s(2-s)}{12}.
$$

Equality at $s=2$ occurs for $u=(2,0,0,0)$ and $x=(1,7,2,2)/12$. Hence $m=1/6$. On the zero-sum subspace, $A$ has eigenvalue $-4$ on the range of $\Pi_-$ and eigenvalue $6$ on $(1,1,-1,-1)$. Since every $\Delta x$ has sum zero,
$-\Delta x^\top A\Delta x\le4\|\Pi_- \Delta x\|^2=\|\Pi_- A\Delta x\|^2/4$. Equation (1) gives (2) for $Ax$, and the martingale comparison gives it for $V$.

### A two-mode construction attaining the lower bound

The singleton table and a public-signal scheme appear in Solan and Solan, §2.5. The following choice of two modes, simultaneous small hazards and transition rate gives the sharp constant for (2). [Solan and Solan, *Quitting Games and Linear Complementarity Problems*](https://arxiv.org/pdf/1707.02598)

Use modes $+$ and $-$, with reference payoffs $u^+=(2,0,0,0)$ and $u^-=(0,2,0,0)$, starting in $+$. In mode $+$ choose rates $b^+=(0,2/3,1/6,1/6)$; in mode $-$ swap players 1 and 2. Fix a small $\ell>0$. Each player independently quits with probability $1-\exp(-\ell b_i)$. Thus $h=1-e^{-\ell}$ and $\rho=1-h$. Following unanimous continuation, switch mode with probability $k=h/(6\rho)$ using the next public signal. For small $h$ this is a probability. Direct multiplication gives
$Ab^+=(7/3,-1/3,0,0)$ and its coordinate swap in the other mode. In each mode,

$$
u=hAb+\rho[(1-k)u+k u^{\rm other}] .
\tag{6}
$$

For bookkeeping one may realize each action by an independent exponential clock of the indicated rate run for time $\ell$ (zero rates never ring); on a tie designate the earliest ringing clock. Equivalently use its conditional tie-breaking law given the coalition. The representative given absorption now has distribution $b$, by exponential competition. The reference terminal payoff $Ae_J$ has conditional value exactly $u$ by (6) and geometric absorption. Actual honest payoffs differ uniformly by $O(h)$ because conditional on any current mode a future tie has probability $O(h^2)/h=O(h)$.

Here are the incentive bounds against arbitrary unilateral behavioral deviations. In both modes every player faces total rival rate at least $1/3$, so even following a deviation every history has rival hazard at least $1-e^{-\ell/3}$. The expected remaining number of stages is $O(1/h)$ uniformly. The reference value from quitting now in the actual game is $O(h)$, bounded by a constant times the rival quit hazard. The reference one-step return $C_i$ from waiting, paying actual receipts on rival absorption and the new reference promise $u_i'$ on survival, equals $u_i+O(h^2)$ for all players: under the honest product the two actions average to $u_i+O(h^2)$ by (6), and either $p_i=0$, or $u_i=0$ and the return from quitting is $O(h)$ while $p_i=O(h)$. The honest average differs from (6) only on same-date ties, an event of probability $O(h^2)$. Thus the wait action adds at most $O(h^2)$ per live stage and the quit action adds at most $O(h)$ once, since all $u_i\ge0$. Telescoping these bounds up to absorption gives terminal gain at most $O(h)$ relative to $u_i$ for every deviation. This also gives $O(h)$ Nash regret relative to the honest payoff. With bounded rewards the difference between expected $N$-stage and terminal payoff for any deviation and the honest profile is $O(1/(Nh))$ uniformly. Hence each small choice of $h$ works across all sufficiently large horizons.

The only public innovations come from the surviving mode transition. The two-mode reference payoff variance at each such transition is $8k(1-k)$ entirely in the range of $\Pi_-$. The total in (2) for this payoff is exactly

$$
\frac{\rho^2}{h}\,8k(1-k)=\frac{4}{3}\rho(1-k)\ \longrightarrow\ \frac{4}{3}.
$$

The martingale comparison transfers the limit to the actual honest payoff. Here $\lambda=h$, and perpetual survival has probability zero under honest play.

## Consequence for unmediated play and remaining gap

With no public signal, unanimous continuation has a unique public history at each date and all these innovations vanish. Thus a diffuse sequence requires $m=0$. Because $B=WA$ with positive weights, this is equivalent to some $x\in\Delta$ satisfying $Ax\ge0$ and $x_i(Ax)_i=0$ for every $i$. Conversely such an $x$ gives a stationary diffuse sequence if every live reward is at most its own solo receipt. For small $\ell$ let players independently quit with probabilities $1-e^{-\ell x_i}$. Honest terminal values tend to $Ax$. If two or more coordinates of $x$ are positive, every player faces a fixed positive fraction of $\ell$ as rival hazard. At a mixing player's coordinate $(Ax)_i=0$, quitting now earns $O(\ell)$ and indefinitely waiting earns $O(\ell)$ because the rivals' weighted singleton sum equals zero; ties are negligible. At an inactive player's coordinate waiting earns $(Ax)_i+O(\ell)$ and quitting earns $O(\ell)$. In the stationary rival environment any behavioral response has terminal value at most the larger of quitting now and waiting indefinitely: conditioning on absence of a rival quit up to a chosen date, current quit has the same expected receipt at every date, and the first rival quit conditional on occurring has a fixed receipt distribution. One may equivalently use the constant maximum as a supermartingale bound. The rivals' geometric tail converts these terminal estimates to horizon-uniform ones. With a sole active player $i$, all of that player's realized payoffs are at most its zero solo, even when it waits forever. Each other player faces a geometric hazard and the same comparison applies. This proves the converse under the indicated live payoff condition.

For the partner table, (2) excludes every unmediated diffuse vanishing-regret sequence. An ordinary uniform equilibrium could still put positive absorption mass on dates with nonvanishing conditional hazard. Establishing existence or impossibility for that branch, and then passing to general finite stochastic games, remains open here. No Lean verification of this argument is asserted.
