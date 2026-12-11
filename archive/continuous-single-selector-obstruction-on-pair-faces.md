# A continuous selector cannot always follow the changing support of rare moves

**Proposition.** In a three-controller absorbing game, there need not exist a continuous selector response that secures the selector's physical minmax on all three controller columns obtained by assigning normalized weights to participant labels. This failure persists when the weights can be chosen after seeing the response, without any regularity requirement on their choice. Every limiting support on the path below individually admits weights and a selector response securing all its columns. All composite exits on the path require exactly two controllers. An additional solo exit remains available throughout.

The columns in this proposition have a precise meaning. At a safe limit consider the positive-mass pure absorbing tuples along a sequence tending to that limit. Assign a nonnegative private weight $d_i(a)$ to each action of each controller. Every action used with positive probability at the limiting safe product has weight zero. On every positive-mass absorbing atom $\alpha$, require $\sum_i d_i(\alpha_i)=1$. The $i$th column is the honest limiting exit measure multiplied by $d_i(\alpha_i)$ and normalized to mass one when nonzero. Grouping atoms with the same primitive rare labels gives the same expected receipts. These assignments are the ones which permit the original per-label owner indifference identities to be summed immediately and which decompose the honest measure. This proposition allows all such assignments, including assignments different from the limiting logarithmic degrees.

## The physical game

Three controllers have labels $0,1,2$. The first also has a label $s$. There is one live state. Absorption occurs surely on each of the six permutations of $(0,1,2)$ and on $s00$. There is no other absorption. Index the six permutations by $(i,j)$ with $i\ne j$ when controller $i$ uses $1$ and controller $j$ uses $2$. All controller payoffs are zero.

Set $\theta=(1,2,3)$. For $0\le a\le1$, define probabilities on the seven exits by
$$
 \nu_a(i,j)=\frac{a\theta_i+(1-a)\theta_j}{13},\qquad
 \nu_a(s)=\frac1{13}.
$$
The six numerators sum to $12$. Write $\rho=\nu_{1/4}$. A fourth player chooses a coordinate $e$ among the seven exits and a sign $\pm$. On absorption at exit $f$ its permanent payoff is $\pm({\bf1}_{e=f}-\rho(e))$. Its live-stage flow is one regardless of behavior, including on the transition date.

Every physical conditional exit law $p$ from independent controller actions, conditional on this stage absorbing with positive probability, satisfies
$$
 p(1,2)p(2,3)p(3,1)=p(1,3)p(3,2)p(2,1).
$$
Indeed before dividing by the common event probability each product contains precisely one factor for each controller's labels $0,1,2$. This includes zero probabilities and arbitrary probability on the extra label $s$. For $\rho$ the respective products are $462/52^3$ and $450/52^3$. Since each threefold product on the probability cube is $3$-Lipschitz in sup norm, $\|p-\rho\|_\infty\ge\delta=12/(6\cdot52^3)>0$. At each public history against any fixed behavioral controller profile, choosing the best signed coordinate gives at least $\delta$ in conditional expected payoff on that stage's absorption. If its probability is zero the choice is immaterial. The live flow is one. Summing over absorption dates, with the deterministic number of remaining dates for each date's permanent payoff, gives expected average payoff at least $\delta$ at every horizon. In particular the physical independent-rivals upper minmax $m$ is at least $\delta$.

## Continuous movement between safe supports

At parameters $0<t<1$ and $0\le c\le1$, use respective controller odds $1,t^c,t^{1-c}$ on $0,1,2$ and extra odds $t$ on $s$. Before the common normalization every absorbing atom has probability precisely $t$. The honest conditional exit law $\mu$ is uniform on the seven atoms for all parameters. Hazard tends to zero uniformly over $c$. These controllers can be completed to an actual stationary discounted Nash equilibrium at any discount by giving the selector its ordinary best reply; controller payoffs are identically zero.

Consider any limit $t\downarrow0$ with $c$ possibly varying. All label $0$ probabilities are bounded below, hence $d_i(0)=0$. The six row sums give
$$
 d_i(1)+d_j(2)=1\quad(i\ne j).
$$
The corresponding six-cycle is connected, hence $d_i(1)=a$ for every $i$ and $d_j(2)=1-a$ for every $j$ for a common $a\in[0,1]$. The solo sum gives $d_1(s)=1$. If $c=0$ throughout, each mark $1$ has positive limiting probability, forcing $a=0$. If $c=1$ throughout, each mark $2$ has positive limiting probability, forcing $a=1$.

Let $w$ be a physical mixed action of the selector and let $R(w,f)$ denote its expected receipt conditional on absorbing at atom $f$. Write
$$
 F_w(a)=\sum_f\nu_a(f)R(w,f).
$$
This function is affine in $a$, with $F_w(1/4)=0$ for **every** $w$ by the construction of the signed tests. If $w$ protects all nonempty owner columns for the private weight $a$, their mixture with unnormalized weights $\theta_i E_\mu d_i$ is $\nu_a$. Consequently $F_w(a)\ge m$ is necessary.

Suppose for contradiction that continuous physical responses $w_t(c)$ satisfy the following property: every convergent subsequence $t_n\downarrow0$, $c_n\in[0,1]$ of products and responses admits a further subsequence and some allowable private weights for which every limiting column earns at least $m$. At $c=0$ every limiting $w$ must have $F_w(0)\ge m$, hence slope $F_w(1)-F_w(0)\le-4m$. At $c=1$ every limiting $w$ has slope at least $4m/3$. Compactness and continuity therefore give strictly negative and positive slopes at the two finite-$t$ endpoints respectively, for all sufficiently small $t$. At each such $t$, the real slope is a continuous function of $c$. Choose $c_t$ where it vanishes. Along any convergent further subsequence the limiting $w$ has $F_w(a)=0$ for every $a$. No normalized private assignment can make all its columns attain the strictly positive floor. This contradiction also works for any fixed protection error less than $\delta$.

Each individual limit, in contrast, admits suitable weights. If labels $1$ have positive limiting probability choose $a=0$; if labels $2$ have positive limiting probability choose $a=1$. Both cannot happen since their odds product is $t$. If both vanish choose $a=1/2$. For each of these three choices **every** positive mixture of the corresponding owner columns is attainable by independent limiting reweighting. At $a=0$ or $1$ a pair multiplier is attached solely to the owner of its respective rare mark; the solo multiplier is free. At $a=1/2$ all pair multipliers depend only on the unordered owner pair. The three equations $u_1u_2=f_{12}$, $u_1u_3=f_{13}$, $u_2u_3=f_{23}$ have positive solutions for every positive $f$. Give each nonsolo rare mark of owner $i$ multiplier $u_i$ and give $s$ its own multiplier. Normalizing action probabilities does not change the limiting baseline. Endpoint mixtures follow by approximation. Taking discount small compared with the new positive hazard and using the true discounted minmax gives a best selector action with expected receipt at least $m$ for each tested limiting mixture. Finite minimax gives one physical selector mixture protecting the three owner columns at that particular limit. Thus the failure of continuous selection is not a failure of individual fixed-face feasibility.

## A finite exact test for calibration on a particular face

Let $E$ be the positive-mass primitive rows at one fixed safe product, and let $A$ have a row per $e\in E$ and one indicator column for each rare controller-label pair. Write $V=\operatorname{im} A$. For a proposed nonnegative private assignment $d$ with all row sums one, write $p_e=(d_i(e))_{i=1}^3$ with nonparticipation valued zero. Then all strictly positive multipliers $f_e=\theta\cdot p_e$ for $\theta\in(0,\infty)^3$ factor into independent positive label multipliers, up to common normalization, **if and only if** the indicator of each class of equal vectors $p_e$ belongs to $V$.

In fact $\mathbf1\in V$ by the row-sum condition and a positive multiplier factors iff $\log f\in V$. This follows directly by taking logarithms of the positive label factors. If the class indicators belong to $V$, so does every classwise constant $\log f$. Conversely take $y\perp V$ and suppose all $\log f\in V$. The coefficients $b_p=\sum_{\{e:p_e=p\}}y_e$ satisfy $\sum_p b_p\log(\theta\cdot p)=0$ for every positive $\theta$. Choose $v$ so that the finitely many real numbers $p\cdot v$ are nonzero and pairwise distinct, excluding finitely many proper hyperplanes. Set $\theta=\mathbf1+u v$ for all sufficiently small real $u$. Derivatives of orders $1,\ldots,k$ at zero for the $k$ distinct types give $\sum_p b_p(p\cdot v)^r=0$ for $1\le r\le k$. The Vandermonde matrix times an invertible diagonal forces every $b_p=0$. This yields the asserted class indicators by orthogonality. The same necessity holds if row multipliers with strictly positive finite limits are obtained as limits of independent odds tilts concentrating on the same positive rows: the logarithmic images modulo constants form a closed finite-dimensional subspace.

Consequently the *existence* of some universally factorable private assignment at one face has a finite test. Enumerate the finitely many partitions of $E$. Retain any whose block-indicator columns lie in $V$. For each, check the linear constraints $d\ge0$, $Ad=\mathbf1$, and equality of the three $p_e$ coordinates on each block. Some feasible system exists exactly when an assignment passes the factorization criterion. Finer blocks with identical resulting types cause no problem, since their unions' indicators remain in $V$. This test concerns independent reweightability for arbitrary selector payoffs; an individual game's selector may satisfy its particular inequalities even when universal factorization fails.

For the six oriented pairs in the example, direct expansion gives
$$
 \prod_{\rm cyclic}[a\theta_i+(1-a)\theta_j]-
 \prod_{\rm reverse}[a\theta_i+(1-a)\theta_j]
 =a(1-a)(1-2a)(\theta_1-\theta_2)(\theta_2-\theta_3)(\theta_3-\theta_1).
$$
Thus exactly $a=0,1/2,1$ pass universal factorization when weights on marks $1,2$ are otherwise unconstrained. Adding a further absorbing row $(1,1,1)$ to the middle face at $c=1/3$ forces $3a=1$. That face fails even the fixed-face finite test. Giving a selector analogous signed tests centered at the resulting nonfactorable weighted law makes some column protection fail at that single face for **every** private assignment.

The conclusion also covers compact upper-hemicontinuous selector correspondences with nonempty convex values, if all of their proposed responses must meet the same uniform protection guarantee. For sufficiently small $t$ all slope values at the two endpoints have opposite signs, by the same compactness argument. If a fiber contains both signs, convexity gives a zero slope. Otherwise, if every fiber omitted zero, upper hemicontinuity and compactness would make its single strict sign locally constant. This is impossible on the connected interval. Choosing a zero-slope proposed response at each such $t$ gives the same contradiction.

An independent paper reviewer reconstructed the endpoint argument, all seven atom probabilities, the signed-payoff lower bound and the set-valued extension. These are obstructions to one proposed continuous fixed-point construction. They do not disprove uniform Nash existence. The original game even has an exact equilibrium at every horizon: prescribe all controllers to repeat zero forever; against these rivals no single controller can improve its identically zero payoff, and the selector receives its maximal flow of one forever. No numerical experiment or Lean axiom is used in the argument.
