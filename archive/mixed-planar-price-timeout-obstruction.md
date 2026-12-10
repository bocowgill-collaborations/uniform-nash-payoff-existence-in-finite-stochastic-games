# A mixed planar game in which a fixed continuation price prevents absorption

Consider a positive recursive game with three players, four actions each and a two-dimensional terminal payoff hull. We give a strictly individually rational continuation price in the relative interior of that hull such that, at every finite deadline, every ordinary behavioral $\varepsilon$-Nash profile in the game paying that price on survival has probability at most $9\varepsilon/2$ of even one departure from a distinguished waiting profile. A second estimate specifies which deviations must trigger alarms in order to obtain positive absorption with vanishing regret. The physical infinite game itself has a uniform Nash payoff.

## The game

There is one live state with zero flow. The players are cyclically ordered modulo three and each has actions $C,Q,U,V$. An absorbing outcome pays its vector forever. For tuples with only $C,Q$, the all-$C$ tuple waits. A single quitter gets 3 and each rival gets 4. If precisely $i,i+1$ quit, the receipts in order $i,i+1,i+2$ are $1,5,5$. If all quit, pay $w=(11/3,11/3,11/3)$.

If exactly one player uses $U$ or $V$, that player gets $1/2$ and each other player gets $21/4$. If exactly two use such actions, they get 3 each and the third player gets 5. If all three use them, wait except at $VVV$, which absorbs at $w$. Every positive absorption probability is one.

Every terminal receipt sums to 11. The three singleton vectors are noncollinear with mean $w$, which therefore lies in the relative interior of the true terminal hull. The uniform upper minmax satisfies $m_i\le 3$ because, against rivals always playing $C$, the best terminal prize is 3 and perpetual waiting earns zero. The safe component $CCC$ is a singleton rectangle. The other component is the cube $\{U,V\}^3$ minus $VVV$, connected by paths to $UUU$ and nonrectangular because all three coordinate projections are $\{U,V\}$. At $CCC$ every unilateral exit pays its mover strictly less than $w_i$. At every waiting mixture on the other component each player can earn 5 by $Q$. Thus $w$ has precisely one high rectangle in the terminology of the [mixed-component price criterion](mixed-components-price-index.md).

## A horizon-independent obstruction

Price the live outcome of an arbitrary finite deadline $T$ at $w$. The finite game pays the actual receipt on earlier absorption. Let $D$ be the event of any departure from $CCC$ during this prefix. For a profile $\sigma$, write $d=P_\sigma(D)$. In the deviation in which player $i$ uses $C$ at every stage, let $D_i$ be the event that some rival departs from $C$. Every such departure triggers absorption immediately. The deviator receives at least 4 on $D_i$ and exactly $w_i$ otherwise. A rival single quit pays it 4, a pair of rival quits 5, and one or two auxiliary rival actions pay it $21/4$ or 5.

Couple the three deviations and the honest profile using the same fresh individual random draws at shared histories, through the first honest departure. Before it all four histories agree. At the first departure, for at least two players $i$, a rival departs. This remains true under the $i$-th deviation at that date, including when $i$ also departed in the honest realization. Consequently

$$
\sum_i P_{C,\sigma_{-i}}(D_i)\ge 2d.
$$

Every honest outcome including timeout sums to 11. Bounding each deviation gain above by $\varepsilon$ gives

$$
11+\tfrac23 d\le\sum_i\gamma_i(C,\sigma_{-i})
 \le\sum_i\gamma_i(\sigma)+3\varepsilon=11+3\varepsilon.
$$

Hence $P_\sigma(\text{absorption by }T)\le d\le 9\varepsilon/2$ for every $T$. The argument covers arbitrary behavioral opponents and arbitrary public-history-dependent punishments carried out with the actions of this finite game. These are terminal-prize evaluations of the prefix. Charging a finite physical prefix before a permanent tail changes an $N$-stage average by $O(T/N)$ at fixed $T$.

## When publicly identified deviations end the prefix early

Suppose a public test may stop the game at a live history, after resolving the current physical tuple. If it stops, give each player its minmax $m_i$. Let $D,D_i$ now count departures up to and including the stopping date, and let $a_i$ denote the probability under the always-$C$ deviation of a live alarm. Physical absorption takes priority over a simultaneous alarm. The coupling still holds because all histories agree before the first departure. On a live alarm the deviator loses $w_i-m_i$ relative to the previous bound. Honest terminal sums are at most 11, since $m_i\le3$. Thus

$$
\tfrac23 d\le3\varepsilon+\sum_i(w_i-m_i)a_i.
$$

For honest absorption bounded below and vanishing regret, the sum of these deviation-weighted alarm losses must stay bounded away from zero, even if honest alarm probabilities vanish. If different vectors are paid at alarms, the same proof uses the expected coordinate deficits relative to $w_i$ on the waiting deviations and adds any positive expected honest total surplus above 11.

## Even exact support monitoring alone cannot give departure

Allow arbitrary continuation payoffs after a publicly observed move outside the positive support of a prescribed strategy if the move has not already absorbed. For exact equilibrium and finite $T$, work backwards at a positive-probability live public history. Inductively every supported surviving successor has value $w$. Each supported auxiliary action is strictly worse than switching to $Q$, which always absorbs immediately. For 0, 1 or 2 rival auxiliary actions, $Q$'s receipt is respectively at least $1,21/4,5$, while the supported auxiliary pays respectively $1/2,3,11/3$. Thus no auxiliary is used.

Write $p_i$ for the remaining quit probabilities. If $i$ quits surely, its predecessor strictly prefers to wait regardless of the third player. Joining a sure successor has gain $-3$ or $-4/3$. The successor of $i$ now strictly prefers to join $i$, with gain 1. This forces $i$ to wait, a contradiction. All these comparisons end physically, including after a departure from support.

Suppose all $p_i<1$ and some $p_i>0$. An active $i$ must be indifferent since $C,Q$ both occur in its support. Put $t_j=p_j/(1-p_j)$. Dividing the quit-minus-wait comparison by $(1-p_{i-1})(1-p_{i+1})$ gives

$$
-\tfrac23+t_{i-1}-3t_{i+1}-\tfrac43t_{i-1}t_{i+1}=0.
$$

This forces the predecessor to be active. All three are therefore active, whereas the sum of the three left sides is strictly negative. Only $CCC$ remains, yielding the next induction value $w$. At the deadline the induction hypothesis holds by definition. On-path optimality under ordinary Nash follows by deviating at that public history and using the prescribed profile elsewhere. The [independent audit](finite-prefix-unique-high-rectangle-audit.md) reconstructs these comparisons.

## The physical game

Prescribe one player $j$ to use $Q$ each date with a fixed probability $p\in(0,1/2]$. All other players always use $C$. Player $j$ earns 3 and can only delay this receipt, replace it by $1/2$ with an auxiliary action, or wait forever for zero. Either rival who deviates to $Q$ while live gets 3 when $j$ waits and at most 5 when $j$ quits, thus at most $3+2p\le4$ conditionally. A rival's auxiliary departure pays $1/2$. Waiting receives 4 upon a lone $j$-quit. Finite iteration caps any rival's terminal payoff at 4, including under arbitrary behavioral stopping. In finite averages these upper bounds persist up to the absorption-date convention, while honest averages are within $O(1/(pN))$ of the permanent singleton vector. The stationary profile gives the physical uniform Nash payoff at the live state and the prescribed prizes at absorbing states.

The obstruction applies to this continuation price and its timeout rule. Solan and Vieille's block lemma allows detected deviations to trigger a different continuation, with the incentive error charged to that player's first detection. The alarm inequality identifies a necessary use of this provision for any successful phase here. The mixed-component criterion and its primary-source dependencies are in the [companion note](mixed-components-price-index.md). The present argument uses only direct payoff comparisons. No build or computational search was used.

## The entire physical continuation menu

In this example the physical uniform Nash payoffs at the live state are exactly the three permutations of $(3,4,4)$. A player who independently chooses $Q$ with fixed probability $p\in(0,1/3]$ and $C$ otherwise secures expected terminal payoff at least 3 against any behavioral opponents. To verify this, provisionally value a surviving stage at 3. Against an all-$C$ rival tuple the conditional comparison is equality. Against any other tuple the row with own $C$ pays at least 4, the row with own $Q$ at least 1, and both absorb. Their mean is at least $4-3p\ge3$. Every own $Q$ absorbs, so iteration followed by the geometric survival bound proves the security guarantee. The following proposition now applies with $b_i=4$ and $d_0=1$. The stationary volunteer profiles above attain all its candidate vectors. In particular the relative-interior price $w$ is a convex combination of genuine uniform equilibrium payoffs at positive distance from their menu.

**Proposition.** Consider a finite one-live-state game with zero live flow, bounded terminal prizes, and a distinguished pure joint waiting tuple $C$ that always stays live. Suppose $b_i>0$, $d_0>0$, and the following hold.

* Every terminal receipt has total at most $K=\sum_i b_i-d_0$.
* Whenever $i$ uses its baseline $C_i$ and any rival departs, the game absorbs immediately and the conditional expected receipt of $i$ is at least $b_i$.
* Against each fixed behavioral rival profile, player $i$ can obtain expected terminal payoff at least $s_i-\eta$ for every $\eta>0$, where $s_i=b_i-d_0$ and perpetual survival pays zero. At least one such $s_i$ is positive.

Then every ordinary uniform Nash payoff belongs to the finite set $\{b-d_0e_j\}_j$. If $w_i\le b_i$, $\sum_iw_i=K$, and $g_i=b_i-w_i$, any finite-prefix $\varepsilon$-Nash profile at the fixed live timeout price $w$ satisfies

$$
\bigg(\sum_i g_i-\max_i g_i\bigg)P_\sigma(\text{departure by the deadline})\le n\varepsilon.
$$

For the first assertion, take witnesses with $\varepsilon\downarrow0$. For each fixed profile and unilateral deviation the expected averages converge to the expected terminal receipt, with zero for perpetual survival, by bounded convergence. Thus terminal regret is at most $\varepsilon$. The terminal security inequalities give each honest coordinate at least $s_i-\varepsilon$. For an actor with $s_i>0$ and a fixed date $t$, follow the profile until $t$ and switch to the security reply at each still-live public history. There are finitely many such histories. The expected honest terminal contribution from paths still alive at $t$ but eventually absorbed vanishes as $t\to\infty$. Therefore $\varepsilon\ge s_i P_\sigma(\text{perpetual survival})$, taking the security approximation to zero. Since $\max_i s_i>0$, also $K>0$, so both absorbed terminal totals and zero on perpetual paths are bounded by $K$.

For each player $j$, sample the tentative time at which it would first depart along the deterministic all-$C$ history. These times are independent because the strategy profile uses independent behavioral randomization. Write $u_j$ for the probability this tentative time is infinite. The event that all tentative times are infinite entails perpetual survival, so $\prod_j u_j\le P_\sigma(\text{perpetual survival})\to0$. On a subsequence some fixed $j$ has $u_j\to0$. For every $i\ne j$, the always-$C_i$ deviation absorbs as soon as any rival first departs and then pays $i$ at least $b_i$. The probability of such a departure is at least $1-u_j$. Consequently the limiting equilibrium gives every $i\ne j$ at least $b_i$ and gives $j$ at least $s_j=b_j-d_0$. Their sum equals the terminal total cap. Every coordinate is forced to its stated level. This proves containment; for particular games the actual attainability of a listed vector requires its own strategy.

For a finite deadline, the always-$C_i$ deviation gives at least $w_i+g_iP_i(D_i)$, using $D_i$ as above. At each first honest departure at most one index fails to witness a rival departure in its coupled deviation. Thus $\sum_i g_iP_i(D_i)\ge(\sum_i g_i-\max_i g_i)P_\sigma(D)$. Summing the regret bounds and applying the honest budget proves the second assertion. The argument also works when the budget holds for conditional mean receipts on each absorbing action tuple.

**Pickup.** The next open step for mixed components is to certify an ordinary strategy in the unique-high-rectangle chamber using a continuation the physical game can supply, or to construct a block whose live-alarm probabilities under the relevant suppressing deviations satisfy the lower bound above. A finite prefix at an arbitrary individually rational point of the actual terminal hull, with that same point at every survival timeout, cannot perform this step. Two independent readers reconstructed the general payoff-menu and fixed-deadline arguments. The companion audit also derives a linear distance estimate for approximate terminal Nash payoffs in the displayed game.

**Exact menu and existence for nonnegative terminal prizes.** Suppose the proposition's hypotheses hold, at least two players are present, and terminal payoff coordinates are nonnegative. Then the entire menu consists exactly of the vectors $b-d_0e_j$ for those $j$ having an action different from $C_j$. In the necessity proof an inactive $j$ has $u_j=1$, so it cannot supply the extracted index. A positive security guarantee implies at least one active player.

To prove sufficiency fix any active $j$. Sending a nonbaseline action alone always absorbs since some other player is waiting. Every rival receives at least its $b_i$ in expectation, so the budget caps the mover's own mean at $s_j=b_j-d_0$. Nonnegative prizes imply $s_j\ge0$. If $s_j>0$, the stated security guarantee against rivals always waiting forces one pure solo action with mean $s_j$. Indeed any behavior against them gives a mixture of the finitely many solo means and zero from perpetual waiting. If $s_j=0$, every solo already attains that mean. The total cap and the rival bounds imply that the full mean vector of the chosen action is $b-d_0e_j$.

Let only $j$ attempt this action, independently at each still-live date with probability $p\in(0,1/2]$. The honest terminal mean is its solo vector. A deviation by $j$ can only delay, replace or cancel its own solo receipt, which bounds both terminal and long-horizon average payoffs by $s_j$ up to the absorption-date convention. Consider a deviation by another player $i$. When $i$ waits, the sole $j$-quit pays $i$ exactly $b_i$ in expectation. At an $i$-attempt, conditional on its private choice, $j$ waits with probability $1-p$. This produces immediate absorption with $i$'s mean at most $s_i$. A simultaneous attempt can give any bounded receipt or remain live. The expected number of $i$-attempts before absorption is at most $1/(1-p)$, since each has conditional absorption probability at least $1-p$. Summing conditional comparisons with live value $b_i$ therefore bounds the rival's improvement at $O(p/(1-p))$. Every stage under this deviation has absorption probability at least $\min(p,1-p)$ regardless of its strategy. Expected finite-horizon averages consequently approach the terminal comparisons uniformly over those deviations with error $O(1/(N\min(p,1-p)))$. Choose $p$ before the common horizon threshold. Absorbing initial states have their given payoffs. This constructs each listed vector with ordinary behavioral Nash incentives.
