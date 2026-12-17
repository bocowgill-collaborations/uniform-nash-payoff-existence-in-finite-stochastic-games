# A bounded period test for ordinary binary quitting games

**Theorem (paper proof).** Fix an ordinary binary quitting game with $n\ge2$ players, one live state and permanent absorption on any nonempty set of quits. Write $R(S)$ for the mean permanent prize when $S$ quits and $c$ for the live reward under unanimous Wait. Normalize by subtracting $R_i(\{i\})$ from every reward of player $i$, so that the solo prize of its owner is zero. Use a bound $B\ge1$ on all absolute normalized rewards, including permanent rewards, and the same bound for the physical menu box. Fix $0<\varepsilon\le1$. Set
$$
\begin{aligned}
 a&=\frac{\varepsilon}{1000B},&
 K&=\min\{k\in\mathbb N:2^k\ge1/a\},&
 M&=2K+5,& \lambda&=a^2/M,\\
 N&=\lceil 2B/a^2\rceil^n,&
 W&=\lceil (K+2)/a^2\rceil,&
 L&=\lceil K/a\rceil,&
 P&=N\big(L+\lceil 2M/\lambda\rceil+1\big).
\end{aligned}
$$

Either hypothesis below gives a periodic calendar of period at most $P$ with **terminal regret at most $\varepsilon$ at every phase**.

1. The [physical iterate](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator) $X^{NW+1}$ is nonempty at every state.
2. Some independent behavioral calendar has terminal regret at most $a^2$ at every live history, including after zero-probability survival.

Terminal evaluation pays the permanent prize on exit and $c$ on perpetual play. Regret is against arbitrary unilateral continuations. The starting payoff can change in the purely periodic construction. [Allowing a preperiod of at most $P$](#preserving-a-starting-payoff) retains it to within $\varepsilon$. The resulting calendars also give the same regret bound up to an arbitrarily small addition for sufficiently long expected averages, with a common cutoff over histories.

Consequently existence at all accuracies in this class is equivalent to passing the [finite polynomial period test](uniform-subgame-perfection-quitting-chains.md#a-periodic-test-for-the-remaining-binary-games) for some period at most $P$ at each $\varepsilon=1/m$, $m\ge1$. For rational data each individual test is decidable by real quantifier elimination. A negative answer at one accuracy rules out even an arbitrary all-history terminal calendar of error $a^2$ and forces an empty physical menu by the displayed iterate. The equivalence leaves open whether the tests always pass.

## Obtaining a finite chain

If every $c_i\ge-\varepsilon/2$, perpetual Wait already works. Otherwise fix $i_0$ with $c_{i_0}<-\varepsilon/2$. Write $p_i(t)$ for the prescribed independent quit probabilities on the unique live history at date $t$. Put
$$
 h(t)=1-\prod_i(1-p_i(t)),\qquad q_i(t)=1-\prod_{j\ne i}(1-p_j(t)).
$$
In any interval the sum of these date probabilities bounds above the corresponding probability of at least one planned exit. Planned attempts refer to independent draws at all the dates, even the ones skipped because play has already ended. The probability of surviving the interval under compliance is at most $\exp(-\sum h)$ and under any $i$-deviation at most $\exp(-\sum q_i)$.

First consider an infinite calendar with terminal regret at its root at most $2a^2$. Let $r$ be the probability of any planned exit and $r_d$ the probability of any planned exit by a rival of $d$. Player $i_0$ receives at most $c_{i_0}+2Br$ honestly and at least $-Br$ by quitting now. Thus
$$
 3Br\ge\varepsilon/2-2a^2,\qquad r\ge\varepsilon/(8B).
$$
For each $d$ with $c_d>\varepsilon/2$, always waiting pays at least $c_d-2Br_d$. Honesty pays at most $c_d(1-r)+Br_d$, since a solo exit by $d$ pays zero. Hence
$$
 3Br_d\ge c_dr-2a^2,\qquad r_d\ge\varepsilon^2/(64B^2).
$$
Both lower bounds exceed $a^2$. We can therefore cut at a finite positive date by which
$$
 \sum h\ge a^2,\qquad \sum q_d\ge a^2\quad(c_d>\varepsilon/2).       \tag{1}
$$

We need $NW$ successive finite blocks satisfying (1), with a quote $w_t\in[-B,B]^n$ before each date and one at the end. On **every** subinterval $[t,u)$ use the actual permanent prizes on exit and $w_u$ on survival. Write $E_{t,u}$ for the honest expected vector and $D_{i,t,u}$ for player $i$'s best expected payoff on that interval. Require
$$
 \|E_{t,u}-w_t\|_\infty\le a^2,\qquad D_{i,t,u}\le w_{t,i}+a^2.    \tag{2}
$$
Under hypothesis 2 cut repeatedly using (1) from the next live history, and use the actual honest terminal continuation values as quotes. Conditioning gives honest equality. Following any interval deviation by compliance proves (2).

Under hypothesis 1 fix $0<d<a^2/(10NW)$. Start with a live price in $X^{NW+1}$. At a price in $X^{m+1}$ with $m\ge1$ use the [infinite-tree test](uniform-subgame-perfection-terminal-closure.md#one-infinite-tree-for-each-accuracy) at error $d$ with menus $X^m$. The physical root comparisons give terminal regret at most $2d$ by bounded convergence for each fixed deviation. Thus (1) supplies a finite cut. At its surviving history take a price in $X^m$ within $d$ of the arriving label and repeat at the next lower iterate. This makes $NW$ blocks, the last one using $X^1$ menus. All absorbing menus from $X^1$ onward are the actual permanent prizes, since those states have constant physical rewards.

Use the trees' labels as quotes, taking the next tree's root at each join and the arriving label at the very end. On a subinterval inside one block the honest martingale and finite-deviation tests have errors at most $d$ before changing any labels. Replacing the terminal labels at already absorbed histories by actual prizes costs at most $d$. Replacing the surviving label at a join by the next root costs at most $2d$. Thus a piece in one block costs at most $4d$. Conditioning on survival sums these bounds over at most $NW$ pieces for any subinterval, proving (2).

## Cutting at rival exits

Group the blocks into $N$ groups of $W$ consecutive blocks. Each group has $\sum h\ge K+2$. If some group has $\sum q_k<a$, then $c_k\le\varepsilon/2$ by (1), and $\sum p_k\ge K$ since $h\le p_k+q_k$. This case supplies a stationary solution, as we verify next.

Write $b^k=R(\{k\})$ and $J_j^k=R_j(\{j,k\})$ for $j\ne k$. On any interval with $\sum p_k\ge K$ and $\sum q_k<a$, the starting quote $w$ satisfies
$$
 \|w-b^k\|_\infty\le a^2+2B(a+e^{-K})\le5Ba.                     \tag{3}
$$
Indeed except with probability $a+e^{-K}$ the interval has a planned $k$ exit and no planned rival exit. Apply the honest part of (2). At the first date of this interval put $\beta=\max\{a,p_k(t)\}$. The immediate Quit test in (2) for any $j\ne k$ gives
$$
 \beta J_j^k\le b^k_j+9Ba.                                       \tag{4}
$$
Suppressing all rival attempts other than $k$'s changes this Quit payoff by at most $2Ba$, and raising $p_k(t)$ to $\beta$ costs at most $Ba$. Equation (3) and the $a^2$ error give (4).

In the exceptional group repeat only $k$'s hazard $\beta$ forever. Every other player obtains $b^k_j$ honestly. A planned quit date gives it a mixture of that receipt and $\beta J_j^k$. Player $k$ obtains zero honestly and can gain at most $\max(0,c_k)\le\varepsilon/2$. This proves the claim in that case.

Otherwise every group has $\sum q_i\ge a$ for every $i$. Starting at the beginning of the chain, cut a piece as soon as all those inequalities hold since the preceding cut. At least $N$ pieces can be cut, since the $j$-th cut is no later than the end of group $j$, by induction. Partition the quote box into $N$ cells of sup diameter at most $a^2$ by equal divisions on each axis. Among the first $N+1$ boundary quotes two belong to the same cell. Keep the pieces between these boundaries. Their end and start quotes differ by at most $a^2$ and there are at most $N$ pieces.

## Compressing one piece

In a piece, before its last date there is a player $k$ with $\sum q_k<a$ on that prefix, by the first-cut rule. If the prefix is empty choose any $k$. If $\sum p_k\le2K+2$ there, the whole piece has $\sum h\le M$. Otherwise retain the shortest suffix of that prefix with $\sum p_k\ge K$, together with the final date. The retained part has $\sum h\le K+1+a+1\le M$. The earlier part, denoted by $A$, has $\sum p_k\ge K$, and its ending quote also satisfies (3) by applying (3) to the retained suffix before the last date. Its starting quote satisfies (3) on $A$ itself.

Each piece is thus made of at most two units, a possible initial $A$ and a final unit of bounded summed hazard. Every unit keeps its original starting and ending quotes. The estimates below compare an interval from **any** new date of a unit through its end to its reference quote, with the original ending quote paid on survival. For unilateral comparisons it suffices to consider deterministic planned quit dates, including never. Before exit there is just one public live record at each date, so arbitrary randomized continuations are mixtures of such plans.

### A unit with summed hazard at most $M$

Greedily combine consecutive dates of total $h$ at most $\lambda$, leaving a date with $h>\lambda$ alone. Any two consecutive groups have summed hazard greater than $\lambda$, so there are at most $\lceil 2M/\lambda\rceil+1$ groups. In each group $G$ use one date with independent probabilities
$$
 \widehat p_i=1-\prod_{t\in G}(1-p_i(t)).
$$
Use the original quote at the start of $G$. This preserves each player's probability of no attempt, and therefore all honest and all rival survival probabilities over complete groups.

Couple a new attempt with the event of at least one original attempt by that player in $G$. A singleton date is unchanged. For a combined group put $z_G=\sum_{t\in G}h(t)\le\lambda$. Since $-\log(1-x)\le2x$ for $0\le x\le1/2$,
$$
 \sum_{t\in G,i}p_i(t)\le\sum_{t\in G}-\log(1-h(t))\le2z_G .
$$
The probability that two distinct players attempt is at most $2z_G^2$ by independence and the union bound. Outside this event the exit prize and survival agree. Under a deviation the same estimate holds with that player omitted on groups it waits through. If it quits in a combined group, use its first original date for the corresponding deviation. The chance of any rival attempt in that group is at most $z_G$. Only one such group is needed. Summing the discrepancy probabilities gives at most $2\lambda M+\lambda\le3a^2$. By (2) the honest error in either direction and the unilateral upper error from any group boundary are therefore at most $7Ba^2$.

### A long initial unit $A$

Use $L$ dates with $k$'s probability $\beta$ from (4) at each. On the first date only, also give each $j\ne k$ its probability $1-\prod_{t\in A}(1-p_j(t))$ of at least one original attempt. The draws are independent. For the first date keep the original starting quote. Use $b^k$ at all other internal starts. The original ending quote is within $5Ba$ of $b^k$. The probability of any rival of $k$ attempting in the unit is less than $a$, and $k$'s survival probability is at most $e^{-K}\le a$.

From any date of this unit suppressing all scheduled attempts other than $k$'s changes honest payoffs by at most $2Ba$. The resulting honest payoff is a mixture of $b^k$ and the ending quote. For a deviation by $j\ne k$, suppress only the other scheduled rivals of $k$. This costs at most $2Ba$ as well. The resulting payoff is a mixture of the ending coordinate, $b^k_j$ and $\beta J_j^k$. For a deviation by $k$, suppress its scheduled rivals, leaving a mixture of zero and the ending coordinate. Together with (3)–(4), the honest absolute error and $k$'s upper error are at most $(2+5+5)Ba$, and each rival's upper error is at most $(2+5+9)Ba$. We use $20Ba$ for all these bounds from any date.

There is a sharper upper estimate when $k$ waits through the whole unit from its first date. Couple each rival's new attempt with at least one original attempt on $A$. The sum of these rival probabilities is at most $2a$ by the logarithmic bound applied to $\sum_{t\in A}q_k(t)<a$. The probability of two distinct rival attempts is at most $2a^2$. Otherwise the outcome for the waiting $k$ agrees, including the timeout in case of survival. Thus (2) bounds the upper error by $a^2+4Ba^2\le5Ba^2$.

For a complete unit let $r$ denote its exit probability under the play being assessed. Both kinds of units now have honest two-sided error and unilateral upper error bounded by
$$
 10Ba^2+40Ba\,r .                                                  \tag{5}
$$
Indeed in $A$ honesty and every deviation by a rival of $k$ have $r\ge1-a$, and a plan of $k$ quitting in the unit has $r=1$. The remaining plan is covered by the sharper waiting estimate. Averaging over plans preserves (5) by linearity in the exit probability. This use of $r$ avoids accumulating an order-$a$ error each time a dominant player can keep play live.

## Repetition and the bound

After compression each complete piece still has survival at most $e^{-a}$ honestly and under every unilateral continuation. For the bounded unit the probabilities of survival against each set of rivals were preserved. In $A$ they were preserved for the rivals faced by $k$. For every other player and for honesty the new $k$ schedule alone gives survival at most $e^{-K}$. These facts give the assertion also when $A$ is present.

Repeat the compressed pieces. Their total number of dates is at most $P$. From any phase, the possible initial incomplete unit costs at most $20Ba$. For all subsequent complete units sum (5) weighted by their live entry probabilities. The terms involving $r$ cost at most $40Ba$ in total, since first exits are disjoint. Including the initial partial piece, the sum of unit entry probabilities is bounded by
$$
 2+\frac{2}{1-e^{-a}}\le\frac6a.
$$
There is one quote discrepancy of at most $a^2$ per wrap, and the sum of its survival weights is at most $1+1/(1-e^{-a})\le3/a$. At every other join the two quotes coincide. Telescoping the estimates removes the final bounded quote by geometric survival. Hence from any phase the honest terminal value is within $20Ba+40Ba+60Ba+3a\le123Ba$ of its reference quote, and each deviator's value is at most that quote plus the same error. The regret is at most $246Ba<\varepsilon$.

The expected live duration in these calendars is bounded uniformly over phases and unilateral continuations at the fixed accuracy, by the piece length bound and geometric survival. Thus replacing terminal receipts by expected averages costs $O(1/T)$ over $T$ dates, including the possible exit-date discrepancy. In the stationary solo case this estimate applies to honesty and to every rival's deviation. The owner's average is at most $\max(0,c_k)+2B/T$ since it can choose its quit date. Under perpetual Wait each deviation likewise has average at most $\max(0,c_i)+2B/T$ against the honest $c_i$. This proves the stated common-cutoff comparisons.

Finally, if the unrestricted target holds, taking horizons to infinity for each fixed deviation gives hypothesis 2 at every required accuracy. Conversely, from the bounded-period tests at errors tending to zero, choose a subsequence on which the initial honest terminal vectors converge and fix the limit before selecting a tolerance. For any fixed periodic calendar, survival under any player's rivals either decays geometrically in periods or those rivals always wait. In the latter case the player's optimal terminal comparison is $\max(0,c_i)$ and its physical comparison has just the exit-date error above. Honest survival also either decays geometrically or is certain forever. This gives the unrestricted target from the tests, with a common cutoff over phases. Restoring the subtracted constants preserves every regret. $\square$

## Preserving a starting payoff

**Extension.** Under hypothesis 1 fix any live price $x\in X^{NW+1}$. Under hypothesis 2 let $x$ be the given calendar's honest terminal payoff. There is a calendar with a preperiod of at most $P$ dates and a period of at most $P$ dates, all-history terminal regret at most $\varepsilon$, and starting payoff within $\varepsilon$ of $x$.

Run the block construction from $x$ even if every $c_i\ge-\varepsilon/2$. At each new start, inspect the infinite calendar used for that block. If $r\ge a$, every $d$ with $c_d>\varepsilon/2$ satisfies
$$
 3Br_d\ge c_dr-2a^2\ge \varepsilon a/2-2a^2>3Ba^2.
$$
Thus (1) is available. If $r<a$, stop before this block. Its honest terminal payoff is within $2Ba$ of $c$, so the current quote is within $3Ba$ of $c$, using the physical root comparison under hypothesis 1. Necessarily every $c_i\ge-\varepsilon/2$ by the earlier bound from an impatient player. At this endpoint use perpetual Wait. For a stop at a join use the new tree's root quote there, as in (2). At the initial date the quote is within $d$ of $x$ under hypothesis 1 and equals $x$ under hypothesis 2.

Inspect all the completed groups of $W$ blocks. If an exceptional group occurs, stop at the **start** of the first such group instead, with the stationary solo calendar constructed from that group. The quote there differs by at most $5Ba$ from the stationary payoff by (3). In both stopping cases the tail has honest error at most $5Ba$ relative to the ending quote and unilateral upper error at most $5Ba+\varepsilon/2$, since $9Ba\le\varepsilon/2$.

Make the first-cut pieces in the available prefix. If there are at least $N$ complete pieces, retain the transient pieces before the repeated segment as well as that segment, discarding the rest. The proof for repetition applies from every transient start too, since every full piece has the same survival bound. The total length through the first period is at most $P$. If there are fewer than $N$ complete pieces, one of the stopping cases must have occurred, by the group count. There can be one final incomplete piece. On a nonempty such piece the minimum rival sum is still below $a$ before the last date, so the same two-unit compression applies. No survival estimate for this last piece is needed. At most $N$ pieces precede the stationary tail.

In this last construction the sum of unit entry probabilities is at most $6/a+2\le8/a$, allowing two extra units for the final piece. There is no wrap error before the stationary tail. With the initial incomplete-unit bound and (5), the honest error relative to any prefix quote is at most
$$
 20Ba+40Ba+80Ba+5Ba=145Ba.
$$
The unilateral upper error is at most that amount plus $\varepsilon/2$. Thus regret is at most $290Ba+\varepsilon/2<\varepsilon$ and the initial payoff error, including the possible $d$ discrepancy, is below $\varepsilon$. The transient prefix adds a bounded number of dates to the expected-average comparisons by conditioning at its end. $\square$

## A search for a counterexample

For fixed $n$ the period bound grows at most as
$$
 O_n\!\left(B^{3n+2}\varepsilon^{-2n-2}
                 (1+\log(B/\varepsilon))^2\right).
$$
Indeed $N=O_n(B^n a^{-2n})$, and the other factor in $P$ is $O(a^{-2}(1+\log(1/a))^2)$. This counts dates. The real-algebraic feasibility problem can still be large.

There is a search which halts exactly if some ordinary binary quitting game fails the unrestricted target. Enumerate rational normalized mean tables and positive integers $m$ together, and test all periods through $P$ at $\varepsilon=1/m$ for each pair. Stop if every such test for a pair fails.

To justify completeness, the infimum over all calendars of the supremum of terminal regret over all phases and players is a nonnegative number. It vanishes exactly when the unrestricted target holds by the theorem. Changing $c$ and every mean prize by at most $\delta$ in sup norm changes this number by at most $2\delta$. Indeed every fixed calendar and unilateral plan gives the same distribution of exit dates and quitting sets in both games, so each terminal expectation changes by at most $\delta$. A permanent lottery may be represented by its mean for these comparisons. Thus any failing real table yields a failing rational table by approximation, keeping the solo zeros. For that table take $1/m$ below its positive regret infimum. Conversely failure of a bounded-period test at one accuracy rules out the unrestricted target by the theorem.
