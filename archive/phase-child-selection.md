# Selecting trial phases and actual child summaries

This note attacks the [dependent-trial obligation](dependent-trials.md#remaining-obligation) for a genuine reduced interior minimum $0<q_*<1$. The monitored strongly connected component $D$ has common selected pair $(w^*,q_*)$. For each state $y$, let $\mathcal M_y$ denote the compact set of attainable limiting zero-regret payoff and timeout pairs. An actual cutoff child is a choice $(v,r)\in\mathcal M_y$, realized by finite prefixes to any prescribed precision. Every such $v\ge m(y)$ componentwise. A true absorber supplies its reward and timeout zero. An immediate live cutoff supplies $(m(y),1)$.

The previous finite-phase test used zero honest invariant drift and nonpositive drift in every recurrent unilateral occupation. Here we replace the unilateral test by a public stopping rule and reduce the phase selection to a finite convex combination of **whole implementable trials**. No lottery over child summaries is needed. The remaining feasibility condition concerns actual endpoint payoffs.

## Trial data and a selection theorem

A trial $k$ has a specified state $s_k\in D$, a small parameter $t>0$, and a product action profile $x_k(t)$. After the public joint action and next state it either continues in $D$ or ends the parent at an actual child summary. An unsupported move can be flagged at the actual successor's minmax. As usual a true absorber's reward is fixed. The endpoint rule must be realizable from public information. In the nominal one-stage test put value $w_i^*$ on every active successor and $v_i(e)$ at any ended branch. Write $A_{i,k}^a(t)$ for player $i$'s expected test payoff when she changes only her current action to $a$ against the prescribed rivals. For a fixed finite collection of trials assume the following.

* **Leading incentive bound and slack.** $A_{i,k}^a(t)=A_{i,k}^{a,0}+O(t)$ with $A_{i,k}^{a,0}\le w_i^*$. The total honest probability of actions with $A_{i,k}^{a,0}<w_i^*$ is $o(t)$ for each player and trial.
* **Honest drifts.** The honest test payoff is $w_i^*+t d_{i,k}+o(t)$. The honest probability of ending at any endpoint in one trial is $O(t)$ in total.
* **Signed timeout credit.** The honest expectation of $q_*-r$ on ended branches is $t b_k+o(t)$, counting zero credit when the trial remains active. An actual child with $r>q_*$, including an ordinary minmax cutoff, has negative credit.

**Selection theorem.** Suppose there are frequencies $\beta_k\ge0$ summing to one such that
$$
               \sum_k\beta_k d_k=0,\qquad
               \bar b:=\sum_k\beta_k b_k>0 .
$$
Then there are finite, publicly tagged prefixes from every state in $D$ with a fixed positive reduction below $q_*$ and regret tending to zero. In particular at a genuine minimum no such implementable collection and frequencies can exist.

### Making the phase frequencies independent of the players

Use a periodic list of trial types of length $\ell=\lceil t^{-1/2}\rceil$, whose counts differ from $\ell\beta_k$ by bounded amounts. This is a deterministic schedule. For $N=\lfloor C_0/t\rfloor$ planned trials, with fixed $C_0>0$, its weighted drift over any initial segment obeys
$$
       \max_{0\le j\le N}t\left|\sum_{k\text{ in first }j}d_{i,k}\right|
                     = O\big(t(N/\ell+\ell)\big)=o(1).
$$
Each complete cycle has bounded discrepancy from zero, and the incomplete cycle has at most $\ell$ terms. The overall sum of signed credits before accounting for exits is $C_0\bar b+o(1)$ by the same count estimate.

Between scheduled trials, use closed monitored products to route to the prescribed trial state. Strong connectivity gives a common positive chance of arrival in a common bounded number of honest moves. By repeating bounded routing blocks, each route reaches its target honestly with probability at least $1-t^3$ within $O(\log(1/t))$ moves. If a route misses the cap, stop the parent and use the selected child in $D$. At unsupported routing actions flag at the actual successor's minmax. No supported route can leave $D$, and its nominal payoff equals $w^*$. Thus routing contributes zero conditional drift honestly and nonpositive conditional drift under any unilateral deviation, even if a deviation prevents arrival. Routes never skip to another trial type. Termination before the cap therefore leaves only an initial segment of the planned trial list.

### Controlling recurrent incentives with a public score

For each player's publicly observed action $a$ at trial $k$, record the signed number
$$
         S_{i,k}(a;t)=\max\{A_{i,k}^a(t)-w_i^*,-Mt\},
$$
where $M$ is a sufficiently large fixed constant. By the finite leading comparison, all these scores are bounded in absolute value by $Mt$. They equal the nominal payoff drift on every leading-tied action. On a leading-strict-slack action clipping raises the score by at most a bounded amount. Consequently the honest conditional mean score is $t d_{i,k}+o(t)$, with a common error bound over all trial types. Assign zero score to routing stages.

Stop at the actual successor of the first stage at which any player's cumulative score exceeds a deterministic threshold $\tau_t\downarrow0$ specified below. Give the true absorbing reward if applicable, and otherwise cut at minmax. If no alarm occurs, keep the original endpoint and routing rules and use the selected child at the ordinary deadline. These are public-history tags with actual cutoff values. No score is paid to a player.

For the honest profile without the alarm, expose the history just before each trial action. The sum of conditional mean scores up to any active history is bounded in absolute value by a deterministic $R_t=o(1)$. This follows from the initial-segment discrepancy bound and the per-trial $o(t)$ error, because there are at most $N$ trials. Centering the scores yields a martingale on the full stage filtration, stopped at the original endpoint. Routing increments vanish and at most $N$ trials contribute. Its expected squared final value is $O(Nt^2)=O(t)$ by orthogonality of martingale differences. With $\tau_t=2R_t+t^{1/4}$, the $L^2$ maximal inequality and the finite union over players give honest alarm probability $o(1)$. Couple honest play with and without the alarm up to its first occurrence. Thus the alarm changes the honest payoff and timeout by $o(1)$. Without the alarm, the expected honest payoff tends to $w^*$ by the same deterministic bound on the initial-segment mean drifts. This argument also covers a route miss, whose cutoff payoff is $w^*$.

Against any unilateral deviation by $i$, freeze the reference value at each ended branch and use $w_i^*$ when active. Conditional on her action at a trial, the actual expected next reference increase is at most $S_{i,k}(a;t)$. In the absence of an alarm this is the nominal comparison. On alarm, replacing the planned live continuation by minmax can only lower the reference, since both $w^*$ within $D$ and all actual child values dominate the appropriate minmax. A true absorber's payoff stays the same. At every history the cumulative score of $i$ is at most $\tau_t+Mt$, since the process stops at the first crossing by any player. Taking conditional expectations and telescoping over the finite stage cap bounds every unilateral payoff by $w_i^*+\tau_t+Mt$. This works for a deviation that changes actions indefinitely within the support and tries to force or evade a future alarm. Together with honest payoff convergence it gives vanishing regret.

### Positive signed progress

Consider the original honest construction before adding alarms. Let $H t$ bound the total chance of an honest endpoint per trial. Each planned trial is reached with probability at least $1-HNt-Nt^3$, by the union bound on preceding exits and route misses. The expected signed credit differs from the sum across the full scheduled list by at most $O(C_0^2)+o(1)$. Indeed each trial's signed credit is $O(t)$, and the probability of missing it is $O(C_0)+o(1)$. A route miss uses a selected child with timeout $q_*$ and gives zero credit. Thus its honest expected timeout reduction is
$$
                       C_0\bar b+O(C_0^2)+o(1).
$$
Take a sufficiently small fixed $C_0>0$ so that this is bounded below. The honest alarm removes at most $o(1)$ of this gain. Realize the finitely many child summaries with a common approximation error tending to zero. The error in any expected honest payoff, best-response ceiling, or timeout probability is at most this common bound, by conditioning at endpoints. The regret and timeout assertions then follow. ∎

## Selecting actual child payoffs within a trial

One concrete source of trial directions uses a single rare action. At $s$ start with a monitored product $x^0$. For one player $i$, make an off-support action $a_i$ occur with probability $t$, multiplying her original mixture by $1-t$. If the public action is the rare one and all rivals used supported actions, end at a chosen attainable child $(v_y,r_y)$ of the actual successor $y$. If $y$ is absorbing, keep its reward and timeout zero. End other unsupported histories at successor minmax. On the old supported histories continue in $D$.

Let $P(y)=P(y\mid s,a_i,x^0_{-i})$. The rare actor's exact selection constraint is
$$
                         \sum_y P(y)v_{y,i}=w_i^* .
$$
It is needed on this trial before combining it with others. A strictly larger mean violates the leading upper bound. A strictly smaller mean makes an action used with probability $t$ leading-strict-slack. At equality, the honest drift and signed credit of the implemented mode are
$$
             d=\sum_yP(y)(v_y-w^*),\qquad b=\sum_yP(y)(q_*-r_y).
$$
For a different player, changing to any old supported action has leading value $w_j^*$, because the rare move occurs only at order $t$; its first-order gain is tracked by the public score. Changing to an unsupported action has leading value at most $w_j^*$ by the monitored minmax condition. Thus every trial satisfying the displayed equality using actual children is eligible for the selection theorem. Deterministic cycling combines its drift and credit with those of other eligible trials. It cannot turn an individually untied rare action into an eligible one.

For a fixed supported-transition template this also describes all ordinary first-order perturbations of a monitored baseline. Suppose $x(t)=x^0+O(t)$ has a one-sided expansion to first order, the support and public endpoint rule are fixed for $t>0$, and old supported outcomes stay active. Only joint action profiles with exactly one novel move can carry first-order endpoint mass. Multiple novel moves have probability $O(t^2)$ by independence. On a sole novel branch originally continuing inside $D$, the single-move generator can end at the selected child there, leaving its first-order payoff and timeout credit unchanged. Changing weights among old supported actions produces no first-order payoff or timeout effect because those branches keep $(w^*,q_*)$. Each novel move used with a positive first-order rate has to be tied for its actor by the leading cap and strict-slack condition. Its contribution is a nonnegative multiple of the single-move generator just described, with that generator's actual endpoint choices retained. Conversely each generator can be run on its own with the original rivals' mixtures, and a deterministic schedule combines them. Thus in this regular one-step regime the remaining optimization is over these actual generators, rather than over arbitrary simultaneous leading perturbations of the product.

At a genuine minimum, an internal child at $y\in D$ always has $r_y\ge q_*$. When $r_y=q_*$, its payoff is lexicographically at least $w^*$. Therefore a compensation mode using only such internal equal-timeout children can add only a lexicographically nonnegative drift and has zero timeout credit. A finite positive mixture of those drifts cannot cancel a lexicographically positive total drift. This does not constrain the sign of each coordinate separately. A higher-timeout child, such as a genuine minmax cutoff when the actor's equality permits it, can supply a lower payoff at the explicit cost $r_y-q_*$. Allowing signed credits in the theorem matters for this reason.

### A payoff price at a genuine minimum

For any finite catalogue of eligible directions, add the zero direction, which simply uses a monitored product. The linear program maximizing $\sum_k\beta_k b_k$ over $\beta_k\ge0,\ \sum\beta_k=1,\ \sum\beta_k d_k=0$ has value zero at a genuine minimum. It is feasible using the zero direction, and positive value would contradict the selection theorem. Linear programming duality gives a vector $\lambda\in\mathbb R^I$ such that
$$
                           b_k\le\lambda\cdot d_k
                           \qquad\text{for every listed trial }k .
$$
These weights can be signed and play a different role from the nonnegative occupation weights for live flow. This is a necessary condition involving only honest one-stage drift and attainable endpoint options. A finite catalogue can be searched without assuming the convexity of any individual child menu. Convexification here mixes whole feasible modes by a public time schedule.

For a compact family of normalized directions one obtains the relaxed inequality $b\le \lambda_\delta\cdot d+\delta$ for each fixed $\delta>0$. Strictly separate its compact convex hull, including the origin, from $\{(0,b):b\ge\delta\}$. The coefficient on $b$ must be positive, because the origin is included and the separation is strict. Divide by it. An exact finite multiplier for arbitrary families does not follow. The compact scalar family $(d,b)=(x^2,x)$ for $x\in[0,1]$ illustrates the gap. Its convex hull has no positive credit at zero drift, but no finite exact price bounds $x$ by a multiple of $x^2$.

## What works and what fails

**Public scoring repairs the previous recurrent-gain example.** In the [same-next-phase variant](dependent-trials.md#two-failures-of-phase-cancellation), player 4's two actions at $A$ both lead to $B$ if nobody quits. Honest play cycles $A,B,C$, uses equal mixtures at $A$, and each active quitter uses hazard $t$ everywhere. Keep the same genuine $(w,q)=((1,1,1,1),1/3)$ child. The original child used trials only at $A$ with $Y$ chosen for the larger payoff. The number-of-visits argument still works when both choices lead to $B$, and the later-state payoff in that child is unchanged because no trial occurs there.

In the new parent the leading tests all tie for supported actions. The active players' honest drifts are $O(t^2)$. Player 4's first-order coefficients in the three phases are $9/8,3/4,-15/8$, which sum to zero around the honest cycle. Her pure action $Y$ has a positive recurrent first-order excess under the old, fixed-phase occupation test. Record the public scores and cut at minmax after a crossing. The preceding payoff argument gives vanishing regret even though the unmonitored repeated deviation had a gain bounded away from zero. Honest play almost never crosses the threshold, so after $\lceil1/t\rceil$ stages and the actual selected child the timeout still tends to $\exp(-3)/3$. The construction does not use a probabilistic phase tag with an exogenous device. As before, this example's true minimum is zero. It shows where the new theorem is stronger than the fixed-phase test.

**Strict slack can defeat the alarm.** In a two-player quit-or-wait test use nominal continuation $(1,1)$, singleton payoffs $(0,2),(2,0)$, and joint quit payoff $(0,0)$. With both quitting at rate $t$, one player's conditional score from waiting is $+t$, and from quitting is $-1$. The honest expectation is $-t^2$, yet the event that both wait through $\lfloor C_0/t\rfloor$ stages has probability tending to $\exp(-2C_0)>0$. The cumulative score on that event is close to $C_0$. A vanishing threshold therefore need not have vanishing honest alarm probability. Clipping away the negative jumps raises the honest mean by order $t$, so clipping does not fix this case. This example tests the score argument and makes no assertion about a genuine minimizing promise.

**The first rare-action selection attempt can fail before occupation.** At the attainable high promise of the [four-player benchmark](longer-tagged-prefix.md#why-a-larger-deficit-cannot-by-itself-create-escape), the only monitored product is all-continue. A single rare quit gives its actor a true solo absorbing payoff of zero, strictly below her high promise. The terminal reward is fixed, so the actor's equality fails for every actual assignment on that branch. Even with state labels or a large weighted live-flow deficit, this class of rare-action modes supplies no positive-credit catalogue. Under independent hazards of order $t$, the probability of two rare quits is $O(t^2)$, so these joint outcomes cannot repair the first-order calculation. The benchmark is a scope check for the selection rule. Its successful longer equilibrium uses other continuation payoffs.

## Generalized scales and an exact obstacle from strict slack

The public-score proof also works for a trial scale $\rho(t)\to0$ other than $t$. Keep honest end rates $O(\rho(t))$, honest score means $\rho(t)d_k+o(\rho(t))$, and honest signed credits $\rho(t)b_k+o(\rho(t))$. The recorded score must upper-bound the actual one-stage deviation drift, and its honest conditional mean must agree with the honest actual one-stage drift up to $o(\rho(t))$. An upper score comparison alone would not control the honest payoff from below. Replace the $Mt$ bound by a uniform absolute bound $\omega_t\to0$, and require that conditional honest score variances are $o(\rho(t))$. Use $N=\lfloor C_0/\rho(t)\rfloor$, cycle length $\lceil\rho(t)^{-1/2}\rceil$, and route miss probability at most $\rho(t)^3$. The capped martingale now has variance $o(1)$; a threshold tending to zero can dominate both its standard deviation and the deterministic drift bound. Deviating overshoot is at most $\omega_t$. Every other step of the proof is unchanged. This is useful when a large conditional score occurs only under a rare private draw of the mover's public action.

For instance, suppose two players can each introduce one novel move at rate $t$ around a monitored product. Assume that every supported outcome with zero or one novel move continues in $D$ and pays reference $w^*$. End with actual children only on their joint novel move. Unsupported moves still flag at minmax. The honest end rate and nominal drift are $O(t^2)$. A prescribed novel action has score $O(t)$ and occurs with probability $t$; an old supported action has score $O(t^2)$. Thus the honest conditional variance is $O(t^3)=o(t^2)$. For all other pure actions the leading successor-minmax cap and $O(t)$ changes in opponents' distributions give an $O(t)$ upper score, which can also be clipped below $-O(t)$. The clipping cutoff can be chosen to leave every honest action score unchanged. The generalized theorem at scale $\rho(t)=t^2$ applies if a finite mixture of such modes has balanced joint-event payoff drift and positive signed exit credit. The hypotheses on the physical transitions must hold with every pure joint action in the old support. This gives a genuine higher-order option that does not require the singleton exit of a rare actor to match their promise. It does not apply when even one novel move already causes absorption or an order-one own payoff loss. The four-player benchmark has exactly that obstruction.

There is also a direct incentive obstruction to retaining leading-strict-slack actions at order $t$. Consider the original scripted modes at scale $t$ with balanced honest drift, allowing strict slack. Let $p_{i,k,a}(t)$ be player $i$'s honest action weights and let $S_{i,k}$ consist of leading-strict-slack actions. The leading upper bounds and honest test drift $O(t)$ force their total mass $\pi_{i,k}(t)=O(t)$, since the finite strict gaps are bounded away from zero. Along a subsequence write
$$
       \ell_{i,k}=\lim_{t\downarrow0}\frac{1}{t}
           \sum_{a\in S_{i,k}}p_{i,k,a}(t)(w_i^*-A_{i,k}^{a,0})\ge0 .
$$
Suppose $\sum_k\beta_k\ell_{i,k}>0$. At each trial player $i$ can condition her prescribed mixture on avoiding the strict-slack actions, and otherwise copy the original plan. The conditional expected payoff drift of this deviation is $t(d_{i,k}+\ell_{i,k})+o(t)$, by subtracting the omitted terms and dividing by $1-\pi_{i,k}(t)$. Its endpoint probability stays $O(t)$ since conditioning scales any remaining event by at most $1/(1-\pi_{i,k}(t))$. The same signed sum estimate over $\lfloor C_0/t\rfloor$ scheduled trials gives deviating payoff $w_i^*+C_0\sum_k\beta_k\ell_{i,k}+O(C_0^2)+o(1)$. This is a fixed gain for sufficiently small fixed $C_0>0$.

Moreover any alarm event of honest probability $o(1)$ has probability $o(1)$ under this deviation. Along a public history with positive deviating mass its likelihood ratio against honest play is at most $\prod_j(1-\pi_{i,k_j}(t))^{-1}\le\exp(O(C_0))$, since routes and transition laws are unchanged. Thus a cutoff rare honestly cannot eliminate this gain. This statement is for the scripted modes with the tested payoff summaries, allowing honest-rare alarm cutoffs. It leaves open a change of modes or of actual child values that removes the strict slack itself.

## Remaining obligation

The proof removes the separate unilateral occupation tests for the stated class of trial modes by letting the parent remember public scores and stop when needed. The unresolved selection problem at a genuine interior minimum is to find attainable modes with balanced honest drift, sufficiently small probability of leading-strict-slack actions, and positive signed credit. Genuine minimality gives a common price on each finite catalogue of modes; it does not yet contradict those prices. The next concrete question is whether a genuine reduced game supplies balanced directions at a higher-order scale or in a lower continuation region when the regular first-order catalogue has no progress. This remains open in the heterogeneous case.


The [two rare moves follow-up](two-rare-moves.md) relaxes exact honest balance for joint triggers using time-varying references. It also records why actual singleton endings preempt joint attempts regardless of asymmetric rare rates.

## Verification and replay

Independent readers checked the public-score construction, positive signed credit, actual single-actor generators, finite and compact price statements, and the strict-slack and higher-order calculations. The [Lean file](PhaseChildSelection.lean) verifies the finite clipping bound, the expected stopped-score bound, and the $O(t^3)$ second-moment step for rare first-order scores and ordinary second-order scores. Each declaration depends transitively on `propext`, `Classical.choice` and `Quot.sound`. The stochastic coupling, martingale concentration, routing protocol, and the feasible-menu arguments are on paper.

Replay from this directory with `python3 replay_lean.py --project "/path/to/formal-conjectures" --source PhaseChildSelection.lean --log phase_child_selection_replay.jsonl`. The successful replay used one worker, a 55-second CPU limit, a 75-second wall limit and a 2,200 MB Lean memory limit. [Replay record](phase_child_selection_replay.jsonl)

The owned compiler and wrapper PIDs were absent at closeout. The FC checkout was clean. Process closeout (historical record omitted)
