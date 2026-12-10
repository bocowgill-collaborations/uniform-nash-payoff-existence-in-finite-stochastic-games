# A fixed-point obstruction to payoff potentials in quitting games

Consider a finite ordinary quitting game. Before absorption each player independently chooses wait or quit at each public history. A nonempty quitting coalition $J$ gives the absorbing payoff $r(J)$, paid from that date onward. Center each coordinate at the player's own singleton receipt, so $r_i(\{i\})=0$. Assume the live flow $\ell_i<0$ for each player.

Let $K$ be a compact convex set in a finite-dimensional real space. Each coalition $J$ has a mark $b_J\in K$ and each player has an affine payoff function $L_i$ on $K$, with $L_i(b_J)=r_i(J)$. Write $b_i=b_{\{i\}}$. One choice is the convex hull of the actual payoff vectors, with coordinate payoffs. Another is the probability simplex on the nonempty quitting coalitions, with $b_J$ its corresponding vertex and $L_i(x)=\sum_Jx_Jr_i(J)$. In the simplex description the payoff floors below constrain these expectations, not the individual mark probabilities. Put

$$
P=\{x\in K:L_i(x)\ge0\text{ for all }i\},\qquad
D=\{x\in P:L_i(x)=0\text{ for some }i\}.
$$

Let $\Phi$ be continuously differentiable on a relative neighborhood of $K$. The proposed strict diffuse comparison, oriented toward the singleton terminal mark, is

$$
 D\Phi(x)[b_i-x]>0\qquad (x\in P,\ L_i(x)=0). \tag{1}
$$

This is the backward payoff direction. A forward-decreasing potential has this orientation. The theorem concerns certificates imposing (1) on all the indicated floor faces. A certificate defined only on a smaller attainable set requires a separate argument that the constructions below stay in that set.

## The theorem

Suppose (1) holds. Then either there is a stationary profile with positive absorption hazard giving an ordinary uniform Nash equilibrium payoff, or the following statements both hold.

1. $D$ is nonempty. For every maximizer $m$ of $\Phi$ on $D$, there are $v\in D$, probabilities $\alpha_i$ supported on $\{i:L_i(v)=0\}$, and $\lambda>0$ such that

   $$
   \sum_i\alpha_i b_i-v=\lambda(v-m),\qquad D\Phi(v)[m-v]<0.
   $$

2. Along the chord in $P$ from $v$ to $m$, $\Phi$ initially falls strictly below $\Phi(v)$ and ends at $\Phi(m)\ge\Phi(v)$. Thus a potential quasiconcave on $P$ and satisfying (1) suffices to imply the stationary alternative. This includes affine and concave potentials.

Here a stationary profile giving a uniform equilibrium payoff means a single profile has vanishing regret as the horizon increases and its payoffs converge. A mixed strategy uses independent randomization. The comparison covers all unilateral behavioral deviations. No hypothesis about a potential's change at a finite-hazard step is needed. In a proposed strict monotonicity proof of nonexistence, a true positive-hazard stationary profile would itself give a constant continuation with positive exit probability.

## An auxiliary game with a prescribed continuation

For a continuous $T:K\to K$ and $0<\delta<1$, fix trial quit probabilities $p=(p_i)$ and a continuation mark $x$. If some players quit, award their coalition's mark. If all wait, award $(1-\delta)x+\delta T(x)$. Write $F_\delta(p,x)$ for this one-stage expected mark. Let $u_i(a;p_{-i},x)$ be the corresponding expected $L_i$ for player $i$'s pure action $a$. There is a pair $(p,x)$ with

$$
x=F_\delta(p,x),\qquad p_i\text{ supported on best replies to }(p_{-i},x).
$$

Indeed, take the product of the mixed-action simplexes and $K$. The correspondence returning the product of each player's best-reply simplex and the singleton $\{F_\delta(p,x)\}$ has nonempty compact convex values and closed graph by continuity. Kakutani's fixed-point theorem applies. These auxiliary games use an imposed all-wait continuation. The physical no-quit flow enters when interpreting a positive-hazard limit.

Take a convergent subsequence as $\delta\downarrow0$ and call its limit $(p^*,v)$. Write $h=1-\prod_i(1-p_i)$ along the sequence. If $h\to h^*>0$, the limit is a one-stage Nash profile with all-wait continuation $v$. Its fixed-point relation gives $v$ equal to the expected terminal mark of repeating $p^*$. To see unilateral optimality, first take any player with a positive rival hazard. At each surviving history the best-reply comparison bounds the expected payoff upon quitting or after paying $L_i(v)$ on survival by $L_i(v)$. Iterate this bound. Against every behavioral deviation absorption is dominated in time by a geometric random variable with the rival hazard, so the residual term vanishes. Under the same bound, expected horizon averages and terminal evaluations differ by at most a constant times $1/N$, uniformly in this player's deviations. If instead $i$ is the unique player with a positive hazard, its honest terminal value is zero. Every deviation earns only its nonpositive live flow or absorbing receipt zero. Its honest horizon payoff differs from zero by $O(1/N)$ by geometric absorption under the honest profile. These cases give one common threshold for every player and every sufficiently large horizon. Each absorbing initial state pays its fixed payoff. Delaying absorbing payments by one bounded stage only changes these horizon bounds by $O(1/N)$.

Suppose $T$ has no fixed point in $P$ and $h\to0$. All $p_i$ then tend to zero. An immediate quit has payoff tending to the centered solo payoff zero. Optimality gives $L_i(v)\ge0$ for every $i$. If $h=0$ infinitely often then $x=T(x)$ on those trials and $v=T(v)\in P$, impossible. On the remaining subsequence set $\lambda_\delta=\delta(1-h)/h$. Let $B(p)$ be the honest expected mark conditional on someone quitting. The exact mark equation is

$$
 B(p)-x=\lambda_\delta(x-T(x)). \tag{2}
$$

If $\lambda_\delta$ diverged on a subsequence, boundedness of its left side would give $v=T(v)\in P$. Hence pass to a further subsequence with $\lambda_\delta\to\lambda<\infty$ and $p_i/\sum_jp_j\to\alpha_i$. Independence and finiteness give $h/(\sum_j p_j)\to1$ and conditional probability of multiple quitting $O(\sum_j p_j)$. Thus $B(p)\to\sum_i\alpha_i b_i$. For $\alpha_i>0$, that player's positive quit probability for all large indices implies its expected trial payoff equals its immediate quit payoff. Hence $L_i(v)=0$. We obtain $v\in D$ and

$$
 \sum_i\alpha_i b_i-v=\lambda(v-T(v)). \tag{3}
$$

By (1) the derivative in the left-hand direction is strictly positive, so $\lambda>0$. In particular if $D\Phi(x)[T(x)-x]\ge0$ on $D$, this regime is impossible and the positive-hazard stationary alternative follows. For a nonempty $D$ there is a common $c>0$ bounding the strictly positive derivatives in (1) below, by compactness and the finite set of players. With a constant $T=a\notin P$, (3) gives $D\Phi(v)[a-v]\le -c/\lambda$.

## Sending the artificial mark back to a boundary maximizer

If some $b_i\in P$, condition (1) fails at $x=b_i$. Thus, under (1), each $b_i$ lies outside $P$. If $D$ is empty, choose $T=b_i$. The small-hazard regime above would produce $v\in D$, so the stationary alternative holds. Otherwise fix a maximizer $m$ of $\Phi$ on $D$ and $i$ with $L_i(m)=0$. The marks $a_t=(1-t)m+tb_i$ satisfy $L_i(a_t)=0$ and $\Phi(a_t)>\Phi(m)$ for all sufficiently small positive $t$ by (1). Consequently $a_t\notin P$.

Assume the stationary alternative fails. For each such $t$, apply (3) with constant $T=a_t$ to obtain $v_t,\alpha_t,\lambda_t$. Write $M=\operatorname{diam}K>0$ and $C=\max_K\|D\Phi\|$. Then

$$
 \|a_t-v_t\|\le M/\lambda_t,\qquad
 D\Phi(v_t)[a_t-v_t]\le -c/\lambda_t,\qquad
 \lambda_t\ge c/(CM)>0.
$$

The sequence $\lambda_t$ cannot diverge along $t\downarrow0$. Otherwise uniform continuity of the derivative on $K$ and the first bound give

$$
 \Phi(a_t)-\Phi(v_t)\le -c/\lambda_t+o(1/\lambda_t)<0,
$$

whereas $\Phi(a_t)>\Phi(m)\ge\Phi(v_t)$. Taking a convergent subsequence gives the first assertion, including its strictly negative derivative. The second follows because a quasiconcave function on the convex set $P$ is at least $\min(\Phi(v),\Phi(m))=\Phi(v)$ along the whole chord. For a twice differentiable potential, Taylor's formula also forces some strictly positive second directional derivative on that chord.

## A quadratic with one saddle passes every constant-seed test

Use the four-player [partner singleton table](partner-all-discount-rates.md). Players form two pairs. In its symmetric matrix $A$ a solo quitter earns zero, its partner earns four, and the two other players earn minus one. Let $K=\Delta_4$ in singleton coordinates, let $b_i=e_i$, and let $L(y)=Ay$. This mark space admits every completion whose collision rewards lie in the convex hull of the four singleton rewards. For example, one may give every collision the first singleton's mark. The completion in this example has a stationary all-quit equilibrium.

The function $\Phi(y)=-y^\top A y$ satisfies (1). Direct multiplication gives the entries of $A^{-1}$ as $1/24$ on the diagonal, $7/24$ for partners and $1/12$ for outsiders. Since $\sum (Ay)_i=2$, every $y\in P$ is strictly positive and $y^\top A y>0$. On the active floor $(Ay)_i=0$ the derivative toward $e_i$ equals $2 y^\top A y>0$. On the tangent space $\sum y_i=0$, the opposite-pair-total direction has eigenvalue $6$ for $A$ and the two within-pair contrast directions have eigenvalue $-4$. The unique affine critical point of $\Phi$ is the uniform vector. It is in the relative interior of $P$ and has one negative Hessian eigenvalue. Thus there is precisely one interior critical point, an index-one saddle.

In payoff coordinates $w=Ay$, $P$ is the entire simplex $w\ge0,\ \sum w_i=2$, and $\Phi=-w^\top A^{-1}w$. All off-diagonal entries of $A^{-1}$ exceed its common diagonal entry, so the boundary maxima are precisely $m=2e_j$. At any other vertex $2e_k$ the derivative toward $m$ is $-8((A^{-1})_{kj}-1/24)<0$.

In fact the full relation (3) is feasible for *every* constant seed $a\in K$. In singleton coordinates pick $k$ maximizing $a_k$ and take $b=A^{-1}(2e_k)$. Then $b_k=1/12$, its partner coordinate is $7/12$, and its other coordinates are $1/6$. For $t=12a_k\ge3$, set $z=tb-a$. We have $z_k=0$, $z_j\ge 2a_k-a_j>0$ for $j\ne k$, and $\sum z_j=t-1$. The choice

$$
 v=b,\qquad \alpha=z/(t-1),\qquad \lambda=1/(t-1)
$$

satisfies (3) and $\alpha$ is supported precisely on the zero floors of $v$. The diffuse comparisons, the internal chord obstruction and all constant-seed balances therefore allow a single saddle. This does not test strict monotonicity on the collision steps. Those steps depend on actual coalition rewards.

## The index obstruction for a state-dependent continuation

For the same partner simplex, even a continuous state-dependent $T$ cannot simultaneously avoid fixed points in $P$ and have $D\Phi(y)[T(y)-y]\ge0$ on $D$. Indeed $P$ is a full tetrahedron, $D=\partial P$, and $u=(1/4,1/4,1/4,1/4)$ lies in its interior. In the tangent space $H=\{x:\sum_i x_i=0\}$, the gradient is $g(y)=-2A(y-u)$. It vanishes only at $u$. Put $f(y)=T(y)-y$. If $f$ has no boundary zero, the straight homotopy $(1-s)f+sg$ avoids zero on $\partial P$. At $s=0$ this follows from the assumption, and for $s>0$ its scalar product with $g(y)$ is positive. Therefore the Brouwer degree of $f$ on the interior of $P$ at zero equals the degree of $g$, namely $\operatorname{sign}\det(-2A|_H)=-1$. That degree forces a zero of $f$ in the interior of $P$. Equivalently, $g/\|g\|$ is a homeomorphism from the boundary tetrahedron to the unit sphere. Via the displayed homotopy, a zero-free extension of $f$ would give a ball extension of this homeomorphism, contradicting the no-retraction theorem.

More generally, suppose $P$ is full-dimensional in the affine hull of $K$, lies in its relative interior, and $D=\partial P$. A continuous nonvanishing extension $G:P\to H$ of the tangential gradient $\nabla\Phi|_D$ gives an admissible $T$ and hence the stationary alternative. To see this, let $\pi_P$ be Euclidean projection onto $P$ and take $T(x)=\pi_P(x)+\varepsilon G(\pi_P(x))$. Compact containment and boundedness of $G$ give $T(K)\subset K$ for sufficiently small $\varepsilon>0$. On $P$ this map has no fixed point, and on $D$ its displacement has strictly positive scalar product with the gradient. Conversely, any eligible $T$ yields a nonvanishing field on $P$ whose boundary restriction is homotopic through nonvanishing fields to the same gradient by the preceding argument. A single nondegenerate interior critical point, with no other interior critical point, already has nonzero degree. The degree obstruction explains why passing to a scalar-payoff-dependent choice of the artificial mark does not remove the partner saddle.

## The degree must equal one

Under the preceding full-dimensionality and compact-containment hypotheses, let $d=\dim K\ge1$ and use the tangential gradient $g=\nabla\Phi$. If (1) holds and the physical game has no positive-hazard stationary uniform equilibrium, then

$$
              \deg(-g,\operatorname{int}P,0)=1. \tag{4}
$$

In particular, if there is just one interior critical point and it is nondegenerate with $k$ negative Hessian eigenvalues, the physical stationary alternative holds whenever $d+k$ is odd. This excludes a single index-one saddle in even dimension. The partner tetrahedron has $d=3,k=1$ and has degree $+1$ for the negative gradient. For finitely many nondegenerate critical points, (4) requires the sum of their signs $(-1)^{d+k}$ to equal one.

**Proof.** On $K$ let $T(x)=\pi_P(x)+\varepsilon g(\pi_P(x))$ with $\varepsilon>0$ small enough to stay in $K$. On $P$, its fixed points are the critical set $S$ of $\Phi$, which is compactly contained in $\operatorname{int}P$ because (1) makes $g$ nonzero on $D$. The boundary derivative $D\Phi(v)[T(v)-v]=\varepsilon\|g(v)\|^2$ is strictly positive. Each point in $S$ has strictly positive $L_i$ for every $i$, since $D=\partial P$.

For each $\delta$ use the following continuous self-map $G_\delta$ on $[0,1]^n\times K$. Set its mark coordinate equal to $F_\delta(p,x)$. In its $i$th probability coordinate set

$$
 p_i'=\min\{1,\max\{0,p_i+u_i(Q;p_{-i},x)-u_i(W;p_{-i},x)\}\}.
$$

A profile coordinate is fixed exactly when the actions in its support are best replies. Suppose there were auxiliary fixed points with $p\ne0$ along a sequence $\delta\downarrow0$. A positive limiting hazard would give a physical stationary equilibrium as before. For vanishing hazard, take a limiting normalized quit distribution $\alpha$. The immediate-quit inequalities give $v\in P$, and every $i$ with $\alpha_i>0$ has $L_i(v)=0$ because quitting has positive weight in the approximants. Thus $v\in D$ before imposing any bound on $\lambda_\delta$. Since $T(v)\ne v$ there, (2) bounds $\lambda_\delta$, and applying $D\Phi(v)$ to (3) gives a contradiction. Consequently, for all sufficiently small $\delta$, every fixed point has $p=0$. At $p=0$ the mark equation requires $x=T(x)$, and optimality for wait requires $L_i(x)\ge0$ for all $i$. Conversely every $x\in S$ satisfies these conditions. The full set of fixed points is exactly $\{0\}\times S$. It is nonempty by Brouwer.

Identify the affine hull of $K$ with $\mathbb R^d$. Extend $G_\delta$ to $\widetilde G_\delta$ on $\mathbb R^{n+d}$ by first projecting to $[0,1]^n\times K$. Its image is bounded and lies in that product. On a ball centered at zero with radius strictly larger than the norms of all image points, $z\mapsto z-s\widetilde G_\delta(z)$ has no boundary zero for $0\le s\le1$. Hence $\deg(I-\widetilde G_\delta,\mathrm{ball},0)=1$. Every zero is already in the product and is one of the fixed points just identified.

Fix such a small $\delta$. At each $(0,x)$ with $x\in S$, the pure-action difference for player $i$ is $0-L_i(x)<0$. By compactness and continuity choose an open neighborhood $E$ of $S$ with $\overline E\subset\operatorname{int}P$ and an $r>0$ such that the probability output coordinates of $\widetilde G_\delta$ vanish on $[-r,r]^n\times\overline E$. On this neighborhood the first $n$ components of $I-\widetilde G_\delta$ equal $p$. In the mark output replace the clipped vector $\pi_{[0,1]^n}(p)$ by $s\pi_{[0,1]^n}(p)$ for $s$ decreasing from one to zero. A zero during this homotopy still requires $p=0$, where the mark output is always $(1-\delta)x+\delta T(x)$. Therefore the homotopy has no zero on the boundary of $(-r,r)^n\times E$. Excision, homotopy invariance and the product property of Brouwer degree now give

$$
 1=\deg(\delta(I-T),E,0)=\deg(-\delta\varepsilon g,E,0)
   =\deg(-g,\operatorname{int}P,0).
$$

This proves (4). The Morse-index consequence follows from the local sign of the determinant of the negative Hessian.

**Boundary version for arbitrary $K$.** For any compact convex mark set, use its Euclidean projection $\pi_K$ and instead put $T(x)=\pi_K(x+\varepsilon g(x))$, $\varepsilon>0$. The projection inequality gives $g(x)\cdot(T(x)-x)\ge \|T(x)-x\|^2/\varepsilon$. On $D$, (1) gives a feasible direction $b_i-x$ with positive scalar product, so the projection inequality also rules out $T(x)=x$ there. Thus $T$ is strictly uphill on $D$ without any containment assumption. Write $S=\{x\in P:T(x)=x\}$. It is compact and every point of $S$ has all payoff floors strictly positive. It may contain constrained critical points on $\partial K$.

If there is no positive-hazard stationary equilibrium, the auxiliary small-hazard contradiction and total-degree argument above go through. For the excision choose $E$ in the entire affine hull surrounding $S$, small enough that $\pi_K(\overline E)$ has strictly positive payoff floors and the strictly optimal waiting estimates hold near $\{0\}\times\overline E$. All fixed points in $E$ of $x\mapsto T(\pi_K x)$ belong to $S$, because such a point lies in $K$. The resulting mark map after removing the probability coordinates is $x\mapsto(1-\delta)\pi_K(x)+\delta T(\pi_K(x))$. As $\delta$ increases to one its fixed points in $\overline E$ remain precisely $S$: a fixed point lies in $K$ and must satisfy $x=T(x)$. Homotopy invariance then gives

$$
             \deg(I-T\circ\pi_K,E,0)=1.
$$

This counts the constrained fixed points as well as interior critical points. Treating a strictly individually rational boundary-of-$K$ maximum as an unconstrained Morse saddle would give the wrong index computation.

## Relation to the singleton complementarity degree

In fact the relative index just computed equals a previously used invariant for *every* game satisfying (1), including games with stationary exits. Let $A_{ij}=L_i(b_j)$ and let $F_A(t)=At^+-t^-$, where the negative part has nonnegative entries. This is the convention in the [local degree argument](planar-local-index.md) and [physical absorption index](multistate-absorption-index.md). Condition (1) implies $F_A^{-1}(0)=\{0\}$, the $R_0$ property. Indeed, a nonzero complementary $z\ge0$, $Az\ge0$, $z_i(Az)_i=0$ would give $v=\sum z_i b_i/\sum z_i\in P$. The directions $b_i-v$ average to zero over positive weights, yet each has strictly positive derivative by (1). Let $d(A)$ be the Brouwer degree of $F_A$ at zero. Positive homogeneity makes $F_A$ proper.

**The boundary chord.** If $d(A)\ne0$, $F_A$ is onto. For any $a\in K\setminus P$ use the target $-L(a)$ to obtain $z,w\ge0$ with $w=L(a)+Az$ and $z_iw_i=0$. Necessarily $z\ne0$. Let $s=\sum z_i$, $v=(a+\sum z_i b_i)/(1+s)$, $\alpha=z/s$ and $\lambda=1/s$. Then $L(v)=w/(1+s)$ and these vectors give (3). Thus the dipping chord at *every* boundary maximizer is necessary whenever $d(A)\ne0$, even if the game already has a physical stationary exit. If $D$ were empty, choosing $a=b_i\notin P$ would give a contradiction. It follows that (1) and quasiconcavity on $P$ imply $d(A)=0$.

**Identification of the relative index.** Write $T$ for the projected ascent map in the boundary version. Its strictly individually rational fixed-point index is $d(A)$. To prove this, isolate the zero-hazard fixed points using a small probability cube around zero and a bounded open ball containing $K$ in its interior in the mark coordinates. At $\delta=0$, a sequence of physical fixed points with positive hazards tending to zero would have marks equal to the conditional exit marks $B(p)$. The normalized hazard argument gives a nonzero homogeneous complementary solution, contradicting $R_0$. We can therefore choose the cube small enough that at $\delta=0$ the only fixed points in its closure have $p=0$. Interpolate $T$ to any constant mark $a\in K$ in the auxiliary map. Compactness, uniformity in the interpolation parameter and continuity at $\delta=0$ ensure there are no zeros on this neighborhood's boundary for sufficiently small positive $\delta$. Hence its degree is constant through the interpolation. At the projected ascent endpoint the same compactness and (3) rule out $p\ne0$ fixed points *within the chosen neighborhood*. The local computation in the boundary version then gives $\deg(I-T\circ\pi_K,E,0)$, irrespective of possible stationary roots outside the neighborhood.

At the constant endpoint put $D_\delta(p)=h+\delta(1-h)>0$ and write $m_\delta(p)$ for the unique fixed mark at that $p$. Uniqueness follows because $F_\delta(p,x)=m_\delta(p)+(1-D_\delta(p))(x-m_\delta(p))$ for $x\in K$. One may homotope the mark output to $m_\delta(p)$ along this affine line, and then evaluate the probability updates at $m_\delta(p)$ throughout. During the first homotopy a fixed mark belongs to $K$ and equals $m_\delta(p)$. This also makes the second homotopy preserve all zeros. Once the probability updates depend only on $p$, the mark output $m_\delta(p)$ can be homotoped to any fixed mark, since it always lies in the interior of the enclosing ball. The product property leaves the index of the probability update alone.

For player $i$ write $h_i$ for the rival hazard, $Q_i$ for the payoff upon an immediate quit, and $C_i$ for the unconditional payoff contribution when waiting and at least one rival quits. Let $W_i$ denote this player's one-stage wait payoff at the fixed auxiliary mark. Honest mixing gives $L_i(m_\delta)=p_iQ_i+(1-p_i)W_i$. Inserting this into the wait recursion gives

$$
 W_i-Q_i=G_i^\delta(p)/D_\delta(p),\qquad
 G_i^\delta=C_i-h_iQ_i-\delta(1-h_i)(Q_i-L_i(a)).
$$

The probability update is the cube projection of $p-G^\delta(p)/D_\delta(p)$. Interpolate the positive scalar $1/D_\delta(p)$ to one. Its size has no effect on the best-reply condition at any fixed point. Send $\delta$ to zero, using uniform convergence of $G^\delta$ and isolation of the origin. Centering the own solo payoff gives $G^0(p)=Ap+O(\|p\|^2)$. On the small probability cube, the resulting index therefore equals the local degree of the homogeneous map

$$
        q\longmapsto q-\Pi_+\big(\Pi_+q-A\Pi_+q\big),\qquad \Pi_+q=q^+.
$$

This replacement is valid because the homogeneous map has isolated zero by $R_0$ and hence dominates the quadratic error on a sufficiently small sphere. In the homogeneous map replace the inner $\Pi_+q$ by $q$ by linear interpolation. Every zero still has $q\ge0$, so this change introduces no nonzero zero. Scale $A$ continuously to $\kappa A$ for a positive $\kappa$ with $B=I-\kappa A$ invertible. The homogeneous complementarity solutions stay the same throughout. Conjugating $q\mapsto q-\Pi_+(Bq)$ by $B$ gives $y\mapsto y-B\Pi_+(y)=\kappa A y^+-y^-$. Conjugacy preserves degree, and scaling $\kappa$ back to one in this last map preserves its isolated zero. This proves the asserted equality with $d(A)$. The relative index provides a payoff-space way to compute the earlier obstruction.

**An explicit specialization.** If $A^{-1}$ exists and has all entries strictly positive, $A$ is $R_0$: $Az=w\ge0$ with $w\ne0$ forces $z=A^{-1}w>0$, incompatible with complementarity, while $w=0$ gives $z=0$. The inverse image of any strictly positive $d$ under $F_A$ is the unique regular point $A^{-1}d>0$, since $Az=d+w$ forces $z>0$ and then $w=0$. Thus $d(A)=\operatorname{sign}\det A$. For negative determinant, the [physical degree theorem](square-quitting-atoms.md) already supplies a positive-hazard stationary root for arbitrary collision payoffs. Under strictly negative centered live payoffs the earlier deviation argument gives the uniform Nash property for this same profile. For four players receiving zero on their own quit, $-3$ on their partner's solo quit, and $2$ on the other two solos, $A$ has eigenvalues $1,-7,3,3$. Its inverse has diagonal $8/21$, partner entry $1/21$, and outsider entry $2/7$. This example also belongs to the earlier [single harmed recipient class](single-negative-recipients.md). The criterion supplements the [vanishing discounted branch calculation](partner-all-discount-rates.md) with an explicit degree computation. It does not enlarge the prior $R_0$ existence class.

**Scope and next action.** These are paper arguments. No Lean theorem, numerical run, or nonexistence example is claimed. The four-player positive-partner calculation passes the singleton index test and permits a fixed point for every favorable continuation field. A resolution for its remaining collision completions must use finite independent-quitting steps or constraints beyond this index. The degree calculation does not evaluate those steps.
