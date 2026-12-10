# An odd cycle with reciprocal signs and no nearly certain first exit

Consider a proportional-winner quitting game with $n\ge4$ players indexed modulo $n$ and equal winner-selection weights. The live payoff is minus one for every player. Write $A_{ij}$ for $i$'s receipt when $j$ wins. Choose $K>n-3$, $0<\eta<1$ and put
$$
 A_{ii}=0,\qquad A_{i,i+1}=K,\qquad A_{i,i-1}=\eta,\qquad
 A_{ij}=-1\quad(j\notin\{i-1,i,i+1\}).
$$
A nonempty coalition pays the arithmetic mean of its singleton columns. Every reciprocal adjacent pair has positive entries in both directions; every nonadjacent pair has negative entries in both directions. Consequently the directed graph of pairs satisfying $A_{ij}<0<A_{ji}$ has no edges. Every player has a hostile rival and admits a strictly negative upper minmax punishment by that rival's certain quit. [Physical upper minmax](luce-coalition-reduction.md)

**First-date absorption.** For odd $n\ge5$ there is no equilibrium with a certain first-date quitter, for any prescriptions after unanimous continuation. For even $n\ge4$ there is an exact pure equilibrium with certain first-date absorption.

Given a fixed nonempty coalition $T$ of rivals, the waiting payoff minus the joining payoff is $\sum_{j\in T}A_{ij}/(|T|(|T|+1))$. If $s$ quits for sure, player $s-1$ has numerator at least $K-(n-3)>0$ and strictly prefers waiting. Thus $s-1$ waits. Player $s-2$ then faces its strongly favorable successor waiting, its hostile distance-two rival $s$ quitting and at most $\eta$ in favorable receipts from its predecessor. Its numerator is at most $-1+\eta<0$. It strictly prefers quitting. Iterating the implication $p_s=1\Rightarrow p_{s-1}=0,\ p_{s-2}=1$ forces every player to quit certainly on the odd ring, contradicting the first forced wait. Every tested action faces a sure rival, so arbitrary off-path play and the true minmax price after a hypothetical sole omission are irrelevant. On an even ring let all even players quit and all odd players continue. Any even player encounters only unfavorable co-quitters. Every odd player encounters its strongly favorable successor. Thus all actions are optimal against full behavioral deviations, and absorption takes place immediately.

**Quantitative version.** Let $R$ be the full payoff range and put
$$
 a=\frac{K-(n-3)}{n(n-1)},\qquad b=\frac{1-\eta}{n(n-1)},\qquad
 c=\min(a,b),\qquad \rho=\frac{c}{8(R+c)} .
$$
At an odd-ring profile of terminal regret at most $\rho c/2$, every first-date quit hazard is strictly below $1-\rho$. Indeed, if $p_s\ge1-\rho$, the first-date gain of waiting over joining for $s-1$ is at least $a-\rho(R+a)\ge a/2$, for any prescribed continuation. Root regret $e$ forces $p_{s-1}\le 2e/a\le\rho$. Player $s-2$ faces the favorable event "$s$ quits and $s-1$ waits" with probability at least $1-2\rho$. Her gain from joining over waiting is at least $b-2\rho(R+b)\ge b/2$. This gives $p_{s-2}\ge1-2e/b\ge1-\rho$. The odd-cycle propagation gives the same contradiction. The estimate also applies at a reached date after replacing $e$ by $e/S$, where $S>0$ is its honest pre-survival. Every uniform finite-horizon witness has at most its uniform regret in the terminal game, by bounded convergence for each profile and deviation.

**All stationary hazards.** No sequence of stationary profiles on an odd ring has terminal regret tending to zero. First consider a putative stationary equilibrium with nonzero vector of stationary hazards $p$. For $i$ facing a positive rival hazard $h$, let $B_j$ be the independent indicator of rival $j$'s current quit and $k$ the total number of rival quits. Waiting forever versus quitting immediately gives the payoff difference $\sum_{j\ne i}A_{ij}v_j$, where
$$
 v_j=\mathbb E[B_j f(k)],\qquad f(k)=\frac1{hk}-\frac1{k+1}>0\quad (k\ge1);
$$
the summand is zero when $k=0$. Conditional on the indicators other than $B_j,B_l$, the cases $B_j=B_l$ cancel and
$$
 v_j-v_l=(p_j-p_l)\,\mathbb E[f(1+\textstyle\sum_{t\ne i,j,l}B_t)].
$$
Pick $s$ maximizing $p_s>0$. In the row of $s-1$, the strong positive coefficient $v_s$ is maximal, so the waiting advantage is strictly positive. A stationary response with its own positive quit probability gives positive weight to the immediate-quit receipt and strictly underperforms perpetual waiting. Thus $p_{s-1}=0$. Now in the row of $s-2$ the strong term vanishes, the weak favorable term is at most $\eta v_s$, and $s$'s term is $-v_s$. Quitting immediately is strictly better than waiting forever. Any stationary response with quit probability less than one assigns a positive chance to a rival exit while waiting and strictly underperforms immediate quitting. Hence $p_{s-2}=1$, contradicting the anchor exclusion. An all-wait profile earns $-1$ instead of the available solo zero.

For vanishing stationary regret, extract a convergent subsequence of the hazard vectors. At a nonzero limit, the honest terminal value is continuous. The above comparisons with waiting forever and immediate quitting are also continuous in the two tested rows since each faces positive limiting hazard from $s$. They force a certain quitter, contradicting the quantitative exclusion. If all hazards tend to zero, discard all-wait profiles and extract a limit $u$ of $p/\sum_jp_j$. Collisions have vanishing probability conditional on an honest absorption and the honest payoff tends to $Au$. Immediate quitting ensures zero in the limit. Thus $Au\ge0$. When $0<u_i<1$, perpetual waiting earns $(Au)_i/(1-u_i)$ in the limit, so $u_i(Au)_i=0$. This equality is automatic if $u_i=0$ or $u_i=1$, in the latter case because the diagonal vanishes. For $s$ maximizing $u_s>0$, the same row-sum bound gives $(Au)_{s-1}>0$, hence $u_{s-1}=0$. Then $(Au)_{s-2}\le-(1-\eta)u_s<0$, a contradiction.

The obstruction uses independent first-date hazards and allows unrestricted off-path reactions. It rules out certain first-date volunteers and all stationary witnesses, without excluding history-dependent uniform equilibria. In the sign-symmetric family with a hostile rival in each row, five is the first possible size for this first-date obstruction, in view of the [four-player commitment result](luce-partner-matching-and-four-reciprocal-signs.md) and its matching and disconnected-component arguments in smaller dimensions. No search over strategies or Lean computation was used.
