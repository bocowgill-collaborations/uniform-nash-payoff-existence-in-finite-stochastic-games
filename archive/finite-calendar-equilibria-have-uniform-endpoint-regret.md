# Every exact finite-calendar equilibrium leaves a profitable later quit

December 10, 2026. In the three-player quitting game of Flesch, Thuijsman and Vrieze, restrict each independent planned quit date to $\{1,\ldots,K,\infty\}$. For every $K\ge1$, **every exact root Nash equilibrium** gives each player a gain of at least $1/4$ from the omitted date $K+1$. This conclusion survives arbitrary small, stage-independent perturbations of the full payoff table, with a lower bound of $1/30$. The physical game has a cyclic equilibrium. [Flesch, Thuijsman and Vrieze, §§2–3](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf)

## Table and incentives after public survival

The live and perpetual payoff is zero. In the order $1,2,3,12,23,13,123$, the permanent payoff vectors at the first quitting coalition are $(1,3,0),(0,1,3),(3,0,1),(1,0,1),(1,1,0),(0,1,1),(0,0,0)$. Players may use arbitrary independent behavioral strategies. Until absorption the only public history consists of unanimous waits. It is equivalent to draw the three independent planned dates initially.

At any honest-positive surviving date put $x,y,z$ for the three conditional quit probabilities. Conditional on survival, the three private seeds remain independent, since previous survival imposes a separate event on each seed. The continuation payoff after simultaneous waiting is denoted $v$. At player 1 the one-step payoff of waiting less that of quitting is

$$F_1=v_1(1-y)(1-z)+4z-2yz-1,$$

and immediate quitting pays $1-z$. The other players' equations follow by cyclic permutation. A current gain at any positive-probability live history yields a root gain by modifying the corresponding residual planned-date strategy. This remains true when the original strategy is mixed and only its positive mass still waiting is modified.

No reached date has a certain quitter. For instance, if $z=1$, player 1 strictly waits since $F_1=3-2y\ge1$. With $x=0,z=1$, player 2 then strictly quits since $F_2=-1$. With $x=0,y=1$, player 3 strictly waits since $F_3=3$. These three comparisons all involve a certain rival quit, so no unreached continuation payoff enters the contradiction. Rotating indices gives the same conclusion for any possible certain quitter. By induction every date through $K$ is reached with positive probability. In particular every conditional suffix obeys ordinary best-response optimality even though only root Nash was imposed.

## Unperturbed lower bound

Start at the endpoint $v=0$. Suppose $v_i\in[0,1]$, write $D_i=1-v_i$, and set $d=\max_iD_i$. Every actor sometimes waits, so every $F_i\ge0$. Substitution gives

$$F_1=-D_1(1-y)(1-z)-y+3z-yz.$$

If any hazard is zero, these inequalities force all hazards zero cyclically, and then all $D_i=0$. Otherwise all actors mix and each $F_i=0$. For the largest hazard $t$ relabel to have $z=t$. Then

$$3t\le d(1-y)(1-t)+y+yt\le d(1-t)^2+t+t^2.$$

The second inequality uses $y\le t$ and $1+t-d(1-t)\ge0$. Hence $t\le 1-1/\sqrt{1+d}\le d/2$. The updated values are the immediate quitting values, so their deficits are $z,x,y$. Thus the largest hazard at the last date is at most $a=1-1/\sqrt2$, and at successively earlier dates it is at most $a/2,a/4,\ldots$. The deadline recursion also appears for a larger guarded game in the [earlier calculation](finite-deadline-solo-price-threshold.md).

Each player's probability of drawing $\infty$ is the product of its conditional probabilities of waiting on these dates. It is at least $(1-a)(1-\sum_{j\ge1}a/2^j)=(1-a)^2=1/2$, using the union bound on all but the last date. Thus $\infty$ belongs to every player's equilibrium support, and its payoff equals the player's restricted equilibrium payoff. Changing this date choice to $K+1$ against the same rivals improves the payoff precisely when both rivals drew $\infty$. There it replaces zero by the solo receipt one. Using the pure date $K+1$ as a deviation therefore gains at least $1/4$ over the honest mixed payoff. This works for every exact selection, and for any number of appended physical dates or payoff-identical copies of the same date.

## Perturbing every coalition and the endpoint

Suppose each entry of every coalition's prize and of the perpetual payoff is perturbed by at most $\eta\le10^{-3}$. Fix any such table and any exact root equilibrium of its $K$-date restriction. The table may depend on $K$ or be selected jointly with the candidate profile, provided unilateral comparisons use the selected table. No additional independence, sign, or cyclic symmetry is required of the perturbations. The same three strict margins ruling out certain quits lose at most $2\eta$ each and remain strict.

Write $s_i$ for the perturbed solo reward and $D_i=s_i-v_i$ for the current continuation deficit. The terminal deficits are in $[1-2\eta,1+2\eta]$. After centering all rewards in coordinate $i$ at $s_i$, every centered stopping payoff differs from the unperturbed payoff centered at one by at most $2\eta$. For player 1, the waiting comparison and the immediate quitting payoff $Q_1$ satisfy

$$F_1=-D_1(1-y)(1-z)-y+3z-yz+E_1,\quad |E_1|\le4\eta(y+z),$$
$$Q_1-s_1=-z+E'_1,\quad |E'_1|\le2\eta(y+z).$$

On no rival quit the normalized quitting payoff is exactly zero and the waiting payoff is $-D_1$. All errors therefore come from a rival quit, of probability at most $y+z$. The same bounds hold cyclically. This dependence on the rival hazard is why the calculation remains uniform in $K$.

Suppose inductively $D_i\ge0$ for every $i$. Since $F_i\ge0$ we obtain $(1-4\eta)y\le(3+4\eta)z$, hence $y\le4z$ throughout the cycle. Either every hazard is zero, in which case all deficits must be zero by $F_i=-D_i$, or all players mix. In the latter case the previous-stage deficits obey

$$(1-10\eta)z\le s_1-Q_1\le(1+10\eta)z,$$

cyclically. This preserves nonnegative deficits. Taking $z=t$ to be the maximum hazard, its equality $F_1=0$ gives

$$(2-t-8\eta)t\le d(1-t),\qquad d=\max_iD_i.$$

Indeed $3t\le d(1-t)+t+t^2+8\eta t$. Since $2-t-8\eta\ge(2-8\eta)(1-t)$ and $t<1$, we get $t\le d/(2-8\eta)$. The largest deficit at the preceding date is at most $(1+10\eta)d/(2-8\eta)$. For $\eta\le10^{-3}$ both $(1+2\eta)/(2-8\eta)$ and $(1+10\eta)/(2-8\eta)$ are at most $0.51$. The maximum hazard $k$ dates backwards, counting the last date as $k=1$, is at most $0.51^k$. Each player's probability of never quitting exceeds

$$(1-0.51)\left(1-\frac{0.51^2}{1-0.51}\right)>1/5.$$

In the perturbed game the supported pure choice $\infty$ earns the honest payoff. At the fixed profile, reverting to the original payoff table changes either the honest payoff or the payoff of $\infty$ by at most $\eta$. In the original game, $K+1$ improves upon $\infty$ by the product of the two rivals' never probabilities. Its gain over the honest original payoff is therefore greater than $1/25-2\eta>1/30$. All these terminal gains are also limits of the gains in expected Cesàro payoffs for each fixed $K$, by bounded convergence.

## A small date-dependent perturbation evades the obstruction

For any $\eta>0$ retain the original endpoint zero and the original payoffs throughout the final $M$ dates. A symmetric equilibrium of this tail has live entrance value $\nu_M(1,1,1)$ with $\nu_M\uparrow1$. Indeed from a diagonal continuation $v<1$ choose the common hazard $1-1/\sqrt{2-v}$; the one-stage indifference equation holds and the new common value is $1/\sqrt{2-v}$. Starting from zero, the deficit at least halves with each backward step. Fix $M$ with $1-\nu_M<\eta/2$ and $0<e\le\min(1/2,\eta/2)$.

On each of any number of earlier dates add the same vector $\Delta=\nu_M(1,1,1)-(1+e,1,1)$ to every stopping coalition payoff. Its norm is at most $\eta$. On these earlier dates subtracting $\Delta$ from both stopping payoffs and continuation values gives the original stage table with normalized continuation $(1+e,1,1)$ at the interface. The physical perpetual payoff remains unchanged. Prepend a stage at which only player 2 quits, with probability $t=e/(1+e)$. Player 2 is indifferent at one. Player 1's wait and quit values both equal one, while player 3's wait gives $1+2t$ and its quit gives at most one. The new normalized live value is $(1,1,1+2t)$. Rotate the same step, updating the surplus by $e\mapsto2e/(1+e)$. The successive surpluses tend to one, and thus every player has arbitrarily many dates with prescribed hazard bounded away from zero as the prefix length grows. These one-stage equilibria followed by the physical tail form an exact subgame-perfect equilibrium of the perturbed restriction. [Earlier surplus recursion](finite-deadline-solo-price-threshold.md)

Each player's never probability can therefore be made as small as desired. In the original game all restricted unilateral payoffs and the honest payoff change by at most $\eta$ each. The only untested physical response is equivalent to $K+1$, which improves on $\infty$ by precisely the product of the two rivals' never probabilities. The original unrestricted regret of the selected profile is consequently at most $2\eta$ plus the maximum such product. By taking $\eta$ small and then a sufficiently long prefix one obtains vanishing regret despite the robust obstruction for every table constant across dates. Two payoff regimes suffice in this example. The change of units at the interface does not alter any physical payoff at or after the start of the final block.

**Scope.** The bound rules out exact finite-calendar fixed points with small perturbations uniform across dates as a general equilibrium selection method. The [calendar compression theorem](finite-certificates.md) concerns unrestricted regret, including the omitted date, and remains correct. The obstruction leaves approximate restricted equilibria and genuine infinite tail strategies available. This is a paper proof; it does not settle existence in arbitrary ordinary quitting games.
