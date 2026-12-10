# A disappearing public deadline at a high rectangle

## Setting and conclusion

There is one live state with zero flow and finitely many actions and absorbing prizes. Write $h(a)$ for the cell hazard and $B(a)$ for its unnormalized vector of expected absorbing receipts. Assume $B_i(a)\ge0$ for each player and pure cell. Write $K=\operatorname{co}\{B(a)/h(a):h(a)>0\}$. Different cells and different actions may have the same conditional mean. Extend $h,B$ multilinearly to products.

In the Hamming graph of safe pure cells, let one connected component be a rectangle $C=\prod_i C_i$, and $X_C=\prod_i\Delta(C_i)$. Other components may have any shape. For $x\in X_C$ a mark is a labeled move $e=(i,d)$ with $d\notin C_i$. Write $\beta_e(x)=h(d,x_{-i})$ and $R_e(x)=B(d,x_{-i})/\beta_e(x)$. Every pure tuple consisting of this move and rival moves in $C$ has positive hazard, or it would be a safe Hamming neighbor in $C$. The finitely many hazards therefore have a common positive lower bound. Set $\rho_i(x)=\max_{e:i(e)=i}R_{e,i}(x)$, with the empty maximum $-\infty$. Suppose $w\in K$ strictly exceeds every finite own cap everywhere on $X_C$. In the nonbinding, unique-high case of [the mixed-component argument](mixed-components-price-index.md) this follows from strictness at one point and continuity on the rectangle.

Use the product of Euclidean simplex projections $F$ with scores
$$
T_{i,d}(x)=h(x)B_i(d,x_{-i})-h(d,x_{-i})B_i(x).
$$
If the physical game has no ordinary uniform payoff, all fixed points of $F$ have zero hazard, as proved below. Each rectangular face $X_C$ is then isolated as a fixed set. Let $I_C$ be its local fixed-point index. No dimension or planarity assumption is needed for the following disjunction.

* If $I_C\ne1$, there are genuinely absorbing stationary equilibria of auxiliary games with a public geometric deadline, approaching $X_C$ as the deadline rate tends to zero. The limiting true absorption share $\mu$ is positive. Their price $z$ equals $(1-\mu)w+\mu r$, with $r$ a mixture of the limiting single-outside-move means. Both $z,w$ cap all the physical unilateral exits at the limiting waiting point $x^0$. A positive-weight mark attains its owner's cap at $z$.
* If $I_C\ne0$, the frozen maximal marks at a fixed waiting product give a Q-matrix on normal owners, unless the homogeneous complementarity system already supplies a physical uniform payoff. The separate step of implementing the resulting sunspot solution, or the public geometric deadline in the first alternative, depends on the available physical signals. A numerical index alone does not supply those signals.

At least one integer test applies to each rectangle. In the planar case [the local planar index theorem](rectangular-convention-planar-index.md) already gives $I_C\le0$ under the no-payoff supposition, so the first test alone suffices. This note proves the index, extraction and mark reduction. The physical simulation of the artificial stopping branch is a separate lemma.

## A positive-hazard fixed point solves the original game

Let $F(x)=x$, $h(x)>0$, $v=B(x)/h(x)\in K$. The Nash projection condition means that all pure scores are at most their row average, zero, with equality on support. Thus $B_i(b,x_{-i})\le h(b,x_{-i})v_i$ for every pure unilateral action. Under an arbitrary behavioral deviation, multiply this inequality at each date by its probability of still being live. Sum over dates to bound the expected terminal receipt accrued through any cutoff by $v_i$ times the probability of absorbing through it, at most $v_i$ since $v_i\ge0$. A bounded-limit argument gives the same bound for the infinite terminal receipt (zero on never absorbing). A finite-horizon average is bounded above in expectation by the same number, since it weights the nonnegative conditional means at each absorption date by a factor between zero and one. A bounded timing discrepancy on the absorption transition costs $O(1/N)$. Honest play absorbs geometrically and the honest average converges to $v$. This is precisely one ordinary profile across all sufficiently large horizons; no punishment or irreducibility of rival play is used.

The compact set of zero-hazard products splits according to the safe component containing its support. The support is a product of finite nonempty sets and its Hamming graph is connected. For each component the corresponding set of products is closed: it is the union of finitely many products of closed simplex faces supported on safe rectangles inside that component. The finitely many sets are disjoint and compact. Thus $X_C$ has a collar disjoint from all the other safe components, including nonrectangular ones. With no positive-hazard fixed point, take this collar as an isolating neighborhood for its fixed-point index.

## Perturbing the ratio score

For $0<\lambda<1$, retain every real absorption. After a survival insert a public forced stop with probability $\lambda$, paying $w$; otherwise remain live. For finite pure or mixed rows use
$$
d=h+\lambda(1-h),\qquad U=B+\lambda(1-h)w,\qquad
T^\lambda_{i,b}(x)=d(x)U_i(b,x_{-i})-d(b,x_{-i})U_i(x).
$$
Then $T^\lambda\to T$ uniformly. Since $d(x)\ge\lambda$, a fixed point of the associated projection is exactly a stationary equilibrium for this auxiliary terminal game: with $z^\lambda=U(x)/d(x)$ the Bellman inequalities hold for every action and the total stopping time has geometric tails under every deviation.

On $X_C$, $z^\lambda=w$, inside scores are zero, and each outsider's score equals $\lambda\beta_e(x)(R_{e,i}(x)-w_i)<0$. Strictness is uniform over the compact face at each fixed $\lambda$. A possibly $\lambda$-dependent smaller collar therefore has all inside scores strictly above all outside scores. The fixed-point index of the face there is $+1$. Indeed homotope the scores to rowwise zero on inside actions and minus one on outside actions. The strict ordering throughout the collar forces all fixed points there to have zero outside mass, and every point of the face is fixed along the homotopy. The constant-score update's global fixed set is exactly this face, and its global index is one by convexity.

On the fixed outer collar for $F$, uniform convergence gives index $I_C$ for every small $\lambda$, by straight-line homotopy of the maps and the positive displacement from fixed points on its relative boundary. If $I_C\ne1$, excision supplies fixed points $x^\lambda$ in the collar outside $X_C$, taking the inner collar smaller if needed. They must have positive true hazard: every safe product in the outer collar lies on $X_C$. For any $\lambda_n\downarrow0$, compactness gives a subsequence converging to a physical ratio fixed point in the closed outer collar; under the no-payoff supposition its only possibilities belong to $X_C$. Write $x^0\in X_C$ for the limit, $h_n=h(x^{\lambda_n})\to0$ and $z_n=z^{\lambda_n}$.

## The missing deadline has positive real absorption mass

Pass to a subsequence with $\mu_n=h_n/d(x^{\lambda_n})\to\mu$, $B(x^{\lambda_n})/h_n\to r\in K$, $z_n\to z=(1-\mu)w+\mu r$. The genuine contribution precedes the artificial stop at the same stage. The normalized row inequalities and support equalities are
$$
B_i(b,x^n_{-i})-h(b,x^n_{-i})z_{n,i}
 +\lambda_n(1-h(b,x^n_{-i}))(w_i-z_{n,i})\ \le0 .
$$
For every outside action, its limiting hazard exceeds the uniform positive lower bound up to equality. Passing to limits gives $R_{e,i}(x^0)\le z_i$, with equality for any fixed label used with positive probability along the entire subsequence. At least one such label exists because honest hazard is positive and the outside menu finite. Thus $z_i=R_{e,i}(x^0)<w_i$ for some player, excluding $\mu=0$.

For a direct accounting of all positive-weight marks set $p_{e,n}=x^n_i(d)$, $P_n=\sum_e p_{e,n}\to0$. Let $\bar x^n\in X_C$ be the product of the players' laws conditioned individually on inside actions. It converges to $x^0$. The probability that two distinct players move outside is $O(P_n^2)$ by independence. The contribution from a sole outside move $e$ to $h_n$ equals $p_{e,n}\beta_e(\bar x^n)+O(p_{e,n} P_n)$, and the corresponding formula for $B(x^n)$ has the additional factor $R_e(\bar x^n)$ in the leading term. Hence $h_n\ge cP_n$ for large $n$. After taking a subsequence the numbers $p_{e,n}\beta_e(\bar x^n)/h_n$ converge to nonnegative $\theta_e$ summing to one and
$$
r=\sum_e\theta_e R_e(x^0),\qquad
\theta_e>0\Longrightarrow R_{e,i(e)}(x^0)=z_{i(e)} .
$$
No distinctness of labels, coordinates or means is used. In particular $z$ is a binding price at this rectangle, even though $w$ is strictly high. At that safe product an opponent profile fixed at $x^0_{-i}$ caps player $i$'s physical minmax by $\max(0,\rho_i(x^0))$, since her continuing actions always remain live and each outside action's terminal receipt obeys the cap. When no outside action exists, the same opponents cap her at zero. Therefore $z$ covers all true minmax values, and $w$ does as well under the current high and nonnegative-payoff assumptions. This is what permits punishing an unsupported departure inside a sampling protocol at either branch price.

## Exact reduction to the matrix on maximal marks

At any frozen $x\in X_C$ use the full labeled matrix $A_{ef}=R_{f,i(e)}(x)-R_{e,i(e)}(x)$. A nonzero homogeneous complementary solution $t\ge0,\ At\ge0,\ t_e(At)_e=0$ normalizes to a physical mixture over single exits. Its mean covers all caps, and its supported owners are tied. The rare-trial calendar and supported-wait score tests of [the physical implementation](rectangular-convention-planar-index.md) apply without a planar hypothesis. Players without a mark have minmax zero and nonnegative continuation means. Thus absence of a physical payoff implies absence of a nonzero homogeneous solution at every $x$.

The same source proves, using the first-order outside normal field and the uniform homogeneous lower bound, that $I_C$ equals the degree of $u\mapsto u-u^++A u^+$ at zero. This part of its proof precedes and does not use the planar count; other safe components are outside the collar. Positive row and column hazard scalings do not change that degree. If $I_C\ne0$, this positively homogeneous proper map is onto: its norm on the unit sphere has positive lower bound, so on a ball of sufficiently large radius subtracting any fixed target preserves its nonzero degree. For any prescribed offset $q$ the resulting preimage of $-q$ yields $t\ge0,q+At\ge0,t_e(q+At)_e=0$.

For each player $i$ with a mark choose any maximal $e_i$ and write $S_i=R_{e_i,i}(x)$. Given an arbitrary owner offset $q_i$, supply the full labeled problem with this offset on $e_i$ and $q_i+1$ on every other $i$-mark. At any solution of mass $U=\sum_e t_e$, the full slack of an unselected $i$-mark exceeds the selected mark's slack by $1+U(S_i-R_{e,i})>0$. Thus only the selected mark can carry mass, including when several marks tie. The selected-owner matrix $A^*_{ij}=R_{e_j,i}-S_i$ is a Q-matrix. A homogeneous complementary solution for $A^*$ would extend to all marks by zero, since unselected slack then exceeds or equals the selected slack by $U(S_i-R_{e,i})$.

Delete owners in rounds for whom all *other* remaining columns in their row of $A^*$ are strictly positive. A Q-matrix property survives on the residual set $J$: to solve an arbitrary offset there, give removed owners offset one, and apply the original Q property. On each successive deletion round its removed rows have positive slack, hence zero mass, since all remaining entries are nonnegative and all earlier removed masses vanish. A homogeneous solution on $J$ would extend by zero as deleted rows value every surviving column positively. If everyone is deleted, a last-round column is nonnegative in all rows and has its own zero diagonal, already giving a homogeneous solution. The core is therefore nonempty, and it has at least two players. This produces precisely a Q-matrix on the normal core without an unproved arbitrary-offset assumption for tied labels. The corresponding separate sunspot construction is in [Solan and Solan, Theorem 2.11(2)](https://arxiv.org/pdf/1707.02598).

The finite strong simulation of a prescribed stopping probability from two nontrivial stationary action laws is [Solan, Solan and Solan, Theorem 2.6](https://www.math.tau.ac.il/~eilons/JointlyPublished.pdf). The ordinary equilibrium conclusion from an index-one component still requires checking the physical simulation *and incentives during it*, or a different way of implementing the sunspot continuation. The index and positive-share argument above are paper proofs only.
