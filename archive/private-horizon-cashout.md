# Every exact private-deadline equilibrium can have positive common-horizon regret

Let $R_N(x)$ be the sum of unilateral expected $N$-stage Cesàro payoff gains at the ordinary behavioral profile $x$. In the private-horizon game each player independently draws a horizon from a common finite prior $\theta$ and optimizes its own Cesàro payoff at its realized horizon. The proposed extraction forgets the types and projects their independent policies to an ordinary behavioral profile by conditioning on observed histories. The [finite-prior criterion](informed-horizon-regret-priors.md) tests this one projected profile against informed unilateral deviations at *each* common horizon. Even a one-decision-maker game defeats every exact Bayes–Nash selection.

## One live state and one decision maker

Fix $0<c<1$. At the live state Wait pays $c$ to the controller and returns. Cash pays one to the controller on the current date and then zero forever. A spectator may be added with only one available action, receiving the complementary reward. Players observe the public state and action. The numerical example below takes $c=1/2$. Write $D$ for the first Cash date, with $D=\infty$ if Cash never occurs.

From the live root a controller with horizon $n$ earns $[c(d-1)+1]/n$ for $d\le n$ and $c$ for $d>n$. These quantities strictly increase through $d=n$, where the receipt is $c+(1-c)/n>c$. No other date attains it. Any randomized policy attaining the maximum has $D=n$ almost surely. In every exact Bayes–Nash equilibrium every positive-mass horizon type attains its maximum separately, as it can change its own plan solely on that type and the spectator has no moves. Hence $D$ under the projected profile has *exactly* law $\theta$, independent of equilibrium selection. Its behavioral Cash hazard at each live date is the prior mass at that date conditional on survival. There is no unused live history before a horizon type's chosen Cash date on which a punishment can invalidate this argument.

For $\theta$ supported on $n_1<\cdots<n_k$ with masses $p_a$, evaluate at a separately declared common horizon $N$. The informed best reply cashes at $N$. If the sampled date is $M<N$, the payoff loss is $c(1-M/N)$. For $M>N$ the loss is $(1-c)/N$, and for equality it is zero. Thus the average cost of the projection in **every** exact private-horizon equilibrium is

$$
 \sum_N\theta_N R_N(x)
 =\sum_{a<b}p_a p_b
     \left[c\left(1-\frac{n_a}{n_b}\right)+
                    \frac{1-c}{n_a}\right].
$$

For equal masses on $K,L$, $c=1/2$, the two common regrets are $1/(4K)$ and $(L-K)/(4L)$. Their average tends to $1/8$ if $K\to\infty$ and $L/K\to\infty$. The failure persists for diffuse priors. If the least horizon tends to infinity, the largest successive ratio $n_a/n_{a+1}$ tends to zero and the largest atom tends to zero, the displayed sum tends to $c/2$, since $\sum_{a<b}p_a p_b=(1-\sum_a p_a^2)/2$. In particular its limiting value is $1/4$ at $c=1/2$.

Always waiting attains honest payoff $c$ at every horizon, with regret exactly $(1-c)/N$. It therefore gives the controller a uniform equilibrium payoff against all deviations, with the same strategy at every accuracy. The spectator's uniform payoff is $1-c$, or its specified reward if play starts absorbed. The private optimum takes a strictly profitable $O(1/N)$ bonus at its last date and loses the entire future live flow, which is immaterial at that type's horizon. A longer-horizon evaluator pays the full cost. The same mechanism persists for every fixed triple of rewards satisfying post-Cash flow $<$ Wait flow $<$ Cash-date flow, by positive affine rescaling.

## Deterministic transitions and a unit prize at every date

There are two players, one controller and one spectator. Two live states alternate, starting at the first. At the first state the only action pays $e_1$ and goes to the second. At the second, Wait pays $e_2$ and goes to the first, while Cash pays $e_1$ and enters the permanent $e_2$ state. All actions and states are public. This gives a categorical implementation with deterministic transitions, including on the Cash date.

Take any prior supported on even horizons $n=2k$. A Cash choice at date $2j\le n$ gives the controller $j+1$ units in total. Waiting past $n$ gives $k$ units. The unique optimal Cash date is $2k=n$. Thus the same exact-selection proof applies. When $M<N$ are even, the common-$N$ payoff loss from cashing at $M$ is $(N-M)/(2N)$. When $M>N$, the common-$N$ loss from waiting through $N$ is $1/N$. Every exact projected equilibrium therefore has the average loss

$$
 \sum_{a<b}p_a p_b
    \left[\frac12\left(1-\frac{n_a}{n_b}\right)+\frac1{n_a}\right].
$$

For equally likely separated even horizons the limit is $1/8$. For diffuse separated even horizons it is $1/4$. Always waiting is a uniform Nash profile from either live start, since switching to Cash adds at most one unit to the controller's total by any date, and the alternating honest average differs from $(1/2,1/2)$ by at most $1/(2N)$ per coordinate. From the absorbing start the permanent prize is automatic.

The same numerical result holds with rewards depending only on the current public state. Use four states $D,G,B,F$ with fixed prizes $e_1,e_2,e_1,e_2$ respectively. At $D$, Wait goes to $G$ and Cash goes to $B$. The remaining transitions are forced, with $G\to D$, $B\to F$ and $F\to F$. Starting at $D$, the controller acts on odd dates. At even horizon $2k$ the unique optimum is Cash at $2k-1$. It collects all $k$ ordinary odd-date prizes and the extra $B$ prize on date $2k$. Earlier cash skips at least one later odd-date prize, while forgoing cash through $2k-1$ earns only $k$. Against a separately drawn even common horizon, the preceding losses and formula are unchanged. There is no special transition-date reward in this version.

This disproves using exact private-horizon Bayes–Nash selection to control informed-horizon regret, including the minimum over all exact selections. The finite-prior criterion itself concerns an infimum over every ordinary behavioral profile and survives the example. The categorical implementation uses two recurrent live states. No conclusion about every private-horizon selection in the one-live Purgatory game follows from this construction. No computation or Lean build was used.
