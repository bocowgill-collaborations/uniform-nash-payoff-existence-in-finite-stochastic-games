# Re-rooting exact finite equilibria can leave regret of at least one third

Paper analysis, 1 December 2026. Consider the two-player quitting game below. Any quit makes the indicated reward permanent starting that date. Both players observe all actions.

| Row / column | Continue | Quit |
|---|---|---|
| Continue | $(-1,1)$, continue | $(1,0)$, absorb |
| Quit | $(0,-1)$, absorb | $(0,0)$, absorb |

The physical upper minmax is $(0,0)$ live. Either player can quit immediately for zero. A column opponent who always continues limits row to zero. A row opponent who immediately quits limits column to zero.

## Re-rooting, including a terminal floor bonus

Take any finite horizon $H$, positive common stage weights $w_t$, and an optional terminal bonus $\beta m(s_{H+1})$ with $\beta\ge0$. The terminal floor is zero on survival and equals the physical prize after absorption. Put $W_t=\beta+\sum_{j=t}^H w_j$. Backward induction gives zero live continuation payoffs and unique independent live quit probabilities equal to $w_t/(W_t+w_t)$ for each player. Indeed, the live continuation after both continue is zero, leaving their current $(-w_t,w_t)$. The solo entries are $(W_t,0)$ and $(0,-W_t)$, and the joint entry is zero. Neither player can be pure in an equilibrium of this cell. Row's indifference forces column's quit probability $w_t/(W_t+w_t)$, and column's indifference forces that same probability for row. Both can obtain zero by quitting. This includes every remaining-horizon slice of an exact finite Cesàro subgame-perfect equilibrium and every slice from any choice of the positive common weights or of the terminal floor bonus. [Baseline finite-horizon theorem and uniform payoff](two-player-horizon-gap.md).

Consider an infinite program that re-roots at a live history of any of these equilibria, repeats slices, changes the common date or weights, or otherwise chooses at each live date *any common quit probability* and implements the two actions independently. Allow even an exogenous public random tape to determine the schedule, with one tape fixed along the unique continuing physical history. This enlargement permits random phase selection without requiring an external device in the target. The bound below also covers two independent, identically distributed private planned quitting times directly.

**Sharp lower bound.** Every such program has
$$
\liminf_{N\to\infty}\sup_{\tau_1}
 \{\gamma_1^N(\tau_1,\sigma_2)-\gamma_1^N(\sigma)\}\ \ge\ \frac13.
$$

Conditional on a full public tape, pre-sample the planned first quit of each player along perpetual joint continuation. The times are independent and identically distributed conditional on that tape, including the possible time $\infty$. Let $Z$ be their conditional never-quit probability, $z=E Z$, $b=E Z^2$ the probability of perpetual honest continuation, and $c$ the probability of a simultaneous finite quit. By exchangeability, each solo-quit event has probability $(1-b-c)/2$. All sample paths have a limiting mean. Row's honest mean is therefore $u=(1-3b-c)/2$. If row waits until a fixed date $L$ and quits on that date, its terminal payoff equals the probability of a column quit strictly before $L$. This probability increases to $1-z$ as $L$ tends to infinity. Honest and fixed-deviation Cesàro expectations converge by bounded convergence. Take the horizon liminf for each fixed $L$, and then the supremum over $L$, obtaining the lower bound
$$
1-z-u=\frac{1-2z+3b+c}{2}
 \ \ge\ \frac13+\frac32(z-1/3)^2 .
$$
The inequality is part of an exact formula. For every horizon, the row payoff of any deviator is bounded pathwise by the indicator that the rival's planned time is finite. When that time is infinite, the only possible rewards to row are minus one before its own quit and zero thereafter. Thus the optimal deviating payoff converges to $1-z$, and the maximal regret converges to $(1-2z+3b+c)/2$. The deviation observes no future public tape. The hypothetical planned times along perpetual continuation couple the honest and deviating laws.

**Sharpness for the enlarged equal-hazard class.** Independently for each player put mass $2/(3K)$ on each date $1,\ldots,K$, and $1/3$ on never. Then $b=1/9$, $c=4/(9K)$, and honest row payoff tends to $1/3-2/(9K)$. For every $N$, row's deviating average is at most $2/3$ because it is nonpositive on the event that column never quits and bounded by one otherwise. Waiting until $K+1$ and then quitting attains $2/3$ in the limit. Row's limiting optimal regret is exactly $1/3+2/(9K)$. Column can quit immediately for zero. Its terminal best reply is zero: a finite planned quit earns zero or minus one, and perpetual continuation has mean $-1/3$. The same bound up to $2K/N$ holds on finite horizons. Indeed, against the fixed calendar a pure deviating plan selects a first quit date $t$. If $t\le K$, its average differs from its nonpositive terminal payoff by at most $2K/N$. If $t>K$, the event of a finite row quit (probability $2/3$) yields minus one apart from at most $K$ dates, while every stage payoff on the other event is at most one. Randomized plans obey the same bound. Hence the maximal limiting regret across the two players approaches $1/3$ as $K$ grows. The lower bound for actual common re-rooting requires no sharpness assumption about the collection of available phases.

Sharpness also holds among common re-rootings at actual finite Cesàro horizons. For even $K$, use remaining horizon $k_n=3K/2-n$ at date $1\le n\le K$. Its quit probability $1/(k_n+1)$ gives unconditional private planned-time mass $2/(3K)$ at each of these dates. At date $K+j$, use an integer horizon at least $K^2 2^j$. Relative to the previous example, the additional chance of a finite quit in the tail is at most $1/K^2$ per player. Coupling the planned times changes any bounded honest or unilateral-deviation payoff by $O(K^{-2})$, uniformly over horizons and such deviations. The limiting maximal regret therefore still tends to $1/3$.

## What different player clocks change

From the live state use the row action of an actual Cesàro equilibrium with $K$ stages remaining, hence row quit chance $\delta=1/(K+1)$. Use the column action with one stage remaining, hence column quit chance $1/2$. Repeat these two marginals independently at every live date. The three exit probabilities (row alone, column alone, both) are respectively $\delta/(1+\delta)$, $(1-\delta)/(1+\delta)$ and $\delta/(1+\delta)$. Honest terminal payoffs are $((1-\delta)/(1+\delta),-\delta/(1+\delta))$. Row's payoff under any deviation is at most one. Under every column deviation, the first row quit would occur in mean time $1/\delta$, so actual absorption has at most that mean duration. Column's terminal payoff under a deviation is at most zero, and its $N$-stage average is at most $2/(\delta N)$ more. Honest payoff errors are bounded by the same quantity. Choose $\delta$ first, then one sufficiently large horizon threshold. This produces the physical uniform payoff $(1,0)$ for the live start, and absorbed starts have constant payoffs.

Common shifts sample the two equilibrium marginals at the same remaining horizon. A positive mass of observations after absorption can instead produce a terminal label, but starting from the physical live state still requires an incentive-compatible way to select that label. The distinct clocks give one in this example. Other games can make a player's designated marginal strictly profitable to change after the rivals are moved to different phases. A general phase selection that controls these cross-phase deviations remains missing. The prior [stopped harmonic occupation criterion](stopped-harmonic-occupation.md) also needs hypotheses on concentration and pre-exit residence.

An independent paper reviewer reconstructed the limit formula, the lower bound, and sharpness by finite-horizon resets. The quitting-date stage payoff and independence of the public tape from private randomization are explicit assumptions above. No computation or Lean build was run.
