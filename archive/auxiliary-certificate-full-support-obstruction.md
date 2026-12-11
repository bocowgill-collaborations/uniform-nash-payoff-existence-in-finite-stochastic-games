# A unique completely mixed equilibrium can exclude every auxiliary payoff certificate

The [fixed-state auxiliary payoff test](cross-group-payoff-transform.md) is sufficient for uniform Nash existence. There are games in which it certifies no payoff, even with arbitrary real auxiliary rewards and the endpoint-law alternative using separately known physical minmaxs. The obstruction already occurs in a two-player one-decision game.

## The game and its equilibrium

The public initial state offers a simultaneous choice of one row and one column. Move permanently to the state labeled by the displayed physical payoff. That payoff is earned starting on the decision date. There are three distinct absorbing labels.

| | Left | Right |
| --- | --- | --- |
| Top | $(1,0)$ | $(0,2)$ |
| Bottom | $(0,1)$ | $(1,0)$ |

The row actor wants to match and the column actor wants to mismatch. No pure action pair is Nash, and if one marginal is pure the other has a unique best reply against which the original pure marginal is not optimal. At the unique equilibrium row chooses Top with probability $1/3$ and column chooses Left with probability $1/2$. Indeed, if the column Left probability is $q$, Top and Bottom pay $q$ and $1-q$. If the row Top probability is $p$, Left and Right pay $1-p$ and $2p$. The honest target is $(1/2,2/3)$. It is an exact Nash payoff for every horizon, with no change of strategy. The terminal labels $(1,0),(0,2),(0,1)$ have probabilities $1/2,1/6,1/3$, respectively. Because the expected payoff at each horizon depends only on the initial moves, the first-move products of every sequence of uniform profiles with regret tending to zero converge to this unique mixed equilibrium. This follows also by continuity of one-stage regret on the compact product.

## Exclusion of all auxiliary tables

Write $H^y=m^h(y)$ for the vector of auxiliary independent upper minmaxs at a terminal label $y$, and $H^s=m^h(s)$ at the initial state. The actors may keep both actions at every terminal. The auxiliary stage rewards there may depend arbitrarily on both terminal actions. The cover hypothesis and finite-horizon auxiliary Nash give $(H^y,y)\in Q(y)$, using the joint cooperative payoff polytope for the auxiliary and physical payoff coordinates. From the initial state the planner can choose each terminal with certainty by a pure joint move. Hence $(H^y,y)\in Q(s)$ for every label. For example test each signed direction against its scalar cooperative optimum after that joint move; the fixed first-date reward disappears from the mean.

Suppose a certificate exists. Take a sequence of its implementing calendars at accuracies tending to zero, with the first block length tending to infinity. The endpoint block theorem gives
$$
 \mathbb E\, H^Y\longrightarrow H^s,
$$
where $Y$ is the permanent label chosen on the first date. The public alarm changes play only after a block boundary and therefore leaves the first-date law unchanged. Following a correct or incorrect alarm can never change $Y$. Thus the honest first-move products also belong to the sequence of physical approximate equilibria, and uniqueness gives
$$
 H^s=\tfrac12 H^{(1,0)}+\tfrac16H^{(0,2)}+\tfrac13H^{(0,1)}.
$$
This applies to the fixed-state test independently of which convergent subsequence or off-path prescriptions were used. Other proof schemes need not preserve any auxiliary endpoint prices.

Take a nonempty tight support for $h$ and extend its strictly positive weights by zero to a nonzero vector $w\in\mathbb R^2$. Every $w\cdot H^y$ is at most $w\cdot H^s$ since $(H^y,y)\in Q(s)$. Strict positivity of the three label probabilities forces equality for all three labels. Thus the three auxiliary terminal prices are collinear, possibly identical. Pick a nonzero vector $(c_y)_y$ with $\sum c_y=0$ and $\sum c_yH^y=0$. For sufficiently small $t>0$, adding or subtracting $t c_y$ to the three honest probabilities keeps all probabilities nonnegative and preserves the auxiliary price vector $H^s$. Both resulting joint points lie in $Q(s)$ by convexity. The certificate requires the slice $H=H^s$ to have a single physical projection. Therefore $\sum c_y y=0$, impossible because the three physical labels are affinely independent. This contradiction uses only the honest pinning and the cover, so changing the deviator LP to the reachable-state endpoint test does not remove it.

In an arbitrary one-decision game with $d$ actors, take the pure initial tuples visited by some limiting certified Nash product and define for each tuple the expected joint point $(H,Y)$ of terminal auxiliary minmaxs and physical receipts. Each belongs to $Q(s)$ by scalar cooperative comparison, even for stochastic terminal transitions. If $r$ is the linear rank of the tight-support normals used at the initial state, those points' auxiliary coordinates lie in an affine space of dimension at most $d-r$ by the same positive-weight barycenter argument. On their convex hull the honest slice at this relative-interior barycenter can pin physical payoffs only if every affine dependence among the auxiliary coordinates is a dependence among the physical coordinates. Consequently the physical expected payoff tuples in that product's support have affine dimension at most $d-r$. It suffices to exclude all profiles passing this dimension test to exclude every certificate.

Adding any finite number of players with only one action does not save the example. For such a passive actor its auxiliary upper minmax from the root equals the minimum of its three terminal auxiliary minmaxs, since the other players can choose the initial label deterministically and minimize in each absorbing continuation. Equality with the strictly positive honest average forces all three passive terminal coordinates to be constant. A tight support covering either genuinely strategic actor has a nonzero coefficient on the two strategic coordinates. After subtracting the constant passive coordinates the same collinearity contradiction applies. Enlarging the public state or permitting a separate finite strategic prefix before applying the certificate changes the construction. A one-date prefix, followed by the true terminal labels, suffices to solve this example directly.

The [Cantor payoff game](quitting-game-cantor-payoffs.md) and [two-clock payoff game](nonsemialgebraic-equilibrium-payoff-set.md) give complementary obstructions for specified targets. On the rational two-clock section over $1<x<3$, any sound fixed rational real-algebraic certificate format admits at most finitely many abscissae. Its projected set is semialgebraic over the rationals and all entries of a finite such set are algebraic, even when the witnesses may themselves be arbitrary reals. The equilibrium prescribed by the explicit two-clock path with initial section coordinate $x=e$ is one excluded specified payoff. The finite completely mixed game above instead excludes the only possible free-existence target of the fixed-state scheme. It has an exact uniform equilibrium and does not refute FC #7957. These are paper arguments and require no computational search.
