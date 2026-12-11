# A nonrectangular safe component with a unique stationary discounted equilibrium

December 10, 2026. This one-live-state example isolates a limitation of a proposed construction that modifies auxiliary flows near rectangular safe components and uses the original discounted game elsewhere. The stationary discounted equilibrium is unique at every discount, but using it at all sufficiently long horizons gives regret bounded away from zero. Its limiting stationary product also fails, even with a player receiving less than its true minmax. The physical game has a uniform Nash payoff.

## Game

Players 1 and 2 each choose wait $W$ or mark $M$. Player 3 chooses $L$ or $R$. Write $I=1$ under $L$ and $I=0$ under $R$. A live date has the following reward and transition.

| Players 1 and 2 | Reward | Transition |
| --- | --- | --- |
| $WW$ | $(0,0,1-I)$ | stay live |
| $WM$ | $(1,-1,1/2)$ | stay live |
| $MW$ | $(7/4-I,-1,1/2)$ | stay live |
| $MM$ | $(0,0,I)$ | absorb with this permanent prize |

The safe cells are $\{WW,WM,MW\}\times\{L,R\}$. They form one connected nonrectangular Hamming component. The two maximal safe rectangles meet at $WW\times\{L,R\}$. A mark from $WW$ by a single signaler has zero hazard, while independently marking with respective probabilities $p_1,p_2$ has hazard $p_1p_2$.

## Unique stationary discounted equilibrium

Fix a current-stage discount weight $0<\delta<1$; on survival the next date has weight $1-\delta$. Write $z=\Pr(L)$, $c(z)=7/4-z$, and $t=\sqrt\delta/(1+\sqrt\delta)$. Each player best responds to the stationary independent marginals of the other two.

If player 1's rival marks with probability $p$, waiting forever is worth $p$. Marking once and then evaluating survival at $p$ gives an increment over this value of

$$D_1(p,z)=\delta(1-p)(c(z)-p)-p^2.$$

If the increment is positive, the optimal value exceeds $p$ and waiting even once is strictly suboptimal. If it is negative, the constant $p$ satisfies the maximizing Bellman equation with wait uniquely optimal. Zero gives indifference. The corresponding waiting value for player 2 is $-p$, and its increment from a mark equals

$$D_2(p)=p^2-\delta(1-p)^2.$$

Thus 1 strictly marks against a pure wait and strictly waits against a pure mark. Player 2 strictly waits against a pure wait and strictly marks against a pure mark. If either player used a pure move the other would have a strict pure response; the resulting four possibilities form a cycle without a mutual best response. Therefore both mix. Player 2's indifference fixes $p_1=t$.

Player 3's labels have the same continuation distribution. Its first-stage value difference between $L$ and $R$ is $p_1p_2-\delta(1-p_1)(1-p_2)$. With $p_1=t$ it has the sign of $p_2-t$. The function $D_1$ is strictly decreasing in $p$ since its derivative is $-\delta(c(z)+1)-2(1-\delta)p<0$. At $p=t$ its sign is that of $c(z)-1$, equivalently $3/4-z$. Thus $D_1(p_2,z)=0$ implies $p_2>t$ whenever $z<3/4$ and $p_2<t$ whenever $z>3/4$. In the first case player 3 would strictly choose $L$, forcing $z=1$; in the second it would strictly choose $R$, forcing $z=0$. Hence necessarily

$$p_1=p_2=t,\qquad z=3/4.$$

The three exact indifferences give the converse through the discounted Bellman equations. This proves uniqueness of the stationary equilibrium without ruling out other behavioral discounted equilibria.

## Failure of both stationary transfers

The true honest absorbing hazard is $q=t^2$, so $q/\delta\to1$. At every fixed discount the stationary profile absorbs almost surely. Its expected long-run average for player 3 tends to $3/4$. That player can always choose $L$, preserving the absorption law and receiving permanent payoff one. Its large-horizon gain tends to $1/4$ for each fixed profile, which contradicts a uniform approximation of arbitrarily small error.

The limiting stationary product has both signalers wait. Its constant expected payoff to player 3 is $1/4$. Player 3's true upper minmax is exactly $1/2$: a fair independent choice between $L$ and $R$ yields expected $1/2$ at every live tuple, including the permanent prize on absorption. Conversely the other two players can choose $WM$ forever and keep its payoff equal to $1/2$. No strategy that implements this product's honest payoff can cover its true floor.

## The physical game has a uniform Nash payoff

Choose $\kappa>0$ small. Prescribe the pure live tuple $WWR$ throughout unless player 1 marks. After its first mark on a surviving date, have player 2 mark independently at probability $\kappa$ at every future date, and have player 3 continue to choose $R$. During a deviation by 1, its honest-path predecessors and any current waiting stage before its first mark earn zero. The triggering mark costs at most $7/4$ in the payoff upper bound. In the punishment, each stage reached live with player 1 waiting gives expected reward $\kappa$; each stage on which it marks has conditional hazard $\kappa$. Hence the expected number of live punishment dates when it marks is at most $1/\kappa$. Its permanent prize is zero. Its $N$-stage payoff is at most $\kappa+(7/4)(1+1/\kappa)/N$. Player 2's payoffs are everywhere nonpositive, and player 3's at most one. The honest profile earns $(0,0,1)$ at every horizon. Taking $\kappa$ small and then a fixed common horizon threshold proves the ordinary uniform Nash assertion for this game, including from every absorbing initial state.

## Relation to previous signed results

The extra player matters for this particular two-rare-move construction. In a two-player binary game with the same three safe cells and only $MM$ absorbing at a fixed vector $r$, consider interior stationary discounted equilibria with both marking probabilities much larger than $\delta$. The wait action never absorbs, so indifference gives $V_i=\ell_i(W;x_{-i})$, the expected physical wait flow. The mark equality gives $|V_i-r_i|\le 2K\delta/p_{-i}$ when all absolute payoffs are at most $K$. Honest stationary play eventually absorbs for $r$. Its best long-run response against the fixed rival is $\max(r_i,\ell_i(W;x_{-i}))$, by the [fixed-product best-response formula](nonabsorbing-simultaneous-outside-actions.md). Thus asymptotic regret vanishes in that binary two-player regime. In the three-player example both signalers' rare-action indifferences leave a separate player's terminal label choice.

The [signed absorption-block transfer](signed-nonrectangular-absorption-blocks.md) requires that the low-live-payoff proxy preserve the physical individually rational terminal domain, or a physical substitute for the inward-price conditions. The [forced-survival example](signed-nonrectangular-survival-forced.md) shows that physical survival can itself give a binding security guarantee: every vanishing-regret equilibrium then absorbs with vanishing probability. The present example addresses a different inference. A proof that leaves all nonrectangular components unmodified can encounter a unique discounted equilibrium with finite positive hazard-to-discount ratio, even though two independent near-boundary moves generate its entire hazard. This is a failure of that stationary inference, rather than a nonexistence example. The calculations and the equilibrium construction are paper proofs.
