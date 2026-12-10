# Separating the rival-test scales can leave one indispensable price error

This concerns the proposed robust response game for ordinary independent quitting. Normalize the singleton payoff to its own quitter to zero. At a product of quit probabilities $p$, let each player's least favorable tests include the base opponent product and each product in which a single rival's marginal is replaced, with probability $t_i$, by one of its two pure actions. Every column has the artificial terminal addition $\beta m_i$ and denominator increment $\beta$, where $m_i$ is the true physical upper minmax. The last, base column has additional numerator $\alpha g_i$ at the actual current action product and denominator increment $\alpha$. All ratios otherwise use the usual unconditional terminal contribution and hazard. Take $\max t_i^2\ll\alpha=\beta\ll\min t_i$.

For a given price $W_i$, subtract $W_i$ times the denominator of each column. A profile is a simultaneous robust equilibrium with these prices if the prescribed own mixture guarantees a centered score of at least zero against every column, and a lottery of columns holds every own row to at most zero. Positivity of all denominators gives the unique ratio value. The tests are auxiliary mathematical inequalities and are not types or signals in the physical game.

## Explicit four-player fixed points

Number the players 1 to 4 and take partners $(1,2)$ and $(3,4)$. The matrix $A$ of singleton receipts has zeros on its diagonal, $4$ on partner entries and $-1$ elsewhere. A player who quits earns zero on every coalition. A waiting player $i$ receives $\sum_{j\in S}A_{ij}$ when the nonempty rival set $S$ quits. Set current rewards to $-1$ on unanimous waiting and zero on all other actions. Then $m_i=0$ by quitting immediately for a lower bound and waiting rivals for an upper bound.

At $W_i=0$, the centered quit row is identically zero. The unperturbed wait-row score is $(Ap)_i$. With a pure-quit override at $j$ it changes by $t_iA_{ij}(1-p_j)$; with a pure-wait override it changes by $-t_iA_{ij}p_j$. The true-flow column subtracts $\alpha\prod_{j\ne i}(1-p_j)$. Solve exactly

$$
 (Ap)_i=t_i\big(1-\min_{j\ \mathrm{nonpartner},\,j\ne i}p_j\big).
$$

The first column of $A^{-1}$ is $(1,7,2,2)/24$; the others are permutations. The map given by multiplying the right-hand side by $A^{-1}$ is a contraction in the supremum norm for small $\max t_i$. It maps the cube $[0,\max_i t_i]^4$ into its interior in all coordinates. Thus $0<p_i\le\max t_i$ and $p\to0$. At this product every wait score is nonnegative, with equality at a most harmful nonpartner quit override. The positive partner receipt changes under a wait override by at most $4t_i\|p\|_\infty$ in absolute value, and $\alpha=o(\min t_i)$ bounds the true-flow deduction. Hence each physical marginal indeed solves the finite matrix at $W_i=0$.

If $t_i/t_1\to0$ for $i\ne1$, then $p/t_1\to(1,7,2,2)/24$ and $h/t_1\to1/2$. The true conditional terminal mean has coordinate $(1-p_i)(Ap)_i/h$ and therefore tends to $(2,0,0,0)$. Every actor has a strictly positive limiting share of the genuine singleton exits. In particular the one player's price error survives, regardless of the separation of the three remaining scales. Symmetry gives an example with any chosen pivotal player. There is no way to reweight these exits to meet all the stationary indifference and participation bounds: $z\in\Delta$, $Az\ge0$, and $z_i(Az)_i=0$ would imply $z=A^{-1}Az>0$ (invertibility rules out $Az=0$) and then $Az=0$. Every singleton hurts two rivals. This first example admits a simultaneous pure quitting equilibrium.

The same calculation works with arbitrary positive rival-specific scales $t_{ij}$, provided $\max_{ij}t_{ij}^2\ll\alpha=\beta\ll\min_{ij}t_{ij}$. Write $b_i=\max_{j\text{ nonpartner of }i}t_{ij}$, excluding $i$. Replace the right side of the fixed-point equation by $\max_{j\text{ nonpartner of }i}t_{ij}(1-p_j)$. Its Lipschitz constant is at most $\max_{ij}t_{ij}$, and the adverse positive-partner wait override costs at most $4\max_{ij}t_{ij}\|p\|_\infty=o(\alpha)$. The true-flow deduction has size at most $\alpha=o(\min b_i)$. This again gives an exact robust fixed point. We have $p=A^{-1}(b+o(\max b_i))$. Along a subsequence the actual mean tends to the limit of $b/({\bf1}^{\mathsf T} A^{-1}b)$, which is strictly positive in at least one coordinate, while every actor still has a positive share and all robust prices are zero.

In this exact table the scales may even be continuous functions of the incumbent profile and its advertised price. Suppose uniformly $\ell\le t_{ij}(p,W)\le T$, with $T\to0$ and $T^2\ll\alpha=\beta\ll\ell$. At $W=0$ multiply the vector with coordinates $\max_{j\text{ nonpartner of }i}t_{ij}(p,0)(1-p_j)$ by $A^{-1}$. This continuous map takes $[0,T]^4$ into itself since its row sums are one half. Brouwer gives a fixed point, strictly positive in every coordinate. The other columns are again harmless by the scale inequalities. If $b$ now denotes the vector of maxima of the adverse scales at the fixed point, then $p=A^{-1}(b+O(T\|b\|_\infty))$. In particular the physical conditional means retain at least one coordinate bounded away from zero. Allowing the choice of scales to depend on the physical profile throughout that band does not repair the extraction.

## Persistence when stationary play cannot work

In any ordinary quitting game suppose the normalized singleton matrix $A$ has strictly positive inverse, and each row has a unique most negative rival entry $A_{i,j(i)}=-c_i<0$. Joint receipts and live rewards can be arbitrary on the finite table. There exist simultaneous exact robust equilibria with $p\to0$ for every such hierarchy. To see this, give player $i$ the candidate worst opponent product $y^i_{-i}$ obtained by changing only $p_{j(i)}$ to $p_{j(i)}+t_i(1-p_{j(i)})$. Write $Q_i(y^i)$ for its own pure-quit receipt and $D_i^w(y^i),h_i^w(y^i)$ for unconditional absorbing contribution and absorption probability upon waiting. The following equations make both centered rows exactly zero against this column:

$$
 W_i=\frac{Q_i(y^i)+\beta m_i}{1+\beta},\qquad
 D_i^w(y^i)-h_i^w(y^i) W_i+\beta(m_i-W_i)=0 .
$$

Substitute the first equation into the second. At $p=t=\beta=0$ the equation vanishes and its Jacobian in $p$ is $A$. The implicit function theorem supplies a real solution with

$$
 p=A^{-1}( (c_i t_i)_i-\beta m)+O((\max_i t_i+\beta)^2).
$$

Its coordinates are strictly positive and $O(\max_i t_i)$ since $A^{-1}>0$ and $\beta=o(\min_i t_i)$. Thus these are physical mixtures and $W_i=O(\max t_i+\beta)$. At this product and price, the difference between each quit-override column at $j$ and the base, evaluated on the prescribed own mixture, is $t_i(A_{ij}+o(1))$ by multilinearity at zero. A wait-override difference is $o(t_i)$, and the extra true-flow column differs from the base by $O(\alpha)=o(t_i)$. The strict minimum in the row therefore makes $j(i)$ the worst column. The two equalities show both feasibility of the own mix and a matching upper bound for all responses. When $t_k$ alone dominates, $p/t_k\to c_k A^{-1}e_k$, with every coordinate strictly positive and $h/t_k\to c_k{\bf1}^{\mathsf T}A^{-1}e_k$. Consequently $W\to0$ while the actual honest conditional receipt tends to $e_k/({\bf1}^{\mathsf T}A^{-1}e_k)$.

The hypotheses hold for a generic sufficiently small perturbation of the singleton entries of the [four-player partner example with periodic equilibrium](generic-partner-pair-cycle.md). The no-stationary-equilibrium and positive simultaneous-quit requirements proved on an open neighborhood there persist. Hence taking arbitrarily separated perturbations, even with any chosen index taking the largest scale, can select an actual robust branch whose surviving error cannot be repaired by singleton reweighting. This is a failure of a proof extraction, not of the FC conjecture. Other robust equilibria or time-dependent physical continuations are not excluded. No solver or build was run.

## What the first-order comparison is testing

At a small physical product, own immediate quitting has limiting receipt zero. With all trembles small, every player's robust value is therefore at least $-o(1)$; if its own quit and wait are both supported, their centered scores agree under a minimax column lottery, so $W_i\to0$. Suppose $k$ is the sole donor whose surplus survives the one-step tests; the primitive exit distribution $\pi$ then has $A\pi\ge0$ and $\pi_i(A\pi)_i=0$ for $i\ne k$. If $\pi_k>0$ and $(A\pi)_k>0$, then $z=\pi/(A\pi)_k$ satisfies $z\ge0$, $Az-e_k\ge0$ and $z_i(Az-e_k)_i=0$. This is the linear complementarity condition at offset $-e_k$. A Q-matrix with no nonzero homogeneous complementary vector always admits such a vector: any solution of the offset problem that had $z_k=0$ would already solve the homogeneous problem. Cycling the dominant perturbation through the different players is consistent with all these conditions. The explicit robust equilibria above show that this obstruction can survive the exact, finite-parameter tests.
