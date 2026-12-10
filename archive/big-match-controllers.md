# What finite controllers can do in the Big Match

The classical Big Match has uniform value $1/2$ in the following normalization. Row maximizes the displayed reward, and column minimizes it. An asterisk means that the reward is paid on the current date and every subsequent date. [Blackwell and Ferguson, *The Big Match*](https://doi.org/10.1214/aoms/1177698513)

| Row action | Column $L$ | Column $R$ |
|---|---:|---:|
| Quit | $1^*$ | $0^*$ |
| Continue | $0$ | $1$ |

A fixed clock-independent finite-state row strategy cannot uniformly guarantee any positive reward. Nevertheless, a finite controller can prescribe **all equilibrium-path play** with arbitrarily small uniform regret, provided row can switch to a different strategy when column plays a forbidden action. The distinction concerns behavior after an observable deviation, including histories reached only by that deviation.

## The obstruction for a complete finite-state strategy

Write $\gamma_N(\sigma,\tau)$ for row's expected $N$-stage average. A clock-independent private finite-state row machine has a finite memory set, a fixed initial distribution, and time-independent action and update kernels. The kernel may use fresh private randomization and the observed stage actions.

**Proposition.** For every such machine $\sigma$ and $\eta>0$, there is a pure column action sequence that is eventually constant and satisfies $\gamma_N(\sigma,\tau)\le\eta$ for every sufficiently large $N$. The conclusion includes ultimately periodic controllers, since their finite prefix and current phase can be stored in the machine state.

**Proof.** Choose $0<\delta<\eta/3$. Temporarily let column independently play $L$ with probability $\delta$ on every date. This gives a finite Markov chain on row's memory and the two absorbing states. Let $Z$ be the union of its closed communicating classes of live states. Row never quits in $Z$, and $Z$ stays closed if column plays either pure action, since both actions have positive exploration probability. Under exploration, the probability that after $T$ dates the game is live outside $Z$ tends to zero. Take $T$ so that this probability is below $\delta$. The probability of winning absorption by $T$ is at most $\delta$, because at each date row's decision to quit is independent of column's current action conditional on the past and the row memory.

Average over the sampled length-$T$ column word. Some deterministic word has the sum of these two probabilities at most $2\delta$. Use that word, then play $L$ forever. On any path already in $Z$ after the word, all future rewards are zero. They are also zero after losing absorption. Thus
$$
 \gamma_N(\sigma,\tau)\le T/N+2\delta\quad(N\ge T).
$$
The same response bounds the expected pathwise upper average by $2\delta$. The proof extends to any measurable ex ante mixture of clock-independent finite machines, including mixtures whose memory sizes are unbounded. Integrate the vanishing transient probabilities over the initially sampled machine and apply bounded convergence before selecting the deterministic word. ∎

For publicly computable time-independent memory there is a single sharper response. Play $R$ wherever the current quitting probability $p$ is positive, and $L$ where it is zero. Winning absorption is impossible. If $p_*>0$ is the least positive hazard among the finitely many states, the expected number of visits to states with positive hazard is at most $1/p_*$. All positive rewards occur at such visits, giving $\gamma_N\le1/(Np_*)$. When no positive hazard exists, always playing $L$ gives zero immediately.

With private finite memory the infimum of the asymptotic payoff need not be attained by a single response. For example, a hidden fair coin selects between a row type that never quits and a type that quits with probability $1/2$ each date. For any column strategy let $D$ be its first $L$ on the counterfactual history in which row always continues. If $\Pr(D<\infty)>0$, the second type yields winning absorption with unconditional probability at least $\frac12\mathbb E[2^{-D}\mathbf1_{\{D<\infty\}}]>0$. If $D=\infty$ almost surely, the first type earns 1 forever. Thus every individual response gives positive lower limiting expected reward although the infimum over responses is zero.

**Sharp regret bound.** At every horizon the unrestricted game has value $1/2$. Column can mix fairly at every date, and with $n$ stages left row can equalize the two column actions by quitting with probability $1/(n+1)$, by induction from the one-stage game. If a profile with finite-state row has honest payoff $u_N$, the two deviation gains are at least $1/2-u_N$ for row and $u_N-\eta$ for column, for all sufficiently large $N$. The lower limit of the larger gain is therefore at least $1/4$. In particular, honest play close to the uniform value $1/2$ gives column a deviation gain close to $1/2$.

The constant $1/4$ is sharp for this larger-regret criterion. Let row quit with probability $1/2$ at date 1 and always continue afterward. Let column play $R$ at date 1 and mix fairly afterward. The honest payoff is $1/4+1/(4N)$. Row's best reply continues initially and gets $1/2+1/(2N)$. Column's best reply plays $R$ and then $L$ forever, giving row $1/(2N)$. Thus the regrets are $1/4+1/(4N)$ and $1/4-1/(4N)$. This construction establishes sharpness in the limit.

## A finite prescription with a uniform punishment

Fix $k\ge1$ and split dates into blocks of length $2k$. Row always continues on the prescribed path. In each block column uses a fresh fair coin until it has played $L$ exactly $k$ times. On all remaining dates of the block it must play $R$. A public controller need only store the date within the block and its count of $L$'s. The first $L$ played after the count has reached $k$ is a detected deviation. Starting on the next date, if the game is still live, row starts afresh with a uniform $\eta$-optimal maximizing strategy for the Big Match. The strategy can be chosen with fresh randomness independent of the past. Column may be prescribed fair play after detection.

**Honest payoff.** If $X\sim\mathrm{Binomial}(2k,1/2)$, the number of $L$'s in a block has the law of $\min\{X,k\}$. Consequently the honest payoff tends to
$$
 v_k=\frac12+d_k,\qquad
 d_k=\frac{\mathbb E[(k-X)_+]}{2k}
     =\frac{1}{4}\binom{2k}{k}4^{-k}
     \le\frac{1}{\sqrt{32k}} .
$$
For the equality, use $(k-j)\binom{2k}{j}=k[\binom{2k-1}{j}-\binom{2k-1}{j-1}]$ and sum over $0\le j<k$. For the upper bound use symmetry and $\mathbb E|X-k|\le\sqrt{k/2}$. Every complete block has expected average $v_k$, so $|u_N-v_k|\le2k/N$.

**Row deviations.** At every live history against the prescribed column, its conditional probability of $L$ is at most $1/2$. Quitting gives at most $1/2$ in expectation. If row continues forever, every remaining stage has expected reward at least $1/2$, conditional on any such history. At each residual finite horizon, backward induction therefore makes always continuing a best reply. This gives exactly zero row regret on every horizon, including ones ending mid-block. A row deviation cannot induce column to play a forbidden $L$ before absorption.

**Column deviations.** In each completed block before detection there are at least $k$ occurrences of $R$. In an incomplete supported block of length $s$, the number of $L$'s is at most $\min\{s,k\}$, so the cumulative reward deficit relative to $s/2$ is at most $k/2$. If the incomplete block includes its first forbidden $L$ as its last action, it has $k+1$ occurrences of $L$ and $s\ge k+1$, so the deficit is at most $(k+1)/2$. In particular, if the first deviation is detected at date $t$, the cumulative reward through $t$ is at least $t/2-(k+1)/2$ on every realized path.

Choose $0<\eta<1/2$. The uniform punishment guarantees row at least $1/2-\eta$ on every residual horizon $h\ge M_\eta$, against every continuation strategy. On shorter horizons payoffs are nonnegative. Thus its expected cumulative payoff is at least $h(1/2-\eta)-M_\eta/2$ for every $h$, conditional on any realized detection history. This conditional application uses fresh row randomization and allows column's continuation to depend on its entire private history. Combining the two parts at the first detection date, or using the supported-prefix bound when no detection occurs, gives
$$
 \gamma_N(\sigma,\tau')\ \ge\
 \frac12-\eta-\frac{k+1+M_\eta}{2N}
$$
for every unilateral column strategy $\tau'$ and every $N$. The column regret is therefore at most $d_k+\eta+2k/N+(k+1+M_\eta)/(2N)$. Given $\varepsilon>0$, choose $k$ with $d_k<\varepsilon/3$ and $\eta<\varepsilon/3$, then take $N$ sufficiently large. The resulting fixed profile approximates the uniform payoff $1/2$ and has regret below $\varepsilon$ on all those horizons.

There is a real cost $d_k$ even before any deviation is detected. Column can deterministically play $L$ for the first $k$ dates of each block and $R$ for the next $k$. Every selected action is allowed, and row's average tends to $1/2$.

**A smaller controller.** The same argument works with $k+1$ public states and honest payoff excess $1/(4k+2)$. Keep a counter $j\in\{0,\ldots,k\}$, initially zero. At zero require $R$, and at every positive state mix fairly. Each $L$ decrements the counter, and each $R$ increments it up to the cap $k$. An $L$ at zero triggers the punishment. Every supported prefix has at least as many $R$'s as $L$'s, so its average is at least $1/2$. Through the detecting action the total shortfall from half the number of stages is at most $1/2$. The stationary law of the honest finite chain has mass $1/(2k+1)$ at zero and $2/(2k+1)$ at each positive state, by balance across each neighboring pair. The chain is irreducible and has a self-loop at $k$. Its expected average reward therefore tends to $1/2+1/(4k+2)$, since its probability of $R$ is one at zero and one half elsewhere. Always continuing remains an exact all-horizon best reply, and the preceding punishment proof applies with $k+1$ replaced by 1 in the shortfall bound.

## Why the first forbidden action matters

Column can force the public word $L^{k+1}$ with certainty while row follows its prescription. More generally, every word $h$ specifying a first detection is enforceable by column alone, since row always continues up to that date. Suppose a profile has the indicated on-path play, honest payoff converging to $v_k$, and uniform regret at most $\varepsilon$. For any fixed first-detection word of length $m$, any subsequent horizon $n$, and any column continuation, column can concatenate that word and that continuation as one root deviation. The first $m$ rewards have total at most $m$, so for all sufficiently large $n$ the expected row payoff on the continuation must be at least $v_k-\varepsilon-o(1)$, uniformly over column continuations. The error tends to zero for each fixed $h$.

Consequently even one such word leading to a clock-independent finite row punishment rules out uniform regret $\varepsilon<v_k$. This conclusion still holds if the post-detection machine has an unobserved initial distribution. The construction needs a punishment that secures the value to the required accuracy. It can use a clock and a single private randomized bit. In particular the impossibility for complete finite automata does not bound the number of private memory states if an unrestricted clock is available.

Hansen, Ibsen-Jensen and Neyman's Theorem 1 supplies that private two-state strategy with a simultaneous guarantee for every sufficiently large horizon and for the expected pathwise lower average. Their later Theorem 2 proves that bounded **public** memory fails to secure a positive payoff even with arbitrary time dependence. For each public-memory row strategy and each $\delta>0$, a single column strategy gives $\limsup_N\gamma_N\le\delta$. [*The Big Match with a Clock and a Bit of Memory*, Theorem 1](https://doi.org/10.1287/moor.2022.1267) · [*Stochastic Games with Limited Public Memory*, Theorem 2](https://arxiv.org/html/2505.02623v1)

Simon's periodic quitting calendar specifies an equilibrium against every unilateral deviation at every live phase. A universal search restricted to such finite controllers would already fail on the Big Match. The block construction gives a different type of witness. Its finite controller specifies honest play and detects departures from support, while the uniform guarantee depends on a separate security strategy after a detected departure.
