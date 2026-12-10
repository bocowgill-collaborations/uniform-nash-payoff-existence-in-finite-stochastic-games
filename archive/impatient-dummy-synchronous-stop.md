# A dummy's stopping incentive concentrates fake absorption on one date

Consider a finite positive recursive quitting game with one continuing action per player and one or more quitting labels. Every nonempty set of real quits absorbs. Real terminal rewards are in $[0,1]$, and every real player has a label assuring at least $b>0$ whenever it uses that label. Add a dummy with one stop action. A genuine absorption has priority over a simultaneous dummy stop, and pays the dummy one. When the dummy stops without any real quit, it earns $\delta\in(0,1)$ and the real players earn zero. Perpetual survival pays zero to the dummy and one to each real player. The physical game before modification pays zero on perpetual survival.

**Result.** Even exact Nash play of this auxiliary game can have fake-stop probability bounded away from zero as $\delta\downarrow0$. Moreover, keeping its physical strategy through the proposed stop and replacing that stop by any continuation can leave a uniform positive deviation gain. For a sequence of $\varepsilon$-equilibria with $\varepsilon/\delta\to0$, persistent fake stopping has a specific necessary form: the dummy attempts on one deterministic date with probability tending to one, and a genuine rival exit on just that same date has nonvanishing probability for every real player.

## Why the dummy's deadline has an atom

Because there is a unique continuing path before any quit or dummy stop, independent behavioral strategies can equivalently be sampled along this path in advance. Let $T_i$ be player $i$'s tentative first quit date, $T=\min_iT_i$, and $D$ the dummy's tentative first stop date, taking $\infty$ when appropriate. The dates of distinct players are independent; in particular $T$ and $D$ are independent. These variables include prescriptions on all-continuing histories of zero honest probability. Put
$$
 u=\Pr(T=\infty),\qquad E=\Pr(D<T<\infty),\qquad
 W=\Pr(D=T=\infty),\qquad L=\varepsilon+W .
$$
If the dummy deviates to a deterministic date tending to infinity, its payoff tends to $\Pr(T<\infty)+\delta u$. Comparing with its prescribed payoff gives
$$
                 (1-\delta)E+\delta W\le\varepsilon.       \tag{1}
$$
In particular (1) constrains fake stops that preempt an eventual genuine quit. It allows a fake stop on paths where no real player would ever quit.

For a real player $i$ and date $t$, let it follow its strategy until $t$, and on reaching that date replace its planned wait by its guaranteed quit while keeping any planned quitting label. On $T=\infty,\ D\ge t$ it gets at least $b$; the old reward there was zero except on the event of probability $W$. On the other histories the only possible loss requires $D\ge t$, and either at least one rival brings about the first genuine exit at $t$ while $i$ would wait, or a later finite genuine exit $t<T<\infty$. More precisely the first event is $T_{-i}=t,\ T_i>t$, where $T_{-i}$ is the earliest rival date and ties between rivals are permitted. Each loss is bounded by one. Nash and the independence of the dummy give
$$
 b u\,\Pr(D\ge t)\le L+\Pr(D\ge t)
       \big[\Pr(T_{-i}=t,T_i>t)+\Pr(t<T<\infty)\big].     \tag{2}
$$

Now suppose $u\ge c>0$ and both $E,W\to0$, as follows from (1) along $\delta\to0,\ \varepsilon/\delta\to0$. Since $W=u\Pr(D=\infty)$, the dummy has a finite median $j$ eventually. Take the earliest such median, so $\Pr(D\ge j)\ge1/2$ and $\Pr(D\le j)\ge1/2$. Applying (2) at $j$ gives $\Pr(j\le T<\infty)\ge bu-2L$. A dummy stop before $j$ on any such path contributes to $E$. Likewise the combination $D\le j<T<\infty$ contributes to $E$, so $\Pr(j<T<\infty)\le2E$. At $j+1$ use (2) with its bracket bounded above by this last tail. Thus, as soon as the denominators are positive,
$$
 \Pr(D<j)\le\frac{E}{bu-2L},\qquad
 \Pr(D>j)\le\frac{L}{bu-2E},\qquad
 \Pr(T_{-i}=j,T_i>j)\ge bu-2L-2E\quad\text{for each real }i. \tag{3}
$$
The median date may depend on the equilibrium. Persistent fake probability implies the required lower bound on $u$ along a suitable subsequence, since $\Pr(D<T)\le E+u$. Consequently either frequent fake stops disappear or (3) forces simultaneous concentration. In particular a diffuse dummy prescription, or a bound that rules out the required rival atoms, would suffice for vanishing *honest* fake probability. Conversion to a physical equilibrium would separately need control under unilateral deviations.

## Exact characterization by a one-stage game

Let $G_0$ be the finite game in which any real quit pays the actual reward and unanimous waiting pays every real zero. Let
$$
          q_*=\max_{x\in \operatorname{NE}(G_0)}
                      \Pr_x(\text{all real players wait}).
$$
The maximum exists by compactness and finite Nash existence. For **each** $0<\delta<1$, the maximum honest fake probability over exact auxiliary Nash equilibria equals $q_*$. More generally, if $\delta_n\to0$, $\varepsilon_n/\delta_n\to0$, then the supremum of honest fake probability over auxiliary $\varepsilon_n$-equilibria tends to $q_*$.

For the lower bound let the dummy stop surely at date one, play any $x\in\operatorname{NE}(G_0)$ there, and have the reals never quit on a subsequent all-continuing path. This is an exact Nash equilibrium: the reals face exactly $G_0$ and the dummy loses no future real absorption by stopping now.

For the upper bound consider any sequence with fake probability bounded away from zero. By (1), $u$ is bounded below and (3) supplies dates $j_n$ with $\Pr(D=j_n)\to1$. Write $x_n$ for the real product at the live public history before that date. That history has honest probability
$\Pr(T\ge j_n)\Pr(D\ge j_n)$, bounded below by a positive constant. A real player may deviate only in its current mixed move on that history and then follow the prescriptions after survival. Hence the gain of any such one-step conditional deviation is at most $\varepsilon_n/[\Pr(T\ge j_n)\Pr(D\ge j_n)]$. At that history the conditional probability of a dummy stop tends to one. Therefore, under compliance or any changed real move, the contribution of successors differing from the $G_0$ comparison is at most $\Pr(D>j_n\mid D\ge j_n)=o(1)$. Compactness and continuity show that every subsequential limit of $x_n$ is in $\operatorname{NE}(G_0)$. The fake mass equals $\Pr(T\ge j_n)\Pr_{x_n}(\text{all wait})+o(1)$, which has upper limit at most $q_*$. Taking a near-maximizing sequence proves the asserted extremal limit. The same proof without limits applies to any exact equilibrium with positive fake probability: (1) gives $E=W=0$, (3) forces $D=j$ almost surely, and the real product at this reached date is an exact stage equilibrium. This proves the equality for each $\delta$.

The finite normal-form criterion $q_*=0$ therefore characterizes when **every** such patient dummy selection eliminates honest fake stops. A particular selection may do better, and the criterion concerns the honest probability only.

## Subgame credibility removes honest fake stopping but can leave an impossible payoff

Suppose the auxiliary profile is an $\varepsilon$-equilibrium following every public all-wait history, including histories of zero honest probability. At any such history (1) gives continuation probability of perpetual joint survival at most $\varepsilon/\delta$. A real player can quit immediately for at least $b$, so its honest auxiliary continuation payoff is at least $b-\varepsilon$. Fake stopping pays it zero and other terminal or perpetual receipts are at most one. Its continuation probability of genuine absorption is therefore at least $b-\varepsilon-\varepsilon/\delta$. When the dummy is ignored, the probability that the real players eventually quit is at least this high as well.

For every $t$ with $\Pr(T>t)>0$, apply this observation to the all-wait continuation after date $t$, using its prescribed real laws also when the dummy was expected to stop. Then
$$
 E=\sum_{t<\infty}\Pr(D=t)\Pr(T>t)\Pr(t<T<\infty\mid T>t)
 \ \ge\ (b-\varepsilon-\varepsilon/\delta)\Pr(D<T).
$$
The factor is positive for suitable accuracy. This proves an $O(\varepsilon)$ bound on honest fake probability when $\delta\downarrow0,\ \varepsilon/\delta\to0$, and zero honest fake probability for exact subgame-perfect equilibria.

Even the latter property does not suffice for physical transfer. Two real players $A,B$ have one quit action each. $A$ earns one when either player quits alone and $1/4$ when both quit. $B$ earns one on every genuine quit. From every live history let $A$ quit surely, $B$ quit with probability $1/4$, and the dummy stop surely. The dummy always receives one while $A$ adheres. $B$ is indifferent between its physical choices. By acting as prescribed $A$ gets $13/16$, whereas waiting gets $1/4$ from a possible $B$-quit and zero otherwise. After any own move the outcome is already settled by another player's sure choice. These comparisons apply at every public history and to every full deviation. The auxiliary profile is stationary and exactly subgame-perfect for every $0<\delta<1$; its honest fake probability is zero in every subgame.

In the physical game $A$ can instead try at independent rate $p>0$ each date. On a rival attempt its expected receipt is $1-3p/4$; an own solo quit pays one. Its expected waiting time until actual absorption is at most $1/p$ uniformly over rivals. Thus its original uniform security level and upper minmax both equal one. No payoff $13/16$ to $A$ can be supported in the physical game, under any choice of continuation. The price of the dummy's threat on a survival induced by suppressing the sole sure real quit accounts for the loss. There are physical equilibria, for example a sure solitary $A$ with $B$ always waiting. The example rules out transfer of the stated selection even if an augmented-theorem hypothesis furnished exact stationary subgame-perfect play.

**Undominated dummy selection.** In the full marked-date strategy space the dummy's only undominated law is $D=\infty$ almost surely. If a law has any positive finite atom, shift each finite attempt one date later, leaving its mass at infinity in place. For every real tentative date this weakly improves the dummy's payoff; for a deterministic real quit one date after a positive finite atom the gain is strictly positive. Conversely any distinct law has positive finite mass and does worse than never stopping against some sufficiently late deterministic finite real quit. This uses the availability of a real player who can choose a deterministic quit at any finite date.

An auxiliary $\varepsilon$-equilibrium **with** this undominated dummy law would transfer: (1) gives $u=W\le\varepsilon/\delta$, deleting the modified perpetual payoff reduces honest real payoffs by at most $u$, and every possible real deviator's physical terminal payoff is weakly lower than its auxiliary payoff. Physical terminal regret would be at most $\varepsilon+\varepsilon/\delta$, with the ordinary uniform-average conclusion by positivity. Existence of a Nash selection that uses this law while allowing all dummy deviations remains a separate condition.

## Exact witness and failure of every continuation of its first date

Take two real players with a single quit label each. A quitter earns $b\in(0,1)$ regardless of the other real player's action; a waiting player earns one if its rival quits. In the auxiliary game instruct the dummy to stop for sure on date one, and each real player independently to quit on that date with probability $b$. If the dummy has waited and the reals have not quit, instruct both reals to wait forever.

No real can gain at date one: quitting pays $b$, and waiting pays $b\cdot1+(1-b)\cdot0=b$. The dummy cannot gain by waiting, since genuine stops occur only on the first date and the best it can get on every other path is $\delta$. These comparisons test arbitrary full deviations. The profile is exact Nash for every $\delta$, with fake probability $(1-b)^2$ and zero honest perpetual survival. The mechanism in (3) is present on that first date.

Keep the physical first-date mixed actions and replace a fake stop by *any* physical strategy continuation after unanimous waiting. Write $c_i\in[0,1]$ for the resulting honest terminal payoff conditional on reaching that continuation. The root honest payoff is $b+(1-b)^2c_i$. Player $i$ can wait on the first date and then obtain at least $\max\{b,c_i\}$ if both players waited, either by quitting unilaterally or following the continuation. Its gain is at least
$$
 (1-b)\big(\max\{b,c_i\}-(1-b)c_i\big)\ \ge\ b^2(1-b).
$$
This applies to every extension of the prescribed root mix. For $b=1/2$, the fake probability is $1/4$ and the terminal regret is at least $1/8$. As the stage averages converge on every fixed profile and fixed deviation to the terminal payoff, for every such extension its maximal regret at sufficiently long horizons stays bounded away from zero. The argument allows arbitrary history-dependent punishments following the dummy's proposed stop.

The physical game has other uniform equilibria, for example one real quits for sure initially, and the other waits. Prescribing that the other waits forever after an unexpected unanimous wait completes the equilibrium. The example disproves automatic transfer of the highlighted augmented equilibrium and leaves the possibility of selecting a different augmented equilibrium. For an alternative modification with one *real* impatient player, see [the one-impatient-player reduction](one-impatient-player-deadline.md). An independent reviewer reconstructed the two marked-time inequalities, the extremal stage-game formula, both example computations and the subgame-perfect bound. This is a paper result, with no computation or build.
