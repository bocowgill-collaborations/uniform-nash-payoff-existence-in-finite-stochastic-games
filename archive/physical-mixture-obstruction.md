# A physical occupation and exit law that cannot be combined

In the following one-state game, stationary discounted equilibria yield a live occupation and an absorbing law whose equal mixture covers every security floor. Every implementation of those two loads in the uniform Cesàro game gives one player a deviation gain of at least $1/2$ in the long-horizon limit. The original game has a uniform equilibrium payoff of zero.

## The game and its genuine terminal minimum

At the live state row chooses $T$ or $U$, column chooses $C$ or $Q$, and a third player chooses $B$ or $G$. All actions are simultaneous and publicly observed. Write $t=\mathbf1_T$ and $b=\mathbf1_B$.

| Column | Current reward | Successor |
| --- | --- | --- |
| $C$ | $(t,0,-b)$ | The live state |
| $Q$ | $(-t,2t-1,b)$ | An absorber paying this same vector forever |

All three full-game upper minmax values are zero. Row secures zero by using $U$, and column caps row at zero by quitting immediately. Column secures zero by continuing forever, and row caps column at zero with $U$. The third player secures zero with $G$, and column caps that player at zero by continuing forever.

In a finite terminal test omit the live flows and use the true zero minmax at a live cutoff. Write $a$ for honest absorption probability and $a_T$ for absorption at $(T,Q)$. Row earns $-a_T$ and column earns $2a_T-a$. Their guarantees of zero give
$$
  a_T\le\varepsilon,\qquad a-2a_T\le\varepsilon,\qquad a\le3\varepsilon
$$
at every terminal $\varepsilon$-equilibrium. Continuing at $(U,C,G)$ to a finite cutoff is an exact terminal equilibrium. Thus the genuine minimum timeout equals one and its only limiting payoff is zero. The same minimum applies if all $C$ transitions are designated as one public return to their common successor. A game cut at the $K$th such return at proxy zero terminates by date $K$. For each finite $K$, its preterminal stage contributions vanish as the evaluation horizon grows, giving the same inequalities in the limit, with bounds independent of $K$. [Public-return minimum](edge-return-minimum.md)

## Exact discounted incentives

For player $i$ use weights $\lambda_i(1-\lambda_i)^{n-1}$ at date $n\ge1$, with $0<\lambda_i<1$. Thus a $Q$ action pays the absorbing vector from the current date, while a $C$ action has value $\lambda_i g_i+(1-\lambda_i)V_i$. Set $\lambda_1=\delta$, choose a fair row, let column quit with probability $q=\delta/(1+\delta)$, and prescribe $B$ to the third player.

Row's value is zero. The gain of $T$ over $U$ is $(1-q)\delta-q=0$. Column's value is zero at every $\lambda_2$ since quitting against a fair row pays zero in expectation and continuing gives zero current flow. The third player's gain of $B$ over $G$ is $q-(1-q)\lambda_3$. Hence $B$ is optimal for $\lambda_3\le\delta$, and the third player's value is
$$
             V_3=\frac{q-(1-q)\lambda_3}{q+(1-q)\lambda_3}
                 =\frac{\delta-\lambda_3}{\delta+\lambda_3}.
$$
These one-state Bellman comparisons establish optimality against arbitrary behavioral deviations by discounted iteration.

With common discount parameter $\delta$, all three players' actions tie at zero. The honest expected discounted weight on the absorbing payoff is $q/[q+(1-q)\delta]=1/2$. The conditional mean live flow is $g=(1/2,0,-1)$, below the third player's security floor, and the actual mean absorbing payoff is $R=(-1/2,0,1)$. The same independent product is an exact equilibrium in the single-return test paying $\delta g(a)$ on a $C$ return and the true absorbing reward on $Q$. Thus the conditional ties and the live occupation arise from one product. [Secondary return payments](secondary-return-payoff.md)

## What happens to any physical implementation

Consider any behavioral profile in the physical game. Let $\tau$ be the first $Q$ date, possibly infinite, and let $a_B=\Pr(\tau<\infty,\ B\text{ at }\tau)$. At horizon $N$, write $A_{B,N}$ for the expected fraction of dates at or after a $B,Q$ absorption, and $L_{B,N}$ for the expected fraction of dates spent playing $B,C$ before absorption. The third player's honest expected average is exactly $A_{B,N}-L_{B,N}$, and $A_{B,N}\to a_B$ by bounded convergence.

Fix $H$. The third player can copy the prescribed strategy through $H$ and thereafter always play $G$ while live. Any earlier $B,Q$ absorption pays one forever. On survival to the switch all subsequent payoffs are zero under every response of the other two players. For $N>H$, the deviating average is at least
$$
     (1-H/N)\Pr(\tau\le H,\ B\text{ at }\tau)-H/N .
$$
For any profile with regret at most $\varepsilon$ at all sufficiently long horizons, first take $N\to\infty$, then $H\to\infty$. The result is $\limsup_N L_{B,N}\le\varepsilon$. This bound holds separately for each witness, so its cutoff date may depend on that witness. It allows arbitrary public histories, punishments after the switch, and dependencies between the quit and third-player actions through past play.

Suppose the proposed limiting allocation uses live mass $L$ with mean flow $g$ and puts its remaining mass on the actual $B,Q$ labels. Allow arbitrary reweighting of the two row labels, and let $a_T$ be the total mass of $T,Q$. For this allocation to cover the three zero floors one needs
$$
 L/2-a_T\ge0,\qquad 2a_T-(1-L)\ge0,\qquad 1-2L\ge0.
$$
They force $L=1/2$ and $a_T=1/4$. The third coordinate of the specified live occupation requires $L_{B,N}$ to approach $1/2$ in that allocation. The preceding deviation gives asymptotic regret at least $1/2$, even if different strategies are chosen at each accuracy. In particular the zero vector attained by averaging the discounted loads cannot be implemented *with those loads* by uniform equilibrium witnesses.

There is also an exclusion for the payoff itself when only one player's discount rate is comparable to the quit rate. Take $\lambda_1=\delta$ and $\lambda_2=\lambda_3=\delta^2$. The exact discounted equilibrium above has limiting payoff $(0,0,1)$. For a fixed physical profile write $a=\Pr(\tau<\infty)$ and $a_T=\Pr(\tau<\infty, T\text{ at }\tau)$. Column's honest averages tend to $2a_T-a$. Row's honest averages have limsup at most $1-a-a_T$, since its live payoff is at most one. Their guarantees of zero imply $2a_T-a\ge-\varepsilon$ and $a_T\le1-a+\varepsilon$ for any uniform $\varepsilon$-regret witness. Consequently $a\le2/3+\varepsilon$. The third player's honest limsup is at most $a$, since live flow is nonpositive and absorbing rewards are at most one. Every physical uniform equilibrium payoff therefore has third coordinate at most $2/3$.

**A physical uniform solution.** Prescribe $(U,C,G)$ until the first observed $T$. If the game remains live, column quits at the following date and row uses $U$. Honest play earns zero. Row can earn at most one unit in total before this response and at most zero thereafter. Column earns $-1$ upon any unilateral quit and zero from waiting. The third player earns at most zero against perpetual continuation. Honest error is zero and maximal gain is at most $1/N$ at horizon $N$.

## Two different players with rare quitting actions

Replace column by two volunteers. Any quit absorbs. At absorption each quitter gets $2t-1$ and each volunteer who waited gets zero. Both get zero live flow. Row and the third player from the preceding game retain their actions and rewards, with the third player now listed last. Each volunteer secures zero by waiting, and row caps either at zero with $U$. The other two minmax calculations also continue to hold. In the terminal test total volunteer payoff is at most $3a_T-a$, because at most two players win on a $T$ quit and at least one loses on a $U$ quit. Thus $a_T\le\varepsilon$ and $a\le5\varepsilon$. The genuine minimum is still one. A zero physical uniform payoff is implemented as above by having one designated volunteer quit after an observed $T$.

Let each volunteer independently quit with probability $1-\sqrt{1-q}$. The union has probability $q$, and each volunteer's conditional quit and wait values are exactly zero against the same fair row, including on simultaneous quits. Both solo-quit rates are asymptotic to $\delta/2$. The row and last player's discount calculations are unchanged. The common-discount mean vectors are $(1/2,0,0,-1)$ on live play and $(-1/2,0,0,1)$ at absorption. Their only floor-covering mixture again has live weight $1/2$ and incurs regret at least $1/2$. Even if all observed absorbing labels are reweighted freely, row's floor and the summed volunteer floors imply $a_T\le L/2$ and $3a_T\ge1-L$. Thus $L\ge2/5$, and the last player's switching deviation gives regret at least $2/5$ for every such floor-covering allocation.
