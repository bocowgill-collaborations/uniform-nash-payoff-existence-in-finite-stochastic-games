# Deleting protected players when efficient transitions define a residual game

Assume a finite public game from a root $s$ with $m_i(s)=C_i(s)$ for a group $P$. Let $R$ be the remaining players, $G=\sum_{i\in P}g_i$, $W$ its cooperative gain, and $h$ a finite cooperative bias chosen so that the following two numbers are nonnegative at every state $x$ and pure joint action $a$:
$$
 D(x,a)=W(x)-P_a W,\qquad B(x,a)=W(x)+h(x)-G(x,a)-P_a h .
$$
Nash comparison implies $W(s)=\sum C_i(s)$ at this root. Let $\pi$ map physical states to a finite public state space. Suppose there is a finite public game on the residual players, with the same residual action sets (or sets determined by $\pi(x)$), transition $\hat P$ and payoffs $\hat g_j$, satisfying the following tests on pure tuples.

* If $D(x,a)=0$, the projection of $P_a$ equals $\hat P(\cdot\mid\pi(x),a_R)$.
* If also $B(x,a)=0$, then $g_j(x,a)=\hat g_j(\pi(x),a_R)$ for every $j\in R$.

**Reduction.** Any ordinary uniform Nash payoff of the projected game from $\pi(s)$ lifts to an ordinary uniform Nash payoff from $s$, appending the coordinates $C_i(s)$ for $P$. In particular, two residual players with arbitrary preferences suffice under these structural hypotheses, using Vieille's two-player theorem. The reduction does not require finite-memory protectors, a jointly correlated action in the physical game, a countable approximation of residual strategies, or preservation of every physical transition by the projection.

**Proof.** For a given accuracy lift a horizon-uniform residual profile by reading the projected public states and the actual residual actions. Choose one product of protecting policies against this baseline with tolerance $e$, as in the [unknown-deviator protection theorem](mixed-baseline-root-protection.md). Against honesty and each unilateral residual replacement it gives $\mathbb E\liminf_N\overline G_N\ge W(s)-e$ as well as the large-horizon uniform expected estimate, after rescaling $e$ by the finite number of protectors. Every unilateral protected deviation has its ordinary average bounded by its finite-horizon cooperative ceiling, tending to $C_i(s)$.

For each residual deviation the bounded supermartingale $W(X_t)$ converges to $W_\infty$. The bias inequality and the bounded transition martingale strong law give $\limsup_N\bar G_N\le W_\infty$ almost surely. Telescoping shows
$$
 \mathbb E\sum_{t\ge1}D(X_t,A_t)=W(s)-\mathbb E W_\infty\le e.
$$
Thus the expected total number of stages with positive $D$ is at most $e/d$, where $d$ is the smallest positive entry of $D$. This bound holds over the entire infinite play, uniformly in the deviator. A separate bias telescoping gives
$$
 \mathbb E\frac1N\sum_{t=1}^N B(X_t,A_t)\le W(s)-\mathbb E\bar G_N+2\|h\|_\infty/N .
$$
The expected fraction of positive $B$ entries at every large horizon is therefore $O(e+1/N)$, dividing by their smallest positive entry. A nonexistent positive entry in either array contributes zero to the associated bound. By the reward test, the physical residual average differs from its reference reward computed on the same projected histories by $O(e+1/N)$.

Against a residual deviator $j$, take its conditional law of the next action at each actual projected history; on zero-probability histories complete it arbitrarily. The other residual players use only the projection and independent fresh coins, so their action laws still factor with this conditional law. In the physical projected process given the projected history and current residual tuple, the distance in total variation of the successor distribution from $\hat P$ is at most the conditional probability of $D>0$. Replacing these successor kernels one at a time up to any finite date gives a total variation distance at most the sum of these probabilities averaged under the actual laws. Formally, if $\mu_t,\nu_t$ are the two prefix laws, insert the measure evolving $\mu_t$ with the reference kernel between their next laws and use contraction of total variation. The sum is at most $e/d$ for every date. This shows that the reference-game profile using that one marginalized deviation reproduces all expected projected stage rewards within $O(e)$. The deviator may observe protected actions, extra physical state information and the entire history, and may select its policy differently for each horizon. Under honesty the same comparison uses the prescribed residual profile.

The reduced uniform payoff inequalities now lift with $O(e)$ extra error, uniformly in horizon and deviation. The protecting players earn their indicated ceilings up to $O(e)$ on the honest play and cannot improve appreciably. Choose $e$ for the requested tolerance and the maximum of the finitely many thresholds. This is a paper reduction depending on the mixed-baseline protection theorem.

**Why zero frequency is insufficient for transitions.** In a two-state example the protector earns one in both states, except on the one stage when a residual player can exercise an option to leave the live state permanently. On exercise the protector earns zero that date. The residual earns zero live and one in the absorbing state. The cooperative gain of the protector is constantly one, and one may take $h=0$, so $D=0$ always and $B$ is one exactly on exercise. Every profile already protects its long-run payoff perfectly. A purported projected model on these two states may let exercise stay live and otherwise match all transitions and payoffs. It agrees with the physical model on every zero-$B$ tuple. Always waiting is an exact equilibrium from live in the projected model. In the physical game immediate exercise improves the residual payoff from zero to one in the limit. One exceptional date can determine every future reward, which explains the different hypotheses for transitions and stage payoffs.
