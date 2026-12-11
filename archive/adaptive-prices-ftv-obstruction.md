# Every small-discount auxiliary selection can miss the ordinary payoff set

In the three-player Flesch–Thuijsman–Vrieze quitting game, every selection of Neyman's auxiliary one-stage equilibria admits a profitable physical deviation. This includes different equilibria or individual discounts after each surviving prefix. As the discounts and one-stage regrets tend uniformly to zero, all selections give the same limiting honest payoff. That vector is at positive distance from the payoff set of all ordinary uniform Nash equilibria, even if one changes the entire profile. The game has an ordinary period-three equilibrium. The obstruction concerns the transfer of the auxiliary prescription and its payoff. [Original game and equilibrium, §§2–3](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf) · [Auxiliary prices, §4](https://arxiv.org/html/2612.15000v1#S4) · [Physical benchmark and payoff table](reachability-stationarity-witness.md)

## One-step equilibria and the physical deviation

Use raw rewards. The sole live joint action is unanimous waiting, with flow zero. Player 1 receives one at its solo quit, zero at player 2's solo quit, three at player 3's solo quit, one at coalitions 12 and 23, and zero at 13 or 123. Rotate the indices for the other players. Absorbing rewards accrue from the next date. Each individual live discounted minmax is $(1-\lambda_i)/2$. Consequently the auxiliary comparison leaves exit rewards in raw units and pays $\beta_i=(1-\lambda_i)/2\in[0,1/2]$ for unanimous waiting. The calculation only needs this interval, and allows its three entries to vary arbitrarily across dates. [Minmax calculation](neyman-finite-prefix.md#what-every-auxiliary-selection-must-do-in-a-reduced-counterexample)

Let $w_i$ be the waiting probability of player $i$, with cyclic indices. Put $u=w_{i+1}$ and $v=w_{i+2}$. Quitting pays $v$. Waiting minus quitting pays
$$
D_i=1+2u-2v-(2-\beta_i)uv .
$$
If $w_i=0$, then $D_{i+1}>0$ gives $w_{i+1}=1$, then $D_{i+2}=-1$ gives $w_{i+2}=0$, and $D_i=3$ contradicts the initial choice. If $w_i=1$, then $D_{i+1}=-1+\beta_{i+1}w_{i+2}<0$, forcing a zero component. Thus every Nash product mixes fully. Its equations are
$$
 w_{i+2}=f_{\beta_i}(w_{i+1}),\qquad f_\beta(u)=\frac{1+2u}{2+(2-\beta)u}.
$$
The map increases in $u$ and weakly increases in $\beta$. For the smallest component $l$ and largest $h$ one has $l\ge f_0(l)$ and $h\le f_{1/2}(h)$. Therefore $1/\sqrt 2\le w_i\le\sqrt{2/3}$.

Write $p_0=\prod_i w_i$. Indifference gives the honest expected reward conditional on an exit at this date as $(v-p_0\beta_i)/(1-p_0)\ge v\ge1/\sqrt2$. At every future date the same bound holds, whatever the auxiliary selection. Survival against honest play or one deviation has a common geometric tail since the two rivals jointly wait with probability at most $2/3$. The true honest continuation $F_i'$ after unanimous waiting is therefore at least $1/\sqrt2$. Waiting for certain at the root and following the prescription thereafter gains
$$
(1-w_i)uv(F_i'-\beta_i)
\ \ge\ (1-\sqrt{2/3})\frac12(1/\sqrt2-1/2)>0.019 .
$$
Every action on the surviving history is in the prescribed support. The deviation therefore cannot trigger any punishment based on a departure from that support. The common tail bounds the difference between terminal and expected $N$-date average payoffs by $O(1/N)$. Replacing an arbitrarily chosen continuation after $T$ dates costs $O((2/3)^T)$ for these comparisons.

Uniformly vanishing one-stage regret has the same limiting implications. Compactness of the product of the discount-price box and the waiting cube places every sufficiently accurate one-stage product arbitrarily close to the exact graph, uniformly over histories. The exit probabilities stay uniformly positive. The reward conditional on an immediate exit and the root one-step comparison above are continuous there.

## The limiting price vector cannot be implemented

When the discounts tend uniformly to zero, all prices tend to $1/2$. At that price $f_{1/2}$ has Lipschitz constant at most $5/8$ on $[0,1]$. The only cyclic fixed triple is $w_i=w=\sqrt{2/3}$. Compactness gives uniform convergence of all selected waiting probabilities to $w$, even for vanishing one-stage regret. Truncate both honest play and a permanent-wait deviation at a common finite date, use continuity there, then send the date to infinity using the common geometric bound. The limiting honest payoff per player and the payoff from waiting forever are
$$
F=\frac{2w(1+w)}{1+w+w^2}=1.194575708\ldots,\qquad
B=\frac{1+2w}{1+w}=1.449489742\ldots .
$$
Indeed the honest unconditional reward earned at one date by an exit there is $4w^2(1-w)+2w(1-w)^2$, and honest survival is $w^3$. A permanent waiter earns $3w(1-w)+(1-w)^2$ per live date from exits there, with survival $w^2$. The limiting deviation gain is $(1+w-w^2)/[(1+w)(1+w+w^2)]=0.254914034\ldots$.

For the assertion about **all** ordinary profiles, consider any finite quitting game with one unanimous continuing tuple and perpetual-waiting flow $c$. Multiple quitting labels are allowed. Let $L_i$ bound every receipt to $i$ when $i$ quits, including simultaneous quits. Let $R>0$ bound the differences among all receipts, flows and these bounds. Write $w_i^*$ for the honest terminal mean counting $c$ on perpetual waiting. At a terminal $\varepsilon$-Nash profile suppose $\delta=\min_i(w_i^*-L_i)>0$. Denote the honest probability of eventual exit by $P$. Then
$$
\min\{P,\delta/(2R)\}\ \le\ 2n\varepsilon/\delta .
$$
For any $0<a<\min(P,\delta/(2R))$, take the first date $t$ at which honest cumulative exit probability reaches $a$. On the unique surviving history each player has an independent tentative first quit date and label. For a planned quit on any fixed date $k\le t$, earlier rival exits have probability at most the honest probability that some tentative date is less than $t$, which is below $a$. If no rival exited earlier, the quitting receipt is at most $L_i$. Thus every such plan pays at most $L_i+Ra\le w_i^*-\delta/2$. The best-response supremum is at least $w_i^*$. The honest expectation is a mixture over personal plans, so its deficit from that supremum is at least $(\delta/2)\Pr(T_i\le t)$. Root $\varepsilon$-Nash bounds this deficit. Taking the union over players gives $a\le2n\varepsilon/\delta$. Take the supremum over $a$. The case $P=0$ is immediate.

For uniform equilibrium approximants, passing to terminal comparisons is valid by bounded convergence separately for every fixed behavioral deviation. Thus any limiting ordinary payoff $b$ with $b_i>L_i$ for every $i$ must equal $c$, since the exit probability must converge to zero. In the FTV game $L_i=1$ and $c_i=0$. Every ordinary uniform payoff has a coordinate at most one. Its distance in supremum norm from the auxiliary payoff $(F,F,F)$ is at least $F-1>0.1945$. This argument also excludes the average $(4/3,4/3,4/3)$ of the three cyclic permutations of the known period-three equilibrium payoff. FTV Theorem 3.5 describes the payoffs of exact equilibria. The date argument here also bounds limiting payoffs of approximate equilibria. [FTV Theorems 3.3–3.5](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf#page=7)

## Check permitting symmetric histories of arbitrary length

For a cyclically symmetric physical profile, the three tentative first dates are independent draws from one law. Write $u$ for its mass at infinity. Following the profile up to date $t$, then quitting on survival, gives limiting terminal gain $u^3$ as $t\to\infty$. Alternatively wait forever. Conditional on all three original dates being finite, exchangeability gives mean gains $1/6,1,2/3,0$ respectively for three distinct dates, a triple tie, a tie at the earlier date and a tie at the later date. For example, with distinct dates only the first actor changes the outcome, replacing its receipt one by an average of $3/2$. With an early pair, each of its members replaces its mean receipt $1/2$ by $3/2$. Writing $p_t$ for the conditional finite-date law, $d=\sum p_t^2$ and $e=\sum p_t^3\ge d^2$, the conditional gain is at least $(1-3d+2e)/6+e\ge23/192$. With one infinite date and two finite dates the same ordering calculation gives nonnegative mean gain. The only negative contribution is from being the sole finite quitter, with probability $(1-u)u^2$. Thus permanent waiting gains at least $(1-u)^3(23/192)-(1-u)u^2$. For $u\le1/5$ this exceeds $1/125$. For $u>1/5$ some finite late stop gains more than $1/125$. Each symmetric profile therefore has one fixed profitable reply with limiting average gain exceeding $1/125$, including profiles with unbounded memory. The ordinary cyclic equilibrium distinguishes one actor at its initial date.

The one-stage equations, geometric-tail transfer, general price exclusion and symmetric date-law calculation were independently reconstructed. All game-theoretic steps here are paper arguments. No solver or Lean build was used for this proof.
