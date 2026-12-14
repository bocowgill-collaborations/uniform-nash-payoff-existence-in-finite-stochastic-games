# First-exit moments between marked triples

Use the five-player benchmark with $b=1/100000$, $M=3600$, and core ring $D,A,B,C$. The marked blocks start at a phase with three core hazards at least a fixed $\delta>0$. Write $x$ for the payoff at such a phase, $v$ for the payoff immediately after its transition conditional on survival, and $y$ for the payoff at the following mark. Keep the opening product and the payoff and best-response equations at that product. They become exact along vanishing-regret limits. The rest of the block is called the tail and can have unbounded length. The next mark itself is outside it. [Marked relation](uniform-subgame-perfection-marked-relation.md)

The constraints proved below hold for limits of physical marked blocks. They can be imposed as extra conditions on an outer relation used to exclude FC #7960 for this game. Every vanishing-regret sequence needed by the necessity direction of the marked characterization obeys them, whether or not a synthetic block with arbitrary boundary quotes would do so.

## Survival and the fifth payoff

Write $a_Q$ for honest first-exit mass on nonempty core quitting set $Q$, and $w_Q$ for the mass when the fifth player waits throughout. Simultaneous participation by the fifth does not change any prize on a core exit. Let $a_5$ be honest fifth-only mass, $s$ honest survival through the tail, and $\Lambda$ core survival. Products of waiting probabilities before an exit give
$$
\sum_Q w_Q=1-\Lambda,\qquad \sum_Q a_Q+a_5=1-s,\qquad
s w_Q\le\Lambda a_Q\le\Lambda w_Q.
$$
For the inequalities, the ratio of honest to core-only survival at each date lies between the corresponding ratio $s/\Lambda$ at the end and one. If $K$ is the core-only collision quote, bounded below by the positive collision floor, then
$$
v=s y+a_5R(\{5\})+\sum_Qa_Q R(Q),\qquad
K_v=\Lambda K_y+\sum_{|Q|\ge2}w_Q.
$$
The near equality between the fifth best response and its always-Wait value gives $v_5=1-3601K_v$ and $y_5=1-3601K_y$. Their difference in these equations gives the identity
$$
a_5=3601\left(\sum_{|Q|\ge2}(w_Q-a_Q)+(\Lambda-s)K_y\right).
$$
These are finite polynomial constraints, valid after taking limits even as the number of dates diverges.

There is a uniform positive lower bound on $s$ in limits of physical marked blocks. By the [positive-receipt barrier](uniform-subgame-perfection-positive-reset.md#a-bound-on-fifth-player-quitting), at sufficiently small regret every phase has some core quote less than $b/2$ and the fifth hazard is at most $\bar f<1$. On any interval of cumulative core hazard at most $\zeta=b/(32B)$, suppressing core quits changes every honest quote by at most $b/16$, by a coupling and the prize bound $B=3600$. With fifth survival $r$, suppression gives $b+r(U_{i,\mathrm{end}}-b)$. If $r\le b/(8B)$ this value is at least $3b/4$ for every core player. This contradicts the barrier. Greedily group a marked block into intervals of that cumulative hazard, preserving larger dates as singletons. Consecutive groups have combined cumulative hazard exceeding $\zeta$, so there are at most $J=\lceil2(A+1)/\zeta\rceil+2$ groups. Each grouped interval has core survival at least $1-\zeta$ and fifth survival at least $b/(8B)$. Each unmerged date has honest survival at least $d_0$. Thus $s_0=\min\{d_0,(1-\zeta)b/(8B)\}^{J}$ is a rational positive lower bound for the block, its tail, and every suffix.

There is also a next-date restriction on fifth-only exit. In any exact shifted limit of physical calendars with vanishing all-phase regret, $f_t>0$ implies $H_{t+1}\ge1/3601$ and $X_{t+1}/H_{t+1}\ge1/3601$. To prove this, the fifth player's mixing comparison gives $U_5(t+1)=0$. At least one core quote at $t+1$ is strictly negative. If two or more core players are active at $t$, write $S_i=\sum_{j\ne i}d_{ij}p_j$ for the joining adjustment in expected payoff, with $d_{ij}=10$ for a predecessor and $-30$ otherwise. Then $\sum_i p_i S_i\le-20\sum_{i<j}p_i p_j<0$. One active player therefore has negative effective next quote $f_tb+(1-f_t)U_i(t+1)$ by its indifference equation. With a sole active core player its effective next quote is zero, again giving a strictly negative next quote. With no core actor, immediate Quit pays zero to each and the positive-receipt barrier at arbitrarily small fixed levels implies that some current core quote is zero. For that player the exact waiting equation gives $0=f_tb+(1-f_t)U_i(t+1)$. In every case $H_{t+1}>0$ because a negative quote at an empty core phase would violate the immediate Quit comparison. The fifth recursion then gives $H_{t+1}\le3601X_{t+1}$ since $U_5(t+2)\ge0$. Independence gives $X\le H^2$ (the exactly-one probability is $(1-H)\sum_i p_i/(1-p_i)\ge(1-H)H$), proving both bounds. By shifted compactness, for any fixed $\alpha>0$ both bounds hold with $1/7202$ at sufficiently small all-phase regret when $f_t\ge\alpha$. This restricts the timing of any fifth reset with nonvanishing hazard.

## Two-sided bounds on payoffs when a player participates

For a core player $i$, define $q_i=\sum_{Q\ni i}a_Q$, $V_i=\sum_{Q\ni i}a_QR_i(Q)$, and
$$
E_i^\pm=\sum_Q a_Q(\pm R_i(Q))_++a_5(\pm R_i(\{5\}))_+.
$$
These sums include all honest exits inside the tail. At any interior date $t$ with honest survival $L_t$ from the tail start, the remaining unnormalized quote $L_tU_i(t)$ lies in $[v_i-E_i^+,v_i+E_i^-]$. This follows by subtracting the expected receipts before $t$ from $v_i$. As $L_t\in[s,1]$, define a lower bound $\ell_i$ by dividing $v_i-E_i^+$ by $s$ if it is negative and leaving it as is otherwise. Define an upper bound $u_i$ by dividing $v_i+E_i^-$ by $s$ if it is positive and leaving it as is otherwise. In the limit,
$$
\ell_i q_i\le V_i\le u_i q_i.
$$
For the upper comparison, the immediate Quit payoff $Q_i(t)$ is at most $U_i(t)+\eta$ in a block with regret at most $\eta$. Independence gives $\sum_t L_t p_i(t)Q_i(t)=V_i$ and $\sum_tL_t p_i(t)=q_i$. For the lower comparison, make a continuation deviation that forces Wait exactly on dates with $U_i(t)>Q_i(t)$ and follows the prescription otherwise. The gain from forcing Wait at such a date and then resuming is $p_i(t)(U_i(t)-Q_i(t))/(1-p_i(t))$, since the honest quote is a mixture of the two pure-action values. If $p_i(t)=1$, the strict inequality is impossible. Sum the gains with the live probabilities under the suppressing deviation, which dominate the honest live probabilities at the selected dates. The differences of future honest quotes telescope, including the actual endpoint quote. The total gain is at most $\eta$ and the one-date gains are at least $p_i(t)(U_i(t)-Q_i(t))$. Thus $\sum L_t p_i(t) U_i(t)\le V_i+\eta$. No term proportional to the number of dates is used.

There is also a cutoff-free sign test. If $v_i+E_i^-<0$, every residual quote is at most $v_i+E_i^-$, regardless of the lower survival bound. The payoff to Quit is at least $-31H_{-i}(t)$, where $H_{-i}$ is the probability of some other core quitter. Consequently $p_i H_{-i}$, the probability of a collision involving $i$, gives
$$
(-v_i-E_i^-)_+a_{\{i\}}\le31\sum_{Q\ni i,\ |Q|\ge2}a_Q
$$
in the limit. This and the participation bounds exclude two rational self-loops in the basic aggregate relation. [First witnesses and replay](../verification/fc7960/strict_construct_moment_loop.md)

## Restrictions on the composition of collision mass

For an opposite pair $i,i+2$ use cyclic subscripts and put $m=a_{\{i,i+2\}}$ and $t=\sum_{Q\supset\{i,i+2\},\ |Q|\ge3}a_Q$. In every physical marked-tail limit,
$$
t\ge m^2/7,\qquad
3m\le a_{\{i+1,i+2\}}+a_{\{i-1,i\}}.
$$
The same inequalities hold for the $w$ moments. Also the total triple (or larger) collision mass is at most $1/61$ of the total collision mass.

For the pointwise proof, a phase in an exact shifted physical limit has at most three active core players. If the two opposite players both act, a third must act, since an opposite active pair would have two negative quotes. Write $p,q$ for their hazards and $h$ for the extra hazard. Every triple hazard is at most $1/21$. The immediate Quit values of the opposite players are at most $-26q+(9+3602/21)h$ and $-26p+(9+3602/21)h$ by the payoff table. At least one of the two values must be nonnegative, so $h\ge\min(p,q)/7$. Let $J=pq(1-h)$ be the exact pair probability. Then $pqh\ge J^2/(7H)$ since $J/H\le\min(p,q)$. The linear inequality follows because the middle hazard of a triple is at least three times its lead hazard. Thus the exact pair of middle and last actors has probability at least three times that of the opposite pair of lead and last. For the triple share, the three exact pairs each have probability at least twenty times the probability of the triple, since each omitted actor has hazard at most $1/21$. [Exact support and hazard bounds](uniform-subgame-perfection-triple-transitions.md)

Normalize each pointwise comparison by $H$ (with zero at $H=0$). The resulting functions of the product are continuous even there because all normalized collision probabilities tend to zero as $H\to0$. The inequalities then hold with a uniform $o(1)$ error in physical calendars of vanishing regret, by shifting a violating phase to the start and taking an exact forward limit. Sum with weights $L_tH_t$, whose sum is at most one under either honest or core-only survival. Cauchy–Schwarz gives $\sum L_t J_t^2/H_t\ge(\sum L_tJ_t)^2$ when $\sum L_t H_t\le1$. This proves the quadratic inequality without bounding block length. The same weighted passage proves the two linear inequalities. A third exact rational self-loop passes the participation bounds and admits two exact opening dates and a literal independent-product first-exit law. It has positive opposite-pair mass and zero containing triple mass, so no timing can realize those moments with vanishing regret. [Exact witness and replay](../verification/fc7960/strict_moment_pairwise.py)

Independence gives another composition inequality before taking any limit. For disjoint nonempty core sets $Q,P$,
$$
s a_{Q\cup P}\le a_Q a_P,\qquad
\Lambda w_{Q\cup P}\le w_Q w_P.
$$
Indeed the stage masses with honest survival $L_t$ obey $a_Q(t)a_P(t)=L_tC_t a_{Q\cup P}(t)$. This follows by multiplying the independent core action probabilities. Also $L_t C_t\ge s$. Sum over dates and bound the sum of the same-date products by the product of the sums. Use the core-only survival in the same argument for $w$.

The singleton mass also bounds the adjacent pair masses in physical limits. If $i-1$ and $i+1$ are the predecessor and successor of $i$, then
$$
a_{\{i\}}\ge 2a_{\{i-1,i\}}+30a_{\{i,i+1\}},
$$
and likewise for $w$. For an adjacent pair, the two effective next quotes are $-30c/(1-c)$ and $10a/(1-a)$ with lead and last hazards $a,c$. The effective next quote is bounded between $-1$ and $5$. The upper bound on the physical core quote follows because any noncollision prize is at most four and the collision probability is at most the core-only bound $1/3601$ in the limit. Thus $a\le1/3$ and $c\le1/31$. For a triple with hazards $x,y,z$ in cyclic order, the lead comparison gives $30(y+z)\le(1-y)(1-z)$ and $x\le y/3$. The only actor with both adjacent rivals present is the middle. For it,
$$
\frac{2x}{1-x}+\frac{30z}{1-z}\le\frac{30(y+z)}{(1-y)(1-z)}\le1.
$$
The individual one-sided bounds also hold for the other two actors. The ratio of an adjacent pair stage mass to the singleton mass of $i$ is the other actor's odds. This gives the pointwise inequality on these exact supports. The positive part of its violation divided by $H$ is continuous with zero value at $H=0$, because it is bounded by a constant times $X/H$. Thus the same weighted limit argument yields the claimed moment bound for arbitrarily long physical tails.

## A tail must spend triple mass to break a strict adjacent configuration

Let $j$ be the cyclic successor of $i$. Fix a rational $\theta>0$. There is a rational $\mu_\theta>0$ such that every physical limiting tail satisfying
$$
v_i\le-\theta,\qquad v_j\ge b+\theta,\qquad y_j\le v_j-\theta
$$
has $\sum_{|Q|\ge3}a_Q\ge\mu_\theta$. The lower bound is uniform in tail length.

For an exact phase with at most two active core players, the [adjacent-persistence argument](uniform-subgame-perfection-negative-pairs.md#persistence-after-an-adjacent-phase) keeps both signs $U_i<0$, $U_j>b$. It uses only the current support, its next quotes, and the absence of opposite negative quotes. On a pair phase the negative magnitude of $i$ grows by a factor at least $30/31$, while the quote of $j$ grows by at least $10/9$. On the permitted singleton phase the respective factors are at least $30/26$ and one. Therefore the product $(-U_i)U_j$ grows by at least $100/93$ at every such date. Choose an integer $T$ with $(100/93)^T(\theta/2)(b+\theta/2)>B$. Since $-U_i\le1$ and $U_j\le B$, no exact prefix of length $T$ with the stated initial signs and margins $\theta/2$ can use only supports of size at most two. A shorter exact tail using only those supports cannot end with $y_j\le v_j-\theta/2$.

For a uniform positive threshold on the third hazard in the first $T$ dates, suppose it vanished along a sequence of physical tails with vanishing regret and the given endpoint margins up to $o(1)$. For infinitely many lengths at least $T$, extract a limit of their first $T$ actions and quotes. Otherwise extract a limit of the full tails with fixed length less than $T$. Both limits satisfy the exact constraints above and give a contradiction. Thus some rational $\lambda>0$ guarantees a phase with third hazard at least $\lambda$ for all sufficiently small regret under these margins. The finite search can use lengths $1$ through $T$, the exact one-stage comparisons, the exact quote bounds and no-opposite-negative disjunctions, and a bound $1/n$ on the third hazard. Use the low endpoint test only for lengths less than $T$. These closed tests are infeasible for sufficiently large $n$ by the same compactness argument. A strict smaller hazard bound then persists under small physical errors. The honest probability of reaching the phase is at least $s_0$ and the chance of three core quits there is at least $\lambda^3$. One may take $\mu_\theta=s_0\lambda^3$.

This bound excludes a fourth rational outer diagonal. Its only tail collisions are adjacent $D,A$. It passes the opposite-pair, triple-share, product, adjacent-pair, and participation bounds at each cut of a prefix of 25 exact incentive comparisons. Its post-mark quotes satisfy $v_D<0$ and $v_A>b$ while the returning mark has $y_A<b$. Hence every credible timing would require positive triple mass. A literal independent-product realization of the proposed tail gives $A$ a gain greater than $2/25$ from quitting at date 26, counting the mark as date one. [Exact encoding](../verification/fc7960/strict_moment_composition.py)

## Whole-block always-Wait equalities

For each player, pre-draw its planned first-quit date, taking value $\infty$ when it survives the tail. Planned dates are independent. Fix distinct arbitrary opponents' clocks only in the expectation, and let $g_i(t)$ be the expected payoff from deterministic quit date $t$, using the ending best-response quote on survival. All $g_i(t)$ are at most the current best-response value $D_i$. Averaging $g_i$ over the player's honest clock gives at least its honest payoff because the boundary $D$ dominates the boundary $U$. Its probability of the date $\infty$ is bounded below by $s_0$ in physical marked blocks. Thus the always-Wait value $g_i(\infty)$ is at most $\eta/s_0$ below $D_i$ and equals $v_i$ in the limit. The same argument applies to every suffix. These are counterfactual equations for deletion of each clock from the joint law, rather than independent choices of five exit distributions. The [finite clock-order tests](uniform-subgame-perfection-clock-orders.md) enforce this coupling and more general stopping-date comparisons.
