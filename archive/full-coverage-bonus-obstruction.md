# Positive own prizes at a fully covered exit

The [arbitrary-order collision example](favorite-all-pairs-necessary.md) suggests changing the payoffs on coalitions meeting every pair. The goal is a physical game in which the resulting required exits cannot sustain equilibrium. Two restrictions below rule out classes of such redesigns. They are existence results for those classes. The final calculation localizes the obstruction to the second proof.

### A mutually enabling set of players is necessary

Center own solo prizes at zero and suppose all live payoffs are strictly negative. Independently rescaling each player's payoffs and subtracting its live payoff puts perpetual continuation at zero and its solo prize at one; comparisons with individual solo levels are preserved. Solan and Vieille's Proposition 2.2 and Propositions 2.3–2.4 give cyclic approximate equilibria whenever, for every continuation in their compact set $W$, the game with that continuation in case everyone waits has a Nash product that is all-wait or admits a positive-rate quitter earning at most its own solo. Their Theorem 1.2 assumes this own-prize cap at every coalition containing the player. Their §2.6 transfers approximate terminal equilibrium to uniform horizons. [Solan and Vieille, *Quitting Games*, pp. 267, 269–270](https://www.math.tau.ac.il/~eilons/quitting19.pdf)

A sufficient combinatorial test is that **in every nonempty set of players $S$, some $i\in S$ has $r_i(J)\le0$ for all coalitions $i\in J\subseteq S$**. Indeed take $S$ to be the set of positive-rate quitters in any stage Nash product. The stated player earns at most its own solo from the pure quit action. It uses that action with positive probability and hence receives no more than its own solo in equilibrium. If $S=\varnothing$ the all-wait branch applies. Finite stage Nash existence then verifies the condition for every continuation. In particular, allowing just one player any positive participating receipts cannot defeat this theorem: if that actor quits alone its payoff is exactly its solo, and if it does not quit alone there is a different active player to test.

Conversely a candidate outside this class requires a nonempty $T$ such that every member receives a positive own prize at some subcoalition of $T$ in which it participates. If positive own prizes occur only at full-coverage coalitions, $T$ must therefore include representatives of all pairs. This is a necessary condition on the design. The selection of such a set does not imply a physical failure.

There is a separate first-date obstruction. Choose one representative per pair and make those $k\ge2$ players quit for certain, provided each of these representatives weakly prefers joining to staying out for every possible set of other quitters containing the other representatives. With these actions fixed, let the remaining players use any Nash product of their finite normal-form game. Every unilateral deviation still ends play on the first date, so the one-stage comparisons prove ordinary uniform equilibrium. In the redesign with the original missing-pair receipts unchanged, a simple sufficient condition is that each pair have a representative whose own receipts on covered coalitions containing it are nonnegative and whose spectator receipts on covered coalitions omitting it are nonpositive. Waiting earns $-1$ if its own pair becomes absent, and at most zero otherwise. The presence of a sure quitter from another pair prevents a favorable partner singleton. In particular, if all participating receipts are nonnegative, prevention of this argument requires some pair whose two members each can receive a positive spectator prize at a covered outcome from which they are absent.

### When the representatives cannot carry all equilibrium exits

Fix a transversal $T$, one member per pair. Assume each $i\in T$ receives $r_i(T)>-1$, and some spectator strictly benefits from joining the pure $T$ quit. Keep the missing-pair outcomes unchanged; all other covered receipts are arbitrary. There exist $\eta,d>0$ such that every terminal $\eta$-Nash profile assigns probability at least $d$ to the event that a player outside $T$ is in the first quitting coalition.

Suppose instead both regret and this latter probability vanish. Use the same honest survival cutoff, sampling dates with weight $h_t/\sum h_t$, as in the [all-pairs proof](favorite-all-pairs-necessary.md). The conditional probability that an outsider quits, given an exit at a sampled date, has integral tending to zero. Thus all positive limiting modes use only $T$, and the diffuse modes have their rates supported in $T$. If retained hazards approach one, the limiting honest move has a sure quitter $j\in T$ and no outsiders. Every other delegate receives $-1$ by waiting, since its pair is then absent, and at least $\min(0,r_i(T))>-1$ by quitting. The conditional regret bounds make every one of them quit for certain. The resulting $T$ profile violates the stipulated spectator comparison. Thus the uniform hazard cutoff away from one and the empirical generator identities apply.

Test just $\phi(v)=\sum_{i\in T}v_i$. At a positive limiting Nash move, every delegate waits with positive probability since $h<1$. Write $h_{-i}$ for its rival hazard. Waiting earns $-1$ on each rival exit. Therefore
$$
 v_i=(1-h_{-i})w_i-h_{-i},\qquad
 w_i-v_i=\frac{h_{-i}(1+v_i)}{1-h_{-i}}.
$$
The immediate quit guarantees $v_i\ge\min(0,r_i(T))$. Put $b=\min_{i\in T}[1+\min(0,r_i(T))]>0$. Every nonempty honest coalition leaves a rival quit for at least $k-1$ of the $k$ delegates, hence $\sum_{i\in T}h_{-i}\ge(k-1)h$. The generator is at least $b(k-1)$ at every positive limiting move. On a diffuse mode, $v_i\ge0$ and the only permitted singleton actors belong to $T$; all the other $k-1$ delegates receive $-1$. Thus the generator there is at least $k-1$. Its integral cannot vanish. This proves the necessity claim for all bonus sizes.

The surviving gap is precise. A profile can assign substantial honest mass to exits by spectators, and the linear drift need not survive at those moves. A spectator can pay its own partner a positive singleton receipt, which invalidates the wait-pays-minus-one identity for that delegate.

### One possible positive-prize recipient per pair

Take $k=2$ or $3$ pairs. Choose a set $T$ containing one representative per pair. Start with the explicit game above and allow arbitrary receipts at fully covered coalitions subject to the condition that only members of $T$ can receive an above-solo participating prize. Receipts at coalitions missing a pair remain as in the example. Spectators' receipts at covered coalitions are unrestricted. If all active players in a product have strictly positive quit values then all of them belong to $T$, and conditional on each quitting it must be possible to cover every pair. Thus all of $T$ must be active and the only possible covered coalition in that product is $T$. In particular, if some $g_i=r_i(T)\le0$ then the cited sufficient criterion already holds. Assume $g_i>0$ for all $i\in T$. If $T$ itself is a Nash profile at the first quit, it absorbs even after any unilateral deviation and already gives a uniform Nash payoff. Suppose it is not.

We show that every continuation game $G(w)$ has either an all-wait equilibrium or a stage Nash equilibrium at which some player has quitting as a best reply with payoff at most its solo, even allowing a tie at an unused action. This weak version suffices for the cited result: in the proof of Proposition 2.2 (p. 270), increase that player's probability of quitting by $\epsilon$ of its remaining continuation probability. The player's expected payoff remains its previous best reply value and hence does not exceed its solo. Its action was best before the perturbation, and all previous supported actions were best. The new profile is a perfect $O(\epsilon)$ stage equilibrium, has hazard at least $\epsilon$ and has output in $W$. These are exactly the premises used in Propositions 2.3 and 2.4. In the all-wait case with $w\in W$ the original argument selects a player whose waiting payoff is equal to its solo. Thus this step also covers limiting unused quitting actions without postulating genericity.

If all Nash products of some $G(w)$ failed the claimed alternatives, every active player would earn a strictly positive value from quitting. For any such player, its conditional quit reaches $T$ with positive probability, so the player is in $T$ and every other member of $T$ is active. All other players stay out strictly, since an unused quit which ties any outsider's best reply earns at most its solo. If any actor is sure, every other member of $T$ faces at least one sure rival. Staying out then earns $-1$ since its own pair is absent, and joining earns either zero or $g_i$. Thus all of $T$ quit surely, contrary to the assumption that this pure coalition is not an equilibrium. All equilibria would therefore have the same mixed support $T$, strictly interior on its coordinates.

Write $p_i$ for the quit probability of delegate $i$. At such a putative equilibrium its advantage of quitting is
$$
 D_i(p)=1+g_i\prod_{j\in T\setminus\{i\}}p_j
              -(1+w_i)\prod_{j\in T\setminus\{i\}}(1-p_j).
$$
This uses the missing-pair payoff $-1$ on every nonempty rival exit in the support, and zero for joining unless everyone in $T$ quits. The equalities $D_i=0$ force $w_i>0$. At the root each off-diagonal partial derivative of $D$ is strictly positive, with zero diagonal. For $k=2$ its determinant is strictly negative; for $k=3$ it is strictly positive as the sum of the two cyclic permutation terms. Hence $\det(-D')<0$ in both cases.

For completeness apply ordinary Brouwer degree to the clipped product update. Use one quit-probability variable per player, project it to the cube by $\Pi$, and take the residual
$$
           F(x)=x-\Pi\big(\Pi x+D(\Pi x)\big)
$$
on the whole ambient Euclidean space, now with every player's actual quitting advantage. It is the identity minus a bounded continuous function, so the degree on a large ball is $+1$. Zeros are exactly the game's Nash products. Near each putative zero the active rows have no output clipping and the inactive outputs remain clipped to zero by strict waiting. Since the inactive equations are $x_i=0$, the other components' dependence on the inactive projected coordinates may be homotoped to evaluation at zero, with no change of zeros. Every such point is isolated with degree $\operatorname{sign}\det(-D')=-1$ by the regular active equations. Compactness of the space of equilibria makes the isolated set finite. Summing local degrees cannot give $+1$. The contradiction proves the sufficient condition above and ordinary uniform Nash existence in this entire two- and three-pair redesign.

### A size bound on the premium core for arbitrarily many pairs

With the same restrictions on who may receive an above-solo prize, the result persists for every $k\ge2$ when $\sqrt{g_i g_j}\le1$ for all distinct delegates $i,j$. The normalization compares these bonuses to a unit payoff loss when a player's pair is absent. The preceding proof only requires that every bad interior root have negative index.

At such a root set $P=\prod_i p_i$, $u_i=g_iP/p_i$, and $\lambda_i=u_i/p_i$. Multiplying column $j$ of the active Jacobian by $1-p_j$ gives entries $1+u_i/p_j$ off the diagonal and zero on the diagonal. This uses the indifference equation $(1+w_i)\prod_{j\ne i}(1-p_j)=1+u_i$. Hence the scaled negative Jacobian is a positive diagonal matrix with entries $1+\lambda_i$ minus two rank-one matrices. The determinant lemma gives its determinant sign as $\operatorname{sign}\det(I_2-S)$, where
$$
 S=\begin{pmatrix}
 \sum_i 1/(1+\lambda_i)&\sum_i u_i/(1+\lambda_i)\\
 \sum_i [p_i(1+\lambda_i)]^{-1}&\sum_i\lambda_i/(1+\lambda_i)
 \end{pmatrix}.
$$
Write $1/p_i=1+d_i$ and represent $S$ as the sum of $(1,1+d_i)^\top(1,u_i)/(1+u_i(1+d_i))$. Conjugate by the matrix taking $(x,y)$ to $(x,y-x)$. This gives a positive two-by-two matrix with the same trace $k$ and summands $(1,d_i)^\top(1+u_i,u_i)/(1+u_i(1+d_i))$. Its second diagonal entry is
$$
 D=\sum_i\frac{d_i}{1+d_i+1/[g_i P(1+d_i)]}.
$$
The denominator in summand $i$ is at least $1+d_i+(1+\sum_{j\ne i}d_j)/g_i$, since $1/[P(1+d_i)]=\prod_{j\ne i}(1+d_j)$. Under $\sqrt{g_i g_j}\le1$, that denominator strictly exceeds $\sum_j\sqrt{g_j}d_j/\sqrt{g_i}$. Summing gives $D<1$. For a strictly positive two-by-two matrix the smaller real eigenvalue lies below each diagonal entry, by the positive off-diagonal product. The smaller eigenvalue is therefore below one, and the trace $k\ge2$ puts the larger above one. Hence $\det(I_2-S)<0$. The degree proof gives ordinary uniform Nash existence for this entire class.

The coefficient 1 is sharp as a dimension-independent certificate for that local determinant sign. With common $g>1$, take two equally small positive hazards tending to zero and let all other hazards tend to one. Set $t=g\prod_i p_i$. The normalized Gram directions $(1,\sqrt t/p_i)$ in the determinant calculation below then tend to rays $(1,\sqrt g)$ for the two small hazards and $(1,0)$ for the other $k-2$. The determinant sign is positive for nearby interior hazards whenever $1-k+2(k-2)g/(1+g)>0$. This holds for any $g>1$ upon taking $k>(3g-1)/(g-1)$. The construction below can realize such a root at an actual equilibrium continuation. This sharpness concerns local indices, and does not give a counterexample to equilibrium existence.

### The local index changes sign at four pairs

Let $k=4$, $a=99/100,\ b=1/100$, with delegate probabilities $p=(a,a,b,b)$, and $g_i=g=1/(ab)$. Pick $w_i$ by the four indifference equations. Set $t=g\prod_i p_i=ab$. The active Jacobian $D'$, after multiplying column $j$ by $1-p_j>0$, has off-diagonal entries $1+t/(p_i p_j)$ and diagonal zero. This follows from $(1+w_i)\prod_{j\ne i}(1-p_j)=1+t/p_i$. If $u_i=(1,\sqrt t/p_i)$, the resulting matrix is their Gram matrix minus its own diagonal. The matrix determinant lemma gives
$$
 \operatorname{sign}\det(-D')
 =\operatorname{sign}\det\!\left(I_2-\sum_i u_i u_i^\top/\|u_i\|^2\right)
 =\operatorname{sign}\left[1-4+4\left(\frac{a-b}{a+b}\right)^2\right]=+1 .
$$
The last identity uses two copies of each ray and their mutual squared area $((a-b)/(a+b))^2$.

The root can even have a physically attainable uniform equilibrium payoff as its continuation. Give one spectator $s$ the continuation $w_s=-1/2$; all-wait then fails in $G(w)$. At $T$ give $s$ a sufficiently large positive spectator receipt to make waiting strictly preferable at the displayed hazards, which reach $T$ with positive probability. Choose a different spectator who earns $-1$ at $T$ and zero from joining it, so the pure $T$ is unstable. Give this second and the remaining spectators large positive continuation coordinates to prefer waiting strictly at the interior product; its honest survival probability is positive.

Let $A$ be obtained from $T$ by replacing $s$'s designated partner with $s$, and set the entire vector $r(A)=w$. Except for the assigned values at $T,A$, set unspecified covered prizes to zero. No new positive participating prize is given to a nondelegate, since $s$'s own prize in $A$ is negative. Every participant in $A$ receives more than $-1$, the payoff from omitting its quit and exposing its pair. All spectators of $A$ receive strictly positive prizes, and joining would earn zero. Thus $A$ is itself a strict pure first-date equilibrium realizing $w$. At the displayed delegate product $A$ is unreachable honestly. Only a unilateral quit by $s$ could reach it, and its new prize there is $-1/2$, which makes that immediate quit less attractive than its default zero. No other spectator comparison changes. Consequently the $+1$ local index persists even when the continuation is an actual equilibrium payoff, not merely a vector in a bounding box. The example has an ordinary uniform equilibrium. A positive-index bad root alone therefore provides no counterexample.

**Status.** The one-positive-prize redesign fails by the published equilibrium construction. Rewarding each member of a single minimal full-coverage coalition still fails for two or three pairs by the degree argument. With four pairs the explicit positive-index root defeats the determinant step. An actual counterexample would have to rule out all attainable absorbing and infinite-horizon equilibrium behavior. No numerical experiment or formal build was used.
