# The dimension of feasible individually rational absorbing payoffs in a quitting game

**Theorem.** Consider an ordinary finite quitting game. Each player independently chooses Quit or Continue in its unique live state. Every nonempty coalition of simultaneous quitters has an arbitrary absorbing payoff vector. Write $R^j$ for the payoff at a solo quit by $j$, $s_i=R^i_i$, $c$ for the perpetual-continuation vector, and $m_i$ for player $i$'s true terminal upper minmax against independent behavioral rivals. Let
$$
 H=\operatorname{conv}\{R^C:\varnothing\ne C\subseteq I\},\qquad
 B=H\cap\{w:w_i\ge\max(s_i,m_i)\text{ for every }i\}.
$$
If $B$ is empty or has affine dimension at most two, the game has an ordinary uniform Nash equilibrium payoff, with one profile for all sufficiently large horizons and for all unilateral behavioral deviations. In particular this holds when the absorbing-only feasible individually rational hull $P=H\cap\{w:w\ge m\}$ is a point, a line segment, or a polygon. The vector $c$ lies outside the definition of $H$ and may be arbitrary.

There is a sharper conclusion. Delete in rounds every remaining player $i$ for whom every other remaining player's solo pays $i$ strictly more than $s_i$. Let $J$ be the set left at stabilization and $\pi_J$ the coordinate projection. It suffices that $B=\varnothing$ or $\dim\operatorname{aff}\pi_J(B)\le2$. A hypothetical counterexample must have a relatively open subset of $\operatorname{conv}\{R^k:k\in J\}$ contained in $B$, on which *all* players receive strictly more than their own solo. The core projections of these payoffs span at least three dimensions.

The [single-safe labeled-action extension](labeled-quitting-planar.md) strengthens the line-segment conclusion to a fixed-price physical exit or perpetual equilibrium. It uses the smaller feasible hull of genuine own-maximizing solo rewards. The [multiple-safe extension](isolated-safe-feasible-dimension.md) tests a corresponding local polytope separately at each isolated safe profile. The ordinary binary proof below gives a short deduction using the published complementarity alternatives.

## The payoff comparison

For distinct players $i,k$,
$$
                       m_i\le\max(s_i,R^k_i).
$$
Have all rivals wait except $k$, who independently quits each period with a fixed probability $p>0$. Any planned quit date $d$ of $i$ pays $R^k_i$ if $k$ quits before $d$. If play survives to a finite $d$, it pays $(1-p)s_i+pR^{\{i,k\}}_i$ in expectation. Waiting forever pays $R^k_i$ almost surely. A behavioral deviation is a mixture of these dates, because the surviving history is unique. Let $p$ decrease to zero. A common minmax interpretation for the terminal and all-large-horizon formulations is also proved in [the quitting-game minmax calculation](hybrid-quitting-flux.md).

Each $i\in J$ has a distinct $k\in J$ with $R^k_i\le s_i$, so $m_i\le s_i$. For $i\notin J$, every $k\in J$ was still present when $i$ was deleted. Thus $R^k_i>s_i$. Applying the payoff comparison gives $R^k_i\ge m_i$ as well. In particular, *every* lottery over the genuine core solo rewards meets the floor of each removed player. These floors may bind.

## The positive region of core lotteries

Normalize the core singleton matrix to $A_{ik}=R^k_i-s_i$ for $i,k\in J$. Solan and Solan's Lemmas 2.6 and 2.10 and Theorem 2.11(1) give ordinary terminal approximate equilibria of the full game in each of the following cases: the core is empty, the homogeneous normalized complementarity problem has a nontrivial solution, or it has none and $A$ fails to be a Q-matrix. Their definition of Q uses a solution at every offset. Their separate sunspot existence conclusion is unnecessary here. [Solan and Solan, §§2.3–2.4, equation (3) and Theorem 2.11(1)](https://arxiv.org/pdf/1707.02598v1#page=7)

It remains to consider a nonempty core and a Q-matrix with no nontrivial homogeneous solution. Apply the normalized complementarity problem at offset $-\mathbf1$. It gives $(z_0,z)$ in the simplex on $\{0\}\cup J$ and $w\ge0$ such that
$$
                 w=-z_0\mathbf1+Az,\qquad z_iw_i=0 .
$$
If $z_0=0$, this same solution is nontrivial at offset zero. If $z_0=1$, then $w=-\mathbf1$. Thus $0<z_0<1$. The probability vector $a=z/(1-z_0)$ satisfies
$$
                         Aa\ \ge\ \frac{z_0}{1-z_0}\mathbf1.
$$
Consequently $x=\sum_{k\in J}a_k R^k$ strictly exceeds $s_i\ge m_i$ in every core coordinate. All removed coordinates strictly exceed $s_i$ and weakly exceed $m_i$ by the preceding argument.

Write $L=\operatorname{conv}\{R^k:k\in J\}$. Take a point $x_0$ of its relative interior, for instance the uniform average of all its listed points. For sufficiently small $\delta>0$, $x'=(1-\delta)x+\delta x_0$ is in the relative interior of $L$ and still has strictly positive core surplus. Some relatively open ball of the affine hull of $L$ around $x'$ stays in $L$ and preserves all strict core comparisons. All its points meet the removed players' floors throughout $L$, even when a removed coordinate equals $m_i$ identically on that ball. This proves the claimed inclusion of a relatively open region of $L$ in $B$. In particular $\operatorname{aff}L\subseteq\operatorname{aff}B$, so $\dim\operatorname{aff}\pi_J(L)\le\dim\operatorname{aff}\pi_J(B)$.

If the projected dimension bound holds, the columns of $A$ have affine dimension at most two by their common translation from the columns of $\pi_J(L)$. The [planar theorem after recursive deletion](recursive-core-and-clock.md) then supplies the ordinary uniform equilibrium. This last theorem uses the planar exit-or-cycle argument in the full game, to address simultaneous-quit incentives of eliminated players and timeouts against a sole volunteer. Simply freezing deleted players and extending an arbitrary equilibrium of the smaller game could change these incentives. The cited deletion extension is a paper proof. The [registered Lean verification](https://github.com/bocowgill/planar-quitting-games/tree/08c9bed3bab33a086b2aa72d54e2ca0d4a0fddd9) covers the underlying planar theorem for all singleton columns.

For the three published terminal-equilibrium branches, the required quantifiers follow directly. Fix one terminal approximate equilibrium calendar. Against fixed opponents, let $b_i(d)$ be the terminal payoff from a pure attempted quit date and $g_i(t)$ the stage-$t$ payoff from waiting forever. Then $g_i(t)\to b_i(\infty)$ by bounded convergence. On stage $t$ a deviation at date $d\le t$ already gives $b_i(d)$ in expectation. When $d>t$, its expected stage payoff is $g_i(t)$. Its $N$-average payoff is consequently at most $\sup_d b_i(d)+N^{-1}\sum_{t\le N}(g_i(t)-b_i(\infty))_+$, simultaneously for all pure dates and their independent mixtures. An alternate reward on the one quitting stage changes averages by at most the reward range divided by $N$. The honest averages converge to the terminal payoff by bounded convergence. Along any sequence of accurate terminal equilibria, take a convergent subsequence of joint honest payoffs and then use a single sufficiently accurate calendar for every $N$ beyond its threshold. Initial absorbing states already yield their fixed payoffs. [Detailed bridge](finite-certificates.md)

## A fixed-price certificate when no point is strictly above every solo

Assume that $c_i<s_i$ for at least one player, since otherwise perpetual waiting is an equilibrium. Suppose that $B$ is empty, or that it contains no vector strictly above $s$ in every coordinate. Then there is a fixed-price physical exit. This gives a stationary or dilute-solo product certificate, with the deadline and unilateral punishments of the [fixed-price route](neutral-exit-routing.md).

For this paragraph call $i$ physically normal if $m_i\le s_i$. At least one such player exists, because rivals waiting forever cap any player at $\max(s_i,c_i)$. Set $D=H\cap\{w_i\ge m_i\text{ for all physically abnormal }i\}$. Every physically normal solo column is in $D$ by the rival-solo comparison. We have $B=D\cap\{w_i\ge s_i\text{ for all physically normal }i\}$. For nonempty $B$ without a vector strictly above all solo payoffs there exists a physically normal $k$ with $w_k=s_k$ on all of $B$. Indeed, otherwise a finite average of points witnessing strictness for each physically normal coordinate would give the excluded vector, and every physically abnormal coordinate is already strictly above its solo in $D$. For empty $B$, choose any physically normal $k$.

Change the perpetual and all-Continue stage payoff to $r=R^k$. Pick a stationary discounted Nash profile $p^\lambda$ of this proxy at each discount rate $\lambda\downarrow0$. Such profiles exist by taking a fixed point of the mixed best replies of the one-stage game paying $(1-\lambda)v+\lambda r$ at all-Continue and the actual $R^C$ at quits, together with an update of $v$ to the expected one-stage reward. The joint map on products of actions and a bounding payoff box has nonempty compact convex values and closed graph. Stationarity and discount contraction then verify optimality against arbitrary deviations for the frozen proxy. Extract limits $p,w$ of profiles and payoffs. The box $H$ contains $w$, since the proxy perpetuity and every stopping payoff lie in $H$.

We claim $w\ge m$. Fix player $i$ and take a further subsequence along which its rival hazard tends to $h_-$. If $h_->0$, quitting immediately earns $Q_i^\lambda$, and waiting forever differs by $o(1)$ from $B_i^\lambda$, the conditional payoff upon rival absorption when $i$ waits. Against stationary rivals every physical terminal attempted date is a mixture of $Q_i^\lambda$ and $B_i^\lambda$, so $m_i\le\max(Q_i^\lambda,B_i^\lambda)$. Discounted optimality yields $w_i\ge m_i$. If $h_-=0$, quitting immediately earns $s_i+o(1)$, which suffices for physically normal $i$. For physically abnormal $i$, every other actor's solo pays at least $m_i$, and $r_i\ge m_i$. With small positive rival hazard $h$, the probability of multiple rival quits conditional on a rival quit is $O(h)$, by independence and finiteness. Waiting forever therefore earns at least $m_i-O(h)$, uniformly in the discount, by its convex decomposition into perpetual proxy and conditional rival reward. With zero hazard it earns $r_i$. This proves the claim.

Write $h(p)=1-\prod_i(1-p_i)$, and let $G(w)$ pay $w$ on survival and $R^C$ otherwise. If $h(p)>0$, the limit is a Nash product in $G(w)$ with expected payoff $w$. This gives the physical fixed-price certificate. Its drift is zero, all supported own actions give their player's price and hence zero own-action variance, and replacing survival receipt $w$ by $m\le w$ only shrinks unilateral successor caps.

If $h(p)=0$, immediate quitting gives $w\ge s$, so $w\in B$. This is impossible when $B$ is empty. When $h(p^\lambda)>0$, discounted stationarity gives exactly
$$
  v^\lambda=\alpha_\lambda R^k+(1-\alpha_\lambda)R(p^\lambda),\qquad
  \alpha_\lambda=\frac{\lambda(1-h(p^\lambda))}{h(p^\lambda)+\lambda(1-h(p^\lambda))},
$$
where $R(p^\lambda)$ is the true conditional termination vector. If $h(p^\lambda)=0$ along a subsequence, then $w=R^k$ and the following conclusion uses only actor $k$. Otherwise take limits. The conditional simultaneous-quit mass vanishes and $R(p^\lambda)\to\sum_i t_iR^i$ for some probability vector $t$. Whenever $t_i>0$, quitting now is in the discounted best-response support throughout a tail, so $w_i=s_i$. Also $w_k=s_k$ by the universal tie. Consequently $w$ is an actual lottery $\sum_i a_i R^i$ over actors with $w_i=s_i$. This includes the extreme limits $\alpha=0,1$.

Choose independent per-period hazards $p_i=\delta a_i$ and let $\delta\downarrow0$. Its conditional absorption mean tends to $w$, so the signed drift divided by total hazard tends to zero. For an actor with $a_i>0$, the expected one-stage payoffs for quitting and waiting at fallback $w$ both tend to $w_i=s_i$. Its conditional variance across actions divided by total hazard therefore vanishes, since the numerator is $p_i(1-p_i)$ times the squared difference. Inactive actors have zero variance. The successor cap for quitting tends to $s_i\le w_i$, while the cap for waiting tends to $m_i\le w_i$. This is the claimed fixed-price certificate.

In particular, strict dimension loss $\dim B<\dim D$ suffices for a fixed-price exit. Any point of $B$ strictly above every solo could be perturbed toward the relative interior of $D$, staying strictly above the solos, and would give a relatively open region of $D$ in $B$. Conversely, under the hard Q-matrix alternatives, the core lottery built above exceeds all solos and lies in $D$. The strict dimension loss therefore already implies existence via the published alternative and supplies the specified fixed-price implementation by this additional proof.

## Diagnostic example and scope

Four singleton columns can span three dimensions while $P$ is a segment. Take $c=(-1,-1,-1,-1)$, the four columns
$$
 (0,1,-1,-1),\quad (-1,0,1,1),\quad(1,-1,0,2),\quad(-1,0,1,0),
$$
and the common nonsingleton reward $(0,0,0,1/2)$. Here $s=m=0$, since quitting immediately guarantees zero and waiting opponents cap a deviator at zero. The columns form a tetrahedron. Imposing nonnegativity forces the first three coordinates to vanish because their sum is zero. The column weights satisfy $a_1=a_3=1/3$ and $a_2+a_4=1/3$, giving $B=P=\{(0,0,0,t):1/3\le t\le2/3\}$. The nonsingleton reward is already on this segment, and everyone quitting is itself an equilibrium. The example rules out inferring planarity of the raw singleton table directly from a segment of feasible payoffs. The complementarity alternatives are essential to the dimension argument.

The proof gives a sufficient test using actual game primitives. It does not assume the existence of a set of ordinary equilibrium payoffs. It reduces the unresolved ordinary-quitting case to core payoff geometry of dimension at least three. The step from high-dimensional core geometry to a physical exit or an incentive-compatible calendar remains open, as does FC #7957 for the full stochastic-game class. No new Lean declarations or search computations are used here.
