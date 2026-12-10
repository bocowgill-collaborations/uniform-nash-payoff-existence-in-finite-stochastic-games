# A continuation obstruction for linking single-subsidy quitting modes

The [hierarchical opponent-test construction](asymmetric-robust-quitting-obstruction.md) can produce rare stationary products whose true conditional receipts cover every own solo payoff, with only one active quitter receiving substantially more. That construction's static obstruction excludes a single reweighting. The argument below tests a different possibility: changing the subsidized player as time passes, using actual continuation after survival. It permits arbitrarily many phases, arbitrary widths, and unrestricted strategies after the tested prefix. The resulting inequality also identifies which other physical modes an approximate Nash strategy must use in this game.

## Physical game and exact indifferences

Use four players with partners $12,34$. The diagonal entries of $A$ are zero, partner entries are $4$, and all other entries are $-1$. At a nonempty quitting set $J$ each quitter receives $4$ and each waiter $i$ receives $4+\sum_{j\in J}A_{ij}$. All terminal rewards are positive; the waiting live flow is zero. In the following calculations subtract $4$ from all payoffs, including the payoff on perpetual waiting, now $-4$. A player's quit gives zero for every rival tuple.

At each surviving public history there is exactly one next-date product $p_t$, with honest hazard $h_t=1-\prod_i(1-p_{it})$. The unconditional centered receipt to $i$ if a rival exits on a date when $i$ waits is
$$
 c_{it}=(A p_t)_i.
$$
No approximation by a singleton law is made here; payoffs are additive even on joint rival exits. If $i$ is prescribed to mix at $t$, exact indifference requires its centered continuation $u'_i$ after all wait to satisfy
$$
 0=c_{it}+\prod_{j\ne i}(1-p_{jt})u'_i.
$$
In exact terminal Nash play, any reached continuation on the unique survival history pays at least zero, since $i$ can quit for certain at once. Hence $c_{it}>0$ prevents a genuinely mixed $i$ at that date. In particular no all-interior product with $Ap_t\ge0$ and $p_t\ne0$ occurs on path in an exact terminal equilibrium, even with arbitrary future continuations. The [hierarchical branch](asymmetric-robust-quitting-obstruction.md) has precisely this property; its limiting directions include all four nonnegative coordinate axes in the space of $c_t$.

## A finite suppression deviation

Let $S_t=\prod_{u\le t}(1-h_u)$ be honest survival; $S_0=1$. Let $L_{it}=\prod_{u\le t}(1-p_{iu})$ be player $i$'s own accumulated probability of waiting. On a finite prefix without a certain quit, its probability of survival against a deviation that always waits is $S_t/L_{it}$. Consider waiting through date $T$ then reverting to the given continuation after all wait. Its exact gain over honest play is
$$
 \sum_{t=1}^T S_{t-1}
    \left(\frac1{L_{i,t-1}}-1+p_{it}\right)c_{it}
  +S_T\left(\frac1{L_{iT}}-1\right)u'_{i,T}.
 \tag{1}
$$
Here $u'_{i,T}$ is the true centered value in the given continuation. Every probability in (1) is for a public history; independent behavioral randomization in an ordinary quitting game supplies the product factors. If the root regret is at most $\varepsilon$, following the profile to date $T$ and then quitting gives $S_T u'_{i,T}\ge-\varepsilon$. Thus the last term of (1) is at least $-\varepsilon/S_T$. It includes all subsequent strategies, even off-path prescriptions reached when the deviator suppresses its stops. Also $4S_\infty\le\varepsilon$: follow to a late date and quit on survival; the unconditional contribution of genuine honest terminal receipts occurring later tends to zero.

For $q=1/2,1/4$ let $T_q$ be the first date with $S_t\le q$, finite when $\varepsilon<1$. If every product through $T=T_{1/4}$ has $Ap_t\ge0$ and $h_t\le1/4$, then every coordinate $p_{it}\ge h_t/12$. Indeed $A^{-1}$ has entries between $1/24$ and $7/24$ (its first column is $(1,7,2,2)/24$ and the others follow by symmetry), and $\sum_i c_{it}=2\sum_i p_{it}\ge2h_t$. Since $-\log(1-h)\le4h/3$ on this interval, by $T_{1/2}$ every player has accumulated at least $(\log2)/16$ own hazard. Thus $1/L_{i,t-1}\ge 2^{1/16}$ at later retained dates. Moreover $S_{T_{1/2}}\ge3/8$, $S_T\le1/4$, and $S_T\ge3/16$. Summing (1) over players, its cash terms are nonnegative before $T_{1/2}$ and at least
$$
 2(2^{1/16}-1)(S_{T_{1/2}}-S_T)\ge (2^{1/16}-1)/4
$$
afterward. Bounding each gain by $\varepsilon$ and each possible tail loss by $16\varepsilon/3$ gives
$$
 \varepsilon\ \ge\ \frac{3(2^{1/16}-1)}{304}.
$$
Consequently a macroscopic opening prefix of the hierarchical endpoint modes cannot be repaired by switching modes on survival or by any continuation after the prefix.

## A robust restriction on all approximate equilibria

For an arbitrary profile define the probability mass of exits at large-hazard dates and the expected negative waiting receipts by
$$
 H_{\rm big}=\sum_{h_t>1/4}S_{t-1}h_t,\qquad
 D^-=\sum_t S_{t-1}\sum_i(c_{it})_- .
$$
When $H_{\rm big}<1/16$, each retained $h_t$ through $T_{1/4}$ is at most $1/4$; otherwise the individual large-hazard exit mass would exceed $1/16$. For any sign pattern of $c_t$, the bounds on $A^{-1}$ give
$$
 p_{it}\ge \frac{h_t}{12}-\frac14\sum_j(c_{jt})_- .
$$
Since $S_{t-1}>1/4$ on the retained window, by the half-survival crossing every player's cumulative own hazard is at least $(\log2)/16-D^-$. If $D^-\le(\log2)/32$, its cash coefficient $1/L_{i,t-1}-1+p_{it}$ in (1) is therefore at least $2^{1/32}-1$ after that crossing. All such coefficients on the full retained prefix lie between zero and four, because $L_{i,t-1}\ge S_{t-1}>1/4$. Subtract at most $4D^-$ for negative cash terms. With the same tail comparison this proves
$$
 \frac{76}{3}\varepsilon+4D^-\ \ge\ \frac{2^{1/32}-1}{4}
$$
whenever $\varepsilon<1,\ H_{\rm big}<1/16,\ D^-\le(\log2)/32$. Thus no sequence of ordinary unrestricted approximate Nash profiles can have *both* large-hazard exit mass and total negative waiting receipts tending to zero. The same necessary condition applies to FC strategies by taking the terminal limit separately for each fixed profile and deviation.

The physical game has an exact equilibrium: players 1 and 3 quit certainly at the first date, and 2 and 4 wait. Either quitter would lose one by waiting for the other, while either outsider gets $7$ by waiting and $4$ by joining.

## General obstruction for singleton matrices with no homogeneous solution

Now consider any ordinary binary quitting game, with arbitrary bounded rewards on all nonempty coalitions. Center all of coordinate $i$'s payoffs at its solo receipt $s_i$. Let $A_{ij}=r_i(\{j\})-s_i$, including $A_{ii}=0$. Assume $A$ is $R_0$: $q\in\Delta,\ Aq\ge0,\ q_i(Aq)_i=0$ for all $i$ is impossible. Let $q_t=p_t/\sum_jp_{jt}$ at positive-hazard dates, ignoring dates of zero hazard.

**Theorem.** There is no sequence of terminal Nash profiles with regrets $\varepsilon\to0$ and finite first crossing $T$ of honest survival $1/2$ such that simultaneously
$$
 \eta=\max_{t\le T+1}h_t\to0,\qquad
 d=\sum_{t\le T}S_{t-1}h_t\sum_j((Aq_t)_j)_-\to0 .
$$
The profiles may change products at every date and use arbitrary continuations after the tested part. In particular, if a sequence of increasingly diffuse single-subsidy endpoints is all that is used through this crossing and its survival child, the condition $Aq_t\ge-o(1)$ on these endpoint directions prevents a macroscopic reduction of honest survival with vanishing regret. When $A$ instead has a homogeneous solution, the established stationary rare-exit construction is available, subject to the usual handling of a sole suppressor. If at least one solo receipt is positive, live flow is zero and the maximum hazard tends to zero on the entire strategy, an $\varepsilon$-Nash family necessarily has finite half-survival crossings: the late certain-quit deviation gains at least $(s_i-O(\eta))S_\infty$.

**Proof.** Compactness and $R_0$ give $\alpha>0$ such that every $q\in\Delta$ satisfies either $\sum_j((Aq)_j)_-\ge\alpha$ or $q_i\ge2\alpha,\ (Aq)_i\ge2\alpha$ for some $i$. Otherwise a convergent sequence would yield a homogeneous solution. Tag a date by such an $i$ if available. For small $\eta$, $S_t\ge1/4$ throughout the prefix. The total hazard over the prefix lies between $(1-\eta)\log2$ and $\log4$, by the logarithm bounds for the survival product. Untagged dates have total hazard at most $4d/\alpha$. Thus for each sufficiently accurate profile some player $i$ has total hazard $L\ge(\log2)/(3n)$ on its tagged dates. For the first part of these dates through their half-hazard crossing it accumulates own quit probability at least $\alpha L$, because $p_{it}\ge h_t q_{it}\ge2\alpha h_t$ there. The remaining tagged dates have total hazard at least $L/2-\eta$. At each such date $1/L_{i,t-1}-1\ge\exp(\alpha L)-1$, with $L_{i,t-1}$ denoting the own nonquit product as before.

In general let $c_{it}$ be the unnormalized centered immediate receipt from rival quits when $i$ waits, and let $Q_{it}$ be its centered immediate payoff on quitting. The gain in (1) acquires just one extra term, $-\sum_{t\le T} S_{t-1}p_{it}Q_{it}$, because these own quits cease. The singleton term in $Q_{it}$ is zero, hence $\lvert Q_{it}\rvert=O(\eta)$, and the entire extra term is $O(\eta)$. The child guarantee becomes $u'_{i,T}\ge-\varepsilon/S_T-O(\eta)$, by actually quitting at the next date. For the waiting terms, an elementary expansion of the independent product gives
$$
 c_{it}=\Big(\sum_jp_{jt}\Big)(Aq_t)_i+O(\eta h_t)
$$
uniformly through the bounded-hazard prefix. This uses $\sum_jp_{jt}=O(h_t)$ and counts multiple rivals only at quadratic order; no condition on their payoffs is imposed. Thus $c_{it}\ge\alpha h_t$ at each date tagged by $i$. The sum of the honest-weighted negative parts of $c_{it}$ over the whole prefix is $O(d+\eta)$. All gain coefficients in (1) are nonnegative and at most four. On the remaining dates tagged by $i$, the summed gains are at least
$$
 \tfrac14\,(\exp(\alpha L)-1)\,\alpha (L/2-\eta).
$$
All negative contributions, including from the arbitrary continuation, are $O(d+\eta+\varepsilon)$. The resulting strictly positive limiting deviation gain contradicts vanishing regret.

## An entire interval must nearly omit one player

There is a second necessary condition that does not constrain signs of $Aq_t$. On a diffuse first half-survival prefix in an $\varepsilon$-Nash profile as above, at least one player has total honest quit mass $O(\varepsilon)$ on a contiguous subinterval of hazard mass bounded below by a game-dependent positive constant. The subinterval can be taken at one of the two ends of the prefix. In particular, permitting some phases to pay negative waiting receipts cannot by itself repair a construction in which *all* actors keep a uniformly positive share of each diffuse hazard. This is a finite-prefix complement to the [limiting absorption-path identities](hybrid-quitting-flux.md).

To prove the assertion it suffices that $0\notin A\Delta$, which follows from $R_0$. Set $d_0=\min_{q\in\Delta}\|Aq\|_\infty>0$. Let $u_t$ be the honest conditional centered payoff before date $t$, and $Q_{it}$ the centered immediate-quit receipt. For $t\le T+1$, $Q_{it}=O(\eta)$ and conditional deviation at the publicly reached survival history gives $u_{it}\ge Q_{it}-\varepsilon/S_{t-1}$. The honest conditional mean immediate contribution from all physical exits is $h_t A q_t+O(\eta h_t)$ coordinatewise, since a simultaneous quit has probability $O(h_t^2)$ and $\sum_jp_{jt}=h_t+O(h_t^2)$. Therefore
$$
 u_1-S_Tu_{T+1}=(1-S_T) A\bar q+O(\eta),\qquad
 \bar q=(1-S_T)^{-1}\sum_{t\le T}S_{t-1}h_t q_t\in\Delta .
$$
For sufficiently small $\varepsilon,\eta$ some coordinate of $u_1$ or $u_{T+1}$ is at least $d_0/8$: the vector difference has norm at least $d_0/2-O(\eta)$ while either endpoint's negative part is $O(\eta+\varepsilon)$. The exact honest recursion gives $\|u_t-u_{t+1}\|_\infty\le C h_t$ for a fixed reward-range constant $C$. Choose a fixed $0<\zeta<\min((\log2)/8,d_0/(128C))$. Beginning from the indicated endpoint and proceeding inward, choose the shortest consecutive block having total hazard at least $\zeta$; it exists and has total hazard at most $\zeta+\eta$. On every date of this block the same coordinate has $u_{it}\ge d_0/16$ when $\eta$ is small.

Finally let $B_i(t)$ denote the supremal actual terminal best-response payoff from date $t$ against the fixed rivals, in centered units. A one-step Bellman comparison gives
$$
 \sum_{t\le T} S_{t-1}\,p_{it}\,[B_i(t)-Q_{it}]\ \le\ B_i(1)-u_{i1}\ \le\ \varepsilon.
$$
Indeed the wait and quit comparisons at $B_i$ are both weak, the honest local loss includes the displayed nonnegative term, and the remaining horizon difference is $S_T[B_i(T+1)-u_{i,T+1}]\ge0$. Since $B_i(t)\ge u_{it}$, the block chosen above has $B_i(t)-Q_{it}\ge d_0/32$. Consequently its summed honest own quit mass $\sum_{\rm block}S_{t-1}p_{it}$ is at most $32\varepsilon/d_0$, whereas its total honest exit mass is at least $\zeta/4$. This directly locates a block with a missing participant even when an arbitrary number of signs change inside the candidate modes. The result does not itself construct the next block after that player's continuation approaches its solo price.

The obstruction concerns composing the proposed modes, not equilibrium existence. A phase construction in the $R_0$ case must allow genuinely negative instantaneous singleton receipts somewhere on the tested survival window, or permit substantial quitting hazards. No numerical experiment or Lean process was run.
