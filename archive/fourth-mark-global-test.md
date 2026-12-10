# Which players must appear in an absorbing-game Bellman barrier?

**Theorem.** In an ordinary finite quitting game, suppose player $k$'s receipt from quitting alone is at least its actual independent-opponents upper minmax $m_k$. Every strictly positive one-live Bellman barrier must depend on $k$'s continuation ceiling. The barrier can be nonsmooth, and its one-step inequality can use *every* player's deficit and every simultaneous-quitting reward. In the four-player positive-partner game, this excludes a barrier depending on any three players' prices for every completion of the multiple-quitting rows. It does not establish a uniform equilibrium for the arbitrary completion. The stopping-tree criterion is the [one-live polynomial alternative](absorbing-game-polynomial-barrier.md).

## Eliminating a price that the barrier ignores

Let $F$ depend only on the ceilings of a visible subset $J$. Fix one product $x$ and all the visible coordinates of a feasible one-step assignment. Write $H$ for the upper endpoint of the common physical payoff box and let $i\notin J$. At an own action $d$, against the prescribed rivals, write $h_d$ for the physical hazard and $B_d$ for the unconditional absorbing contribution to $i$'s own payoff. Define

$$
 L_d=B_d+(1-h_d)m_i,\qquad U_d=B_d+(1-h_d)H,\qquad
 c_i=\max\{m_i,\max_d L_d\}.
$$

The minimum total one-step cost from coordinate $i$, including its honest slack and absorbing child excess, is exactly

$$
         C_i(x)=\sum_d x_i(d)(c_i-U_d)_+ .                       \tag{1}
$$

Indeed, for a parent price $w_i$ these two charges sum to $w_i-E_L Z_i-E_A r_i$, so assigning an absorbing child more than its true reward does not improve the minimum. For each own action its conditional contribution $t_d=E_{L\mid d}Z_i+B_d$ lies in $[L_d,U_d]$ and is at most $w_i$ by the deviation constraint. Necessarily $w_i\ge c_i$. Therefore the charge is at least $\sum_d x_i(d)(w_i-U_d)_+\ge C_i$. For equality put $w_i=c_i$, assign true absorbing receipts, and choose the live child price conditional on action $d$ so that $t_d=\min(c_i,U_d)$. If $h_d=1$, the interval is a singleton and this already holds. Otherwise a constant live child price in $[m_i,H]$ conditional on the player's observed action realizes the target. The public joint action allows all omitted players to do this simultaneously, including off-support own actions. Thus the Bellman inequality for $F$ is equivalent, node by node, to its visible version with the additional cost $\sum_{i\notin J} C_i(x)$. At the immediate-timeout boundary the omitted parent coordinates may be set to their floors. This elimination concerns a certificate with an omitted coordinate. Its minimizing prices at successive nodes need not be consistent continuation payoffs in a physical strategy.

## Introducing a small fourth-player quitting probability

Let $s_k$ be the own solo receipt of the proposed omitted actor, with $s_k\ge m_k$. Fix $0<e<1$. At a prospective profile every other player $j$ maximizes its true stationary terminal average $B_j/h$ over its own mixed action. Player $k$ assigns probability at least $e$ to Quit and maximizes the *one-step* successor-minmax receipt $E L_{a_k}$ on that restricted simplex. Since the honest hazard is at least $e$ even after any other player's deviation, the other players have continuous, own-quasiconcave objectives. Player $k$'s objective is multilinear. Compact convex simplices, nonempty convex best-reply sets, and the closed graph of best replies give a simultaneous fixed point by Kakutani.

At this profile put $z_j=B_j(x)/h(x)$ for all $j\ne k$. Every pure own action of $j$ satisfies $B_{j,d}+(1-h_{j,d})z_j\le z_j$, with equality on its support; this is the defining ratio inequality. Moreover $z_j\ge m_j$: the fixed stationary rivals force absorption with per-period probability at least $e$ under every behavioral response, so the ratio optimum bounds every terminal response by iterating the displayed inequality. The mean time to absorption is at most $1/e$, and finite average payoffs differ from the terminal comparisons by $O(1/(Ne))$, uniformly in the response. Consequently these admissible opponents hold $j$'s physical upper minmax to at most $z_j$. Choose parent and all live child prices equal to $z_j$ in those coordinates; all absorbing children receive their true physical rewards. This gives zero honest cost for each $j\ne k$.

For $k$, $\max_d L_d\ge m_k$ for every product of rivals: if any rival quits with positive probability, every own action has a positive hazard against those fixed rivals, and the maximum of the two terminal ratios is at least $m_k$ by the same repeated comparison. If no rival quits, Wait has $L_{\rm Wait}=m_k$. Put $c=\max_d L_d$, assign $c$ to the parent, $m_k$ to each live child and the true reward to every absorbing child in this coordinate. All own moves satisfy the ceiling constraint. The restricted optimizer attains at least the value of first assigning mass $e$ to Quit and putting the remaining mass on a cap maximizer, so its honest slack is at most $e(c-L_{\rm Quit})$.

If $F$ ignores $k$, it takes the same value on every live child as at this parent. Its full Bellman inequality therefore implies

$$
             h(x)\inf F\ \le\ h(x)F(z_{-k})\ \le\ e(c-L_{\rm Quit}). \tag{2}
$$

Here $F(z_{-k})$ also allows omission of more than one actor. Take any sequence of fixed points as $e\downarrow0$ and a subsequence on which the hazard has a limit. For a positive limiting hazard the right side divided by $h$ tends to zero by boundedness. For zero limiting hazard every player's quit probability tends to zero, so $L_{\rm Quit}\to s_k$, $L_{\rm Wait}\to m_k$ and $c-L_{\rm Quit}\to0$. Since $h\ge e$, (2) again contradicts strict positive infimum. No differentiability, irreducibility, tournament over owners, restriction on the other players' number, or bounds on the signs of collision receipts enter this calculation.

The same proof applies to a general one-live game if $k$ has a fixed pure action $b$ with $h(b,r)\ge c_0>0$ at every product of rivals $r$, and at every $r$ permitting a zero-hazard own action its conditional terminal receipt from $b$ is at least $m_k$. Force probability at least $e$ on $b$, so $h(x)\ge c_0e$. At every rivals' product $\max_d L_d\ge m_k$: a safe own action gives equality in its own row when present, and otherwise every response faces uniformly positive hazard at those fixed stationary rivals. At a vanishing-hazard fixed-point sequence the honest cap average is $m_k+O(h)$, while it is at least $c-e(c-L_b)$. Thus $c\to m_k$. Every limiting rivals' product admits a safe action from the honest support; the hypothesis gives $\liminf L_b\ge m_k$. This proves $(c-L_b)e/h\to0$. Certain absorption against every rival action is sufficient but unnecessary.

Formula (1) gives a wider version. Let $v$ be a fixed own mixed action with $h(v,r)\ge c_0>0$ for all rivals' products. At every rivals' product $r_*$ permitting a safe own action, require only $U_d(r_*)\ge m_k$ for each $d$ in the support of $v$. Restrict $k$'s mixed choice to $ev+(1-e)z$ and maximize the same lower cap there. The unforced distribution $z$ uses only maximizers $L_d=c$, so (1) is at most $e\sum_d v_d(c-U_d)_+$. The honest cap average is at least $c-O(e)$; as before $c\to m_k$ whenever $h\to0$. The required lower bounds on the $U_d$'s then yield $C_k/h\to0$. The live child's upper allowance can therefore protect an imperfect forced move even when that move's own conditional terminal receipt is below the physical floor.

## Tests on the partner and free-mark examples

In the four-player positive-partner game the own solo award is zero and the perpetual live flow is $-1$. All-continuing rivals give $m_k\le0$ for every player and for every choice of collision rewards. The theorem therefore excludes every positive barrier omitting even one player's price. The actual physical all-live occupation also fails: its unique product is unanimous continuation, whose own pure departure pays zero rather than the occupied flow $-1$. Any nonexistence certificate for this family using the tree alternative would have to depend essentially on all four individual prices.

One can see the small-charge product particularly explicitly for this table. Omit player 4, partnered with 3, fix its quit probability $p>0$, and impose the terminal indifferences of players 1, 2 and 3. Write $Q_i$ for $i$'s conditional payoff from quitting now, $B_i^C$ for the unconditional absorbing contribution from waiting, and $h_i^C$ for its hazard when waiting. These three equations $B_i^C-h_i^C Q_i=0$ are polynomial in all four hazards; they vanish at zero. Their derivative in the three unknown visible hazards there has rows $(0,4,-1),(4,0,-1),(-1,-1,0)$; the fourth column is $(-1,-1,4)$. The matrix is invertible, and the unique local implicit-function solution is

$$
       p_1=2p+O(p^2),\qquad p_2=2p+O(p^2),\qquad
       p_3=7p+O(p^2).
$$

For small $p$ every component is an admissible interior probability. All three visible actors are exact terminal best responders because the invisible actor forces absorption in geometric time. In (1) the invisible upper interval for waiting tends to $H>0$, both the invisible quit receipt and the shift of the waiting lower cap from $m_4\le0$ are $O(p)$, and $c_4\ge Q_4$, $c_4=O(p)$. Thus $C_4=O(p^2)$ while $h=12p+O(p^2)$. This recovers the contradiction for arbitrary joint-payoff tables without the optimization of the invisible actor. It also shows why paying its full *stationary terminal regret* can give the wrong test for a projected Bellman barrier.

For a *physical* optional fourth singleton, the condition $s_4\ge m_4$ is enough in ordinary quitting even when the fourth actor's collision rewards vary arbitrarily across coalitions. In particular all completions of the [free-mark planar example](three-interests-free-planar-mark-obstruction.md) with fourth solo receipt zero and fourth perpetual flow at most zero obey it, regardless of the other three projected collision coordinates. The positive polynomial passing every recentered infinitesimal primitive comparison in the [local test](one-statistic-and-two-player-barriers.md) must fail a full physical one-step comparison in these completions. If the free mark is instead an inseparable composite and no omitted actor has an affordable uniformly proper row, the argument does not apply. Likewise an omitted actor with $m_k>s_k$ can leave a fixed gap at zero limiting hazard. The surviving obligations are a genuinely full-coordinate barrier or a class where the protected-action condition fails; neither is a counterexample to equilibrium existence. Paper calculation, with no Lean build or solver run.
