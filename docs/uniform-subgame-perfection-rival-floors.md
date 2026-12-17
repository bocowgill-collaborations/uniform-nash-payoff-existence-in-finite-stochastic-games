# Continuation floors from rivals' incentives in binary quitting games

**Theorem (paper proof).** In the ordinary binary quitting game, a positive lower bound on a player's auxiliary quotes can be certified using only products at which designated rivals best respond. The player's stationary minmax over unrestricted rivals can be strictly negative. There is also a [block version](#a-degree-test-on-blocks) in which a floor is tested at the end of several stages and intermediate quotes can be negative. Both tests give the [unrestricted target](uniform-subgame-perfection.md#exact-target), with periodic calendars and a common cutoff at all histories. The auxiliary lower bounds may tend to zero with the tolerance.

Use one live state, independent binary actions conditional on the public record, and permanent absorption on a nonempty quitting set $S$ with mean prize $R(S)$. Subtract each player's own solo prize from all of that player's rewards. Thus $R_i(\{i\})=0$. Write $c$ for the normalized live flow. Take at least two players and put
$$
 D=\{d:c_d>0,\ R_d(\{j\})>0\text{ for all }j\ne d\}.
$$
Choose a subset $G\subseteq D$ to receive positive floors. Put $J=D\setminus G$ and $C$ equal to all players outside $G$. We allow the [path projection test](uniform-subgame-perfection-path-projection.md#an-interrupter-whose-solo-exit-pays-some-rival-at-most-zero) for the remaining interrupters in $J$. For each $d\in J$ whose solo exit pays **every** rival strictly positively, require
$$
 R_j(\{j,d\})\le
 \begin{cases}
 R_j(\{d\})&j\in G,\\
 0&j\in C\setminus\{d\}.
 \end{cases}                                                       \tag{1}
$$
There is no such joining test for a column in $G$. In particular one may take $G=D$, in which case (1) is empty.

For a product $p$ write $q_i$ for the probability of any rival exit, $Q_i$ for the immediate Quit payoff, and $Z_i$ for the **unconditional** expected prize from waiting on rival exit, assigning zero on no rival exit. At timeout $w$ the Wait value is $W_i=Z_i+(1-q_i)w_i$. Write
$$
 \mu_i=\inf_{p_{-i}:q_i>0}\max\{Q_i,Z_i/q_i\}.
$$
Fix a strict bound $B>1$ on absolute rewards and pick $-B<m_i<0$ with $m_i\le\mu_i$ for $i\in C$. In particular a strictly negative lower bound on all of $i$'s receipts when it waits against any nonempty set works.

## One-stage test

Take every timeout $w$ with $m_i\le w_i\le B$ on $C$ and $0\le w_g\le B$ on $G$, and every Nash product at that timeout. Best response for a player $i$ means
$$
 p_i(Q_i-W_i)\ge0,\qquad (1-p_i)(Q_i-W_i)\le0 .
$$
It suffices that at every such timeout and product
$$
                   \max\{Q_g,W_g\}\ge0\qquad(g\in G).             \tag{2}
$$
These are finite real-algebraic conditions on the table and proposed floors. One convenient stronger test allows arbitrary hazards in $G$, requires best response only in $C$, and asks for $\max(Q_g,Z_g)\ge0$. It implies (2) since $W_g\ge Z_g$. Every member of $D$ with $\mu_g\ge0$ satisfies this stronger inequality even with unrestricted rivals. The test for negative $\mu_g$ uses the other players' incentives.

### A collision bound for several guards

For an explicit family let $G=D$ and call $C$ the core. Take $L,\Delta>0$. Suppose each core player gets at least $-L$ when waiting against any exit. When there are no core rival quits, joining an exit by any nonempty set of guards gains at most $L$ over waiting. When the set $A$ of core rival quits is nonempty, suppose player $i$'s gain from joining over waiting is at most $\sum_{j\in A}d_{ij}$, uniformly over the guard actions, where
$$
 d_{ij}+d_{ji}\le-\Delta\qquad(i,j\in C,\ i\ne j).
$$
Take $m_i=-L$, increasing $B$ if needed. At any product in the test let $K$ count the core quitters. For a core player the contribution to its gain when there is no core rival quit is at most $L\Pr(K_{-i}=0)$, using $w_i\ge-L$ on unanimous Wait. The remaining terms are at most $\sum_{j\ne i,\ j\in C}d_{ij}p_j$. Multiply by $p_i$ and sum. Independence and the core comparisons imply
$$
 0\le\sum_{i\in C}p_i(Q_i-W_i)
 \le L\Pr(K=1)-\Delta\sum_{i<j,\ i,j\in C}p_i p_j .
$$
The pair sum is $\mathbb E\binom K2\ge\Pr(K\ge2)$. Thus (2) holds if each waiting guard earns at least one against one core quitter, at least $-\Delta/L$ against two or more, and at least zero against exits by guards alone. Keep the required strictly positive incoming singleton prizes. Each guard's own receipts from joining any nonempty rival set are arbitrary.

For example use the four-core cyclic table of the [guard-loss game](uniform-subgame-perfection-guard-loss.md#the-game), with joining adjustments $10$ for the predecessor and $-30$ for every other core rival. Use one guard who earns one on a core singleton and $-M$ on a collision when waiting. The result applies to $0\le M\le20$ by $L=1,\Delta=20$. The core receipts $b_i$ on a sole guard exit and $N_i$ from joining that exit may satisfy $b_i>0$ and $N_i\le b_i+1$. For instance take $M=20$, $b_i=10^{-5}$, $N_i=2b_i$, and give the guard $100$ on joining one core quitter and $-100$ on joining two or more. Facing two certain core quits gives the guard $\mu_g\le-20$. Each core player's certain successor caps it at $-1$ by Wait and $-31$ by Quit. The positive $N_i$ violate the [zero-minmax column test](uniform-subgame-perfection-zero-minmax.md), while (2) holds by the collision calculation.

## A degree test on blocks

Use the same partition, (1), and the bounds $m_i\le\mu_i$ on $C$. Put
$$
 \mathcal K_0=\prod_{i\in C}[m_i,B]\times\prod_{g\in G}[0,B],
$$
with coordinates in player order. Fix an integer $l\ge1$. Starting at $w\in\mathcal K_0$, take $l$ successive backward Nash steps. A step chooses a Nash product with the incoming quote paid on unanimous Wait and uses the resulting honest expected vector as the next quote. Intermediate quotes belong to the ambient box $[-B,B]^n$. Write $Y$ for the final quote, $H_t$ for the probability of any exit at step $t$ and $h=\max_{t\le l}H_t$.

The following condition suffices in place of (2).

* For every such block, its final quote satisfies $Y_g\ge0$ for all $g\in G$.

For $l=1$ this is precisely (2). More generally, one may impose this condition on a relatively open and closed subset $\mathcal S$ of the joint graph of exact blocks over $\mathcal K_0$. Require $\mathcal S$ to contain all zero blocks, meaning all $l$ products are identically Wait. At some input in $\mathcal K_0$ require the degree of the selected zeros to be nonzero, using the simultaneous product map below. Taking every block gives degree one. Another sufficient degree check is that at a strictly positive input the only selected block is the zero block. The selection version allows outputs below a floor on discarded parts of the graph.

### The product map

If every $c_i\ge0$, perpetual Wait suffices. Otherwise at least one player lies outside $D$. Use $I$ for all players outside $J$, so $I$ includes the protected players $G$ and at least one player with negative live flow. At a step write $f=\max_{j\in J}p_j$, taking zero for empty $J$, and $g_i=Q_i-W_i$. Use the [square-root penalty](uniform-subgame-perfection-path-projection.md#isolation-with-arbitrary-joining-gains) with $0<\eta<1$, $0<\rho<\eta/(8Bn)$ and interval projection $\Pi$:
$$
 T_i(p)=\max\{\rho f,\Pi(p_i+g_i)\}\quad(i\in I),\qquad
 T_j(p)=\Pi(p_j+g_j-\eta\sqrt f)\quad(j\in J).
$$
Use the honest output at each step except on $G$, where the output is $\max(Q_g,W_g)$. For the exact map take $\eta=\rho=0$, still using the maximum on $G$. At exact zeros the maximum agrees with the honest evaluation. Given an entire array of products compute inputs successively by these output formulas, and use $T$ simultaneously in every position with its computed input. Denote this continuous cube map by $T_w^{[l]}$. The degree map on $(-1,2)^{nl}$ is
$$
                   z\longmapsto z-T_w^{[l]}(\Pi z),
$$
where now $\Pi$ acts coordinatewise. The total degree is one by homotopy of the subtracted map to zero. Its exact zeros are precisely the blocks in the exact graph.

The exact selected and complementary graphs are disjoint compact sets. Enclose them in disjoint relatively open neighborhoods with disjoint closures in the ambient input-product box, and select perturbed roots in the first neighborhood. Allow inputs in the larger box obtained by decreasing all $m_i$ by $\delta>0$, keeping the guard lower bounds zero. For all sufficiently small $\delta,\eta,\rho$ every root over this larger box belongs to the union of the neighborhoods. Otherwise compactness gives an exact root over $\mathcal K_0$ outside both. The degree in the first neighborhood at the stated input persists by homotopy to zero parameters. It stays constant throughout the larger box by local isolation and excision, as in the [component degree argument](uniform-subgame-perfection-path-projection.md#degree-descent). More explicitly, at each fixed input use disjoint open subsets of the ambient degree box isolating the two groups of roots with closures away from the opposite group and the outer boundary. These subsets continue to isolate the same groups for nearby inputs by compactness. The same argument applies along the parameter homotopy.

### Charging a floor correction to rival exits

Choose $\zeta>0$ smaller than the gap between $B$ and the largest absolute reward. For each $g\in G$ put
$$
 r_g=1-\prod_{t=1}^l(1-q_{g,t}).
$$
Add $\zeta r_g$ to the **final block output** on this row, after computing all products and all step outputs. Denote the corrected final quote by $\widehat Y$. This changes no scores or intermediate quotes. The uncorrected output on $G$ is an optimal stopping payoff through the block at its starting timeout, by the successive maximum formulas in backward order. Every policy of $g$ exits with probability at least $r_g$, since only unanimous Wait preserves play. Hence the uncorrected output is at most $B-\zeta r_g$, and the corrected quote is in the ambient box.

There is $q_0>0$ such that for $0<q_{g,t}<q_0$ the conditional waiting prize of each guard on a nonempty rival exit is at least half its smallest incoming singleton. Indeed the conditional probability of two or more rivals quitting is at most $\binom{n-1}{2}q_{g,t}$ by independence. Choose $\kappa_g>0$ strictly below this half-minimum and $\zeta q_0/2$. Set
$$
 \mathcal K=\prod_{i\in C}[m_i-\delta,B]\times\prod_{g\in G}[\kappa_g,B].
$$
For selected blocks from $\mathcal K$ every final $\widehat Y_g$ is at least $\kappa_g$ for sufficiently small $\delta,\eta,\rho$. If $r_g<q_0$, every step has $q_{g,t}<q_0$. Waiting preserves the floor at every step, including at $q_{g,t}=0$. If $r_g\ge q_0$, the uncorrected final output is at least $-\zeta q_0/2$ for small parameters. Otherwise take a converging subsequence of violating selected roots as the parameters tend to zero. Its limit is a selected exact block over $\mathcal K_0$, contradicting the weak test. The correction now gives the floor. If $G$ is empty all these tests are vacuous.

Fix such a sufficiently small $\delta$ with $m_i-\delta>-B$. On the $C$ rows every perturbed step preserves the new lower bounds for sufficiently small $\eta$, even at intermediate dates. Indeed, whenever $w_i\ge m_i-\delta$, the best pure payoff exceeds $m_i-\delta$ uniformly. If $q_i=0$ this follows from $Q_i=0$. Otherwise one of $Q_i,Z_i/q_i$ is at least $\mu_i>m_i-\delta$, so one of $Q_i,W_i$ strictly exceeds $m_i-\delta$. Compactness gives a common positive margin. At a perturbed zero the honest loss from the best action is at most $2B\rho f$ on $I$ and at most $\eta$ on $J$. This proves preservation by induction.

For each pure action of each player, evaluating survival at the incoming quote, the payoff is at most the current output plus $\eta$ times that action's exit probability. The honest expectation differs from the uncorrected output by at most $\eta H_t$. To verify this, a player in $I$ with positive gain quits surely, while one with negative gain has $p_i=\rho f$. Its possible Wait advantage over honesty is then at most $2B\rho f$, and Wait faces a rival exit with probability at least $f$ whenever $f>0$. On $G$ the maximum itself bounds both actions and has honest error at most $2B\rho f$. A player in $J$ with positive hazard has $g_j\ge\eta\sqrt f$, so Wait cannot improve. If its hazard is below one, $g_j\le\eta\sqrt f$, so Quit can gain at most $\eta$ and exits surely. The final correction improves the unilateral upper comparisons and costs an additional $\zeta r_g$ for honesty only at the first chronological date of a block.

### Applying the component descent

Use selected blocks as arrows from $w$ to $\widehat Y$ of weight $h$. In $\mathcal K$ let $A$ be the nonnegative part, $F=\{w\in A:\min_{i\in I}w_i=0\}$ and $A_*=A\setminus F$. The zero block is a root exactly on $A$, and is always selected there. It has index one and is uniformly isolated from nonzero roots wherever $\min_{i\in I}w_i\ge\alpha>0$ in $A$. Indeed in the homotopy $p=\theta T_w^{[l]}(p)$ with $0\le\theta\le1$, examine the first nonzero step. Its input is still $w$. At small hazards each $i\in I$ has strictly negative gain and hence $p_i\le\rho f$. A positive $f$ would require $\eta\sqrt f\le 2B(n-1)f$ for a maximizing interrupter, impossible at small $f$. If $f=0$ all hazards vanish. For the exact degree check at a strictly positive input, all players have strictly negative gains near zero, giving the same isolation there at zero parameters.

Add the single-date core rays, projection arrows and short solo arrows from the [path projection proof](uniform-subgame-perfection-path-projection.md). A core ray starts at $w\in F$ with $w_i=0$ for $i\in I$ and has output $(1-t)w+tR(\{i\})$ and weight $t$ for all sufficiently small $t>0$. Its actor is outside $G$. On both kinds of short rays from $A$ take $t\le\min\{\eta/(2B),\min_{j\in C}(-m_j)/B\}$ to preserve the negative lower bounds. The positive floors are preserved by the incoming singleton bounds. The ordinary projection for $d\in J$ with all solo receipts positive has output zero in coordinate $d$ and $(1-s)w_j+sR_j(\{d\})$ in every other coordinate. When $w_d\le0$ choose $s$ between one and the lower threshold
$$
 \max\left\{\Pi(-w_d/\eta),\
       \max_{j\ne d}\frac{(-w_j)_+}{R_j(\{d\})+(-w_j)_+}\right\}.
$$
The output lies in $A$, preserves every positive floor, and bounds the rivals' Quit payoffs by (1). Its weight is zero. For the other columns of $J$ the short solo rays at $w_d=0$ go to the first meeting with $F$ by successive small moves. Any nonpositive solo recipient lies outside $D$ and hence in $I$. These arrows meet the same payoff comparisons as in the cited proof. The collar near $F$ applies because every lower face at a positive floor has nonnegative core-ray direction, and every coordinate lowered to zero there has a strictly negative lower bound.

For clarity, the degree descent now counts just the selected block roots. If a smooth potential decreased by the arrow weights, select further by output in a given component of a strict sublevel. The selected outputs stay in the sublevel and the selected degree is locally constant there. Above the maximum the degree is nonzero. At a minimum of the potential in any component with nonzero degree a selected root must exist and have weight zero. The core rays rule out $F$, so this root is the isolated zero block of index one. Thus the [marked component descent](uniform-subgame-perfection-path-projection.md#degree-descent) applies verbatim. It uses only the projected path to $F$, the collar, and a uniform positive weight for the other selected roots on compact subsets of $A_*$. All three were verified above. This excludes a decreasing potential.

By [smoothing and closing](uniform-subgame-perfection-path-projection.md#returning-to-physical-play) there are periods of translated arrows of total weight at least one with arbitrarily small translations and total join errors. Expand each block in chronological order, translating every intermediate quote by the same vector as its two endpoints. This introduces no internal joins. A translation of norm $r$ costs at most $r$ times the exit probability in each comparison. Summed honest hazard is at least one. For each $j\in J$ a step attaining the block weight has rival hazard at least $\rho h/(1+\rho)$, using a forced core probability when needed. Core rays give the whole weight as rival hazard and all projections have zero weight.

At fixed $\zeta,\kappa,\delta$ take $\eta\downarrow0$, a rival-hazard threshold $\tau\downarrow0$ below $\rho/(1+\rho)$ and translations and total joins $o(\tau)$. For a player with summed rival hazard at least $\tau$ the unilateral comparisons telescope as in the cited proof, giving an upper bound of the starting quote plus $o(1)$. Honesty has error $o(1)$ apart from the corrections. Each correction $\zeta r_g$ is charged at the first chronological date of a block, and $r_g$ is at most its honest exit probability. Thus the total extra honest error from any phase is at most $\zeta$, by disjoint first exits. A start partway through a block has no correction charge for its remaining part.

If one actor has smaller summed rival hazard, deleting all its rivals changes honest payoffs by $o(1)$ uniformly over phases by coupling until its first quit. Its honest payoff therefore tends to zero. Such an actor cannot belong to $J$ by the rival bound. If it were $g\in G$, its **own** corrections in a period would sum to at most $\zeta\tau$ since $r_g\le\sum_{t=1}^l q_{g,t}$ within each block. Under honesty a period survives with probability at most $e^{-1}$, so from an arrow boundary its total correction error is at most $\zeta\tau/(1-e^{-1})$. Its honest payoff there is at least $\kappa_g-o(1)$, a contradiction. Outside $D$, either $c_i\le0$ or some rival singleton pays the actor at most zero. The [solo repair](uniform-subgame-perfection-quitting-chains.md#signed-binary-quitting-with-a-rival-who-can-supply-the-low-price-alone) therefore gives a calendar with regret at most $\zeta+o(1)$ for the other players and $o(1)$ for the actor.

Finally send $\zeta$ to zero, selecting the inner parameters sufficiently small at each step. The same geometric survival and convergent-subsequence argument as in the solo repair fixes the target and gives common physical cutoffs. This proves the block theorem and hence its one-stage case. $\square$

## A uniform obstruction at every block length

The final nonnegativity test can have an error tending to zero along a sequence of block lengths and selections. More precisely, keep the partition, (1) and $\mathcal K_0$ fixed. Let $e(l,\mathcal S)$ be the largest $(-Y_g)_+$ over selected exact blocks of length $l$ and $g\in G$, with value zero for empty $G$. Use selections satisfying the clopen, zero-block and degree requirements above. Then
$$
             \inf_{l,\mathcal S}e(l,\mathcal S)=0
$$
suffices for the same target. Indeed the singleton threshold $q_0$ depends only on the table. For each fixed $\zeta$ first choose a length and selection with $e(l,\mathcal S)<\zeta q_0/4$. Compactness for this one finite graph still gives the lower bound $-\zeta q_0/2$ on the uncorrected perturbed output when $r_g\ge q_0$. Every subsequent choice is made at this fixed length before taking $\zeta$ to zero.

In particular, if the target fails, take $G=D$ and select all blocks. There must be a constant $\beta>0$ such that **for every length** there is an exact backward Nash chain from $\mathcal K_0$ whose final quote is at most $-\beta$ for some guard. The guard can depend on the chain. At that guard the cumulative probability of a rival exit is at least $q_0$, since otherwise waiting at each step preserves nonnegativity from the starting guard quote.
