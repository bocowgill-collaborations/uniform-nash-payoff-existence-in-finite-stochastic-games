# The branch with a strictly interior timeout minimum

This note attacks Branch B of the [proof tree](proof-tree.md). In the putative reduced counterexample the largest selected timeout minimum is $0<q_*<1$. Every live state has selected finite parent prefixes that approach an equilibrium summary with positive probability of absorption. To contradict minimality at one selected state, we need a fixed positive decrease in its honest timeout probability with regret tending to zero. The live rewards may be arbitrary in the underlying game. They are omitted only in the finite prefix tests, as in the [full-game reduction](full-game-obstruction.md).

## Exact compatibility for a fixed sequence of parent prefixes

Let $E$ be the disjoint union of true absorbing states and live timeout states. At an endpoint $e\in E$ the original payoff to player $i$ is $c_i(e)$, given by the true reward or the upper minmax vector, respectively. Fix a sequence of finite parents from $s$, with honest law $x_n\in\Delta(E)$, regret tending to zero, and timeout probability tending to $q_s$. For each player $i$, let $K_{i,n}\subseteq\Delta(E)$ be the set of endpoint laws attainable by unilateral behavioral deviations against that parent's opponents. This set is nonempty and compact by continuity on the finite strategy space.

In fact $K_{i,n}$ is the convex hull of the finitely many pure-policy endpoint laws. A behavioral strategy induces a mixture over pure policies by independently sampling each of its action prescriptions before play. Conversely, for a mixture over pure policies, condition the draw on its having prescribed the player's own past actions along the given public history. Use the resulting conditional distribution of the next action as the behavioral prescription. Opponent and chance probabilities along that history do not depend on the drawn policy once those actions are fixed. This preserves the history probabilities by induction, and histories of zero conditional mass can use arbitrary prescriptions. This equivalence concerns one deviator at a time. It adds no shared randomness.

After a subsequence, $x_n\to x$ and $K_{i,n}\to K_i$ in Hausdorff distance for all players. This uses compactness of the nonempty compact subsets of the finite endpoint simplex. The sets $K_i$ are compact convex and contain $x$. The zero-regret limit gives $\langle z-x,c_i\rangle\le0$ for all $z\in K_i$.

For a live endpoint $y$, let $\mathcal M_y$ be the compact set of pairs $(v_y,r_y)$ attained as limits of honest child payoffs and child timeout probabilities with child regret tending to zero. The pair $(m(y),1)$ is available via immediate timeout. Choose one pair per endpoint, paste its approximating child whenever that endpoint is reached, and reset the child strategy from the observed state. Set $d_i(y)=v_{y,i}-m_i(y)$ at live timeouts and $d_i(e)=0$ at true absorptions.

**Replacement criterion.** The limiting timeout reduction and the limiting player-$i$ regret are respectively
$$
 \sum_{y\text{ live}} x_y(1-r_y),
 \qquad
 \max_{z\in K_i}\langle z-x,c_i+d_i\rangle.
$$
Consequently, for these fixed limiting parent laws, a statewise replacement by asymptotically zero-regret children works exactly when there is a choice from the menus $\mathcal M_y$ for which the first expression is positive and $x$ maximizes every player's updated linear payoff on $K_i$.

**Proof.** At each live timeout, the conditional honest value is the child's honest payoff. Against a deviation, the conditional best-response ceiling is the child's best-response payoff, including at histories of zero honest probability. Resetting the other players at that state gives the same child problem at all those histories. Maximizing prefix and child replies separately at each leaf therefore gives the exact finite-prefix formula in [the replacement lemma](timeout-replacement.md). Replacing both child payoff arrays by $v_y$ changes the gain by at most twice their largest coordinate error, since both endpoint laws have mass at most one. The resulting maximum is a linear support function of $K_{i,n}$, which converges to the displayed maximum by Hausdorff convergence and $x_n\to x$. The timeout identity follows by conditioning on the honest parent endpoint. For the converse concerning this replacement class, any sequence of zero-regret children has a joint convergent subsequence of its finitely many bounded payoff and timeout summaries. Those limits belong to the menus and the two expressions apply. ∎

A minimum-attaining parent therefore has no menu selection with positive reduction satisfying all these inequalities. This is a joint condition on the attainable endpoint laws and child values. It is stronger than recording the sign of each player's change in the total timeout probability. For example, if a deviator can move timeout mass between two states, common surplus at both cancels that effect, but different statewise surpluses can make it profitable.

## Stopping after publicly observed unsupported actions

Before forming the endpoint laws, a finite prefix can be modified to terminate at the actual successor of the first action outside its mover's prescribed support. Pay the minmax vector at a live successor and label this cutoff separately from an ordinary deadline. True absorptions keep their true rewards. Honest play is unchanged. For a unilateral deviation, only the deviator can be the first unsupported mover. Its ceiling at each successor in the original subtree was at least that successor's minmax. This is the finite-prefix ceiling bound from the full-game reduction, applied starting at the given history. A best reply in the original subtree can therefore match or exceed the substituted minmax value, so stopping cannot increase the deviation ceiling.

Leave flagged cutoffs at their original minmax in all later replacements. Use distinct coordinates for ordinary and flagged copies of a live state in the endpoint simplex. The replacement criterion applies with $d_i=0$ on flagged coordinates, even if the same state can be reached at an ordinary deadline. Every history reaching an upgraded continuation has used only supported actions. This can correct examples that rely on an unsupported action. Deviations can still shift probabilities between actions in the support.

## An exact criterion for scaling a payoff update

For $\alpha\ge0$, consider the payoff update $\alpha d_i$ while holding the limiting parent laws fixed. Define
$$
 L_i(z)=\langle x-z,c_i\rangle,\qquad
 B_i(z)=\langle z-x,d_i\rangle,\qquad
 \alpha_*=\inf_{\{(i,z):\,z\in K_i,\ B_i(z)>0\}}\frac{L_i(z)}{B_i(z)}.
$$
Use $\inf\varnothing=+\infty$. The limiting replacement gain is zero for every player exactly when $\alpha\le\alpha_*$. Indeed $L_i(z)\ge0$, and comparing the honest law with $z$ gives the inequality $\alpha B_i(z)\le L_i(z)$. Deviations with $B_i(z)\le0$ impose no restriction. This supplies a uniform linear bound on the exposure increase by the original payoff loss.

A test restricted to the old maximizing face only requires $L_i(z)=0\Rightarrow B_i(z)\le0$. For a fixed polytope this implies a positive safe scale, by checking the ratios at its finitely many vertices and then taking convex combinations. There need be no positive lower bound on those scales as the finite parent length tends to infinity. Independently, an incentive-compatible scale only helps if there are actual children giving the scaled payoffs with enough honest absorption.

## A finite-game witness against face-only scaling

Use two players, live states $s,y$, and absorbers $b,c$. Player 1 earns $1$ at $b$, $0$ at $c$, and $0$ in live states. Player 2 always earns zero. At $s$, player 1 chooses wait or stop and player 2 simultaneously chooses a label from $\{y,b,c\}$. Waiting leaves the state at $s$, and stopping goes to the announced label. At $y$, player 1 has a dummy action and player 2 can stay or enter $b$. Thus $m_1(s)=m_1(y)=0$: player 2 can label $c$ forever at $s$ or stay forever at $y$, and all rewards are nonnegative. Both upper minmax coordinates for player 2 are zero.

Use parent prefixes of length $n$ that terminate on the first stop (with a minmax timeout at $y$) or time out at $s$ at the deadline. Prescribe player 1 to stop immediately, and let player 2 draw fresh labels at each date $k$ with probabilities in the order $y,b,c$
$$
 \left(\frac14+t_k,\ \frac14-t_k^2,\ \frac12-t_k+t_k^2\right),
 \qquad t_1=0,\quad t_k=\frac{1}{4k}\ \ (k\ge2).
$$
These are valid probability vectors. Under any behavioral deviation by player 1 the endpoint law is a mixture of the date-specific lotteries and the no-stop timeout at $s$. Conditional on stopping at date $k$, the current label remains distributed by the prescribed lottery, by simultaneity and the independent draw. Every such mixture can also be implemented by selecting a planned date or never stopping. Parent regret is exactly zero at every $n$. In the limiting compact hull, the honest law is the unique law maximizing the old payoff, since it is the only generating lottery with $b$-probability $1/4$. The honest timeout probability is $1/4$.

At $y$, any finite child with timeout probability $1-\alpha$ pays exactly $\alpha$ to player 1 and has zero regret. All $\alpha\in[0,1]$ are attainable by one trial. This follows because absorption can only pay $1$ and timeout pays zero, and player 1 has no action. Replacing $y$ with this child reduces honest timeout by $\alpha/4$. Stopping at date $k\ge2$ rather than immediately gives gain
$$
                 \alpha t_k-t_k^2.
$$
The ratio of the original payoff loss to the extra exposure equals $t_k$. For any $\alpha>0$, a sufficiently late date gives strictly positive gain, even though the old maximizing face contains only the honest law. If $\alpha_n$ is bounded below by $\beta>0$, a single fixed $k$ with $0<t_k<\beta$ gives the positive lower bound $t_k(\beta-t_k)$ for all sufficiently long parents. If $\alpha_n\to0$, the timeout reduction tends to zero. The example therefore also defeats scaling by a sequence when fixed positive improvement is required.

The witness can use support-respecting deviations. In the length-$n$ parent, let player 1 stop at date 1 with probability $1-1/n$, give both actions positive probability on every date strictly between 1 and $n$, and prescribe stop at $n$. Honest endpoint laws still converge to the first-date lottery because the probability of playing beyond date 1 is at most $1/n$. Parent regret tends to zero. For $k\le n$, waiting through $k-1$ and stopping at $k$ uses only supported actions. The old limiting maximizing law remains uniquely the first-date lottery, and the gain bound from a fixed $k$ only changes by a term tending to zero. Punishment after an unsupported action therefore does not rescue the face-only argument.

The parent in this example is an exact equilibrium for its finite test but is not a minimum-attaining parent. The original game has a simple uniform equilibrium from $s$ with player 1 immediately stopping, player 2 labeling $c$, and zero payoff. The example retires the general implication from an old-face test to a safe positive-scale replacement. It leaves open whether the stronger structure of an actual selected class controls the ratios.

## Using the public history at timeout

The replacement criterion also allows a fixed finite set of public tags at the deadline. For each finite parent, take any deterministic public function tagging live cutoff histories. Use separate endpoint coordinates $(y,\ell)$ for the live state and tag. Assign a child from $\mathcal M_y$ deterministically to each tag $\ell$. The law of the tag, rather than an external signal, selects which child to play. The endpoint simplex stays finite, and the same compactness and payoff calculation applies verbatim. The honest improvement is now $\sum_{y,\ell}x_{y,\ell}(1-r_{y,\ell})$.

This extension repairs the late-stopping witness even with full support on earlier dates. Upgrade $y$ only when it was reached on date 1, and leave all later deadlines at minmax. A later stop then earns at most $1/4$. Stopping on date 1 earns $1/4+\alpha/4$. Under the pure first-date parent the upgraded profile is an exact finite equilibrium, with timeout reduction $\alpha/4$. Under the support-respecting sequence the honest probability of missing date 1 is at most $1/n$, so the same replacement has regret tending to zero and limiting reduction $\alpha/4$. Thus the witness rejects a general face-only inference for upgrades that forget the history. A state may admit such a split even when every state-only upgrade fails.

## Two sufficient routes

**Affine comparison for coordinated replacements.** Suppose the updated endpoint reward to player $i$ agrees on the support of the honest law with $a_i c_i(e)+b_i$ for constants $a_i\ge0,b_i$, and nowhere exceeds that affine expression on the supports of the attainable deviating laws. Then the updated gain is at most $a_i\langle z-x,c_i\rangle\le0$ for every $z\in K_i$. Consequently this replacement works whenever the selected children reduce the honest timeout by a positive amount. In particular, if all true absorbing rewards equal a vector $R$, the child relation $v_y=\rho m(y)+(1-\rho)R$ with common $\rho<1$ at all possible timeout locations gives the affine equality, regardless of how deviations move probability between those locations. Attainability of this relation is a separate premise.

**Eliminating the branch when all reduced absorbing rewards equal $R$.** Under $q_*<1$, this case needs no special child selection. Fix player $i$, put $M_i=\max_{y\text{ live}}m_i(y)$, and choose a live state $s$ attaining the maximum. The selected payoff at $s$ satisfies
$$
       M_i\le w_i(s)\le (1-q_s)R_i+q_sM_i.
$$
The first inequality is the established upper-minmax lower bound on limiting equilibrium payoffs. The second follows by summing absorbing and timeout contributions in the limit. Since $q_s<1$, $R_i\ge M_i$. This holds for every player, so every terminal test payoff, including timeouts, is coordinatewise at most $R$.

Positive-probability absorption is achievable from every live state by some finite plan because each $q_s<1$. Choose one plan per state. Extend the maximum of their lengths to a common block duration by taking arbitrary actions after the prescribed plans when still live. There is a common positive lower bound $\eta$ on the honest probability of absorption within one block because the state set is finite. Reset the plan from the observed state at each block start. The honest timeout after $k$ blocks is at most $(1-\eta)^k$, the honest terminal-test payoff tends to $R$, and **every** unilateral deviation is capped by $R$ coordinatewise in the test. Hence regret tends to zero and the minimum $q_s$ is zero at every live state. Finite-prefix implementation lifts this to the horizon-uniform criterion. This eliminates Branch B in the reduced common-absorbing-payoff case, even with state-dependent live rewards and upper minmaxs. If state collapse introduces unequal absorbing payoffs, this special case does not apply.

## Repeating a selected family of blocks

In Branch B choose a sequence of selected prefixes at *every* live state. Use one subsequence for all honest and deviation endpoint laws. One may first apply the unsupported-action cutoff above. Use $A$ for the honest matrix of true absorptions and $P$ for the honest matrix of ordinary live timeouts, so $P\mathbf1\le q_*\mathbf1$. Flagged cutoffs have honest probability zero. For a live payoff vector $v$ indexed by states define
$$
 H_i(v)=Ar_i+Pv,\qquad
 F_i(v)(s)=\max_{z\in K_{i,s}}\left[
 \sum_{f\text{ absorbing}}z_f r_i(f)+
 \sum_{y\text{ ordinary}} z_y v(y)+
 \sum_{y\text{ flagged}} z_y m_i(y)\right].
$$
Here $r_i$ is the vector of absorbing rewards and $K_{i,s}$ is the limiting unilateral endpoint-law set from $s$. The two maps evaluate honest play and optimal deviations when ordinary timeouts reset with values $v$, respectively. They satisfy $F_i(m_i)=H_i(m_i)=w_i\ge m_i$ by vanishing parent regret, and $F_i(v)\ge H_i(v)$ because the honest law is attainable.

**Iteration criterion.** The sequences $H_i^k(m_i)$ and $F_i^k(m_i)$ increase and have limits $V_i,D_i$. The honest limit is
$$
       V_i=(I-P)^{-1}Ar_i=m_i+(I-P)^{-1}(w_i-m_i)\ge m_i .
$$
If $D_i(s)=V_i(s)$ for every player at any one live state $s$, the iterated blocks give a uniform equilibrium payoff there. For iteration to have vanishing limiting regret at *all* live starts, the necessary and sufficient condition is $F_i(V_i)\le V_i$ for every $i$.

**Proof.** Both maps are monotone, and a common upper payoff bound is a supersolution since each endpoint law has total mass one. Starting from $m_i$, the first-step identity proves monotonic increase, so both sequences converge in the finite state space. The maps are continuous. In sup norm $F_i$ is nonexpansive and $H_i$ contracts by at most $q_*$. Thus the limits are fixed points, and the geometric series for $P$ gives the formula. By monotonicity, $D_i$ is the least fixed point of $F_i$ above $m_i$. The inequality $F_i\ge H_i$ gives $D_i\ge V_i$. If $F_i(V_i)\le V_i$, then $V_i$ bounds all iterates of $F_i$, so $D_i=V_i$. Conversely global equality implies the stated inequality by the fixed point identity.

For fixed $k$, use the same finite approximation index for all blocks and states. At an ordinary timeout reset from the observed state, and at a flagged cutoff end the test. Conditional on any prefix history, including those reached only by a deviation, the next opponents reset. The exact finite recursions therefore iterate the prelimit maps from the minmax boundary. Hausdorff convergence makes the support functions converge uniformly over bounded continuation payoffs. The maps are nonexpansive, so induction gives convergence to the limiting iterates at fixed $k$. Honest timeout converges to $P^k\mathbf1$, at most $q_*^k\mathbf1$. With $D_i(s)=V_i(s)$, choose $k$ large for small limiting regret and timeout, then choose the finite approximation sufficiently accurate. Finite-prefix implementation gives the claim against every behavioral deviation and across all sufficiently large horizons. ∎

Thus Branch B always has cooperative finite plans with nearly sure absorption and statewise individually rational payoffs $V$, accounting for the actual chance transitions. The unresolved point is whether the same choices can satisfy the unilateral Bellman inequalities at $V$. Contraction of $P$ gives no strict contraction bound on $F_i$, since a deviator can sometimes time out surely.

A positive regret after two blocks can disappear. Let player 1 at root $s$ choose between destinations $y_1,y_2$, with a common probability $p\in(0,1)$ of instead entering a true absorber paying $(1,0)$. At $y_j$, player 2 can stay or cause sure absorption. All live rewards are zero, player 2 always receives zero and the remaining actions are dummy. The minmax for player 1 is $p$ at the root and zero at the destinations. In a one-stage block from $s$, player 1 mixes the destinations equally. In each one-stage $y_j$ block, player 2 attempts absorption with probability $\alpha_j$, where $0<\alpha_2<\alpha_1<1$. These blocks have zero regret at the minmax boundary. After two blocks, player 1 can choose $y_1$ with certainty and improve by $(1-p)(\alpha_1-\alpha_2)/2$, using a supported action. For increasing block counts both destinations absorb with probability tending to one. All root payoffs tend to one and the gain tends to zero. These chosen blocks need not minimize timeout.

**Necessary persistent gap for a minimizing family.** In a putative Branch B counterexample, all live $q_s>0$. For fixed $s$ and sufficiently large $k$, $P^k\mathbf1(s)<q_s/2$. All sufficiently accurate realizations of these $k$ rounds have timeout at most $3q_s/4$. The minimum-timeout compactness bound from the replacement lemma gives a positive lower bound on their maximal regret, independent of $k$. Passing first to the limit in the block approximations and then to $k\to\infty$ shows $\max_i (D_i(s)-V_i(s))>0$ at every live $s$. The necessary gap concerns the best reply with upgraded values, including support-respecting changes. It still leaves open the possibility of changing the family or using tags.

## Obstruction and next action

For heterogeneous absorbing rewards the endpoint payoff vectors generally admit no shared affine comparison. The exact unresolved condition is whether some selected class contains parents and attainable children satisfying the joint replacement constraints with a strictly positive reduction, or can be solved by a different construction. The old-face test alone is retired. The next test is to choose a finite public tagging of the minimizing prefixes and an attainable payoff update on the tagged endpoints. This has to yield positive honest progress and a uniform payoff-loss bound for the deviations that route probability toward upgraded tags. A common affine bound on reachable endpoints is one sufficient mechanism. The late-stopping example shows why using only the old maximizing face does not give such a bound. In an ordinary one-state quitting game the live history is unique until the common finite cutoff, so these public tags cannot split its timeout event. That case requires changing the parent or the promised continuation itself. Any negative result for the fixed-parent reset construction leaves the original conjecture open.


The [follow-up on public histories](public-history-tagging.md) develops that test into a path-probability bound and a backward criterion for actual child rays. It records exact failures of several proposed shortcuts.

## Verification and replay

Independent readers checked the reduction split, endpoint law representation, gain formula, late-stopping witness and the repeated-block fixed point criterion. The [Lean file](PositiveTimeoutBranch.lean) verifies the uniform positive margin at a single late date for all update scales above a fixed positive threshold, the scalar common-absorber inequality, and the order induction that bounds every finite reset count. The finite-game construction, endpoint limits and horizon-uniform implementation are paper arguments. The first two declarations depend transitively on `propext`, `Classical.choice` and `Quot.sound`. The reset induction depends on `propext` and `Quot.sound`.

From this directory, replay with `python3 replay_lean.py --project "/path/to/formal-conjectures" --source PositiveTimeoutBranch.lean --log positive_timeout_replay.jsonl`. The command checks one file against the existing cache with one worker, a 55-second CPU limit, a 75-second wall limit and a 2,200 MB Lean memory limit. Earlier replay attempts required importing the real Archimedean instance and correcting a named cast argument. The final replay has exit code zero. [Replay record](positive_timeout_replay.jsonl)

All eight tracked compiler and wrapper PIDs were absent at closeout. The FC worktree was checked clean. Process closeout (historical record omitted)
