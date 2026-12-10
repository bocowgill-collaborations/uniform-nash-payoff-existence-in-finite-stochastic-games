# Vector payoff selection with actual continuation reserves

This note follows the [repetition and cap-crossing analysis](structural-exit-selection.md) in the [proof tree](proof-tree.md). The question is whether a physical exit can improve a genuine timeout minimum when its mean payoff misses some playerwise minmax caps. Write $\mathcal M_y$ for the compact set of limiting zero-regret finite-prefix payoff and timeout pairs from $y$. A live cutoff can always use $(m(y),1)$, and true absorption has its fixed reward and timeout zero.

Fix a live routing region $D$, covering a common selected timeout $q_*>0$ in the genuine-minimum application. Fix closed routing products by which honest play can reach the targets in $D$ with a positive uniform chance in a bounded number of moves. Choose a vector $c$ dominating minmax at every active state and expected successor-minmax on every still-unsupported unilateral action in these routes and in the trial baselines to be used. An actual child with payoff at least $c$ and a known timeout probability is called a reserve below. The route and cap conditions concern the actual game.

## Transferring and combining actual reserves

**Transfer.** If $(v,r)\in\mathcal M_y$, $y\in D$ and $v\ge c$, then $(v,r)\in\mathcal M_z$ for all $z\in D$. Route to $y$ and start a finite approximation to that child. Give minmax at the actual successor after the first unsupported move, or at the routing deadline if arrival fails. The supported active value is constantly $v$. An unsupported move or a deadline cannot increase this comparison by the cap conditions. This controls all unilateral deviations, including those preventing arrival forever. Choose a finite routing deadline with honest miss probability tending to zero. The honest payoff and timeout converge to $(v,r)$, while the deviation ceiling is at most $v$ plus the child error. Thus the cap-covering actual menus are common to all of $D$.

**An internal joint trigger makes this common menu convex.** Suppose at one state in $D$ there is a physical supported-staying baseline and two novel moves by different players such that zero, one, and both novel moves all keep the observed successor in $D$. Require its still-unsupported caps to be included in $c$. Both moves together can serve as a public instruction to end the parent and start an actual child. No physical absorption is needed for this instruction. Introduce each move independently with probability $t$. The joint instruction has probability $t^2$. For a finite list of cap-covering pairs, choose which pair the instruction launches by the trial index. Transfer supplies that child at every possible successor. Deterministic time sharing and [near-sure repetition](structural-exit-selection.md#repeating-a-joint-exit-at-its-own-payoff) then attain every convex combination, since the new mean payoff still covers $c$. Honest misses and unintended alarms vanish. In particular the set
$$
             A_c=\{(v,r)\in\mathcal M_y:v\ge c\},\qquad y\in D,
$$
is compact convex under this hypothesis. This convexifies entire implemented contracts. It does not treat a randomized choice of child at a single public history as a free device. Such an internal trigger can exist inside a rectangular physical safe component.

## Buying a cheap exit with a reserve

Let a finite time-share of physical pair trials have actual mean contract $(u,r)$, with $r<q_*$. Each trial ends on its two independent novel moves, and each proper novelty subset remains inside $D$. These modes need not cover $c$ individually or even on average. Fix an actual reserve $(v,s)\in A_c$. For any $0<\alpha<1$, define
$$
 V_\alpha=(1-\alpha)v+\alpha u,\qquad
 Q_\alpha=(1-\alpha)s+\alpha r.
$$

**Reserve interpolation theorem.** If $V_\alpha\ge c$, the pair $(V_\alpha,Q_\alpha)$ belongs to the actual menu at every state of $D$. The weights $\alpha$ and $1-\alpha$ are the probabilities of a physical trigger and of surviving the finite trial period. No external lottery is used.

To see this, introduce both novel moves independently at rate $t$ and schedule the modes by deterministic time sharing. Set the number of scheduled trials $N$ so $t^2N\to-\log(1-\alpha)$. Each honest scheduled trial has end rate $\rho=t^2$, and its endpoint average is $u_k$. At the final deadline use the actual reserve child, transferred to the observed state. The nominal honest backward recursion for active values is
$$
       R_{N+1}=v,\qquad R_j=(1-\rho)R_{j+1}+\rho u_{k_j}.
$$
The scheduling discrepancy and summation by parts give, uniformly in $j$,
$$
       R_j=v+\bigl(1-(1-\rho)^{N-j+1}\bigr)(u-v)+o(1).
$$
For example use a cycle of length $\lceil1/t\rceil$ with rounded mode counts. The scaled discrepancy on any interval is $O(\rho(N/\ell+\ell))=O(t)$. Thus the active references stay within $o(1)$ of the segment between $v$ and $V_\alpha$, which lies above $c$. Add the same nonnegative $o(1)$ correction to every reference, including the deadline reference, so they all cover $c$. The final actual deadline uses payoff $v$, which is weakly below the corrected deadline reference. Routing misses and alarms use successor minmax. Choose the per-route honest miss probability $o(1/N)$ so its total contribution tends to zero.

The unshifted mean honest drift is exactly zero at each executed trial. The shift changes it by only $o(\rho)$ because it is lost only on ending. Consecutive reference vectors differ by $O(\rho)$ from the recursion and bounded payoffs. On an old supported action, endpoint probability is $O(t^2)$, so its conditional score is $O(t^2)$. On an own novel action, endpoint probability can be $O(t)$, yielding an $O(t)$ score with honest probability $t$. Unsupported deviations are capped at minmax to leading order and have an $O(t)$ upper score. Clip scores below $-Kt$ for a fixed sufficiently large $K$. This preserves honest scores and only increases an upper bound for deviation drift. Use these bounded public action scores and the [score stopping proof](phase-child-selection.md#controlling-recurrent-incentives-with-a-public-score). Honest score variance summed over the cap is $O(Nt^3)=O(t)$, and honest predictable drift sums to $o(1)$. An alarm threshold tending to zero can dominate both errors. The resulting score cap controls every unilateral behavioral deviation. Moving references are accounting values. They are never required to be attainable children themselves. At supported route histories the active reference is constant until the next trial; an unsupported action or a route miss ends at minmax at most that reference.

With honest probability tending to one there is no alarm or route miss before the nominal parent ends. Nominal survival at the ordinary deadline tends to $1-\alpha$; conditional geometric weighting of the scheduled endpoint modes tends to the intended frequencies, by the same discrepancy estimate. Thus true honest payoff tends to $V_\alpha$ and timeout to $Q_\alpha$. The deviation ceiling is at most the initial reference plus $o(1)$, tending to $V_\alpha$. Use actual finite children at all ends and at the deadline, with common approximation error tending to zero. This proves the theorem. The proof is stated for pair triggers. A singleton whose conditional ending payoff differs by order one from the moving reference may have an honest score jump of order one with probability on the trial scale, and requires another argument.

### Exact cost of a reserve at a genuine minimum

For a cheap trigger mean $u$ let $J=\{i:u_i<c_i\}$. If $J$ is empty, near-sure repetition already lowers $q_*$, so a genuine minimum requires $J\ne\varnothing$. Set $\Delta_i=c_i-u_i>0$ for $i\in J$. The largest share allowed by the caps is
$$
     \alpha_{\rm cap}=\min_{i\in J}\frac{v_i-c_i}{v_i-u_i}.
$$
A genuine minimum gives $s\ge q_*$; strict timeout improvement requires $\alpha>(s-q_*)/(s-r)$. Consequently any reserve that satisfies
$$
        \min_{i\in J}\frac{v_i-c_i}{\Delta_i}>
                       \frac{s-q_*}{q_*-r}
$$
would contradict minimality. This is equivalent to the strict comparison of the two shares by cross multiplication, since all denominators are positive. It includes the case of a reserve at exactly $q_*$ that clears every deficit strictly. It also allows a reserve with larger timeout if its payoff slack is sufficiently large to cover that cost. One strictly favorable actual reserve is enough, because its parameters can be held fixed as $t\downarrow0$.

With an internal joint trigger and a nonempty $A_c$, this menu is convex and this obstruction gives an **exact common price on the whole reserve menu**. The image of $A_c$ under
$$
                  z_i=\frac{v_i-c_i}{\Delta_i}-\frac{s-q_*}{q_*-r},
                  \qquad i\in J,
$$
is compact convex. It cannot meet the open positive orthant at a genuine minimum, by the interpolation theorem. Weakly separate it from that orthant and normalize the nonnegative normal vector $\lambda$ to sum to one. The infimum of the corresponding linear functional on the positive orthant is zero, so
$$
       \sum_{i\in J}\lambda_i\frac{v_i-c_i}{\Delta_i}
                     \le \frac{s-q_*}{q_*-r}
                    \qquad\text{for all }(v,s)\in A_c.
$$
This price is for a specified cheap trigger contract, not a claimed common price over different trigger choices. It compares actual attainable continuation payoffs with their timeout cost and needs no strict feasibility assumption. At the minimizing fiber $s=q_*$, every coordinate carrying positive price must equal its cap in **all** reserves on that fiber. In particular, if each deficit coordinate admits some reserve at $q_*$ with strict slack there and weak slack everywhere, a deterministic internal-trigger mixture makes one actual reserve with strict slack in all those coordinates. The resulting improvement contradicts the minimum. Thus the genuine obstruction is a rigid coordinate of the actual cap-covering menu, or a positive price for buying slack off its minimizing fiber.

## Exact tests of vector feasibility

**Two deficient exits can clear every cap together.** Start with the [four-player table](four-player-test.md#complete-table). Add two signalers with actions $C,L,R$, live reward 1, and a reward of 1 on any old active quit, which has priority. When all old players continue, $LL$ and $RR$ absorb with the old players' reward vector $W$ from the [last-stage equilibrium](four-player-test.md#the-last-stage-of-the-terminal-game). The signalers get respectively $(2,0)$ and $(0,2)$. Every other such pair remains live. Each signaler can guarantee 1 by $C$; an opponent who always uses $C$ caps her at 1. Old minmaxs are still $-1$, since continuing guarantees at least $-1$, and a rival with a negative joining adjustment and no partnership can cap a player at $-1$ by quitting alone. The old last-stage profile with both signalers playing $C$ is an exact finite prefix with $q=(1-h)^4\in(0,1)$ and payoff $(W,1,1)$.

At this key even the one-stage filter with unsupported-action tags admits only staying products. If an old player quits surely, her cyclic successor either quits surely or the sum of the other two old quit probabilities is at least $1/3$, by comparing the gain from joining. The sum of old pair products is then at least $1/3$. The weighted sum of joining gains is at most $1-20/3<0$; the total weight of sole-quit events is at most 1, a flagged continue after no other old quit pays at least $-1$, and all reciprocal joining sums are at most $-20$. This contradicts nonnegative gains on supported quits. If no old player quits surely, every supported quit is paired with supported continue. The comparison of these two actions uses $W$ against no other old quit whether the signalers absorb or stay. The old high-promise inequality forces all old players to continue. For the signalers any positive probability of a matched pair makes its losing signaler strictly prefer $C$, worth 1 even through a flag. Hence both matches have probability zero at any monitored product. There is a strict weighted live-flow deficit, for example in any old player's coordinate.

From the pure all-$C$ baseline each physical pair exit individually misses one signaler's cap. The common cap vector for these trials is $(0,0,0,0,1,1)$, since an unsupported old quit alone gives its actor zero, and an unsupported signal cannot match a different signal. Alternating $LL$ and $RR$ gives actual mean $(W,1,1)$ and timeout zero by near-sure repetition. A finite period with positive limiting survival also admits the old last-stage profile as the actual reserve. In this fixture the displayed positive-timeout key is therefore nonminimal. The same selection argument applies to the simpler two-player game obtained by removing the four old players.

**The verifier has no admissible mixture from the clean physical catalogue.** In the [seven-player extension](structural-exit-selection.md#an-incentive-filtered-missing-corner-that-stays-live), every ordinary cutoff and old quit gives $2Y+V=3$; every verifier challenge gives $2Y+V=2$. Both players can guarantee 1 in any finite test by continuing. If $p$ is the total probability of challenge under an honest finite prefix, its regret coordinates satisfy
$$
                         p\le 2\,\mathrm{Regret}_Y+\mathrm{Regret}_V.
$$
This holds for arbitrary finite trees and for all histories. Any expected endpoint vector meeting these two caps therefore puts zero mass on challenges. In particular the payoff coordinate of $Y$ equals 1 in every actual equilibrium menu in this example, since all terminal rewards in that coordinate are at most 1.

A physical clean pair with zero and one novelties staying cannot end in an old quit or a challenge. The relevant quit or challenge would already end the singleton case from the same baseline-supported profile. A clean singleton catalogue after removing challenge mass thus uses only old solo quits. At a baseline with only verifier waiting, any old quit has priority, and a supported baseline that stays surely must put zero probability on every old quit. Let $\beta_i$ be the fraction of solo $i$ exits in the catalogue. Its old-player mean is $V_i=\beta_i+5\beta_{\mathrm{partner}(i)}-1$. A used solo requires $V_i=0$ for its initiator. For any other old player the unsupported solo cap at this trial is zero, so all old $V_i\ge0$. If a used solo's partner is absent, its tie gives $\beta_i=1$, leaving a nonpartner with payoff $-1$. Otherwise the used solos form complete pairs, and the two tie equations in each pair give both fractions $1/6$. These sum to $1/3$ or $2/3$ across used pairs, contrary to total mass one. This excludes the entire clean physical catalogue with the cap and leader-tie conditions. The old active pair-hazard equilibrium still solves this game, since no new player benefits from a unilateral signal or challenge there. Thus the catalogue exclusion concerns those specific conditions and only the challenge-probability bound applies to all prefixes.

## A weighted comparison that does close a subcase

Let $L$ be a state potential on the whole reachable reduced game, with $L(y)\ge\lambda\cdot m(y)$ at live states and $L(e)=\lambda\cdot r(e)$ at real absorbers for some $\lambda\ge0$. If the game uses certified zero cuts, count those states as terminal with $L=0$. Suppose $L(s)=\lambda\cdot m(s)$ and for every pure action profile at a live state
$$
        L(y)-\mathbb E[L(Y')\mid y,a]\ \ge\
               \delta\,\mathbf 1\{(y,a)\text{ is designated}\},\qquad \delta>0 .
$$
For any finite prefix, conditional telescoping through its bounded stopping rule gives $\lambda\cdot U+\delta\,\mathbb E[\#\text{designated}]\le L(s)$. The best-response ceilings satisfy $D_i\ge m_i(s)$, so the right-hand gap is at most $\lambda\cdot(D-U)$. The verifier is an elementary version with only one possible designated occurrence.

In particular if $\lambda_i>0$ for every player, $L=\lambda\cdot m$ at every live state and $L$ is superharmonic under every pure profile, all actual equilibrium menus have payoff exactly $m$ at their source. This follows from $v\ge m$ and $\lambda\cdot v\le\lambda\cdot m$. The [minmax-matched replacement theorem](timeout-replacement.md#a-finite-state-amplification-criterion) closes the branch with maximal $q_*<1$ in that case. The superharmonic condition can hold with heterogeneous absorbing rewards. The local reserve price gives no such global potential by itself.

## Verification and next obligation

An independent reconstruction checked the routing, time sharing, vanishing regret, strict-share equivalence, and menu separation. The [Lean check](VectorPayoffSelection.lean) verifies the scalar cap and timeout inequalities, the verifier's weighted-deficit bound, and the one-step alarm-drift inequality used in the [companion replacement argument](monitored-menu-replacement.md). It covers real arithmetic. The transfer, stochastic process proofs, and separation are paper arguments. Lean reports only `propext`, `Classical.choice` and `Quot.sound` for all four declarations. The replay used Lean 4.33.1, mathlib at `0df444a360eaa60ab8c11dca51a86af692955474`, and one worker with a 55-second CPU limit, 75-second wall limit, and 2,200 MB Lean memory limit. Run `python3 replay_lean.py --project "/path/to/formal-conjectures" --source VectorPayoffSelection.lean --log vector_payoff_selection_replay.jsonl`. [Replay record](vector_payoff_selection_replay.jsonl)

At a genuine interior minimum, the remaining selection step is to produce an actual cheap mode and a reserve violating its price, or to bypass the price with an adaptive replacement. The [companion argument](monitored-menu-replacement.md) obtains a vector-safe average of actual successors when the minimizing prefix retains positive cutoff mass in the component. It gives a separate sufficient condition for enforceable replacements of actual cutoff children. The gap is to prove that the candidate law can be implemented or that one of the monitored replacements has vanishing projected variance at a general genuine minimum.
