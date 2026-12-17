# Exact continuation prices can force oscillating physical payoffs

**Proposition.** A finite game has a profile satisfying the [unrestricted target](uniform-subgame-perfection.md#exact-target) with zero regret at every horizon and exact payoffs at all original starts. One common subsequence of horizons gives compact menus of continuation prices. From a particular continuation price, every implementation that keeps all its internal prices in those menus and preserves the honest expected price at every step has a strictly positive upper limit of a player's physical averages. That player's quoted payoff and subsequential best-reply payoff are both zero.

The same starting price can be implemented exactly with convergent physical averages if the internal prices may lie arbitrarily close to the menus. All sufficiently late leaves still use menu prices, with zero terminal regret throughout. Thus the [physical prefix test](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator) permits the implementation.

## A game with three live phases

The live state $r$ runs cyclically through $\mathbb Z/3\mathbb Z$. Three players move simultaneously and independently conditional on the public history. A player $i$ chooses Continue or Withdraw, a second player chooses Wait or Exit, and a third chooses a mark $H$ or $L$. The latter two players always earn zero. Five passive players have one action each. Their coordinates are the three phase indicators, an $H$ indicator and a withdrawal indicator.

* Withdraw takes priority and gives everyone zero on the current date. Thereafter the withdrawal indicator alone pays one permanently.
* Under Continue, player $i$ earns one on an $H$ date and zero on an $L$ date, including the exit date. The passive players earn zero on this date. Wait moves to $r+1$. Exit moves to a permanent state paying one to the current phase indicator and, for an $H$ exit, one to the $H$ indicator. All other permanent receipts are zero.

All permanent states have one action per player. The game has only three live and seven permanent states. The following clock is part of the public strategy.

At every live start prescribe Continue, Wait and $L$. Keep these prescriptions until the first surviving $H$ date. At the next live state start the clock at the least positive integer $n$ congruent to that state modulo three. Once started, advance the clock by one after each survival, regardless of the realized mark.

For $n\ge1$ put
$$
\omega_n=2^{-n^2},\qquad R_n=1+\sum_{k\ge n}\omega_k,\qquad
p_n=\frac{\omega_n}{R_n}.
$$
Set $M_0=0$ and $M_d=2^{2^d}$ for $d\ge1$. For $M_{d-1}<n\le M_d$ let $b_n$ equal one for odd $d$ and zero for even $d$. At clock $n$ prescribe Continue, Exit with probability $p_n$, and the mark $H$ exactly when $b_n=1$.

At every history player $i$ can only shorten the stream of nonnegative receipts by withdrawing. The other active players are indifferent and the passive players have no choice. Thus regret is zero for every horizon. From any original live start all honest receipts are zero forever. Permanent starts give their prescribed vectors at every date. The clock occurs at feasible histories of zero honest probability, including every positive $n$ by varying the initial phase and continuing to survive.

## The menus from a common subsequence

Starting at clock $n$, the probability of reaching date $k\ge n$ live is $R_k/R_n$, since $1-p_t=R_{t+1}/R_t$. The probability of exiting at $k$ is $\omega_k/R_n$ and the probability of perpetual play is $1/R_n$. The honest $N$-stage average of $i$ is
$$
\frac{1}{NR_n}\sum_{k=n}^{n+N-1} R_k b_k.
$$
For every fixed $n$ its difference from $(NR_n)^{-1}\sum_{k=n}^{n+N-1} b_k$ tends to zero since $R_k\to1$. Removing or adding $n-1$ terms at the ends changes the average of the marks by at most $2(n-1)/N$. Since $M_{d-1}/M_d\to0$, the horizons $M_{2j}$ give limit zero and $M_{2j+1}$ give limit $1/R_n$. These are also the lower and upper limits and the corresponding best-reply limits.

The passive averages converge in expectation to the probabilities of the corresponding exits, by bounded convergence. Along the single subsequence $M_{2j}$ write $z_n$ for the vector at clock $n$. Its only possibly nonzero coordinates are
$$
z_{n,r}=\frac{\sum_{k\ge n,\ k\equiv r\pmod 3}\omega_k}{R_n},
\qquad
z_{n,H}=\frac{\sum_{k\ge n}\omega_k b_k}{R_n}.
$$
The menu at a live state $r$ is exactly
$$
X_r=\{0\}\cup\{z_n:n\ge1,\ n\equiv r\pmod 3\}.
$$
Indeed histories before activation have price zero, and $z_n\to0$. Each permanent menu is its singleton receipt. Honest and optimal unilateral prices coincide at every history by the zero-regret observation.

## Why exact prices force the prescribed clock

Consider any finite or infinite public tree with a price $z(h)\in X_{s_h}$ at each node and an independent product at each nonterminal node, satisfying
$$
z(h)=\mathbb E[z(h')\mid h]
$$
for the price at the next public history $h'$. This equality is necessary if prices are exact honest expected terminal payments. All active players have zero coordinate in every menu, so the unilateral price inequalities hold automatically.

Start a step at $z_n$, in phase $n\bmod 3$. Withdraw must have probability zero by its indicator. Define the affine function $a(z)=1-\sum_{r=0}^2 z_r$, using only the three phase indicators. Then $a(z_n)=1/R_n$, $a(0)=1$, and $a$ vanishes at every Exit receipt. Write $r_1,r_2$ for the next two phases. Neither of their indicators pays on an exit at the current phase. Hence
$$
\frac{(z_{n,r_1},z_{n,r_2})}{a(z_n)}
=\sum_{h'\ {\rm live}}
\frac{\Pr(h'\mid h)a(z(h'))}{a(z_n)}
\frac{(z_{r_1}(h'),z_{r_2}(h'))}{a(z(h'))}.
$$
The weights sum to one by the price equality for $a$. Every live child of positive probability has strictly positive weight.

For $m\equiv n+1\pmod3$, denote the projected point of $z_m$ by
$$
P_m=\left(\sum_{\ell\ge0}\omega_{m+3\ell},
           \sum_{\ell\ge0}\omega_{m+1+3\ell}\right).
$$
The left side of the preceding convex combination is $P_{n+1}$. Its possible terms are zero and all the $P_m$ in this phase, including indices earlier than $n+1$. Each $P_m$ is exposed in this set. Indeed
$$
P_m-P_{m+3}=(\omega_m,\omega_{m+1}),\qquad
d_m=\frac{\omega_{m+1}}{\omega_m}=2^{-2m-1}.
$$
Choose $c$ strictly between $d_m$ and $d_{m-3}$, or any $c>d_m$ at the first index. The functional $(x,y)\mapsto cx-y$ has successive differences $\omega_t(c-d_t)$ between $P_t$ and $P_{t+3}$. These differences are negative for $t<m$ and positive for $t\ge m$. Thus $P_m$ is its unique maximum, also beating zero since the subsequent values strictly decrease to zero.

Consequently every positive-probability live child has price $z_{n+1}$. Comparing $a$ forces survival probability $R_{n+1}/R_n$, hence Exit probability $p_n>0$. The $H$ indicator gives
$$
\Pr(\mathrm{Exit},H\mid h)
=z_{n,H}-(1-p_n)z_{n+1,H}=p_n b_n.
$$
Independence forces the probability of $H$ itself to equal $b_n$. Induction now forces the physical average formula above from every initial clock price $z_n$, through the full length of any such tree.

In particular no fixed cutoff can enforce an upper bound below $1/R_n$ on all subsequent physical averages of $i$ through arbitrarily long trees. One can take a single sufficiently late odd-block endpoint beyond that cutoff. Even a small allowance in the initial quote alone leaves the constraint in force if it must belong to $X_{n\bmod 3}$, since $z_n$ is isolated there by its $a$ coordinate.

## Preserving the initial price with small changes inside the tree

Fix $n$ and a tolerance $\eta>0$. Follow the clock up to but excluding a date $m>n$ so late that $R_m-1<\eta$. Conditional on reaching $m$, put
$$
A_r=\frac{1}{R_m}\sum_{k\ge m,\ k\equiv r\pmod 3}\omega_k,\qquad
C_r=\frac{1}{R_m}\sum_{k\ge m,\ k\equiv r\pmod 3}\omega_k b_k.
$$
Use the three successive dates $m,m+1,m+2$, one for each phase. At phase $r$ prescribe Continue, Exit with probability
$$
\frac{A_r}{1-\sum_{t\ {\rm already\ tried}} A_t},
$$
and independently mark $H$ with probability $C_r/A_r$. Here $A_r>0$, $0\le C_r\le A_r$ and $\sum_r A_r=1-1/R_m<1$. After the three trials use Continue, Wait and $L$ forever on survival. The trial schedule ignores past marks.

Conditional on reaching $m$, the exit mass at phase $r$ is exactly $A_r$, with $H$-exit mass $C_r$. Thus the expected permanent vector, taking zero on perpetual play, equals $z_m$ there and $z_n$ at the original start. At any live node during or after the trials the remaining exit probability is at most $(1-1/R_m)/(1/R_m)=R_m-1$. Its expected terminal vector lies within $\eta$ of the zero menu price. Before the trials the expected terminal vectors equal the old clock prices.

Write $L_*=m+3-n$ for the number of dates up to and including the final trial. Truncate at any length $T\ge L_*$ and pay the permanent receipts at absorbed leaves and zero at live leaves. These are menu prices. Every active player's terminal receipt is always zero, so terminal regret vanishes at every node. Under honest play the physical rewards coincide with the terminal vector after the first $L_*$ dates on every path. Their expected $N$-stage averages therefore differ from $z_n$ by at most $L_*/N$ for $L_*\le N\le T$. Player $i$ can still only shorten a nonnegative stream by withdrawing. Thus the common cutoff $\max\{L_*,\lceil L_*/\eta\rceil\}$ works for all sufficiently long truncations. The zero and permanent menu prices have constant implementations. In particular $X\subseteq\mathcal F(X)$ for this example, even though the extra exact internal price restriction blocks every $z_n$.
