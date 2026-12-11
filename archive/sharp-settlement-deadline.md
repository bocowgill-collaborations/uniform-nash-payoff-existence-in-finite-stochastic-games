# The exact probability of missing a finite settlement deadline

Use the public three-player game in the [one-date calculation](first-date-settlement-with-a-strategic-controller.md). Let $\tau$ be the first claim date, with $\tau=\infty$ if both recipients always wait.

**Theorem.** Fix any positive integer $T$. For every sequence of profiles with Nash regret tending to zero at horizons $N\to\infty$,

$$
\liminf \Pr(\tau>T)\ \ge\ \frac{3}{7\,4^T-4}.
$$

The same number is the sharp infimum in the limit for uniform approximate equilibria. Each approximating profile in the construction works at every sufficiently large horizon. The finite-horizon lower bound permits the profiles and unilateral deviations to depend on the horizon.

**The cost of joint claims.** At horizon $N$ write $w_t=(N-t+1)/N$ for $t\le N$, and zero otherwise. For each recipient, privately simulate its honest behavioral strategy until the first date on which it would claim while live. Change that claim to Wait and, on survival, claim the next date. All earlier publicly observed actions have their honest law. If the tentative claim would have been solo, the old remaining receipt was zero and the deviation loses at most $1/N$ at that date. If it would have been joint, the deviator now receives the nonclaimant payoff. On the common honest draw the two counterfactual increases in this event sum to $w_t/2$, since the two nonclaimant payoffs in the table sum to $5/2$ and the original two receipts sum to 2. Other events cost nothing for a player who never reaches its tentative claim. Private simulation here can be replaced by the posterior action law at each own public history. Regret $e$ consequently gives

$$
\mathbb E[w_\tau\mathbf{1}_{\rm joint}]\le 4e+4/N.
$$

The sum of the two honest expected average payoffs is at most $7/4+e+1/N$: without joint absorption every date's sum is at most $7/4$, and a joint terminal date exceeds that bound by $1/4$. This also applies to every fixed positive-probability limiting continuation, with its own conditional error.

**The limiting public tree.** Pass to a subsequence realizing the liminf. By a diagonal subsequence take limits of physical first-move products and of the two conditional average rewards at every fixed honest history of positive limiting probability. This is possible because the finite history tree is countable and rewards are bounded; set arbitrary bounded labels at irrelevant histories. Conditional regret tends to zero at the retained nodes by following the root policy until that one history before deviating. Write $S(h)$ for the sum of the limiting conditional rewards. It satisfies one-step honest accounting: finite prefix stage costs vanish, while terminal branches retain their permanent receipts. At each retained node $S(h)\le7/4$ by the preceding estimate. From the [one-date proof](first-date-settlement-with-a-strategic-controller.md), there is at most one potential claimant at any such node. Let $p$ be its claim probability, $s=1-p$, and $A$ the expected sum on that solo exit (arbitrary in $[3/4,7/4]$ if $p=0$). The other recipient can secure $p$ by claiming now, and the potential claimant can secure zero. Hence $S(h)\ge p$. If $p>1/2$, the strategic controller uses the bit that wins on that sole claimant's exit. Then $A=3/4$. This incentive uses an actual public action and its guaranteed terminal receipt, independently of what a surviving deviation does subsequently.

The limiting $S$ can include delayed claims or live costs on dates diverging with $N$. Define a different scalar label $H(h)$ on the limiting tree. It is the expectation of the actual recipient sum at the first subsequent exit, paying $7/4$ for a path that never exits. The corresponding expectations are well-defined for the countably additive law of the limiting public behavioral profile. Every finite-time exit is solo almost surely. Thus $3/4\le H\le7/4$. Also $H(h)\ge S(h)$: iterate the one-step recursion for $S$ for any fixed number of dates, bound its surviving continuation by $7/4$, and let that number increase using bounded convergence. Only this upper comparison uses the artificial value at infinity. No player is offered that value.

Let $B$ be the conditional expected $H$ on surviving children. At a node $H=pA+sB$. When $p>1/2$, we have $sB=H-3p/4\ge H/4$ since $H\ge S\ge p$. When $p\le1/2$, we have $3sB\ge 9/8\ge (7/4)p\ge pA$, giving $sB\ge H/4$ again. In particular a node cannot have $p=1$. Iteration over the first $T$ dates yields $4^T Q\ge H_0$, where $Q$ is the unconditional mass of $H$ on surviving histories at the end of date $T$. Write $P=\Pr(\tau>T)$ in the limiting prefix law. The same label's exact accounting gives $H_0\ge (3/4)(1-P)+Q$, and $Q\le(7/4)P$. The claimed lower bound follows. This argument uses only finite prefixes to compare the limiting probability with the original sequence.

**Attainment in the limit.** Attach after date $T$ the finite giveaway phase and stationary tail from the [one-date proof](first-date-settlement-with-a-strategic-controller.md#sharpness). In particular, it yields player 2 an actual limiting payoff $V_{T+1}$ tending to $7/4$. Throughout the first $T$ dates, as long as play survives, prescribe bit zero, let 2 wait, and let 1 claim at hazard

$$
p_t=\frac{V_{t+1}}{V_{t+1}+1/4},\qquad V_t=p_t .
$$

Player 2 is indifferent between claiming now and the actual waiting payoff $3p_t/4+(1-p_t)V_{t+1}$. Player 1 receives zero in terminal expectation; every unilateral stage payoff is at most zero. The controller's winning bit is optimal since a surviving wrong bit triggers perpetual waiting for a payoff of zero. Backward induction covers arbitrary history-dependent choices on these $T$ dates. The attached finite phase and geometric tail give vanishing all-long-horizon regret by the earlier proof. The survival probability is

$$
\prod_{t=1}^T(1-p_t)=4^{-T} V_1/V_{T+1},
\qquad
1/V_1=\frac43(1-4^{-T})+4^{-T}/V_{T+1}.
$$

Sending $V_{T+1}$ to $7/4$ gives $3/(7\,4^T-4)$. The root payoff vector can be made convergent by a compact subsequence, retaining one uniform witness per tolerance and the same limiting probability. There is no claim that the same prescribed calendar attains every deadline's extremum.

**What this rules out.** Selecting any fixed public deadline and requiring the probability of missing it to vanish loses equilibria even when both recipients can secure their floor on the first date and all settled continuations are genuine terminal states. Allowing the deadline to depend on accuracy removes this quantitative obstruction. The result neither supplies a counterexample to FC #7957 nor proves that a given history in an arbitrary game admits such a calendar. The proof is on paper.
