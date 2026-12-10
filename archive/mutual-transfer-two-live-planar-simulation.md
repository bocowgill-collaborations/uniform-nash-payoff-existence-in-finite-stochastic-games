# Two live states with exact one-stage transfers at common terminal prices

## Statement

Let $G$ be a finite one-live-state absorbing game. Suppose its permanent payoff vectors are contained in a two-dimensional affine plane whose direction space contains a vector strictly positive in every original player's coordinate. Live-stage rewards and simultaneous action sets are arbitrary. There is a finite absorbing game $G'$ with two live states $A,B$, two permanent prize vectors, and two extra players, with the following properties.

1. The two games have equivalent uniform Nash payoff existence assertions, using independent behavioral strategies and the single-profile-for-all-long-horizons quantifiers.
2. The common individually rational interval of the two true scalar terminal labels has nonempty interior. At **every** common individually rational price $w$ there are deterministic one-date programs $A\to B$ and $B\to A$. They arrive surely on the honest path and have zero regret in the finite terminal test paying $w$ on arrival and the physical minmax at timeout. Actual true absorptions always pay their real prize. The same programs work for every price in the interval.

This is an implication between existence questions. It gives no game without a uniform equilibrium.

## Construction

Write $e>0$ for the plane direction, $u$ for an independent direction and $o$ for an origin in the plane. Choose $\theta>0$ so small that $e+2\theta u,e-\theta u,2e+\theta u,5e+\theta u$ are strictly positive coordinatewise. Form

$$
 R_1=o+M(2e+\theta u),\qquad P=o+M(e-\theta u),\qquad R_2=o-3Me.
$$

The origin of these directions is the centroid of a nondegenerate triangle, so every old terminal vector is strictly inside it for $M$ large. Enlarge $M$ to have $P_i>K_i$ for each original player, where $K_i$ bounds above all *original* live and permanent rewards. We have $R_1>P$ and $R_1>R_2$. Replace each original absorbing outcome by its barycentric lottery over these three vertices. Since the original outcome dictates all subsequent payoffs, all original expected payoff and deviation comparisons are exactly preserved. Equivalently, the lotteries can be specified row by row conditional on a genuine old exit. In that representation write $p_1,p_P,p_2$ for the three conditional lottery probabilities. Let

$$
 l=\min(p_1+p_2)>0,\qquad q=\max\frac{p_1}{p_1+p_2}<1
$$

over all realizable old exit rows. If there are no such exits, use the vacuous bounds $l=1,q=0$; the original game is then a repeated finite stage game. If true prize reachability is also desired in this trivial case, both existence assertions can instead be represented by an explicit solved instance with reachable terminal rewards. Now replace $P$ by live state $A$. At $A$ every original player and an added player $a$ can consent or veto. Unanimous consent sends the game to the original live state $B$, and any veto retains $A$. The vector of original stage rewards is always $P$ there. At $B$ an added player $b$ chooses Normal or Travel. Normal implements the original row, with the lottery above sending its $P$ branch to $A$. Travel sends the game to $A$ with certainty regardless of the original players' moves. The original current stage rewards at $B$ are the original ones for both choices. Player $a$ has a singleton choice at $B$ and $b$ has a singleton choice at $A$.

Take $q<c_a<1$ and $0<c_b\le l$. In the order $A,B,R_1,R_2$, the extra players' rewards are

$$
 (c_a,0,1,0)\quad\text{for }a,\qquad (0,c_b,1,1)\quad\text{for }b.
$$

All actions and states are public. Write $m_i(y)$ for the original physical upper minmax of **the expanded game** at state $y$. A scalar price $t\in[0,1]$ has vector $w(t)=t\widetilde R_1+(1-t)\widetilde R_2$, where tildes add the two extra coordinates. For an original player $i$, opposing $b$ can send $B$ to $A$ immediately and opposing $a$ can veto forever. Hence $m_i(B),m_i(A)\le P_i$. For $a$ the analogous policy uses any original player's veto, so both floors are at most $c_a$. The floors of $b$ are at most 1. Thus all $t<1$ sufficiently close to 1 have $w(t)\ge m(A),m(B)$, coordinatewise. The argument assumes at least one original player, as any nontrivial example has.

At any compatible $t$, use unanimous consent at $A$ and Travel at $B$. In the first program the only possible change of successor is a veto leading to the timeout $m(A)$. In the second only $b$ can change the successor and his price equals 1 at either true absorber and the destination. His timeout also pays at most 1. These verify the finite terminal tests exactly, even if genuine absorbers are reachable by a deviating Normal.

## Recovering a physical equilibrium from any expanded equilibrium

Use a uniform $\varepsilon$-witness in the expanded game from $B$ and a horizon $N$ above its threshold. Stage states are $S_1,\ldots,S_N$. Let $T$ be the first index with $S_T=A$, or infinity. Player $a$ can copy the witness up to $T$, then veto forever. The expected honest sum of $a$'s rewards on dates $t\ge T$ in true absorbed states is at most $q$ times the expected number of those dates. Indeed, for a fixed date $t$, sum over the dates and pretransition histories of the first true absorption after entry to $A$. Conditional on the event of a true absorption at such a transition, the probability of $R_1$ is at most $q$. Other paths contribute zero to this calculation. With $k=c_a-q>0$, the Nash comparison for $a$ gives

$$
 \mathbb E\left[N^{-1}\sum_{t=1}^N {\bf1}_{T\le t,\ S_t\ne A}\right]\le \varepsilon/k. \tag{1}
$$

Let $D$ be the date of Travel before the first natural exit from the original $B$ dynamics, and $D=\infty$ if no Travel precedes it. Only the first such Travel is counted. Player $b$ can choose Normal at every date of the initial uninterrupted stay in $B$ and copy the prescribed profile after the first departure. This is a behavioral strategy defined on public histories. Couple it to the witness, drawing a hypothetical prescribed action for $b$ before that departure. The paths coincide until the first intended Travel or first natural departure. If natural departure occurs first, both copies use the witness thereafter. Its expected performance from the *next* date onwards, conditional on the history and the intended Travel, is at least $c_b$ per date. To verify this rigorously, at a new $B$ under Normal the first natural exit, if one occurs by the date being evaluated, pays on both true branches 1 and has conditional true-branch probability at least $l$; the other branch can generate nonnegative receipts. Until the first natural exit $b$ earns $c_b$. The bound includes a potential exit from $B$ during the replacing Normal move on date $D$. Before the switch, the two copies have identical laws and their current $B$ payoffs also agree.

Under honest play $D<\infty$ puts $S_{D+1}=A$. After it, player $b$'s honest rewards are bounded by ${\bf1}_{S_t\ne A}$. Writing $L_N=\max(0,N-D)/N$, interpreted as zero for $D=\infty$, (1) and $b$'s Nash inequality imply

$$
 c_b\,\mathbb E[L_N]\le \varepsilon+\varepsilon/k. \tag{2}
$$

Define a profile in the original game at every still-live history using the expanded original players' behavioral distributions at the same public history with every preceding $b$-action set to Normal and the forced $a$-action inserted. After an original absorption no actions affect payoffs. Couple its honest play to the expanded game up to $D$ or the first natural exit. Use the equivalent permanent three-vertex representation of the original payoffs for this honest comparison. If $D$ occurs first, bound the difference in remaining normalized rewards by a finite common reward range times $L_N$. If a natural exit to $P$ occurs first, the per-date difference is zero whenever the expanded state thereafter equals $A$ and is bounded by the range elsewhere. A natural exit to $R_1$ or $R_2$ couples permanently. Thus, with a game-dependent finite $C$, (1) and (2) give

$$
 |\gamma^N_i(G,\sigma)-\gamma^N_i(G',\sigma')|\le C\varepsilon. \tag{3}
$$

For an arbitrary original unilateral behavioral deviation, copy it at expanded histories before the first natural exit or early Travel and veto forever at $A$. At a natural exit this reproduces the original continuation in expectation through the barycentric representation. At early Travel it gives $P_i$ on every subsequent date. Conditional on the public prefix and even on current original actions, the old expected payoff for each subsequent date is at most the *raw* bound $K_i$. The intended Travel is chosen independently of the other players' current private draws given the public past. In the coupling it adds no information about the original transition lottery. Although the individual vertex $R_1$ exceeds $P_i$, the conditional expectation of the unresolved original lottery still satisfies the raw bound. Consequently the expanded deviation earns at least the original deviation in expectation at every horizon. Combining with (3) and the expanded Nash comparison bounds every original deviation gain by $(1+C)\varepsilon$, and honest original payoffs differ from the expanded fixed target by at most $(1+C)\varepsilon$. Rescaling accuracy gives precisely one original profile and threshold for all sufficiently large horizons. Original absorbing starts have their fixed physical payoffs.

## Lifting in the other direction

Use any original uniform witness at $B$, always prescribe Normal to $b$, and always prescribe all vetoes at $A$. Original players' expected receipts before and after their deviations then equal their original receipts, and no individual can reopen $A$. Player $a$ has no influential unilateral move. A deviation by $b$ can only send the game to a permanent zero for him early, while the prescribed continuation has nonnegative rewards at every date. All extra players have bounded honest rewards which on each path are constant before the first natural departure and constant thereafter. Hence for each fixed witness their expected averages converge by bounded convergence. Across a sequence of witness accuracies tending to zero choose a common subsequential limit for the extra players at both starts. Enlarge each profile's threshold to cover the convergence of their payoffs. This gives the required fixed payoff vector for $G'$.

## Relation to freezing a solved state

Suppose a physical uniform continuation with limiting value $v$ has already been proved at one state $A$, robust to all original unilateral continuations at that start. If $v$ is on the affine line of the two genuine permanent prizes, freezing $A$ at the artificial prize $v$ adds no affine dimension. A one-live collinear theorem applies at $B$; replace the first frozen hit by the physical continuation. At long horizons a late hit has at most its remaining-length fraction of impact, and at earlier hits the continuation guarantee applies conditionally for every remaining horizon above its fixed threshold. The semigroup decomposition therefore transfers the uniform inequalities. If $v$ lies off that line, the three labels instead span a plane. The rowwise feasible-return or individually rational sets can have smaller dimension, but rank one is no longer automatic.

For the finite $B\to A$ tests alone, a physical $v\ge w$ can be substituted without incentive loss beyond vanishing error, whether $v$ is on that line or not. The new end price change for player $i$ per arrival is $\Delta_i=v_i-w_i\ge0$. Honest arrival has probability $1-o(1)$, so any deviator's extra change relative to honest play is at most $o(1)\Delta_i$. A surviving timeout in a terminal test still needs an admissible minmax implementation, as in the finite-timeout transfer theorem. This is a sufficient handoff condition.

The simulation above shows the limitation of mutual handoffs when neither endpoint is physically solved. Even adding all one-date, exact, bidirectional transfers throughout an interval would still require solving the original positive-direction planar class to obtain a general existence proof.


## Exact obstruction to implementing the shared transfer price

There are two live states and three players. The first player has no choice and receives $-2$ on all live dates. Two guardians receive zero while live. While both wait, the game deterministically alternates between $A$ and $B$. A first-guardian solo quit sends the game to permanent scalar $-1$; a second-guardian solo quit or a simultaneous quit sends it to permanent scalar $+1$. The first player and first guardian receive the scalar, and the second guardian receives its negative. Each guardian can secure zero by waiting and can be capped at zero by its opponent always waiting. The first player's floor is at most $-2$ since both guardians can wait. Hence the only compatible terminal price is zero, in the interior of the two actual prizes. From either state both guardians waiting constitutes an exact one-stage transfer to the other state at zero. A unilateral guardian quit only lowers its own terminal reward.

Nevertheless no uniform Nash payoff has the first player receiving zero. For any horizon $N$ let $Q_N=\mathbb E[(N-\tau)_+/N]$, where $\tau$ is first quit. The [two-guardian comparison](binding-pair-universal-extension.md) gives $Q_N\le \operatorname{regret}_{1,N}+\operatorname{regret}_{2,N}$, where the subscripts refer to the two guardians. To recall the argument, a guardian retaining its best-reply option can wait instead of a prescribed quit. Against a waiting rival this saves at least one per remaining date, as waiting forever guarantees zero. Against a quitting rival it saves the difference between its receipt under the rival's solo quit and its receipt under simultaneous quitting. Conditional independence permits multiplying these bounds by the prescribed probability of own quitting. The finite-horizon best-response telescoping identity sums these differences under honest play. The two guardians' comparison prices each solo quit at one and each joint quit at two per remaining date, giving the bound. Thus at uniform accuracy $\varepsilon$ the first player's honest payoff is within $3Q_N\le 6\varepsilon$ of $-2$ from either state at every sufficiently large horizon. Both permanent prize labels are physically reachable from either state, and always waiting is itself an exact physical equilibrium. The common price certified by the two one-stage programs is unattainable as a uniform equilibrium payoff.

The common-positive-direction condition in the simulation has a geometric source. Veto rights let each original player secure $P_i$ at $A$, hence any compatible terminal price must dominate $P$. For instance on a plane with a strictly positive normal no different vector in that plane can dominate $P$. More sharply, if a single point $P$ of the plane dominates the full two-dimensional table of original terminal vectors, choose their strict barycenter $x$. For every original coordinate nonconstant on the table there is a terminal vector strictly below $P_i$, giving $P_i-x_i>0$. Hence a plane direction strictly positive on all nonconstant coordinates is necessary for the raw-bound simulation. This identifies where that particular extension stops.

An independent reader checked the geometry, both exact finite tests, the two guard comparisons, projection under unrestricted deviations and the uniform payoff limits in the reverse direction. The note uses a paper proof.
