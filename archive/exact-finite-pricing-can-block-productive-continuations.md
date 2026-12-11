# Exact finite pricing can block productive continuations

There is an integer three-player ordinary quitting game with an exact cyclic terminal Nash equilibrium and a uniform Nash payoff. In this game, every exact Nash equilibrium of every finite priced calendar has the following property for all sufficiently small outcome-price perturbations. The first possible honest absorption occurs at the last date, all players wait before that date, and every player has a profitable omitted late quit in the original game. The gain is greater than $1/5$, uniformly in the calendar length and in the perturbations. The permitted perturbations may be chosen independently for each coalition at each date. A single small change at a cut is therefore insufficient, even in a game with a productive exact infinite equilibrium.

## The game and its periodic equilibrium

There is one live state. Actions are simultaneous and independent conditional on public history. The first nonempty quitting coalition fixes a permanent prize. The all-wait flow and the perpetual-wait payoff are zero. The prize table is

| Quitting coalition | Payoff |
|:--|:--|
| $1$ | $(1,3,0)$ |
| $2$ | $(0,1,3)$ |
| $3$ | $(3,0,1)$ |
| $12$ | $(1,2,3)$ |
| $23$ | $(3,1,2)$ |
| $13$ | $(2,3,1)$ |
| $123$ | $(2,2,2)$ |

Repeat the order $1,2,3$. On each date the named player quits with probability $1/2$, and all others wait. For player $i$, the three phase values beginning at its own date are $(1,1,2)$. Its singleton receipts as the named player cycles through $i,i+1,i+2$ are $(1,0,3)$. The proposed values satisfy the three recursions $1=(1+1)/2$, $1=(0+2)/2$, and $2=(3+1)/2$. Boundedness and geometric absorption identify them with the actual honest terminal values.

On its own date the actor receives $1$ from either action, with the specified next phase price on a wait. On rival $i+1$'s date, quitting gives $i$ a receipt of $1$ whether or not that rival quits, which equals its wait value. On rival $i+2$'s date, quitting gives $i$ expected receipt $(1+2)/2=3/2$, below its wait value $2$. These one-step inequalities apply to all pure choices, and hence to every conditional mixed deviation. Every unilateral deviator faces two rival half-hazards per three dates. Survival through $t$ dates therefore has probability at most $2^{-2\lfloor t/3\rfloor}$ against any deviation. Iterating the inequalities and sending the truncation date to infinity proves exact terminal Nash. The same bound gives $O(1/N)$ error between terminal and $N$-date average comparisons, uniformly over deviations. Starting at player 1's date, the uniform payoff is $(1,2,1)$.

## Every finite pricing has a last-date bottleneck

Fix an integer $K\ge1$ and $0\le\eta\le1/100$. The finite priced game allows each player to choose its independent planned quit date in $\{1,\ldots,K,\infty\}$. On date $t\le K$ a nonempty quitting coalition $S$ receives any vector $r_t(S)$ within $\eta$ of its displayed physical prize, in sup norm. If nobody has quit by $K$, the game pays a terminal fill $g$ with $\|g\|_\infty\le\eta$. The payoff is the prize or fill. In particular a wait before the cutoff carries the continuation price if everyone waits that date. Nash's theorem gives an exact root equilibrium because the planned-date sets are finite. A common small shift to all pre-cut prizes, arbitrary small payoff changes in two regimes, and different small price errors on every date are special cases. A one-time bonus for surviving a specified cut also fits by adding it to each prize after the cut and to the fill.

For an unperturbed one-stage comparison, use continuation $v$ when everyone waits and write $x,y,z$ for the current quitting probabilities. Player 1's quit payoff is $Q_1=1+z$. Its wait payoff is $v_1(1-y)(1-z)+3z$. Thus the wait-minus-quit comparison is

$$
F_1=(v_1-1)(1-y)(1-z)-y+z+yz.
$$

The other comparisons follow by rotation. Keeping the stated continuation $v$, changing the date's prize table by at most $\eta$ changes each quit or wait payoff by at most $\eta$ and each $F_i$ by at most $2\eta$.

### Every date is reached

In any exact root Nash equilibrium, a reached date cannot have a certain quitter. To see this, suppose $z=1$. Player 1's unperturbed comparison is $F_1=1$ for every $y$, so its perturbed comparison is positive and $x=0$. With $x=0,z=1$, player 2's comparison is $-1$ before perturbation, so $y=1$. With $y=1,x=0$, player 3's comparison is $1$ before perturbation, a contradiction to $z=1$. All three inequalities are independent of continuation, since each uses a certain rival quit. Rotation handles the other two possible certain quitters. Each action change can be made on the positive-probability history that reaches this date. Thus there is no assumption of optimality at an unreached history.

By induction, all dates and the all-wait cutoff are reached with positive probability. At a reached date a player can alter its current hazard and then use its prescribed residual planned-date law conditional on having waited. Testing this change at the root gives exactly the static one-step Nash inequalities with the honest survival continuation $v$. Conditioning on survival preserves independence of the rival planned dates, which is the conjunction of the separate events that each rival has yet to quit. These comparisons hold for every exact root Nash equilibrium.

### The last date raises all prices above one

At the last date, the perturbed comparison differs by at most $2\eta$ from the comparison with the original prizes and original terminal fill zero. At $v=0$ the displayed formula reduces to $F_1=-1+2z$. Every player waits with positive probability, so the perturbed $F_i$ are nonnegative. Cyclically each hazard is at least $1/2-\eta>0$. Every actor therefore mixes, and indifference gives

$$
\big|p_{i,K}-1/2\big|\le\eta,
\qquad
\big|v_{i,K}-3/2\big|\le2\eta.
$$

The second bound follows from the perturbed quit payoff, within $\eta$ of $1$ plus the relevant rival hazard. Here $v_K$ denotes the continuation value at the start of the last date.

### Earlier dates wait at those prices

Suppose $\|v-(3/2,3/2,3/2)\|_\infty\le2\eta$, so every $d_i=v_i-1\ge1/2-2\eta>0$. If player 1's harmful rival has $y=0$, then $F_1=d_1(1-z)+z\ge\min(d_1,1)>2\eta$. The perturbed comparison is strictly positive, so player 1 cannot quit. The corresponding implications cycle through the three players. If any player quits with positive probability, all three therefore do. None quits surely, so all three perturbed comparisons would then be zero.

To exclude this possibility let $d=1/2-2\eta\in(0,1)$. The sum of the perturbed comparisons is at least

$$
d\sum_{j<k}(1-p_j)(1-p_k)+\sum_{j<k}p_jp_k-6\eta
\ \ge\ d-6\eta\ >\ 0.
$$

The first inequality follows by cancellation of the linear hazard terms. The second uses $d\le1$ and the fact that the expected number of agreeing pairs among three independent binary choices is at least one. This contradicts indifference. Hence everyone waits. The stage has the same continuation price $v$ at its entrance, so backward induction yields unanimous waiting before date $K$, for every sequence of admissible perturbed tables.

### A late deviation in the original game

Every player's probability of choosing $\infty$ is at least $1/2-\eta$. The pure $\infty$ plan is supported in the perturbed restricted equilibrium, so it earns the same perturbed payoff as the honest plan. Replacing the entire calendar by the original payoff table and perpetual receipt changes the payoff of either plan by at most $\eta$. Against the unchanged rivals, replacing the pure $\infty$ choice by $K+1$ changes the original terminal payoff exactly when both rivals planned $\infty$. There it replaces zero by the own solo receipt $1$. The resulting deviation earns at least

$$
(1/2-\eta)^2-2\eta\ \ge\ (49/100)^2-2/100\ >\ 1/5
$$

over the original honest terminal payoff. For any fixed $K$ and chosen profile, the same gain is the limit of the gains in expected average payoffs. If $K=0$, immediate quitting improves on perpetual waiting by $1$. $\square$

## What the obstruction says about continuation prices

For the unperturbed table, the unique nonempty finite-suffix entrance payoff is $(3/2,3/2,3/2)$ at every suffix length. There the unique static equilibrium is unanimous waiting, and the proof makes this true for prices in a neighborhood. A shifted prefix supplied with a nearby entrance price therefore makes no honest progress. The only other physical finite fill in this construction is the empty suffix at zero. Prices near it produce one active stage with survival bounded away from zero. In contrast, truncating the exact cyclic equilibrium at its *actual next-phase payoff* gives an exact finite equilibrium with arbitrarily small honest survival. Those continuation prices are separated from the two finite-suffix prices just identified. Thus truncation gives productivity at genuine cycle prices without giving nearby productivity at exact finite-suffix prices.

A global bonus for selecting one's planned date is a different perturbation. A bonus depending on the privately chosen plan is paid even when an earlier rival exit preempts that plan. It generally cannot be assigned to the observed first coalition and its date. In a finite normal form, if all supported pure actions are within $\varepsilon$ of a best response, giving each supported action a bonus equal to its shortfall makes the same profile exact with bonuses between zero and $\varepsilon$. This operation changes strategic-plan payoffs, while the lower bound above applies to outcome prices. The proof also concerns a terminal comparison game with a single fill. It does not charge separate cumulative transfers for waiting before the fill.
