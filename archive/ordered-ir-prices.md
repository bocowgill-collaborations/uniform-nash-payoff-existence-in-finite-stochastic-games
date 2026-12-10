# Ordered individually rational segments and continuation prices

Let $Q(s)$ be the convex hull of the expected limiting Cesàro payoffs of deterministic stationary joint-control policies from state $s$. Write $m(s)$ for the vector of physical uniform upper minmaxs against independent opponents and $K(s)=Q(s)\cap\{y:y\ge m(s)\}$. Suppose every $K(s)$ is a segment ordered coordinatewise, allowing singletons. Two finite games identify separate difficulties for a uniform Nash existence proof under this hypothesis.

## Both endpoints may be infeasible for equilibrium

At the initial state a guardian chooses Enter, Veto or Punish. A worker simultaneously chooses $L,C,D$. Enter leads to permanent base payoffs $(0,0),(0,1),(-1,2)$, respectively. Veto always leads to $(0,1/2)$, and Punish always leads to $(-1,0)$. Pay zero on the initial date. In each closed successor the guardian can, every date, add either zero or $\delta=1/4$ to the worker's stage payoff while keeping her own payoff fixed.

Each successor's individually rational set is the entire vertical segment from its base payoff to that payoff plus $(0,\delta)$. At the initial state the guardian can veto to achieve zero, the maximum possible receipt. The worker earns nonnegative stage payoffs and can be held to zero by Punish followed by zero bonuses. Thus $m=(0,0)$ at the initial state. To attain a nonnegative guardian payoff in $Q$, the joint controller may use only outcomes giving the guardian zero. Their worker-payoff extremes are zero and $1+\delta$, attainable at Enter with $L$ and $C$, respectively. Hence $K=\{(0,t):0\le t\le1+\delta\}$.

Consider any sequence of profiles with uniform errors tending to zero and horizons tending to infinity beyond their thresholds. At the initial state write $p=\Pr(\mathrm{Enter})$, $q=\Pr(\mathrm{Punish})$ and $b=\Pr(\mathrm{Enter},D)$. The guardian can veto, hence $q+b=o(1)$. Honest worker payoff is bounded above by
$$
 (1-p-q)/2+p+b+\delta+o(1).
$$
Switching the worker's first action to $D$ guarantees at least $(1-p-q)/2+2p-o(1)$, whatever bonuses follow. This deviation guarantees at least $1/2+3p/2-q/2-o(1)$, so every worker equilibrium payoff is at least $1/2$. Combining the two bounds gives $\limsup p\le\delta$, hence an upper bound of $1/2+3\delta/2$.

In fact the exact set of initial uniform Nash payoffs is
$$
             \{(0,t):1/2\le t\le 1/2+3\delta/2\}
                     =\{0\}\times[1/2,7/8].
$$
For any $r\in[0,\delta]$, let the guardian enter with probability $r$ and veto otherwise, and let the worker choose $C$. Award a bonus of mean $r$ each later date after $C$, zero after any other initial worker action. The guardian can randomize between $0$ and $\delta$ to make this mean. Her payoff is at its maximum zero. The worker's honest expected receipt per subsequent stage is $(1-r)/2+r+r=1/2+3r/2$. Choosing $D$ instead yields exactly $(1-r)/2+2r$, and choosing $L$ yields only $(1-r)/2$. These comparisons hold at every horizon by multiplying by the same fraction after the zero initial date. The closed states from fresh starts may use any prescribed bonuses since the guardian is indifferent and the worker has one action. This gives the entire interval and excludes both endpoints of the original segment. This example has a nondegenerate segment at every state. Arbitrarily many payoff-relevant workers can receive identical rewards and each can trigger the $D$ outcome at Enter by choosing $D$. If no worker chooses $D$, use the $C$ outcome when any worker chooses $C$, otherwise use the $L$ outcome. The floor calculation and the same unilateral worker deviation still apply.

## The unique discounted payoff can defeat honest state-price calibration

At a live state in the Big Match the row player chooses $T$ or $B$, the column player chooses $L$ or $R$, and their payoffs are $(x,1-x)$. On $T$ the play absorbs, with $x=1$ on $L$ and $x=0$ on $R$, including the date of absorption. On $B$ the state repeats and pays $x=0$ on $L$, $x=1$ on $R$. A passive player receives $z=0$ on each continuing date and $z=1$ from the absorbing move onward.

The four pure stationary joint policies yield all four corners of $(x,z)\in[0,1]^2$. The active players' security values are $1/2$. To see this, for current discount weight $\lambda$ and candidate scalar continuation $1/2$, row's payoff matrix has rows $(1,0)$ and $((1-\lambda)/2,(1+\lambda)/2)$. Its unique optimal strategies are a fair column and stop probability $p=\lambda/(1+\lambda)$, with value $1/2$. Discounted contraction and convergence to the uniform minmax give the claim. The passive player's minmax is zero by always continuing. Thus $K=\{(1/2,1/2,z):0\le z\le1\}$ at the live state. At each absorbing state its actual payoff is the only feasible vector. The unique stationary discounted equilibrium payoff at the live state has passive component
$$
 Z_\lambda=\frac{p}{1-(1-p)(1-\lambda)}=\frac12.
$$

Let $W$ be the corresponding limiting passive price, equal to $1/2$ when live and $1$ when absorbed. Under **any** honest behavioral profile starting live,
$$
 E W(S_{t+1})-W(S_1)=\tfrac12\Pr(\text{absorbed by date }t)
                     =\tfrac12 E z_t .
$$
Consequently $\sup_t|EW(S_{t+1})-W(S_1)|\le\kappa$ forces $E\bar z_N\le2\kappa$ at every horizon. Honest payoff arbitrarily close to $1/2$ and arbitrarily small honest state-price drift cannot hold together. This obstruction applies even if the prescriptions are chosen adaptively. In particular the switched stationary construction in the [scalar calendar argument](scalar-payoff-calendars.md) with $\sum_t\lambda(t)\le\eta$ stops with probability at most $\eta$ at any time.

### The same game implements every point of the segment

The distinction persists for equilibrium payoffs that are actually attainable. Fix a desired $z\in[0,1]$. Prescribe a fair independent column at every live history. This gives the row player exactly $1/2$ in expectation at every horizon against any row strategy. Indeed, condition at each live date on the row's choice. A continuing reward has conditional mean $1/2$, and the permanent mark of a stopping move has conditional mean $1/2$. This also fixes the honest column payoff by the constant sum.

Fix $\eta,h>0$, and write $X_t=1$ on $R$, $-1$ on $L$. For independent fair column draws, choose $B$ such that the probability of any crossing $|\sum_{t\le k} X_t|>B+\eta k$ is at most $h$. The strong law makes the supremum of the absolute sum minus $\eta k$ finite almost surely. In a first phase use a constant independent row stop probability $p>0$ for at most $H$ dates. At a crossing with the game still live, switch immediately at the next date to a uniform upper-minmax punishment of the column player from the live state, with tolerance $\eta$. If the trial ends live without a crossing, enter a second phase in which the row always continues. Use the same crossing rule with counts reset, and switch to the same punishment at a live crossing. The column remains fair in its prescribed strategy after any switch. All choices are public or use individual randomization.

During the second phase an arbitrary deviating column earns at most $1/2+O(\eta)+O(1/L)$ in an $L$-stage continuation, uniformly over deviations. Before its crossing the excess over $1/2$ is minus half its signed cumulative count, bounded above by $(B+\eta L+1)/2$ even at the crossing. The post-crossing uniform punishment clips its conditional remaining expected reward at $1/2+\eta$ for all sufficiently long remainders. A short remainder costs only a fixed additive constant in total reward.

For the trial, expose the column's hypothetical actions along a path on which the row always continues. Use its actual deviation until the first crossing, and put $X_t=0$ thereafter. Its stopped sums obey $\sum_{t\le k}X_t\le B+\eta k+1$ pathwise. The first-phase stop date from the row's independent coins can be coupled independently of this hypothetical column path. The column gains $X_t/2$ over $1/2$ in its permanent payoff if absorption precedes the switch or occurs on the crossing date itself. The expected gain weighted by these pre-switch absorption probabilities is
$$
 \tfrac12 E\sum_{t=1}^{H} w_t X_t
 \le \tfrac12 [p(B+1)+\eta],\qquad w_t=p(1-p)^{t-1}.
$$
Indeed, take $w_{H+1}=0$ and sum the prefix bounds with weights $w_t-w_{t+1}$. Their sum is $p$ and their time-weighted sum is $\sum_{t\le H}w_t\le1$. Every nonabsorbing branch enters the second phase or the uniform punishment after at most $H$ dates. At horizons $N$ beyond this fixed trial, charging $O(H/N)$ covers finite prefix rewards and replacing an absorbing mark for the remaining fraction by its full-horizon weight. The second-phase bound and the punishment bound apply conditionally on the actual observed branch. Thus every column deviation earns at most $1/2+O(\eta+p(B+1))+o_N(1)$. The passive player has zero regret.

Choose $p$ small after $B$ is fixed. Choose a finite $H\ge0$ such that $1-(1-p)^H$ is within $O(p)$ of the desired $z$; this also works at $z=1$ by taking a large finite $H$. Under the unmonitored honest profile the trial absorbs with exactly this probability, and subsequent play always continues after a surviving trial. Coupling to unmonitored play, an honest alarm in either phase changes that probability by at most $2h$. The difference between its expected average passive reward and the chosen $z$ is then at most $2h+O(p)+O(H/N)$, using the same coupling. Taking $\eta,h$ small, then $p,H$, and finally a common threshold for all larger $N$ proves the asserted uniform payoff. The absorbing starts already deliver their unique payoffs.

## A sufficient condition for a positive result

Suppose at every state some point of $K(s)$ is strictly above the upper-minmax floors of all players, or just of all players who have more than one action somewhere in the game. A permanently single-action player's security floor equals that coordinate's cooperative minimum, since her opponents can implement a joint deterministic stationary minimizer. Her floor is redundant. For any $y\in Q(s)$, a sufficiently short segment from the strictly feasible point toward $y$ still satisfies all the floors. Thus $Q(s)$ lies on the affine line of $K(s)$, or is a singleton if $K(s)$ is one. In the nondegenerate case this line has a nonnegative direction, so the largest point of $Q(s)$ is also the largest point of $K(s)$.

A deterministic stationary joint policy maximizing the sum of rewards for all sufficiently patient discounts simultaneously from every state attains that upper endpoint in mean payoff. Such a policy exists by the finite-state cooperative discounted Bellman equations, finite many deterministic stationary policies, and rationality of their discounted payoff functions. At every initial state the endpoint achieves the unrestricted cooperative maximum of **each** coordinate. The [cooperative finite-horizon inequality](singleton-ir-blocks.md) bounds the payoff to every unilateral deviation at horizon $N$ by this maximum plus $O(1/N)$. The chosen policy's expected Cesàro averages converge to the endpoint in every coordinate, which gives uniform Nash. The same proof applies directly whenever all statewise upper endpoints maximize every unrestricted cooperative coordinate.

With essential binding coordinates a feasible ordered segment alone selects neither its endpoints nor a usable honest continuation price from a discounted branch. The general existence implication for ordered segments is open in this analysis. Independent paper reviews checked the endpoint exclusions, the optional-state-price contradiction, the stopped-column sampling and its uniform deviation bound, and the sufficient condition. All arguments here are on paper.
