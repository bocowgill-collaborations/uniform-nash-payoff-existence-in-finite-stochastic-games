# Public-history tagging in the strictly positive timeout branch

Work in Branch B of the [proof tree](proof-tree.md), with $0<q_*<1$, heterogeneous absorbing rewards and the reduced game's upper minmax vectors $m(y)$. The target is a fixed positive decrease below $q_s$ at a selected state $s$, along finite prefixes whose regret tends to zero. At a live cutoff a tag is a deterministic function of the entire public history. It selects a continuation prefix from the actual state. No external device supplies a tag or randomizes a choice of continuation.

## A fixed-progress theorem from public path probabilities

For a finite parent, write $x_h$ for the honest probability of an ordinary timeout history $h$. For $x_h>0$, let
$$
 L_i(h)=\prod_{\text{moves on }h}\sigma_i(a_i\mid \text{preceding public history})
$$
be the product of its mover-$i$ factors. Keeping opponents fixed, the probability $z_{i,\tau}(h)$ of that same history under any behavioral deviation satisfies $z_{i,\tau}(h)\le x_h/L_i(h)$. All other factors in the public-history probability are unchanged, and the product of the deviator's own factors is at most one. This comparison is for the full history, including simultaneous actions and chance transitions.

At each tagged cutoff set a child summary $(v_h,r_h)$ with vanishing child regret. Write $b_i(h)=v_{h,i}-m_i(y_h)\ge0$ for the update from minmax, and $E(h)=1-r_h$ for its success probability. Only honest-positive ordinary cutoffs are tagged. Other cutoffs keep their original values. For each deviation the bonus part of its payoff gain in the limit of accurate child approximations is bounded by
$$
 \sum_{h\text{ tagged}}(z_{i,\tau}(h)-x_h)b_i(h)
 \ \le\ \sum_{h\text{ tagged}}x_h b_i(h)\big(1/L_i(h)-1\big).
$$
The bound holds simultaneously over deviations. The original parent gain is at most its regret. Choosing finite children with honest and best-response payoffs within $\delta$ of the summaries increases this bound by at most $2\delta$, because each endpoint law has mass at most one. Approximate the child deadline probabilities within $\delta$ as well. The honest timeout reduction is $\sum_h x_h E(h)$ up to $\delta$. The number of tags may grow with the parent length. For each finite parent only finitely many approximations must be chosen.

**Sufficient condition.** Suppose along parents of vanishing regret, tags have honest mass bounded away from zero, their children all have $E(h)\ge\kappa>0$, and the displayed upper bounds tend to zero for every player. Then tagging achieves a fixed timeout reduction and vanishing regret. This covers, for example, cases in which every player receiving positive surplus has essentially deterministic moves on the tagged paths. Unrelated players can still randomize on those paths.

**Necessary condition on genuinely minimizing parents.** Choose $0<\kappa<1-q_*$. At every live $y$ there is at least one attainable child summary with success at least $\kappa$, by selection of $q_y\le q_*$. At an honest-positive timeout $h$ define
$$
 R_\kappa(h)=
 \min_{\substack{(v,r)\in\mathcal M_{y_h}\\r\le1-\kappa}}
 \sum_i (v_i-m_i(y_h))\big(1/L_i(h)-1\big),
$$
where $\mathcal M_y$ is the compact set of limiting zero-regret child payoff and timeout pairs. Each minimum exists. For any minimizing sequence from $s$ with timeout converging to $q_s>0$, one has
$$
 \lim_{\eta\downarrow0}\limsup_{n\to\infty}
 \sum_{\{h:\,R_\kappa(h)\le\eta\}} x_{n,h}=0.
$$
Otherwise choose a subsequence and $\eta_n\downarrow0$ for which the eligible mass is bounded below. Tag these leaves and choose the children that attain the minima. The gain upper bound is at most $\eta_n$ for each player, and the timeout reduction is bounded below by $\kappa$ times the eligible mass up to the vanishing realization error. This contradicts $q_s$'s definition by compactness. In particular a proof via nearly deterministic beneficiary moves needs to show that a minimizing family must violate this necessary condition.

## Exact local balance and a backward calculation

The path-probability test bounds each timeout separately. It can miss cancellation across histories. A second test sets the new conditional expected bonus equal across each player's supported choices. As in [the statewise replacement analysis](positive-timeout-branch.md#stopping-after-publicly-observed-unsupported-actions), one may end the finite test after the first unsupported action at the actual successor, paying minmax and giving no bonus at that flagged endpoint. This does not change honest play or raise the original deviation ceiling. A unilateral deviator can cause the flag only by using her own unsupported action.

Let $B_i(h)$ be the honest conditional expectation of the terminal bonus from public history $h$. If, for every honest-reachable decision history and player, the conditional expectation after any one supported current action and then honest play equals $B_i(h)$, then the process $B_i$ is a supermartingale against any unilateral deviation. At supported steps its conditional expectation stays equal. An unsupported action ends the bonus at zero, while $B_i(h)\ge0$. Backward induction on the finite tree thus bounds every deviating expected bonus by the honest bonus. The original regret and the child approximation error remain the only contributions to the new regret.

For an exact equilibrium parent with exact child values, these local equalities are also necessary for zero new regret. At an honest-reachable history the baseline conditional value after every supported action followed by honest play equals the honest conditional value. If one strictly improved it, a deviation at that history would gain at the root, and the weighted average over the supported actions equals the honest value. If a replacement violates a local equality, the supported action with increased conditional bonus followed by honest play makes a profitable deviation at that history.

Here is a backward test for this balance when the eligible leaves can use bonuses $\theta_h d$, where $0\le\theta_h\le1$, $d\ge0$ is constant across the eligible leaves, and the bonus is zero elsewhere. First treat the weights as real variables. Let $J=\{i:d_i>0\}$. Define the capacity $\Gamma(h)$ as the largest feasible honest conditional weight from the subtree. Set it to one at an eligible leaf, and zero at every other leaf. At a decision node, abbreviate the honest product law of joint actions by $\pi(a)$ and the chance law on next histories by $P(h'\mid h,a)$. Set
$$
 C_a=\pi(a)\sum_{h'} P(h'\mid h,a)\Gamma(h').
$$
Then $\Gamma(h)$ is the optimum of the following finite linear program in $f_a$ and $\beta$:
$$
 \begin{aligned}
 \max\quad &\beta=\sum_a f_a,\\
 &0\le f_a\le C_a,\\
 &\sum_{a:\,a_i=b} f_a=\pi_i(b)\beta
       \qquad(i\in J,\ \pi_i(b)>0).
 \end{aligned}
$$
Here $f_a$ is the honest joint action mass multiplied by the expected subsequent weight. The equalities express local indifference for the recipients. To see sufficiency, for each $C_a>0$ scale the maximizing assignments in all its successor subtrees by $f_a/C_a$. These assignments remain feasible and yield the prescribed mass $f_a$. If $C_a=0$ use zero weight. Conversely, any feasible subtree must meet the capacities and those equalities. This proves the recursion by induction.

With **one beneficiary** $i$ the action slices are disjoint, so
$$
 \Gamma(h)=\min_{\pi_i(b)>0}\sum_{a_{-i}}\pi_{-i}(a_{-i})
             \sum_{h'}P(h'\mid h,b,a_{-i})\Gamma(h').
$$
The upper bound follows by summing capacities on each slice. For the lower bound scale the capacities on each slice to total $\pi_i(b)\Gamma(h)$. The formula is exactly the smallest probability with which player $i$, choosing only supported actions at every history, can make the parent hit an eligible deadline. The minimum is attained by a pure policy by backward induction. A positive chance of eligible timeout under honest play does not force the minimum to be positive.

**When the weights are implementable.** Suppose for every eligible leaf at $y$ and every $\theta\in[0,1]$ there is an attainable child with payoff $m(y)+\theta d$ and success at least $\theta\kappa$, uniformly for a fixed $\kappa>0$. Then the maximizing assignment is a deterministic assignment of actual child profiles, one for each public leaf. It yields honest progress at least $\kappa\Gamma(\text{root})$ up to approximation error. A sequence with $\Gamma(\text{root})$ bounded below and vanishing parent regret therefore gives fixed progress and vanishing composite regret. Variants with one beneficiary and differing surplus scales can use a common smaller surplus and rescale the weights, provided the resulting success per unit weight stays uniformly positive. The interpolation assumption is a statement about genuine child strategies, not the formal convexity of a payoff set.

## The vanishing-regret test for attainable rays

The exact local balance calculation is stronger than needed when the original parents are approximate. If $\Gamma=0$ at every finite length, a sequence can still have fixed progress and vanishing regret. For a sharper test, fix genuinely attainable child rays at eligible leaves with limiting payoff $m(y_h)+\theta_h d(h)$ and success $\theta_h e(h)$ for every $\theta_h\in[0,1]$. Use zero update on all other or flagged leaves. Against a chosen finite parent, one can maximize honest progress subject to any allowed total regret $\epsilon$ by a linear program.

Use variables $\theta_h$ and a best-response ceiling $D_i(h)$ at each history. On terminal histories set $D_i(h)$ equal to the updated terminal value. At each decision history require $D_i(h)$ to dominate the conditional mean of successor ceilings for every pure action by $i$ against the fixed other players. At the root constrain $D_i$ to be at most the updated honest expectation plus $\epsilon$. Maximize $\sum_h x_h\theta_h e(h)$. Every feasible ceiling dominates the true finite-tree best response by backward induction. The true ceiling is feasible exactly when the ideal tree regret is at most the tolerance, so the LP is exact for these rays. The uniform approximation error from realizing the children tends to zero, independently of the number of histories.

If $J_n(\epsilon)$ denotes the optimal progress, a positive fixed improvement along a subsequence with regret tending to zero is possible by these ray assignments exactly when
$$
                    \lim_{\epsilon\downarrow0}\limsup_n J_n(\epsilon)>0.
$$
For a sequence of parents with vanishing regret the LP is feasible for each fixed positive $\epsilon$ and all sufficiently large $n$, using zero weights. For sufficiency choose an increasing sequence of indices with progress above a fixed smaller bound as $\epsilon\downarrow0$, then realize each child's summary within that error. Conversely genuine updates from these rays with vanishing regret and uniformly accurate summaries give feasible ideal updates after adding their approximation error to the regret tolerance. The order of these limits matters. In a minimizing family the expression is zero.

For a simple example with zero exact capacity and nonzero limiting progress, give player 1 a root choice $Q$ or $C$ and player 2 a dummy move there. Let $Q$ absorb at $(1/2,0)$, and let $C$ lead with equal probabilities to absorption at $(1,0)$ or to the live state $y$ of the next example. At $y$, immediate timeout pays zero and player 2 can send play to $(1,0)$. Use old parents playing $C$ with probability $1-1/n$. They have exact old regret zero. The other supported action avoids eligible leaves entirely, so the exact balance capacity is zero. Upgrading every $C$-timeout reduces honest timeout by $(1-1/n)/2$ and increases regret by only $1/(2n)$.

## Failure of protected mass with multiple observable histories

Consider a two-player game with initial state $s$, live state $y$, and finitely many true absorbers. At $s$, player 1 chooses $Q$ or $C$ and player 2 simultaneously chooses $L$ or $R$. The transitions are as follows.

| Joint action | Transition |
| --- | --- |
| $QL$ | Absorber paying $(1,-1)$ |
| $QR$ | Absorber paying $(-1,1)$ |
| $CL$ | Equal chances of $y$ and an absorber paying $(-2,2)$ |
| $CR$ | Equal chances of $y$ and an absorber paying $(2,-2)$ |

All live rewards are zero. At $y$, player 1 has a dummy action and player 2 can stay or go immediately to an absorber paying $(1,0)$. Thus $m(y)=(0,0)$. In the one-stage parent with minmax timeout at $y$, the stage game is matching pennies, with unique equilibrium given by fair independent mixing. The old regret is zero, $q=1/4$, and the same $y$ is reached on two distinct public histories of probability $1/8$ each.

Let $a_L,a_R\in[0,1]$ be the success probabilities in any finite children used at those histories. Child payoffs are exactly $(a_L,0),(a_R,0)$ and neither player has a gain in the child. This remains true for mixtures of children. The honest timeout reduction is $(a_L+a_R)/8$. Player 1 chooses the already supported action $C$ surely, doubles the probability of each upgraded history, and has the same baseline payoff as before. Her gain is exactly $(a_L+a_R)/8$, equal to the whole honest progress. Thus no history-tagged assignment to this parent, even with fractional weights, has fixed positive progress and vanishing regret. The eligible set has protected capacity zero because the same player can choose the supported action $Q$ and avoid all eligible leaves.

More generally, suppose all of player $i$'s bonus occurs after a set of their own root actions with honest mass $p\in(0,1)$. Write $u_A,u_{A^c}$ for the old conditional values when the root action is drawn from the respective conditional mixtures and the profile is followed afterwards, and write $u$ for the old honest value. If the old regret is at most $\epsilon$, then $u_{A^c}\le u+\epsilon$ and $u=p u_A+(1-p)u_{A^c}$, so $u_A-u\ge-(1-p)\epsilon/p$. Choosing the conditional mixture on $A$ multiplies the honest expected bonus $B$ by $1/p$. The resulting gain is at least $(1-p)(B-\epsilon)/p$ for exact children, and the approximation error in this comparison is at most twice the largest child payoff error when children approach zero regret. If $p$ is bounded away from one and the successful upgrades require $B$ at least a fixed positive multiple of progress, this gives a quantitative obstruction even for approximate parents.

This is an obstruction for the unique equilibrium of that finite parent test. Its parent is not a true minimizer. If both children immediately enter the $(1,0)$ absorber, change the root prescription to $Q$ with probability $1/2$ and $L$ with probability $5/8$. These probabilities equalize the respective players' root choices after revaluing $y$, by the displayed payoff table. This finite prefix has zero regret and zero timeout. Thus selecting a different parent bypasses the obstruction.

## Failure of implementing fractional weights

Let player 1 at root $s$ mix two actions $A,B$ equally, with player 2 dummy. They reach a live state $y$ with probability $1/2$ and $1/4$ respectively, and otherwise a true absorber paying $(2,2)$. At $y$ both move simultaneously, and the stage always enters the true absorber specified by this table of payoffs.
$$
 \begin{pmatrix}
  (4,1)&(1,2)\\
  (3,4)&(2,3)
 \end{pmatrix}.
$$
Take all live flows equal to zero. The second column caps player 1 at 2, and the second row guarantees her 2. The first row caps player 2 at 2, and the second column guarantees her 2. Thus $m(y)=(2,2)$. The unique Nash equilibrium at $y$ is fair mixing by both players. Best responses cycle among the pure profiles, and the two indifference equations both give probability $1/2$. Its payoff is $(5/2,5/2)$.

The old one-stage parent is an exact equilibrium since every endpoint pays $(2,2)$. At a fixed public history ending at $y$ a child either cuts immediately at minmax or executes the simultaneous stage that necessarily absorbs. Before that stage there is no additional action or chance observation. Any sequence of actual children with vanishing regret uses only limiting summary points among these two possibilities, by compactness and uniqueness of the one-stage equilibrium. Thus a deterministic tag has only weights zero and one. A formal fractional weight of $1/2$ after $A$ and $1$ after $B$ would equalize each route's expected bonus to player 1 at $1/8$ and strictly reduce honest timeout. But every nonempty deterministic choice gives a positive limiting root gain. The smallest is $1/16$, obtained by upgrading $B$ only or upgrading both, by comparing the two conditional bonuses with their honest average. For approximate children the error tends to zero, and there are only three nonempty deterministic choices. This example isolates the implementability gap. It is solved by changing the parent to choose $A$ and playing the equilibrium stage at $y$.

## Why individual protected probabilities do not combine

Use the same child state $y$ from the preceding example. At a new root let player 1 mix $T,B$ with $T$ probability $3/4$, and player 2 mix $L,R$ with $L$ probability $1/4$. Only $TL$ and $BR$ lead to timeout at $y$. The two other profiles absorb at $(2,2)$, so the old parent is an exact equilibrium. Either player by themselves can leave eligible probability no lower than $1/4$, even with a pure deviation. Still, even in the fractional relaxation no positive progress is balanced for both beneficiaries.

Indeed, let $f_{TL},f_{BR}$ be the honest masses of upgraded endpoints. The total progress is $\beta=f_{TL}+f_{BR}$. Player 1 choosing $B$ and player 2 choosing $L$ are separate supported deviations. They multiply the respective masses at $BR$ and $TL$ by four and eliminate the other mass. Since each upgrade pays a surplus of $1/2$ to either player, the two gains are $(4f_{BR}-\beta)/2$ and $(4f_{TL}-\beta)/2$. Their maximum is at least $\beta/2$. This verifies why the joint marginal constraints in the backward calculation are necessary.

## What remains

The first theorem proves a tagged improvement with independently randomized behavior under a quantitative path condition. The backward test gives a different sufficient mechanism when a protected mass is available and the needed interpolation is attainable. Neither condition has been derived for a genuinely minimizing family in the heterogeneous branch. The examples retire two proposed general arguments: that several observable histories ensure positive protected mass, and that an incentive-compatible fractional tagging automatically gives a realizable tagging. The exact, tolerant LP is available when child rays are attainable. The full conjecture remains open.

The next test concerns **selection of the parent family**. If all fixed parents exhibit strong control over the likely upgraded histories, can their prescriptions be redesigned while keeping incentive losses small and exposing a protected set? A proof must preserve the same honest fixed progress and uniform deviation bound. The unique-equilibrium example distinguishes upgrading a fixed parent from finding a new equilibrium after revaluing its endpoints.


## Verification and replay

Independent readers reconstructed the path-risk bound, local balance proof, backward capacities, and finite-game witnesses. A reader also checked the diagonal exclusion and the tolerant program against the written note. The [Lean file](PublicHistoryTagging.lean) verifies the per-leaf gain bound, the quantitative root-action gate bound, and the two-beneficiary resultant gain inequality. It does not encode the game trees, the feasibility program, or the limiting argument. All three declarations depend transitively on `propext`, `Classical.choice` and `Quot.sound`.

Replay with `python3 replay_lean.py --project "/path/to/formal-conjectures" --source PublicHistoryTagging.lean --log public_history_tagging_replay.jsonl` from this directory. Replay uses one worker, a 55-second CPU limit, a 75-second wall limit and a 2,200 MB Lean memory limit. The first replay hit the unnecessary sequencing linter. The final replay passed with warnings treated as errors. [Replay record](public_history_tagging_replay.jsonl)

The closeout found all four tracked compiler and wrapper PIDs absent. The FC checkout was clean. Process closeout (historical record omitted)
