# What positive survival forces in a uniform equilibrium

Consider a finite stochastic game with $d\ge1$ players, publicly observed states and actions, nonempty finite action sets, and stage rewards $|g_i(s,a)|\le M$. Fix an initial state, a set $B$ of states, and a behavioral profile $\sigma$. The event $E=\{S_t\in B\text{ for all }t\ge1\}$ has honest probability $p$. At each public pre-action history $H_t$, which includes $S_t$, the prescribed joint action has product law $X_t=\prod_j X_{jt}$. The same model permits an independent, payoff-irrelevant i.i.d. public signal on a standard Borel space at every stage. In that case $H_t$ includes the current signal and actions are independently drawn **conditional on the observed signal**. All strategies are measurable.

Write $Q(u\mid s,x)$ and $g_i(s,x)$ for transition probabilities and rewards averaged against a product $x$. Write $m_i(s)$ for the uniform upper minmax against independently acting opponents in the ordinary game. On the compact disjoint union $\mathcal X=\bigsqcup_s\{s\}\times\prod_j\Delta A_j(s)$, define the continuous function
$$
 c_i(s,x)=\max_{a_i\in A_i(s)}
       \sum_u Q(u\mid s,a_i,x_{-i})\,m_i(u).
$$
An **occupation with slack $\eta$ in $B$** is a probability $\mu$ on $\mathcal X$ with mean $w_i=\int g_i(s,x)\,d\mu$, satisfying state balance
$$
  \mu\{s=u\}=\int Q(u\mid s,x)\,d\mu(s,x) \qquad (u\in S).
$$
At every $(s,x)$ in its closed support it must satisfy $s\in B$, $Q(B\mid s,x)=1$, and $c_i(s,x)\le w_i+\eta$ for every $i$.

**Theorem.** Suppose the profile has root regret at most $\varepsilon$ against every unilateral deviation for every sufficiently large Cesàro horizon $N$, with a common horizon threshold. For every $\eta>0$, the construction below gives a random balanced occupation and an event of probability at least $p-d\varepsilon/\eta$ on which it is an occupation with slack $\eta$ in $B$. In particular a deterministic witness exists if $p>d\varepsilon/\eta$. No irreducibility is required. The mean $w$ belongs to the extracted occupation and can depend on the surviving history.

An FC uniform witness satisfies this regret hypothesis at each initial state. If it also approximates a target vector $v$ there within $\varepsilon$, then $|\mathbb E_\sigma F_i-v_i|\le\varepsilon$ by testing the weak convergence below against the constant one. This controls the unconditional mean. The reward of an occupation selected on $E$ may differ from $v$.

## A common limit for rewards and prescribed products

Let $\nu_N=N^{-1}\sum_{t=1}^N\delta_{(S_t,X_t)}$. The realized average $R_N^i=N^{-1}\sum_{t=1}^N g_i(S_t,A_t)$ differs from $\int g_i\,d\nu_N$ by the average of bounded martingale differences for the increasing pre-action information $\mathcal H_t=\sigma(H_t)$. Each difference is measurable at $t+1$, with conditional mean zero at $t$. Its average tends to zero in $L^2$ by orthogonality.

Take a countable dense sequence $(f_j)_{j\ge1}$ in the unit ball of $C(\mathcal X)$ and put
$$
 J(\nu)=\big(2^{-j}\textstyle\int f_j\,d\nu\big)_{j\ge1}\in\ell^2.
$$
This continuous affine injection from the compact space of probabilities has compact image and continuous inverse on its image. The random vectors $J(\nu_N)$ are bounded in the Hilbert space $L^2(\mathbb P_\sigma;\ell^2)$. Along a deterministic sequence $N_k\to\infty$ they have a weak limit $Y$. By Mazur's lemma, for each $l$ choose a finite deterministic convex combination of the terms with $k\ge l$ within $2^{-l}$ of $Y$ in $L^2$. Use precisely those coefficients on the measures $\nu_{N_k}$ and call the result $\bar\nu_l$. The squared errors are summable, so $J(\bar\nu_l)\to Y$ in $\ell^2$ almost surely. The compact image gives a measurable random probability $\mu=J^{-1}(Y)$ and, on one full-measure set,
$$
                 \bar\nu_l(\omega)\ \Longrightarrow\ \mu(\omega).
$$
Density of the $f_j$ and weak $L^2$ convergence on each coordinate give $\int f\,d\nu_{N_k}\rightharpoonup\int f\,d\mu$ in $L^2$ for every continuous $f$. In particular $R_{N_k}^i\rightharpoonup F_i$, where $F_i=\int g_i\,d\mu$. The vector $F$ is bounded and measurable for $\mathcal H_\infty=\sigma(\bigcup_t\mathcal H_t)$, up to completion.

For every state $u$, the variables $\mathbf1_{\{S_{t+1}=u\}}-Q(u\mid S_t,X_t)$ are bounded martingale differences. Their averages converge almost surely to zero by the martingale strong law. The counts of current and successor states through $N$ differ by at most one for each state. Thus each state-balance error for $\nu_N$ tends to zero almost surely. Tail convex combinations preserve convergence to zero, and both sides of balance are continuous functions of the measure. Hence $\mu$ is balanced almost surely.

## A deviation at the first profitable history

Let $v_{i,n}(s)$ be the $n$-stage upper minmax in the ordinary game. Then $v_{i,n}\to m_i$ uniformly over the finite state set, by existence of the independent-opponent uniform upper minmax. This is the only minmax limit used below. [Neyman, *Stochastic Games: Existence of the MinMax*, §4, Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

The same finite-horizon lower bound for a best response holds when the opponents use i.i.d. public signals. To see this, write $V_n(s)=n v_{i,n}(s)$, with $V_0=0$. Backward induction in the ordinary game gives
$$
 V_n(s)=\min_{y_{-i}\in\prod_{j\ne i}\Delta A_j(s)}
         \max_{a_i\in A_i(s)}
  \left[g_i(s,a_i,y_{-i})+
      \sum_u Q(u\mid s,a_i,y_{-i})V_{n-1}(u)\right].
$$
Indeed, for the upper bound the opponents use minimizing products at each state and remaining horizon. For the lower bound against any fixed opponents, after observing the current public history player $i$ knows their product $y_{-i}$ and chooses a maximizing $a_i$ in the displayed bracket. Its conditional expectation, including a continuation worth at least $V_{n-1}(u)$ at each successor by induction, is at least $V_n(s)$. This lower-bound induction works after every signal realization because the signal leaves $g_i,Q$ unchanged. The first maximizing action in a fixed order is a measurable function of the observed history. The recursion therefore supplies one response on all successor histories, including histories reached only after a deviation.

Define the honest martingales $M_i(t)=\mathbb E_\sigma[F_i\mid\mathcal H_t]$ and take measurable history versions, extended arbitrarily on null histories. Almost surely $M_i(t)\to F_i$. Fix a player $i$ and a threshold $\eta>0$, and let $T_i$ be the first $t\ge1$ with $c_i(S_t,X_t)>M_i(t)+\eta$, taking $T_i=\infty$ if the inequality never occurs. The player observes the event before acting.

Fix $K$ and $N>K$. Follow $\sigma_i$ up to the first crossing through $K$. If it occurs at $t$, take an action attaining $c_i$ and use the just-constructed response against the actual fixed opponents for the remaining $N-t$ stages. If there is no crossing through $K$, follow $\sigma_i$ forever. The stopped history through the decision at $t$ has the honest distribution. Conditional on that history, the normalized expected reward from all $N$ stages is at least
$$
 c_i(S_t,X_t)-e_{N,K}-2MK/N,\qquad
 e_{N,K}=\max_{N-K\le n\le N}\|v_{i,n}-m_i\|_\infty .
$$
The first $t$ rewards cost at most $Mt/N$ in the lower bound, and replacing the weight $(N-t)/N$ of a continuation in $[-M,M]$ by one costs at most another $Mt/N$. On $\{T_i>K\}$ the honest and deviating laws agree, including all future play. Applying the root regret bound gives, for all sufficiently large $N$,
$$
 \varepsilon\ \ge\
 \sum_{t=1}^K \mathbb E_\sigma\!\left[
 \mathbf1_{\{T_i=t\}}\big(c_i(S_t,X_t)-R_N^i\big)\right]
 - e_{N,K}-2MK/N .
$$
First send $N=N_k\to\infty$ at fixed $K$. The error vanishes and weak $L^2$ convergence tests $R_{N_k}^i$ against each fixed event indicator. Since $\{T_i=t\}\in\mathcal H_t$, the contribution of $F_i$ equals that of $M_i(t)$ on this event. The crossing inequality gives $\eta\,\mathbb P_\sigma(T_i\le K)\le\varepsilon$. Sending $K\to\infty$ gives the same bound for ever crossing. Each player uses a separate deviation, so the union bound gives
$$
 G=E\cap\bigcap_i\{T_i=\infty\},\qquad
 \mathbb P_\sigma(G)\ge p-d\varepsilon/\eta .
$$

## Closed support on surviving histories

On $E$, every empirical measure, hence every $\bar\nu_l$, is supported at states in $B$. This closed restriction passes to $\mu$. Summing balance over states in $B$ gives $\int Q(B\mid s,x)\,d\mu=1$. Continuity and nonnegativity of $1-Q(B\mid s,x)$ imply zero leakage at every point of the support.

Fix $\omega\in G$ outside the single null set for the preceding convergences. With this path fixed, $h_i(s,x)=(c_i(s,x)-F_i(\omega)-\eta)_+$ is a nonnegative continuous test. At date $t$ it is bounded by $|M_i(t,\omega)-F_i(\omega)|$, whose Cesàro mean tends to zero. Consequently $\int h_i\,d\nu_N(\omega)\to0$, and its tail convex combinations also tend to zero. The pathwise weak convergence of $\bar\nu_l(\omega)$ now gives $\int h_i\,d\mu(\omega)=0$. Thus $c_i\le F_i(\omega)+\eta$ on the entire support, simultaneously for all the finitely many players. Together with $F_i=\int g_i\,d\mu$, this proves the theorem. $\square$

## Vanishing regret

Suppose $\varepsilon_n\to0$ and $p_n\ge c>0$ along a subsequence of profiles in the same game. Choose $\eta_n=\sqrt{\varepsilon_n}+1/n$. Eventually $d\varepsilon_n/\eta_n<c$, so each such profile yields a deterministic witness $\mu_n$. Extract a weakly convergent subsequence in the compact space of probabilities. Its means $w_n$ converge to the mean $w$ of its limit. State support, balance and zero leakage pass to the limit by continuity. For each player the continuous functions $(c_i-w_{n,i}-\eta_n)_+$ converge uniformly to $(c_i-w_i)_+$, so the zero integrals of the former pass to the latter. The limiting occupation has zero slack.

In fact, if $B$ admits no zero-slack occupation, compactness gives some $\eta_0>0$ for which it admits no occupation with slack $\eta_0$. Otherwise witnesses at every slack $1/n$ would give a zero-slack limit by the same argument. Every profile with all-large-horizon regret at most $\varepsilon$ then has $p\le d\varepsilon/\eta_0$. For any $q>p$ there is a finite deadline with honest probability of still having stayed in $B$ below $q$, by continuity of probability on the decreasing survival events. The deadline can depend on the profile. Bounding the return to a deviation that reaches the deadline is a separate incentive calculation.

The public-signal result uses the observed signal before each simultaneous move in both the filtration and the responding player's maximization. Private recommendations can conceal which opponent mixture is being used. Extending the product and information assumptions to that model would require a different obedience condition.
