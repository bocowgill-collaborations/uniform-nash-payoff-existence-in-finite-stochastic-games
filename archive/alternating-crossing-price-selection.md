# Pricing crossings in two-state safety and reachability games

## Question and answer

A receives one on perpetual survival. B and C each receive one on reaching their respective absorbing states. A third absorbing state awards A one. Exactly one player wins every play. Divide play into episodes spent at one live state, and price the first crossing to the other live state at the payoff of its next episode. Does backward selection of exact local Nash equilibria, initialized at the safety award, always yield a physical uniform equilibrium after choosing an entry date or repeating blocks?

The following game gives a negative answer. Every such local selection retains the same positive reach price after its first step. Every physical public-history composition of the selected rows has a unilateral gain of at least $1/24$ in the supremum over terminal-payoff deviations. The game also has a physical uniform equilibrium, including one obtained by recycling arbitrarily accurate approximate local rows. A separate sufficient condition for recycling blocks explains why the exact rows fail.

## Game

There are two live states. The following table is identical in both. On survival, move to the other live state. A live stage pays $e_A$. A chooses $X$ or $Y$. B and C each choose $W$ or $Q$. Two waiters cause a certain crossing, independently of A. If at least one reacher quits, the outcome probabilities are as follows. In the single-quitter columns $i$ is the quitter and $j$ the other reacher.

| A's action | Quitters | A wins | $i$ wins | $j$ wins | Cross |
|---|---|---:|---:|---:|---:|
| $X$ | only $i$ | 0 | $3/8$ | $1/8$ | $1/2$ |
| $X$ | both | 0 | $1/4$ | $1/4$ | $1/2$ |
| $Y$ | only $i$ | $3/8$ | $1/8$ | $1/2$ | 0 |
| $Y$ | both | $3/8$ | $5/16$ | $5/16$ | 0 |

Either an absorbing outcome or a crossing occurs after one move, so every priced local episode is exactly a finite simultaneous-move game. A fixed play's average reward tends to its eventual winner indicator, including $e_A$ on infinite survival. Dominated convergence applies to every fixed profile and every fixed deviation.

## All exact backward selections

Let $w$ be the payoff on crossing. At $w=e_A$, at least one reacher must quit with positive probability at an equilibrium, since a sole quit guarantees the quitter at least $1/8$ against either action of A. Conditional on at least one quit, A strictly prefers $X$ ($1/2$ versus $3/8$). A therefore plays $X$. Each reacher strictly prefers $Q$ against either rival action, gaining $3/8$ against $W$ and $1/8$ against $Q$. The unique equilibrium row is $P=(X,Q,Q)$ with payoff

$$w_*=(1/2,1/4,1/4).$$

At $w_*$, positive probability of any quit instead forces A to use $Y$, which pays $3/8$ against any nonempty quitting set while $X$ pays $1/4$. With $Y$, waiting strictly dominates quitting for both reachers. The two respective comparisons are $1/4>1/8$ against $W$ and $1/2>5/16$ against $Q$. Hence both wait. If A plays $X$ with probability $r$, a unilateral quitter earns $r/2+(1-r)/8$. It follows that precisely $0\le r\le1/3$ work. Call these rows $I_r$. Each crosses certainly and pays $w_*$.

Induction gives $P$ at remaining depth one and an $I_r$ at every larger remaining depth. The price at every positive depth is $w_*$. This calculation permits arbitrary exact choices of $r$ at separate public histories or states when the crossover is assigned the common continuation **vector**. An alternative scheme that assigns different continuation vectors to actions or public signals is outside this calculation.

## Lower bound for physical implementations using these rows

Suppose that every reached public history before termination prescribes one of $P$ and the $I_r$. Allow any public-history-dependent choice, including period changes, arbitrary entry shifts, and dependence on the realized past actions of A. Set $H$ equal to the honest probability of perpetual survival. Honest play never reaches the true A terminal, so its physical safety payoff is $H$.

A guarantees a physical payoff of at least $3/8$ by choosing $Y$ at every date. The first quit, if finite, gives A $3/8$ in conditional expectation. Infinite waiting wins for A. Consequently A's best-response gain is at least $3/8-H$.

B can imitate honest play through stage $t-1$ and then quit if still live. Any tuple of simultaneous rival moves gives B at least $1/8$ probability of an immediate B terminal under this deviation. The deviator keeps all B wins that occurred before $t$. Thus its gain is at least

$$\tfrac18\Pr(\text{live at }t)-\Pr(\text{honest B win at or after }t).$$

The second term tends to zero and the first tends to $H/8$. Hence the supremum of the unilateral gains is at least

$$\max\{3/8-H,H/8\}\ \ge\ 1/24.$$

This is a lower bound against arbitrary off-path punishments because both deviations already guarantee the claimed receipts. A uniform profile with error strictly below $1/24$ would have terminal best-response gains bounded by the same error, by sending $N$ to infinity separately for each deviation. The lower bound precludes every such profile prescribing the selected rows on all honest histories.

## Stability for full backward blocks with summable local errors

The backwards obstruction persists for recycling complete approximate stacks whenever the sum of their local errors tends to zero. Consider any one stack with a common continuation price per step. Suppose $\|w-w_*\|_\infty\le1/32$. Write $r$ for the probability of $X$, $u$ for the probability of at least one quit, and $p_i$ for reacher $i$'s quit probability. Against any nonempty quit set, A's gain from $Y$ instead of $X$ is $3/8-w_A/2\ge7/64$. A's regret bound $\epsilon$ implies $ru\le64\epsilon/7$. Against $Y$, the gain from $W$ instead of $Q$ is at least $3/32$ for either rival action. Against $X$ it is at least $-1$. Thus the reacher's improvement from committing to wait gives

$$\tfrac{3}{32}p_i\le\epsilon+\tfrac{35}{32}rp_i\le11\epsilon.$$

In particular $u\le256\epsilon$. Since a pair of waits just realizes $w$, an honest priced move changes each coordinate of $w$ by at most $256\epsilon$.

For a sequence of stacks with total local regret tending to zero, the row at depth one converges to $P$ by compactness and uniqueness at $e_A$. Its price tends to $w_*$. All remaining prices are within $256\sum\epsilon$ of this first price, by induction, once the sum and initial discrepancy together are below $1/32$. At any other row the probability of encountering a quit is therefore bounded by $256\epsilon$. The total chance of a quit before the depth-one row is $o(1)$ by the union bound. Each complete block then has physical resolution probability at least $1/2-o(1)$ and true A-win probability $o(1)$, as the depth-one row converges to $P$. Repeating it freshly resolves almost surely and pays A $o(1)$. A still secures $3/8$. These estimates apply to arbitrary stack lengths. Selecting and recycling only a portion of a stack may amplify the rare idle-row quits, as seen below.

## The physical game and approximate selections

Consider the stationary physical profile in which A chooses $Y$, C waits, and B quits independently with a fixed probability $p\in(0,1]$. From either live state honest absorption occurs almost surely with winner probabilities $(3/8,1/8,1/2)$. Against these opponents, B can obtain at most $1/8$, as every actual quit is solitary and perpetual survival pays B zero. C's conditional prize on any true exit is at most $1/2$, and C receives zero on perpetual survival. For A, at every live stage the probability of genuine termination is at least $p/2$, regardless of A's behavioral deviation. On a terminal at $Y$ the conditional win probability is $3/8$, and at $X$ it is zero. Thus every physical behavioral deviation by A yields at most $3/8$. These prove exact terminal Nash from both states.

For finite averages, a reacher's average never exceeds its eventual win indicator, and honest convergence holds. Under every A deviation the probability of still being live after $t$ moves is at most $(1-p/2)^t$. Its expected time before termination is at most $2/p$. The excess of its $N$-stage payoff over its ultimate payoff is at most $(2/p+1)/N$, allowing either timing convention for the absorbing stage. Thus this single stationary profile has vanishing regret uniformly over deviations and all sufficiently large horizons.

At the artificial price $w_*$, this same row with A playing $Y$, C waiting and B quitting with probability $p$ has local Nash error $p/8$. Indeed A is best responding, C strictly prefers $W$ against either action of B, and B's gain from replacing its mix by $W$ is $p(1/4-1/8)$. Recycling an approximately priced row can therefore work through an arbitrarily rare quit, whose effect becomes order one over repeated attempts. The example separates exact backward selection from this further selection problem.

## A sufficient recycling test

Consider a block of an even number of episodes, initialized at one live state and returning to that state if it traverses every episode. Each episode can end at a genuine terminal, stay forever within its current state, or cross. An endless within-episode play already resolves the payoff in favor of A. A completed block without one of the two first outcomes is a restart. Price every restart at $e_A$. Assume a behavioral $\varepsilon$-Nash profile of this auxiliary block for its ultimate payoffs. Write $p_i$ for the honest probability of resolution in favor of $i$, $q$ for its restart probability, and $h=1-q>0$. Repeat the same block freshly after every restart. Its honest physical ultimate payoff is $V_i=p_i/h$.

For a unilateral behavioral response in one block write $q^\tau$ for its restart probability. Let $d$ be the maximum of zero, every reacher's possible increase $q^\tau-q$ (take suprema), and A's possible decrease $q-q^\tau$. Set $\eta=(\varepsilon+d)/h$ and suppose $\eta<1$. Then every reacher's terminal deviation gain is at most $\eta/(1-\eta)$, and A's is at most $\eta$.

For a reacher $i$, each block response yields $p_i^\tau\le p_i+\varepsilon$ because restarts pay it zero in the auxiliary block. Its restart chance is at most $q+d<1$. At each block entrance these same inequalities hold conditionally, even for an arbitrary deviation depending on past play. The expected eventual winner probability is at most $(p_i+\varepsilon)/(h-d)$ by the geometric series. Subtracting $V_i$ gives $(\varepsilon+V_i d)/(h-d)\le\eta/(1-\eta)$.

For A put $R=p_B+p_C$. Every A response gives actual resolution in favor of the rivals with probability $R^\tau\ge R-\varepsilon$, since all restarts in the auxiliary game pay A one. Also $1-q^\tau\le h+d$. If $R\le\varepsilon$ then honest play already pays A at least $1-\eta$. Otherwise every block eventually resolves with conditional probability at least $R-\varepsilon>0$. Given its resolution, the rivals' conditional probability of winning is at least $(R-\varepsilon)/(h+d)$. Summing over the first resolving block yields A's gain bound

$$\frac Rh-\frac{R-\varepsilon}{h+d}=\frac{\varepsilon+(R/h)d}{h+d}\le \eta.$$

The argument also covers the public event that an episode never ends, since it belongs to a resolving block and pays A one. To pass from ultimate to uniform regret for a fixed physical profile, the finite-average payoff of any reacher is bounded by its ultimate payoff. For A the finite-average payoff decreases pathwise to its winner indicator. Its maximum over behavioral deviations decreases to the supremum of the limit by compactness of the behavioral strategy space and continuity at finite horizons: if $N_k\to\infty$ and optimal deviations converge on finite histories to $\tau$, then for each fixed $M$ their $N_k$-stage payoffs have limsup bounded by the $M$-stage payoff of $\tau$. Send $M\to\infty$. The honest payoffs converge. Thus a sequence of blocks with $\eta\to0$ gives a uniform Nash payoff after selecting a converging subsequence of honest payoffs. To cover both starting states, the test must be satisfied for both, or solved continuations must be supplied for the other starting state.

For each complete exact backward stack in the displayed game, $q=1/2$ and A can suppress its sole surviving boundary crossing entirely by choosing $Y$ at $P$. Thus $d\ge1/2$ and the small-error premise fails even at arbitrarily large stack depths. The remaining obligation is to choose actual small leaks that yield feasible physical payoffs while controlling their regret on the reciprocal of the true resolution probability. Ordinary exact local existence supplies neither this relative bound nor a rule for selecting the leaks.

The calculations here are analytic. No finite strategy search, Lean verification, or full-game counterexample is claimed.
