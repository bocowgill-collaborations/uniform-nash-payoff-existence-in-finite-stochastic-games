# Nonnegative recursive games with controlled returns

**Theorem (paper proof).** In a finite stochastic game let $S$ be the nonempty set of live states. The players make independent behavioral choices conditional on the public record of actions and states. Live rewards are zero. At state $s$, action tuple $a$ leads with probability $h_s(a)$ to a permanent nonnegative prize vector of conditional mean $R_s(a)$, and otherwise to a live state. The live successor law can depend on the whole tuple. Call a tuple safe at $s$ if $h_s(a)=0$.

Suppose there is **no nonempty proper subset** $C\subset S$ in which, at each $s\in C$, some safe tuple keeps the next state in $C$ almost surely. Then the [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds. In particular, when a safe tuple is available at each state, the condition says exactly that every deterministic stationary selection of safe tuples gives an irreducible live kernel. Different selections can have different supports, and the kernels can be periodic.

We extend the [one-live-state degree and score argument](uniform-subgame-perfection-positive-absorption.md) using stationary products up to the next return to one state. The return time may depend on a deviator's actions. Two estimates will be important. The total expected local exit probabilities for the *rest of the excursion* are bounded by a constant times its initial exit probability. After a score alarm the current excursion can be finished before changing calendars, at small expected cost to every unilateral comparison.

The [composition theorem below](#4-several-recurrent-classes-and-transfers-in-both-directions) allows any number of live recurrent classes, provided any two that can occur under deterministic stationary joint policies are identical or disjoint. It includes transfers in both directions and has a [version with live rewards](#5-live-rewards-and-state-dependent-baselines). A [further extension](#6-overlapping-classes-with-a-common-return-state) permits overlapping recurrent classes.

## 1. Excursions and stationary products

If a safe stationary pure profile has only safe unilateral alternatives at every state, play it forever. No unilateral policy can leave the live set, so all live averages are zero. Otherwise there is a positive hazard. Let $\rho$ be the least positive pure hazard and $M>1$ exceed every absolute prize by more than one.

Fix an anchor $s_*\in S$. An excursion starts with a live date and ends on absorption or the first subsequent arrival at $s_*$, **before** acting at that arrival. A full excursion starts at $s_*$. The same rule from any other state covers initial and partial excursions. There is a finite constant $D_0\ge1$ bounding the conditional expected remaining number of dates, including the current one, under arbitrary joint policies. To see this, start with $S\setminus\{s_*\}$ and repeatedly remove states having no safe tuple supported on the remaining set. The hypothesis empties it in finitely many rounds. From a removed state every pure tuple has strictly positive probability of absorption, reaching the anchor, or entering an earlier round. There is a uniform positive lower bound on these probabilities by finiteness. Iterating over at most $|S|$ dates gives a uniform positive chance of ending the excursion, allowing one initial date at the anchor. Iteration conditional on each past gives a geometric tail in blocks. This proof also covers $S=\{s_*\}$.

Fix $0<\delta<\rho/4$, put $\nu=2\delta/\rho$ and use the timeout box $K=[-\nu,M]^I$. Give player $i$ distinct bonuses $b_{s,i}(a_i)\in[0,\delta]$ on its pure actions at each $s$. A product assignment $x$ specifies one independent product at every live state. At timeout $w\in K$, let $y_s$ be the true expected prize or timeout from an excursion beginning at $s$ with stationary assignment $x$. Write $H_s$ for its probability of absorption and $H=H_{s_*}$. In the one-step recursion, an arrival at the anchor has value $w$ and remaining exit probability zero. Every other live successor $t$ has value $y_t$ and remaining exit probability $H_t$. These bounded recursions have unique solutions continuous in $(w,x)$ by uniform truncation using the tail bound. Write $Q_{s,i}(a_i)$ for the true one-step payoff of the indicated pure action against the prescribed rivals, using these continuations. All products are specified even at states unreachable from the anchor under the prescription.

For each $w$ use every assignment at which each $x_{s,i}$ is a best response for the scores $Q_{s,i}+b_{s,i}$, treating the continuation in the comparison as fixed. This is a system of one-step comparisons. Its fixed point map is
$$
                T_w(x)=\Pi\big(x+Q(w,x)+b\big)
$$
with projection onto the product of all state-player simplexes. The arrow from $w$ has output $\widehat Y=y_{s_*}$ and weight $H$. At internal states write $\widehat y_s=y_s$ for these arrows.

### Safe profiles and the short rays

Suppose $H=0$. The set of states reachable from the anchor before the excursion ends, including the anchor, is closed under all supported tuples, counting return as a transition to the anchor. All those tuples are safe. The stated hypothesis therefore makes the set all of $S$. In particular $y_s=w$ everywhere and all supported actions have the same true row payoff $w_i$ at each state. Distinct bonuses imply that the assignment is pure.

Keep the pure stationary safe profiles $d$ whose chosen action at each state beats every other safe unilateral alternative there in bonus. Call $i$ active at $d$ if it has a positive-hazard unilateral move at some state. Each retained profile has at least one active player by the initial case split. For an active player put
$$
 \ell_i^d=\max_{s,a_i:\,h_s(a_i,d_{s,-i})>0}
     \left[R_{s,i}(a_i,d_{s,-i})+
      \frac{b_{s,i}(a_i)-b_{s,i}(d_{s,i})}{h_s(a_i,d_{s,-i})}\right].
$$
All these thresholds are strictly between $-\nu$ and $M$. The zero-weight zeros of the fixed point system are exactly the retained profiles on their boxes $A_d=\{w\in K:w_i\ge\ell_i^d\text{ for all active }i\}$. They are strict away from the faces $F_d$ with some binding threshold.

At $w\in F_d$ fix a binding player $i$ and a maximizing state and action $(s_0,a_i)$ in the formula. At that state alone change $d$ by mixing the action into player $i$'s prescription with probability
$$
                    0<\xi\le\delta/[8M(D_0+1)] .
$$
Use this stationary product on every visit to $s_0$ during the excursion. Write $R'$ for the conditional prize of that move with its $i$-coordinate replaced by $w_i$. Take the additional arrow with internal quotes and output
$$
        \widehat y_s=w+H_s(R'-w),\qquad
        \widehat Y=\widehat y_{s_*}.
$$
Only the designated move can cause absorption. The auxiliary quotes are the true ones except in the mixing player's coordinate, which is constant $w_i$. All $H_s\le D_0\xi$ by counting attempted dates. Also $H>0$: a simple path under $d$ from the anchor to $s_0$ before returning has positive probability by irreducibility, with a path of length zero if $s_0=s_*$. The output direction is tangent to the binding face and $H\to0$ as $\xi\to0$.

### Degree on the timeout box

We use the [degree and recurrent-list proof](uniform-subgame-perfection-positive-absorption.md#2-degree-and-recurrent-lists) with the preceding fixed point map. To spell out its hypotheses, the zeros of $z-T_w(\Pi z)$ form a compact graph, and their total degree on an open box strictly containing the product is one by the straight homotopy of the subtracted map to a constant in the product. At any strict safe profile the map $z\mapsto T_w(\Pi z)$ is locally constant even as $w$ varies nearby, so the local degree is one. All positive-weight zeros have outputs in $K$, and zero-weight zeros have output equal to input. The safe sets are the finitely many threshold boxes just found. Off a neighborhood of their binding faces, positive weights at zeros are bounded away from zero: a sequence to the contrary would converge along a subsequence to a strict safe zero, excluded by local constancy. Finally a smooth potential satisfying $V(\widehat Y)\le V(w)-H$ would have $DV(w)(R'-w)\le-1$ on each binding side by the short rays. For the chosen state and move, $R'$ is constant along that side, has the binding coordinate equal to its threshold, and lies strictly inside $K$. These are the descent and tangency hypotheses of the [first-loss argument](uniform-subgame-perfection-isolated-safe.md#4-the-first-loss-of-a-strict-equilibrium). It excludes the potential. In the absence of any safe profile the same contradiction already follows at a minimum on $K$ by the total degree.

The translated-list argument consequently gives, for every $r,J>0$, a finite cyclic list of excursions with summed weight at least one. Each input and output is translated by a common vector of sup norm at most $r$ for that arrow. The total distance from the translated inputs to the following translated outputs, including the wrap in chronological order, is at most $J$. The weights used here are the actual exit probabilities from $s_*$ under the stationary products. No bound on the duration of a list in physical dates is needed.

## 2. Local scores and the cost of an excursion

For either kind of arrow let $\widehat Q_{s,j}(a_j)$ be the expected true prize on immediate absorption or the next auxiliary quote on survival, with timeout $w$ at the anchor. Define
$$
          Z_{s,j}(a_j)=\widehat Q_{s,j}(a_j)-\widehat y_{s,j}.
$$
The score depends on the recorded action of $j$ and the prescribed rival distributions. Let $q_s$ be the prescribed probability of immediate absorption at $s$. Then
$$
\begin{aligned}
 Z_{s,j}(a_j)&\le 2\delta &&\text{for every action},\\
 |Z_{s,j}(a_j)|&\le\delta &&\text{on the prescribed support},\\
 |\mathbb E_{x_{s,j}}Z_{s,j}|&\le(\delta/\rho) q_s,\qquad
 &\mathbb E_{x_{s,j}} Z_{s,j}^2&\le4M\delta H_s .                 \tag{1}
\end{aligned}
$$
At a perturbed zero the true one-step recursion centers the score. The best-response inequalities for the bonuses give the upper bound $\delta$, two-sided on the support. On a short ray player $i$ has constant continuation $w_i$. Its supported scores vanish except possibly on the designated alternative, whose score is the bonus difference and has magnitude at most $\delta$. Every alternative has score at most $\delta$ by the comparison at $d$. The conditional mean is bounded in magnitude by $\delta\xi$ at the designated state and vanishes elsewhere, proving the stated mean bound. All other players have pure prescribed actions with zero score. Relative to the safe profile their override payoffs change by at most $2M\xi+2MD_0\xi$, from the product change and the shift of continuation. The quote also changes by at most $2MD_0\xi$. Thus their override scores are at most $\delta+2M\xi+4MD_0\xi\le2\delta$.

For the last inequality in (1), write $H_s(a_j)$ for the exit probability if $j$ uses $a_j$ now and then complies. The distance of the row payoff from $w_j$ is at most $2M H_s(a_j)$: the immediate prize is true and any later exit has its possibly modified prize, all in $K$. Also $|\widehat y_{s,j}-w_j|\le2M H_s$. Averaging absolute scores gives at most $4M H_s$, so the support bound proves the second moment inequality.

For a prescribed excursion beginning at any $s$ let $N_t$ count the visits to $t$ on which actions are taken. The following estimate allows hazards elsewhere in the excursion to enter a current score:
$$
           \mathbb E_s\sum_{t\in S}N_t H_t\le |S|D_0 H_s .          \tag{2}
$$
Indeed, if $p_t$ is the probability of visiting $t$ for such an action, then $\mathbb E_s N_t\le p_tD_0$ by conditioning at the first visit. By stationarity until the return, $p_t H_t$ is the probability of visiting $t$ and then exiting within this excursion, which is at most $H_s$. This includes the anchor, where an action can occur only as the initial date. Summing proves (2). The factor $D_0$ controls arbitrary loops under the chosen product without a likelihood-ratio comparison of different players' paths.

## 3. Calendars and alarms

Take lists at errors tending to zero. By the [Hausdorff subsequence argument](uniform-subgame-perfection-positive-absorption.md#3-matching-continuation-values-after-alarms), index them so that $\delta_k\le2^{-4k}$, $r_k,J_k\le2^{-k}$, their finite sets of translated anchor outputs are within $2^{-k}$ of a common compact set, and their first translated anchor outputs are within $2^{-k}$ of a common vector. Further require the first arrow's translated internal quotes to converge at every live state, by finite-dimensional compactness. Denote their limits by $v^*(s)$.

Start at any original state with the first arrow of a sufficiently late list $k_0$. Use its internal quote at that state. At the anchor this is its output. At any other state use the excursion rule until the first arrival at the anchor. Compute the translated internal quote by adding the arrow's translation at every state, including the timeout on return. Each player has a reflected balance, initially zero, and there is an epoch index $n$, initially $k_0$. On a date with no pending alarm update each balance from its player's observed score by
$$
                   L'_j=\max(0,L_j+Z_{s,j}(a_j)).
$$
If any updated balance exceeds $B_n=2^{-n}$, mark an alarm. Keep the current stationary product assignment to the end of that excursion. Ignore balance updates during the remaining dates of an excursion with a pending alarm. On survival to the anchor use the following rules.

* With no alarm go to the next phase, moving to the first phase of list $k+1$ at the end of list $k$. Keep the balances and epoch index.
* With an alarm reset the balances, increase $n$ by one and use a phase of list $k+1$ whose translated anchor output is closest to the next cyclic output of list $k$. This includes an alarm on the last date of the excursion.

This specifies the actions from every feasible record. In particular at an inherited history with an alarm already pending the same product continues until the return or absorption. Each list is used at most once, and the current list index is at least $n$. The sum on any path of the distances from translated timeouts to the new anchor quotes at actual returns is at most
$$
               E_{k_0}=\sum_{k\ge k_0}(J_k+2^{-k}+2^{-k-1}) .
               \tag{3}
$$
Each list spends at most its total cyclic join cost and changes the successor output at most once. For a usual wrap use closeness of first outputs. For an alarm use Hausdorff closeness of the sets of outputs.

### Honest absorption

From a fresh epoch stop monitoring at the first crossing or absorption, counting its date, and set subsequent score increments to zero. Let $\mu_{j,l}$ be the conditional honest mean of the monitored score at date $l$. Then
$$
      \mathbb E\sum_l|\mu_{j,l}|\le 2^{-4n}/\rho,\qquad
      \mathbb E\sum_l Z_{j,l}^2\le4M |S|D_0\,2^{-4n}.
      \tag{4}
$$
The mean estimate counts disjoint exits. For the second estimate include the whole final excursion if a crossing occurs during it. Conditionally at every excursion entry before stopping, its stationary continuation is used all the way to the end, even after a crossing. Apply (1) and (2) there. The probabilities of exiting in the excursions thus entered sum to at most one, including a possible partial first excursion. This proves (4) by summing the conditional bounds.

The centered partial sums are a martingale with uniformly bounded second moments as in (4). A reflected balance from zero is bounded by twice the largest absolute centered partial sum plus the sum of absolute conditional means. The squared martingale maximal inequality and Markov's inequality, followed by increasing the deadline, therefore give crossing probability at most
$$
         64M |S|D_0\,2^{-4n}/B_n^2+2\,2^{-4n}/(\rho B_n)
$$
per player. Choose $k_0$ so a fresh epoch has conditional probability at most $1/2$ of any crossing. Then infinitely many alarms have probability zero, also from inherited histories since after the first alarm and return the epoch is fresh.

After any fixed history the event of eternal survival with no further alarm has probability zero. Each excursion ends almost surely by the return bound. Each complete future list, if followed without alarms, has survival probability at most $\prod_{\rm phases}(1-H)\le\exp(-1)$, counting joint survival and absence of alarms. This follows by conditioning at each return, where the next state is the anchor itself. The bound iterates through the lists. Apply it at every possible last alarm and at the initial history. Honest absorption follows from every live history.

### Arbitrary policies and every deadline

At any live date, given the history and $j$'s action, the conditional expected change from the translated internal quote to the realized prize or the next translated quote is the observed score, minus the current translation in coordinate $j$ times the row's immediate hazard, plus the expected join difference on a surviving return. Inside an excursion the translation is fixed. At a return the change can depend on all observed actions, and is charged by (3). The expected total translation cost to any deadline is at most $\sup_{k\ge k_0} r_k$, by disjointness of immediate exits under the policy.

In any part of epoch $n$ before and including a first crossing, a deadline or exit, the pathwise sum of monitored scores of a deviator is at most $B_n+2\,2^{-4n}$ by the reflected update. This holds for an arbitrary inherited balance below the threshold, including when another player causes the crossing. On the remaining dates after a crossing the expected additional sum is at most $2D_0\,2^{-4n}$ by the all-action bound in (1) and the uniform expected remaining excursion length. The same estimate applies from a history with a pending alarm. There is at most one such remainder per epoch. Thus the expected total score through every deadline under every unilateral policy is bounded above by
$$
            \sum_{n\ge k_0}\big(B_n+2(1+D_0)2^{-4n}\big).         \tag{5}
$$
Under compliance use the mean estimate of (1) on all dates, including pending alarms. The sum of the absolute conditional means costs at most $\sup_{k\ge k_0}\delta_k/\rho$ in expectation.

Telescope the quote changes from any fixed live history. Every surviving quote is at least $-\sup_{k\ge k_0}(\nu_k+r_k)$ in each coordinate. Thus the expected prize credited on exits through any deadline, with zero on survival, is at most the starting quote plus (3), (5), $\sup r_k$ and $\sup(\nu_k+r_k)$ on this tail. The physical average is bounded above by the credited prize pathwise, since live rewards vanish and prizes are nonnegative. Under compliance the surviving term vanishes in expectation as the horizon grows by almost sure absorption and boundedness. The expected prize differs from the initial quote by at most (3) plus $\sup r_k+\sup\delta_k/\rho$. Honest physical averages converge to this expectation by bounded convergence.

All error bounds tend to zero with $k_0$. The fixed vector of root targets is $v^*(s)$ on live starts and the actual payoffs on permanent starts. Choose $k_0$ sufficiently large for the tolerance, then use honest convergence to choose a cutoff at each history and one common cutoff over the finitely many initial states. The upper comparison holds for every finite horizon and every behavioral continuation, including horizon-dependent choices that change the return law or avoid absorption. This proves the theorem. $\square$

## 4. Several recurrent classes and transfers in both directions

**Composition theorem.** Keep the finite nonnegative recursive game, allowing arbitrary live transitions. For each deterministic stationary choice of one joint action at every state, take its closed irreducible classes consisting of live states. Suppose any two sets in this family, even from different choices, are identical or disjoint. Then the unrestricted target holds.

Make each distinct live class a module and each remaining live state a singleton module. In a local game for a module $C$, a transfer to any other live module counts as an exit and earns an assigned prize at the actual successor. No nonempty proper subset of $C$ admits a safe tuple at each of its states keeping it closed. Otherwise extend such a choice arbitrarily to a deterministic stationary joint policy. It has a live recurrent class inside that subset, contradicting the hypothesis. Hence the theorem just proved applies to each local game with any bounded nonnegative table of transfer prizes.

**Bounding the number of transfers.** There is a finite constant $K_0$ such that, after any history and under any joint policy, the expected total number of future transfers is at most $K_0$. In the finite control problem allowing the choice of the joint action, pay one on an intermodule live transition and zero otherwise. Every stationary deterministic policy has finite expected total reward from every state. Its recurrent classes have no transfers and the expected time to reach a recurrent class is finite, by the finite-state geometric hitting bound. Take $K_0$ to be the maximum of these expectations over the finitely many policies and states. To see the bound for all policies, discount the transfer count by any factor $\beta\in(0,1)$. The finite Bellman contraction admits a maximizing deterministic stationary policy by choosing a maximizing action in each row. Its discounted count is at most $K_0$. Every joint policy has the same upper bound, so monotone convergence as $\beta\uparrow1$ proves the assertion. This argument allows a transfer to lead back to a previously visited module.

**Continuation values for every transfer count.** In a local game, evaluate an infinite play by the first exit prize, or zero if there is no exit. For each fixed profile and deviation the expected average converges to this expected evaluation by bounded convergence. Thus at every history the local theorem gives the terminal unilateral bound within the requested error: fix a policy, pass to the limit in the finite-horizon inequalities, then take the supremum. At module starts the honest expected evaluation approximates the local target. Also the proof constructed local profiles that under compliance either exit almost surely from every live history or use the initial safe stationary case.

For an integer $m$ assign table $v_m^{(m)}=0$ on live states. Work backward over $k=m-1,\ldots,0$. At step $k$ use transfer prizes $v_{k+1}^{(m)}$ in every module, keeping the true permanent prizes. Take for $v_k^{(m)}$ one local target vector on each module. All these vectors lie in the same bounded nonnegative box by the evaluation just described. Extract a diagonal subsequence with $v_k^{(m)}\to v_k$ for every fixed $k$ as $m\to\infty$.

Fix $\eta>0$. At each layer $k$ choose a local profile in each module for transfer prices $v_{k+1}$ with honest expected evaluation within $\eta$ of $v_k$ at every local start and terminal unilateral regret at most $\eta$ at **every** local history. Indeed take a sufficiently late finite-depth table for this fixed $k$ and use its local profile at error $\eta/4$, with both table errors at most $\eta/4$. Replacing the prize table changes the evaluation under any policy by at most $\eta/4$, since there is only one first transfer. The prescription is copied on the same public records within the module. The choices for different layers need no common rate of convergence.

**Assembly.** At the actual $k$-th transfer start the profile of layer $k$ at its actual state, starting with layer zero. At any inherited history $h$ let $U(h)$ denote the honest expected local evaluation in the current continuation with the prescribed transfer table. At a transfer the incoming local value differs from the outgoing table price by at most $\eta$. Thus the true expected terminal payoff from $h$ is within $K_0\eta$ of $U(h)$ under compliance. Under a unilateral continuation its own expected terminal payoff is at most
$$
                U_i(h)+(1+2K_0)\eta .
$$
Indeed each visited local game costs at most $\eta$ in the upper test and each join at most $\eta$ in the replacement. The expected counts are at most $1+K_0$ and $K_0$. Under compliance only the joins cost anything. Formally condition on the entry records through the first $m$ future transfers and at the last cut use the incoming honest local value. The remaining bounded replacement vanishes as $m\to\infty$ because the probability of at least $m$ transfers is at most $K_0/m$. On an infinite stay inside a module the local evaluation already uses zero.

The expected honest root payoff is within $(1+K_0)\eta$ of the fixed table $v_0$, and the terminal regret from any history is at most $(1+3K_0)\eta$. Extend any finite-horizon deviation to an infinite policy. Its physical average is bounded above by the resulting terminal prize, with zero on perpetual live play. The honest expected averages converge to the honest expected prize at every history. Choosing $\eta$ small and then the corresponding cutoffs gives the conclusion. $\square$

## 5. Live rewards and state-dependent baselines

Here is a version of the composition theorem with arbitrary bounded live rewards $g_i(s,a)$, including on exit dates. Use the same modules. Assign each module $C$ a vector $c(C)$ such that

* At every possible transfer from $C$ to $C'$ one has $c(C')\ge c(C)$ coordinatewise. Every permanent prize attainable from $C$ is at least $c(C)$.
* For each player $i$ there is a real function $b_i$ on the live states with
  $$
   g_i(s,a)-c_i(C)\le b_i(s)-\sum_{t\in S}P(t\mid s,a)b_i(t)
                      \quad(s\in C,\ \text{all }a),             \tag{6}
  $$
  where the sum excludes permanent states.
* If a module has a safe stationary pure profile with no unilateral move permitting an exit from the module, at least one such profile has invariant mean reward vector $c(C)$. Use that profile in the initial safe case. Its kernel on $C$ is irreducible by the absence of a proper safe closed subset.

Then the same conclusion holds. In the local theorem use a virtual zero live flow and subtract $c(C)$ from all exit prizes. Add it back to the resulting target, so a perpetual local stay is now evaluated at $c(C)$. Start the finite-depth recursion with $v_m^{(m)}(s)=c(C)$ on $C$. The first assumption ensures nonnegative local shifted prizes at each step by backward induction, since the new target is at least the local baseline. The tables remain bounded between the smallest baseline and the largest baseline or prize in each coordinate. The terminal comparisons, diagonal construction and assembly apply unchanged with this convention. Almost surely only finitely many transfers occur under any policies. Let $W$ denote the permanent prize or, on perpetual live play, the baseline of the last module.

Under compliance the physical averages converge almost surely to $W$. From every entry or inherited record an exiting local profile stays forever with probability zero. Take the union over the countably many possible such entries. On a perpetual stay under the safe stationary case, the finite irreducible chain has almost sure average equal to its invariant reward vector by the ergodic theorem. This proves the assertion and boundedness gives convergence of expectations.

Under any policy extend play beyond the test deadline $N$. Every live date's baseline is at most $W$ on that path by the first assumption. Count the remaining reward on live dates using (6), extending $b_i$ by zero at permanent states. Telescoping the conditional inequalities through $N$ bounds the expected sum of live rewards in excess of their baselines by $2\|b_i\|_\infty$. Permanent dates pay $W$. Thus the expected average is at most $\mathbb E W_i+2\|b_i\|_\infty/N$, which suffices for all the same root and continuation comparisons.

The bias test (6) is equivalent to requiring that every deterministic stationary live recurrent class have invariant mean at most its module's baseline for that player. Necessity follows by averaging. For sufficiency, infeasibility of (6) would by the finite linear alternative give a nonzero nonnegative flow on live state-action pairs balancing its live successor masses and having positive total excess reward. Normalize its mass to one. All used rows stay live by total balance. Maximize total excess over these balanced flows and choose an extreme maximizer. It has one action per positive-mass state. Indeed on $k$ such states no used row can leave, so balance has rank at most $k-1$ and normalization adds one. More than $k$ positive entries would allow a two-sided perturbation. Extend the resulting choice arbitrarily to all states. Some recurrent class then has positive mean excess, a contradiction.

## 6. Overlapping classes with a common return state

**Theorem.** In the nonnegative recursive game suppose there is a state $s_*$ satisfying the following conditions.

1. Every live recurrent class of every deterministic stationary joint policy contains $s_*$.
2. Whenever $D$ is such a class for a policy $d$, at any $s\in D$ every unilateral alternative $(a_i,d_{s,-i})$ has all its **live** successors in $D$. It can have any probability of permanent absorption.

Then the unrestricted target holds. In particular, different recurrent classes containing $s_*$ need not be equal. For example, at $s_*$ two players can use $(A,A)$ to stay there or $(B,B)$ to go to a second live state returning deterministically to $s_*$. Both mismatches absorb with arbitrary nonnegative prizes. The two live classes $\{s_*\}$ and $\{s_*,t\}$ satisfy both conditions.

The first condition still gives the uniform return bound in Section 1. Indeed a nonempty safe closed subset omitting the anchor would give a deterministic stationary policy with a live recurrent class there. The second condition will allow a family of auxiliary equilibria at the states outside a zero-hazard excursion to be counted as a single zero of degree one.

**A protected safe class.** Consider each pair $(D,d)$ formed by a live recurrent class and the restriction of its generating pure stationary policy to $D$. If one such pair has only safe unilateral alternatives throughout $D$, use $d$ there forever. The second condition keeps all unilateral continuations in $D$. Outside $D$ prescribe a stationary product equilibrium up to absorption or entry into $D$, with terminal value zero on entry. This exists by the same continuous fixed point map as in Section 1 with zero bonuses: the time to absorption or $D$ is bounded in expectation uniformly over all policies by the anchor bound. The one-step comparisons telescope to the stopping time by this uniform tail and boundedness. Thus the expected terminal comparison holds at every history, with zero for a perpetual stay in $D$. Nonnegative recursive rewards give the desired average comparisons by the argument of Section 3. This also handles a history that has left $D$ through several players' unsupported actions.

Henceforth assume every pair $(D,d)$ has an active player at some state in $D$, and use the bonuses and the full stationary product map from Section 1. If there are no live classes, the zero-hazard case below is impossible and the positive-weight degree contradiction applies directly.

**Reachability at zero weight.** At a zero with $H=0$ let $C$ be the set reached from the anchor at action dates before the excursion ends. Every tuple supported at any state of $C$ is safe and all its successors belong to $C$, including the anchor on return. Choose one supported pure tuple at each state of $C$ and fix arbitrary pure choices elsewhere. There is a live recurrent class $D\subseteq C$, necessarily containing the anchor and unique by the first condition.

Change one player's choice at one state of $C$ to another supported action. By independence the resulting tuple there is supported, hence safe. The old $D$ remains closed by the second condition, so the new recurrent class is contained in $D$. Apply the same argument to the reverse change from the new policy. This gives equality of the classes. Any two supported pure selections on $C$ are connected by finitely many such changes. Every supported tuple on $D$ can occur in one of these selections and therefore keeps the next state in $D$. Since the anchor is in $D$, this proves $C=D$. It follows that all quotes on $D$ equal $w$ and the products there are pure by the distinct bonuses.

**The degree of a safe family.** Retain a pair $(D,d)$ if its prescribed actions beat all other safe unilateral alternatives in bonus throughout $D$. Define its active players, thresholds and faces just as in Section 1, taking the maximum only over $s\in D$. At the pure choices $d$ in $D$, every unilateral one-step payoff there depends only on $w$, the immediate prize and the hazard. This uses the second condition even on the failure of a positive-hazard move. Consequently the profile on $D$ is a best response precisely on the same kind of threshold box, strictly so away from its binding faces. Off $D$ the coordinates must solve their own projected fixed point equations. The latter have a solution for every such input by compactness, continuity and the fixed point theorem with the $D$ coordinates fixed. These choices produce exactly the zero-weight zeros.

For a strict input the entire group of zeros with those $D$ coordinates has degree one. Indeed at $d$ the $D$ coordinates of the projected map are locally constant, uniformly over the compact product of all outside coordinates. The uniformity follows from strictness, the independence of the row comparisons there from the outside choices, and continuity. Take an open neighborhood of $d$ in its ambient coordinates small enough for this constancy, times an open bounded box strictly containing the outside product. Homotope the outside coordinates of the subtracted map to a constant in their product, keeping the $D$ coordinates fixed. No zero can reach the boundary, since its $D$ coordinates must equal $d$ and its remaining coordinates stay in the outside product. The final zero has degree one. This also treats the case of no outside coordinates.

Different pairs give disjoint groups. In fact the products on the excursion from the anchor determine its reachable set and the pure actions there. The same argument shows that the compact cylinders specifying different $(D,d)$ cannot intersect: following their prescribed actions from the common anchor would reach both irreducible sets and would stay in each. There are finitely many such pairs. In particular a sequence of positive-weight zeros cannot approach any strict group.

**Departures and internal quotes.** On a binding side use the short ray in $D$ from Section 1. The second condition keeps every live successor of its prescribed tuples in $D$. Use the modified quotes there, with the designated coordinate equal to its timeout. On the remaining states take an unperturbed stationary product equilibrium up to arrival in $D$ or absorption. Pay the modified quote at the state of arrival in $D$, except that arrival at the anchor pays $w$. The same uniform tail gives existence and continuity of the payoff recursion for this outside fixed point problem. Use its honest values as the outside quotes.

The arrow's anchor output has exactly the previous tangent formula. The score tests inside $D$ hold under the prescribed product. For a pure override by another player at the mixing state, the combination of that override and the rare alternative of the designated player can lead outside $D$. Its effect on the row value is still bounded by $2M\xi$ in the product-change estimate: only the event of the rare alternative is involved, and all quotes are in $K$. With the original pure rivals the override stays in $D$ on survival, so the remaining continuation correction is at most $2MD_0\xi$. At outside states every supported score is zero and all others are nonpositive. The bound on the distance of the quote from the timeout uses at most $2M$ times the probability of exit before return, since even when entering $D$ it evaluates the same possibly modified eventual prize. Thus (1) and (2) hold throughout.

In the first-loss argument, count the strict groups indexed by $(D,d)$ in place of the strict points. At any minimum away from the faces their disjoint degrees add, each contributing one. A positive-weight zero approaching zero weight can lose separation only at a binding face by the uniform isolation just proved. The boxes and tangent directions give the same two path constructions. These are precisely the uses of strict isolation and the local count in the [degree argument](uniform-subgame-perfection-positive-absorption.md#2-degree-and-recurrent-lists). Sections 2 and 3 now apply, including from states outside the reachable class of a chosen ray. This proves the theorem. $\square$

One may also use this extension separately in modules. Require that every deterministic stationary live recurrent class lie in one module, and that within each module, counting a transfer as an exit, the two conditions above hold with its own anchor. The transfer-count argument of Section 4 uses only the first of these module requirements. In Section 5 the safe-case condition then requires, whenever a protected pair with only safe unilateral alternatives is available, that one such pair have invariant mean equal to the module baseline. From outside that pair's class, play until absorption, transfer or entry into the protected class. The uniform tail and the same ergodic argument give the honest convergence used there.

## 7. Unilateral excursions outside a recurrent class

Keep the common anchor in Section 6. The second condition there can be weakened as follows. For each pair $(D,d)$, state $s\in D$, player $i$ and action $a_i$, evaluate the move $(a_i,d_{s,-i})$ and continue until absorption or the next arrival in $D$, whichever comes first. Allow any stationary product assignment on $S\setminus D$. Require that the probability $q$ of absorption in this experiment and the expected receipt of $i$ on absorption, with zero on a return to $D$, be independent of that assignment. When $q>0$ write $m_i$ for the conditional own prize. Other players' conditional prizes can depend on the assignment. The condition allows arbitrary safe detours from which every policy returns to $D$ before absorption. It also allows detours with fixed absorption probabilities and fixed own mean prizes even when the state of reentry depends on the policy.

**Claim.** The conclusion of Section 6 holds with this replacement. In the proof use effective hazards $q$ and own prizes $m_i$ in all tests of the pure profiles on $D$. If all unilateral effective hazards at one pair vanish, the protected case still works. Indeed even a fully supported stationary product outside $D$ gives zero chance of absorption before reentry following any one departure. Any finite path of positive probability to such an absorption under any continuation would also have positive probability under that product. Thus no unilateral policy can cause absorption from that pair.

At a zero of weight zero let $C$ be the states reached at action dates from the anchor. All their supported tuples are safe and stay in $C$, with return to the anchor counted as staying in $C$. Therefore all their quotes are $w$, all supported actions have true row payoff $w_i$, and the bonuses already imply purity at every state of $C$. From every state of $C$ the anchor is reached almost surely under these choices by the uniform return bound. Conversely every state of $C$ is reachable from the anchor by definition. Thus $C$ itself is a live recurrent class for a pure assignment extended arbitrarily elsewhere. This obtains the class without using unilateral closure.

At a pure pair $(D,d)$, the true row value for the owner of the tested alternative is
$$
                  q m_i+(1-q)w_i
$$
with the first term zero when $q=0$. Indeed upon return all the pure class quotes are $w$. Use the least strictly positive effective hazard $\rho_*$ among the finitely many tests, take $\delta<\rho_*/4$, and use $\nu=2\delta/\rho_*$. If there is no pair, take $\rho_*=1$ and no safe boxes are needed. Keep only pairs strictly preferred in bonus to every other effective zero-hazard alternative. For each active player form the threshold as in Section 1 with $m_i,q$ in place of the immediate prize and hazard. The row comparisons at $d$ are again independent of all outside choices. This proves the same box description, strict isolation and degree one for each strict group.

**Short rays.** At a binding input choose a maximizing effective move at a state $s_0$ and mix it with probability $\xi$ as before. Call each use of this move a trial, ending upon absorption or the next arrival in $D$. From $D$ only a trial can lead to absorption. Fix temporarily a stationary outside assignment $x_E$. Each trial has the same conditional probability $q>0$ of success and the same conditional prize vector $R(x_E)$ on success, with $R_i(x_E)=m_i$. Define $R'(x_E)$ by replacing this last coordinate by $w_i$. Use the quotes
$$
             \widehat y_s=w+H_s(R'(x_E)-w)\qquad(s\in D).
$$
This formula follows by conditioning on each successive trial. On its success substitute $w_i$ for the owner's receipt. The chance $H_s$ is the actual probability of absorption anywhere before the excursion returns to the anchor. In particular $H_s\le D_0\xi$ for $s\in D$ and $H_{s_0}\ge\xi q$. The positive path to $s_0$ before returning to the anchor still gives $H>0$.

For an outside state use the **true** payoff until absorption or arrival in $D$, with the displayed quotes at entry and $w$ upon arrival at the anchor. Use this same rule at every outside history, including after a trial has begun. The owner's correction is thus charged on the initiating action when comparing quotes. These assignments of quotes are continuous in $x_E$ by uniform truncation of the excursions and the trials, with $q$ fixed positive. Choose $x_E$ by the unperturbed fixed point map for the outside coordinates, computing the displayed class quotes for each candidate $x_E$ before evaluating its outside rows. Continuity gives a fixed point. The true one-step scores at outside states are then nonpositive, with equality on the prescribed support.

For the owner, each unilateral row within $D$ gives its effective payoff with timeout $w_i$ on reentry. This holds because the outside quotes evaluate the entire trip to reentry using the true prize. Thus the only possibly nonzero supported score there is $q(m_i-w_i)$ on the binding move, equal to the bonus difference. Every other player has zero supported score. With the old pure rivals, an override by another player has payoff differing from its old effective payoff by at most $2MD_0\xi$, since this bounds the change of the quote at every reentry. The rival mixture adds at most $2M\xi$ and the shift of the current quote costs at most $2MD_0\xi$. These are exactly the all-row and support bounds in (1).

Each quote is within $2M H_s$ of its timeout, using the formula in $D$ and conditioning on absorption or reentry elsewhere. The row version with $H_s(a_j)$ follows by conditioning on the first step. Thus the second moment estimate and (2) still apply. For the mean estimate use instead
$$
                |\mathbb E Z_{s,j}|\le(\delta/\rho_*)H_s .
$$
Indeed only the designated owner at $s_0$ can have a nonzero mean, of magnitude at most $\delta\xi$. By (2) this replaces the factor $1/\rho$ in the honest mean bounds of Section 3 by $|S|D_0/\rho_*$. To sum over all dates including pending alarms, condition at each excursion entry as in (4), now without stopping at the first alarm. Each entered excursion is still played to its end and its exit event is disjoint from those of the others.

Finally, for each fixed binding input and chosen move, let $\xi$ tend to zero along a subsequence for which $R'(x_E)$ converges. The potential inequality gives the directional derivative bound for the limiting direction, still with the binding coordinate fixed at its threshold and all prize coordinates strictly inside $K$. The [two local path constructions](uniform-subgame-perfection-isolated-safe.md#3-moving-paths-near-several-threshold-sets) use only such a direction at each wall point. The resulting strict derivative inequality extends to a neighborhood with that direction fixed by continuity of the derivative. No continuous choice of the outside equilibrium is required. This verifies the remaining degree hypothesis and completes the extension. $\square$

## 8. Only the best effective own prize needs to be fixed

There is a more flexible version of Section 7. For the unilateral experiment there, index a player's alternatives by $a=(s,a_i)$ and write $q_a(x_E)$ for the probability of absorption and $G_a(x_E)$ for the expected own receipt on absorption, counting zero on reentry. These functions are continuous on the compact set of outside stationary products by the return bound. For $q_a>0$ the conditional prize is $G_a/q_a$.

**Theorem.** Keep the common anchor. It suffices that at each pure pair $(D,d)$ the following hold.

* For each unilateral alternative, either its effective hazard is identically zero or it is strictly positive at every outside product.
* For each player with some positive effective hazard, the maximum of the effective conditional own prizes over its positive-hazard alternatives is a constant $\ell_i^d$ independent of the outside product. The set of maximizing moves may vary with that product.

For example take the two recurrent classes in Section 6. Keep $(A,A)$ and $(B,B)$ as there. Let $(A,B)$ absorb at $(2,1)$, and let $(B,A)$ take play to a third state. There the second player chooses between absorption probabilities $1/3$ and $2/3$, with prize $(1,3)$ on success and a return to the anchor on failure. The third state belongs to no live recurrent class. At either class, a unilateral departure through the third state has an effective hazard depending on the outside product, with constant conditional prize. The two classes still overlap at the anchor.

In fact we allow some effective hazards to vanish at only part of the outside products, subject to the following qualifications. Fix a single strict action order for each state and player. Discard a pair $(D,d)$ if at some state an alternative with identically zero hazard outranks the prescribed action. At each remaining pair require every alternative with sometimes zero and sometimes positive hazard to rank below the prescribed action. For each player with a hazard positive somewhere require
$$
        G_a(x_E)\le \ell_i^d q_a(x_E)\quad\text{for all }a,x_E,
        \qquad
        \text{for each }x_E\text{ some }a\text{ attains equality
        with } q_a(x_E)\ge\gamma>0 .                         \tag{7}
$$
These qualifications hold in the first version for any strict orders, by finiteness and compactness. Decrease $\gamma$ if necessary so every everywhere-positive hazard at any pair is at least $\gamma$. Handle a pair with no hazard positive anywhere by the protected case of Section 7.

### Bonuses near a pure profile

Take base bonuses in $[0,\delta]$ respecting the fixed orders, and use the box $[-2\delta,M]^I$ for sufficiently small $\delta$. Use the unmodified true quotes in the stationary product map. At each pair $(D,d)$ consider the compact cylinder fixing the $D$ coordinates at $d$, with all outside products allowed. These cylinders are pairwise disjoint by the common anchor, as in Section 6. Choose disjoint neighborhoods on which all the actions of $d$ on $D$ have strictly positive marginal probabilities, and continuous cutoffs $\chi_d$ equal to one on the cylinder and zero off the neighborhood. Write the cutoff with the pair understood. In its neighborhood change each alternative's bonus on $D$ toward the prescribed action's base bonus by the fraction
$$
                  \chi_d(x)\min\{1,q_a(x_E)/\gamma\}.
$$
Use the prescribed action's own base bonus without change. Outside the neighborhoods use the base bonuses. These are continuous functions of the product, bounded in $[0,\delta]$. In the projected fixed point map evaluate the whole bonus vector at the candidate product before projection. This preserves continuity, total degree and the support comparisons used in (1).

At any zero of weight zero in such a neighborhood, every state of $D$ is reachable by paths of the pure $d$ actions. If any alternative on $D$ with $q_a(x_E)>0$ were supported, the joint event of that action against the $d$ rivals would have positive probability. Its excursion outside $D$ would then give positive probability of absorption before reentry, contrary to zero weight. Thus all supported bonuses at reachable states are the original distinct ones, both on $D$ and outside it. The same holds off the neighborhoods. Section 7's reachability proof again makes the reachable product pure and its states a recurrent class.

At a pure cylinder a discarded pair cannot be a zero, due to its higher-ranked alternative with identically zero hazard. At a remaining pair every alternative with $q_a<\gamma$ has a strictly smaller bonus than the prescribed one. Those with $q_a\ge\gamma$ have equal bonuses. The true gain against the pure rivals is $G_a-q_aw_i$. By (7) the safe pair is a zero on its $D$ coordinates exactly at $w_i\ge\ell_i^d$ for every active $i$, with strict comparisons off the binding faces, uniformly over outside assignments at any fixed strict input. This proves the required strict-group isolation and degree count.

### Simultaneous selection on a binding side

Fix a binding $i$ and a short-ray parameter $0<\xi\le\delta/[8M(D_0+1)]$. Introduce a probability vector $\pi$ over its alternatives $(s,a_i)$ on $D$. At each state $s$ give those alternatives probabilities $\xi\pi(s,a_i)$ and put the remainder on $d_{s,i}$. All rivals there use $d$. For any outside assignment $x_E$ and any $\pi$ compute the true excursion quotes, including the true outside rows. Seek an unperturbed outside equilibrium in the outside coordinates and a best response $\pi$ to the scores
$$
              G_a(x_E)-\ell_i^d q_a(x_E)-(\gamma-q_a(x_E))_+ .
$$
The product of the outside projection map and the projection of $\pi$ plus these scores is a continuous self-map of a finite product of simplexes. At a fixed point every supported trial attains equality in (7) with $q_a\ge\gamma$, since the maximum score is zero. The vector $\pi$ determines independent behavioral prescriptions at each state by the displayed probabilities. It requires no draw shared across states.

Every such trial has conditional own prize $w_i$. Consequently the true quotes on $D$ have $i$-coordinate $w_i$, by conditioning on each possible successful trial. The anchor output is $w+H(R'-w)$ with $R'$ the conditional mean prize given absorption in the whole excursion and $R'_i=w_i$. There is positive probability of a trial followed by absorption: follow a positive-probability pure path to a state of positive trial mass and use one of its supported alternatives. The probability $H_s$ from any $s\in D$ is at most $D_0\xi$ by counting trials, so $H\to0$. Along a subsequence $R'$ converges, furnishing the tangent descent direction as in Section 7.

The owner's alternatives throughout $D$ have true gain at most zero by (7), since reentry gives $w_i$. All its supported actions attain zero. For a rival $j$ in $D$, the comparison with the old pure rivals uses (7) at $w_j\ge\ell_j^d$ if active, and zero effective hazards otherwise. Its override payoff increases by at most $2MD_0\xi$ due to altered reentry quotes and another $2M\xi$ due to the changed product. Its current quote differs from $w_j$ by at most $2MD_0\xi$. Hence the all-row bound in (1) holds. Outside $D$ use the unperturbed best responses. **All** short-ray quotes here are true, so the mean scores vanish at every state and each rival's pure prescribed score in $D$ vanishes. The other arrows still have the true quotes and the bonus support bound. The same second-moment and calendar estimates prove the theorem. $\square$

For the modular use of Sections 7 and 8, impose the indicated effective-prize hypotheses for the transfer tables used in the local backward recursion. A sufficient condition is that they hold for every table of allowed transfer prizes. The destination of a transfer can depend on the outside policy, so the condition has to concern the actual assigned receipts as well as the exit probabilities.
