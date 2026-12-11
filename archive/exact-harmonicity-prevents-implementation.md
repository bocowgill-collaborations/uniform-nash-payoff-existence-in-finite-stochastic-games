# Exact protection of successor values can cost one half in uniform Nash regret

Consider a two-player game with one live state, independent simultaneous moves, and public actions and successors. Both players earn zero on every live stage. The table shows the next state; each displayed vector is a permanent payoff starting on the following date.

| | $L$ | $R$ |
|---|---|---|
| $U$ | live | $(1,-1)$ |
| $D$ | $(1,0)$ | $(0,1)$ |

The row player's independent upper minmax and cooperative ceiling at live are both one. Indeed, using probability $t\in(0,1/2)$ of $D$ independently at each live date makes the expected number of live dates at most $1/t$ against every behavioral policy. Failure, the outcome $(0,1)$, can occur only at the unique live date on which the opponent first uses $R$. Conditional on choosing $R$ then, the simultaneous row action is $D$ with probability $t$. Hence the probability of failure is at most $t$ and the expected row average at every horizon $N$ is at least $1-t-1/(Nt)$. Column can always secure zero by choosing $L$. Since the sum of the two stage payoffs is at most one, the only possible uniform Nash payoff at live is $(1,0)$.

**Exact obstruction.** Suppose a profile preserves the row player's expected successor minmax against every column move at each honest reachable live history, as in the [exact local selection lemma](harmonic-residual-selection.md). If the probability of $D$ is $p$ there, forcing $R$ gives the row an expected successor minmax of $1-p$. Thus $p=0$. This argument allows both actors unlimited memory. Let $h$ be the probability of ever playing $R$ on the honest live path. The honest limiting expected payoff is then $(h,-h)$. The row security bound and the column's always-$L$ policy give
$$
 \liminf_{N\to\infty}\max_i\sup_{\tau_i}
 [\gamma_i^N(\tau_i,\sigma_{-i})-\gamma_i^N(\sigma)]
 \ \ge\ \max(1-h,h)\ \ge\ 1/2.
$$
The constant is sharp. Choose $U$ always, let the column try $R$ with probability $1/2$ only at date one, then always play $L$. Column's deviation to always $L$ gains $(N-1)/(2N)$, and no row action can earn more than $(N-1)/N$ in total average, so the maximum regret equals $(N-1)/(2N)$. The challenged $R$ action can be strictly profitable facing a predictable $D$ and cannot be discarded as globally dominated.

**Vanishing price loss.** Use a fixed $t\in(0,1/2)$ for row and always $L$ for column. Honest row payoff at $N$ is $1-L_N(t)/N$, where $L_N(t)=[1-(1-t)^N]/t$ is the expected number of live dates through the horizon. Its exact best response is immediate $D$, so its regret is $(L_N(t)-1)/N$. A column deviation using $R$ at a live date earns conditional expected terminal payoff $2t-1<0$; always $L$ earns zero at every horizon. This establishes the full uniform Nash inequalities for the original game. Expected successor minmax can fall by $t$ when the column takes $R$. It can do so only once. Keeping those small losses while selecting the long-horizon profile is essential here.

There is a matching lower bound on the time required to pay the promised value. Suppose $p\le\delta<1/2$ at every honest live history, and the payoff error for row relative to one and the column regret are each at most $e$ at horizon $N$. Let $Z_N$ be the expected fraction of dates strictly following the first live $R$ (zero if there is none). Column's honest payoff is at most $-(1-2\delta)Z_N$, so $Z_N\le e/(1-2\delta)$. Couple to an all-$L$ continuation, extending the row's probabilities by values at most $\delta$ at unreachable live histories. Coupling until the first actual $R$ preserves the law until that date and costs at most $Z_N$ in row payoff. Under all $L$ the expected count of live dates is at least $L_N(\delta)$, since each live history has conditional probability at least $1-\delta$ to continue. Consequently
$$
 L_N(\delta)/N\le e+e/(1-2\delta).
$$
Use $L_N(0)=N$. For small $e,\delta>0$ this forces $N$ of order at least $1/(e\delta)$: the left side is at least $(1-e^{-1})\min\{1,1/(N\delta)\}$ by $1-(1-\delta)^N\ge1-e^{-N\delta}$. The stationary construction attains the same order. This quantifies the risk of setting the price tolerance to zero before taking the horizon threshold.

**Dependency for the full question.** A small one-stage error alone can accumulate without bound. A sufficient replacement until a specified exit is a bound by $e$ times the current conditional exit probability under the *actual* tested move. Summing those probabilities on pre-exit histories gives at most one even against a history-dependent deviation, so the total expected price error is at most $e$. Here the only downward error is $t$ times the conditional probability of $R$, which is bounded by $t$ times the exit probability. In the general stochastic game the outstanding obligation is to find such payable errors together with credible on-path average rewards, or a different way to bound their total. The local product and stationary fixed-point results alone do not supply that bound. The entire two-player calculation was reconstructed independently on paper.
