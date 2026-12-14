# Credible continuation caps for uniform subgame perfection

The exact [FC #7960 target](uniform-subgame-perfection.md) remains open here. These proofs use the public-history model of the [independent #7957 replay](../verification/fc7957/README.md). The three-player test at the end of the [previous benchmark](uniform-subgame-perfection-benchmarks.md) has uniform subgame-perfect witnesses. The construction extends to several live states and allows some unilateral vetoes of absorption.

## The part of Schiffner's tracker that transfers

In the unsupported branch of `child_profiles`, the cap is $m_i(t)+\xi$ for the player $i$ who can unilaterally produce the recorded unsupported action, at the actual successor $t$. The parent needs $m_i(t)+\xi\le W_i(a,t)+e$. This also enters `Feasible.omitted`, which compares each omitted action against the expected successor minmax. In the question's common-payoff test, a credible continuation gives both players at least $1-\varepsilon$ at large horizons, while the cap at player 1's minmax is zero. The continuation payment and its parent quotation must be revised together. [`child_profiles` and `offer_join`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/OfferJoin.lean#L41-L156) · [`Feasible.omitted` and `shifted_cost`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/CostRecursion.lean#L20-L152)

Schiffner's `Control.lower_step` has an exact gain and bias interpretation. With sign $-1$, write $P(h)$ for the signed potential, $u(h)\ge0$ for the public balance, $\gamma_0>0$ for the initial schedule step, $B$ for the reward bound, and $\delta$ for the tracker tolerance. Then $-\mathrm{lower}(n)/\gamma_0=nU(h)+b(h)$ with

$$
 U(h)=-P(h)+2\delta,\qquad
 b(h)=L u(h)+(B+\delta-P(h))/\gamma_0\ge0 .
$$

The one-step upper estimate for all $n\ge0$ is equivalent to $\mathbb E U(h')\le U(h)$ and $\mathbb E[g_i+b(h')]\le U(h)+b(h)$. The conditional expectations use the actual action and successor law. In any proposed continuation, these two inequalities for every pure unilateral row imply, by conditional linearity and summation, that every adaptive deviation earns at most

$$
 U(h)+\frac{b(h)-\inf b}{N}.
$$

An additive $\eta$ in the stage inequality adds $\eta$ to the average. The proof requires a lower bound on $b$ and finiteness of $b(h)$ at the entry history. It permits $b$ to grow with history. An honest lower estimate near the same $U(h)$ gives an all-history Nash test. Schiffner supplies the inequalities for a single targeted player by selecting that player's opponents. Making them compatible with one product profile and honest payoffs for all players is an additional requirement. [`Control.lower_step` and `Control.sum_bound`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/DiscountedUniform.lean#L128-L194)

## A temporary cap with incentives for the players administering it

Let $S$ be a finite state space with live states and permanent absorbing states $F$. At $t\in F$ every action gives the same permanent vector $r(t)$. Let $V_i(s)$ be candidate gain functions, with $V_i(t)=r_i(t)$ on $F$. All stage rewards and $V_i$ are bounded in absolute value by $B\ge1$.

Fix one player $c$ who can change its own mixture to attempt absorption, and a set $J$ of other players whose actions will be monitored. For each live state, specify a normal product $x^0$ and a product $x^{j,0}$ for each $j\in J$. Specify also $x^{j,1}$, which agrees with $x^{j,0}$ on all marginals other than $c$'s. Call the products with superscript $0$ the base products, including $x^0$. The $1$ product will be used with small probability in the region that caps $j$. In every action test below, a pure override changes only the indicated player's marginal. Probabilities and expectations refer to one step at the current live state.

Assume the following conditions.

1. **Base gain.** At every base product, $\mathbb E V_i(S')=V_i(s)$ for every player. Against any unilateral override of a player $i\ne c$ at any base product, $\mathbb E V_i(S')\le V_i(s)$. For $c$, this last inequality holds against every pure $c$ action at all the prescribed opponents' products.
2. **Band cap.** In $x^{j,1}$, every pure override by $j$ has $\mathbb E V_j(S')\le V_j(s)$.
3. **Normal flow.** The expected stage reward at $x^0$ is $V_i(s)$ for every player. For each $i\notin J\cup\{c\}$ the same expectation under any unilateral override is at most $V_i(s)$. For $c$, each action at $x^0_{-c}$ satisfies $\mathbb E g_c - V_c(s)\le C_c\Pr(S'\in F)$ for some fixed $C_c\ge0$.
4. **Flow during a veto.** For each $j\in J$ there is $C_j\ge0$ such that for every pure action $d_j$ in its own band,

   $$
   \mathbb E_{d_j,x^{j,0}_{-j}}g_j-V_j(s)
   \ \le\ C_j\,\Pr_{d_j,x^{j,1}_{-j}}(S'\in F).
   $$

   By finiteness, the restriction here is that the base reward has no excess on rows with zero probability of absorption in the attempt product. A uniform positive absorption probability in all those rows is also sufficient.

**Theorem.** These conditions give the exact FC #7960 target with gain $V$ at every initial state. In particular the band product tests include a changed successor and a unilateral veto. Stage rewards in the attempted product are arbitrary.

### The public strategy

Choose $0<\delta\le1$ and put $D=2B+1$. Let $K\ge\max\{2D,4D^2/\delta\}$. Each $j\in J$ has a public balance $m_j$, initially $K$. A band is active if some $m_j\le K+D$. Choose one such $j$ by a fixed public order. In band $j$ prescribe the mixture of $x^{j,0}$ and $x^{j,1}$ with probability $p_j=m_j^{-2}$ on $x^{j,1}$. This is an independent product, since only $c$'s component changes. The other players use their specified band marginals. With no active band use $x^0$.

Let $a_j^0(s,d_j)=\mathbb E_{d_j,x^0_{-j}}g_j$. On a normal date let $u_j=a_j^0(s,d_j)-V_j(s)-\delta$ using the actual action $d_j$ of player $j$. On any band date use $u_j=-\delta$ for every $j$. Update $m_j'=m_j-u_j$ after survival. Every $|u_j|\le D$. On normal dates all balances exceed $K+D$, and on band dates they increase. Thus all balances stay above $K$ after every feasible history. For summations one may compute the same update on the absorption date and then freeze the balances. The strategy itself needs only the public states and realized actions.

### Rare bands against their administrators

Fix a starting history $h$ and either honest play or one deviating player $i$. Use $I_t$ for the indicator that date $t$ starts live. For every nondeviating $j\in J$, $\mathbb E[u_{j,t}\mid H_t]=-\delta$ at a live history $H_t$. On a normal date this follows from the fixed marginal of $j$, even after a unilateral action changes the actual successor or reward. On a band date it follows directly from the update rule. For $m\ge K$ and $|u|\le D$,

$$
 (m-u)^{-1}-m^{-1}
 =m^{-2}\left(u+\frac{u^2}{m-u}\right)
 \le m^{-2}\left(u+\frac{2D^2}{K}\right).
$$

Conditional expectation and summation, using the frozen balance after absorption, give

$$
 \mathbb E_h\sum_{t\le N} I_t m_{j,t}^{-2}\le \frac{2}{\delta m_j(h)}.
 \tag{1}
$$

Write $Q=2|J|/(\delta K)$ and $R_h=(K+D)^2\sum_{j\in J}2/(\delta m_j(h))$. The expected number of dates at which a nondeviating $j$ has the active band is at most $(K+D)^2$ times its bound in (1). When $c$ follows the prescription, the sum of probabilities of using the attempt component in such bands is at most $Q$. These statements hold even when a deviation alters the absorption law or prolongs survival. Under honest play all bands obey these bounds. Under a deviation by $c$, the date count $R_h$ still bounds all band dates.

### Comparison over the full horizon

In honest play, the expected gain is preserved on every base component. A band attempt changes its conditional expectation by at most $2B$. Consequently, for all $t\le N+1$,

$$
 |\mathbb E_h V_i(S_t)-V_i(s(h))|\le 2BQ.
$$

Against a deviating $i\ne c$, expected gain cannot increase in the base components or in the attempt component of $i$'s own band. Any positive drift is confined to attempts in other bands, with cumulative expectation bounded by $2BQ$. Against a deviating $c$ the gain is a supermartingale by condition 1, including when $c$ changes its attempt date or absorption policy. Thus for every deviation $\mathbb E_h V_i(S_t)\le V_i(s(h))+2BQ$.

For stage rewards, compare $g_i$ directly to $V_i(S_t)$. Honest normal dates have zero expected excess and the expected absolute total error from honest band dates is at most $2BR_h$. Against a monitored player $j$, on normal dates the conditional expected excess is $u_j+\delta$, and on band dates this expression is zero. Hence the total expected normal excess through $N$ is at most $m_j(h)-K+\delta N$ by telescoping the balance.

In $j$'s own band the one-stage excess is at most $C_j e_j+2Bp_j$, where $e_j$ is its absorption probability under the attempt product for the current pure override. The actual conditional absorption hazard is at least $p_j e_j$. In that band $p_j\ge(K+D)^{-2}$, so $\mathbb E\sum e_j\le(K+D)^2$, using that absorption happens at most once. Also $p_j\le K^{-2}$, which bounds the second term even if the deviator vetoes every attempt. Other bands contribute at most $2BR_h$. For an unmonitored player all bands are covered by $2BR_h$, and normal excess is nonpositive. For $c$, the normal excess is at most $C_c$ in total expectation by the absorption charge, and the band excess is at most $2BR_h$.

An absorbing date has $g_i=V_i(S_t)$. Combining the gain and flow estimates, with

$$
 L_h=2BR_h+C_c+\max\bigl(\{m_j(h)-K+C_j(K+D)^2:j\in J\}\cup\{0\}\bigr),
$$

gives, for every horizon and every continuation deviation,

$$
 \begin{aligned}
 |\gamma_i^N(h,\sigma)-V_i(s(h))| &\le 2BQ+2BR_h/N,\\
 \gamma_i^N(h,\tau_i,\sigma_{-i}) &\le V_i(s(h))+2BQ+\delta+2B/K^2+L_h/N .
 \end{aligned}
$$

Choose $\delta$ small, then $K$ large, then a threshold at each history for its finite $1/N$ terms. The finitely many initial histories give one common root threshold. The estimates apply to arbitrary deviations that depend on the horizon, including deviations by the players administering any band after an off-path history. The constants $V_i(s)$ precede the tolerance. $\square$

The normal reward equality and all flow inequalities can also use the corrected reward $g_i(s,a)+\mathbb E[b_i(S')-b_i(s)\mid s,a]$ for any fixed state function $b_i$. This correction telescopes under all unilateral policies, at average cost at most $2\|b_i\|_\infty/N$. The gain inequalities remain expressed in the original $V_i$.

The probability charge in condition 4 can also be replaced by a decrease of a bounded state function $A_j$. Require $A_j$ to be superharmonic for pure $j$ overrides in all base products and in its own attempt product. Charge the base stage excess to $C_j(A_j(s)-\mathbb E_{\mathrm{attempt}}A_j(S'))$. Under a $j$ deviation, the expected sum of these own-band decreases weighted by $p_j$ is at most $(1+Q)\operatorname{osc} A_j$. Indeed, the base and own attempt components have nonnegative mean decreases, the contributions of other attempt components have total expected magnitude at most $Q\operatorname{osc} A_j$, and the total change of $A_j$ telescopes. The proof replaces $C_j(K+D)^2$ by $C_j(K+D)^2(1+Q)\operatorname{osc} A_j$ in $L_h$. This allows a band attempt to make progress through additional live states before absorption.

## The three-player test

Use the previous table with $x,z\in\{-1,1\}$ chosen by players 2 and 3. Player 1 decides whether to continue or absorb. Continue pays $(0,3+x+2xz,z-2xz)$ and stays live. Absorb pays the vector below, repeated forever.

$$
 b(x,z)=(x,-x+2xz+C+Mz,\ 3-z-2xz).
$$

The previous test has $C=0,M=4$. The formula allows any additive transfer to player 2's prize that depends only on player 3's binary action. Set $W=C+M/2$.

**If $W\le3$, use the band theorem with target $(0,3,1)$ and $J=\{2\}$.** Player 2 is fair in both modes. Player 3 uses $z=1$ in normal play, and uses $\mathbb E z=1/2$ in the band. Player 1 continues in the base products and absorbs in the band's attempt component. Player 1's expected reward and gain are zero against every policy because player 2 is fair conditional on the public past. In normal play player 3's own flow under a pure choice is $z$, so its best response is the prescribed $1$. In the band the expected prize under either own action $x$ of player 2 is precisely $W$, since $-1+2\mathbb E z=0$. This supplies its gain cap, and every attempt absorbs, so the flow condition holds with finite $C_2$. All base transitions return to the one live state. The theorem applies, including immediately after any recorded entry into the band.

**An absorbing target $(0,W,5/2)$ is available for every $C,M$.** Prescribe player 2 fair and $\mathbb E z=1/2$ at every live history. The stopper uses probability $p=m^{-2}$ of absorbing and updates on each live date by $m'=\max(K,m-u)$ with $u=\delta+z-1/2$, including a hypothetical update on the absorption date for the estimates. Take $D\ge\sup|u|$ and $K\ge2D$. The reflection increment has size at most $D$ and can be positive only at $m<K+D$, where absorption hazard is at least $(K+D)^{-2}$. Under any deviation by a nonstopper, its expected total is at most $D(K+D)^2$. The pathwise update therefore yields

$$
 \mathbb E_h\sum_{t\le N} I_t u_t\le m(h)-K+D(K+D)^2 .
$$

Under honest play or any player 2 deviation the conditional mean of $u$ is $\delta$, so the expected number of live dates is bounded by the displayed right-hand side divided by $\delta$, for all $N$. Each terminal payout has mean $W$ for player 2 regardless of its action, and $5/2$ for player 3 under honest play. Therefore honest averages approach the absorbing target, and every player 2 continuation payoff is within $O_h(1/N)$ of $W$, uniformly over deviations. The stopper always has expected payoff zero against fair $x$.

Against player 3, the expected live flow is at most $1$. Its excess prize over $5/2$ is $-(z-1/2)=\delta-u$. The reciprocal inequality used in (1), now with reflection, gives $\mathbb E_h\sum_{t\le k}I_t p_tu_t\ge-(1+2D^2)/K$ at each $k$, since $\mathbb E_h\sum I_t p_t\le1$. Sum this bound for $k=1,\ldots,N$ to control the weights $N-t+1$ on prizes at each absorption date. The resulting deviation average is at most $5/2+\delta+(1+2D^2)/K$ when the exit date pays the prize. Any original exit-stage convention adds at most $2B/N$. Choosing $\delta$ and $K$ before the history-specific threshold gives the exact target. For the requested $+4z$ change both $(0,3,1)$ and $(0,2,5/2)$ are available.

### A veto variant

Keep the Continue payoff table. On an attempt, $x=1$ now vetoes absorption, leaves the state live, and gives the Continue payoff. When $x=-1$, an attempt succeeds immediately and pays $(9/10-z,6-2z,3+z)$ forever. The band theorem gives the live target $(0,3,1/2)$. In normal play player 1 continues, player 2 uses $x=1$, and player 3 uses mean $z=-1/2$. Thus player 2 is indifferent between either sign in normal play, and every player 1 action leaves play live against $x=1$. Monitor only player 3. In its band player 1 continues in both components, player 2 uses mean $x=1/2$, and player 3 uses $z=1$. The base flow of player 3 is then zero for either of its own actions. The gate's unilateral attempt against the band's prescribed $z=1$ has a nonpositive prize on success and zero flow on veto. These comparisons give all four hypotheses, with zero absorption in both prescribed products. The temporary band changes live flows while deterring deviations by its administrators.

No stationary profile meets the uniform Nash test for this table at $\varepsilon<1/20$. Write $p$ for the attempt probability, $q$ for the probability of $x=-1$, $s=1-2q$, and $r$ for the mean of $z$. If $pq>0$, honest play absorbs almost surely. Player 3 can gain $1-r$ by choosing $z=1$ forever, and player 1 can get zero by continuing forever in place of its honest $9/10-r$. Regret at most $\varepsilon$ would give $r\ge1-\varepsilon$ and $r\le9/10+\varepsilon$, which require $\varepsilon\ge1/20$. If $p>0$ and $q=0$, honest play stays live. Player 3 can get $1$ in place of $-r$, forcing $r\le-1+\varepsilon$. Player 2 can choose $x=-1$ forever and get $6-2r$ in place of $4+2r$, which forces $\varepsilon\ge6/5$.

If $p=0$ and $q=0$, player 3 again forces $r\le-1+\varepsilon$. Player 2 now gains $-2(1+2r)\ge2-4\varepsilon$ by choosing $x=-1$, which exceeds $\varepsilon$. If $p=0$ and $q>0$, player 1 can attempt every date for limiting payoff $9/10-r$. The cap by tolerance from honest zero requires $r\ge9/10-\varepsilon>4/5$. Player 2's gain from changing to $x=1$ is $(1-s)(1+2r)$, so $s\ge1-\varepsilon/(1+2r)>3/4$. Player 3's gain from $z=-1$ is then $(2s-1)(1+r)>9/10$, a contradiction. All these comparisons use fixed deviations whose limiting expected Cesàro payoffs exist. The positive all-history construction shows the obstruction is to stationary play.

## A block use of the verified #7957 theorem

Suppose one ordinary uniform Nash vector $w$ works from every physical state, with the same $w$ at every start. Fix a small tolerance $\eta$ and a block length $L$ at least the ordinary cutoff. In every block use the ordinary profile, starting a fresh copy at the current state. At a public history inside a block, the current block runs using the actual local history up to the next reset, even if that local history has zero honest probability. A unilateral deviation may steer the next block's initial state but cannot change the common payoff comparison. Each complete block, conditional on its entry state and past, gives honest payoff within $\eta$ of $w$, and any deviation at most $w+2\eta$. At most $2L$ dates lie in the first and last partial blocks, with payoff difference at most $2B$ per date. Thus from all histories honest average differs from $w$ by at most $\eta+4BL/N$ and regret is at most $3\eta+8BL/N$. The construction yields the exact target.

For a class where the premise follows from #7957, suppose there is a routing profile that reaches a fixed public state $s_*$ almost surely from every state against every fixed unilateral continuation. The hitting time $T$ has tail converging to zero uniformly over deviations. To see this, for every player and start the behavioral deviation space is a compact product of finite-dimensional simplexes. The probabilities $\Pr_\tau(T>k)$ are continuous cylinder functions, decreasing pointwise to zero. If their suprema stayed above a positive number, nested nonempty closed tail superlevel sets would have a common point, contradicting almost-sure hitting. Taking a finite maximum over players and states preserves the conclusion. Consequently $\sup_\tau\mathbb E_\tau[\min(T,N)]/N\to0$ by summing these tails. Choose an ordinary #7957 target at $s_*$ and route first, restarting its witness at the actual hit. For a remaining horizon shorter than its cutoff $L_0$, the residual error in total payoff is at most $2BL_0$ on each path. The pre-hit error is at most $2B\mathbb E[\min(T,N)]$. All longer residual horizons have the ordinary bound, conditional on entry. Thus the same ordinary target works from every state. Applying the block result gives the exact #7960 quantifiers in this routing class, even with an infinite expected routing time.

## What prevents the same argument for the full cost recursion

**Entry at a deviator-selected date.** If a continuation with cap $c_i(Z)$ is entered at date $T$ and history $Z$, let $L_\alpha(Z)$ be its upper cutoff at precision $\alpha$. Assume $|g_i|,|c_i|\le B$. Write $n=(N-T)_+$. Freezing a virtual continuation at its quote $c_i(Z)$ gives an upper comparison for the physical post-entry expected sum, with error at most

$$
 \alpha N+2B\,\mathbb E[\min\{n,L_\alpha(Z)\}\mathbf 1_{\{T<N\}}].
 \tag{2}
$$

Condition on the entry history and split according to whether $n\ge L_\alpha(Z)$. The cutoff for a long residual applies to the actual continuation deviation. For a short residual the absolute payoff bound gives $2Bn$. Uniform $o(N)$ control of the second term is enough, and a finite library of fresh-start modes gives it immediately.

History-specific cutoff finiteness alone does not suffice. In one permanently live state, let player 1 choose Wait or Trigger, and let player 2 set player 1's stage payoff to zero or one. Player 2 earns zero everywhere. Prescribe Wait and payoff zero, except that after the first Trigger at date $k$ player 2 pays one for $k^2$ dates and then zero forever. At every installed child both players are exact Nash at every horizon and the large-horizon cap is zero, player 1's minmax. At the root a deviation triggering at $\lceil\sqrt N\rceil$ earns $1-O(N^{-1/2})$. This refutes the pasting step with pointwise thresholds. Paying zero at every history solves the game.

**One common threshold over all histories is too strong.** Use the zero-sum Big Match. Row can Continue or Quit. Against columns L and R, Continue gives row $1$ and $0$ and stays live, and Quit gives row $0$ and $1$ forever, including on the exit date. At any fixed horizon, against a given column strategy row can get at least $1/2$ from every live history by quitting if the current R probability is at least $1/2$, and continuing otherwise. The guarantee follows by backward induction. Suppose an $\varepsilon$-profile with $\varepsilon<1/4$ satisfied the continuation inequalities at every live history for all horizons $N\ge H$, with one $H\ge2$. The two Nash tests would imply that this fixed row strategy secures $c=1/2-2\varepsilon>0$ against every column continuation at all such horizons and histories. Against L forever the limiting row payoff is the probability of never quitting, so its quit hazards along that path tend to zero. Against R forever at horizon $H$, row's average is at most the chance of quitting by $H$. Thus at each live history the sum of the first $H$ hazards on its all-R path is at least $c$.

Choose $0<r<c/(1+c)$ and thresholds $\eta_0,\ldots,\eta_{H-1}$ with $\eta_{H-1}=c/H$ and $\eta_{j-1}/\eta_j=r/H$. Column repeats the following procedure. Play L until a live history with current hazard below $\eta_0$. If still live, inspect the hypothetical all-R chain from there, and take the first index $k$ with hazard $q_k\ge\eta_k$. It exists, and $k\ge1$. Play R for $k$ dates, then L. The probability of a prize-one quit in this scan is at most $\sum_{j<k}\eta_j\le r q_k$, conditional on reaching the scan. The probability of a prize-zero quit at its final date is at least $(1-r)q_k$. Every L-prefix quit also pays zero. Each procedure therefore terminates with conditional probability at least $(1-r)\eta_1$, and its prize-one probability is at most $r/(1-r)$ times its prize-zero probability. All prefixes and scans have finite length on survival at the given history. Summing across procedures gives almost-sure termination and expected terminal payout at most $r/(1-r)<c$. Bounded convergence contradicts row's guarantee. The Big Match satisfies the requested history-dependent quantifiers by the [constant-sum tracker argument](uniform-subgame-perfection-benchmarks.md#further-finite-state-cases).

**One switch per deviator.** A finite library can enforce credibility jointly without assuming each base plan is already a continuation equilibrium. Use a root mode and one mode $i$ for each player. In each mode $k$, play a base profile for the actual state and its mode-local history. On an unsupported action by $i\ne k$, switch to mode $i$ and restart its base at the actual successor. If more than one player has an unsupported action, use a deterministic owner selection. In mode $i$, unsupported actions by $i$ do not switch modes. A unilateral deviation by $i$ from any history causes at most one switch. Honest play causes none. To get the result at tolerance $\eta+\alpha+o_h(1)$ it suffices to verify two properties. First, after a fresh start in mode $i$ at each state, the base opponents cap all player $i$ deviations by $c_i(s)+\alpha$ at one common large-horizon cutoff. Second, from every mode history and for every player $i$, the stopped comparison, paying $c_i(S')$ starting on entry into mode $i$, has regret at most $\eta+o_h(1)$ against the honest base. For $i$ already in mode $i$, use its full base comparison. The gain and bias inequalities above can be used for this virtual comparison by assigning the entry quote as the next gain and freezing it after entry, with next bias zero. Substituting the actual suffix then costs at most $\alpha+O(1/N)$ by (2), since there are finitely many fresh starts. This verifies incentive tests for administrators, including their ability to switch modes, if the two simultaneous properties hold.

**A single judge's error need not remain small at later histories.** In a two-stage test, the only marked event is player 1 first drawing $a$ with honest probability $q^2$, then player 2 drawing $x$ with honest probability $q$, where $0<q<1/4$. If the sole marked history is labeled player 2, player 1 can force $a$ at the root and the miss probability is $q>\sqrt{q^3}$. If the marked history is labeled player 1, from history $a$ player 2 can force $x$ and the miss probability is $1>\sqrt q$. Even choosing label 2 with probability $\lambda$ would require $\lambda\le\sqrt q$ at the root and $\lambda\ge1-\sqrt q$ at history $a$. This refutes reusing the root square-root identification bound at all continuation histories with the same judge. It does not contradict the bound at its chosen root. [`Detection.exists_selector`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/Detection.lean#L246-L326) · [`Offer.anchor`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/Offer.lean#L84-L103)

**The upstream viability inequality also changes.** Replacing minmax by the infimum of a player's credible continuation payoffs need not satisfy the successor recurrence used in `Foundation.Data.recur` and `Ordinary.Inputs.output`. Give player 2 the choice of immediate permanent common payoff zero or one and give player 1 no choice. The infimum limiting credible price of player 1 at live is one, while minimizing its expected such successor price gives zero. The recurrence needs the opposite inequality to make Nash continuation outputs respect the lower labels. Schiffner's smoothing and quadratic correction would transfer if a modified cost satisfied

$$
 C_s(Y+z)\ \le\ \mathbb E_x[\mathbf 1_{\{t\ {\rm unresolved}\}}C_t(W(a,t)+z)]
 \qquad (\|z\|_\infty\le\eta)
$$

on a viable family of re-quoted labels, with small cost now certifying all-history regret. The simultaneous stopped comparisons above give a sufficient meaning to such a certificate. Proving existence and preservation of a nonempty label family, with entry errors controlled uniformly and detection valid at the installed histories, remains open here. [Recurrence data](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/Foundation.lean#L17-L26) · [Output labels](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/Ordinary.lean#L121-L128) · [Smoothing and correction](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/SmoothedCost.lean#L48-L100) · [`Potential.correct`](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/UniformEquilibrium/Potential.lean#L40-L73)

**Concrete next test.** Test the simultaneous stopped comparisons on binary quitting games with four players. Each player has Continue and Quit, unanimous Continue keeps the single live state with fixed flow, and each of the fifteen nonempty quitting sets has a fixed absorbing vector. Allow signed prizes. Use the four player modes and one root mode, and require each scalar cap and the stopped comparison at every surviving date. In this test any first unsupported Quit has its physical prize and the only live successor of an unsupported Continue is the actual unanimous-Continue history. This narrows the open selection problem to a public schedule on one surviving history per date, with four interacting decisions to quit. An essential test is whether a schedule with a low false-alarm probability at the root can be reselected at later dates without reopening the cap for a player changing its quit date.

All comparisons in this note are analytic.
