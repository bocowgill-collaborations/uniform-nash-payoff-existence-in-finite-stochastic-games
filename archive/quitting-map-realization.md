# Realizing a local price iteration in an ordinary quitting game

Consider one live state, $n$ players and two actions, Wait and Quit. A nonempty set $J$ quitting first receives the permanent vector $r(J)$, with $s_i=r_i(\{i\})$. Normalizing the quitting-date convention changes physical average comparisons by at most one date. Give unanimous waiting in the one-stage game the fallback payoff $w$. Write $p_i$ for the quit probability, $x_i=p_i/(1-p_i)$ for its finite odds, and $R_i=\prod_{j\ne i}(1-p_j)$. A fully mixed one-stage equilibrium satisfies
$$
 w_i=B_i(x)=s_i+\sum_{\emptyset\ne T\subseteq -i}
       [r_i(T+i)-r_i(T)]\prod_{j\in T}x_j.
$$
The preceding honest payoff at such an equilibrium is the payoff from a certain own quit,
$$
 Q_i(p)=\sum_{T\subseteq-i} r_i(T+i)
       \prod_{j\in T}p_j\prod_{j\notin T+i}(1-p_j).
$$
These follow by comparing Quit and Wait. Their payoff difference is $R_i(B_i(x)-w_i)$. The nonconstant coefficients of $B_i$ and the entire multiaffine polynomial $Q_i(p_{-i})$, subject to $Q_i(0)=s_i$, can be prescribed independently. Indeed its Boolean vertex values specify $r_i(T+i)$, and subtracting the desired coefficient of $B_i$ specifies $r_i(T)$. Different players' coordinates are independent.

## A robust obstruction to the single inverse

For $n\ge3$, index cyclically. Set $B_i(x)=s_i+k_ix_{i+1}$ for $k_i>0$ and permit arbitrary $Q_i$. The connected boundary set $E$ of products with at least two $p_i=1$ consists of stationary equilibria of the physical game. Moreover **every sufficiently small perturbation of the entire reward table has a stationary physical equilibrium near $E$**. Its expected live duration is bounded uniformly against all unilateral deviations.

For fixed $w>s$, if all odds are finite, a nonzero hazard by $i$ requires a nonzero hazard by its successor. Hence the only such equilibria are all-wait and the single interior inverse. At the latter the normal-map index is $-1$. The waiting-minus-quitting field is $R_i(w_i-s_i-k_i x_{i+1})$. Its Jacobian there is a negative cyclic permutation times positive diagonal factors, with determinant sign $(-1)^n(-1)^{n-1}=-1$. Unanimous waiting is strict and has index $+1$. On the boundary, exactly one certain quitter $j$ would make its predecessor strictly prefer to quit, since everyone else has positive waiting probability. Once there are two certain quitters, for every actor the quitting advantage is nonnegative; a strictly positive advantage can occur only when its successor quits surely and all other rivals have positive waiting probability, hence only when that actor is already certain. Thus precisely $E$ supplies the other equilibria. At least one unchanging rival at every product in $E$ quits surely, so these are genuine stationary equilibria under every unilateral behavior.

For perturbations use the standard cube normal map $y\mapsto y-\Pi y+F(\Pi y)$, where $\Pi$ clips to the probability cube and $F$ is waiting minus quitting. Its global degree is one because $F$ is bounded on the cube. By additivity the component $E$, lifted to the normal-map zeros, has degree $+1$. The lifts are determined by $y=p-F(p)$ and stay in a bounded ball. Replace the fixed $w$ continuously on a neighborhood of $E$ by the honest stationary conditional absorption payoff $W(p)$. This payoff is a continuous expected receipt divided by the hazard, which is bounded below there. To define the homotopy on the whole cube, use a cutoff that equals one near $E$ and vanishes near all-wait. No root crosses the boundary of a sufficiently small isolating neighborhood. Indeed all price vectors used stay in a common bounded set. Every root with all $p_i<1$ has $s_i+k_i x_{i+1}\le w_i$ for every $i$, so all its hazards stay uniformly away from one. The classification of roots with a certain quitter is independent of $w$. One can use the domain cut out by $\operatorname{dist}(\Pi y,E)<\rho$ and a large ball in $y$, taking $\rho$ sufficiently small. Homotopy invariance preserves the degree $+1$. Small table perturbations change the stationary field uniformly on the closure of this neighborhood. They preserve that degree as well. Every perturbed root near $E$ has at least two quit hazards exceeding $1/2$. The physical Bellman inequalities at $W(p)$ apply, and every unilateral deviation faces an independent rival hazard exceeding $1/2$ on each live date. Thus the terminal equilibrium is exact and the error in long-horizon average comparisons is $O(1/N)$. See the [cube degree convention](periodic-local-index.md).

More generally, at any strict $w>s$ a single nonsingular fully mixed inverse, with index $+1$ or $-1$, cannot account for the entire one-stage equilibrium correspondence together with the strict all-wait root. Other equilibria must supply the balancing index.

## Two inverse branches with no other absorbing prescription nearby

There is a physical construction with a much different boundary. Take $n\ge5$, cyclic players, and prescribe the joining increments $d_i(T)=r_i(T+i)-r_i(T)$ for nonempty rival coalitions. Set $d_i(T)=8$ if $i+1\in T$ and $T\ne-i$, and set $d_i(T)=-1$ otherwise. The $Q_i$ are still free. The exact payoff advantage of quitting at price $w$, valid on the closed cube, is
$$
 J_i=9p_{i+1}-1-9\prod_{j\ne i}p_j+
       (s_i+1-w_i)\prod_{j\ne i}(1-p_j).
$$
This follows also by testing the Boolean vertices of the rivals' action cube.

There is **no equilibrium with any certain quitter for any $w$**. First suppose some player is also a certain waiter. With at least two certain quitters, all no-rival probabilities vanish. A certain waiter forces her predecessor to wait as well, since $J_i<0$ when $p_{i+1}=0$. Going round the cycle gives a contradiction. With a unique certain quitter $j$, the same propagation forces $p_{j+1}=0$. At $i=j-1$ there is a certain quitting successor and a different certain waiter among the rivals, forcing $J_i=8$, again a contradiction.

Suppose all hazards are positive and some are one. All-certain gives $J_i=-1$. Otherwise choose a certain $j$ whose predecessor is mixed, and put $P=\prod_i p_i>0$, $a=1/9$. Indifference of $j-1$ gives $p_{j-1}=P/(1-a)<1$. Actor $j-2$ faces the certain rival $j$ and has positive hazard, so $p_{j-1}\ge a+P/p_{j-2}\ge a+P$. But $P<1-a$ implies $P/(1-a)<a+P$. This exhausts the boundary cases. If all odds are finite and $w>s$, a zero hazard forces the predecessor's $J_i<0$. Thus either everyone waits or everyone mixes in the interior.

At $w^0=s+\mathbf1$, the interior equations reduce to
$$
            p_{i+1}=a+P/p_i .
$$
The square of the decreasing fractional linear map $h(t)=a+P/t$ is increasing, and its positive fixed points satisfy $t^2-at-P=0$. An increasing map has no nonconstant finite orbit. It follows that every coordinate of the cycle is the same $p$. The equation is
$$
               9p-1-9p^{n-1}=0 .
$$
It is strictly concave in $p>0$, negative at zero and one, and positive at $1/2$. Its two roots $p_-,p_+$ are simple and interior. At either, the derivative of $J$ with respect to $p$ is $9S-C(\mathbf1\mathbf1^\top-I)$, where $S$ is the cyclic shift and $C=9p^{n-2}<9$. Its row sum is the nonzero scalar derivative above, and on the sum-zero subspace $9S+CI$ is invertible since $S$ is isometric and $C<9$. Both interior branches are therefore smooth local inverse functions $p^\pm(w)$. By compactness of the cube and the implicit function theorem, in a neighborhood of $w^0$ they and the strict all-wait root exhaust all one-stage equilibria. For compactness at zero one uses the uniform strict waiting advantage in a neighborhood of all-wait.

**Independent realization of both first-order maps.** For either branch the preceding price is $Q(p^\pm(w))$. Independently assign its value on each branch at $w^0$ and every derivative consistent with the fact that $Q_i$ omits $p_i$. In detail, use coordinates $z_j=(p_j-p_-)/(p_+-p_-)$ on the $k=n-1$ rival entries. A multiaffine polynomial in $z$ is specified by its Boolean vertex values. Its value and gradient at the origin use just the vertices of Hamming weight zero or one, and its value and gradient at the all-ones point use those of weights $k-1,k$. The stars are disjoint. After prescribing both arbitrary values and gradients, one unused vertex of weight two can adjust $Q_i(0\ \text{in the original probabilities})=s_i$. Its Bernstein coefficient at the corresponding point $z_j=-p_-/(p_+-p_-)<0$ is nonzero. This works independently in each payoff row.

For a desired derivative $H^\pm$ of the before-price with respect to $w$, the sole linear condition on row $i$ is $(H^\pm D_pB)_i e_i=0$ at the corresponding root, where here $B$ is expressed in probabilities. It ensures that the gradient required of $Q_i$ in $p$ has zero $i$-th coordinate. In particular **any two diagonal derivatives** and any two values are possible, since $B_i$ omits $p_i$. Both opposite-index branches can be sent to the same prescribed point strictly outside the local price neighborhood with the same prescribed diagonal derivative. Thus the degree cancellation does not itself force one branch to remain in that neighborhood.

## Exact remaining obstruction

The local construction controls the entire one-stage correspondence only near the chosen price. To disprove uniform Nash existence one would have to exclude all physically viable price orbits, including other price regions, small hazards, nonstationary calendars, and arbitrary equilibrium behavior from the initial history. For instance, set every $Q_i$ identically $s_i$ and use $n=5$. Both branches near $w^0$ immediately leave this neighborhood. Nevertheless at $w=s$ the symmetric quitting advantage becomes $9p-1-9p^4+(1-p)^4$. It vanishes at zero with positive derivative and is negative at one. An interior root therefore gives an exact physical stationary equilibrium, with honest expected prize $s$. Every deviator faces positive rival absorption. This example has genuinely escaping local branches and a physical stationary solution elsewhere.

The physical floors also restrict any attempt to impose a strict price domain. If all true floors satisfy $m_i\ge s_i$, a rival $j\ne i,i+1$ quitting surely, with all others waiting, yields at most $r_i(\{j\})$ to $i$ since joining costs one. Hence $r_i(\{j\})\ge s_i$. Each singleton can harm only the predecessor of its owner. The [one-harmed-recipient theorem](single-negative-recipients.md) then gives a uniform Nash payoff because this graph is a subgraph of one directed cycle. A counterexample using these particular joining increments must have some physical floor strictly below its solo reward. Replacing all physical prices by arbitrary $w>s$ would discard part of the actual game.

This is a paper calculation. The topological problem of iterating general correspondences was raised in [Simon (2012)](https://doi.org/10.1287/moor.1110.0524). [Simon's subsequent account](https://eprints.lse.ac.uk/63353/1/__lse.ac.uk_storage_LIBRARY_Secondary_libfile_shared_repository_Content_Simon%2C%20R_Challenge%20of%20non-zero-sum_Simon_Challenge%20of%20non-zero-sum_2015.pdf) explains why the abstract extension fails. The theorem here concerns the physical payoff correspondence on the indicated open price set. No full-game counterexample or computational certificate follows.
