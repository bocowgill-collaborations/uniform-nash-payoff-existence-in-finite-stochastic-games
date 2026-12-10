# Diagonal reset clocks, terminal marks, and physical calendars

Let a finite stochastic game have live states $L$ and genuine permanent awards. Each player's physical upper minmax $m_i$ is constant on $L$. The live states communicate by physically closed products capped at $m$. This means honest support has no genuine exit, the supported transition graph connects every ordered pair, and the expected physical successor minmax under any unilateral override is at most $m_i$, keeping actual terminal receipts. Arbitrarily small cap slack suffices when the connecting products can be selected at each tolerance. Rewards have absolute value at most $M$. Let $H$ be the convex hull of positive-hazard pure physical rows' conditional terminal mean vectors.

**Theorem.** The game has a uniform Nash equilibrium payoff if $H\cap(m+\mathbb R_+^I)$ is empty. The same holds when this intersection is a singleton $p$ and every coordinate $i$ with $p_i>m_i$ is constant on the minimal face of $H$ containing $p$. This includes $p=m$. The physical profiles use ordinary public histories and independent behavioral strategies. The live-occupation alternative may pay a different vector from $p$.

## Regeneration

Fix a full-support law $\nu$ on $L$. In the auxiliary game, independently redirect to $\nu$ with probability $\eta$ after an ordinary live successor. Genuine exits remain genuine. For a stationary product $x$ let $P$ be the physical substochastic live matrix, $h=\mathbf1-P\mathbf1$, $R_i(z)$ the unconditional genuine-terminal receipt. Redirect also at genuine terminals to compute the invariant distribution and true-exit frequency

$$
 K=(1-\eta)P+[\eta\mathbf1+(1-\eta)h]\nu,\qquad \pi K=\pi,\qquad q=\pi h,\quad G_i=\pi g_i .
$$

Put $D=(I-(1-\eta)P)^{-1}$ and $\ell=1/[\eta+(1-\eta)q]$. Then $\nu D=\ell\pi$, the expected occupation before reset or true absorption. A cycle from $\nu$ ends in a true terminal with probability $\ell q$. For $q>0$, repeating cycles gives mean physical-attempt count to true exit $1/q$ from $\nu$, at most $1/(\nu_z q)$ from any start $z$. Starting from any $z$, pre-reset true-exit probability is at most $\ell q/\min\nu$. True-terminal mean from $\nu$ is $u_i=\pi R_i/q$ and the actual terminal mark law is $\mu(z,a,f)=\pi_z x_z(a)P(f\mid z,a)/q$.

For $\beta=1-\delta$, $D_\beta=(I-\beta(1-\eta)P)^{-1}$, entrywise

$$
 0\le D-D_\beta\le\delta D^2\le |L|(\delta/\eta)D.
$$

The first bound uses $1-\beta^k\le k\delta$. For any $j$, $D_{zj}=p_{zj}D_{jj}$ where $p_{zj}$ is the probability of reaching $j$ before killing, and $p_{zj}D_{jy}\le D_{zy}$. Sum over $j$, using $D_{jj}\le1/\eta$. Thus even arbitrarily rare marks have relative discount distortion $O(|L|\delta/\eta)$.

One cycle gives the exact discounted value $w_i=\nu V_i$ as the quotient of $\delta\nu D_\beta g_i+\beta\nu D_\beta R_i$ by $\delta\nu D_\beta\mathbf1+\beta\nu D_\beta h$. The denominator subtracts the discounted reset mass from one. Separating positive and negative reward parts gives, uniformly in profiles,

$$
 w_i=\frac{q u_i+\delta G_i}{q+\delta}+O_M(|L|\delta/\eta+\delta).
$$

At $q=0$ ignore the $u_i$ term. At an auxiliary stationary discounted Nash equilibrium, $V_i(z)\ge m_i-o(1)$ on any diagonal satisfying $\eta\operatorname{osc}_L m_i^\delta/\delta\to0$. Indeed, inserting the physical discounted upper minmax in the reset operator changes each row by at most $\eta\operatorname{osc}_L m_i^\delta$; use contraction and convergence of physical discounted upper minmax to $m_i$. Players may have different discounts.

When $q=o(\eta)$ and all discounts are $o(\eta)$, the preceding pre-reset true-exit bound and the expected time to reset or exit at most $1/\eta$ give uniformly in $z$

$$
 |V_i(z)-w_i|\le 2M(\delta/\eta+\ell q/\min\nu),\quad
 |U_i(z)-u_i|\le 2M\ell q/\min\nu ,
$$

where $U_i$ is the eventual true receipt when $q>0$. Stop at the first regeneration to prove both bounds. In particular all $h(z)\to0$. On a convergent subsequence set $c_z=\lim x_z$, $v_i=\lim w_i$. All $c_z$ are safe. Write $e_{zid}$ for the genuine one-step hazard conditional on own move $d$, $r_{zid}$ for its conditional receipt to $i$. Use an arbitrary bounded value when $e_{zid}=0$. Discounted Bellman at each state yields in the limit

$$
 e_{zid}^*(r_{zid}^*-v_i)\le0
$$

with equality on moves supported throughout the subsequence. Thus the limiting physical successor-minmax caps are $\le v$. The stationary equation makes $\pi^*$ balanced for the physical kernel $P(c)$. If $G^*\ge v$, its physical occupation, together with arbitrarily small mass on the assumed connecting products, implements $G^*$ even for a reducible $P(c)$. This includes $q=o(\alpha)$ at common discount $\alpha$. [Occupation implementation](survival-occupation-bridges.md)

## Fast absorption

If $q\gg\max_i\delta_i$, choose an integer $K$ with $qK\to\infty$ and $K\max\delta_i\to0$. Markov's inequality gives honest true exit by $K$ with probability $1-o(1)$ from all starts. Every deviation's virtual terminal receipt or physical cutoff floor has expectation $\le V_i(z)+o(1)$: resume the discounted profile at $K$ and use $V_i\ge m_i-o(1)$, then erase $K$ stages' discounting and flows at cost $O(MK\delta_i)$. Also $|U_i(z)-V_i(z)|\le 2M\delta_i/(\nu_z q)$. With a reusable robust endogenous sampler, simulate the finite virtual chance nodes using genuinely capped travel. For finite backward comparison choose the physical table of ceilings $V_i$ plus at most the remaining $O(K\delta_i)$ running and discount errors. All live ceilings cover the routing price $m$ after a uniform $o(1)$ translation. Choose sampler and route tolerances after $K$ so all finite-node approximation errors vanish. [Finite reset simulation](reset-bridge-implementation-audit.md)

The singleton or empty theorem below needs no physical sampler, even in this branch.

## Endogenous discounts

Write $d(t)=\sup_{i,\,0<\lambda\le\sqrt t}\operatorname{osc}_L m_i^\lambda$. Choose $B\to\infty$ slowly so $B\le t^{-1/8}$ and $B^3d(t)\to0$; put $\eta=tB^2$. Define $\rho_{zid}=\mu(z,a_i=d)$ and $E_i=\sum_{z,d}\rho_{zid}e_{zid}$. For fixed $b_i>0$ choose rate $t/B$ if $u_i-G_i\le-1/B$, rate $b_i t/(E_i+1/B)$ if $u_i-G_i\ge1/B$, and continuously interpolate between them. All rates are $o(\eta)$ and satisfy $\eta\operatorname{osc}m_i^\delta/\delta\to0$ uniformly. At a candidate $(x,\mu)$ freeze these rates, evaluating $\mu$'s terminal barycenter at $u$. Take each player's ordinary discounted one-step best replies to the other players at every state, using that player's discounted values under $x$. The mark correspondence is defined by $q\mu(z,a,f)=\pi_z x_z(a)P(f\mid z,a)$, allowing the full simplex of physically possible marks at $q=0$. Both correspondences have closed graph and nonempty compact convex values. Kakutani on products of mixed-action simplexes and the mark simplex gives a fixed point, whose frozen Bellman inequalities hold against unrestricted deviations. When there are no terminals take an arbitrary dummy $u=0$, with all actual hazards zero.

Pass to fixed supports and convergence of all bounded objects. If $q$ is at least of order $\eta$ on a subsequence, use fast absorption. Otherwise $q=o(\eta)$. If $q=0$ on a subsequence the occupation applies. In the other cases, $u_i^*<v_i$ implies $u_i^*<G_i^*$ and $q=O(t/B)$ by the renewal quotient. Every $j$ with $G_j^*<v_j$ would use its high rate at least of order $t$, forcing $v_j=G_j^*$, a contradiction. This gives the occupation in this case too. The remaining branch has $u^*\ge v\ge m$.

Call $(z,i,d)$ essential if both $e_{zid}^*$ and $\rho_{zid}^*$ are positive. If each essential move's receipt is $u_i^*$, the next section implements $u^*$. Otherwise some essential actor has $r_{zid}^*=v_i<u_i^*$ by Bellman equality. Its $E_i^*>0$ gives rate $O(t)$ and hence $q=O(t)$. If the occupation does not apply then some $G_j^*<v_j$. Every such actor uses a high rate and $q$ is at least order its rate by the renewal quotient, so $E_j^*>0$. On a further subsequence $q/t\to k\in(0,\infty)$. Write $S_i=\max(m_i,\max_{z,d:e_{zid}^*>0}r_{zid}^*)$ with an empty second maximum omitted. Every $S_i\le v_i$. Each essential actor has $S_i=v_i$. For all $i$,

$$
 u_i^*\ge S_i,\qquad E_i^*(u_i^*-S_i)=k^{-1}b_i(S_i-G_i^*)_+ .
$$

When $G_i^*<v_i$, apply the high-rate quotient and essential equality. For an essential actor with $G_i^*\ge v_i$, both endpoints of the quotient are at least $v_i$ and the exit weight is bounded below, so $u_i^*=v_i$. All nonessential actors have $G_i^*\ge v_i$. Some essential actor has strict surplus $u_i^*>S_i$ and live deficit $G_i^*<S_i$. Products and marks can depend on the predetermined positive weights $b$. This is a necessary residual configuration for failure under the stated assumptions when the proper branch can be physically implemented. [Regional clock antecedent](regional-adaptive-clocks.md)

## Deterministic physical calendar

Suppose $\max_z h(z)\to0$, $q>0$, the mark law has limiting mean $p\ge m$, all pure physical successor-minmax caps at the limiting products are $\le p$, and all essential own moves have $r_{zid}^*=p_i$. Choose $\max_z h(z)\ll\kappa\ll1$. In each period prescribe $k_z=\lfloor\kappa\pi_z/q\rfloor$ copies of each state's physical attempt $x_z$, in any deterministic order, physically routing to the next attempt's state after survival. First consider instantaneous sure travel. The sum of hazards per period is $\kappa+O(|L|\max h)$. Rounding changes the sum of mark masses before within-period survival by at most $|L|\max h$ in total mass variation. All within-period survival factors differ from one by $O(\kappa)$, including after cyclic rotation. Therefore the true-exit law until eventual success differs in total variation by $O(\kappa+|L|\max h/\kappa)$ from $\mu$, uniformly in starting phase. In particular all exact continuation values $U_i(j)$ tend uniformly to $p_i$. Each fixed calendar has finite honest mean to exit.

At phase $j$ put $B(j)=U_i(j)-p_i$ and $B=0$ at exits, and define the own terminal-promise score for action $d$,

$$
 k_{jd}=e_d(r_d-p_i)+\mathbb E[\Delta B\mid j,d].
$$

Honest conditional mean is zero by the exact recursion for $U_i$. The honest drift of $B$ itself is $-h_j(r_j-p_i)$. Expanding $\Delta(B^2)$ and summing to exit gives

$$
 \mathbb E\sum(\Delta B)^2\le 4M\|B\|_\infty\,\mathbb E\sum h_j=4M\|B\|_\infty.
$$

Use finite truncations, finite honest mean at fixed calendar, and almost sure exit. Conditional Jensen controls the honest sum of squares of the second score terms. The expected sum of squares of the first terms is the sum of actual $(z,i,d)$ exit shares times $e_{zid}(r_{zid}-p_i)^2$, tending to zero by the essential condition and mark-law convergence. This energy proof applies also directly in the auxiliary state chain to $B(z)=U_i(z)-u_i$ using the $O(q/\eta)$ coalescence, without a lower bound on stationary state mass.

Flag unsupported moves and those having positive limiting conditional hazard but zero limiting exit share. The honest expected number of flags before exit tends to zero by dividing each flagged true-exit share by its hazard. All unflagged own scores tend uniformly to zero. Cut off at the first flag, true exit, positive cumulative own-score crossing $\xi$, or a finite deadline. Choose $\xi\downarrow0$ slowly relative to the square root of the honest total score energy, and choose the deadline so honest survival tends to zero. The honest live cutoff probability vanishes by Doob's inequality for each player's score martingale.

Against any unilateral deviation, telescope its reference $U_i$ through the stopped tree. Until its own first flag the conditional expected increment for each chosen move is its score. Through a nonflagged stage ending the test, the realized sum of scores is at most $\xi+\max_{\rm unflagged}|k_{jd}|$. At a nonflagged live cutoff the actual floor is at most $U_i(j+1)+o(1)$; on its own flagged move the unconditional assigned true receipt or physical successor floor is at most $p_i+o(1)\le U_i(j)+o(1)$ by the physical cap. This single bound is charged on the flagged move even with simultaneous alarms. Other actors' alarms may stop the process under a deviation. They cause the same single live cutoff or genuine receipt. Their probabilities under a deviation need no bound.

Replace each scheduled transfer, including the initial approach, by a closed capped route, stopped on an unsupported move or at a large finite deadline. The finite union of honest travel failures has probability $o(1)$ by choice after the entire calendar and its attempt deadline. No transfer earns a stage reward in the terminal comparison. Successful travel restarts at exactly the prescribed next phase. If travel fails on supported play the actual floor is at most $U_i(j+1)+o(1)$. If the deviator first uses an unsupported travel move, its conditional expected true receipt or actual successor floor is at most $m_i+o(1)\le U_i(j+1)+o(1)$. This one-time replacement is legitimate for arbitrary stopping choices during the transfer by conditional expectation from its first interrupted move; before interruption its reference is constant. An attempt ending with surviving transition has already been scored at $U_i(j+1)$, so no duration-dependent accumulation arises. All virtual timeouts use actual successor floors. The finite honest-rare cutoff theorem gives physical uniform strategies with a common threshold over finitely many starts, horizons and all behavioral deviations. [Finite-prefix implementation](minmax-timeout.md)

## Singleton or empty

In fast absorption, $U(z)\in H$ from every start by disintegration over actual absorbing rows, and $U_i(z)\ge m_i-o(1)$ by the discounted comparison and mean time bound. The empty case is impossible, and in the singleton case all $U(z),V(z)\to p$. Limiting Bellman inequalities give all physical caps at most $p$, and equality $r_{zid}^*=p_i$ on each supported positive-hazard move. If some $h(z)^*>0$, repeat its limiting product at $z$, returning physically after each survival. Honest one-attempt conditional mean is $p$ and each own action satisfies $e_dr_d+(1-e_d)p_i\le p_i$ by Bellman. Bounded repetition and capped travel implement $p$ by the same cutoff argument. When every $h(z)\to0$, apply the deterministic calendar; its reference mark barycenter tends to $p$ since $\mu$ has mean $\nu U$.

In the remaining branch $q=o(\eta)$ either the live occupation implements or $u^*\ge v\ge m$. The empty case forbids the latter. For the singleton, $u^*=p$. Every pure physical positive-hazard row with positive limiting exit share has conditional mean in the minimal face of $H$ containing $p$, since the convex combination of these means is $p$. For any retained own move of positive limiting exit share, its conditional terminal receipt is the corresponding weighted mean of those pure rows by disintegration. Thus a slack actor essential at that move receives $p_i$ there by face constancy. For a binding actor $v_i=p_i=m_i$, so its essential moves receive $p_i$ by supported Bellman equality. All caps are at most $v\le p$ and the calendar applies. This proves the theorem. A flat-coordinate assumption is needed here only on the retained essential own moves' actual conditional means.

These are paper arguments. One reviewer independently reconstructed uniform state coalescence. A second reviewer reconstructed the deterministic calendar, honest score energy, stopping and travel under unrestricted deviations, conditional mark disintegration, and the fast-absorption and critical branches of the singleton and empty result. No build or solver was run. For an unrestricted heterogeneous hull the strict essential surplus may remain. General finite games also require progress beyond common floors and capped physical connectivity.
