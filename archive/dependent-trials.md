# Dependent trials and conditional continuation payoffs

This note attacks the next obligation in the [proof tree](proof-tree.md), following the [single-state trial amplification](longer-tagged-prefix.md). The reduced game has heterogeneous absorbing rewards and selected $0<q_*<1$. The [monitored component](parent-redesign.md#redesign-using-the-action-support-as-a-public-tag) is $D$, with common selected summary $(w^*,q_*)$. The goal is a longer finite prefix that lowers honest timeout by a fixed amount with regret tending to zero against all unilateral behavioral deviations.

## A sufficient test on a finite set of public phases

Use finitely many publicly tracked phases $z$, each with an underlying live state in $D$. At phase $z$ prescribe an independent product $x_z(t)$ for $t>0$ small. A deterministic rule using the phase, public actions and actual successor either continues in another phase or ends the parent. On an ended branch choose an actual attainable limiting zero-regret child summary $(v(e),q(e))$ at that state. A true absorber already supplies its reward and $q(e)=0$. One can flag any unsupported action and end immediately at the actual successor's minmax. Continue at most a predetermined number of stages. At the deadline in an active phase attach the selected child $(w^*,q_*)$. A phase can encode both a trial's role in a cycle and information from earlier public moves.

Fix a player $i$. For each phase and pure action $a$ of $i$, let $K^a_{i,z}(t)$ be the row of transition probabilities to still-active phases when only $i$'s current action is changed to $a$. Let $A^a_{i,z}(t)$ be the expected payoff in this one-step test, with value $w_i^*$ on active successors and $v_i(e)$ on ended branches, using minmax at flags. Use $K^H_z(t),A^H_{i,z}(t)$ for the honest rows and payoffs. In computing these objects hold the rule for $t>0$ fixed when taking its one-sided limit at $t=0$. An action with probability tending to zero may still be supported at every $t>0$. Assume the expansions below have $O(t^2)$ errors, uniformly over this finite system:
$$
 A^H_{i,z}(t)=w_i^*+t d_{i,z}+O(t^2),\qquad
 A^a_{i,z}(t)=a^0_{i,z,a}+t c_{i,z,a}+O(t^2),\quad
 a^0_{i,z,a}\le w_i^*.
$$
The transition rows satisfy $K^a_{i,z}(t)=K^a_{i,z}(0)+O(t)$, likewise honestly. Call a pure action *tied at leading order* if $a^0_{i,z,a}=w_i^*$. Strictly lower leading payoffs have fixed slack.

**Phase-payoff criterion.** Suppose there are real numbers $u_i(z)$ such that
$$
 \begin{aligned}
 u_i(z)-K^H_z(0)u_i &= d_{i,z} &&\text{for all }z,\\
 u_i(z)-K^a_{i,z}(0)u_i &\ge c_{i,z,a}
                             &&\text{for all tied }(z,a).
 \end{aligned}
$$
Suppose also that the honest end probability is $O(t)$ at every phase, that the stochastic matrix $K^H(0)$ is irreducible, and that $q(e)\le q_*$ at every possible honest endpoint. At some phase require positive first-order progress:
$$
 \liminf_{t\downarrow0}\frac{1}{t}\sum_e
         P^H_z(e;t)\big(q_*-q(e)\big)>0.
$$
Then these dependent trials give fixed timeout reduction and vanishing regret from their starting states.

**Payoff comparison.** Use $w_i^*+t u_i(z)$ as the reference while active and the actual child payoff at an ended branch. At any stage the expected increase is $O(t^2)$ in absolute value honestly and at most $O(t^2)$ against each pure action. Indeed, the phase equations exactly cancel the first-order terms. Actions strictly below the leading value stay below after small changes, since the system is finite. Thus the upper bound holds conditionally against every behavioral deviation. At the deadline, replacing the reference by the selected payoff $w_i^*$ has error at most $t\max_z|u_i(z)|$ even on deviating paths. Summing up to $O(1/t)$ stages and freezing after endpoints gives an $O(t)$ regret bound in the ideal test. Playing finite realizations of all the used children with payoff and best-response errors at most $\epsilon_t\to0$ adds at most $2\epsilon_t$ to regret and $\epsilon_t$ to timeout error.

The reference values are for telescoping. They are never offered as unverified payoffs at a cutoff. At a phase the whole future play, including its actual tagged children, produces the approximate conditional value by this calculation. Where a deviation leads to an ended branch, the comparison uses only the genuine child value. In particular this construction does not presume interpolation between two attainable payoff vectors.

**Fixed reduction.** Fix a phase with progress at least $ct$, $c>0$. Irreducibility gives constants $L,\gamma>0$ such that from any phase the honest path reaches that phase within $L$ active moves with probability at least $\gamma$, for small $t$. Use selected paths of positive probability under $K^H(0)$. Each path still has positive probability bounded away from zero under $K^H(t)$. Write $Ht$ for a uniform upper bound on the chance of an honest endpoint per stage. For $M=\lfloor[2(L+1)(H+1)t]^{-1}\rfloor$ blocks of length $L+1$, the probability of still being active at any block start is at least $1/2$, by the union bound. Conditional on an active block start there is expected progress at least $\gamma ct$ over that block. Progress is the single credit $q_*-q(e)$ when an endpoint is reached, and all credits are nonnegative. Hence the total expected improvement is at least $M\gamma ct/2$, bounded away from zero. The deadline is $O(1/t)$, as used for the incentive bound. This proves the criterion. ∎

## Why honest averaging alone fails

Write $L_{za}=e_z-K^a_{i,z}(0)$ and $H_z=e_z-K^H_z(0)$, as row vectors in the phase coordinates. For a fixed player the finite phase-payoff system is feasible exactly when every choice of $\mu_{za}\ge0$ on tied rows and $\theta_z\in\mathbb R$ on honest rows with
$$
       \sum_{za}\mu_{za}L_{za}+\sum_z\theta_z H_z=0
$$
satisfies
$$
       \sum_{za}\mu_{za}c_{i,z,a}+\sum_z\theta_z d_{i,z}\le0.
$$
This is the finite-dimensional theorem of alternatives for linear inequalities and equalities, obtained by rewriting the equalities as two inequalities. Tied actions leading to an endpoint have a substochastic or zero active row. They constrain the absolute value of the phase correction because the genuine child comparison has no phase term at that endpoint.

Two useful obstructions follow. First the stationary average of the honest drifts must be zero under every invariant distribution of $K^H(0)$. Second a balanced nonnegative occupation of tied unilateral actions cannot have positive average $c$, because its phase correction cancels. Testing only the honest stationary distribution misses those unilateral occupations. When a tied action and honest play have the same limiting phase row, the honest phase equation implies $c_{i,z,a}\le d_{i,z}$. Alternating later phases cannot cancel a positive first-order gain from such an action at a single phase. A player can choose it when the relevant history is reached.

Infeasibility of this finite test rules out the proposed phase correction. It does not bound the regret of all growing controllers. For example, in an abstract two-phase system where honest play moves $A$ to $B$ and stays at $B$, take honest drift zero, with a tied deviation of coefficient 1 at $A$ following the same phase transition. The local equations cannot both hold, but if $A$ occurs only once, that first-order gain costs only $t$ in total. This separates recurrent incentive error from a transient error that is harmless at the horizon scale.

**Ending a trial can cost only once.** Since $K^H(0)$ has row sum one, adding a constant to every $u_i(z)$ leaves the honest equations unchanged. It also preserves the inequalities for tied actions whose limiting row has sum one. For a tied row of sum $1-\kappa<1$, the left side increases by $\kappa$ times that constant. With finitely many rows a sufficiently large constant therefore satisfies every such inequality. The actual deadline discrepancy remains $O(t)$. This is useful when a tied unilateral action ends the parent, such as a quit or a flagged move.

The same principle holds without stationary phases. Let $B_t\ge0$. If the conditional upper drift under any pure deviation action is at most
$$
     \epsilon_t(h) + B_t\,\Pr(\text{parent ends now}\mid h,a_i)
$$
at each active history $h$, then its total upper drift is at most a deterministic pathwise cap on $\sum_h \epsilon_t(h)$, plus $B_t$. The conditional endpoint probabilities telescope in expectation to the probability of ever ending during the parent. Thus an $o(1)$ gain charged at most once can be allowed even if an unweighted sum of one-stage errors fails. The lower honest drift must still be checked separately.

**Simplified occupation test.** Suppose the honest action probabilities have limits, and $K^H(0)$ is irreducible as in the criterion. Then feasibility is equivalent to two tests for each player: the invariant average of $d_{i,z}$ under the honest limiting kernel is zero, and every balanced nonnegative occupation of tied unilateral rows of sum one has nonpositive average $c$. Necessity follows by multiplying the phase equations or inequalities and summing. For sufficiency the ordinary finite theorem of alternatives applied only to the tied inequalities of row sum one gives $u_i$ satisfying all those inequalities. To get the honest equalities, write $p_a(t)$ for the honest weight of player $i$'s action at a fixed phase. Divide the formula $A^H-w_i^*=\sum_a p_a(t)(A^a-w_i^*)$ by $t$. The leading part $\sum_a p_a(t)(a^0_{i,z,a}-w_i^*)/t$ is nonpositive. Taking limits of the remaining terms gives $d_{i,z}\le\sum_a p_a(0)c_{i,z,a}$. Actions with positive $p_a(0)$ are tied and have row sum one, since both the honest base payoff and its survival probability equal their respective upper bounds. Averaging their inequalities gives $u_i(z)-K^H_z(0)u_i\ge d_{i,z}$. Its nonnegative slack averages to zero under the honest invariant distribution, which has strictly positive weights, giving equality everywhere. A constant shift then handles the remaining tied rows.

**Ordinary quitting corollary.** The earlier [one-step norm test](longer-tagged-prefix.md#exact-first-order-test-for-one-live-state-in-an-ordinary-quitting-game) required a sign on first-order pair gains. The dependent payoff test can drop it. If $\alpha$ is a probability vector satisfying $w_i=\sum_j\alpha_j r_i(\{j\})$, $w_i\ge s_i=r_i(\{i\})$ and $\alpha_i(w_i-s_i)=0$, prescribe hazards $p_i=t\alpha_i$ and attach the actual $w$-child after $O(1/t)$ stages. Honest drift and the conditional continue drift are $O(t^2)$, by the singleton expansion. A conditional quit may gain $O(t)$ when its solo payoff equals $w_i$. It always ends the parent, so that error costs $O(t)$ in total. The alternative bound using a constant phase correction gives the same result. The honest survival probability drops by a fixed factor, with vanishing regret.

For example, in the earlier three-player cyclic quitting table take $\alpha=(1,0,0)$. A successor who unexpectedly quits gains $t$ at that stopping date, so the ratio of the largest one-stage error to the honest exit probability does not vanish. Nevertheless her total deviation gain in a long parent is at most $t$, since she can take that opportunity only once. There is fixed timeout improvement with vanishing regret. This rejects the claim that failure of the earlier per-trial norm test is an obstruction to all longer trials.

A positive balanced unilateral occupation gives a quantitative obstruction when it is accessible and the honest values remain close to $w^*$. Suppose a player can reach a recurrent class of a fixed tied-action Markov policy by a finite tied path of positive limiting probability. Assume the average coefficient $c$ in that class is positive. Also assume that when the player starts or ends an experiment, honest conditional values at the relevant active phases are $w^*+o(1)$, with enough time left for the experiment. Use the tied policy in the class until $\lfloor C/t\rfloor$ stages or first departure from the class, then copy the honest continuation, for a small fixed $C>0$. If the access path fails, copy honest play immediately. At $t=0$ this class has no killing, because an invariant occupation of a substochastic kernel assigns no positive mass to killing rows. Extend kernels by actual ended branches with their true values, and freeze at $w^*$ after an experimental departure to another active phase. At scale $t$ the distribution after $k$ rounds differs from the zero-scale distribution by $O(kt)$, by telescoping products of stochastic matrices. The per-stage payoff drift of the reference $w^*$ is $t c+O(t^2)$, and is zero on ended branches. Thus the total drift equals $C$ times the limiting positive recurrent average plus $O(C^2)+o(1)$, by finite-state Cesàro convergence. Choose $C$ small enough to retain a positive gain. The fixed reach probability multiplies this margin. Following the tied access path itself contributes only $O(t)$ in expected payoff drift. Switching back to honest play changes the reference comparison by $o(1)$ under the honest-value hypothesis. This gives a single behavioral deviation with a positive gain in the limit, beyond rejection of a particular bias certificate.

## An actual supported incentive repaired by the next phase

There are three active quitters and a fourth player, and live states $A,B,C$. The active players use the [three-player cyclic quitting table](longer-tagged-prefix.md#a-realizable-case-with-no-exact-one-stage-escape) in every state. A singleton pays all three 1. In a pair, quitter $i$ receives $1+C_{ij}$ with the cyclic adjustments $+1,-1$, and the nonquitter receives 3. Three quitters receive 2 each. Their live flow is $-1$. Player 4 has live flow zero and never quits. At $A$ she chooses $X$ or $Y$ simultaneously with the others. At $B,C$ she has a dummy action. When all active players continue, the next state is given by the second column of the following table. Otherwise absorption is immediate, with player 4's reward given by the third column, independently of the nonempty quit coalition.

| Phase and player 4 action | Next live phase if all continue | Player 4 reward on absorption |
| --- | --- | --- |
| $A,X$ | $B$ | $5/4$ |
| $A,Y$ | $C$ | $3/2$ |
| $B$ | $C$ | $5/4$ |
| $C$ | $A$ | $1/2$ |

The upper minmax is $(1,1,1,0)$ from every live state. For the three active players the upper bound is a negative-joining rival quitting immediately and the other waiting. For the lower bound, a fixed independent quit rate $\epsilon$ has expected absorption time at most $1/\epsilon$ and probability at most $\epsilon$ of joining a rival, by disjoint first rival-quit events. All other absorbing outcomes pay at least 1, so the large-horizon guarantee tends to 1 as $\epsilon\downarrow0$. For player 4, the rivals can always continue forever, paying zero. Her payoffs are nonnegative, giving the reverse bound.

**The actual child.** From each live state, route through the displayed transitions and try only at visits to $A$. Let each active player quit at rate $t$ at each such visit, and player 4 choose $Y$. End at minmax after $k=\lceil\log(3)/(3t)\rceil$ visits if no one has quit. The time cap $3k+2$ suffices even if player 4 changes the route. Choosing $X$ can delay the next visit but cannot change the number of remaining trials conditional on survival, the quit hazard, or the payoff at the deadline. It lowers her current absorbing payoff. Thus following $Y$ is a best reply at every visit and gives zero root regret to player 4. At inactive phases a unilateral quit by an active player pays exactly 1. At each trial the reference value 1 for these players has honest drift and upper unilateral drift $O(t^2)$, by the cyclic table. Whatever player 4 observes, this reference is unaffected by her route. The active players' honest and best-response values approach 1 by the trial cap. The honest timeout tends to $1/3$, and player 4 earns $(3/2)\Pr(\mathrm{absorption})\to1$. Thus $w^*=(1,1,1,1)$ and $q_*=1/3$ describe an actual limiting zero-regret pair at all three live states. Here and below this notation denotes the example's attainable key; it is not its minimizing key.

**Closure and the unsuccessful single-state test.** At active promise 1 the monitored product of the three quitters is all-continue, by the cyclic table calculation. If someone quits surely, the negative-joining rival waits, the successor quits surely, and the initial sure quitter prefers continuing. These outcomes are true absorption and unaffected by flags. Without sure quitting an unsupported quit also absorbs, so the usual joining-gain inequalities apply. Player 4's supported choices when everyone continues keep the active promise 1 and give her 1. A flag on an unsupported route has minmax at most that promise. The union of monitored transitions is strongly connected. Taking all the weight on player 4 gives strict invariant deficit 1, since her live flow is zero. Every one-state trial with positive honest absorption probability $h$ has honest player-4 drift of magnitude at least $h/4$: all absorbing rewards to her at $A,B$ are at least $5/4$, while at $C$ they equal $1/2$. The individual rare-trial condition therefore fails at every phase.

**The dependent parent.** At all three phases, each active player now independently quits with rate $t$. Player 4 uses both $X,Y$ equally at $A$. Let $h=1-(1-t)^3=3t+O(t^2)$. The active players use reference 1 throughout. Conditional on continuing, each active player's expected reference or absorbing payoff is $1+2t^2$. Conditional on quitting it is $1+t^2$, because the two possible pair adjustments sum to zero. Thus these three players meet the $O(t^2)$ drift tests.

Use the following accounting references for player 4:
$$
          V_A=1+\tfrac32 t,\qquad V_B=1+\tfrac34 t,\qquad V_C=1.
$$
Her exact one-stage conditional values are $h(5/4)+(1-h)V_B$ at $A,X$, $h(3/2)+(1-h)V_C$ at $A,Y$, $h(5/4)+(1-h)V_C$ at $B$, and $h(1/2)+(1-h)V_A$ at $C$. Each differs from the reference at its current phase by $O(t^2)$. Against the flat reference 1, choosing $Y$ rather than $X$ would increase her expected next payoff by $h/4$. Under actual continuation the chance of reaching $C$ instead of $B$ offsets it to first order. The phase equations control both supported choices even if the player chooses differently at every visit.

At the deadline after $\lceil1/t\rceil$ stages attach the actual child just constructed at the observed state. The stage drift and the $O(t)$ deadline mismatch give vanishing regret. Honest survival in the parent tends to $\exp(-3)$, making the composite timeout tend to $\exp(-3)/3$, a fixed improvement. This construction cancels a positive first-order incentive error that every bounded single-trial error estimate would count.

The example has true minimum timeout zero. For instance run the same dependent part for $\lceil t^{-3/2}\rceil$ stages and use immediate minmax at the final deadline. Honest and unilateral survival to that deadline are at most $(1-t)^{2\lceil t^{-3/2}\rceil}$ because at least two other active players keep their hazards. Thus replacing the final references by minmax costs vanishing payoff error, and the stage drift accumulated over this longer parent is still $O(t^{1/2})$. All steps use ordinary behavioral strategies.

## Two failures of phase cancellation

**No change in the next phase.** Modify the worked game so that both $X,Y$ at $A$ continue to $B$, and change player 4's absorbing reward at $C$ to $3/8$. Keep the same trial rates and honest fair choice at $A$. Now the honest active phase cycle is deterministic. Player 4's three honest conditional absorbing rewards are $11/8,5/4,3/8$, averaging 1. Her honest drift can be canceled by a phase potential. But her tied action $Y$ has the same active row as $X$ and raises her absorbing reward. The first-order inequality for $Y$ fails at $A$ for every honest phase correction. Indeed, switching to $Y$ at every visit to $A$ raises the terminal test payoff by
$$
                    \frac h8\sum_{\substack{0\le k<N\\ z_k=A}}(1-h)^k .
$$
The deviation changes neither continuation states nor absorption dates, so the honest and deviating laws at the deadline are equal. For $N=\lceil1/t\rceil$ this gain tends to $(1-\exp(-3))/24>0$ from each live state. Thus in this game cancellation of all signed honest drifts coexists with a profitable repeated deviation.

**No bounded correction in the high continuation region.** The [four-player example with public labels](longer-tagged-prefix.md#a-uniform-obstruction-to-staying-in-the-high-promise-region) bounds honest parent absorption by the sum of root regrets whenever all honest conditional continuations after unanimous continuation are at least 1. If a bounded phase correction of size $O(t)$ preserved its high attainable promise $w_i>1$ over $O(1/t)$ stages with actual matching deadline children, the same honest drift argument would give $w_i+O(t)+o(1)>1$ at all honestly reached active histories and remaining durations. The quantitative high-region bound would then force honest absorption inside the parent to vanish. Neither adding public phases nor changing live flows to enlarge the weighted deficit remedies this. This bound concerns controllers staying near the high promise. The table has other attainable continuation regions with a different successful equilibrium.

## Remaining obligation

At a genuine minimizing interior key, positive exit credit and feasibility of the phase equations together would contradict the minimum. The conditions use actual endpoint payoffs and the phase laws of all tied unilateral actions. No argument so far constructs such a system from the stronger closure and weighted deficit of an arbitrary heterogeneous reduced game. A useful next test is to choose actual child values at tagged exits alongside the phase transitions. For a fixed finite controller their values enter the leading and first-order inequalities through expected payoffs. A child at an internal state can change incentives even at unchanged timeout, while physical exits or a move to a lower-timeout state supply progress. Any feasible convex relaxation of those choices still needs a genuine implementation. If testing exact phase equations fails, one must distinguish positive recurrent unilateral gain from harmless transient errors before ruling out a growing or more adaptive controller.


The [phase and child selection follow-up](phase-child-selection.md) gives a growing public controller with a score cutoff that removes the fixed-controller unilateral occupation conditions for its stated class of trials. In particular it repairs the same-next-phase test above while keeping the nominal honest play with probability tending to one.

## Verification and replay

Independent readers checked the phase-payoff criterion, the simplified occupation test, the recurrent deviation argument, and the actual three-state child and parent. The [Lean file](DependentTrials.lean) verifies the common-shift identity, the one-time termination charge, the weighted inequality for the dual certificate, and the four exact local residual identities in the example. Each declaration depends transitively on `propext`, `Classical.choice` and `Quot.sound`. The underlying game, the theorem of alternatives in the reverse direction, and the asymptotic probability estimates are proved on paper.

From this directory run `python3 replay_lean.py --project "/path/to/formal-conjectures" --source DependentTrials.lean --log dependent_trials_replay.jsonl`. The successful replay used one worker and limits of 55 CPU seconds, 75 wall seconds and 2,200 MB Lean memory. [Replay record](dependent_trials_replay.jsonl)

The compiler and wrapper PIDs were absent at closeout. The FC checkout was clean. Process closeout (historical record omitted)
