# The physical minmax at a nearly safe profile

Let a finite stochastic game have a finite nonempty set of live sites and finitely many permanent absorbing states. At every live site $s$, every pure action tuple having zero probability of absorption has the same next-site law $P_s$. Assume the matrix $P$ is irreducible, with invariant probability $\pi$. An absorbing tuple may have any survival law. Fix player $i$, suppress its index, and bound all rewards in absolute value by $K$. Write $g_s$ for the current-stage reward, $B_s$ for the unconditional contribution of permanent receipts from absorption on this move, $h_s$ for the hazard, and $Q_s$ for the substochastic row of transitions to live sites. Bars denote averages with $\pi$. For $0\le t\le1$, form
$$
 P^t=(1-t){\bf1}\pi+tP,\qquad
 Q^t_s=(1-t)(1-h_s)\pi+tQ_s.
$$

**Benchmark lemma.** Let stationary independent rivals $y_n$ converge sitewise to $y^*$. Suppose some stationary own action distribution $c_s$ at each site satisfies $h_s(c_s,y_s^*)=0$. Write $m(s)$ for the physical uniform upper minmax of this player and $M=\max_s m(s)$. For every sequence of discounts $0<\delta_n\to0$ and every $t_n\in[0,1]$, the optimal discounted response against $y_n$, with transition rows $Q^{t_n}$, pays at least $M-o(1)$ from every site. The clipping conclusion below concerns the scalar independent-draw model with $t=0$.

**Rare absorption estimate.** For pure tuples with positive hazard, let $b>0$ be the smallest positive pure hazard over all sites. If there are none, every row below is exact. For any mixed profile (expectations taken over its joint tuple law), the probability of a positive-hazard tuple is at most $h_s/b$. Hence the row $R_s^t=Q_s^t-(1-h_s)P_s^t$ has sum zero and $\ell^1$ norm at most $2h_s/b$. In particular $|R_s^t V|\le (2h_s/b)\operatorname{span}(V)$. These estimates permit action-dependent transitions and arbitrary dependence between the realized terminal prize and absorption.

Fix any stationary policy, any $t$, and its discounted value vector
$$
 V=\delta g+(1-\delta)(B+Q^t V).
$$
Since $\pi P^t=\pi$, the matrices $I-P^t$ restrict to invertible operators on the mean-zero subspace. Indeed the right eigenvectors at 1 of an irreducible stochastic matrix are constant by the finite maximum principle. All $P^t$ are irreducible, including at $t=1$ even when $P$ is periodic. Compactness makes these inverses uniformly bounded. Since $\lVert V\rVert_\infty\le K$, the displayed equation and the row bounds give $\lVert(I-P^t)V\rVert_\infty\le C(\delta+\bar h)$, using $h_s\le\bar h/\min_s\pi_s$. Thus $\lVert V-v{\bf1}\rVert_\infty\le C'(\delta+\bar h)$, with $v=\pi V$. Multiplication of the equation by $\pi$ gives
$$
 [\delta+(1-\delta)\bar h]v
   =\delta\bar g+(1-\delta)\bar B+O(\bar h(\delta+\bar h)).
$$
The error collects $-\sum_s\pi_s h_s(P_s^t V-v)$ and $\sum_s\pi_s R_s^t V$, both multiplied by $1-\delta$. Division yields, uniformly for $0<\delta\le1/2$, all policies, and all $t$,
$$
 \max_s\left|V(s)-
 \frac{\delta\bar g+(1-\delta)\bar B}{\delta+(1-\delta)\bar h}\right|
 \le C''(\delta+\bar h).                                      \tag{1}
$$
The ratio is the exact pre-draw discounted value for a fixed policy with independent next site of law $\pi$.

**Proof of the benchmark.** It suffices to extract the bound along a further subsequence of every subsequence. Take $t_n\to t^*$ and choose an all-starts stationary deterministic best response $d_n$ to $y_n$ in the physical discounted game, by maximizing in each site's Bellman contraction. Pass to a common pure table $d$. Fix $s_0$ maximizing $m(s)$. Since the physical best response to any rival profile earns at least the physical discounted upper minmax, its value from $s_0$ is at least $M-o(1)$. Here we use convergence of the discounted upper minmax to the physical uniform upper minmax for finite games with independent behavioral opponents and public monitoring. [Neyman, Corollary 1(a) and its preceding paragraph](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

If $\bar h(d,y^*)=0$, (1) applied first in the physical model and then with $t=t_n$ shows that keeping $d$ attains the bound at every site.

If $\bar h(d,y^*)>0$, the limiting physical killed matrix $Q(d,y^*)$ is transient. Otherwise some nonempty live communicating class is closed and never absorbs. All its rows would have zero hazard, hence equal $P_s$, giving a closed class of $P$. Irreducibility would force this class to contain every site, contradicting positive hazard somewhere. Thus the limiting expected number of visits to each live site from $s_0$ is given by the corresponding entry of $e_{s_0}^{\mathsf T}(I-Q)^{-1}$. Inversion is continuous near $I-Q$. Consequently as the rivals converge and the discount vanishes, the physical value at $s_0$ tends to the limiting expected permanent receipt. It is a convex combination of the site-specific conditional means $B_s/h_s$ at limiting positive-hazard sites, with weights equal to expected visit counts times the respective hazards. Some such site $u$ therefore pays at least $M$ conditional on absorption.

Keep $d_u$ at $u$ and use $c_s$ elsewhere. In its limiting interpolated model $Q^{t^*}$, $u$ is the only positive-hazard site and every zero-hazard row is $P^{t^*}_s$. The preceding closed-class argument applies because $P^{t^*}$ is irreducible. Every initial live site thus realizes precisely $B_u/h_u$. Continuity of $[I-(1-\delta_n)Q^{t_n}]^{-1}$ at that limiting transient policy gives the required bound at all starts. This stationary policy may randomize at other sites. The optimal stationary deterministic policy does at least as well. This proves the benchmark.

**Clipped independent-draw consequence.** Fix $0<\lambda_n\to0$. Against the rivals above, some sitewise mixed response attains at least $M-o(1)$ in the scalar formula
$$
 \frac{\lambda_n\min\{\bar g,M\}+(1-\lambda_n)\bar B}
      {\lambda_n+(1-\lambda_n)\bar h}.                          \tag{2}
$$
For any $L=M-\varepsilon$, all sufficiently large $n$ have ordinary pre-draw optimal value at least $L$ at *every* discount $0<\delta\le\lambda_n$. A violating subsequence would itself be a sequence of vanishing discounts contradicting the benchmark at $t=0$. At fixed $n$, let $x(d)=\bar g(d)-L$, $y(d)=\bar B(d)-L\bar h(d)$ for each pure own action table, with actual stationary rivals held fixed. For each $0<u\le1$, choose $\delta$ with $\delta/(1-\delta)=u\lambda_n/(1-\lambda_n)$. The ordinary bound implies
$$
 \max_d [(1-\lambda_n)y(d)+u\lambda_n x(d)]\ge0 .
$$
Indeed the pre-draw value under any table is the ordinary ratio, and a best table is optimal for its pre-draw objective. The inequality remains true at $u=0$ by continuity over the finite table set. Apply finite minimax with rows the pure tables and columns the two endpoints $u=0,1$. A single distribution on tables makes both expected endpoint scores nonnegative. Its separate site marginals give the same three numbers $\bar g,\bar h,\bar B$, since each is affine in the own action distribution at each site. Drawing only the current site's marginal implements this policy with independent behavioral randomization. The minimum of the two scores is $(1-\lambda_n)(\bar B-L\bar h)+\lambda_n(\min\{\bar g,L\}-L)$, proving (2) even with cap $L$. Increase the cap to $M$ and let $\varepsilon\downarrow0$. The same conclusion holds if the numerator interpolates between the clipped and original live reward with any coefficient in $[0,1]$.

**Scope.** The comparison uses a baseline safe at every site against the limiting rivals. It makes no claim that the unconditional uniform minmax of the independent-draw game always equals $M$. Positive-risk actions are allowed to steer the next site. Distinct zero-risk actions that steer to distinct rows lie outside this lemma. This is a paper proof for the multistate equilibrium construction.
