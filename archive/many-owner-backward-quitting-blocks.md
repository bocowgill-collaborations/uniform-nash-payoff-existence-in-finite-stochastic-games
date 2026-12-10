# Independent quitting dates for a backward block with several owners

A finite block ends either by a physical quitting coalition (with its actual receipt) or by reaching a prescribed continuation $w$. Dates are indexed backwards, so in a block of length $K$ the physical order is $K,K-1,\ldots,1$, followed by the continuation. The construction has no external signal and no enforced private commitment. Each owner can change every action at every date. At any given date the owners use independent Bernoulli actions. Nonowners, if present, are prescribed to wait. Their incentive comparisons and the availability of the post-block continuation are additional requirements for use in a whole game.

## An exact independent-date law

There are $d\ge2$ owners. Normalize each own solo receipt to zero. If $i$ waits and a nonempty set of other owners quits, $i$ gets $-b_i<0$. If $i$ quits together with at least one other owner it gets $c_i\ge0$. The size and identities of this other set do not affect this particular receipt. Let $w_i>0$, $a_i=w_i/(b_i+w_i)$, $\rho_i=c_i/(b_i+c_i)$, and adopt $\rho_i^0=1$, including at $\rho_i=0$.

**Proposition.** Define for each owner $j$ and integer $m\ge0$
$$
 G_j(m)=\frac{\left[\prod_{i=1}^d (1-a_i\rho_i^m)\right]^{1/(d-1)}}
                   {1-a_j\rho_j^m}.
$$
If each $G_j$ is nondecreasing, choose independent integer depths $D_j$ with $\Pr(D_j\le m)=G_j(m)$. Depth zero means no attempt. Otherwise the greatest positive attempted depth is first and all owners with that depth quit. A finite $K$-date physical version conditions each of these distributions on $D_j\le K$. The prescribed actions at each of those dates are optimal for every owner given the specified post, against any deviations in the block. The owner's initial value tends to zero as $K\to\infty$. The limiting distribution of which owners *attempt somewhere*, namely independent probabilities $1-G_j(0)$, is exactly the interior/equal-score product of the single-stage game with zero simultaneous-quitter receipt and the same waiting losses and timeout $w$. The coalition which actually quits can be smaller than the coalition that tried. All actual terminal payoffs, including nonowners' receipts, use the former coalition.

To prove the formula, write $u_{i,m}$ for the common value of the two actions with $m$ dates left and $u_{i,0}=w_i$. Writing $h$ for the chance of some rival quit at the current date, equality requires $c_i h=(1-h)u_{i,m-1}-b_i h$. Hence
$$
 u_{i,m}=\frac{c_i u_{i,m-1}}{b_i+c_i+u_{i,m-1}},\qquad
 \frac{u_{i,m}}{b_i+u_{i,m}}=a_i\rho_i^m .
$$
The required conditional probability of all rivals waiting at depth $m$ is
$$
 1-h=\frac{1-a_i\rho_i^{m-1}}{1-a_i\rho_i^m}.
$$
The $G_j$ above are the unique positive solution to $\prod_{j\ne i}G_j(m)=1-a_i\rho_i^m$ for every $i$. If they are nondecreasing, they lie in $(0,1]$ because they tend to one. At a surviving date $m\le K$, player $j$ attempts with probability $1-G_j(m-1)/G_j(m)$ irrespective of the starting length: the private date distribution is conditioned on not having tried at greater depths. Multiplying over rivals gives the required waiting probability. The backward comparisons and finite induction show that every behavioral change by an owner still earns $u_{i,K}$ when evaluated with post $w$. An unmarked behavioral randomization at each surviving date implements these same hazards. At $m=0$ the equation for the product of rival no-attempt probabilities gives $b_i/(b_i+w_i)$, the exact corresponding indifference equation for the shadow one-stage product. Conditioning away $D_j>K$ changes any honest coalition-event probability by at most $\sum_j(1-G_j(K))\to0$.

For $d=2$ this gives independent geometric depths conditional on trying. The depth law for $j$ has probabilities $(1-\rho_i)\rho_i^{m-1}$, where $i$ is its rival. Given that both tried, the weights of the pair, only $i$, and only $j$ are proportional to $1,c_j/b_j,c_i/b_i$, respectively. This confirms the two-owner calculation.

For general $d$, define
$$
 L_{i,m}=\log\frac{1-a_i\rho_i^m}{1-a_i\rho_i^{m-1}}\quad(m\ge1).
$$
Feasibility of the displayed independent laws is equivalent to $(d-1)L_{i,m}\le\sum_j L_{j,m}$ for every $i,m$, by taking the increments of $\log G_i$. This condition is necessary for the proposed equal-action-value construction; it does not exclude blocks that switch to pure best responses. It always holds when $a_i=a$ and $\rho_i=\rho$ for all $i$, giving $G_j(m)=(1-a\rho^m)^{1/(d-1)}$.

The test also permits heterogeneous payoff ratios. If $d-1$ players have $(a,\rho)$ and the remaining player has $(a',\rho')$ with $0\le\rho'\le\rho<1$, it suffices that
$$
 \frac{a'(1-\rho')}{1-a'}\le\frac{d-1}{d-2}a(1-\rho)\qquad(d\ge3).
$$
Indeed each increment is the integral of $1/(1-z)$ over $[a\rho^m,a\rho^{m-1}]$, so the common increment is at least $a(1-\rho)\rho^{m-1}$, and the exceptional increment is at most $a'(1-\rho')(\rho')^{m-1}/(1-a')$. The only potentially binding inequality is that the exceptional increment does not exceed $(d-1)/(d-2)$ times the common one. Conversely if $d\ge3$ and the largest $\rho_i>0$ is unique, its positive increment dominates all other increments asymptotically, which violates the test. This can happen even with equal $a_i$, when the one-date shadow product is feasible.

When all $\rho_i=\rho$ coincide, it suffices to test the inequality at depth one for an index $i$ of largest $a_i$, with no equality assumption on the $a_i$. For $0<\rho<1$ expand
$$
 L_{i,m}=\sum_{s\ge1}\frac{1-\rho^s}{s}(a_i\rho^{m-1})^s .
$$
The largest $a_i$ gives the largest increment at every date. For each $j$, $L_{j,m}/L_{i,m}$ is the expectation of $(a_j/a_i)^s$ under the weights of the displayed series for $i$. As $m$ increases, weighting these terms by the decreasing factor $\rho^s$ increases the expectation of the decreasing function $(a_j/a_i)^s$. Thus every ratio is smallest at depth one and the single test suffices. The case $\rho=0$ has only the depth-one increment. More generally, when the maximal positive $\rho_i$ occurs $r<d$ times, the asymptotic increment test requires $r\ge d-1$; if $r=d-1$, the corresponding $a_i$ are all equal. To see this, divide by $(1-\rho_{\max})\rho_{\max}^{m-1}$, use the limit $a_i$ at maximal indices and zero otherwise, and test a maximal $a_i$ among those indices.

## Heterogeneous rival receipts and small positive continuation prices

Now allow arbitrary receipts for each nonempty rival coalition $C$ disjoint from an active owner $i$. Write $-b_i(C)$ for $i$'s receipt when it waits, and $c_i(C)$ for its receipt when it joins. Its solo receipt is still zero. For odds $x_j$ write $x_C=\prod_{j\in C}x_j$ and define
$$
 F_i(x)=\sum_{\varnothing\ne C\subseteq [d]\setminus\{i\}}(b_i(C)+c_i(C))x_C,\qquad
 G_i^*(x)=
 \frac{\sum_{\varnothing\ne C\subseteq [d]\setminus\{i\}}c_i(C)x_C}
      {\prod_{j\ne i}(1+x_j)} .
$$
Exact indifference with continuation $w$ is equivalent to $F(x)=w$, by clearing the rival denominator; the corresponding pre-value is $G^*(x)$. Suppose $M=DF(0)$ is invertible. Locally one more backwards date replaces the odds by $H(x)=F^{-1}(G^*(x))$, a smooth function near zero. Its derivative is $L=M^{-1}DG^*(0)$.

**Open cone of posts.** Suppose $b_i(\{j\})>0$ and $c_i(\{j\})=\rho[b_i(\{j\})+c_i(\{j\})]$ for every $i\ne j$, with common $0<\rho<1$. Allow all receipts with at least two rivals to be arbitrary bounded numbers. Fix $0<\eta<1/d$. For every sufficiently small positive odds vector $x_0$ with $\min_i x_{0,i}\ge\eta\|x_0\|_\infty$, the actual post $F(x_0)$ admits an arbitrarily long independent block of equal-action-value dates whose initial pre-price tends to zero. These posts contain the image under a local diffeomorphism of the interior of the stated truncated cone.

Indeed $L=\rho I$. Take $\rho<q<\sqrt\rho$. On a small ball $\|H(x)\|\le q\|x\|$ and $\|H(x)-\rho x\|\le B\|x\|^2$. Its iterates $x_m$ satisfy
$$
 \big\|\rho^{-m}x_m-x_0\big\|
   \le (B/\rho)\|x_0\|^2\sum_{j\ge0}(q^2/\rho)^j.
$$
Every iterate is therefore strictly positive for $x_0$ sufficiently small relative to $\eta$. Put $x_0$ at the last date and $x_m$ at the date $m$ places earlier. The equations $F(x_{m+1})=G^*(x_m)$ give exact indifference throughout. Initial pre-prices tend to zero and the sum of all odds is finite. The limiting independent physical date law for owner $i$ has probability $\prod_{m\ge0}(1+x_{m,i})^{-1}$ of never trying. Its finite restriction has exactly the prescribed odds at each retained date. Higher-order coalition receipts enter $F,G^*$, so this local construction does not assert equality with a preassigned shadow product.

The restriction away from the coordinate faces matters. With three owners let all $b_i(C)=c_i(C)=1$ except $c_1(\{2,3\})=5$. Then $DH(0)=I/2$. At $x=(t^3,t,t)$, write $H(x)=x/2+\Delta$. Expanding $F(H)=G^*(x)$ through order two gives $2(\Delta_2+\Delta_3)=-t^2/2+O(t^3)$ and $2(\Delta_1+\Delta_3)=2(\Delta_1+\Delta_2)=-t^2+O(t^3)$. Hence $H_1(x)=-3t^2/8+O(t^3)<0$ for small positive $t$. Positive small odds alone do not ensure a second fully mixed date.

**A selectable curve of posts with heterogeneous pair ratios.** More generally suppose $Lv=\lambda v$ for a strictly positive vector $v$, $0<\lambda<1$, and all eigenvalues of $L$ have modulus strictly greater than $\lambda^2$. Assume $Mv>0$ if positive posts are required. For sufficiently small $r>0$, there is an actual post $w(r)=rMv+O(r^2)$ and an infinite backwards orbit with
$$
 x_m=r\lambda^m v+O(r^2\lambda^{2m}).
$$
In particular every prescribed hazard is strictly positive and the same finite-truncation bound applies.

Here is a direct construction that does not assume transverse stability. Write $H(x)=Lx+f(x)$, with $\|f(x)\|\le B\|x\|^2$ and local derivative $\|Df(x)\|\le B'\|x\|$. Choose a number $\zeta$ strictly between $\lambda^2$ and the minimum modulus of the spectrum of $L$. Jordan normal form gives $\|L^{-l-1}\|\le B_0\zeta^{-l-1}$ for $l\ge0$. On sequences with norm $\|e\|_*=\sup_m\lambda^{-2m}\|e_m\|$, define
$$
 (\Phi e)_m=-\sum_{l\ge0}L^{-l-1}
                   f(r\lambda^{m+l}v+e_{m+l}).
$$
For $\|e\|_*\le K r^2$ take $r$ so small that $Kr\le\|v\|$. The arguments have size at most $2r\|v\|\lambda^{m+l}$, so the series converges and $\|\Phi e\|_*\le B_1r^2$, where $B_1$ is independent of $K$ and $r$ by summing the geometric series with ratio $\lambda^2/\zeta$. Choose $K\ge B_1$ and reduce $r$ as needed. Applying the derivative estimate to two such sequences gives $\|\Phi e-\Phi e'\|_*\le B_2r\|e-e'\|_*$ (use $\lambda^{m+l}\le1$ in the extra factor). Banach's theorem gives a fixed point. Subtracting its equations at two consecutive indices yields $e_{m+1}=Le_m+f(r\lambda^m v+e_m)$, as needed. Positivity follows from the positive leading vector and the uniform error. The post is $F(x_0)$. This argument selects one curve of posts. It does not give a prescribed external continuation on that curve.

For example, with three cyclic players take $M=\mathbf1\mathbf1^\top-I$. For each row let its coquit receipts with the next and the previous player be $c+d'$ and $c-d'$ where $0<c-|d'|<c+|d'|<1$, and let its waiting losses be the corresponding complements to one. On the constant vector $L$ has eigenvalue $c$; on the two nonconstant Fourier modes its eigenvalues are $c\pm\mathrm i\sqrt3\,d'$. Thus the curve test applies. The receipts on the configurations containing two rivals can be arbitrary and asymmetric; the local argument continues to use their actual values.

## A tempting timing law that fails the deviation test

In the first receipt model, mark owners privately according to any independent shadow Bernoulli product. Let a marked $i$ attempt after a forward geometric waiting time with per-date hazard $b_i/(b_i+c_i)$. On any subset of rival marks with earliest date $t$, the ratio of the probability that a marked $i$ arrives strictly after $t$ to the probability that it ties at $t$ equals $c_i/b_i$. Therefore the losses and gains of a marked $i$ balance conditional on every nonempty subset of rival marks, and the outcome probabilities implement a perfectly valid committed-action simulator. Yet if some rival has positive first-date hazard, an unrestricted $i$ with $c_i>0$ can quit surely then and receive a strictly positive expected payoff, violating the intended zero pre-price. Lengthening the block cannot remove that first-date gain. The backwards constructions instead start with physically negligible odds and verify both actions at every date.

For an outsider $i$, the independent depth law gives an explicit additional test. Let $Z=\max_j D_j$ and $C=\{j:D_j=Z\}$ when $Z>0$. Playing a pure quit with label $a$ at depth $m\ge1$ yields the following three receipts: $r_i(C)$ on $Z>m$, the joint receipt for $C$ plus $(i,a)$ on $Z=m$, and its solo receipt on $Z<m$. Never quitting gives $r_i(C)$ on $Z>0$ and $w_i$ on $Z=0$. The supremum over these expected receipts is the full best-response value in the limiting block because every outsider's behavioral strategy is represented by a private proposed date and label. Its receipts at depths $m\ge M$ differ from the respective solo receipts by at most $R\Pr(Z\ge M)$ for the full payoff range $R$. Conditioning the owners to depths at most $K$ changes any of the expectations by at most $R\sum_j\Pr(D_j>K)$, uniformly over the outsider's choice. Thus a finite portion plus tail bounds suffices to test an approximate external cap when a particular payoff table and post are given. The required cap need not hold in all games.

The general obstruction is obtaining an actual post from the surrounding equilibrium problem in the feasible region while bounding outsiders' deviations across the physical dates. An independent reviewer reconstructed the independent-date law, the open-cone iteration and the selectable-curve contraction, and supplied the near-face counterexample. These are intermediate block lemmas. No full-game Nash existence conclusion or Lean verification is claimed.
