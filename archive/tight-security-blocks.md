# Uniform Nash equilibrium at tight upper-minmax payoffs

## Theorem

Consider a finite stochastic game with public states and actions, simultaneous moves and independent behavioral randomization. Let $m_i(s)$ be player $i$'s uniform upper minmax against independent opponents. Suppose the stage payoffs sum to $C$ and $\sum_i m_i(s)=C$ in every state. Then the game has the uniform Nash equilibrium payoff $m$. For each $\varepsilon>0$ a single profile and threshold serve every initial state, every unilateral behavioral deviation and every longer Cesàro horizon. If a uniform payoff exists it must dominate the upper minmax and sum to $C$, so $m$ is the unique such payoff.

The proof permits state changes between states with identical price vectors $m(s)$. Its only requirements on the sum of stage payoffs are used in Section 4 and are relaxed at the end. Let $d\ge1$ be the number of players and choose $M\ge1$ bounding all absolute rewards and prices. Constants implicit in the estimates below depend on the game, including $d$, but are independent of the history, horizon, and tolerated error.

## 1. A rate for the finite-horizon minmax

Write $m_{k,i}$ for the $k$-stage upper minmax and $v_i^\delta$ for the discounted upper minmax with weight $\delta$ on the present stage. Against fixed public rivals a player has a best response; the rivals minimize using a product distribution on their current actions. Backward induction gives the finite-horizon Bellman recursion. The discounted equation is
$$
 v_i^\delta(s)=\min_{x_{-i}\ {\rm product}}\max_{a_i}
 \{\delta g_i(s,a_i,x_{-i})+(1-\delta)P_{a_i,x_{-i}}v_i^\delta\}.
$$
The right side is a contraction for $0<\delta<1$, uniformly in the finite state space. Its graph is semialgebraic by real quantifier elimination on the finite product of simplexes. Uniqueness makes each bounded coordinate of $v_i^\delta$ semialgebraic in $\delta$; its limit is $m_i$ by the independent-opponent upper-minmax theorem. A one-variable Puiseux expansion at zero, differentiated on a sufficiently short interval, gives $a\in(0,1)$ with $\|v_i^\delta-m_i\|_\infty=O(\delta^a)$ and $\|\partial_\delta v_i^\delta\|_\infty=O(\delta^{a-1})$. A constant germ satisfies both bounds. Take a common $a$ for the finitely many coordinates. [Neyman, algebraic tools](https://ratio.huji.ac.il/files/dp272.pdf) · [Neyman, uniform upper minmax, §1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

At $\delta=1/k$, replacing $v_i^{1/k}$ on the right of its fixed-point equation by $m_{k-1,i}$ gives $m_{k,i}$. Consequently
$$
 k\|m_{k,i}-v_i^{1/k}\|_\infty
 \le (k-1)\|m_{k-1,i}-v_i^{1/(k-1)}\|_\infty+
 (k-1)\|v_i^{1/(k-1)}-v_i^{1/k}\|_\infty .
$$
The last term is $O(k^{-a})$ by the derivative estimate. Summation gives $\max_i\|m_{k,i}-m_i\|_\infty\le C_0k^{-a}$ for a finite $C_0$. Passing to the limit in the discounted Bellman equation also gives $\min_{x_{-i}}\max_{a_i}P_{a_i,x_{-i}}m_i=m_i(s)$. Uniform upper-minmax punishments in the original game are needed only after the alarm in Section 5. The rate above concerns finite-horizon values and does not require a rate for those punishments.

## 2. Finite blocks with a terminal payment

Fix $0<\theta<1$. The physical play is divided into deterministic blocks $n=1,2,\ldots$. Put
$$
 \rho_n=\frac{\theta}{4(n+1)^2},\qquad
 \nu_n=\frac{\rho_n}{(n+1)^2},\qquad H_n=\lceil A(n+1)^Q\rceil .
$$
Take an integer $Q$ with $aQ>4$ and then $A$ sufficiently large, depending on $\theta$, as justified below. At the start of a block choose a vector $\lambda$ in the player simplex by the public rule in Section 4. Hold it fixed within the block. In this paragraph suppress $n$. If $S'$ is the state immediately after the last transition, put $W_i=m_i(S')$. The auxiliary payoff for the block is
$$
 A_i=\mathbb E[W_i+\rho\lambda_i(\bar g_i-W_i)],\qquad
 \bar g_i=H^{-1}\sum_{\ell=1}^H g_{i,\ell}.
$$
This payment is used only to prescribe physical actions. Backward induction, selecting a finite simultaneous Nash equilibrium in independent mixed actions at every public history, gives an equilibrium of the entire finite block and every continuation. Selections can be fixed deterministically in advance for all histories needed by the construction. Public histories are countable.

For $\lambda_i>0$ write $L_i=H/(\rho\lambda_i)$. At a pre-action history $h$ after $r<H$ completed stages of the block, $Y_i(h)$ denotes the honest remaining payoff divided by $L_i-r$, giving each remaining physical stage weight $1/(L_i-r)$ and the terminal price weight $(L_i-H)/(L_i-r)$. For $\lambda_i=0$ let $Y_i(h)=\mathbb E[W_i\mid h]$. In both cases use the continuation law specified at $h$, even at histories off the equilibrium path. At the endpoint set $Y_i=W_i$.

We have the uniform floor $Y_i(h)\ge m_i(s_h)-\nu_n$. To prove it for positive $\lambda_i$, first use an integer total horizon $L_i'$ equal to the nearest integer to $L_i$. Against the block rivals from $h$, append after the endpoint rivals who upper-minimize the actual $L_i'-H$ stage game from the observed state. Every deviating continuation then earns at most $m_{L_i'-H,i}(S')$ on average. The best response to these rivals over all $L_i'-r$ stages earns at least $m_{L_i'-r,i}(s_h)$. Replacing the endpoint's physical continuation by $W_i$ loses at most $C_0(L_i'-H)^{-a}$ in the normalized comparison. On every strategy the remaining payoff for the real horizon parameter differs from the integer-parameter expression by $O(M/(L_i-H-1))$, since this is a change of at most one unit in the terminal length. Taking best responses preserves the comparison. The profile used is optimal for the real-parameter block against its own prescribed rivals. Since $L_i-H\ge H$, the total loss relative to $m_i(s_h)$ is bounded by $O(H_n^{-a}+H_n^{-1})$. The choices of $Q,A$ make this at most $\nu_n$ simultaneously for all $n$, all states and all $\lambda$. For zero $\lambda_i$, choose at each history a best pure action for expected next $m_i$. The limiting Bellman inequality makes $m_i(s_t)$ a submartingale under this response, which ensures terminal expectation at least $m_i(s_h)$.

The honest remaining value differs from the conditional honest expectation of $W_i$ by at most $2M\rho_n\lambda_i$, because the physical fraction remaining is $(H-r)/(L_i-r)\le H/L_i$. In particular $|\sum_iY_i-C|\le2M\rho_n$. Combining this with the floors and $\sum_i m_i(s_h)=C$ yields
$$
 m_i(s_h)-\nu_n\ \le\ Y_i(h)\ \le\
 m_i(s_h)+2M\rho_n+(d-1)\nu_n.                              \tag{1}
$$
This applies to every legal public history, regardless of who induced it.

## 3. Controlling the state price under deviations

Index physical stages by $t\ge1$. The pre-action information $\mathcal F_t$ includes the current state $s_t$ and all earlier joint actions and transitions. Rewards are functions of the observed state and joint action. Let $Y_{i,t}$ be the current block value at this history; at a block boundary this denotes the new block's initial value. At the last transition of the previous block the old endpoint value had instead been $m_i(s_t)$, a difference bounded by (1).

At an internal step with $\lambda_i>0$, the one-step Nash inequality against any action of $i$ gives
$$
 \mathbb E[Y_{i,\mathrm{next}}^{\rm old}\mid\mathcal F_t]
 \le Y_{i,t}+\frac{Y_{i,t}-\mathbb E[g_{i,t}\mid\mathcal F_t]}{L_i-r-1}.
$$
The superscript refers to the current block, using $W_i$ at its endpoint. For zero $\lambda_i$ omit the fraction. Honest play gives equality, including for zero $\lambda_i$. The absolute value of the fraction is at most $2M/(L_i-H)\le 4M\rho_n/H_n$. Adding the cost of starting new blocks from (1), there is a deterministic nonnegative sequence $(c_t)$ with $\sum_t c_t\le C_1\theta$ such that, for any unilateral behavioral deviation by $i$,
$$
 \mathbb E[Y_{i,t+1}\mid\mathcal F_t]\le Y_{i,t}+c_t.
$$
Under honesty the conditional difference has absolute value at most $c_t$. These statements hold also for arbitrary conditional mixtures at each public history.

Subtracting $\sum_{j<t}c_j$ gives a supermartingale for the deviating player. From (1), bounded optional stopping at any pre-action stopping time $\tau\le N$ gives $\mathbb E[m_i(s_\tau)]\le m_i(s_1)+O(\theta)$ uniformly over $N$. Under honest play the two-sided estimate holds at each deterministic date. Also under honesty $Y_{i,t}$ converges almost surely: subtract its predictable drift to obtain a bounded martingale, and the total absolute drift is bounded by $\sum_t c_t$. By (1), $m_i(s_t)$ converges to the same limit. Since the set of possible price vectors is finite, the price vector is eventually constant on almost every honest path; the state itself may continue changing.

## 4. Choosing the weights from the realized payoff shortfalls

Write $S_n=\sum_{j=1}^nH_j$, $s^{(j)}$ for the state at block $j$'s start and
$$
 D_n=S_n^{-1}\sum_{j=1}^n H_j\big(m(s^{(j)})-\bar g_j\big),\qquad D_0=0 .
$$
Use $\lambda=(D_{n-1})_+/\|(D_{n-1})_+\|_1$ if the denominator is positive and any fixed simplex point otherwise. This selection depends only on public information at the start of block $n$.

All expectations in the next calculation are conditional on the block start and use the prescribed profile. Summing the exact block payoffs gives
$$
 \sum_iA_i=C+\rho_n\lambda\cdot\mathbb E[\bar g_n-W] .
$$
Their floors give $\lambda\cdot\mathbb E[\bar g_n-W]\ge-d\nu_n/\rho_n$. Also $\|\mathbb E W-m(s^{(n)})\|_\infty=O(\rho_n+\nu_n)$ by (1) and the physical-fraction bound. It follows that the conditional expectation of $\lambda\cdot(m(s^{(n)})-\bar g_n)$ is at most $b_n=O(\nu_n/\rho_n+\rho_n)=O((n+1)^{-2})$.

For completeness let $V(x)=\|x_+\|_2^2$ and $w_n=H_n/S_n$. The inequality $V(x+y)\le V(x)+2x_+\cdot y+\|y\|^2$ and the deterministic bound $\|D_j\|_\infty\le2M$ give
$$
 \mathbb E[V(D_n)\mid\mathcal F_{S_{n-1}+1}]
 \le(1-w_n)^2 V(D_{n-1})+C_2(w_nb_n+w_n^2).
$$
Here $w_n\sim(Q+1)/n$. Put $a_n=C_2(w_n b_n+w_n^2)$, increasing the positive constant if necessary. The process $V(D_n)+\sum_{k>n}a_k$ is a nonnegative supermartingale at block endpoints, so it converges almost surely. Summing expectations of the displayed bound gives $\sum_n w_nV(D_{n-1})<\infty$ almost surely. Since $\sum w_n=\infty$, the limit of $V(D_n)$ is zero. Under the constant-sum hypothesis the coordinate sum of $D_n$ is zero, so the whole vector tends to zero almost surely. A partial final block changes the average by $O(MH_n/S_{n-1})\to0$. The eventually constant price on each honest path also lets us replace each block-start price by its actual stage price. We have proved
$$
             \frac1N\sum_{t=1}^N(g_t-m(s_t))\longrightarrow0
                 \quad\text{almost surely under honest play}.   \tag{2}
$$
Bounded convergence and Section 3 imply that, from each start, the unmodified honest expected payoff average differs from $m(s_1)$ by at most $O(\theta)+o_{N\to\infty}(1)$. All $o_N(1)$ statements here keep the chosen profile fixed.

## 5. The public alarm and the original Nash inequalities

Fix additional small positive numbers $\beta,h,\xi$. By (2), choose finite $B$ so that with honest probability at least $1-h$, simultaneously at all dates $t$ and in all coordinates $i$,
$$
 \sum_{u=1}^t(g_{i,u}-m_i(s_u))\le B+\beta t .
$$
This follows by taking a high quantile of the finite random supremum of the left side minus $\beta t$ over dates and players. Take the maximum of finitely many thresholds over initial states. At the end of the first stage that violates an inequality, alarm at the following pre-action history, after observing its physical successor. Write $\mathcal T$ for this pre-action date, with infinity allowed.

Give each alarm history a deterministic deviator label such that under any one player's unilateral deviation, the probability of alarming and blaming someone else is $O_d(\sqrt{h'})$ for any $h'>h$. This is the public identification theorem applied to the stopped honest profile. Encode transitions as public moves of an additional chance participant acting after the simultaneous actions, with fixed prescriptions at inactive turns. After an alarm prescribe deterministic padding forever in this identification problem, so the label of the padded history is determined at the finite alarm prefix. Any chance label may be reassigned to a strategic player. A unilateral deviator extended by the same padding has the required stopped law. This constructs a deterministic rule on ordinary public histories. [Alon, Gunby, He, Shmaya and Solan, Theorem 2.6](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

Play the foregoing blocks until an alarm and then direct the other players to use an independent upper-minmax punishment of the labeled player, freshly initialized at the actual state. Fix one such punishment for each label and initial state with tolerance $\xi$ at every residual horizon at least $K_\xi$, taking a finite maximum of thresholds. A short residual costs at most $2M K_\xi$ in unnormalized payoff. Honest play changes with probability at most $h$, changing each expected average by at most $2Mh$.

Against any behavioral deviation by $i$, couple its actions before the alarm to the same actions in the unmodified block profile, using any legal extension after that date. For the monitored actual rewards before $\mathcal T$, the cumulative excess relative to the stage prices is at most $B+\beta N+2M$ through the earlier of date $N$ and the crossing stage. The last $2M$ bounds a single overshoot. At a correctly attributed alarm, the remaining expected total is at most its duration times $m_i(s_\mathcal T)+\xi$, plus $2M K_\xi$. A wrong label contributes at most $2MN$ times its probability in the overall expected comparison. Thus the sum of the price terms, before and after the alarm together, is precisely $\sum_{t=1}^N m_i(s_{t\wedge\mathcal T})$. For each $t$ apply the stopped-price estimate of Section 3 to $t\wedge\mathcal T$ in the coupled block play. It follows that
$$
 \gamma_i^N(s,\tau_i,\widehat\sigma_{-i})
 \le m_i(s)+O(\theta+\sqrt{h'}+\xi)+\beta+
              (B+2M+2MK_\xi)/N
$$
for every initial state and every unilateral deviation. The bound is uniform even when the deviation is chosen for that horizon.

For prescribed tolerance choose $\theta,\beta,h',h,\xi$ so the constant errors in this bound and in both directions of the honest estimate sum to less than $\varepsilon$, with $0<h<h'$. Then choose the single large-horizon threshold to handle the honest $o_N(1)$ and the displayed finite numerator, for the finitely many starts. This gives both $|\gamma_i^N(s,\widehat\sigma)-m_i(s)|\le\varepsilon$ and the gain bound relative to the actual honest payoff. The calendar, publicly computed weights, alarm and punishment do not depend on the evaluation horizon.

## Relaxation to a supporting payoff inequality

The construction still applies if $\sum_i m_i(s)=C$ at every state and **every feasible invariant joint state-action occupation has total stage reward at most $C$**. This includes stage sums bounded above by $C$. Indeed on almost every path, every accumulation point of the empirical joint state-action frequencies satisfies flow balance. For each successor, subtract its conditional transition probability from its realized indicator and apply the bounded martingale strong law, accounting for the difference of one endpoint in arrival and departure counts. Thus the limsup of the empirical total reward is at most $C$. In Section 4 this gives $\liminf\sum_iD_{n,i}\ge0$ almost surely. Since all positive parts tend to zero, every negative part tends to zero as well. All other uses of the sum identity concerned only $W=m(S')$, so the rest of the proof carries over verbatim. The same occupation bound in expectation, by the finite-state balance residual and compactness, shows each uniform payoff has total at most $C$, giving uniqueness again.

More generally, rescale the players' payoffs and minmaxs by any fixed strictly positive weights and set $u(s)=\sum_i m_i(s)$ in the rescaled units. It suffices that
$$
 P_a u(s)\le u(s)\quad\text{for every pure joint action at every state},\qquad
 \sum_{s,a}\mu(s,a)\big(\textstyle\sum_i g_i(s,a)-u(s)\big)\le0
       \quad\text{for every feasible invariant occupation }\mu .
$$
For the first condition $P_a u(s)$ denotes expected successor $u$. Under any profile and from any public history the expectation of the endpoint $u(S')$ is at most its current value. The floor proof from Section 2 is unchanged, and $\sum_i Y_i(h)\le\mathbb E[u(S')\mid h]+2M\rho_n\le u(s_h)+2M\rho_n$ gives (1). At the block start, summing the root floors gives $\rho_n\lambda\cdot\mathbb E[\bar g_n-W]\ge u(s^{(n)})-\mathbb E u(S')-d\nu_n\ge-d\nu_n$. The conditional mean price and directional estimate in Section 4 therefore still hold. Section 3 already proves stabilization of the honest state price without assumptions on realized stage sums. Replacing block-start $u$ by the actual stage $u(s_t)$ costs $o(1)$ in the cumulative honest average. The invariant-occupation condition then gives $\liminf\sum_iD_{n,i}\ge0$, and (2) follows. For uniqueness, the expected finite-horizon occupation has balance residual $O(1/N)$ regardless of the profile. Compactness gives a uniform upper bound $o(1)$ on the mean total reward minus the contemporaneous $u$. Since $\mathbb E u(s_t)\le u(s_1)$, every uniform payoff vector has sum at most $u(s_1)$ and dominates the respective $m_i(s_1)$. A bounded potential difference in stage rewards likewise has uniformly $O(1/N)$ effect on the expected average by telescoping.

This is a paper proof. The block construction and its global stopping argument have not been checked in Lean. The general case in which the stated upper-minmax prices leave a surplus under all such supporting payoff tests is open.
