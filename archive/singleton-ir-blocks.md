# A unique feasible individually rational payoff is a uniform equilibrium

Consider a finite stochastic game with public states and actions, simultaneous moves, and independent behavioral strategies. Write $m_i(s)$ for the uniform upper minmax against independent opponents and $Q(s)$ for the convex hull of the limiting expected Cesàro payoff vectors from $s$ under deterministic stationary joint-control policies. Suppose at **each** physical state
$$
                 Q(s)\cap\{y:y\ge m(s)\}=\{u(s)\}.                         \tag{1}
$$
Then $u$ is the unique uniform Nash payoff in the sense of FC #7957. This permits a nonvertex target, strict surplus for some players, and repeated transitions between states with the same target. The proof uses the auxiliary horizon parameters and public alarm in [the tight-security block proof](tight-security-blocks.md).

## Cooperative estimates

For a signed vector $p$, put $V_p(s)=\max_{y\in Q(s)}p\cdot y$. The normalized discounted cooperative value $v^\delta$ for reward $p\cdot g$ equals the coordinatewise maximum of finitely many stationary-policy discounted values. Each is bounded and rational in the discount weight $\delta$, has a removable singularity at zero, and tends to its finite-chain Cesàro value. A fixed analytic branch gives that maximum near zero in each state. Write $v^\delta=V_p+\delta k+O(\delta^2)$. The discounted Bellman inequalities give $V_p(s)\ge P_aV_p(s)$ for every action tuple. At equality the coefficient of $\delta$ gives $p\cdot g(s,a)\le V_p(s)+k(s)-P_ak(s)$. There is a finite $K\ge0$ for which $k'=k+KV_p$ satisfies the reward inequality at all pairs, since the remaining pairs have strictly positive $V_p(s)-P_aV_p(s)$. Under any play of $H$ stages from $s$, telescoping and superharmonicity therefore yield
$$
                 p\cdot E_s\bar g_H\le V_p(s)+2\|k'\|_\infty/H.           \tag{2}
$$
Moreover $p\cdot E_s[u(S_T)]\le E_s[V_p(S_T)]\le V_p(s)$ for every bounded stopping time $T$. Intersecting the signed halfspaces gives $E_s[u(S_T)]\in Q(s)$, including from any continuation history.

## Geometry at the binding players

Fix a state, abbreviate $u=u(s)$, $Q=Q(s)$, and put $B=\{i:u_i=m_i(s)\}$. The intersection of $Q$ with just $y_i\ge u_i$ for $i\in B$ is $\{u\}$. A short segment from $u$ toward any other member would respect all strictly slack inequalities as well, contradicting (1).

When $B\ne\varnothing$, there is $\beta$ strictly positive on $B$, zero elsewhere, satisfying $\beta\cdot(y-u)\le0$ on $Q$. Maximize $\mathbf1_B\cdot(y-u)$ on $Q$ subject to the binding inequalities. The optimum is zero. LP duality gives nonnegative multiples of the constrained left sides which, added to the objective, give a function with maximum zero over $Q$. Its coefficients give $\beta$.

For each signed vector $\ell$, there exists $\alpha\ge0$ supported on $B$ such that
$$
                        (\ell-\alpha)\cdot(y-u)\ge0\qquad(y\in Q).       \tag{3}
$$
Minimize $\ell\cdot(y-u)$ under the same binding constraints and subtract their optimal nonnegative multiples. The resulting function has minimum zero on $Q$. Choose the multipliers once for each signed coordinate $d=\pm e_i$, then use a nonnegative linear combination according to the signed coordinate expansion of $\ell$. Thus $\alpha$ is bounded uniformly over bounded $\ell$ and all states. For $B=\varnothing$, the segment argument gives $Q=\{u\}$ and $\alpha=0$ suffices. Two consequences follow.

1. If $z\in Q$ satisfies $z_i\ge u_i-e$ on $B$, then (3) for both signs gives $\|z-u\|_\infty\le Ce$.
2. For any $H$-stage play from $s$ and bounded $\ell$, (2) gives $(\ell-\alpha)\cdot(E\bar g_H-u)\ge-C/H$. Apply it to the finitely many $p=\alpha(s,d)-d$, for which $V_p(s)=p\cdot u$ by (3), then sum with coefficients $|\ell_i|$.

## Block equilibrium and state prices

Use the deterministic schedules from Sections 1–2 of [the tight-security proof](tight-security-blocks.md). For $0<\theta<1$ take $\rho_n=\theta/[4(n+1)^2]$, $\nu_n=\rho_n/(n+1)^2$, $H_n=\lceil A(n+1)^q\rceil$, with $aq>4$ for the finite-horizon upper-minmax convergence exponent $a>0$. Take $A$ large enough that the floor error there is at most $\nu_n$. At the public start of a block select a simplex vector $\lambda$ by the rule below. Prescribe a finite subgame-perfect Nash equilibrium for objectives
$$
          A_i=E[W_i+\rho_n\lambda_i(\bar g_i-W_i)],\qquad W=u(S_{\rm end}).
$$
Backward induction selects independent mixed actions at every public history. Only the physical prescriptions are implemented.

At a history $h$ after $r$ stages in this block, normalize the remaining objective by its total remaining weight and write its honest conditional value as $Y_i(h)$, with endpoint $Y=W$. For $\lambda_i>0$ the denominator in physical-stage units is $L_i-r$, $L_i=H_n/(\rho_n\lambda_i)$. For zero $\lambda_i$, $Y_i=E[W_i\mid h]$. The block floor proof gives $Y_i(h)\ge m_i(s_h)-\nu_n$ at every history. For positive weight the finite-horizon comparison appends physical upper-minmax opponents from the observed endpoint. Replacing the resulting bounded terminal value by $W_i\ge m_i(S_{\rm end})$ preserves its lower comparison up to the finite-horizon convergence and integer rounding errors bounded there. For zero weight a best one-step reply for expected successor $m_i$ secures expected terminal $m_i$ at least $m_i(s_h)$ by its limiting Bellman equation. Optimality for the finite block gives both floors. Also $|Y_i(h)-E[W_i\mid h]|\le 2M\rho_n$ when $M$ bounds rewards and prices. Consequently $E[W\mid h]\in Q(s_h)$ respects the binding inequalities there to within $\nu_n+2M\rho_n$. The first geometric consequence gives at every legal history
$$
 \|E[W\mid h]-u(s_h)\|_\infty+\|Y(h)-u(s_h)\|_\infty\le C(\nu_n+\rho_n). \tag{4}
$$

Against any unilateral behavioral deviation by $i$, the one-step Nash inequalities give $E[Y_{i,t+1}\mid\mathcal F_t]\le Y_{i,t}+c_t$. Under honesty the conditional difference is at most $c_t$ in absolute value. The internal cost is at most $4M\rho_n/H_n$ per stage, from the normalized continuation identity. The boundary change from old endpoint $u(S_t)$ to the next block value is bounded by (4). Thus $\sum_t c_t\le C\theta$. Bounded optional stopping and (4) give $E_s u_i(S_T)\le u_i(s)+C\theta$ for every bounded pre-action stopping time $T$ under the deviation. Honest expected prices differ from the initial price by at most $C\theta$ at deterministic times. Under honesty subtracting the summably bounded predictable drift gives a bounded martingale. Thus $Y_t$ converges almost surely, and (4) makes the finite-valued $u(S_t)$ eventually constant almost surely.

## Choosing the weights

Let $s_j$ be the start state of block $j$ and let $H_n^*=\sum_{j\le n}H_j$. Set $D_n=\sum_{j\le n}H_j(u(s_j)-\bar g_j)/H_n^*$, $D_0=0$. In block $n$ take $\ell=D_{n-1}$ and $\alpha=\alpha(s_n,\ell)$ in (3). If $\alpha\ne0$, put
$$
 Z=\sum_{i\in B}\alpha_i/\beta_i,\qquad
 \lambda_i=\alpha_i/(\beta_i Z)\ (i\in B),\qquad \lambda_i=0\ (i\notin B).
$$
Here $Z>0$ has a uniform upper bound because $D_n$ is bounded and the state set is finite. Use any simplex vector if $\alpha=0$. At the block start $A_i=Y_i$, so $A_i\ge u_i(s_n)-\nu_n$ on $B$. For $\alpha\ne0$, multiplying by $\beta_i$ and summing gives
$$
 \beta\cdot(EW-u(s_n))+
 \frac{\rho_n}{Z}\alpha\cdot(E\bar g_n-EW)\ge-\nu_n\sum_i\beta_i .
$$
The first term is nonpositive because $EW\in Q(s_n)$. Thus $\alpha\cdot(E\bar g_n-EW)\ge-C\nu_n/\rho_n$, also trivially true for $\alpha=0$. By (4), boundedness of $\alpha$, and the second geometric consequence,
$$
 \ell\cdot E[u(s_n)-\bar g_n\mid\mathcal F_{\rm start}]
      \le b_n=C(\nu_n/\rho_n+\rho_n+H_n^{-1}).
$$
For $w_n=H_n/H_n^*\sim(q+1)/n$, expand the signed squared norm to obtain
$$
 E[\|D_n\|^2\mid\mathcal F_{\rm start}]
 \le (1-w_n)^2\|D_{n-1}\|^2+C(w_nb_n+w_n^2).
$$
The errors are summable. Adding their remaining deterministic tail to $\|D_n\|^2$ yields a convergent nonnegative supermartingale. Summing expectations gives $\sum_n w_n\|D_{n-1}\|^2<\infty$ almost surely, so the norm limit is zero. Partial final blocks contribute $o(1)$. Honest prices eventually stabilize, giving $N^{-1}\sum_{t\le N}(g_t-u(S_t))\to0$ almost surely.

## Uniform deviation comparison

Use the public alarm in Section 5 of [the tight-security proof](tight-security-blocks.md) with stage comparisons $g_{i,t}-u_i(S_t)$. For $\eta,\zeta>0$, choose a common finite $B_0$ so cumulative excess stays below $B_0+\zeta t$ at every date with honest probability at least $1-\eta$ at every start. Such a choice follows from the almost sure convergence just proved. The public identification theorem on the stopped honest profile assigns an incorrect label with probability $O_d(\sqrt{2\eta})$ under any unilateral deviation. At the first crossing $T$ (the pre-action date immediately after the crossing stage), punish the labeled player using actual independent upper-minmax opponents initialized at the observed successor. At a correct label their expected residual payoff per stage is at most $m_i(S_T)+\xi\le u_i(S_T)+\xi$ for every remaining duration at least $K_\xi$. Short tails cost at most $2M K_\xi$ in total, and the stage of first crossing adds at most $2M$ to the cumulative overrun. The expected price term over both parts is bounded by $\sum_{t=1}^NE_s[u_i(S_{t\wedge T})]\le N(u_i(s)+C\theta)$, coupling pre-alarm play to the unmodified blocks. An incorrect label adds at most $2MN$ times its probability. Honest averages are within $C\theta+2M\eta+o(1)$ of $u(s)$, by bounded convergence and the two-sided honest price bound. Choose $\theta,\zeta,\xi,\eta$ small, then one horizon threshold so the payoff error and the deviation gain over the actual honest payoff are below $\varepsilon$ in every state. [Public identification, Theorem 2.6](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf) · [Uniform upper minmax](https://ratio.huji.ac.il/files/dp295.pdf)

For uniqueness, take increasingly accurate uniform profiles and sufficiently large horizons. The bound (2) places the limiting honest payoff in $Q(s)$, while the finite-horizon best response against prescribed opponents and the upper-minmax convergence give each limiting coordinate at least $m_i(s)$. Apply (1).

## Scope and first remaining obstruction

The matching-pennies payoffs $(x,1-x,x)$, with agreement indicator $x$, give a nonvertex example with $u_3=1/2>m_3=0$. Duplicating the stage game at two deterministically alternating states produces a closed cycle with that nonvertex target. The active players' minmaxs are $1/2$, and the passive player's opponents can force disagreement. Each cooperative polytope is the segment $(z,1-z,z)$, $0\le z\le1$. [Previous vertex and regional results](efficient-security-polytope.md)

With multiple individually rational cooperative payoffs, the floors need not pin $EW$ to the chosen state price. They cannot give (3) for signed directions over the entire polytope. Indeed, choose $y\ne u$ individually rational and $\ell=u-y$. Then $\ell\cdot(y-u)<0$, while $\alpha\cdot(y-u)\ge0$ for every nonnegative $\alpha$ on coordinates binding at $u$. This failure holds even if $u$ is an exposed Pareto-efficient candidate. Selecting block equilibria with a narrower family of actual occupation and continuation payoffs remains a possible next step. The full conjecture remains unresolved here.

An independent reviewer reconstructed the LP duals, conditional endpoint pinning, signed block drift, and stopped-price punishment against unrestricted deviations. Verification is on paper. No Lean theorem or new computation is claimed.
