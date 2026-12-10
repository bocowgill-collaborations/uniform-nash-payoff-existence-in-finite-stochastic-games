# Exact private-horizon equilibria in the two-player quitting example

Use the one-live-state game with both continuing giving $(-1,1)$ that date, a sole row quit giving $(0,-1)$ forever, a sole column quit giving $(1,0)$ forever, and joint quitting giving $(0,0)$ forever. The quitting-date prize starts that date. Row and column independently draw types $a$ or $b$ with equal probabilities, where $a\to\infty$ and $b/a\to\infty$. Each knows only its own type. Evaluate each type by either its ordinary horizon, or the positive smoothing specified below. Project an exact Bayes–Nash equilibrium to an ordinary behavioral profile by privately sampling each type independently. For that projected profile let $r_i^h$ be the physical regret of player $i$ at the *separately announced common ordinary horizon* $h$ and set

$$J=\tfrac12(r_1^a+r_2^a+r_1^b+r_2^b).$$

**Theorem.** For every sequence of exact private-horizon equilibria, $\liminf J\ge1/20000$ for ordinary deadline types. For the smoothed types below, $\liminf r_2^a\ge1/8$ and $\liminf J\ge1/16$. Both bounds hold for the infimum over all exact selections. The original game has the uniform equilibrium payoff $(1,0)$. These results concern the proposed exact Bayesian selection procedure. [Physical game and uniform solution](two-player-horizon-gap.md)

## Planned dates and local comparisons

Let $R,C\in\{1,2,\ldots,\infty\}$ be the private planned quitting dates of row and column along perpetual public survival. They are independent even after averaging over types. Their conditional hazards $p_t,q_t$ given personal survival are the marginals of the projected profile at the unique live public history. Conditional on both players being live, the two independent date distributions are separately restricted to dates at least $t$. Thus a unilateral deviator can change its own date law freely while keeping the rival's conditional law. At zero-probability histories for a particular type, define its optimal continuation by testing all physical dates against the same rival law. No public draw or message reveals the types.

For an evaluation with weights $w_t$, tail $W_t=\sum_{u\ge t}w_u>0$, and current share $\lambda_t=w_t/W_t$, postponing a row stop at $t$ by one stage changes its root payoff by $W_t\Pr(C=t)-w_t\Pr(C>t)$. For column the increment is the negative of the analogous formula using $R$. Both players can quit immediately for zero at every live history. At a date at which all remaining types have positive weights, neither aggregate hazard can equal one. A sure row quit forces an immediate column quit, to which the row strictly prefers continuing. A sure column quit forces the row to continue, to which column strictly prefers waiting for at least one date. In particular live histories through $a$ are reached in both versions.

At those dates

$$q_t\le\frac{\max_h\lambda_t^h}{1+\max_h\lambda_t^h}.$$

If it were bigger, every surviving row type strictly prefers postponing an immediate quit by just one date. This makes $p_t=0$, so every surviving column type strictly prefers one date of waiting to an immediate quit, contradicting $q_t>0$. The maximum can be taken over just the surviving row types.

Finite Bayesian equilibria exist for hard cutoffs by finite normal form. For the positive evaluations, truncating at a common $m$ approximates all type payoffs uniformly as $m\to\infty$ for each fixed $a,b$. The pure date space with $\infty$ adjoined is compact and its finite-time payoff kernel is continuous. The infinite evaluated kernel is its uniform limit. Compactness of the finitely many type-dependent mixed date laws and continuity of the resulting payoffs let a sequence of finite equilibria converge to an exact Bayesian equilibrium. The corresponding independent behavioral rules follow by conditioning on personal survival.

## Ordinary private deadlines

Write $Z=\Pr(R\le C\le a)$. At the common long horizon row can replace its dates $R\le a$ by $a+1$. On the event in $Z$ this changes a zero own terminal payoff to one, except for at most $a$ dates' weighting. Outside that event a loss from this deviation can occur only through the first $a$ stages, because a planned early row quit still occurs no later than $a+1$ whenever column has not quit by $a$. Bounded payoffs give

$$Z\le r_1^b+2a/b.$$

Suppose along a subsequence that $J$ tends to a number smaller than $1/20000$. Every individual tested regret then has limsup below $10^{-4}$. Pass to further subsequences for all bounded scalar quantities in the argument. Let $m$ be the limiting probability that $C\le\lfloor3a/4\rfloor$. The hazard bound gives $\Pr(C=t)\le4/a$ for each such early date.

If $m\ge1/10$, let $u,v$ be the first dates by which the cumulative column mass reaches $1/40,3/40$. For large indices both are at most $3a/4$. The atom bound gives $(v-u)/a\ge1/80-o(1)$. At least $1/40-o(1)$ of column's mass lies after $v$ and by $3a/4$. By independence, $\Pr(R\le v)\le (40+o(1))Z$, whose limsup is at most $0.004$. A physical column deviation postpones every original date $C\le u$ to $v$, leaving the other dates alone. If $R>v$ it gains at least $(v-u)/a$ on that event. Conditional on any such planned column date, all remaining possibilities cost at most two times $\Pr(R\le v)$. The limiting lower bound on its common-$a$ gain is

$$\tfrac1{40}\big[(1-0.004)/80-2(0.004)\big]>10^{-4},$$

contrary to the assumed regret bound.

If $m<1/10$, every short row type optimally plans to quit by $\lfloor a/2\rfloor$ for large indices. Indeed any later date has expected negative live-flow loss of at least $(1/2-o(1))(1-m-o(1))$. Its possible positive absorbing receipts have expected total at most $m+o(1)+(1/4+o(1))(1-m+o(1))$, by splitting on a column stop by $3a/4$. The net upper bound approaches $-1/4+5m/4<0$, whereas quitting now gives zero. Thus half the aggregate row dates are early and the probability of an early sole row quit is at least $(1-m-o(1))/2$ by independence. At horizon $b$ let $B,C',L$ be the expected evaluation weights on sole row absorption, sole column absorption and the live flow respectively. Then $B\ge0.45-o(1)$ and $B+C'+L\le1$. Column can guarantee zero, so $L\ge B-r_2^b$. Row's payoff is $C'-L\le1-3B+2r_2^b$, at most $-0.35+0.0002+o(1)$, contrary to its own zero guarantee and small $r_1^b$. This proves the ordinary-horizon assertion. It places no constraints on what a short type does after its objective has expired.

## Everywhere-positive smoothing

At nominal deadline $n$ use unnormalized weights one through date $n$, followed by weights $(L_n/(L_n+1))^k$ at dates $n+k$ for $k\ge1$, where $L_n=\lceil\sqrt n\rceil$. The normalized current share is $\lambda_t^n=1/(n+L_n-t+1)$ at $t\le n$ and $1/(L_n+1)$ thereafter. At every date, the residual evaluation for the short type is stochastically earlier than for the long type. Indeed its current share at every future date is weakly larger, which orders every residual survival probability of the evaluation-date distribution. Along any fixed physical play, row's sequence of payoffs is nondecreasing and column's is nonincreasing. Against a fixed conditional rival law, therefore, the optimal *normalized* continuation value is weakly smaller for a shorter row type and weakly larger for a shorter column type.

At every date the shortest-horizon surviving row type has value zero. If it had positive value, both supported row types (or the sole remaining one) would strictly continue. All supported column types would strictly continue since they could gain one positive-weight date of live flow, then quit. The posterior date choices need not be stationary, but no type disappears from support on that date. The short survivor's normalized value obeys $V_t=-\lambda_t+(1-\lambda_t)V_{t+1}$. Positivity propagates to the next date. Iteration implies both players continue forever, giving row minus one, a contradiction. A hypothetical more impatient row type that is already out of support also has zero optimal value by the ordering against the same rival.

Call a date exceptional if its shortest surviving row type disappears altogether on that date. Since a sure aggregate row quit was excluded, there is at most one exceptional date with two types. At every other date this boundary type sometimes continues and has value zero both now and at the next live date. Its waiting comparison is therefore an equality,

$$q_t=\frac{\lambda_t^{\rm boundary}}{1+\lambda_t^{\rm boundary}}>0.$$

Whenever $q_t>0$, some supported column type optimally quits with positive probability. Its value is zero, hence the most patient column type's optimal value is zero as well, whether or not still supported. At a possible exceptional date with $q_t=0$, the latter value is at most $\lambda_t^b$: quitting gives zero, current live flow is at most one, an immediate row quit pays minus one, and continuation next date is zero. Thus the most patient column value is bounded by $\lambda_t^b$ at every date.

Put $K=\lfloor a/2\rfloor$. Through date $K$, the general bound on $q_t$ telescopes to

$$\Pr(C\le K)\le K/(a+L_a+1)<1/2.$$

The long column type therefore has positive probability of continuing at each date through $K$. Its waiting comparison at $t$ gives $0\le-p_t+(1-p_t)[\lambda_t^b+(1-\lambda_t^b)V_{t+1}]$, so $p_t\le\lambda_t^b+\lambda_{t+1}^b$. Hence $\Pr(R\le K)=O(a/b)$. The short row type likewise survives beyond $K$ for large indices. The equality for the shortest surviving row type then yields $q_t=1/(a+L_a-t+2)$ and

$$\Pr(C=t)=1/(a+L_a+1)\qquad(1\le t\le K).$$

At the independently tested **ordinary** common horizon $a$, column may postpone all its dates through $K$ to $K+1$. On $R>K$, the expected gain conditional on that independent event is

$$\sum_{t=1}^K\frac{K+1-t}{a(a+L_a+1)}
 =\frac{K(K+1)}{2a(a+L_a+1)}\longrightarrow\frac18.$$

All other cases cost at most $2\Pr(R\le K)=o(1)$. This proves the stronger smoothed bound without assuming that physically tested deviations know the projected player's private draw. Sampling a transformed planned date is an ordinary admissible unilateral strategy. The proof expressly uses positive weights for both types throughout; the separate hard-cutoff proof handles expired types instead.

The hard-cutoff quantile argument and the support argument for positive tails were independently developed and reconstructed on paper. A second reader checked the numerical constants, the treatment of hypothetical values for absent types, the unique possible exceptional date, and the deviation when row quits exactly at $K+1$. No solver or Lean process was used. The plateau–geometric smoothing of a single fixed decision problem has a different behavior; the strategic opponent in this example changes with the prior. [Smoothed deadlines in a fixed decision process](private-deadline-smoothed-mdp.md)
