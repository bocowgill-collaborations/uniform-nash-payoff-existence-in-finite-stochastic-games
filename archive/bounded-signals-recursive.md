# Eliminating bounded public signals in finite recursive games

Consider finite stochastic games with publicly observed states and actions, independent behavioral randomization, zero stage payoffs in live states, and a fixed vector in each absorbing state. The terminal payoff $F$ is that vector upon absorption and zero on perpetual survival. Absorbing rewards may have either sign. Call a live state *solved* if a sequence of ordinary terminal profiles from that state has regret tending to zero and payoffs converging to a vector $v$. A deviation may use the entire observed history.

**Theorem.** Let $\mathcal C$ be a class of such games closed under turning a solved state into an absorbing state paying one of its solved vectors. Suppose that for every game in $\mathcal C$ with at least one live state there is a finite $K$ such that, at arbitrarily small positive tolerances, some live initial state admits a terminal approximate Nash equilibrium with at most $K$ public draws. Then every state of every game in $\mathcal C$ has an ordinary terminal equilibrium payoff and an ordinary uniform Cesàro equilibrium payoff. Conversely, ordinary uniform equilibrium payoffs from all states imply the hypothesis with $K=0$.

The bound $K$ may depend on the game, including the terminal payoffs assigned to previously solved states. The initial state and signal protocol may vary with the tolerance. The theorem assumes the bounded-depth existence property for the entire class. Applying the argument to an individual game gives at least one solved live state in that game.

## Public protocols

The first draw is scheduled for a deterministic date, possibly infinity. At each finite draw the next date, or the decision to make no further draw, is determined measurably by the public history including the new signal. Draws occur before actions at the scheduled dates, while the state is live. The signal law is a public probability kernel on a standard Borel space and conveys no private information about the players. The depth bound holds along every feasible live continuation, including continuations reached by a unilateral deviation. Players may use all public signals already revealed. A signal may have a continuum of values. All past signals and actions at the start of a continuation can be fixed as constants in its new protocol. The [one-state quitting-game result](public-signal-depth.md) gives a quantitative version in that model.

## Scalar best responses

Fix player $i$ and the rivals' strategy profile. At every public draw the best-response value just before the revelation equals the mean of the conditional best-response values just after it. Moreover, given a live starting history and $\eta>0$, the public draws can be fixed as functions of the ordinary game history so that the best-response value against the resulting ordinary rivals increases by at most $\eta$. Both claims concern one player at a time.

Here are the selection details for the first claim. Between the current history $x$ and the next revelation, a pure plan for player $i$ assigns one action at each finite ordinary game history. The set $U$ of such plans is a countable product of nonempty finite discrete sets, hence compact and metrizable. Histories that cannot follow $x$ can be filled arbitrarily. Randomizing over these plans cannot raise the supremum.

Proceed by induction on the remaining depth. At the next revelation assign as reward the integral of the postdraw best-response value, already Borel by induction. On reaching an absorbing state first assign its terminal reward. If neither event occurs, assign zero. At depth zero only the latter two outcomes are possible. Let $P_t(x,u)$ and $N_t(x,u)$ be the expected positive and negative parts of the assigned reward collected by date $t$, each taken as a nonnegative number. For fixed $x$ they depend on only finitely many actions of $u$, hence are continuous in $u$. They are jointly Borel by the finite state and action sums and Borel integration at a revelation. Their increasing limits $P,N$ give the interim expected reward $J=P-N$.

For any nonempty cylinder $C\subset U$,

$$
\sup_{u\in C} J(x,u)
=\sup_t\lim_{\ell\to\infty}\max_{u\in C}
       \bigl(P_t(x,u)-N_\ell(x,u)\bigr).
$$

Indeed $P_t\uparrow P$, and for fixed $t$ the continuous functions $P_t-N_\ell$ decrease on compact $C$. Their maxima decrease to the maximum of the upper semicontinuous limit $P_t-N$, by compactness of the closed upper level sets. Each finite maximum is Borel in $x$, since only finitely many coordinates of the plan enter it. To select an interim plan within $\delta>0$ of the supremum, choose the first $t$ whose limiting maximum is within $\delta$. In a fixed enumeration of the plan coordinates, choose the first action whose subcylinder preserves that maximum. The choices are Borel, and upper semicontinuity ensures that the resulting plan attains the chosen maximum. Pasting these interim plans after each realized revelation with total error at most $(K+1)\delta$ proves the first claim by letting $\delta$ decrease to zero. It also gives Borel conditional regret functions because the honest payoff is Borel by bounded convergence of truncated terminal rewards.

For the second claim, at every possible ordinary history of the next revelation select one signal realization whose conditional scalar value is at most its mean plus $\eta/K$, if $K>0$. For the fixed starting history there are only countably many such ordinary histories. After each selected realization repeat the argument with the remaining depth. The resulting tree of choices is countable and defines an ordinary profile. Any interim policy can gain at most the maximal increase of the continuation values, since it can reach at most one next revelation. Backward induction bounds the total increase by $\eta$. The case $K=0$ requires no choices.

Write $m_i(z)=\inf_{\sigma_{-i}}\sup_{\tau_i}\mathbb E_z[F_i]$ for the **ordinary terminal upper minmax**, with independent behavioral opponents. Against any bounded-depth public rival continuation at state $z$, the scalar best-response value is at least $m_i(z)$. Indeed the ordinary rivals obtained by fixing the draws have best-response value at least $m_i(z)$, and their excess over the public value can be made arbitrarily small. The corresponding ordinary punishment caps all deviations at $m_i(z)+\eta$ by the defining infimum.

## Finding a solved live state

Fix a game, pass to a sequence of tolerances $r\downarrow0$, and select a subsequence with the same live start $s$. We prove existence of a solved live state by induction on the depth bound. At depth zero the profiles are ordinary and their bounded payoffs have a convergent subsequence. A sequence on which no first draw is scheduled gives the same conclusion.

Otherwise write $T$ for the first finite scheduled date of the current profile, and $q$ for the honest probability that the game is still live at the start of $T$. The prefix through the transition to that state uses ordinary independent strategies. Pass to a subsequence on which either $q\to0$ or $q$ stays bounded below.

**Small probability of a draw.** Keep the ordinary prefix. On the event that it reaches a live state $z$ at $T$, assign blame from the observed prefix and start an ordinary terminal $\eta$-minmax punishment of the assigned player at $z$. For any $q'>q$, a deterministic assignment ensures that under every unilateral deviation by any $i$, the probability of both reaching the draw and assigning it to someone other than $i$ is at most $2\sqrt{nq'}$, where $n$ is the number of strategic players. Apply the finite-horizon identification theorem with target “absorbed before the first draw.” Encode each observed stochastic transition as a move of a chance participant after the simultaneous strategic moves, with dummy actions at inactive half-stages. Any chance blame can be reassigned to a real player. [Alon, Gunby, He, Shmaya and Solan, Theorem 2.6 and Remark 2.10](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

Let $R$ bound every coordinate’s payoff range, including zero. Honest payoffs change by at most $Rq$. Fix a deviating strategy in the new ordinary game. Copy its prefix in the old public game and at each live cutoff history choose a public response earning at least $m_i(z)-\eta$, as proved above. On a correctly assigned cutoff the new deviation earns at most $m_i(z)+\eta$ conditionally. On incorrect assignment the payoff difference is at most $R$. Before cutoff or upon earlier absorption the coupled plays agree. Consequently the new profile’s regret is at most

$$
r+2\eta+R\bigl(q+2\sqrt{nq'}\bigr).
$$

Choosing $q'\downarrow0$ with $q'>q$ and $\eta\downarrow0$ makes $s$ solved after extracting a convergent payoff subsequence.

**Positive probability of a draw.** Conditional on reaching the first draw, let $X$ record its public history and revealed signal, and let $R_i(X)\ge0$ be player $i$'s conditional terminal regret. A deviation that follows the old profile through the draw and then takes a measurable near-best response shows

$$
q\,\mathbb E[R_i(X)\mid\text{draw reached}]\le r .
$$

The draw precedes the current actions, so the selected response can also change those actions. There is a live history and signal for which the sum of all conditional regrets is at most $nr/q+\eta$. Fix that public past. The continuation is a terminal approximate Nash profile in the same game starting at the resulting live state, with at most $K-1$ remaining draws. The regrets tend to zero. There are finitely many live states, so along a subsequence this start is fixed. The induction hypothesis now gives a solved live state, which can depend on the selected continuations.

## State elimination

Store an ordinary terminal equilibrium payoff when a state is solved and turn the state into an absorber paying that vector. The closure assumption places the modified game in $\mathcal C$. If a live state remains, the preceding argument gives a further solved state in this modified game.

To lift its solution, let $F$ denote the previously collapsed states, whose stored vectors are $v(f)$, with ordinary witnesses already available in the original game. Use a reduced profile of regret $a$ until the first hit of $F$. At the hit to $f$, permanently adopt an original terminal $\delta$-Nash witness from $f$ whose honest payoff is within $\delta$ of $v(f)$. All tails have honest payoff error at most $\delta$ and deviating payoff at most $v_i(f)+2\delta$ in coordinate $i$. These bounds are conditional on the whole prefix, since the new witness starts afresh and its Nash bound covers every continuation strategy of the deviator. On paths never hitting $F$ all terminal payoffs agree exactly. Therefore the lifted profile’s honest payoff differs by at most $\delta$, and its regret is at most $a+3\delta$, even when the hitting time is unbounded. Letting $a,\delta\downarrow0$ lifts the new vector to the original game. Each iteration removes one remaining live state from the reduced game and lifts its solution to the original game. Finiteness therefore gives a solution from every original state.

For finite recursive games the [terminal-to-uniform theorem](recursive-uniformization.md) converts the ordinary limiting terminal payoff at each state into an ordinary uniform Cesàro payoff. That result permits a change of profile and controls deviations depending on the evaluation horizon. Combine the witnesses by conditioning on the publicly observed initial state and take the maximum of their finitely many horizon thresholds. Conversely, for a fixed uniform witness and each fixed deviation, bounded convergence as the horizon tends to infinity gives the terminal payoff inequalities. This proves the stated equivalence.
