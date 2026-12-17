# Exempting the zero minmax boundary in binary quitting games

**Theorem.** In an ordinary binary quitting game normalize each player's solo prize to zero by subtracting that amount from all of its payoffs. Write $c$ for the live flow and $R(S)$ for the mean permanent prize on the nonempty quitting set $S$. Use the [stationary minmax](uniform-subgame-perfection-path-projection.md#fewer-rows-need-the-projection-test) $\mu_i$ defined below. For the [unrestricted target](uniform-subgame-perfection.md#exact-target), with a common cutoff over all histories, it suffices to test just the columns $d$ satisfying
$$
 c_d>0,\qquad \mu_d<0,\qquad
 R_d(\{j\})>0\ \text{and}\ R_j(\{d\})>0\quad\text{for every }j\ne d.
$$
In each such column assume
$$
 R_j(\{j,d\})\le
 \begin{cases}
 R_j(\{d\}) & \text{if }\mu_j>0\ \text{or if }\mu_j=0
      \text{ and }R_j(\{k\})>0\text{ for all } k\ne j,\\
 0 & \text{otherwise}.
 \end{cases} \tag{1}
$$
In particular the joining rewards in a column with $\mu_d=0$ have no additional restriction. This strengthens the [path projection theorem and its two extensions](uniform-subgame-perfection-path-projection.md) at equality. The one-player case follows by comparing the live flow and solo prize, so take at least two players.

## A perturbation of entire rows

For independent stationary rivals of $i$ let $A$ be their random set of quitters on a date and $r=\Pr(A\ne\varnothing)>0$. Write
$$
 Q_i=\mathbb E R_i(A\cup\{i\}),\qquad
 W_i=\mathbb E[R_i(A)\mid A\ne\varnothing],\qquad
 \mu_i=\inf\max(Q_i,W_i),
$$
taking the infimum over the indicated rival products. Define
$$
 E=\{i:\mu_i=0,\ R_i(\{j\})>0\text{ for every }j\ne i\}.
$$
For $\zeta>0$ raise $R_i(S)$ by $\zeta$ for $i\in E$ whenever $S\setminus\{i\}\ne\varnothing$. This changes both waiting and joining receipts, including at collisions. Keep the own solo prize zero. The increases in $Q_i,W_i$ are respectively $\zeta r,\zeta$. For every $i\in E$ the larger of the perturbed values is therefore at least $\zeta r$.

To see that the infimum is strictly positive, let $m_i=\min_{j\ne i}R_i(\{j\})>0$ and take $B>0$ bounding absolute original prizes. Each rival's hazard is at most $r$, hence
$$
 \Pr(|A|\ge2\mid A\ne\varnothing)
 \le \binom{n-1}{2}r
$$
by independence, where $n$ is the player count. Thus $W_i\ge m_i-(m_i+B)\binom{n-1}{2}r$. Choose $0<r_i\le1$ so this lower bound is at least $m_i/2$ for $r\le r_i$. The perturbed minmax is at least $\min(m_i/2,\zeta r_i)>0$. Every other player's minmax stays fixed because it depends only on that player's row.

The signs of all rival singleton entries stay fixed since the altered entries were strictly positive. In the perturbed game the columns to which the path projection theorem applies its joining test therefore have exactly the four properties displayed in the theorem above. Indeed, the weak condition on minmax there becomes strict in the original game by the perturbation. A positive receipt for every rival on $d$'s solo exit already gives $\Phi_d<0$ by taking hazard zero in the [solo interruption test](uniform-subgame-perfection-global-selection.md#a-test-for-interrupting-a-dominant-quitter). Columns with a nonpositive receipt for some rival are covered by the [short solo arrows](uniform-subgame-perfection-path-projection.md#an-interrupter-whose-solo-exit-pays-some-rival-at-most-zero). For $j\in E$ the weak comparison to $R_j(\{d\})$ in (1) persists since both sides increase equally. All other comparisons in (1) are identical in the two games. This verifies every required hypothesis of the path projection result.

## Transfer and the guard at zero joining loss

Take $\zeta\downarrow0$ and apply that result at accuracy $\zeta$ in each perturbed game. Use its live calendars in the original game. The pre-exit play law is identical for every history and every deviation, with each terminal mean changed by at most $\zeta$. One can use a separate auxiliary absorbing label for each quitting set and keep the original exit-date rewards. Starting at a live history the expected average over any horizon then changes by at most $\zeta$ for each comparison side. After absorption all continuations earn the original permanent prize. The regret bound at every history for horizons above the common cutoff is at most $3\zeta$.

The live-start target vectors of the perturbed games are bounded by the reward bound for $0<\zeta\le1$. Pass to a subsequence converging to $v_{\rm live}$ and use the original prizes at every absorbing start. Above the chosen cutoff the live payoff error is at most $2\zeta$ plus the distance of the perturbed target to $v_{\rm live}$. For each tolerance choose one member of the subsequence making both bounds small enough and restore the normalizing constants. This verifies the fixed vector and all-history quantifiers. $\square$

In the [guard-loss table](uniform-subgame-perfection-guard-loss.md#the-game) at $L=0$, the guard can quit for zero against every product, and against a certain core collision its waiting prize is $-3600$. Hence $\mu_5=0$. Every core player has negative live flow, so the test is empty. This proves the target at $L=0$ for arbitrary finite core receipts on exits involving the guard. For $L>0$ that same certain collision gives $\mu_5\le\max(-L,-3600)<0$. The [rotating certificate](uniform-subgame-perfection-guard-rotation.md) covers $L\ge258$ by a separate argument.

## Optional zero-singleton rows

One may enlarge $E$ by any subset of the rows with $\mu_i=0$ and $R_i(\{j\})\ge0$ for every $j\ne i$. Denote the resulting set by $E^+$. In this version test every column $d$ satisfying
$$
 c_d>0,\quad\mu_d<0,\quad R_d(\{j\})>0\ \text{for all }j\ne d,
$$
for which **every** rival $j$ either receives a strictly positive $R_j(\{d\})$ or belongs to $E^+$. Require the weak bound $R_j(\{j,d\})\le R_j(\{d\})$ for $\mu_j>0$ or $j\in E^+$ and the zero upper bound for the remaining rows.

Indeed, raise the rows in $E^+$ as above. On the added rows the perturbed conditional waiting prize is at least $\zeta-B\binom{n-1}{2}r$. At fixed $\zeta$ this is at least $\zeta/2$ for sufficiently small $r$. For larger $r$ the lower bound $\zeta r$ on the better action still applies. All added rows therefore acquire positive minmax. The only changed singleton signs are zeros becoming positive on these rows. In particular all newly eligible interrupters due to an increase in their own row have positive minmax. A negative-minmax column with strictly positive incoming singletons loses its last nonpositive recipient precisely when all such recipients belong to $E^+$. The revised column test accounts for that possibility. The joining comparisons and transfer proof apply verbatim.

The choice can be checked without enumerating subsets. Start from $E$. Whenever a currently tested column has $0<R_j(\{j,d\})\le R_j(\{d\})$ on a row still subject to the zero bound, add $j$ if eligible. Reject this test if the row is ineligible or if any joining value exceeds the applicable weak bound. Each addition can only expose more columns, and any successful enlargement has to contain every forced addition by induction. Thus termination with no remaining violation is equivalent to the existence of a successful enlargement. Failure of this finite test leaves the game undecided.
