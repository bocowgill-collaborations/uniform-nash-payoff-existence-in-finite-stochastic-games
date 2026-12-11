# When a unilateral deviation can prevent absorption

December 10, 2026. Consider a stationary independent product at one live state of an absorbing stochastic game. There is a rectangle of continuing actions. A tuple with exactly one outside action has absorption probability at least $\beta>0$. The behavior of tuples with two or more outside actions is unrestricted.

## An auxiliary equilibrium where the deviation matters

Two players each choose $C$ or $O$. At $CC$ and $OO$ the stage reward is zero and play returns to the live state. At $OC$ play absorbs with permanent prize $(0,-1)$; at $CO$ it absorbs with permanent prize $(-1,0)$. The continuing rectangle under investigation is $\{CC\}$. Other safe labels may be duplicated to give each player two safe actions within this rectangle.

For the auxiliary discounted game, let each nonabsorbing date pay the constant $-1$ to both players. Each solo exercise pays the original permanent prize immediately. The live-payoff vector is a bad offset for the matrix with diagonal zero and two off-diagonal entries $-1$: for any nonnegative activity vector $z$, both components of $(-1,-1)+Az$ are negative.

For every discount weight $0<\delta<1$, if a rival uses $O$ with probability $p<1$, always choosing $O$ yields a value strictly greater than $-1$. All payments are at least $-1$, and the first-date own solo has positive probability and payoff zero. Let $V>-1$ be the optimal value. Choosing $C$ pays either $-1$ immediately or $-\delta+(1-\delta)V<V$. Thus $O$ is the unique best move. Against a rival choosing $O$ surely, both actions yield $-1$, regardless of future actions. Consequently the stationary discounted Nash profiles are precisely those with at least one outside probability equal to one.

Take $p_1=1/2,p_2=1$. Both players have substantial outside probabilities. Honest physical absorption occurs in mean two dates and gives player 1 payoff $-1$. If player 1 always chooses $O$, absorption never occurs and its true average is zero at every horizon. This discrepancy persists along every sequence of discounts. No choice of stationary auxiliary equilibrium in this example makes absorption inevitable against each unilateral deviation. The actual physical $OO$ profile is an exact equilibrium: a player who unilaterally ends play receives $-1$.

## A sufficient bound and its exact scope

Let $p_j$ be player $j$'s outside probability. For a deviating player $i$, set

$$P_{0,i}=\prod_{j\ne i}(1-p_j),\qquad P_{1,i}=\sum_{j\ne i}p_j\prod_{k\ne i,j}(1-p_k).$$

Upon a continuing action by $i$, exactly one rival outside gives the hypothesized absorption bound. Upon an outside action by $i$, no rival outside does so. Thus the hazard after every live history under any unilateral behavioral deviation is at least $\beta\min(P_{0,i},P_{1,i})$. A positive bound gives a geometric tail and mean time at most its reciprocal. The bound is attained for the worse of the two pure action types when only singleton exercises absorb, each with probability $\beta$. If every rival outside probability is at most $1-\kappa$ and some rival's probability is at least $h$, the bound is at least $\beta\kappa^{n-2}\min(\kappa,h)$ for $n\ge2$. In particular comparable vanishing hazards suffice with a constant independent of the largest hazard; two comparable arbitrary hazards alone do not.

## An exact test at a fixed product

More generally, fix any stationary product of rivals, with arbitrary hazards at the different tuples. For each action $a$ of $i$ let $h(a)$ be the absorption probability. When $h(a)>0$ let $R(a)$ be the conditional expected permanent receipt, and when $h(a)=0$ let $\ell(a)$ be the expected physical stage flow. The limit as $N\to\infty$ of the maximal expected average against these rivals equals

$$B=\max\big(\{R(a):h(a)>0\}\cup\{\ell(a):h(a)=0\}\big).$$

Each alternative is approached by a pure constant action. For the converse, at each stage $t$ reached alive with a positive-hazard choice, the expected permanent reward on the remaining $N-t$ stages, multiplied by the absorption indicator, is at most $(N-t)Bh(a)$ conditional on the history and action. At zero-hazard live dates the conditional current reward is at most $B$. The only other dates to count are live dates with a positive-hazard action, including the absorption date. Their expected number is at most $1/\min_{h(a)>0}h(a)$ since the expected sum of the conditional hazards over live dates is at most one. Bounded stage rewards therefore give a uniform $O(1/N)$ upper error over all behavioral deviations. If there are no positive-hazard actions, the average never exceeds the best stage flow. This establishes the formula also for physical conventions with a separate bounded reward on the date of absorption.

Thus a limiting stationary profile with some zero-hazard replies may still be sufficient. Its honest payoff must cover the physical live flow of every such reply, in addition to each positive-hazard action's expected permanent receipt. The example isolates the failed comparison of live flow zero with proposed value $-1$. These are paper arguments; no computations or Lean builds were used.
