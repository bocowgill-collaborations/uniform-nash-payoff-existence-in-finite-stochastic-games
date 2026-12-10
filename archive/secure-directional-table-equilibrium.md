# Uniform equilibria in the directional quitting tables

Let $n=2h\ge8$, with $h$ even. Use the [directional table](secure-six-player-simon-table.md) with raw singleton receipt 1 for the quitter, $1+H$ for its opposite, $1+b$ for each adjacent player, and $1-c$ for others. Spectators at simultaneous quits get their highest singleton award from the group. A quitter gets 1 except that it gets $1+b+c$ when its predecessor quits and its successor and opposite both wait. Perpetual play pays zero. Assume

$$0<c<1,\qquad b>0,\qquad H\ge b,\qquad D:=H-(n-1)c>0.$$

**Theorem.** This table admits an ordinary uniform Nash equilibrium payoff. This includes the explicit eight-player table $b=1,c=1/t,H=t^9$ with $t>8!+1$, in which every sufficiently accurate equilibrium has a date with substantial simultaneous quitting. The construction does not assume stationary play.

### Stage games

In $G(w)$ a unanimous wait gives $w$. Let $p_i$ denote player $i$'s probability of quitting, $m=\max_i p_i$, and $d=1-\prod_i(1-p_i)$ the probability of absorption. When the rival quitters form a nonempty set $S$, the gain from joining over waiting is $-H$ if the opposite quits, $-b$ if the successor quits without the opposite, and $+c$ otherwise.

No Nash equilibrium of $G(w)$ has a sure quitter for any $w$. A sure quitter $j$ makes its predecessor and opposite strictly prefer waiting. These are both blockers of $j+h-1$, which then strictly prefers quitting because $j$ certainly quits. Since $\gcd(h-1,2h)=1$, iteration would make everyone a sure quitter, a contradiction.

Let $\eta>0$, and suppose all $w_i\ge1-\eta$. At a stage Nash equilibrium, a player who quits with positive probability is indifferent, because all hazards are below one. For every such player $i$ the expected disadvantage from joining when its opposite quits is $Hp_{i+h}$. The positive benefit on unblocked rival-quit outcomes is at most $c(n-1)m$, and is also at most $c(1-p_{i+h})$. On no rival quit the benefit is $1-w_i\le\eta$. It follows that $(H+c)p_{i+h}\le c+\eta$. Moreover, if the opposite of a largest-hazard player is active, then $m\le K\eta$ with $K=1/D$.

Define $B=\max(1+H,1+b+c)$, an upper bound for all receipts, and put $L=n+D/2>n$. Let

$$W_\eta=\{w\in[1-\eta,B]^n:\min_i w_i\le1,\ \sum_i w_i\ge L\}.$$

This set is compact and nonempty, for example by taking one coordinate 1 and all others $B$. Fix $\eta<1$. If a stage Nash equilibrium has full support, the preceding estimate gives $m\le K\eta$. Every player's pre-value $U_i$ then equals its immediate quitting payoff

$$Q_i=1+(b+c)p_{i-1}(1-p_{i+1})(1-p_{i+h})\le1+(b+c)m.$$

The identity $U=(1-d)w+d\,\mathbb E[r\mid\mathrm{absorption}]$ gives $|U_i-w_i|\le Bd\le Bnm$. It follows that $\sum_i w_i\le n+n(b+c+Bn)K\eta$. Fix $\eta$ small enough to make this strictly less than $L$. Thus every nonempty Nash support at $w\in W_\eta$ is proper and contains a player with inactive predecessor. That active player's quit and wait values agree and equal 1.

### A continuation set with positive absorption

Choose $\delta>0$, set $\eta=B\delta$, and take $\delta$ sufficiently small for the preceding estimates and for $\max(\eta,2\delta(H+c))<D/2$. For every $w\in W_\eta$, construct a product prescription $p'$.

* If $\min_iw_i=1$, all players waiting is a stage Nash equilibrium. Pick a player $i$ with $w_i=1$ and let it quit with probability $\delta$.
* If $\min_iw_i<1$, all-wait is not a Nash equilibrium. Pick any stage Nash equilibrium $p$. Its support is nonempty and proper. Pick an active $i$ whose predecessor is absent. If $d\ge\delta$ retain $p$. Otherwise raise $p_i$ to $p_i+\delta(1-p_i)$, leaving all other marginals fixed.

The selected player has exactly equal quit and wait values of 1 before perturbation, even in the first case. Its own pre-value stays 1. At every original Nash all players get at least 1 since quitting guarantees that amount. Changing one marginal by at most $\delta$ changes any other player's expected payoff and each of its pure action payoffs by at most $B\delta$. Thus the new pre-vector is in $[1-\eta,B]^n$, has minimum at most 1, and every positively prescribed action is a $2B\delta$-best reply. The possibly newly supported action of the selected player was already a best reply. The new hazard is at least $\delta$.

It remains to check the sum constraint. At any nonempty coalition $T$ the total receipt is at least

$$n(1-c)+c|T|+(H+c)|\{j\in T:j+h\notin T\}|.$$

The first term counts the floor of every receipt. The second counts the additional floor for quitters and the last counts high receipts at their distinct waiting opposites. For an unchanged equilibrium, $(H+c)(1-p_{i+h})\ge H-\eta$ whenever $p_i>0$. Multiply by $p_i$, sum, and use independence and $\sum p_i\ge d$. The resulting conditional total receipt on exit is at least $n(1-c)+c+H-\eta=n+D-\eta\ge L$. For a modified prescription all new hazards are at most $2\delta$ because the old hazard was less than $\delta$. The same estimate gives conditional exit welfare at least $n(1-c)+c+(H+c)(1-2\delta)\ge n+D-2\delta(H+c)\ge L$. The honest pre-vector is a mixture of the input and the conditional exit vector, so its sum is at least $L$ in all cases. The construction uses the exact input price throughout.

### The physical uniform equilibrium

For each $\delta$, the compact set $W_\eta$ now has a terminating backward selection for every input at minimum hazard $\delta$ with perfect stage error $2B\delta$. Proposition 2.3 of Solan and Vieille applies by its finite-mesh argument to these constants. Explicitly partition $W_\eta$ into sets of diameter at most $\delta^2$. To each cell assign one representative input and the cell containing its selected output. The resulting finite map has a cycle. In reverse order use these products as a periodic calendar. Its true values are within $\delta$ of the cell representatives on this cycle: the maximum error satisfies $e\le\delta^2+(1-\delta)e$. Thus all supported actions remain $O(B\delta+\delta)$-best replies against the actual next continuation. Each suffix absorbs almost surely. Proposition 2.4 converts these terminating, locally perfect calendars into ordinary terminal equilibria with regret tending to zero, either along the calendars or by a stationary alternative. The source normalization is running payoff zero and own singleton payoff 1, as here. Its Proposition 2.13 gives uniform finite-horizon regret at any strictly higher tolerance. Bounded convergence gives each fixed profile an honest limiting expected payoff, and compact extraction supplies a common target vector along decreasing tolerances. Absorbing initial states have fixed continuation payoffs. [Solan and Vieille, *Quitting Games*, Propositions 2.3, 2.4 and 2.13](https://www.math.tau.ac.il/~eilons/quitting19.pdf)

**A second parameter range.** For the same symmetric table let $S=H+2b-(n-4)c$ be the normalized singleton column sum. If $S\le0$, there is a stationary uniform payoff without the assumption $D>0$. At a common positive stationary hazard $p$, write $F(p)$ for the conditional expected receipt from letting the rivals absorb and $Q(p)$ for the receipt from quitting now. A pure planned quit date yields a convex combination of those two numbers, because any earlier absorption by the rivals has the same conditional mark law. The infinite date gives $F(p)$. Both functions are continuous for $p>0$, with $\lim_{p\downarrow0}(Q-F)=-S/(n-1)$ from the conditional rival singleton limit, and $Q(1)-F(1)=-H<0$. For $S<0$ some positive interior hazard equates them, yielding an exact stationary terminal equilibrium by rotational symmetry. For $S=0$ all date-law regrets tend to zero as $p\downarrow0$. The same uniformity argument applies.

An independent reviewer reconstructed the stage-game and continuation-set proof, including the sharpened aggregate welfare estimate for $H>(n-1)c$. These are paper arguments. They settle the specified family of candidate counterexamples. The corresponding continuation-set construction remains open for arbitrary quitting tables.
