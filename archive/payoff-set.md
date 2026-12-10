# All uniform payoff vectors in the three-player example

Consider the game and payoff convention of [the discounted scheduling obstruction](discount-obstruction.md). The stage of quitting pays the terminal reward. In each absorbing state the payoff vector is fixed. This note characterizes the live-state coordinate of the full FC predicate for this example.

**Theorem 2.** With arbitrary independent behavioral strategies and arbitrary behavioral deviations, the live-state uniform Nash payoff set is
$$
\mathcal E=\{v\in\mathbb R^3: \textstyle\sum_i v_i=4,\;\min_i v_i=1\}.
$$
Every stationary common-rate discounted equilibrium instead has live value $(1,1,1)$, at each rate. Its distance in the sup norm from $\mathcal E$ is exactly $1/2$.

The three-edge geometry and rotating construction have a precursor in Theorem 3.5 of Flesch, Thuijsman and Vrieze. Their table assigns different rewards to joint quitters and their theorem concerns exact limiting-average equilibria. The proof below controls all limits of approximate equilibria for the table in this record. [Original article, pp. 312–313](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf)

## Independent planned dates

There is a unique live public history at every date. Hence a behavioral strategy with live quitting hazards $p_i(t)$ has the same outcomes against all opponents as a first planned date $D_i\in\mathbb N_{\ge1}\cup\{\infty\}$ with survival through $t$ equal to $\prod_{k\le t}(1-p_i(k))$. Sample these dates independently. Conversely any such distribution has a behavioral implementation by dividing its atom at $t$ by the probability of $D_i\ge t$, with arbitrary choices after zero survival. A unilateral change of the law of one date is therefore legitimate, even if a coupling uses the original date to describe its new law. Write $T=\min_i D_i$. A player receives zero if $T=\infty$.

Fix a profile satisfying the FC inequalities at tolerance $\eta>0$. Write $F_i$ for its expected terminal payoff. Actual average payoffs converge in expectation to terminal payoffs on the prescribed profile and on each fixed deviation. Hence $|F_i-v_i|\le\eta$ and the terminal gain of each behavioral deviation is at most $\eta$. Only this direction of conversion is needed for necessity.

## Three restrictions

Let $a_k$ be the probability that exactly $k$ players first quit together, and $s=\Pr(T=\infty)$.

1. Immediate quitting secures 1. Thus $F_i\ge1-\eta$. For the deviation $D_i\mapsto\min(D_i,m)$, the gain converges to $s$ as $m\to\infty$. Payoffs agree eventually on every path with finite $T$, and the deviation gains 1 on $\{T=\infty\}$. Bounded convergence yields $s\le\eta$.
2. Separately delay each player's own date by one stage, keeping infinity fixed. On a sample with a sole first quitter, even that player's delay costs nothing, since quitting one stage later gives 1 including in a tie. On a two-way tie the two individual delays earn 3 and 0 instead of 1 and 1, with total gain 1. On a three-way tie each earns $3/2$ instead of 1, with total gain $3/2$. For a player outside the first quitting set the outcome is unchanged. Thus $a_2+3a_3/2\le3\eta$. Since
$$
W=\sum_i F_i=4 a_1+(7/2)a_2+3a_3,\qquad 4-W=4s+a_2/2+a_3,
$$
we have $4-6\eta\le W\le4$.
3. Suppose $F_i\ge1+\delta$ for all three players, $\delta>0$, and $\eta<1/2$. Necessarily $\delta\le2$. Set $A_t=\Pr(T\le t)$, $A_0=0$. The payoff $L_i(t)$ to committing to date $t<\infty$ satisfies $L_i(t)\le1+2A_{t-1}$. Before $t$ an opponent must have quit to give more than 1. Otherwise $i$ gets 1 at $t$. Under the coupling, the probability an opponent stops before $t$ is at most $A_{t-1}$. Write $B_i=\sup_{d\in\mathbb N_{\ge1}\cup\{\infty\}}L_i(d)$. Independence gives $F_i=\sum_d\Pr(D_i=d)L_i(d)$, hence $0\le B_i-F_i\le\eta$ and $B_i\ge1+\delta$. At each date with $A_{t-1}<\delta/4$, the deficit $B_i-L_i(t)$ is at least $\delta/2$. The total probability each player places on such dates is at most $2\eta/\delta$. The first $t$ for which $A_t\ge\delta/4$ exists since $1-s\ge1-\eta>1/2$. All dates through $t$ have the deficit just bounded. The union bound gives $\delta/4\le A_t\le 6\eta/\delta$, so $\delta^2\le24\eta$.

Let $\eta\downarrow0$ in the FC witnesses for fixed $v$. The first two restrictions give $v_i\ge1$ and $\sum_i v_i=4$; the third gives $\min_i v_i\le1$. This uses ex ante Nash only. The identity expressing $F_i$ as a mixture of date payoffs uses independent randomization.

## Attainment

Take any $v\in\mathcal E$. Choose $i$ with $v_i=1$. At the first stage $i$ alone mixes, quitting with probability $q=(v_{i+1}-1)/2\in[0,1/2]$. Upon survival use the rotating schedule from Theorem 1 beginning at phase $i+1$. In cyclic order $i,i+1,i+2$ the payoff is $(1,1+2q,2-2q)$. At the first stage both actions of player $i$ give 1; each other player gets at least 1 from continuing and exactly 1 from quitting. At subsequent stages use the continuation supermartingale from Theorem 1. All deviations therefore have stage expectations at most the initial promised coordinate. On-path, the deficit of the stage-$n$ expected reward from the initial promise is at most $2(1-q)2^{-(n-1)}$. Thus both of the FC inequalities hold with error $4/N$ at every horizon $N$. The same profile works for all initial states with $N_\varepsilon=\max(1,\lceil4/\varepsilon\rceil)$.

The proof of Theorem 1 showed that all discounted stationary profiles mix at the live state and each active player has value 1. In a uniform payoff vector one coordinate is 1 and the other two sum to 3 and are at least 1. Thus the shortest distance from $(1,1,1)$ is $1/2$, attained at the permutations of $(1,3/2,3/2)$.

## State-occupation check

One can append a singleton-action observer who earns 1 in every stage that starts live and 0 after absorption. This changes none of the active players' strategies or incentives. In a common-rate stationary equilibrium, $H\le\sum_i d_i=\lambda\sum_i(1-p_{i-1})(1-p_{i+1})\le3\lambda$. Thus all hazards vanish. Uniformly along every stationary equilibrium, $(\sum_i d_i)/H\to1$, since the difference is quadratic in the hazards and $H\ge\max_i p_i>0$. Therefore $H/\lambda\to3$. The stationary discounted observer payoff $\lambda/[\lambda+(1-\lambda)H]$ tends to $1/4$. For any FC witness its limiting average is $s\le\eta$. Its coordinate in any uniform Nash vector is zero.

A finite acyclic sequence of new public decision states with leaves in this game does not turn the excluded payoff vector into nonexistence. Select one uniform payoff at each leaf and play equilibria of the resulting finite continuation games backwards. The bounded prefix vanishes in the average and leaf inequalities control every continuation deviation, uniformly when $N$ exceeds the leaf threshold plus the maximum prefix length. Any counterexample based on the discrepancy must supply an additional mechanism that excludes *all* feasible equilibrium payoffs.
