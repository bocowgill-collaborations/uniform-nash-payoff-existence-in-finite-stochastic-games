# A four-player proportional quitting table beyond certain exits and stationary approximation

Consider a one-live-state game in which a nonempty set $J$ of quitters receives permanent vector $|J|^{-1}\sum_{j\in J}A_{\cdot j}$. Every player can quit or wait. Actions are public, simultaneous choices are independently randomized, and indefinite waiting pays $-1$ in every coordinate. Normalize $A_{ii}=0$. The following table has no exact terminal Nash profile with a certain first-date quitter, has complementarity degree $+1$, and admits no sequence of stationary profiles with terminal regret tending to zero:

$$
A=\begin{pmatrix}0&-102&1&100\\-1&0&-200&2\\200&-1&0&-1\\-2&1&-2&0\end{pmatrix}.
$$

These exclusions also apply to the corresponding uniform full-horizon strategy requirements in the stated restricted classes. The table has three mutual harm pairs, two mutual favor pairs, and one oriented pair. Every off-diagonal subset-sum sign in each row agrees with the representative $(0,-4,1,1),(-2,0,-4,3),(3,-1,0,-1),(-4,1,-4,0)$ from the chamber record. Thus the subset signs do not decide even the existence of a one-stage assured exit. [Sign-chamber definition](four_luce_anchor_chambers.py)

## Every choice of a certain first-date quitter fails

Against a nonempty set of rival quitters $J$, player $i$'s gain from joining is $-\sum_{j\in J}A_{ij}/(|J|(|J|+1))$. If a player is certain to quit, all the other players face a finite first-stage game without a surviving outcome. Their marginals must be a Nash profile of that constrained game. A strict preferred action against every possible move of the remaining free players is therefore forced.

* If 1 is certain, 3 always waits and 4 always quits, after which 2 waits. Against singleton 4, player 1 strictly prefers waiting.
* If 2 is certain, 1 always quits. Given them, 4 quits and 3 waits. Against $\{1,4\}$, player 2 strictly prefers waiting since $-1+2>0$.
* If 3 is certain, both 2 and 4 always quit and 1 then quits. Against $\{1,2,4\}$, player 3 strictly prefers waiting since $200-1-1>0$.

With 4 certain, 1's strict pure best response copies 2; 2's copies 3; and 3's takes the opposite action to 1. Each of these statements when the designated other player's action is pure holds against either action of the third player. Any pure marginal forces the others pure around this contradictory cycle, so all three must mix strictly. Write $x,y,z$ for their respective quit odds. Multiplying expected joining gains by the positive common denominator and setting them equal to zero gives

$$ y=\frac{600+202z}{4+z}\ge150,\qquad z=\frac{12+2x}{396+199x}<\frac1{30},\qquad x=\frac{6+4y}{398+198y}<\frac1{40}.$$

For each fraction the bounds follow by comparing the constant and linear coefficients. Player 2 is the sole quitting rival of 4 with probability greater than $0.9$: it is at least $(150/151)(40/41)(30/31)$. On that event 4 gains $1/2$ by waiting. On every other nonempty rival outcome its loss from waiting is at most one by the join formula and $A_{4j}\ge-2$. With no rival quit, it can quit the next date and guarantee at least $-4/3$ against arbitrary opponents. This is the exact physical upper minmax: immediate quitting independently guarantees $-4/3$ because the worst rival set is $\{1,3\}$, and those two rivals both quitting certainly cap its best response at $-4/3$. The loss on the empty-rivals event relative to its solo zero is consequently at most $4/3$. The expected gain from omitting its first-date quit is strictly positive even with an optimal punishment.

Any honest live history in an exact terminal Nash profile with strictly positive reach probability inherits best-response inequalities by a deviation confined to that history. A deterministic upper bound on honest absorption time would force some player to quit certainly at the last reachable date, by independence. Thus this table also excludes exact terminal Nash certificates with bounded honest time to absorption.

For contrast the chamber's original numerical representative does admit a certain exit. Fix 4 at quit. The same strict-response cycle forces the induced three-player game's Nash equilibrium to be fully mixed, with

$$ y=\frac{3+2z}{3+z}\in[1,2],\qquad z=\frac{18+2x}{2+3x},\qquad x=\frac{6+4y}{4+y}.$$

Existence of the induced equilibrium follows by finite Nash existence. Player 4 prefers to join all nonempty rival coalitions except the singleton 2, on which the deficit is $1/2$. After a first-date all-wait outcome prescribe 1 to quit for sure and the others to wait; this caps 4 at $-2$. Relative to the empty-rivals probability, this gain from attending is 2 and the singleton-2 deficit is $y/2\le1$. The other contributions are nonnegative. This gives an actual equilibrium absorbing by the second date even under any unilateral deviation, hence uniformly in large horizons for any bounded live payoff. [Related commitment method](luce-partner-matching-and-four-reciprocal-signs.md)

## Complementarity degree of the exclusion table

Use $L_A(z)=Az^+-z^-$ with positive and negative parts nonnegative. A zero gives $x=z^+\ge0$, $Ax\ge0$ and $x_i(Ax)_i=0$. For any nonzero such $x$, row 3 implies $x_1>0$ (otherwise $x_2=x_4=0$, then row 2 forces $x_3=0$). Rows 4 and 2 give $x_2,x_4>0$. Equating rows 1,2,4 to zero yields

$$x_2=2x_1+2x_3,\qquad 2x_4=x_1+200x_3,\qquad 9797x_3=154x_1.$$

Now $x_3>0$, so row 3 must also bind, which would require $(395/2)x_1=102x_3$. This is impossible. Thus $A$ is $R_0$ and $L_A$ is proper by positive homogeneity and compactness of the unit sphere.

At target $(1,1,1,1)$, the inequalities $Ax\ge\mathbf1$ force $x_1,x_2,x_4>0$ as above. Equating their rows to one yields $x_2=1+2x_1+2x_3$, $2x_4=1+x_1+200x_3$, and $9797x_3=53+154x_1$. This forces $x_3>0$. The last equation is $(395/2)x_1-102x_3=5/2$. It gives a unique strictly positive solution since $395/2-102(154/9797)>0$. The principal pivot in rows/columns $2,4$ has determinant $-2$ and the remaining Schur complement in rows/columns $1,3$ is $\left(\begin{smallmatrix}-154&9797\\395/2&-102\end{smallmatrix}\right)$, of negative determinant. Thus $\det A>0$. The target has one regular strictly positive preimage of sign $+1$, giving degree $+1$.

## No stationary sequence of vanishing regret

Consider first a stationary profile with no certain quit and at least two players quitting with positive probability. Against player $i$ let $P_0$ be the one-date probability that no rival quits. Its always-wait payoff $W_i$ is the conditional terminal mean upon a rival quit. Write $Q_i$ for its quit-now payoff. Directly subtracting $Q_i$ from $W_i$ yields, up to the common positive factor $1/(1-P_0)$,

$$\sum_{j\ne i} A_{ij}p_j h_{ij},\qquad h_{ij}=E\left[\frac{1+P_0\ell}{\ell(\ell+1)}\right],\qquad \ell=1+\#\{\text{other quitting rivals except }j\}.$$

In a fixed row, $h_{ij}$ is nondecreasing with $p_j$ when comparing indices $j$: excluding the higher Bernoulli parameter leaves a stochastically smaller count and the displayed integrand decreases with $\ell$. The ratio of any two $h_{ij}$ lies between $1/6$ and $6$ by $1\le\ell\le3$. A player's stationary payoff is a convex combination of $Q_i$ and $W_i$, with both weights strictly positive when $0<p_i<1$. This follows by conditioning on whether it quits on the first terminating stage. Hence the displayed row is nonnegative, with equality at every positive $p_i$, if every player is approximately optimal in the exact limit.

The sign pattern again forces $p_1,p_2,p_4>0$. If $p_3=0$, row 1 equality forces $p_2<p_4$ by monotonicity since $102>100$. Row 2 forces $p_1>p_4$; row 4 forces $p_2>p_1$, a contradiction. All four must therefore bind. Row 4 gives $p_2>\max(p_1,p_3)$ by monotonicity and then $p_2\le2(p_1+p_3)$. Row 2 gives $p_3\le(12/200)p_4$ and row 3 gives $p_1\le(6/200)(p_2+p_4)$. Consequently $p_2\le0.06p_2+0.18p_4$, so $p_2<0.192p_4$. But row 1 and monotonicity imply $102p_2 h_{12}\ge100p_4h_{14}$, requiring $p_2\ge(100/102)p_4$.

To see that the stationary terminal regret is bounded away from zero, suppose a sequence had regret tending to zero and take a convergent subsequence of its quit probabilities. If the limit has a certain quitter, its honest first-stage terminal payoff and the finite deviations in the certain-quitter proof pass to the limit. For the other players, changing first action against an almost-certain anchor and then quitting on survival has the constrained game's limiting return. If the limit has exactly one positive quitting probability, the singleton column harms some rival, who gains strictly by quitting immediately. If it has at least two positive coordinates and none equal one, honest, quit-now and always-wait payoffs are continuous there and the row contradiction just established applies.

If all probabilities tend to zero, the identically all-wait profile has regret one since waiting forever pays $-1$. Otherwise normalize the rates to a probability vector and take a limit $y$. The ratio of simultaneous-quitting mass to the probability of a nonempty quit tends to zero. The honest limiting terminal receipts are therefore $Ay$, while quitting immediately yields zero in the limit, giving $Ay\ge0$. When $0<y_i<1$, waiting forever against the rivals yields $(Ay)_i/(1-y_i)$ in the limit. Hence $(Ay)_i=0$ for each such $i$; if $y_i=1$, its own coordinate is already zero. This contradicts the $R_0$ calculation. Uniform regret for stationary profiles implies the terminal comparisons by taking the horizon limit of each fixed profile and deviation. Thus no sequence of stationary profiles solves the ordinary uniform question for this table.

These exclusions are robust on a neighborhood of both the stated receipts and the equal Luce weights, with the live payoffs kept near $-1$. Indeed a sequence of tables and weights tending to these numbers would have a subsequential first-date product limit for a proposed anchor. The constrained first-stage comparisons and all finite deviations in the anchor proof pass continuously. For stationary limits away from the all-zero product the same comparison arguments pass to the limiting equal-weight table. At zero the asymptotic single-quit law is still $y$ regardless of the weights, and the singleton tables converge to $A$. The homogeneous lower bound likewise preserves the complementarity degree under small matrix changes. No conclusion follows against unrestricted behavioral calendars from these statements alone. All calculations are on paper; no computation or Lean build was run.

An independent reader reconstructed all anchor exclusions, the complementarity degree, stationary inequalities and vanishing-hazard compactification. The broader collision requirement for this numerical table is proved in [the sign-graph note](luce-path-required-collision.md).
