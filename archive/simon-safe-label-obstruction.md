# Safe quit labels in Simon's four-player discrete game

Use the cyclic order and original payoff table of Robert Simon. The sole quitter gets 1. A continuing player gets 100 if her opposite quits and 0 otherwise. A nonsolo quitter gets −1 when her successor quits and 99 otherwise. Perpetual continuation gives zero. Each player now has finitely many additional quit labels. Every label stops the game immediately. Whenever an additional label is used, the terminal vector can be specified arbitrarily, subject to a fixed bound $M\ge100$ on absolute receipts and the requirement that every player has a safe label paying her at least 1 against every tuple. Payoffs on tuples of old actions stay as above. [Simon (2012)](https://doi.org/10.1287/moor.1110.0524)

## An adjacent pair can stop the game immediately

**Proposition 1.** Suppose every label played alone gives the original singleton vector. Suppose also that a continuing player gets her maximum possible payoff whenever her opposite player quits, including exits using new labels. Then, for each adjacent pair, there exists an exact terminal Nash equilibrium in which the pair quits immediately and the other players continue.

**Proof.** Restrict the pair to their finite sets of exit labels and prescribe continuation for both outsiders. Take an independent mixed Nash equilibrium of the pair's finite game. Either member of the pair earns at least 1 by her safe option. If she continues, the adjacent quitter stops alone and she earns zero. Both outsiders already earn their respective maximum because their opposite players quit. At least one quitter remains after any unilateral deviation, so all comparisons concern just the first-stage move. With permanent payoffs starting only in the following stage, the uniform-horizon criterion follows with an error bounded by a constant divided by the horizon.

Some new label must actually be used. On the all-old tuple one member of the pair earns −1. If $\pi$ denotes the probability of any new label, her expected payoff is at most $-1+(M+1)\pi$. Thus $\pi\ge2/(M+1)$. $\square$

Only the two insider waiting inequalities and the two outsider best-response inequalities at the chosen mixed label profile are required. For an outsider one compares expected waiting receipts with the largest expected joining receipt across her labels. Simultaneous independent play puts that maximum outside the expectation. If the safe label pays exactly 1 and is the sole addition, all three first-date options are uniquely optimal against some profile of old moves. With just her opposite quitting, continuing pays 100 while her old and safe quits pay 99 and 1. With just her predecessor quitting, the old quit pays 99 versus 0 and 1. With just her successor quitting, the safe quit pays 1 versus 0 and −1. These witnesses also apply against arbitrary behavioral strategies. They preserve all three first moves under iterated strict dominance.

## Any sequence of approximate equilibria must retain new outcomes

**Proposition 2.** In the unrestricted bounded extension described in the first paragraph, write $e(\sigma)$ for maximum terminal Nash regret and $z(\sigma)$ for the honest probability of absorption involving at least one new label. There is $\delta>0$ such that
$$
  \max\{e(\sigma),z(\sigma)\}\ge\delta
$$
for every independent behavioral profile. The bound also applies to a family of games with a common bound $M$ and the same safe guarantees. The proof gives no numerical value of $\delta$.

**Proof.** Suppose $e_k,z_k\to0$. Before absorption every player sees only a string of unanimous continuations. A behavioral strategy is equivalent to a private planned stopping date $D_i\in\mathbb N\cup\{\infty\}$ and a label on that date. These marked dates are independent across players. All pure unilateral deviations are likewise covered. Write $S_n=\Pr(\min_iD_i\ge n)$. At any reached date $n$, honest conditional pay $V_i(n)$ is within $e_k/S_n$ of each available unilateral improvement, by changing only the suffix. In particular $V_i(n)\ge1-e_k/S_n$.

Perpetual mass is at most $e_k$. Replace only a player's intended infinite dates with sufficiently late finite safe exits, leaving her other intended dates and labels unchanged. On the event that an opponent stops at a finite date this change has vanishing effect as the replacement date tends to infinity. When all opponents plan infinity, her gain on the replaced event is at least one. Bounded convergence and independence give the assertion. A private mixture over these planned dates is implemented by its conditional date and label hazard on the unique surviving history.

We first exclude a sequence of dates with honest pre-survival bounded away from zero and some player's total quitting hazard tending to one. Conditional on reaching such dates, every new-label hazard is at most $z_k/S_n=o(1)$. Thus, up to $o(1)$, every participating player uses the old quit. Suppose player $i$ quits almost surely. Her opposite gets $100-o(1)$ from continuing and at most $99+o(1)$ from the old quit, forcing her old quit probability to zero by the local incentive bound. Her predecessor gets at least $-o(1)$ from continuing and $-1+o(1)$ from the old quit, also forcing her hazard to zero. Now her successor faces her predecessor $i$ as the only quitting rival with probability tending to one, and prefers the old quit, paying 99, to continuing, paying zero. Thus the successor quits almost surely. Player $i$ then strictly prefers continuing to her old quit, a contradiction. The argument uses only bounded continuation on the negligible event that no rival quits in these comparisons. If a comparison reverses the two actions and the prescribed use of the new labels is $o(1)$, the same local incentive bound forces the strictly worse old action's probability to zero.

Fix any integer $K\ge1$ and put $d=1/(4M)$. At each $k$ take $n_0=1$ and then the first date $n_{\ell+1}$ satisfying $S_{n_{\ell+1}}\le dS_{n_\ell}$. Each of these dates exists and has positive lower limit of survival as $k\to\infty$, up to deleting finitely many indices. Indeed, given the positive lower limit at $n_\ell$, existence follows from the perpetual-mass bound. The preceding date has survival above $dS_{n_\ell}$. If the crossing date had survival tending to zero along a subsequence, the product of four waiting probabilities at its predecessor would tend to zero. Some player would have a quitting hazard tending to one on a further subsequence, which was just excluded.

For each player $i$ choose a neighbor $j$. Player $j$ gets zero when old $i$ alone quits. Given joint survival to $n_\ell$, every honest terminal event other than this outcome either involves a new label, has an opponent of $i$ scheduled to quit before $n_{\ell+1}$, or reaches $n_{\ell+1}$. Thus
$$
1-\frac{e_k}{S_{n_\ell}}\le V_j(n_\ell)
 \le M\left(\frac{z_k}{S_{n_\ell}}+d+
 1-\frac{\Pr(D_{-i}\ge n_{\ell+1})}{\Pr(D_{-i}\ge n_\ell)}\right).
$$
Here $D_{-i}\ge n$ means all three opponents have planned dates at least $n$. Independence gives the displayed conditional ratio. Since $K$ is fixed and each start survival is bounded away from zero, for sufficiently large $k$ the opponent-only survival falls by a factor at most $1-1/(2M)$ on every slab. In particular
$$
  \max_i\Pr(D_{-i}\ge n_K)\le \left(1-\frac1{2M}\right)^K .
$$

Keep every planned stopping date, replace its label by the original quit, and use these integer dates in the real-date Simon game, taking the first integer date to be real time zero. Honest expected receipts differ by at most $2Mz_k$. For a deviator $i$, let $H_i$ be the event that an earliest rival uses a new label. On the part of this event with earliest rival date before $n_K$, intersect with the independent event $D_i\ge n_K$ of her original honest draw. That intersection forces an honest terminal outcome involving a new label. Consequently
$$
 \Pr(H_i)\le \frac{z_k}{\Pr(D_i\ge n_K)}
                +\Pr(D_{-i}\ge n_K)
 \le \frac{z_k}{S_{n_K}}+\left(1-\frac1{2M}\right)^K .
$$
The first term tends to zero for fixed $K$. This controls label exposure even when the deviator suppresses her own early quits and thereby changes the terminal law.

For an integer or infinite deviation in the real-date game, play the same date and original quit in the extended game. On the complement of $H_i$ their receipts agree. For a real date strictly between two integers, use the safe label at the next integer in the extended game. If some rival quits by the earlier integer, both deviations receive the same payoff off $H_i$. Otherwise the real deviation earns the solo prize 1 and the extended deviation earns at least 1. The upper error bound $2M\Pr(H_i)$ is uniform over all dates. Every real-date mixed deviation is an average of pure-date deviations. The resulting real-date regret has upper limit at most $2M(1-1/(2M))^K$ for every $K$. This contradicts the positive lower bound for the original real-date Simon game proved in the [dense-time analysis](simon-dense-time.md). $\square$

For every fixed extended-game strategy profile and unilateral deviation, finite-horizon expected averages converge to the expected terminal payoff, since live receipts are zero and terminal receipts permanent. A uniform $\varepsilon$-Nash profile consequently has terminal regret at most $\varepsilon$. Proposition 2 forces positive honest mass on new labels in any putative vanishing-regret family. It neither constructs such a family for arbitrary payoff extensions nor excludes one with positive mass on new labels. Together the propositions identify the issue for this route: a successful negative design would need a restriction on positive labelled mass that is compatible with failure of the adjacent-pair equilibrium conditions.

**Scope and verification.** This paper argument uses the previously derived real-date regret gap as its only non-elementary game-specific input in Proposition 2. The adjacent-pair test and the local comparisons do not need that result. No computation or Lean proof was used here.

## Positive mass on simultaneous labelled exits and a finite design test

**Proposition 3.** Suppose every added label's singleton vector equals the corresponding original singleton vector. In Proposition 2, $z$ can be replaced by $u$, the honest probability of a simultaneous terminal coalition involving a new label and at least two quitting players.

**Proof.** Suppose $e_k,u_k\to0$. Use the compactness construction of the [dense-time proof, sections on the absorption clock and possible gaps](simon-dense-time.md). Preserve the cumulative masses of underlying quitting coalitions. The total reward error from measuring honest receipts by their original table is at most $2Mu_k$, including for every unconditional tail sum. Thus the same limiting residual payoff $Y(x)$ exists for $x<1$, with uniform convergence on compact prefixes. The perpetual-mass bound from Proposition 2 applies. At every limiting reachable cut $x<1$, the option of a safe immediate quit gives $Y_i(x)\ge1$.

A gap with positive limiting hazards for at least two actors has no prescribed new labels in its limiting product distribution. Indeed, each player's probability of using a new label times any other player's positive quitting probability is bounded by the conditional probability of a labelled collision. The latter tends to zero at positive pre-survival. In particular all four local comparisons in the sure-quitter argument of Proposition 2 still apply in the case of at least two active players. Considering an unused old action against the others in these comparisons gives the original payoff on all unilateral quitting events, up to an error tending to zero. A sole active player with hazard tending to one is also impossible. A neighbor's honest payoff then tends to zero since the solo vector is fixed and all receipts are bounded. Thus every gap ends before 1. At a gap with at least two active players, the original quit and continue Nash comparisons and the original honest action products apply exactly in the limit with continuation $W=Y(r)$, where $r$ is the right endpoint. At a gap with only player $i$ active, she mixes quitting and continuing, and every label she uses earns her 1 as a solo quitter. Hence $Y_i(l)=Y_i(r)=1$ at the two ends, as well as throughout that gap.

On the complement of gap interiors only singleton outcomes occur almost everywhere, by the bound $6h^2$ for the conditional probability of two quits at a date of total hazard $h$. For each date and label $(n,\ell)$ the difference between the best payoff from a pure marked date and that from $(n,\ell)$ is at least
$$
 \Pr(D_{-i}\ge n)\,[V_i(n)-Q_{i,\ell}(n)] .
$$
The rival-survival factor follows by comparing with waiting to $n$ and then playing the prescribed suffix. Averaging the nonnegative best-response losses over the honest marked dates costs at most $e_k$. For every label the immediate payoff $Q_{i,\ell}$ differs from 1 by at most $2Mh$ at a date of hazard $h$, since the complement of solo quitting requires an opposing quit. The [short-cell argument](simon-limit.md) therefore gives $Y_i=1$ at almost every point of positive singleton $i$-density outside gap interiors.

It remains to obtain the welfare inequality when a deviating player's withdrawal of an intended quit can expose a negative new-label receipt. Take reached limiting cuts $x<x'<1$ and approximating dates $n<T$. For each player $i$, conditional on reaching $n$, couple her honest marked date with the deviation that waits until $T$ and then uses a safe label. If her opposite participates in an honest terminal event before $T$ without a new-labelled collision, the deviator receives 100, since either the opposite quits alone with its original singleton vector or the terminal actions all use old labels. On all other events the deviator's payoff is nonnegative except possibly when at least two rivals stop together before $T$ and someone uses a new label. Intersect this exceptional earliest-rivals event with the independent event that the player's intended honest date is at least $T$, conditional on reaching $n$. Its resulting conditional probability is at most $u_k/S_n$, since it is an honest new-labelled collision. The independent survival factor is
$\Pr(D_i\ge T\mid D_i\ge n)\ge S_T$.
The exceptional conditional probability is therefore at most $u_k/(S_n S_T)$. Both denominators have positive limits. Summing the four deviation bounds, each honestly absorbed event before $T$ without a new-labelled collision counts for at least one opposite player's receipt. Passing to the limit gives
$$
  \sum_iY_i(x)\ \ge\ 100\,\frac{x'-x}{1-x}.
$$
Because no gap ends at 1 and the perpetual mass vanishes, later cuts $x'$ approach 1, so $\sum_i Y_i(x)\ge100$.

These are exactly the inputs used in the remaining [dense-time contradiction](simon-dense-time.md). Its two- and three-actor gap exclusion and fully mixed expansion use the original payoff equations at multi-actor gaps, the cut lower bounds and the welfare bound. Its singleton tail argument uses only the original singleton vectors and the active owner's price equality on singleton and diffuse parts. The resulting contradiction proves the claim. $\square$

**Finite sufficient condition for a counterexample.** For a fixed extension satisfying Proposition 3, give joint continuation the price vector $w$, retaining all true terminal action payoffs. If for every $w\in[1,M]^4$ every product Nash equilibrium of this finite stage game has zero probability of a simultaneous terminal coalition involving a new label, the physical game has no uniform Nash equilibrium payoff.

**Proof.** Otherwise a sequence of corresponding uniform witnesses has $e_k\to0$ and, by Proposition 3, some fixed $\theta>0$ satisfies $u_k\ge\theta$. A macroscopic labelled-collision atom occurs at positive pre-survival in a subsequence. To see this directly, dates starting with survival below $\theta/4$ account for at most $\theta/4$ total mass. Dates with conditional hazard $h\le\theta/24$ contribute at most $6(\theta/24)\sum_n S_n h_n\le\theta/4$ total collision mass by independence. At the remaining dates, $S_nh_n\ge\theta^2/96$, so at most $96/\theta^2$ such dates occur. One therefore has a strictly positive lower bound on unconditional labelled collision mass. Take limits of its product actions and honest pre-values. If post-survival remains positive, local incentive bounds give a stage Nash equilibrium at the limiting honest post-value $w\in[1,M]^4$. If post-survival tends to zero, the limit profile absorbs with probability one. Compare every immediate quit option with the honest value by local incentives, and compare continuing once and using the safe option next if everyone continued. This last deviation earns at least the payoff from continuing with fictitious survival price 1. Honest limit value is exactly the finite stage payoff at price $w=\mathbf1$, since the honest joint-continuation probability vanishes. Hence here as well the product limit is a stage Nash equilibrium at an allowed price, with a new-labelled collision of positive probability. $\square$

**Proposition 4.** The finite sufficient condition above fails for every such extension. This remains true when the continuation price must be in the relative interior of the convex hull of original singleton payoffs, must strictly exceed all four security bounds of 1 in this test, and must have total welfare 101.

**Proof.** Designate adjacent players $A,B$ and let $C,D$ be their respective opposites. Take a Nash distribution in the finite collision game where $A,B$ quit using labels and $C,D$ wait. Let $J_i$ be the collision receipt of $i\in\{A,B\}$. Both are at least 1 by the safe option. The simultaneous collision has positive probability of using a new label because its old/old profile would pay one of these players −1.

Each insider now quits with a small probability $p>0$ and uses her selected label mixture conditional on quitting. The other two wait. Each insider's best possible immediate quit receipt is $1+p(J_i-1)$. Her waiting receipt is $(1-p)w_i$, since the neighbor's solo exit gives her zero. Prescribe
$$
 u=w_A=1+\frac {pJ_A}{1-p},\qquad v=w_B=1+\frac {pJ_B}{1-p}.
$$
These choices give exact indifference and strictly exceed one. To complete $w$, define the probabilities of original singleton rewards by
$$
 a=\frac{100-u-v}{198},\qquad
 z_A=z_B=a,\qquad z_C=\frac{u-a}{100},\qquad z_D=\frac{v-a}{100}.
$$
Their sum is one. At $p=0$ the probabilities are $98/198,98/198,1/198,1/198$; all remain positive for sufficiently small $p$. The resulting mean has the prescribed coordinates $u,v$, since $w_A=z_A+100z_C$ and $w_B=z_B+100z_D$. Each outsider's continuation price tends to $9801/198=49.5$. Her receipt from waiting tends to that price and her receipt from any immediate exit tends to 1. Thus both outsiders strictly prefer waiting for sufficiently small $p$. The product is therefore a stage Nash equilibrium with a new-labelled simultaneous coalition of positive probability. The singleton distribution has welfare 101 and is physically realizable by four sequential invitations, with conditional quitting probabilities equal to the remaining lottery weights. The construction supplies a feasible continuation law, while unilateral incentives in the four-invitation suffix require a separate argument. $\square$

The original singleton vectors are affinely independent in the hyperplane of total receipts 101. The original adjacent-pair outcome has total 298 and the original four-quitter outcome has total −4. Thus every point in the relative interior of the singleton tetrahedron lies in the full-dimensional interior of the convex hull of the original terminal vectors. The pre-value of the constructed equilibrium also belongs to that full-dimensional interior for sufficiently small (p), by convergence to its interior zero-hazard value. Its welfare converges to 101, and each insider earns at least 1 while each outsider earns strictly more.

Proposition 4 rules out the proposed finite design condition and its refinement to physically feasible singleton means. It leaves open restrictions coupling the pre- and post-values along one incentive-compatible path. An independent reader reconstructed Propositions 1–3 on paper, including the loss of control over unused outsider moves at a singleton gap. The proof of Proposition 3 uses the active owner's indifference at such gaps.

## Which prices above the floor can actually be sustained?

**Proposition 5.** Suppose every new label always pays its user exactly 1. The outsider receipts at new singleton outcomes may be arbitrary. If a sequence of profiles with terminal regret tending to zero has honest payoffs tending to $w$ with $\min_i w_i>1$, then $w$ is the pre-value of a fully mixed atom of the original Simon game, with a post-value weakly above 1 for every player. In particular there is a $\delta>0$ independent of the new payoffs such that $\sum_iw_i\ge99$ implies $\min_i w_i\ge1+\delta$ for every such strictly interior limit.

**Proof.** Choose $b>0$ smaller than a quarter of the minimum excess over 1. For all large indices, at all initial date cuts with survival above $1-\kappa$, every conditional value is at least $1+2b$, taking $\kappa>0$ sufficiently small. This follows from the root payoff's decomposition as the convex combination of the terminal receipts before the cut and its conditional continuation value, with both terms bounded by $M$. On a date whose conditional total quit hazard is at most $b/(2M)$, an old immediate quit has payoff at most $1+b$ since solo quitting earns 1. A new immediate quit earns exactly 1. The marked-date regret bound in Proposition 3 shows that all honest terminal participation on such low-hazard dates in the initial prefix has total mass at most $4e_k/b$. Consequently some date exceeds this hazard threshold before survival falls to $1-\kappa$. Otherwise the total honest absorption mass up through the crossing date would tend to zero, contradicting the crossing and the bound on perpetual mass. At the first high-hazard date survival tends to 1 and the honest pre-value tends to $w$.

Every prescribed new-label probability tends to zero at this date, since its payoff is exactly 1 and the honest values exceed $1+2b$. Extract limiting actions. No player's hazard can tend to one by the old four comparisons from Proposition 2. In these comparisons the error from a rival's new label tends to zero; this also applies if an old-quit action is being tested off support. Thus post-survival is bounded away from zero and the post-value has a limit $W\ge\mathbf1$, after a further subsequence. The old product is a Nash action profile at $W$, with pre-value $w$. A singleton actor would earn 1, and at least two but fewer than four actors are impossible by equation (1) in the [dense-time proof](simon-dense-time.md). Hence all four actors are active with hazards strictly between zero and one.

For the uniform gap, consider the compact subset of $p\in[0,1]^4$ on which every polynomial
$$
 f_i=99p_{i-1}(1-p_{i+1})(1-p_{i+2})-p_{i+1}-p_{i+2}-99p_{i+1}p_{i+2}
$$
is nonnegative. Fully mixed old atom indifference gives $f_i=(W_i-1)\prod_{j\ne i}(1-p_j)$, so its hazards belong to this set. The current payoff is the polynomial
$$
 Q_i=-1+100(1-p_{i+1})-98\prod_{j\ne i}(1-p_j).
$$
Impose additionally $\sum_iQ_i\ge99$. No hazard on this compact set equals 1, since then $f_{i-1}<0$ for a sure quitter $i$. No hazard can be zero: $p_j=0$ and $f_{j+1}\ge0$ force $p_{j+2}=p_{j+3}=0$, and then $p_{j+1}=0$ as well. The all-zero vector gives sum 4. The argument in the [fully mixed gap calculation](simon-dense-time.md) now gives that $\min_iQ_i\le1$ implies all hazards are at most $1/99$, hence $\sum_iQ_i\le4+784/99<99$. It uses only $p_i>0$ and the four inequalities $f_i\ge0$. On this compact set $\min_i Q_i$ therefore exceeds one by a uniform positive margin. If the set is empty, any positive margin suffices. $\square$

In particular the near-boundary post-prices in Proposition 4 cannot be continuation equilibrium payoff limits in the exact-own-1 model even though the requisite singleton lotteries are physically available. The price exactly on the boundary need not obey this strict-interior restriction. An independent reader checked the first-large-hazard extraction and polynomial compactness argument.

## A concrete penalty family has exact equilibria throughout

**Proposition 6.** Give each player an additional label $F$. In an outcome with any $F$, give each $F$-player 1, each old quitter $Q$ the amount $K>1$, and every waiter $-L$, where $L\ge0$. Keep the original Simon outcomes when no $F$ is used. One may restore the original singleton vector whenever $F$ is used alone. For every $K,L$ in these ranges the physical game has an exact first-stage absorbing equilibrium.

**Proof.** Write $L_0=(99K-101)/2$. If $L\ge L_0$, let all four players quit immediately and independently, using $Q$ with probability $r=((K-1)/(K+1))^{1/3}$ and $F$ otherwise. Since all-old quadruply quitting pays $-1$, $Q$ earns $K-(K+1)r^3=1$, as does $F$. Waiting earns $100r^3-L(1-r^3)\le1$, exactly the inequality $L\ge L_0$.

If $0\le L\le L_0$, fix the opposite players 1 and 3 as certain old quitters. Players 2 and 4 each choose $F$ with probability $s=2/(K+1)$, $Q$ with probability $b=(1+Ls)/100$, and continue with the remaining probability. The cutoff $L\le L_0$ is precisely $b\le1-s$. Either mixing player's $F$ pays 1. Her $Q$ pays $Ks-(1-s)=1$, since her successor quits if no $F$ is used. Waiting pays $100b-Ls=1$, since her opposite is the other mixer. Put $t=1-s$. Either sure quitter earns at least $K(1-t^2)-t^2>1$ by quitting. Her exact old-quit and waiting receipts are respectively
$$
  K(1-t^2)+99t^2-100bt,\qquad 100t^2-L(1-t^2).
$$
The first formula conditions on absence of $F$: the opposite sure quitter is present, and changing the successor's action from continue to $Q$ reduces the receipt from 99 to −1. The waiting receipt less the old-quit receipt equals
$$
 t^2+100bt-(K+L)(1-t^2)=-(K+L)s<0.
$$
Thus the sure quitter also optimizes. In both constructions all unilateral deviations still induce immediate absorption, and a deviation that encounters $F$ while waiting also encounters at least one additional quitter. Restoring the singleton vectors changes none of the comparisons. $\square$

**Second-waiter variant.** If the negative waiting receipt applies only when two or more players wait, and a sole waiter receives her original 100 against three quitters with any labels, then for $1\le K\le100$, $L\ge0$ the pure profile $(Q,F,Q,C)$ is an exact Nash equilibrium. Player 2 earns 1. By switching to $Q$ she earns −1 against her quitting successor, and by switching to $C$ she earns zero against her two quitting neighbors. Each of players 1 and 3 earns $K$, with alternative receipts 1 and $-L$. Player 4 earns 100 from her quitting opposite, with any joining action paying at most $K$. Again absorption is sure against every unilateral deviation. With a separate initial transition-stage flow, the same profiles give uniform payoffs with $O(1/N)$ error.
