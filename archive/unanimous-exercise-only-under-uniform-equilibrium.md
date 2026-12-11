# Unanimous exercise in uniform equilibrium and rare joint exercise at a known horizon

For every $n\ge2$ there is a finite game with $n$ owners and one prize selector in which every sufficiently accurate uniform Nash profile ends in unanimous exercise with probability close to one. The same game has an exact subgame-perfect equilibrium at every known finite horizon $N$ in which the probability that even two owners exercise together is $O_n(1/N)$. The selector's payoff along these finite-horizon equilibria converges to a value strictly above its unique uniform Nash payoff.

## Game and evaluations

There is one live state. At each live date every owner chooses to wait or exercise, and the selector chooses $L$ or $R$. Actions are simultaneous and public, with independent behavioral randomization conditional on public history. If nobody exercises, the state stays live. Any nonempty set of exercisers ends the game and fixes a permanent payoff vector from the exercise date inclusive.

| Recipient | Live, $L$ | Live, $R$ | Exit, $L$ | Exit, $R$ |
|---|---:|---:|---:|---:|
| Exercising owner | — | — | $0$ | $0$ |
| Waiting owner | $-1$ | $-1$ | $1$ | $-1$ |
| Selector | $4$ | $1$ | $0$ | $1$ |

Payoffs at horizon $N$ are expected averages of the first $N$ stages. Say that a fixed behavioral profile has **uniform regret at most $r$** if there exists $N_0$ such that every player's unilateral deviation gain at every $N\ge N_0$ is at most $r$. The deviation may depend on the horizon. A uniform Nash payoff additionally requires profiles achieving arbitrarily small regret whose honest payoffs stay arbitrarily close to that same vector at every sufficiently large horizon.

## A single profile used at every sufficiently large horizon

**Theorem.** If a profile has uniform regret at most $r$, its probability of eventual unanimous exercise is at least $1-(4n+1)r$. The game has the unique uniform Nash payoff $(0,\ldots,0,1)$ from its live state. The probability bound has sharp linear order as $r\downarrow0$.

Write $\tau$ for the first exercise date, $d=\mathbb P(\tau=\infty)$ and $l=\mathbb P(\tau<\infty,\ L\text{ at }\tau)$. These probabilities are well defined for the single infinite profile. Each owner's honest average payoff converges as $N\to\infty$, by bounded convergence: on finite exit it converges to the permanent reward, and on perpetual play it equals $-1$.

An owner can follow the profile up to date $B$ and exercise if the state is still live. Any exercise by this owner pays zero, including simultaneous exercise. Under this deviation the limiting owner payoff agrees with the original payoff on $\tau<B$, and is zero on the event that the history is live at $B$. For the honest play that latter event consists of perpetual paths paying $-1$ and finite exits on or after $B$. The absolute expected contribution of these finite exits is at most $\mathbb P(B\le\tau<\infty)\to0$. Consequently the limiting gain from this deviation tends to $d$ as $B\to\infty$. For each fixed $B$ the uniform regret bound permits first letting $N\to\infty$. Hence $d\le r$.

The selector can play $R$ at every date, obtaining exactly one at every horizon under any reactions of the owners. The honest selector payoff therefore has lower limit at least $1-r$. On finite exits, its honest average converges to one on $R$ and zero on $L$. On perpetual paths it is at most four. The upper limit is thus at most $1-d-l+4d$, whether or not the average along the perpetual paths converges. It follows that
$$
l\le3d+r.
$$

On a finite exit let $D$ be the number of waiting owners, between zero and $n-1$. Use $\mathbb E[D;L]$ and $\mathbb E[D;R]$ for expectations on the corresponding finite-exit events. The sum of the limiting honest owner payoffs is
$$
-nd-\mathbb E[D;R]+\mathbb E[D;L].
$$
Every owner can guarantee zero by exercising immediately. The sum is therefore at least $-nr$, whence
$$
\mathbb E[D;R]\le nr-nd+(n-1)l.
$$
An $R$ exit with fewer than $n$ exercising owners has $D\ge1$. The probability of such an $L$ exit is at most $l$. Adding the perpetual probability gives
$$
\begin{aligned}
1-\mathbb P(\text{eventual unanimous exercise})
&\le d+\mathbb E[D;R]+l\\
&\le nr-(n-1)d+nl\\
&\le 2nr+(2n+1)d\\
&\le(4n+1)r.
\end{aligned}
$$
All limiting owner payoffs have absolute value at most this bound, since unanimous exercise pays each owner zero. The selector's honest lower limit is at least $1-r$ and its upper limit is at most $1+3r$. Applying these bounds to the profiles witnessing a uniform Nash payoff and sending their tolerances to zero gives the stated uniqueness.

Immediate unanimous exercise with $R$ attains that payoff and is exact Nash at every horizon. A deviating owner who waits faces a certainly exercising rival and earns $-1$, and the selector's choice of $R$ gives it the larger exit reward. The prescription can be repeated at every live history. For any $0<r<1$, change only owner 1's probability of waiting on the first date to $r$. Some other owner still exercises for sure and the selector still chooses $R$. Owner 1 can gain exactly $r$ by always exercising. All other owners already get their maximum feasible payoff against constant $R$, namely zero, and the selector cannot improve at that immediate exit. Thus the profile has regret $r$ at every horizon and unanimous exercise has probability exactly $1-r$. This proves linear sharpness in $r$; it does not determine the best coefficient.

## An exact equilibrium for each known horizon

Fix $N$. At any live history with $k\in\{1,\ldots,N\}$ dates remaining, let the selector choose $L$ and every owner independently exercise with probability
$$
p_k=1-\left(\frac{k}{k+1}\right)^{1/(n-1)}.
$$
Prescribe these actions after every public history, regardless of its past labels. Set $\alpha=n/(n-1)\in(1,2]$. The chance that all owners wait at this date is $s_k=(k/(k+1))^\alpha$.

Backward induction in **total** remaining payoff gives every owner value zero at each live history. Exercising pays zero. If the owner waits, its rivals all wait with probability $(1-p_k)^{n-1}=k/(k+1)$. In that event it earns $-1$ now and has continuation value zero. Otherwise it earns $+1$ on all $k$ remaining dates. The two contributions cancel, including for $k=1$. For the selector, changing $R$ to $L$ adds three on the present live date if everyone waits, with the same continuation policy, and loses $k$ units if anyone exercises. The difference is $3s_k-k(1-s_k)\ge0$ because
$$
k\big((1+1/k)^\alpha-1\big)\le k\big((1+1/k)^2-1\big)=2+1/k\le3.
$$
This verifies every one-stage comparison at every live history. Finite-horizon backward induction gives subgame perfection against all behavioral deviations.

The chance of reaching the live date with $k$ dates left is
$$
\prod_{j=k+1}^{N}s_j=\left(\frac{k+1}{N+1}\right)^\alpha .
$$
The chance of surviving all $N$ dates is $(N+1)^{-\alpha}$. The unconditional probability of first exit at any single date is at most $\alpha/(N+1)$, by subtracting consecutive survival probabilities and using the derivative bound for $x^\alpha$ on $[0,1]$.

The conditional chance at date $k$ of two or more exercising owners is at most $\binom n2p_k^2$. Since $p_k=1-\exp(-\log(1+1/k)/(n-1))\le1/((n-1)k)$, summing over live dates yields
$$
\mathbb P(\text{at least two exercise together by }N)
\le
\frac{\binom n2}{(n-1)^2(N+1)^\alpha}
\sum_{k=1}^{N}\frac{(k+1)^\alpha}{k^2}
=O_n(1/N).
$$
Here $(k+1)^\alpha/k^2\le2^\alpha k^{\alpha-2}$ and $\alpha>1$. The $n$ owners' expected payoffs are exactly zero. The selector earns four precisely on dates which finish with play still live, so its expected average payoff tends to
$$
\frac4N\sum_{k=1}^{N}\left(\frac{k}{N+1}\right)^\alpha
\ \longrightarrow\ \frac4{1+\alpha}=\frac{4(n-1)}{2n-1}>1 .
$$

The finite-horizon profiles depend on the remaining horizon. Consequently, an argument inferring substantial joint exercise in every approximate equilibrium at some known horizons from its necessity in every uniform witness would fail on this family. The [stationarity criterion based on finite-horizon joint exercise](when-joint-exercise-forces-stationary-existence.md) explicitly requires its lower bound for the known-horizon profiles. The present game itself has an exact stationary uniform equilibrium and supplies a benchmark for preserving the horizon quantifier in Formal Conjectures #7957. These results are paper proofs.
