# Uniform equilibrium for heterogeneous scheduled pairs with negative collision receipts

Let $k\ge3$ roles form a directed cycle, indexed modulo $k$. Each contains two players $(i,1),(i,2)$; $\bar a$ denotes the other member's index. Everyone independently chooses quit or wait at the single live state. All-wait repeats the live state and pays an arbitrary bounded flow. A nonempty set of quitters determines a permanent prize vector. Actions are public. Normalize every player's own solo receipt to zero.

Assume these conditions on player $(i,a)$'s receipts.

1. Its sibling's solo pays it $-d_{ia}<0$. Exercise by its entire pair alone pays it $c_{ia}\ge0$.
2. When another role $j$ is the only role exercising, its receipt from waiting is $\omega_{ia}>0$ times a scalar common to both members of role $i$. On a singleton quit by $(j,b)$ this scalar is $g_{ib}>0$ for $j=i+1$ and zero otherwise. On simultaneous exercise by both members of $j$, denote the scalar by $h_{ij}$. It is unrestricted for $j=i+1$ and nonpositive for every $j\ne i,i+1$.
3. For $\rho>1$, consider any off-role player $(i,a)$ and any scheduled role $j\ne i$. Index the three nonempty subsets of $j$'s two members by $S$. Let $R_S$ be the receipt to $(i,a)$ if it waits and precisely $S$ exercises; let $J_S$ be its receipt if it joins $S$ and no other player exercises. There is a number $\alpha_{ia,j}\in[0,1]$ such that $J_S\le\alpha_{ia,j}R_S$ for all three $S$. This scalar may vary with both the recipient and the scheduled role. Taking it to be zero includes all nonpositive joining receipts. The cases $\rho\le1$ impose no condition on these joining receipts.

No restriction is required on the remaining action tuples. In particular the two members of each pair can value its exercise outcomes differently. Define the nonnegative $2k$-by-$2k$ matrix $T$ by
$$
 T_{(i,b),(i+1,l)}=\frac{\omega_{i,\bar b}}{d_{i,\bar b}}g_{il},
 \qquad T_{(i,b),(j,l)}=0\quad(j\ne i+1).
$$
It is irreducible because every consecutive pair of roles is fully connected in the directed cycle. Let $\rho$ be its spectral radius.

**Theorem.** A uniform Nash equilibrium payoff exists for every choice of the indicated parameters. If $\rho>1$ it is attained by a periodic calendar in which both members of each scheduled role independently mix with strictly positive exercise and waiting probabilities. For the cases $\rho\le1$ only assumptions 1 and 2 are needed. If $\rho=1$, independent stationary hazards approaching zero attain the uniform target zero. If $\rho<1$, a positive-hazard terminal stationary comparison suffices, with a finite deadline if only one player exercises. The physical profiles work across all sufficiently long horizons at each accuracy and against every unilateral behavioral deviation.

## A nonzero cycle above the threshold

Schedule roles in descending cyclic order, one role per date. Write $x_{ia}\ge0$ for an exercise **odds** and $p_{ia}=x_{ia}/(1+x_{ia})$ for its probability. Role $j$ survives its phase with probability $\sigma_j=(1-p_{j1})(1-p_{j2})$. For $j\ne i$, let $B_{ij}$ be the expected scalar receipt from the exits at phase $j$, without dividing by the exit probability:
$$
 B_{ij}={\bf1}_{j=i+1}
 \big[g_{i1}p_{j1}(1-p_{j2})+g_{i2}p_{j2}(1-p_{j1})\big]
  + h_{ij}p_{j1}p_{j2}.
$$
In the list $j_1=i-1,\ldots,j_{k-1}=i+1$ of phases following $i$, put
$$
 U_i(x)=\sum_{m=1}^{k-1}B_{i,j_m}
           \prod_{b<m}\sigma_{j_b},
 \qquad S_i(x)=\prod_{j\ne i}\sigma_j .
$$
If role $i$'s next phase-start value is $v_{ia}$, the value following survival through its present phase is $W_{ia}=\omega_{ia}U_i+S_i v_{ia}$. Its current quit payoff is $v_{ia}=c_{ia}p_{i,\bar a}$. Its current wait payoff is $-d_{ia}p_{i,\bar a}+(1-p_{i,\bar a})W_{ia}$. With $X=x_{i,\bar a}$ these are equal exactly when
$$
 (d_{ia}+c_{ia})X-S_i c_{ia}\frac{X}{1+X}=\omega_{ia}U_i.
 \tag{1}
$$

Define a continuous cube map $F$ as follows. For each $(i,a)$ set $F_{i,\bar a}(x)$ equal to the nonnegative solution $X$ of (1) with $U_i$ replaced by $[U_i]_+=\max(0,U_i)$. The left side starts at zero, tends to infinity and has derivative at least $d_{ia}>0$ for $0\le S_i\le1$. Each $U_i$ is uniformly bounded over all odds since it is a sum of probability-weighted receipts on disjoint exits. Hence $F$ has its range in a common finite cube $[0,C]^{2k}$, for some $C>0$. Continuity follows from strict monotonicity, continuity of the coefficients and this uniform bound.

For nonnegative $x$ near zero the linear part of $U_i$ is $\sum_lg_{il}x_{i+1,l}$. Every collision term and every replacement of a preceding survival by one has error $O(\|x\|^2)$. Since the linear part is nonnegative, taking the positive part preserves the same linear approximation and quadratic remainder. Also $S_i=1+O(\|x\|)$ and $F_{i,\bar a}=O(\|x\|)$. The left side of (1) is consequently $d_{ia}X+O(\|x\|^2)$ at the updated odds. This proves
$$
 F(x)=Tx+O(\|x\|^2)
$$
on the nonnegative cone, without differentiability of the positive part on a full neighborhood.

Choose a positive left Perron vector $L$ of $T$. On this cone $L\cdot x$ bounds a positive constant times $\|x\|$. If $\rho>1$, then $L\cdot F(x)\ge(1+\kappa)L\cdot x$ for sufficiently small nonnegative $x$ and some fixed $\kappa>0$. Choose $b$ in the positive interior of the cube. Each map $(1-\eta)F+\eta b$ has a Brouwer fixed point. For small $\eta>0$, such a point cannot approach zero: the weighted fixed-point equation would imply $L\cdot x\ge (1-\eta)(1+\kappa)L\cdot x+\eta L\cdot b>L\cdot x$. Compactness as $\eta\downarrow0$ gives a nonzero fixed point of $F$.

At that point each of the two odds in role $i$ is positive exactly when $U_i>0$. Positive $U_i$ requires some exercise probability in donor role $i+1$: in its absence every contribution is nonpositive. Iterating around the cycle proves strict positivity everywhere. The positive-part modification therefore vanishes from all indifference equations.

Equation (1) gives $W_{ia}=(d_{ia}+c_{ia})x_{i,\bar a}>0$. Through every subsequent off-role phase before the donor, the current value equals a nonpositive exit contribution plus a strictly positive survival coefficient times the following value. Induction gives strictly positive values at every off-role phase including the donor phase. The own phase-start value is nonnegative. At an off-role phase let $D$ be its expected receipt on the scheduled exits before normalizing by the exit probability, and $s$ the phase survival probability. Its current price $D+sW_{\rm next}$ and its next price are both nonnegative, so its current price is at least $\max(0,D)$. Its expected payoff from joining is at most $\alpha_{ia,j}D\le\max(0,D)$ by assumption 3 and its zero own solo receipt. These are all local terminal comparisons. The consistent phase values are actual terminal expectations because survival decays geometrically. At every date at least one scheduled player other than any one deviator has hazard at least $\min_{i,a}p_{ia}>0$. Consequently the local comparisons iterate against arbitrary history-dependent deviations. Replacing terminal returns by $N$-stage averages has error $O(1/N)$ uniformly over these deviations because their expected live time is uniformly bounded. The actual live rewards need not be negative.

## An exact finite test for off-role exercise

Fix one recipient and one scheduled role and abbreviate their three waiting and joining receipts as vectors $R=(R_1,R_2,R_{12})$ and $J=(J_1,J_2,J_{12})$. If the two scheduled members exercise independently with odds $x,y$, put $z=(x,y,xy)$ and $d=(1+x)(1+y)$. The wait receipt on exits is $D=z\cdot R/d$. The joining receipt is $z\cdot J/d$ since an exercise with neither scheduled actor pays its own solo zero. Thus the universal comparison against the lower bound $\max(0,D)$ holds at all independent hazards exactly when
$$
 z\cdot J\le\max(0,z\cdot R)\qquad\text{for every }z\in\mathbb R_+^3.
$$
Indeed every strictly positive probability triple $(u,v,w)$ is the normalized vector $(x,y,xy)$ for $x=w/v$, $y=w/u$. Positive homogeneity and continuity give the boundary cases, including pure exercise by a scheduled player through a limit of odds.

This comparison is equivalent to $J\in [0,R]-\mathbb R^3_+$, or equivalently to the single scalar bound in assumption 3. For necessity, the indicated set is closed and convex as the sum of a compact segment and a closed cone. If $J$ lies outside it, strict separation gives a vector $z$ with $z\cdot J$ larger than its support function. Boundedness of the support function forces $z\ge0$, and for such a vector the support function equals $\max(0,z\cdot R)$. Sufficiency follows by taking expectations in the three componentwise inequalities. For example a donor can have $R=(2,1,-2)$ and $J=(0.7,0.3,-1.1)$, as witnessed by $\alpha=1/2$. The quitter's own joint receipt with its sibling when *it* is on-schedule is a different payoff, $c_{ia}$; it already enters (1). Here the player under comparison belongs to a different role from both scheduled actors. The scalar bound is necessary for this universal comparison using only $\max(0,D)$. A particular calendar can support a larger joining receipt when its actual continuation price exceeds that lower bound.

## Equality of the spectral radius to one

Let $A$ denote the singleton matrix, with receiving players indexing rows. For $q\ge0$,
$$
 (Aq)_{ia}=-d_{ia}q_{i,\bar a}
           +\omega_{ia}\sum_lg_{il}q_{i+1,l}.
 \tag{2}
$$
Thus $Aq\ge0$ is exactly $q\le Tq$ entry by entry after relabeling the two rows of each role. For $\rho=1$ take a positive right Perron vector $q$ normalized to sum one. It satisfies $Aq=0$. Give each player stationary exercise odds $\tau q_\ell$, independently. Conditional on some exercise, the singleton shares converge to $q$ and the collision probability is $O(\tau)$. Honest terminal payoffs converge to zero. An immediate exercise gives $O(\tau)$ since the actor's own solo pays zero. Always waiting also gives $O(\tau)$: after deleting the actor's own hazard, the limiting singleton shares renormalize by $1-q_\ell>0$, and the removed column's receipt to the actor was zero. Equivalently the waiting numerator has no term of order $\tau$ by (2), while rival hazard has positive order $\tau$. Against stationary rival actions, the best terminal payoff is the maximum of immediate exercise and always waiting, as follows by conditioning on the first own exercise date or the scalar Bellman comparison. Every deviator has finite expected absorption time bounded in terms of $\tau$. Choose $\tau$ for the desired terminal accuracy and then a single sufficiently large horizon threshold for the live-flow error. This implements zero uniformly.

## Positive limiting absorption below the threshold

If $\rho<1$, no nonzero $q\ge0$ satisfies $q\le Tq$. Indeed multiplication by the positive left Perron vector would give $L\cdot q\le\rho L\cdot q$. Use an auxiliary game with the original terminal receipts and all live flows replaced by $-1$. For each $\lambda>0$ decreasing to zero take a stationary discounted Nash product. To justify existence directly, hold the current stationary product fixed as input and compute each actor's value. Its immediate exercise score and one-date waiting score with that continuation value determine a nonempty convex set of best mixed actions; the value is continuous since its denominator is $\lambda(1-e)+e>0$, where $e$ is total one-date hazard. Kakutani gives a fixed point. The individual discounted Bellman equation then proves optimality against unrestricted deviations in this auxiliary game.

The fixed point cannot have $e=0$, since any owner could exercise for zero instead of receiving $-1$. Suppose there is a subsequence with $e\to0$. Instant exercise gives at least $-Ce$ for a uniform bound $C$, including all rival collisions. Write $f_i$ for the actual mean terminal receipt conditional on exit. The auxiliary lifetime payoff is $(e f_i-\lambda(1-e))/(e+\lambda(1-e))$ with the permanent reward counted from its exercise date. Dominance of instant exercise gives
$$
 e f_i\ \ge\ -Ce^2+\lambda(1-e)(1-Ce).
$$
Hence every limiting exit receipt is nonnegative. Independent hazards imply that the conditional collision fraction is $O(e)$. A subsequential limiting simplex of singleton shares $\theta$ consequently has $A\theta\ge0$, contradicting $\rho<1$. The stationary auxiliary products have a subsequential limit with positive total hazard.

Their honest values converge to the true stationary terminal price $V$ of that product: honest finite expected absorption times stay bounded. Passing the one-date discounted Bellman comparisons to the limit yields terminal inequalities for both physical actions, with equality on each supported action. All true multiple-exercise prizes occur in these comparisons. With at least two positive limiting hazards, every unilateral deviator faces positive rival hazard every date, so these comparisons iterate, and arbitrary bounded live payoffs cost $O(1/N)$ relative to the terminal return.

If only owner $\ell$ exercises with positive limiting hazard $p$, its honest terminal receipt is zero. Play the limiting product through a fixed deadline $B$, then, if play remains live, prescribe its sibling to exercise independently with probability $\xi$ each date, and the other players to wait. Prior to the deadline, an exercise by $\ell$ pays zero. In the tail, the sibling's solo pays $\ell$ a strictly negative amount, an own solo pays zero, and the probability of simultaneous exercise at $\ell$'s first attempt is at most $\xi$ under every behavioral deviation by $\ell$. This follows by multiplying each probability of a surviving first own attempt by the independently drawn sibling hazard and summing. The expected tail duration is at most $1/\xi$ even if $\ell$ always waits. Thus $\ell$'s upper error is $O(\xi+(B+1/\xi)/N)$. Honesty and every other player deviating reach the deadline with probability at most $(1-p)^B$; replacing the former stationary continuation on this event changes any payoff by at most the payoff range times this probability. Such a deviator against the former stationary product has expected absorption time at most $1/p$, so the terminal Bellman comparison already gives an $O(1/N)$ physical error there. Choose $\xi$ small, $B$ large and then the common threshold $N_0$. This proves the required comparison for all $N\ge N_0$ and gives honest convergence to the same target within the desired tolerance. Initial absorbing states have their true permanent payoffs.

The earlier [three-group calendar](three-harm-cycles-calendar.md) imposes cyclic symmetry and permits larger groups. The [odd-cycle example](odd-role-cycle-equilibrium.md) takes $d=\omega=g=1$, zero active joint rewards, and one negative off-role joint reward. Here the factorization of passive receipts within each role permits different sibling losses and active joint payoffs and gives the full spectral trichotomy for arbitrary cycle length. The proof neither assumes nor concludes that its periodic calendar is the only equilibrium. This theorem is a paper result for the stated subclass of the uniform Nash question.
