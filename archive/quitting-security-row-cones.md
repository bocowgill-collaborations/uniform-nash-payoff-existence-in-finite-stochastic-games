# Restrictions on joint quitting rewards from the physical upper minmax

Normalize $r_i(\{i\})=0$, and suppose the physical upper minmax of each player at the live state is nonnegative. Put $A_{ij}=r_i(\{j\})$, $B_{ij}=r_i(\{i,j\})$ and $D_{ij}=B_{ij}-A_{ij}$ for $j\ne i$, with zero diagonals.

## Necessary first-order comparisons

Fix a player and let the rivals repeat a stationary product with odds $\kappa t_j$ for quitting, where $t\ge0$ and some $t_j>0$ for $j\ne i$. A player who waits forever earns the conditional receipt upon rival absorption, denoted $A(p)$, and one who quits immediately earns $U(p)$. Every behavioral response has expected terminal reward between these two endpoint values. Until absorption, the only public live history is unanimous continuation, hence a pure response can only specify its first quitting date; each such date yields a convex combination of the two endpoints. A behavioral response randomizes these dates independently of the rivals' hazards. The expected number of transient dates is bounded by the reciprocal of the fixed per-date rival hazard, uniformly in the response. Thus finite-horizon best-response averages also have limiting upper bound $\max(A(p),U(p))$. In particular this maximum is nonnegative. [Stationary minmax comparison](nonabsorption-payoffs.md)

If $(At)_i<0$, then $A(p)\to (At)_i/\sum_{j\ne i}t_j<0$ as $\kappa\downarrow0$, so $U(p)\ge0$ for all sufficiently small positive $\kappa$. Its numerator in odds coordinates is $\kappa(Bt)_i+O(\kappa^2)$, using the zero own-solo reward. Consequently $(Bt)_i\ge0$ and $(Dt)_i\ge-(At)_i>0$.

This yields a simultaneous restriction across every rival in each row containing a negative entry. For such a row pick a direction $t^0\ge0$ with $(At^0)_i<0$. Applying the implication to $t+\delta t^0$ and sending $\delta\downarrow0$ proves $(Bt)_i\ge0$ whenever $t\ge0,\ (At)_i\le0$. The dual cone of these finitely many linear inequalities gives a scalar $\lambda_i\ge0$ with
$$
             B_{ij}+\lambda_i A_{ij}\ge0\qquad \text{for every } j\ne i .
$$
One can also see the multiplier directly. A positive $A_{ij}$ gives a lower bound $-B_{ij}/A_{ij}$, a negative one an upper bound, and a zero one requires $B_{ij}\ge0$. Testing a combination of one positive and one negative direction on the boundary proves that the lower bounds do not exceed any upper bound; the upper bounds are nonnegative.

The same argument applies at any neutral product of the rivals. In probability coordinates let $F(p)=E[r_i(J)1_{J\ne\varnothing}]$, setting the summand to zero at the empty coalition, and $G(p)=E[r_i(J\cup\{i\})]$ for their independently randomized set $J$. The negative sets of these two multilinear functions are disjoint by the stationary comparison. At a point where both vanish, every cube-tangent direction $d$ with $d\cdot\nabla F<0$ consequently has $d\cdot\nabla G\ge0$. If there exists such a strictly descending direction, adding a small multiple of it extends the halfspace implication to weak decrease, and cone duality supplies a single $\lambda\ge0$ with $d\cdot(\nabla G+\lambda\nabla F)\ge0$ on the full tangent cone. At an interior transverse common zero the two gradients are oppositely proportional, allowing a zero proportionality constant.

## Semimonotonicity and the failure of price attainment

If $A$ is semimonotone, every nonzero $t\ge0$ has an active $i$ with $(At)_i\ge0$. Each principal submatrix has the same property. The cube regularization in [the continuation-selection note](continuation-selection.md) proves projectively normalized complementarity for every offset of every principal submatrix. This is exactly Definition 5.2 in the published version, and Theorem 5.4 furnishes a continuous equilibrium. The arXiv version numbers the result 5.2. [Published Definitions 5.1–5.2 and Theorem 5.4](https://link.springer.com/article/10.1007/s10107-022-01807-6) · [arXiv Theorem 5.2](https://arxiv.org/pdf/2012.04369)

When semimonotonicity fails, there is a support $S$ and $t_i>0$ there with $(At)_i<0$ and $(Dt)_i>0$ for every $i\in S$. In an atom at odds $\kappa t$, indifference of all these movers forces the following unanimous-continuation payment in each active coordinate:
$$
 v_i=\sum_{\varnothing\ne J\subseteq S\setminus\{i\}}
       \kappa^{|J|}\left(\prod_{j\in J}t_j\right)
       \bigl[r_i(J\cup\{i\})-r_i(J)\bigr]
       =\kappa(Dt)_i+O(\kappa^2).
$$
This is a computation of required continuation rewards; those rewards may be unavailable. For two players take $r(1)=(0,-1),r(2)=(-1,0),r(12)=(0,0)$ and perpetual continuation $(-1,-1)$. Both minmaxs are zero, because immediate quitting secures zero and all rewards are nonpositive. Both players must lie in every strict witness. Its induced prices are exactly $(\kappa t_2,\kappa t_1)>0$, whereas every coordinate of every physical payoff is nonpositive. Even convexifying all physical outcomes cannot realize those prices. The pure pair-quit outcome is an equilibrium. Adding a third player with zero rewards and zero singleton column can make the full matrix projective-Q, while the bad two-player principal submatrix and the unattainable active prices persist. Take the first two players' rewards at every coalition involving the third to be zero. The homogeneous third column solves every full-matrix offset, and row three cannot enter a strict witness.

For a mutual-negative pair, each member's own pair reward is nonnegative by the row restriction. Thus the pair is a pure stopping equilibrium in the restricted two-player game. It extends to the full game immediately if each outsider receives at least its joining payoff when that pair quits. Without start-state comparisons for outsiders or a feasible vector of simultaneous indifference prices, the first-order inequalities do not give an equilibrium for a general quitting game.
