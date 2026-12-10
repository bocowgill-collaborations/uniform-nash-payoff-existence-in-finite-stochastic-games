# Longer tagged prefixes under the weighted deficit

This note attacks the longer-parent obligation in the [proof tree](proof-tree.md). Work in the reduced game with heterogeneous absorbing rewards and $0<q_*<1$. In the [stronger monitored closure](parent-redesign.md#redesign-using-the-action-support-as-a-public-tag), $D$ is a bottom strongly connected component of the union of monitored product transitions. All states in $D$ share the selected key $(q_*,w^*)$. At a true absorber $f$ write $m(f)=w(f)=r(f)$, $q_f=0$. At a live state the pair $(q_y,w(y))$ is the selected limiting zero-regret minmax-timeout summary.

## The weighted deficit gives a uniform public score

At $z\in D$ let $\mathcal X(z)$ consist of products which stay in $D$ and satisfy $P_{a_i,x_{-i}}m_i(z)\le w_i^*$ for all pure unilateral actions. Every monitored product in $D$ belongs to this menu. The obstruction supplies a probability weight vector $\lambda$ and $\eta>0$ such that every invariant occupation on this menu has $\lambda\cdot g\le\lambda\cdot w^*-\eta$.

**Potential bound.** There is a bounded function $\phi$ on $D$ with
$$
 \lambda\cdot(g(z,x)-w^*)+P_x\phi(z)-\phi(z)\le-\eta/2
                  \qquad (z\in D,\ x\in\mathcal X(z)).
$$
Take the compact convex hull of pairs $(P_x(\cdot\mid z)-e_z,\lambda\cdot(g(z,x)-w^*))$. It is disjoint from $\{(0,t):t\ge-\eta/2\}$, since zero imbalance in a finite mixture is precisely invariant occupation. Strict separation gives a functional $(\phi,b)$ bounded below on the ray, so $b\ge0$. A stationary selector on the nonempty menu has an invariant distribution, giving a zero-imbalance point in the hull. Hence $b=0$ is incompatible with strict separation. Divide by $b>0$.

Extend $\phi$ to all states. By compactness the same bound with $-\eta/4$ holds with some common tolerance $\delta>0$ for products with $P_x(D^c\mid z)\le\delta$ and $P_{a_i,x_{-i}}m_i(z)\le w_i^*+\delta$ for all $i,a_i$. Otherwise a converging sequence of violations as $\delta\downarrow0$ gives a violation on the exact menu.

The public score adds $\lambda\cdot(w^*-g(z,a))+\phi(z)-\phi(y)$ at a stage with joint action $a$ and successor $y$. Let $R>0$ bound the absolute increments. Under honest play in the approximate menu, conditional expected increments are at least $\eta/4$ while the parent stays active in $D$. The probability of remaining active until a deterministic cap $T$ with score at most $\eta T/8$ is at most $\exp(-\eta^2T/(512R^2))$. Subtract the predictable drift, stop the differences at exit or cutoff, and apply the bounded-differences martingale inequality with increments bounded by $2R$. This is an honest-play statement. A supported deviation may move the current product outside the menu.

Playing only closed monitored products until a score trigger, then starting a selected child in $D$, preserves timeout $q_*$. Ending at minmax at a trigger instead gives timeout one. The score supplies a stopping rule. Its increments are actual flows and do not appear in the finite terminal test.

## Routing to amplify a rare exit trial

Fix $s\in D$ and a product $x$ for a single trial there. Write
$$
 h=P_x(D^c\mid s),\qquad
 b=\sum_{y\notin D}P_x(y\mid s)(q_*-q_y).
$$
If $h>0$, $b/h$ is the average timeout reduction conditional on a trial exit. Define $e$ as the maximum over players and the indicated actions of
$$
 \big|P_xw_i(s)-w_i^*\big|,\qquad
 (P_{a_i,x_{-i}}w_i(s)-w_i^*)_+\ \ (x_i(a_i)>0),\qquad
 (P_{a_i,x_{-i}}m_i(s)-w_i^*)_+\ \ (x_i(a_i)=0).
$$
Omit empty action sets. The last two quantities use the supported and unsupported continuation tags, respectively.

**Rare-trial criterion.** If there are products $x_n$ at a fixed $s$ with $h_n>0$, $\inf_n b_n/h_n>0$ and $e_n/h_n\to0$, there is a fixed timeout reduction with vanishing regret from every state of $D$.

**Proof.** Strong connectivity of the monitored graph gives $L<\infty,\gamma>0$ and a public routing policy using monitored products that reaches $s$ within $L$ moves with honest probability at least $\gamma$ from any state in $D$. Choose a monitored product for a positive edge along a shortest path at each state. The stated probability bound follows by multiplying the positive edge probabilities along finitely many paths. A supported route cannot leave $D$: every joint action in the support has positive probability under the closed product.

Run episodes of $L+1$ moves. Route until the first hit of $s$ within $L$ moves, including a hit at the start. Use the trial once there. Fill any remaining moves in that episode with monitored products. End the parent on the first supported exit from $D$ with its selected child or true absorbing reward. After the first unsupported action cut at the actual successor's minmax. At the deadline inside $D$ use its selected child.

With $M=\lceil 1/(\gamma h)\rceil$ episodes, the honest conditional exit probability in each active episode is at least $\gamma h$. Thus an exit occurs with probability at least $1-(1-\gamma h)^M\ge1-\exp(-1)$. Every honest exit comes from the same trial, so its conditional state law is $P_x(\cdot\mid s,D^c)$. The reduction in honest timeout in the limiting composition is at least $(1-\exp(-1))b/h$.

Insert ideal terminal child payoffs first. For player $i$ the reference value is $w_i^*$ while active, $w_i(y)$ at a supported exit, and $m_i(y)$ at a flagged endpoint. Freeze it at the parent endpoint. At a routing step the reference value has zero conditional drift honestly and nonpositive drift under any unilateral deviation. At a trial the honest drift is at least $-e$ and the deviating drift at most $e$. The deterministic cap bounds the number of trials by $M$ on every path. Thus honest payoff is at least $w_i^*-Me$ and every deviating payoff at most $w_i^*+Me$. Replace all ideal child summaries by actual finite prefixes with uniform payoff and timeout errors at most $\epsilon$. The regret is at most $2Me+2\epsilon$, and the honest timeout changes by at most $\epsilon$. The conclusion follows since $M=O(1/h)$. ∎

**Implementation using the deficit score.** If $e_n\to0$, then $h_n\to0$. Indeed a limit product has honest successor promise $w^*$ and every action with positive limiting weight has supported successor value at most $w_i^*$, with equality by averaging. All successor-minmax upper bounds hold in the limit, because $m\le w$ on supported actions as well. Stronger closure therefore keeps the limit in $D$. The trial products eventually satisfy the approximate safe conditions for the score.

For $T_0=(L+1)M$, cut at the first score at least $R T_0$ if still active in $D$. Give exits and unsupported flags priority. Impose the deterministic cap of $KM$ episodes for a fixed integer $K\ge\max(1,8R/\eta)$. Neither the score nor the cap can preempt the first $M$ episodes on surviving paths. The previous progress bound still holds. At most $KM$ trials bound the regret by $2KMe+2\epsilon$ against unrestricted behavioral deviations. The probability of reaching the cap honestly without an exit or score hit is exponentially small by the score bound. No virtual flow penalty is included in this construction. The deterministic cap by itself would already suffice for rare-trial amplification. The deficit supplies a public clock and does not furnish a favorable incentive-to-exit ratio.

## A linear obstruction for genuine minimizing families

For a putative reduced counterexample and fixed $\beta>0$, there is $c>0$ such that every trial at the chosen state with $h>0,\ b/h\ge\beta$ has $e\ge c h$. Set $a=\beta(1-\exp(-1))/2$. Any finite prefix from the root with timeout at most $q_*-a$ has regret bounded below by a common $c_0(a)>0$, if such prefixes exist. Otherwise a sequence with vanishing regret at that timeout would contradict minimality by compactness. The $M$-episode prefix reaches this range after sufficiently accurate child approximation. Its regret is at most $2Me+2\epsilon$. Let $\epsilon\downarrow0$ and use $M\le (1/\gamma+1)/h$. This gives $c=c_0(a)/(2(1/\gamma+1))$; the condition is vacuous if no such trials exist.

There is a separate feasibility requirement even before unilateral incentive constraints. For $h>0$ let $\nu_x=P_x(\cdot\mid s,D^c)$. Then
$$
 \frac{P_xw_i(s)-w_i^*}{h}=\sum_{y\notin D}\nu_x(y)(w_i(y)-w_i^*).
$$
A rare-trial sequence with $e/h\to0$ and $b/h\ge\beta$ needs a limiting one-step exit law with mean promise $w^*$ and average timeout reduction at least $\beta$. The full convex hull of reachable absorbers can be too permissive because rare product exits may approach only particular laws.

### Exact first-order test for one live state in an ordinary quitting game

In an ordinary quitting table write $r_i(J)$ for player $i$'s absorbing reward when exactly $J$ quits, and $s_i=r_i(\{i\})$. Suppose the monitored closure under $w$ keeps the one live state, and $q_*>0$. A rare-trial family with $e/h\to0$ exists exactly when there is a probability vector $\alpha$ on players satisfying
$$
 \begin{split}
 w_i&=\sum_j\alpha_j r_i(\{j\}),\\
 w_i&\ge s_i,\qquad \alpha_i(w_i-s_i)=0,\\
 \sum_{j\ne i}\alpha_j\big(r_i(\{i,j\})-s_i\big)&\le0
                     \quad\text{whenever }w_i=s_i.
 \end{split}
$$
This is a test of a specific first-order escape construction.

For necessity, $h\to0$ by closure, so the hazards $p_i\to0$. Set $t=\sum_i p_i$ and take limits of $p_i/t$ to obtain $\alpha$; $h=t+O(t^2)$. All outcomes with multiple quitters have total probability $O(t^2)$. The honest drift condition gives the first identity. Quitting deliberately faces the true absorbing reward even when flagged, and its payoff tends to $s_i$, giving $w_i\ge s_i$. Removing $i$'s own hazard changes the first-order drift of continuing by $\alpha_i(w_i-s_i)t$ relative to the zero honest first-order drift. Continuing is supported for large indices. Its upper bound forces $\alpha_i(w_i-s_i)=0$. For a player with $w_i=s_i$, the conditional quit payoff minus $s_i$ has first-order coefficient $\sum_{j\ne i}\alpha_j(r_i(\{i,j\})-s_i)$, giving the last condition.

Conversely use $p_i=t\alpha_i$. The first two identities make the honest drift and conditional continuing drift $O(t^2)$. A quit payoff is strictly below $w_i$ for small $t$ if $s_i<w_i$; otherwise its positive excess is $O(t^2)$ by the final inequality. Flagging an unsupported quit does not alter this comparison because quitting always absorbs. Thus $e=O(t^2)$ and $h=t+O(t^2)$. Every exit has $q_y=0$, so $b/h=q_*$. This proves the construction. In particular every ordinary table with $w_i>s_i$ for all $i$ fails this rare-product test, since some $\alpha_i>0$ is required.

### A realizable case with no exact one-stage escape

Take three cyclic players, live flow $-1$, and a singleton quit paying $(1,1,1)$. If two quit, quitter $i$'s payoff is $1+C_{ij}$, where $C_{ij}=1$ when $i$ is the cyclic successor of the other quitter $j$, and $C_{ij}=-1$ otherwise. The nonquitter gets 3. Three quitters receive 2 each. Then $m_i=1$. For the upper bound, the rival who gives $i$ the negative joining adjustment can quit immediately while the other waits. For the lower bound, player $i$ can quit independently with fixed rate $\epsilon>0$. The probability of joining a rival at absorption is at most $\epsilon$: conditional on reaching each stage, the chance of both events is $\epsilon$ times the chance of a rival quit, and first rival-quit events before the end are disjoint. Other absorbing outcomes pay at least 1, and the expected live duration is at most $1/\epsilon$, uniformly over opponents. This gives the lower bound in the large-horizon minmax after letting $\epsilon\downarrow0$.

At promise $w_i=1$ the only monitored product is all-continue. A certain quitter makes their negative-joining rival wait and then makes their successor quit surely. Facing the sure successor the original quitter would strictly prefer to wait. These comparisons all concern true absorption. With no certain quitter, any unsupported quit also absorbs, so the monitored and ordinary stage tests agree. The gain $\Delta_i$ from quitting has $\sum_i p_i\Delta_i=-3p_1p_2p_3$ by antisymmetry of pair adjustments and the triple joining gain $-1$. This rules out all three players mixing. With exactly two active players one has a negative joining gain. With just one active player the successor strictly prefers to quit. All-continue is therefore unique.

Nevertheless $\alpha_i=1/3$ passes the exact first-order test. Running the equal rare hazards $p_i=t$ for $\lceil c/t\rceil$ stages with ordinary minmax cutoffs produces limiting payoff $w=(1,1,1)$, regret zero and timeout $\exp(-3c)$ for any fixed $c>0$, by the drift and trial estimates. Running for $\lceil t^{-3/2}\rceil$ stages instead gives both regret and timeout tending to zero. Thus the longer construction works despite exact one-stage closure and a strict weighted flow deficit at an attainable positive-timeout promise. The true timeout minimum of the example is zero.

## Why a larger deficit cannot by itself create escape

Take the [four-player quitting table](four-player-test.md). It has an attainable positive-timeout summary at the minmax cutoff with $w_i>1$ for every player. One may replicate its sole live state into two publicly observed live copies, with a fresh fair transition between them after every unanimous continuation. Each quit coalition has the same absorbing rewards as before. The minmax in each copy is $-1$ even if the live flow vectors are changed to arbitrary bounded vectors.

To see that invariance, a nonpartner with negative joining adjustment can force first-stage absorption and cap player $i$'s reward at $-1$. Against any fixed opponents, player $i$ waits when the conditional rival-quit probability exceeds a small fixed $d>0$, and quits otherwise. If she waits and a rival quits, she receives at least $-1$. When she quits, her solo reward is zero and the probability of joining a rival is at most $d$, so a sufficiently small $d$ guarantees expected terminal reward at least $-1$ at that decision. The expected time to absorption is at most $1/d$, uniformly in opponents. Arbitrary fixed live flows affect the expected $N$-stage average by an error tending uniformly to zero. The threshold strategy may be chosen separately against each fixed opponent profile, as needed for the upper-minmax lower bound.

Thus the entire family of finite minmax-timeout prefixes and their attainable summaries is invariant under these changes of live flows. At the copied promise $w>1$, the monitored product is all-continue at either copy. The sure-quitter exclusion uses only absorbing comparisons, and without a sure quitter any unsupported quit absorbs. The successor-$w$ inequality in the table note then forces all-continue. The monitored component is strongly connected since the public label is refreshed. The larger *staying* occupation menu consists only of all-continue as well. Lowering the live flows can make the weighted deficit arbitrarily large without affecting any incentive calculation in the terminal prefix. In this fixture the conditional law of a rare quit is supported asymptotically on singleton quitters. Each singleton reward has average $1/2$ across the four players, whereas the mean of $w$ is above 1. Therefore the conditional exit-law requirement already fails, and no rare trial can have $e/h\to0$. Equivalently the solo-payoff identities in the first-order test fail. Extra public labels and arbitrarily negative score drift do not change this calculation. The known pair-hazard profile still solves the benchmark terminal prefix at timeout tending to zero. Its high promise is attainable and non-minimizing.

## A uniform obstruction to staying in the high-promise region

The same four-player table with public labels gives a stronger test for adaptive longer parents. Consider any finite parent with conditional honest expected terminal continuation at least 1 for every player after any honest-reachable all-continue transition made while no one quits surely. Use genuine absorbing payoffs, live cutoff promises at least minmax, and optional flags paying minmax after unsupported actions. Then the honest probability of absorption **inside the parent** is bounded by the sum of the players' root regrets in that parent test.

Here is the calculation. Before reaching the first live node with a sure quitter, $\Delta_i$ denotes quitting instead of continuing at that node and then copying the honest continuation. Conditional on all continuing, average its honest value over the live transition. By hypothesis that value is at least 1. The [table's weighted gain inequality](four-player-test.md#complete-table) gives $\sum_i p_i\Delta_i\le-\sum_i p_i$. Player $i$ can suppress her hazard at exactly the nodes where $\Delta_i<0$ before the first sure-quitter node. This is supported since $p_i<1$. The conditional improvement in expected next honest value is then $-p_i\Delta_i$; elsewhere the strategy matches honestly. Along any surviving public history before the first sure quitter, the player has only chosen continue, and these changes only increase its probability. The chance label factors and the other players' prescribed factors stay the same. Telescoping the expected conditional honest values under this deviation therefore gives at least the honest expectation of these nonnegative improvements. Summing over $i$ bounds the honest probability of absorbing before the first sure-quitter node by the sum of these gains, since $\Pr(\text{some quit}\mid h)\le\sum_i p_i(h)$.

At a first sure-quitter node some player has a conditional gain of at least $5/3$, even with flags. The response may continue after the current stage if play is still live. To verify this, take a sure quitter $j$. Each of the two rivals other than the cyclic successor loses at least 20 by joining $j$. If their total probabilities reach $1/6$, one of them gains at least $20/12$ by waiting. Otherwise the successor gains more than 5 *conditional on switching from continue to quit*. If the successor quits with probability at most $1/2$, the deviation to always quit gains at least $5/2$. If the successor quits with probability above $1/2$, then $j$ gains by continuing. The expected joining adjustments for $j$ sum to at most $-30/2+10/6$; on the branch where no rivals quit, $j$ can guarantee at least $-1$ by waiting or receiving the flag. The last branch costs at most 1 relative to solo quitting, so the improvement exceeds $5/3$.

Assign each first sure-quitter node to one player with the indicated gain. Each suppressing deviation can additionally take the local improvement at its assigned nodes, otherwise copy honest play at these nodes. Its reach probability at each such first node is at least honest probability, as before. The telescoping calculation with conditional continuation at the stopping node shows that the sum of root regrets is at least the absorption probability before the first sure quitter plus $5/3$ times the honest probability of reaching a first sure-quitter node. This bounds total parent absorption, as claimed. The argument works for variable deadlines, chance labels, and growing depths.

Consequently a vanishing-regret longer exit in this fixture must leave the coordinatewise high conditional payoff region. Adding a small virtual penalty on each quiet stage to lower the promise is not automatically valid. For the deterministic single-copy version, if each nonnegative penalty is paid only on unanimous continuation and their sum before deadline is less than $\min_i(w_i-1)$, exact backward induction in the penalized game still gives unanimous waiting at all dates. To move to a different region via a virtual penalty requires a nonvanishing change, whose effect on deviation payoffs must be tracked or implemented by actual children. The original pair-hazard construction uses low continuation values for its active players.

## Remaining obligation

The longer tagged construction gives fixed progress when $b/h$ stays positive and $e/h\to0$. A genuine worst-timeout state must instead obey the linear lower bound on $e$ for any such single-state trial. The weighted deficit does not force a favorable ratio, as shown by the four-player fixture with arbitrarily variable flows. The outstanding attack is to construct a sequence of **dependent trials** whose conditional incentive errors cancel against actual tail payments, or to find a lower continuation region which has enough honest mass for an internal tag. A proof must go beyond keeping the selected promise fixed or using a vanishing virtual stage penalty. The general heterogeneous branch remains unresolved.


The [dependent-trial follow-up](dependent-trials.md) cancels some linear errors by altering the next public phase. It also shows that errors proportional to termination probability need only be charged once. The earlier one-step norm test is strictly more restrictive for a fixed trial.

## Verification and replay

Independent readers checked the potential separation, routing amplification, score cap, first-order test, and the adaptive obstruction with public state labels. The [Lean file](LongerTaggedPrefix.lean) verifies the capped drift summation, the geometric episode bound, and the linear defect inequality. Each declaration depends transitively on `propext`, `Classical.choice` and `Quot.sound`. The endpoint probability calculations, stage-payoff potential, concentration argument and examples are on paper.

Replay from this directory with `python3 replay_lean.py --project "/path/to/formal-conjectures" --source LongerTaggedPrefix.lean --log longer_tagged_prefix_replay.jsonl`. The replay used one worker, a 55-second CPU limit, a 75-second wall limit, and a 2,200 MB Lean memory limit. The first attempt used the addition-monotonicity lemma in the wrong orientation. The final replay passed with warnings treated as errors. [Replay record](longer_tagged_prefix_replay.jsonl)

All four tracked compiler and wrapper PIDs were absent at closeout. The FC checkout was clean. Process closeout (historical record omitted)
