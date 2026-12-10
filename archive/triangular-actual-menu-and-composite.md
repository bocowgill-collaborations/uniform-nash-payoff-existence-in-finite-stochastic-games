# What a triangular cap region implies about the actual exit menu

For the planar extension of the [segment proof](segment-terminal-ir-uniform.md), three nonparallel affordability constraints already suffice for a local obstruction when one genuine composite exit is present. There is a complementary positive geometric result when the marks lie on the three facet lines.

## A sufficient condition on actual marks

Let the feasible continuation region be a closed triangle. Suppose a probability distribution on a finite list of actual exit marks has mean in the triangle. Assume each mark is either free and feasible, or lies on the line of one of the three facets and is eligible along that entire facet. Eligibility means that its singleton owner receives exactly its payoff at every point on that facet, or that the mark is free of an owner-indifference constraint. Then there exists a stationary feasible mixture or a finite directed cycle of facets with eligible marks.

Indeed a feasible mark is itself a constant solution. An exterior mark of an edge has barycentric vector $-d e_k+(1+d)e_l$ for its endpoints $k,l$ and some $d>0$. Draw the directed edge $k\to l$. In the positive-weight graph any vertex with an outgoing edge must have an incoming edge, since otherwise its barycentric coordinate in the mean is strictly negative. A nonempty finite such graph contains a directed cycle. On a two-cycle mix the opposite exterior marks to reach an interior point of the common edge. On a three-cycle traverse each edge in backward hazard time toward its exterior mark. Each traversal reaches the next vertex in finite time with the owner's indifference throughout. Subdivision gives the [physical rare-attempt schedule](rectangular-convention-planar-index.md) when the eligibility and cap hypotheses are physical. This proof requires no order on the number of marks per facet and permits facets without marks.

The same graph argument applies in any simplex when all exterior marks are beyond an endpoint on an edge and are eligible along that edge. A feasible marked mean alone places no such restriction on a pooled composite.

## A five-player physical game with one composite off the facet lines

Three principals evaluate a label $(x,y)$ by the three coordinates $\ell=(x,y,1-x-y)$. Two other players are donors with identically zero rewards. A principal may wait, use its main quit, or use an extra quit. Each donor may wait or mark. Any principal quit causes certain absorption. The three main solo labels in order are

$$ M_1=(0,11/10),\qquad M_2=(11/10,0),\qquad M_3=(11/10,-1/10). $$

If all principals wait, both donors marking causes certain absorption at $F=(2,-3/2)$, and any other donor combination survives. The physical flow is $-1$ for each principal on every live date. Write $u^0=(2,1,1)$ and set $A_{ij}=\ell_i(M_j)$. Then

$$
 A=\begin{pmatrix}0&11/10&11/10\\11/10&0&-1/10\\-1/10&-1/10&0\end{pmatrix},\qquad
 D=Au^0+\ell(F)=(21/5,3/5,1/5).
$$

Select a directed three-cycle assigning to each target $i$ the extra quit owned by another principal $j(i)$. Its solo vector pays $-D_i$ to the target, $-1/20$ to the owner and $1+D_i+1/20$ to the remaining principal. These three numbers sum to one and specify a planar label. Every multiple-principal quit pays the barycenter $(1/3,1/3)$, except that the three distinct pairs of two extra quitters with the remaining principal waiting are assigned the three triangle vertices.

All five true physical minmax values are zero. A principal may use its main quit immediately, guaranteeing a nonnegative receipt, since every multiple-principal label has three nonnegative coordinates. Its rivals can cap it at zero by always waiting. The true individually rational absorbing polygon is the entire standard triangle, by the three vertex labels. At every safe product all principals wait, and a pure main quit gives its owner exactly zero while the extra gives a strictly negative receipt. Hence the physical one-step caps are zero at every such product. All safe cells have all principals waiting and at least one donor waiting; there is no safe square. An original-game equilibrium exists with all three principals using their main quits and both donors waiting. Any unilateral change leaves at least two main quits, so the terminal prize does not change.

## The tested products are exact

In the [robust ratio construction](robust-ratio-hazard-alternative.md) use $t=\lambda^2$ and $\alpha=\beta=\lambda^3$ for all the principals. The donors, whose coordinate is identically zero, satisfy all binding tests with any marginals. Let each donor mark with probability $\lambda$. Seek probabilities $p_i=t u_i$ on the main quits only, with all remaining probability on waiting. For principal $i$, in the one-rival test replacing $j(i)$'s marginal by its extra quit with probability $t$, set $W_i$ equal to the ratio of the pure main row. This pure action absorbs surely, yielding zero when alone and $1/3$ otherwise. Consequently $W_i=O(t)$ and extends smoothly to $\lambda=0$ as a function of $\lambda,u$ near $u^0$: its numerator is a polynomial and the denominator is $1+\beta$. Let $G_i$ be the centered score of the pure wait row in this same column. It has a smooth extension after division by $t$, with

$$ G_i/t=(Au)_i+\ell_i(F)-D_i+O(t). $$

For clarity, ordinary pure waiting receives the other principals' main singletons with first-order weights $t u_j$, and the paired donor mark contributes $t\ell_i(F)$. Its hazard is $O(t)$, which multiplies $W_i=O(t)$. The designated rival replacement contributes $-t D_i+O(t^2)$. Multiple-principal probabilities are $O(t^2)$, and $\beta W_i=O(t^{5/2})$. Smoothness of the quotient follows by writing the finite products as polynomials in $\lambda$ with smooth rational $W_i$ and vanishing coefficients at orders zero and one. At $\lambda=0$ the three normalized wait scores vanish at $u^0$ and have Jacobian $A$ in $u$, with $\det A=-11/100$. The implicit function theorem gives an exact positive solution $u(\lambda)\to u^0$.

On each incumbent own mixture its main and wait rows both tie at zero in the designated centered column. The ordinary base score is $tD_i+o(t)$ there. Every rival main gives target $i$ at least $-1/10$, while the other rival extra gives the positive leftover coordinate. Hence the designated extra with payoff $-D_i$, where $D_i\ge1/5$, is the unique worst first-order rival change. The main row's contribution to the difference between these columns is $O(t^2)$ because it is played with probability $O(t)$. Forcing either donor to mark changes the incumbent score by $O(t\sqrt t)$, since the other donor marks with probability $\sqrt t$ and original quit prizes do not depend on donors. The extra true-flow column costs only $O(\alpha)$. The prescribed own mixture thus has strictly positive score in every other column for small $t$. The principal's own extra row is strictly negative in the designated column by its pure solo receipt $-1/20$, continuity and $W_i\to0$. Every mixed reply is capped there at zero. This proves exact robust responses for every principal with price $W_i$, hence joint tested products for the same fixed game.

The honest hazard divided by $t$ tends to 5. The retained absorption weights are $2/5,1/5,1/5$ on the three main marks and $1/5$ on the free composite. Their full barycentric mean is $(21/25,3/25,1/25)$, strictly inside the true triangle and strictly above each owner's limiting price.

## The obstruction

Take the linear functional $l(x,y)=x+y/2$. The excess $l(M_i)-l(z)$ has infimum $1/20,1/10,1/20$, respectively, over each owner's allowed facet. Moreover $l(F)-l(z)\ge1/4$ throughout the triangle. Every extra singleton pays its owner strictly below its floor and cannot be indifferent at any feasible price. These statements exhaust all true minimal exit labels at every safe product. A unary donor exit is possible at some safe products and leads to the same $F$. Consequently backward movement toward any positive mixture of eligible actual labels strictly increases $l$. No stationary balance, directed cycle or recurrent diffuse path exists. In infinitesimal log-hazard time, the range of $l$ on the triangle is only 1 while its speed is at least $1/20$, so total admissible hazard time is bounded by 20. Discrete maximal step hazard $\eta<1$ similarly gives survival at least $\exp[-20/(1-\eta)]$ for exact mark steps. The larger [four-principal square example](planar-actual-menu-no-cycle.md) provides another geometry and a different construction of exact prices.

Thus the positive triangular menu result stops precisely when its eligible facet-line representation is lost. Actual simultaneous physical atoms away from the vanishing-hazard products can carry equilibria, as this table illustrates. Independent review checked the limiting equations, true minmax, physical menus, determinant, and separating direction. This is a paper proof. No Lean or numerical solver was run.
