# Recombining arbitrary coordinates of discounted equilibria does not suffice

Consider stationary Nash equilibria for every vector of normalized geometric stage weights with individual rates in $(0,1]$. Enlarge the strategy construction as follows. At every public history each player may take its current marginal from a **different** such equilibrium of the physical game. The choices of equilibria, the selected players' rates and the other players' rates may all depend on the history and may be unrelated across players. The selected actions are taken independently. There is a fixed four-player quitting game with a strictly positive lower bound on regret throughout this entire class. The game has an ordinary uniform equilibrium. This extends the [shared-profile retiming obstruction](discount-obstruction.md), in which contemporaneous coordinates must belong to one equilibrium. A [two-player example](rerooted-common-clocks.md) demonstrates that independent marginal selection can genuinely improve on a common profile.

## The physical table

Number four players by $\mathbb Z/4\mathbb Z$. Opposite players are partners. Each date is a simultaneous independent choice between Quit and Wait. Any nonempty quitting coalition absorbs with its vector paid from that date on. Every quitter receives zero. The remaining receipts are as follows.

* When one player quits, its partner gets $4$ and its other two rivals get $-1$.
* On quitting coalition $\{i,i+1\}$, outsider $i+2$ gets $-1$ and outsider $i+3$ gets $2$.
* On an opposite pair, both outsiders get $0$. On a triple the sole outsider gets $1$.

On unanimous waiting the state persists and each receives $-\kappa$, where the same fixed $\kappa\in(0,1)$ will be used at every date. Write $p_i$ for an individual stationary quit probability, $h_i$ for the rival quit probability, and $C_i$ for the unconditional expected contribution of rival exits if $i$ waits that date. All three depend on the contemporaneous product.

## Bounding every discounted marginal, independently of rates

Against stationary rivals the discounted return from perpetual waiting is
$$
 \frac{C_i-\lambda_i\kappa(1-h_i)}{h_i+\lambda_i(1-h_i)} .
$$
Quitting now earns zero. A discounted best response chooses the better of these two plans by the scalar Bellman recursion, also when the rival hazard vanishes. With $D_i=C_i-\lambda_i\kappa(1-h_i)$, a stationary Nash profile therefore satisfies $D_i\le0$ whenever $p_i>0$, and $D_i\ge0$ whenever $p_i<1$.

There is no nonzero product satisfying these inequalities with $D_i=C_i$.

1. If only one player has positive hazard, either nonpartner has $C_i<0$ while waiting.
2. With two active partners each has a strictly positive waiting contribution. With two active adjacent players each has a strictly negative waiting contribution, so both must quit for certain. The outsider receiving $-1$ cannot wait.
3. For three active players $i,i+1,i+2$, the middle player's receipt from one of its rivals quitting alone is $-1$, and that from both is zero. Unless both endpoints quit certainly, the middle player must quit certainly. In that case $i+2$ gets $-1$ by waiting against either $\{i+1\}$ or $\{i,i+1\}$ and must quit certainly. Now $i$ gets $2$ from waiting, contradicting its positive hazard. If the two endpoints were both certain initially, $i$ gets either $4$ or $2$ by waiting and again cannot be active.
4. With four active players, $\sum_i(1-p_i)C_i$ is the expected sum of outsiders' receipts upon a current exit. The coalition totals are $2$ at any singleton, $1$ at any adjacent pair, $0$ at an opposite pair, $1$ at a triple, and $0$ at the grand coalition. If some player is uncertain, the triple of the other three has positive probability, so this sum is positive, contradicting the active inequalities. If all quit certainly, every player can wait and earn $1$.

Let $B(\kappa)$ be the supremum of every player's quit probability over all stationary Nash profiles at all positive individual discount rates. Then $B(\kappa)\to0$ as $\kappa\downarrow0$. Otherwise take a sequence of products with a nonzero compact limit. Since $|D_i-C_i|\le\kappa$ irrespective of the rate, taking limits on every active or noncertain coordinate yields the excluded inequalities. The conclusion bounds every marginal separately. It survives arbitrary player-specific equilibrium selection at different histories, arbitrary impatient dates, and convexification of the available marginals.

## Why a uniform equilibrium must use larger probabilities

Apply the previously proved [vanishing-collision test, consequence](coalition-face-test.md) to this very table with $\kappa=1$. Its hypotheses are the specified singleton table, perpetual reward $-1$ and nonnegative receipts for every participant in every pair; the other terminal entries can have either sign. It gives $\eta_0,j_0>0$ such that every ordinary terminal $\eta_0$-Nash profile has honest probability at least $j_0$ of a simultaneous exit.

For $0<\kappa<1$, let an otherwise unrestricted profile have terminal regret at most $\epsilon$. If $d$ is its honest nonabsorption probability, then $\kappa d\le\epsilon$. Indeed a player can follow honesty and force its own planned quit at date $T$ if still live. On the nonabsorption event this improves its payoff from $-\kappa$ to zero. The effect on honest paths with a finite exit strictly after $T$ tends to zero by boundedness and the same applies to paths exiting exactly $T$. Evaluating the same strategies at perpetual flow $-1$ reduces every fixed deviation's terminal return and reduces the honest return by $(1-\kappa)d$. Their terminal regret in the $\kappa=1$ table is therefore at most $\epsilon/\kappa$.

At every date of any recombined profile, each quit probability is at most $B(\kappa)$. Each of six pairs has conditional chance of jointly quitting bounded by $B(\kappa)$ times the current probability of any quit. Multiplying by the honest chance of reaching the date and summing proves that total simultaneous-exit mass is at most $6B(\kappa)$. Choose and freeze a positive $\kappa<1$ for which $6B(\kappa)<j_0$. The simultaneous-exit bound contradicts terminal regret at most $\kappa\eta_0$ in the frozen game. For each recombined profile some unilateral deviation consequently has terminal gain greater than $\kappa\eta_0$. Holding that deviation fixed and letting $N\to\infty$ gives gain greater than any smaller threshold at all sufficiently large horizons. No numerical choice of $\kappa$ is needed for this existence assertion.

An unrestricted equilibrium of the same physical game follows from the [alternating-pair construction](cyclic-pair-support-index.md) with unrestricted outsider collision receipts and zero rewards to quitters. The conclusion is an obstruction to taking discounted equilibrium coordinates as the entire physical action menu. It leaves constructions using off-menu protocol phases or punishments open. Paper proof only.
