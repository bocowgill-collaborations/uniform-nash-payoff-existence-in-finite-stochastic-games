# A restricted continuation set for positive quitting games

## Local selection sufficient for uniform existence

There is one live state. Players independently choose Quit or Wait. A nonempty set $J$ of quitters gives the terminal vector $r(J)$. Perpetual play gives zero, the stage flow before absorption is zero, and every reward lies in $[0,L]$, with $L\ge1$. Assume $r_i(\{i\})=1$ and $r_i(J)\ge1$ when $i\in J$. Write $G(w)$ for the one-stage game paying $w$ if all wait. Let $P\subseteq[0,L]^n$ be compact and convex. Fix arbitrarily small $\delta>0$ and a tolerance $e_\delta\ge0$ tending to zero. Define
$$
 W_\delta=\{w\in P:\ \min_i w_i\in[1-L\delta,1+e_\delta]\}.
$$
Assume this set is nonempty. At every $w\in W_\delta$, assume one of the following choices exists.

1. All wait in an equilibrium of $G(w)$, and a minimum-coordinate player $i$ has $r(\{i\})\in P$.
2. An equilibrium $p$ of $G(w)$ has a player $i$ with $p_i>0$ and payoff at most $1+e_\delta$. After increasing $p_i$ to $p_i+\delta(1-p_i)$, the conditional mean terminal prize given a quit belongs to $P$.

These hypotheses for a sequence $\delta\downarrow0$ suffice for a uniform Nash equilibrium payoff.

**Proof.** In the first case give $i$ probability $\delta$ of quitting. In the second make the displayed increase. The immediate absorption probability is at least $\delta$. Its conditional terminal vector is in $P$, so the updated expected payoff in $G(w)$ belongs to $P$. Before modification every equilibrium payoff is at least 1, since quitting guarantees 1. Each player's payoff changes by at most $L\delta$. In the first case $i$'s updated payoff lies between 1 and $w_i\le1+e_\delta$. In the second it equals its initial value, since Quit was already in the support of a best reply. Thus the updated vector belongs to $W_\delta$. This lower-coordinate estimate starts from a new stage equilibrium each time.

For the stage perfection test use *all positively supported actions*, including those with tiny probability. Against the perturbed opponents, the expected payoff of any pure action of a player other than $i$ changes by at most $L\delta$. Hence each supported action is within $2L\delta$ of that player's best response. For $i$ the opponents are unchanged. In the second case all supported actions were optimal. In the first, the newly supported Quit gives 1 and the original Wait gives $w_i\le1+e_\delta$. The stage perfection error is at most $\max(2L\delta,e_\delta)$.

Take a finite $\delta^2$-net in $W_\delta$. At each net point choose its modified product and draw an edge to a nearest net point to the updated payoff. The finite functional graph contains a cycle. Read this cycle *backwards* in calendar time, so each stage uses its originally specified continuation. Each update on the cycle then has defect at most $\delta^2$ from its assigned price. The true periodic continuation values differ from their assigned prices by at most $\delta^2\sum_{j\ge0}(1-\delta)^j=\delta$. Replacing the displayed continuation by the actual continuation changes each supported action's regret by at most $2\delta$.

This supplies an absorbing periodic profile with an $o(1)$ stage perfection error at each date. Apply the cyclic-or-stationary alternative in Solan and Vieille, Propositions 2.3–2.4. In their sole-quitter stationary branch, the quitting player's comparison to perpetual waiting uses its own positive singleton payoff. The opponents' comparisons use local perfection. This gives a sequence of approximate terminal-payoff equilibria with error tending to zero. For each fixed profile its expected average payoff converges to its expected terminal payoff, including payoff zero on perpetual waiting. Nonnegativity and zero live flow bound each deviant's $N$-stage average by that same deviation's terminal payoff. Compactness of honest payoff vectors then gives the stated uniform payoff, with a single profile for all sufficiently large horizons at each tolerance. The stationary alternative need not preserve the original halfspace. [Solan and Vieille, definition 2.1 and propositions 2.2–2.4](https://www.math.tau.ac.il/~eilons/quitting19.pdf)

## Full participation can defeat the local selection

The following three-player game has only the listed terminal prizes.

| Quitters $J$ | $r_1(J)$ | $r_2(J)$ | $r_3(J)$ |
|---|---:|---:|---:|
| 1 | 1 | 6/5 | 9/10 |
| 2 | 3 | 1 | 1 |
| 3 | 3 | 1 | 1 |
| 1, 2 | 4 | 1 | 5/2 |
| 1, 3 | 4 | 11/10 | 1 |
| 2, 3 | 4/5 | 1 | 2 |
| 1, 2, 3 | 4 | 2 | 2 |

Every terminal sum is at least $31/10$. For every product whose set of possible quitters is nonempty and proper, some active player's conditional reward when choosing Quit is exactly 1. This follows for a singleton from normalization, and for pairs $12,13,23$ use players $2,3,2$, respectively. In particular at any stage equilibrium with proper active set, that player's stage value is 1.

Choose $0<d<1/5$, let $t=(1/5-d)/(16/5)$ and take the feasible price $w_d=(1-t)r(23)+t r(123)=(1-d,1+t,2)$. This price even belongs to the convex hull of the actual outcomes. At $w_d$, Quit strictly dominates Wait for player 1 at every pure opponent profile. With player 1 quitting for sure, write $u=p_2$, $v=p_3$. Player 2's payoffs from Quit and Wait are $1+v$ and $6/5-v/10$. Player 3's are $1+u$ and $9/10+8u/5$. Opposite best-response orientations at the two endpoints exclude all pure and partially mixed equilibria. Thus the unique equilibrium is
$$
 (p_1,p_2,p_3)=(1,1/6,2/11).
$$
Let $h=1-(1-u)(1-v)=7/22$. Its payoff vector is $(1+3h,1+2/11,1+1/6)$, with minimum $7/6$, for *every* $d$. An $o(1)$ increase in an owner's quitting probability changes each stage payoff by $o(1)$, so the minimum cannot return to $1+o(1)$.

The same product repeated forever also fails the unilateral comparison. Player 1 can always wait. When a rival eventually quits, both rivals quit with conditional probability $uv/h=2/21$. The resulting payoff is $3-(11/5)(2/21)>1+3h$. This example only refutes the local selection and its stationary fallback. The physical game has an exact stationary terminal-payoff equilibrium in which only player 3 quits, with probability $1/2$ each date. Player 3's best payoff is 1, and player 2 earns 1 under every deviation. Against player 3, an immediate quit by player 1 earns $5/2$, while waiting until player 3 quits earns 3, the maximal possible stopping return. The equilibrium therefore supplies a uniform payoff as above.

There is a variant excluding every stationary profile with a single quitter as a fallback. Change only $r_3(\{2\})$ and $r_2(\{3\})$ from 1 to $9/10$. All terminal sums are still at least $31/10$. The unique stage equilibrium, its uniform price overshoot, and player 1's perpetual-wait comparison use none of the modified coordinates. Every singleton receipt now pays some other player $9/10$. Under any stationary profile with just that singleton quitting at a positive rate, this other player can gain at least $1/10$ by quitting at once. This rules out approximate single-quitter stationary profiles with vanishing error in the variant. It leaves multiple-quitter and time-dependent profiles available.

The practical missing condition is attainability of a low-earning owner or another implementable continuation at fully active stage equilibria. The proper-support test and even a uniform welfare gap for every terminal outcome leave this choice open. See [the weighted affordable-quitter test](affordable-quitter-selection.md) and [the unrestricted product test](quitter-receipt-product-test.md).
