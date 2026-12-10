# The cost of removing a public role lottery

## A payoff frontier for unrestricted private stopping times

Two players decide simultaneously whether to quit. Only a first solo quit pays the other player 1. The quitter gets zero. A tie and perpetual continuation pay zero to both. Each player's randomization is private and independent, conditional on public history. Let the absorbing reward start at the quitting stage. A one-stage lag just shifts the cumulative probabilities below back one date.

For any target $(y,x)\in[0,1]^2$, the infimum over one ordinary profile and a threshold of the worst of the two FC errors over all subsequent horizons is
$$
                              xy/2.                         \tag{1}
$$
In particular the entire ordinary uniform payoff set from the live state is the union of the two unit axis segments. An initial public lottery over the two pure single-quitter equilibria and perpetual continuation implements every point in the triangle $x+y\le1$. Thus even a payoff actually attained by a public equilibrium can be a fixed distance, in the precise FC criterion, from every ordinary profile. The game itself has uniform equilibria.

**Proof.** The sole surviving ordinary public history at each date is unanimous continuation. A behavioral profile is represented by two independent potential first quit dates, including infinity, by sampling the private hazards along that history. Conversely each independent date law is implementable by its conditional hazards. For either player, always continuing weakly dominates every deviation path by path when the rival's potential date is held fixed. It earns 1 from the rival's first finite date onward. Any other action can only remove some of those rewards. This comparison holds at every horizon.

Put $p_t=\Pr(T_1\le t)$, $q_t=\Pr(T_2\le t)$, and let $x_t,y_t$ be the probabilities of a first solo quit by 1 or 2 respectively through date $t$. At any finite horizon use equal weights on its stages and denote the averages by $P,Q,X,Y$. Then the two actual payoffs are $Y,X$, and the corresponding optimal deviation gains are $Q-Y,P-X$. Independence gives
$$
 x_t+y_t\le p_t+q_t-p_tq_t .
$$
The functions $p_t,q_t$ are both nondecreasing. Their covariance under the stage weights is nonnegative since twice the covariance is the mean of $(p_t-p_u)(q_t-q_u)$ at two independent dates. Hence
$$
 X+Y\le P+Q-PQ.                                             \tag{2}
$$
The same proof works for any common probability weights on dates.

Let $e$ bound the two payoff errors and the two gains. Write $d_1=P-X$, $d_2=Q-Y$. Both belong to $[0,e]$. Equation (2) gives $PQ\le d_1+d_2$. On the unit square, $xy-PQ=(x-P)y+P(y-Q)\le(x-P)_++(y-Q)_+$. From $x\le X+e$, $y\le Y+e$, this last expression is at most $2e-d_1-d_2$. Consequently $xy\le2e$ at **each** horizon.

Conversely, give player 1 a finite stopping date with probability $x$, equally divided between dates 1 and 3. Give player 2 date 2 with probability $y$; the remaining mass of each law is at infinity. The dates are private and independent. The terminal solo probabilities are $x-xy/2,y-xy/2$, since conditional on both dates being finite each player moves first with probability one half. The terminal gains from waiting are both $xy/2$. All payoff and best-response stage averages converge to these terminal values since every finite date is at most 3. The same fixed profile therefore works for any tolerance strictly above $xy/2$ at every sufficiently large horizon. This proves the infimum claim. An axis value can also be implemented by assigning the sole potential volunteer date 1. Every such live-state solution extends to all absorbing initial states with their prescribed absorbing payoffs. ∎

**Exact-payoff variant.** If the terminal honest payoff must equal $(y,x)$ with $x+y\le1$, the least possible maximal unilateral gain is the smaller root $r$ of
$$
                     r^2-(2-x-y)r+xy=0.                     \tag{3}
$$
For marginal finite probabilities $P,Q$ the waiting test and (2) give $(1-x-r')_+(1-y-r')_+\le1-x-y$ for any achievable regret bound $r'$. The smaller root belongs to $[0,\min(1-x,1-y)]$ and is the first $r'\ge0$ that satisfies this inequality. Give the two players finite probabilities $x+r,y+r$ in the same three-date construction. Their product is $2r$ by (3). The solo probabilities are exactly $x,y$ and both gains are $r$. This also works when a marginal equals one or zero. This variant measures a different error from (1).

## A block in the Solan–Solan construction

In an ordinary quitting block lasting a deterministic number of dates, survival pays a fixed vector $W$. There are $k\ge2$ possible quitters. In a solo exit, the quitter receives $W_i$, every other potential quitter $i$ receives $W_i+d$, where $d>0$. Multiple-quitter payoffs can be any fixed bounded entries. Other players, if present, are required to continue in this block; the following regret test concerns the $k$ potential quitters. The public target is a solo exit with mass $a=(1-b)/k$ for each label and survival with mass $0<b<1$.

Over all sequences of independent behavioral blocks whose endpoint laws converge to this target, the sharp infimum of asymptotic maximal regret of these actors is
$$
                 d\bigl(a+b-b^{1-1/k}\bigr)>0.              \tag{4}
$$
Write $s_i$ for the probability of never attempting to quit during the block. Then $B=\prod_i s_i\to b$. Choose $i$ with $s_i\ge B^{1/k}$. Suppressing all her quit attempts yields rival absorption with probability $1-B/s_i\ge1-B^{1-1/k}$. The probability of a multiple first rival exit in this experiment is at most the old multiple-exit probability divided by $s_i$, by independence and by restricting to her having no planned attempt in the original block. Thus her deviation payoff is at least $W_i+d(1-B^{1-1/k})-o(1)$. Her honest payoff approaches $W_i+d(1-b-a)$. Strict positivity in (4) is the strict weighted arithmetic-geometric mean inequality applied to $1,b$.

For the upper bound use $kL$ cyclic single-actor slots, with unconditional solo mass $\delta=a/L$ at each slot. The hazard at slot $t$ is $\delta/[1-(t-1)\delta]\le\delta/b$. Honest solo and survival probabilities are exact. Each player's cumulative log survival converges by a Riemann sum to $(\log b)/k$. Against fixed rivals, a deviator can be represented by a planned date. The probability of a simultaneous rival quit at that date is at most $\delta/b$, uniformly over all mixed dates. Except on that event, never quitting pays at least as much as quitting, since it preserves all rival solo gains. Thus each best-reply value is within $o(1)$ of the never-quit test, which converges to the lower bound after subtracting the honest payoff. ∎

Solan and Solan §2.5.1 give two possible actors within a block, a common surviving continuation $(0,0,1,1)$, and singleton rewards $(0,4,-1,-1)$, $(4,0,-1,-1)$. Each candidate's solo mass is $1/4$ and survival has mass $1/2$. Formula (4) gives an unavoidable regret of $3-2\sqrt2$ for replacing this block while preserving its endpoint law and common tail, even if the replacement length tends to infinity. It allows unilateral suppression of all trials. It does not bound regret when the continuation changes, outsiders take part, or simultaneous outcomes have positive limiting mass. The separate §2.5.2 construction also shows why tiny individual hazards alone do not imply tiny public information effects. Its public switch from $(0,0,2,0)$ to $(0,0,0,2)$ occurs with probability $\varepsilon/(6+\varepsilon)$; immediate absorption in the other branches has total probability $6\varepsilon/(6+\varepsilon)$. [Solan and Solan, §§2.5.1–2.5.2](https://arxiv.org/pdf/1707.02598#page=11)

## Consequence for the research programme

Matching a public role lottery by independent private clocks fails even with arbitrarily many permitted dates and arbitrarily small collision probability. Equation (1) also rules out repairing every public equilibrium by retaining its vector and altering the strategy elsewhere. Existence allows a different vector. At a reduced closed component one must either select new attainable continuations or produce usable randomness in the physical game before promising the two roles. In an ordinary quitting game a single continue action per player leaves no random signal on a surviving path.
