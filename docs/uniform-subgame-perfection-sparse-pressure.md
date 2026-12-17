# Sparse discounts and a running distance penalty

A finite physical game admits a common sequence of test horizons, with zero limiting regret at every history. On its translated price space consider a **restricted** collection of prescriptions and assignments of child prices. It has exact terminal comparisons, a compact interval of allowed price changes at each mixing rate, and a Lipschitz dependence of that interval on the rate. Every mixing rate in $[0,1]$ is available. Nevertheless the worst discounted excess with a running distance penalty tends to zero on one sequence of odds and stays bounded away from zero on another. A uniform physical cap with small expected distance fails for these rows.

The restriction concerns the relation between a mixed action and the change of another player's price. The game also admits unrestricted rows that avoid the obstruction. This example tests what can be inferred from the sparse estimates and the regularity of translations alone.

## The game and the common sequence

There are four players, a live state $s$ and a permanent state $t$. At $s$ player $i$ chooses Attempt or Delay. An indifferent player announces one of four action outcomes, consisting of Exit or Stay and Heads or Tails. Attempt pays $i$ one on both Exit and Stay, and leads to $t$ exactly on Exit. Delay pays $i$ zero and keeps play live. At $t$ the reward of $i$ is zero. At both states a second indifferent player chooses a bit giving the stage reward of the passive fourth player $j$. Both indifferent players receive zero. The state $t$ persists forever.

Let
$$
 a_1=2^{-16},\qquad a_{k+1}=a_k^4,\qquad
 b_k=a_k^2,\qquad m_k=a_k^{-3/2},\qquad n_k=\sum_{\ell\le k}m_\ell.
$$
The block lengths $m_k$ are integers. Set $D_0=\sum_k m_kb_k=\sum_k\sqrt{a_k}<1/255$, by comparison with the geometric series of ratio $1/256$.

Use a public number $y$ starting at $1/2$ at either state. In block $k$, while live, prescribe a fair choice to $i$. The four-outcome player uses Exit probability $a_k$ and an independent fair coin. After Delay increase $y$ by $b_k$. After Attempt leave it unchanged on Heads and decrease it by $2b_k$ on Tails, including on the date of a transition to $t$. At $t$ keep $y$ fixed. At both states prescribe the bit with mean equal to the current $y$. These are independent behavioral prescriptions conditional on the record. At every feasible history
$$
                  1/2-2D_0\le y\le 1/2+D_0 .
$$
The conditional expected change of $y$ is zero under compliance. The honest and optimal averages of the passive player are therefore $y$ at every horizon, and those of the two indifferent players are zero.

Under any policy of $i$ the expected number of live Attempts in block $k$ or in any part of it is at most $1/a_k$. The expected number times $a_k$ is the probability of an exit during that part. From the initial state, the optimal average through $n_k$ is at most
$$
       \frac{\sum_{\ell\le k}1/a_\ell}{n_k}\le k\sqrt{a_k}\longrightarrow0.
$$
From any fixed history ending at date $h$, the next $n_k$ dates extend at most $h$ dates past this endpoint for all sufficiently large $k$. This adds at most $h/n_k$ to the bound. Thus the honest and optimal averages have common limits on the same sequence at every feasible record, with both limits zero for $i$.

Let $A_s,A_t$ be the closures of the resulting pairs of honest and upper prices. Every coordinate of these pairs vanishes except the two entries of $j$, both equal to $y$. In fact $A_s=A_t=:A$. From any live record Attempt and Exit with Heads reaches the same pair at $t$. Conversely a record reaching $t$ can instead use Stay with the same coin on its first exit date to produce the same number at $s$. The initial numbers agree. Write $y_*=\max_{Y\in A}u_j(Y)$.

## The row restriction and translations

Use arbitrary real pairs $Y=(u,p)$ at each state. Write $r(Y)=\operatorname{dist}_\infty(Y,A)$ and carry a public stock $d\ge r(Y)$ updated by $d'=\max\{d,r(Y')\}$. At $s$ keep the fair prescription of $i$ and the independent fair coin of the four-outcome player. Allow any Exit probability $a\in[0,1]$ and any step $b$ in the compact interval
$$
     f(a)\le b\le1,\qquad
     f(a)=\sup_{k\ge1}\min\{a_k^2,128(a-a_{k+1})_+\}.
     \tag{1}
$$
Update both entries of $j$ by the same rule as before with step $b$. Keep all other entries unchanged. At $t$ all prices are fixed. The bit can have any prescribed distribution. These rules specify every child, including those on zero-probability actions.

The function $f$ is nondecreasing and $128$-Lipschitz by taking a supremum of functions with these properties. It satisfies
$$
            f(a_k)=a_k^2,\qquad
            a\ge a_k^2/64\ \Longrightarrow\ f(a)\ge a_k^2 .
            \tag{2}
$$
For the equality, earlier terms vanish, the $k$-th term is saturated and later terms are smaller. For the implication use $a_{k+1}=a_k^4\le a_k^2/128$. Thus all rows of the actual profile are allowed. Under compliance the two entries of $j$ have zero expected change and $j$ has only one action. Everyone else's own entries are constant on every branch. In particular the exact honest and unilateral price recursions hold at every translated node. Translating all pairs by the same vector preserves admissibility. The child assignments impose an additional condition beyond those recursions.

## Discounted excess

Fix $L\ge1$. For the target $i$ use stop price $v=p_i+Ld$ and running reward $g_i+Ld-r(Y)$. The designer chooses the row and $i$ sees the prescription before choosing a response or stopping. Write $w_z$ for the normalized discounted value at odds $z>0$. With $\lambda=1/(1+z)$, the excess $\phi_z=w_z-v$ satisfies
$$
 \phi_z=\inf_{\rm rows}\max\left\{0,\ \max_{a_i}
  \lambda\mathbb E_{a_i}\left[z(g_i-p_i-r(Y))+L(d'-d)+\phi_z'\right]\right\}.
 \tag{3}
$$
Here $p_i$ is fixed along the path. The operator contracts on bounded functions: $g_i-p_i-r(Y)\le1$ since every true $p_i$ is zero, and $0\le d'-d\le2$. The stop term bounds the result from below. Iteration gives the value since, from each initial node, prices and stock grow at most linearly in time and discounted tails vanish uniformly over policies. In particular for any bounded stop $N$ the excess earned before stopping equals
$$
 \mathbb E\sum_{\ell<N}\lambda^{\ell+1}
       \big[z(g_{i,\ell+1}-p_i-r(Y_\ell))+L(d_{\ell+1}-d_\ell)\big].
 \tag{4}
$$
This expression follows by telescoping the stop price. The same formula holds for an unbounded stop by truncation, counting never stopping as the infinite sum.

For a fixed starting state, moving $(Y,d)$ by at most $\epsilon$ in sup norm changes $w_z$ by at most $(L+1)\epsilon$, uniformly in $z$. Copy each row and response on corresponding observations with the original starting displacement added to every pair. Both distance and running maximum differ by at most $\epsilon$ throughout, so the discounted payments, including settlement at Stop, differ by at most $(L+1)\epsilon$. The same estimate in the other direction gives the claim.

**Small excess on sparse odds.** At any node choose the rate $a_k$ and step $b_k$ until absorption. Under every response the expected number of live Attempts is at most $1/a_k$, the adjusted flow $g_i-p_i-r$ is at most $g_i$, and the stock increases by at most $2b_k$ per date. At $t$ there is no positive adjusted flow or stock change. Hence
$$
       0\le\sup_{s',Y,d}\phi_z(s',Y,d)
           \le z/a_k+2L b_k/z .
$$
At $z=a_k^{3/2}$ the bound is $(1+2L)\sqrt{a_k}\to0$.

**A gap at intervening odds.** Take $z=a_k^2$ and start live at the true closure point with $y=y_*$, hence $p_i=d_0=0$. Use Delay at every live row with $a\ge z/64$ and the fair prescribed action at all lower rates. Call the former dates high and the latter low. At high dates the expected increase of $u_j$ is at least $z$ by (2). At low dates its expected change is zero whatever step the designer chose. At every date the conditional probability of leaving the live state is at most $z/64$.

Let $N=1/(4z)$, let $T$ count the live dates among the first $N$, and let $H$ count the high dates. The response gives
$$
 \mathbb E T\ge N(1-1/256),\qquad
 \mathbb E d_N\ge \mathbb E[u_j(Y_N)-y_*]\ge z\mathbb E H,\qquad
 \mathbb E\sum_{\ell<N}g_{i,\ell+1}=\tfrac12\mathbb E(T-H).
$$
Stop after $N$ dates. Since $\lambda^N\ge 1-Nz=3/4$ and $r(Y_\ell)\le d_N$, (4) is at least
$$
 \frac38 z\mathbb E(T-H)+(3L/4-1/4)\mathbb E d_N
       \ \ge\ \frac38 z\mathbb E T\ >\ \frac1{16}.
$$
The response works against all history-dependent selections. The gap holds also at the actual initial pair with $y=1/2$. There $\mathbb E d_N\ge z\mathbb E H-D_0$. Using the coefficient $1/2$ on the nonnegative stock in the preceding bound gives excess at least $(3/32)(255/256)-D_0/2>1/16$.

## Physical consequence of the row restriction

Start now at the actual initial pair, $y=1/2$, with $d_0=0$. Suppose the designer keeps $\mathbb E d_n\le1/8$ for every horizon and every $i$-policy. At horizon $n=1/z$ for $z=a_k^2$, use the same response as above. Then
$$
 \mathbb E T\ge(1-1/64)n,\qquad
 z\mathbb E H\le\mathbb E d_n+y_*-1/2\le1/8+D_0 .
$$
The expected average physical reward is at least $(1-1/64-1/8-D_0)/2>2/5$. The horizon-dependent response therefore defeats any uniform small physical cap with this stock bound on the restricted graph. In fact the calculation just needs $\mathbb E r(Y_n)\le1/8$ at the indicated test horizons, since $r(Y_n)\ge u_j(Y_n)-y_*$.

The lower envelope in (1) cannot be semialgebraic on any interval to the right of zero. Its ratio to $a$ tends to zero along $a_k$ and is at least $64$ along $a_k^2/64$, whereas a one-variable semialgebraic function has a limit in the extended reals at an endpoint. More generally, a compact semialgebraic joint constraint on $(a,b)$ containing a step at every rate has a semialgebraic minimum step by quantifier elimination. It cannot impose both properties in (2) near zero.

For the unrestricted price rows of this very game one may keep the entire pair constant at both states and use Exit with probability one. The first Attempt ends live play, so the total reward of $i$ is at most one under every policy, with no stock growth. The physical game itself has an all-history equilibrium by this prescription with a constant mean for the bit and immediate Attempt under compliance. The sparse obstruction concerns the extra coupling of prices to rates in (1). Any use of it against unrestricted existence would require deriving such a restriction from the game's incentives.

## Polynomial updates of an additional public variable

There is a version in which even the one-step restriction is semialgebraic. Replace (1) by the following rules on a public variable $x\in[0,a_1]$, initially $a_1$. This variable is extra memory in the restriction on the designer. At a live node choose one of these rows.

* A setup date uses $a=b=0$ and sets the next variable to $a_1$ or $x^4$.
* An ordinary date keeps $x$ and permits every $a\in[0,1]$, with
  $$
       \min\{1,x^2+128(a-x)_+\}\le b\le1 .
  $$

Use the same prescriptions and price updates as above for the indicated $a,b$. At the permanent state one may freeze $x$. The rows are compact, semialgebraic and translation equivariant in the prices. The actual profile uses the old blocks with a single setup date applying $x\mapsto x^4$ between consecutive blocks. Its set of recorded prices is unchanged. Indeed a setup date changes no price, either state can be retained on the corresponding feasible observation, and every live price can already reach the permanent state with the same price. The common horizons are now $n_k+k-1$. At most $k-1$ additional units of physical reward are possible by this horizon, and the old all-history proof applies.

From any initial $x$ one can set $x=a_1$ and apply $x\mapsto x^4$ another $k-1$ times. This costs at most $kz$ in discounted excess by (4) and incurs zero stock increase. Using $a=a_k$, $b=a_k^2$ thereafter proves the global bound $kz+z/a_k+2L a_k^2/z$ and hence the same convergence on $z=a_k^{3/2}$.

From $x=a_1$ every reachable $x$ belongs to $\{a_\ell:\ell\ge1\}$. For $z=a_k^2$, whenever $a\ge z/64$ the date is ordinary. If $x\ge a_k$, its step is at least $x^2\ge z$. Otherwise $x\le a_{k+1}=z^2\le z/128$ and its step is again at least $z$ by the ordinary-date bound. This is exactly the implication used by the high-date response. On every low date, including setup dates, the fair response still has zero expected price change. Both the intervening discounted gap and the physical lower bound follow with the same constants. Thus semialgebraicity of a single transition with auxiliary continuous memory allows an infinite sequence of reachable scales.

### Uniform regularity even in the extra variable

A modification makes the discounted excess uniformly Lipschitz also in $x$, for fixed $L$. Both setup choices execute their selected updates regardless of the response. Replace the ordinary row by $a=x,\ b=x^2$. On this ordinary row reset $x$ to $a_1$ after any surviving Attempt. On ordinary Delay reset it to $a_1$ on the observed Exit outcome, of probability $x$, and keep $x$ otherwise. To retain access to every mixing rate also allow a row with arbitrary $a$, step $b=1$, and immediate reset of the variable to $a_1$ upon survival. All these additional rules are semialgebraic.

The implication $a\ge a_k^2/64\Rightarrow b\ge a_k^2$ still holds on the orbit from $a_1$. Indeed if the variable on an ordinary date is below $a_k$, then it is at most $a_{k+1}<a_k^2/64$. The intervening lower bounds therefore persist. To obtain the upper bound at $z=a_k^{3/2}$, use at most $k$ setup dates to install $a_k$ initially and after each reset. On ordinary dates with this variable, the expected total number of live Attempts is at most $1/a_k$. With weights $\lambda^{\ell+1}$ the expected number of resets on Delay is at most $a_k/z$, by conditioning on each Delay. The discounted count of the setup dates following a reset is at most $k$ times the discount weight of that reset. Thus (4) gives the bound
$$
       kz+(k+1)z/a_k+k a_k+2L a_k^2/z\ \longrightarrow\ 0 .
$$
For the actual witness use wall-clock blocks of lengths $m_k$ as before, restoring the block's rate by setup dates whenever necessary. In any portion of block $k$ the expected number of units earned by $i$ is at most $k+(k+1)/a_k+k m_k a_k$, including initial setup. Summing these bounds through block $k$ and dividing by $n_k\ge m_k$ gives zero in the limit, since $k^2\sqrt{a_k}\to0$. The same fixed-history shift applies. The new recorded prices still obey the bound with $D_0$, have identical closures in the two states by the Heads and Stay observations, and give the exact recursions. Use their own reference set for this version.

Here is the uniform Lipschitz estimate. Write $U(x,Y,d)$ for the live excess at fixed odds, $C(Y,d)=U(a_1,Y,d)$, and $c=1-p_i-r(Y)$. Permanent excess is zero. Endless setup dates give
$$
       0\le U(x,Y,d)\le c_+\le1.
$$
The earlier translation argument gives Lipschitz constant $K=2L+1$ in $(Y,d)$ for the excess, uniformly in $x,z$. We first prove
$$
                 C-K_0x\le U(x,Y,d)\le C+z,\qquad K_0=1+2K .
                 \tag{5}
$$
When $c<0$ the values vanish. Otherwise a reset setup date gives the upper bound $\lambda(zc+C)\le C+z$. To prove the lower bound, let $E_0$ be the supremum of $(C-K_0x-U)_+$ over all nodes in the live state. Respond to an ordinary row by Attempt. The stock change is nonnegative and the successor pair and stock move by at most $2x^2$. The row value is therefore at least
$$
        \lambda\big[zc+(1-x)(C-2Kx^2)\big]\ge C-K_0x,
$$
using $c\ge C$. At a setup row advancing to $x^4$, Attempt gives at least $\lambda[zc+C-K_0x^4-E_0]\ge C-K_0x-\lambda E_0$. A reset setup row gives at least $C$. The row with step one has the same available terms at $a_1$ as at $x$, so its maximum is at least $C$ by the definition of $C$. Taking the infimum gives $E_0\le\lambda E_0$, proving (5).

Now take $x\ge x'$, write $h=x-x'$, and let $E$ be the supremum of
$$
     \big(|U(x,Y,d)-U(x',Y,d)|-D h\big)_+
$$
over such pairs and all common $(Y,d)$. We choose a fixed $D$ independent of $z$. The two reset choices, meaning reset setup and the step-one family, are independent of $x$. In the advancing setup option the difference is at most $\lambda(4a_1^3Dh+E)$. For an ordinary Attempt the two updated pairs and stocks on each coin outcome differ by at most $4xh$, and survival probabilities differ by $h$. Thus the difference in (3) for this action is at most $\lambda[1+4(L+K)x]h$.

On ordinary Delay the pair and stock differ by at most $2xh$ after the shift. At the same shifted pair and stock the continuation is a mixture of $U(x,\cdot)$ and $C$ with weights $1-x,x$. First change the shifted pair and stock, then compare $U(x,\cdot)$ with $U(x',\cdot)$ in the first term, then change the weights. By (5) the difference in the two action values is at most
$$
       \lambda\big[(1-x)(Dh+E)
             +\big(2(L+K)x+K_0x'+z\big)h\big].
$$
Take $D\ge1+4(L+K)+K_0$. Since $\lambda(1+z)=1$, each displayed comparison is bounded by $Dh+\lambda E$. The same holds after the maxima and infima, giving $E\le\lambda E$. This proves the asserted Lipschitz continuity. The example therefore retains the gap even with uniform regularity in all continuous state variables and polynomial rules for the extra memory.

## The role of the reference set and of free assignments

For this example the same sparse convergence and the same intervening gap at the actual start hold with any finite reference subset of $A$ containing the initial pair, even that singleton alone. Indeed the new distance is still $1$-Lipschitz and at least $|p_i|$, and the maximum reference $u_j$ is at most $1/2+D_0$. These are the only properties of the distance used in those bounds. With this choice of reference the full one-step problem including the distance calculation and the extra public variable is semialgebraic. The full recorded price set of the original witness remains $A$.

More generally, for unrestricted translated rows whose admissibility depends only on the price equations and physical state, replace the reference sets by finite subsets at Hausdorff distance at most $\epsilon$ in every state. Take the maximum of the old initial stock and the new initial distance in the second problem. Keep all rows and price assignments on corresponding records. Distances and stocks differ by at most $\epsilon$ on the whole tree, so the normalized discounted payments including settlement differ by at most $(L+1)\epsilon$. One can compare finite deadlines first, or use finite-valued near-minimizing policies in both directions when the infinite values are finite. The initial stop price changes by at most $L\epsilon$. The excess therefore changes by at most $(2L+1)\epsilon$, uniformly in the odds.

### How an unrestricted product can change

For a fixed product the equations on successor **increments** are homogeneous. The prescribed mean increment of each honest coordinate is zero, each unilateral mean increment of the corresponding upper coordinate is nonpositive, and at least one of these latter means is zero for each player. Thus the feasible set is a finite union of polyhedral cones. In particular the increments of any one account can be multiplied by any nonnegative constant while keeping all other accounts fixed.

There is also an exact change of product. Let $x$ and $\tilde x$ have the same supports. Write $\ell_k(a_k)=x_k(a_k)/\tilde x_k(a_k)$ on the support and use $1$ off it. For any admissible row at $x$, let $\Delta u_j(a,t)$ and $\Delta p_j(a,t)$ denote the increments at observation $(a,t)$. At $\tilde x$ assign
$$
 \Delta\tilde u_j(a,t)=\left(\prod_k\ell_k(a_k)\right)\Delta u_j(a,t),
 \qquad
 \Delta\tilde p_j(a,t)=\left(\prod_{k\ne j}\ell_k(a_k)\right)\Delta p_j(a,t).
$$
The new prescribed means for the honest increments and the mean of each upper increment under each own override equal the old means by cancellation of probability factors. This includes unsupported own overrides. If $u=p$ at the source and all children, every supported own action attains its upper price, by averaging. In that case the rivals-only factor can be used for both increments, preserving the common account. Positive rescalings of an entire account remain available, so all multipliers on that account can be made at most one.

For example, change only the product marginal of $k\ne i$ and suppose all original increments are bounded in absolute value by $C$. Use the displayed likelihood factors without additional rescaling. Under any fixed $i$-override against the new product, the expected sup distance of the new child pair to the old one at the same observation is at most $C\|x_k-\tilde x_k\|_1$. Indeed pointwise the distance is at most $C|\ell_k(a_k)-1|$, whose expectation gives the bound. The distance to the menu and its running maximum have the same one-step bound by the Lipschitz property.

In the example the additional restriction prevents setting the passive increments to zero at high rates. The calculations leave open whether a finite game can enforce comparable cumulative costs through its physical successors and the need to keep their assigned prices near the required menus.
