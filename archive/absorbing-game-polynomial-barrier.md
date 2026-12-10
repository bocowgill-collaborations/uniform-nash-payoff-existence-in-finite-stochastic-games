# A polynomial alternative for every finite one-live-state absorbing game

There is one live state and finitely many permanent absorbing payoffs. Actions, independent randomizations, running rewards, simultaneous moves and publicly observed transitions are as in FC #7957. Any pure joint action can have any probability of survival. A surviving history includes the joint action, so ordinary strategies can branch after failed attempts. All statements concern the original behavioral strategy class.

Write $g(x)$ for the expected live-stage payoff given a product $x$, $r(f)$ for an absorbing reward, $m$ for the independent-opponents' upper minmax vector at the live state, and $m(f)=r(f)$. Let $K=[-M,M]^n$ contain all physical rewards in its interior. Put $K_L=K\cap\{w\ge m\}$. The following result gives finite witnesses that can be verified by real algebra if a rational game in this class is a counterexample. It does not produce a counterexample.

## The test

First test for a cooperative occupation that can be implemented during perpetual survival. This is a probability mixture of product moves $x$ having zero absorption probability. Its reward mean $b$ must satisfy, at every product in the support and for every player $i$ and pure move $d$,
$$
       E_{d,x_{-i}}m_i(S')\le b_i .
$$
The mixture can have at most $n+1$ products by Carathéodory applied to the rewards of the permitted products at the fixed $b$. If this test succeeds a uniform equilibrium payoff exists. The prescription uses an ordinary deterministic schedule and payoff monitoring, with uniform minmax punishment after a public alarm. [Occupation implementation](survival-occupation-bridges.md)

For a one-stage **ceiling assignment**, start with $w\in K_L$, choose an ordinary product $x$, and supply a child ceiling $Z(a,s')$ for each outcome possible under any joint move and physical transition. A live child takes values in $K_L$ and an absorbing child at $f$ takes values in $K\cap\{z\ge r(f)\}$. Require
$$
 E_{d,x_{-i}}Z_i\le w_i\qquad\text{for every }i,d.
$$
Write $E$ for the honest law at this node, $L$ for live survival, $A$ for absorption, $E_L Y=E[1_LY]$ and $E_A Y=E[1_AY]$. Put
$$
     l=\sum_i(w_i-EZ_i),\qquad t(z,f)=\sum_i(z_i-r_i(f)).
$$
All coordinate slacks, $l$, and $t$ are nonnegative. We seek one polynomial $p$ with rational coefficients satisfying the following inequalities.
$$
\begin{aligned}
 &\inf_{K_L}p>0,\\
 &p(w)\le 1+\textstyle\sum_i(w_i-m_i) &&(w\in K_L),\\
 &p(w)\le l+E_L p(Z)+E_A t(Z,f) &&(\text{every ceiling assignment}).
\end{aligned} \tag{1}
$$

**Theorem.** The game fails to have an ordinary uniform Nash payoff if and only if the cooperative occupation test fails and (1) has a solution. Thus for a fixed rational game in this class, nonexistence is semidecidable by increasing polynomial degree. No upper bound on the necessary degree is proved. This covers multiple continuing actions and arbitrary partial absorption. The separate [quitting-game alternative](hybrid-quitting-flux.md) uses a different, smaller, payoff space for binary moves.

## Reduction to finite public trees

Use finite physical trees with termination at absorption or at a public timeout. At a timeout pay $m$ in the comparison tree. Let $q$ be its honest timeout probability, $u$ its honest expected payoff, and $D_i$ its unrestricted best-response ceiling at the root. Infimize $q+\sum_i(D_i-u_i)$ over such trees. If the infimum is zero then select trees with both errors going to zero. Public attribution on the honest-rare timeout and uniform minmax punishment at the true successor implement them at all sufficiently large physical horizons. Taking a subsequence of honest root vectors fixes one common target. [Finite-tree implementation](minmax-timeout.md)

For the converse assume the cooperative occupation test fails. If a sequence of FC witnesses had honest mass bounded away from zero on perpetual survival, the conditional occupation extraction along surviving paths would give an occupation with vanishing slack. Compactness gives a zero-slack one: take subsequential joint weak limits of the means and the distributions of products, using continuity of transitions, caps and rewards. In one live state no communication issue between live states arises. Thus for any witnesses with regret tending to zero the probabilities of perpetual survival tend to zero. At each accuracy choose a finite deadline $T$ with honest survival near that probability. The physical honest expected payoff at large $N$ differs from the finite-tree payoff by at most a constant times $q+T/N$. A prefix deviation can extend after each reached live timeout by a best reply for the remaining $N-T$ stages to the actual prescribed opponents. This pays at least the finite-horizon upper minmax, which tends to $m_i$ uniformly over the finitely many states. Any finite-tree deviation therefore pays at most the physical honest payoff plus its uniform regret and a vanishing comparison error. Send $N$ to infinity with the tree already fixed. Hence the displayed infimum is zero. [Survival necessity](survival-occupation-necessity.md) · [Physical uniform upper minmax](https://ratio.huji.ac.il/files/dp295.pdf)

A tree can equivalently be supplied with ceilings. At a live timeout require $w\ge m$ and charge $1+\sum(w_i-m_i)$. At absorption use the charge $t$. At internal nodes require the ceiling inequalities and charge $l$. Along the honest tree these charges telescope exactly to $q+\sum(w_{\rm root,i}-u_i)$. A feasible root ceiling dominates every unilateral terminal reply by backward induction. Conversely the actual best-response vectors at all histories are feasible ceilings, including at histories with zero honest probability. They dominate $m$ at live histories: extend the opponents separately for the tested player on each possible timeout by its minmax punishment and use the finite-depth and large-horizon comparisons. Equivalently the upper-minmax one-step recursion gives the same induction from the leaf floors. These canonical ceilings lie in $K$. The infimum of costs over all trees and root ceilings is consequently exactly the tree infimum above. Telescoping (1) down these canonical trees immediately proves the negative implication of the theorem.

## A smooth Bellman inequality

For the other implication write $d>0$ for the tree infimum. Temporarily allow all ceilings unbounded above, still bounded below by $m$ or $r(f)$ as appropriate. For current $w\ge m$, let $V(w)$ be the infimum of total charge on finite trees with this root ceiling. It is finite, at least $d$, and at most the immediate timeout charge. Allowing very large ceilings cannot reduce the infimum over roots because they still dominate the actual best-response vector. $V$ is Borel. For bounded depth the finite-dimensional strategy and ceiling description has a semialgebraic epigraph up to the choice of strict or weak cost bound. The countable infimum over depths is measurable. Parameters may be real in this step. For every feasible assignment on this orthant,
$$
     V(w)\le l+E_L V(Z)+E_A t(Z,f).
$$
Indeed attach trees within any desired positive error at the finitely many live children. The frontier inequality does not require that any infinite optimal tree exist.

Let $k$ be a smooth probability density supported on $(\delta,2\delta)^n$. Define on an open neighborhood of $K_L$
$$
        U(w)=\int [V(w+y)-\textstyle\sum_i y_i]\, k(y)\,dy .
$$
It is smooth by convolution and local boundedness. Each common positive shift of the parent and all children preserves all ceiling inequalities and $l$. At an absorbing leaf its cost increases by exactly $\sum_i y_i$. Integration proves the same Bellman inequality for $U$ with the original leaf costs and the same immediate timeout bound. Also $U\ge d-2n\delta$ on $K_L$. One can define it on the whole open rectangle $w_i>m_i-\delta$ and then take a slightly larger closed rectangle around $K_L$ there. This construction avoids any extension of the physical floors downwards.

## Keeping the polynomial inequality exact at arbitrarily long deadlines

Choose $\delta$ so $U\ge 3d/4$ on $K_L$. Approximate $U$ by a rational polynomial $p_0$ with all errors through order two bounded by $\eta$ there. Multivariate Bernstein approximation on the larger rectangle gives arbitrary $C^2$ accuracy by finite differences of derivatives. Small rational perturbations of the finitely many coefficients preserve the chosen accuracy on the compact rectangle. Write $R=p_0-U$, $h=\Pr(A)$ and $B=E\|Z-w\|^2$. The following inequality has a constant depending only on the box and $n$:
$$
 R(w)-E_L R(Z)\le C\eta(h+l+B).
$$
To see this expand at $w$ on the convex live box for live children only. The constant term contributes $h R(w)$. The linear term is bounded using
$E_L(w-Z)=w-EZ+E_A(Z-w)$, the nonnegative components of $w-EZ$, and bounded absorbing ceilings. The remainder is bounded by $C\eta E_L\|Z-w\|^2$. No value of $R$ below the live floors is used.

Put $H(w)=\|w\|^2-C_0$ with a rational $C_0$ large enough that $H\le0$ on the full payoff box. Direct expansion gives
$$
 H(w)-E_L H(Z)\le 2M l-B
$$
because $H(w)-EH(Z)=2 w\cdot(w-EZ)-B$ and the omitted $E_A H(Z)$ is nonpositive. Seek $p=(1-a)p_0+bH-c$ with positive rational $a,b,c$ of order $\eta$. For a local assignment the excess of its left side over the Bellman bound in (1) is at most
$$
 (-a+C\eta+2Mb)l+(C\eta-b) B+(C\eta-c)h .
$$
Here we used $t\ge0$ when scaling $U$. Choose $b>C\eta$, $a>C\eta+2Mb$ with $a<1$, and $c>\max(C,1)\eta$. The Bellman inequality follows for every assignment, including ones of zero slack, zero variance and zero absorption. The timeout inequality follows from its nonnegative cost, $H\le0$, and the approximation error. Since $U$ is bounded on $K_L$, small enough $\eta$ preserves strict positivity of $p$. This proves (1).

For rational input, computing the true minmax is expressible over the real closed field by its finite discounted Bellman formula and the quantifiers defining its limit. All remaining tests at any fixed degree, including the support and moment test for perpetual survival, use a finite number of polynomial quantifiers. Polynomial coefficient growth and running time are unspecified. There was no strategy search or numerical certificate in this argument.

## Where to attack the criterion

To disprove FC it now suffices to give one actual absorbing game failing the occupation test and one polynomial that passes (1) on every one-step assignment. A proof of existence for the entire absorbing class must exclude every such polynomial. Failure of a bounded-degree search gives neither conclusion. For several live states the same translation gives smooth functions $U_s$, but in general a transition to another live state at precisely the same ceiling can cost zero, while the polynomial approximation errors for the two states differ. A variance correction alone cannot pay that error at arbitrarily many visits. With an acyclic graph of live-state changes after deleting self-loops, a small multiple of a topological rank pays for each changed state by one rank step. For general state changes see the [explicit obstruction](multistate-polynomial-obstruction.md).

Independent reconstruction checked smoothing and the curvature correction. [Lean verification](AbsorbingBarrierCorrection.lean) proves the honest finite-sum quadratic identity and drift bound, the corrected Bellman inequality under the Taylor-residual premise, and the timeout bound. The [warning-fatal serial replay](absorbing_barrier_replay.jsonl) records the command and all process identifiers. The four audited declarations depend on `propext`, `Classical.choice` and `Quot.sound`. Smoothing, polynomial approximation, actual upper minmax and the equilibrium equivalence are paper results.
