# Nonnegative recursive games with one live state

**Theorem (paper proof).** Consider a finite stochastic game with one live state, finitely many players and actions, independent behavioral choices, and public actions and transitions. On a live date the reward is zero. After the action tuple $a$ the game exits with probability $h(a)$ to a permanent nonnegative prize vector of conditional mean $R(a)$, and otherwise returns to the live state. The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds. At each accuracy one profile works after every feasible history, including histories of probability zero. The horizon cutoff at a continuation may depend on that history.

There is no restriction on the set of tuples with $h(a)=0$. A small bonus for each pure action makes all zero-hazard equilibria of an auxiliary game pure. We monitor the cumulative **true** payoff gains of the chosen actions. Upon an alarm we switch to a more accurate calendar at a phase with a nearby continuation value. Small second moments ensure eventual honest exit, and the alarm thresholds bound the gains of an arbitrary deviator over every finite prefix.

A [signed extension](#6-signed-prizes-and-live-rewards) allows arbitrary live rewards under a comparison between a safe action and an exit against the same mixed rivals.

## 1. Perturbed equilibria and short departures

Call a tuple safe if its hazard is zero. If some safe tuple has only safe unilateral alternatives, play that tuple forever at the live state. Every unilateral strategy gives zero from every live history. Otherwise some tuple has positive hazard. Write $\rho$ for the minimum positive pure hazard, and choose $M>1$ greater than all prizes by more than one.

Fix $0<\delta<\rho/4$, set $\nu=2\delta/\rho$ and use the timeout box $K=[-\nu,M]^I$ for the player set $I$. Give player $i$ distinct bonuses $b_i(a_i)\in[0,\delta]$ on its pure actions. For a timeout $w\in K$ the true payoff is the prize on exit and $w$ on survival. At product $x$ let $H(x)$ be its exit probability and $Y(w,x)$ its true expected payoff. Write $q_i(a_i,x_{-i})$ and $Q_i(a_i,w,x_{-i})$ for the corresponding row hazard and true row payoff.

An arrow has input $w$, product $x$, output $\widehat Y\in K$ and weight $H=H(x)$. First use every Nash product with row scores $Q_i+b_i$, with **true** output $\widehat Y=Y(w,x)$. A zero-hazard equilibrium must be pure. Indeed all supported actions of each player have true payoff $w_i$, so at most one can maximize the score with the distinct bonuses.

Keep just the safe tuples $d$ at which each chosen action beats all other safe unilateral alternatives in bonus. Call $i$ active at $d$ if some action against $d_{-i}$ has positive hazard. Each retained tuple has an active player by the initial case split. For these players set
$$
\ell_i^d=\max_{a_i:\,h(a_i,d_{-i})>0}
\left[R_i(a_i,d_{-i})+
\frac{b_i(a_i)-b_i(d_i)}{h(a_i,d_{-i})}\right].
$$
These thresholds lie strictly between $-\nu$ and $M$. The retained tuple is a Nash product exactly on $A_d=\{w\in K:w_i\ge\ell_i^d\text{ for every active }i\}$. It is strict off the part $F_d$ with at least one equality. These are all the zero-hazard equilibria.

At $w\in F_d$ and any binding $i$ take a maximizing action $a_i$ in the displayed formula. Add arrows in which only $i$ changes from $d$, mixing in $a_i$ with any probability $0<\xi\le\delta/(4M)$. Write $R'$ for $R(a_i,d_{-i})$ with coordinate $i$ replaced by $w_i$. Give these arrows output
$$
\widehat Y=w+H(R'-w),\qquad H=\xi h(a_i,d_{-i}).
$$
We call them short rays. The replacement makes the displacement tangent to the binding side. It changes the expected payoff by at most $\delta H/\rho$.

For each arrow define the observable score of a pure action by
$$
Z_i(a_i)=Q_i(a_i,w,x_{-i})-\widehat Y_i .
$$
It uses the prescribed rival distributions and the recorded action of $i$. For every arrow we have
$$
\begin{aligned}
Z_i(a_i)&\le 2\delta &&\text{on every row},\\
|Z_i(a_i)|&\le\delta &&\text{on the support of }x_i,\\
|\mathbb E_{x_i} Z_i|&\le \delta H/\rho,\qquad
&\mathbb E_{x_i} Z_i^2&\le4M\delta H .
\end{aligned} \tag{1}
$$
For a perturbed equilibrium subtract the average bonus from the maximizing score comparison, using equality on the support. On a short ray, the mixing player's two supported rows have scores $0$ and $b_i(d_i)-b_i(a_i)$, and all its rows have score at most $\delta$. Each rival's prescribed action has score zero. At $d$ its alternative rows gain at most $\delta$, and the mix changes their gain relative to the prescription by at most $4M\xi$. The mean bound follows from the output rule. Finally $|Q_i-w_i|\le2M q_i$ and $|\widehat Y_i-w_i|\le2MH$. Averaging gives $\mathbb E_{x_i}|Z_i|\le4MH$, which with the support bound proves the second moment estimate.

## 2. Degree and recurrent lists

We use the [first-loss argument](uniform-subgame-perfection-isolated-safe.md#2-degree-on-a-sublevel-component) for a finite family of threshold boxes. Here are the details of its application. Suppose a continuously differentiable function $V$ on the ambient space satisfied
$$
V(\widehat Y)\le V(w)-H \tag{2}
$$
on all the arrows. At every binding side, the short rays give $DV(w)(R'-w)\le-1$ by letting $\xi$ tend to zero.

For the degree use only the perturbed Nash products, with their true outputs. With $\Pi$ the projection onto the product of simplexes the fixed point map is $T_w(x)=\Pi(x+Q(w,x)+b)$. The zeros of $z-T_w(\Pi z)$ are precisely those products. The total degree on an open box containing the product in its interior is one by homotoping the subtracted map to a constant in the product. Each strict pure equilibrium has local degree one since the projected map is locally constant there, also for nearby inputs.

For a component $C$ of $O_a=\{w\in K:V(w)<a\}$ select at inputs in $C$ all zeros with output in $C$. By (2) all outputs are in $O_a$. Its components are relatively open, so the selected and complementary graphs are both relatively open and closed among the zeros over $C$. Compact separation and homotopy invariance give a single selected degree $D(C)$ on $C$. At a minimum $u$ of $V$ on $C$ all selected zeros have zero hazard by (2). The minimum exists by compactness and relative closedness in $O_a$, and the short rays exclude $u\in\Sigma=\bigcup_d F_d$. Thus $D(C)$ is the number of retained tuples strict at $u$.

Mark $C$ if a retained safe tuple strict at a minimizer fails to remain strict throughout $C$. All counts and losses of strictness below refer only to these retained safe tuples. The full box at a level above $\max_K V$ is marked, since its degree is one and every retained tuple has an active threshold. If there are no retained tuples the degree already gives a contradiction. No component is marked at the infimum $a_0$ of marked levels, since a compact path from the witnessing minimum to a loss of strictness would give a smaller marked level.

The [two path constructions](uniform-subgame-perfection-isolated-safe.md#3-moving-paths-near-several-threshold-sets) apply with the minimum slack taken only over players active at the given tuple. In the first construction a positive inward partial derivative at a binding side lets one lower that slack. Otherwise one clips the negative binding components of $R'-w$ to zero, preserving descent and tangency to the chosen binding side. At inherited box sides $R'-w$ points inward, since all coordinates of $R'$ lie strictly inside $[-\nu,M]$. This gives a fixed collar width $\alpha>0$ and a fixed drop from slack $\alpha$ to the boundary, along a path never exceeding the starting value. A minimizer strict for a tuple is outside its collar. The second construction uses a partition of unity on a neighborhood of compact $\Sigma$ to deform the box in short descending directions $R'-w$. It fixes component minima and gives a uniform drop on paths ending near $\Sigma$. Away from that neighborhood positive-hazard Nash products have hazard bounded away from zero by compactness and strict isolation of every possible safe limit.

Consequently, for a marked level sufficiently close above $a_0$, the path from its witnessing minimum $u$ to a loss can be stopped at slack $\alpha$, continued to the wall by the collar path and deformed, appending the reverse deformation at its endpoint. The resulting path stays in the marked component, all its inputs near $\Sigma$ lie in $O_{a_0}$, and all positive-hazard Nash outputs along it lie in $O_{a_0}$. The first loss of any tuple strict at $u$ thus occurs in a lower component $C_0$ of $O_{a_0}$. If $u\in C_0$ this contradicts unmarkedness there. Otherwise up to the infimum of entry times into $C_0$ the positive-hazard zeros with output in $C_0$ have constant degree zero. At $u$ this follows by minimality. Along the path the only possible loss of separation would be convergence to a safe zero on $\Sigma$, whose input equals its output and would already be in $C_0$. The entry boundary is off $\Sigma$, so the separation persists slightly past it. Just inside $C_0$ before the loss, $D(C_0)$ therefore equals the number of strict tuples there, including all those strict at $u$. Unmarkedness supplies $D(C_0)$ tuples strict throughout $C_0$, so all those present at entry persist. This contradicts the first loss and excludes (2). [First-loss proof](uniform-subgame-perfection-isolated-safe.md#4-the-first-loss-of-a-strict-equilibrium)

By the [translated-list and smoothing argument](uniform-subgame-perfection-safe-degree.md#from-the-contradiction-to-physical-calendars), for any radii $r,J>0$ there is a finite cyclic list of arrows in chronological order with total weight at least one. Each arrow's input and output are translated by a common vector $z$ of sup norm at most $r$. The sum of the sup distances from translated inputs to the following translated outputs, including the wrap, is at most $J$. The argument uses bounded endpoints and weights in $[0,1]$. A uniform bound on weight at small join cost would give a Lipschitz potential by penalizing joins, then a smooth potential (2) by averaging over translations. Unbounded lists give the cyclic return by cutting at successive units of weight and using compactness.

## 3. Matching continuation values after alarms

Take such lists along $\delta,r,J\downarrow0$. Use $v$ for a translated output and $u$ for the translated input at the same phase. The phase's join cost is $\|u-v^+\|_\infty$ where $v^+$ denotes the next translated output **cyclically within the same list**. The nonempty finite sets of translated outputs are all in a fixed compact box. By compactness for the Hausdorff metric and ordinary compactness for the first outputs, pass to a subsequence with sets $F_k$ and first outputs $a_k$ such that
$$
\delta_k\le 2^{-4k},\qquad r_k,J_k\le 2^{-k},\qquad
d_{\rm H}(F_k,F)\le 2^{-k},\qquad
\|a_k-v^*\|_\infty\le2^{-k}
\tag{3}
$$
for a nonempty compact set $F$ and a vector $v^*$. For example, Hausdorff compactness follows by taking finite nets of the ambient box at each mesh and diagonalizing the sets of occupied cells.

Start at the first phase of a sufficiently late list $k_0$. The strategy has a current list $k$, a phase within it, an integer $n\le k$ and a nonnegative balance $L_i$ for each player. Initially $k=n=k_0$ and all balances are zero. Set $B_n=2^{-n}$. On each live date prescribe the current product independently across players. After the actions form
$$
L'_i=\max(0,L_i+Z_i(a_i)).
$$
On survival use the following rules.

* If every $L'_i\le B_n$, carry the new balances and $n$ forward. Move one phase ahead, going to the first phase of list $k+1$ at the end of list $k$.
* If any $L'_i>B_n$, declare an alarm. Reset all balances to zero, increase $n$ by one and go to a phase of list $k+1$ whose translated output is closest to $v^+$ in sup norm. Use fixed tie breaks.

Thus every history determines the strategy, and the balances before a live date always satisfy $0\le L_i\le B_n$. Call a stretch with fixed $n$ an epoch. Its first list index is at least $n$. Every list is visited at most once, possibly from an interior phase or for only a prefix of the remaining phases.

Write $v_{\rm next}$ for the next translated output on survival. On any path from a live history the sum of all discrepancies $\|v_{\rm next}-u\|_\infty$ is at most
$$
E_{k_0}=\sum_{k\ge k_0}\big(J_k+2^{-k}+2^{-k-1}\big).
\tag{4}
$$
Indeed each list contributes at most its total cyclic join cost plus one change of successor. For an ordinary wrap the extra cost is at most $\|a_k-a_{k+1}\|_\infty$. On an alarm it is at most $d_{\rm H}(F_k,F_{k+1})$. Both have the bound in (4) by (3).

## 4. Honest exit from every history

Start at zero balances in an epoch $n$. Under honesty, stop the score process at the first alarm or exit, including that date's score, and put subsequent increments equal to zero. At each reached date $t$ let $H_t$ be the prescribed hazard and $\mu_{i,t}$ the conditional mean of the score given the preceding public history. Set both to zero after stopping. Then
$$
\mathbb E\sum_t H_t\le1,\qquad
\mathbb E\sum_t|\mu_{i,t}|\le 2^{-4n}/\rho .
$$
The first inequality counts disjoint exits. The second uses (1) and $k\ge n$. For the martingale $M_{i,t}$ of partial sums of the centered scores, orthogonality and (1) give
$$
\mathbb E M_{i,T}^2\le4M\,2^{-4n}
$$
at every finite $T$. The reflected balance through the stopping date equals the partial sum of the raw scores minus its running minimum, including the initial zero. Up to time $T$ it is at most $2\max_{t\le T}|M_{i,t}|+\sum_{t\le T}|\mu_{i,t}|$. The maximal inequality for the squared martingale and Markov's inequality therefore bound the probability of a threshold crossing by player $i$ at any time by
$$
64M\,2^{-4n}/B_n^2+2\,2^{-4n}/(\rho B_n).
$$
Here we first bound the probability through $T$ and then let $T$ increase. By the finite union bound, for $k_0$ large enough every fresh epoch has probability at most $1/2$ of an alarm before exit, conditionally on its initial history.

From an arbitrary live history the current balances may be close to the threshold. After the first alarm all subsequent epochs are fresh, so the probability of infinitely many alarms is zero by the conditional bound. With no further alarms, survival forever also has probability zero. Indeed along the prescribed no-alarm progression each future complete list has summed hazard at least one, and the probability of surviving and avoiding an alarm at any phase is at most $1-H_t$. This applies from the initial history and after every possible last alarm. Thus honest play exits almost surely from every live history.

## 5. Every finite-horizon deviation

Fix any starting live history and a unilateral policy of $i$, possibly chosen for a given horizon. At each reached date condition on the history and the actual action of $i$. The rivals still use the prescribed independent mixtures. With $P_i$ the actual prize on exit, the conditional expected change from $v_i$ to the prize or the next translated output is
$$
\mathbb E\left[
{\bf1}_{\rm exit}P_i+{\bf1}_{\rm survive}v_{{\rm next},i}-v_i
\,\middle|\,\text{history},a_i\right]
= Z_i(a_i)-z_i q_i(a_i,x_{-i})
 +\mathbb E\left[{\bf1}_{\rm survive}(v_{{\rm next},i}-u_i)
 \,\middle|\,\text{history},a_i\right].
\tag{5}
$$
This identity allows the choice of the next phase to depend on the actions. The translation charges through any deadline cost at most $\sup_{k\ge k_0}r_k$ in expectation by disjointness of exits under the policy. The last terms cost at most (4).

On every path, over any part of an epoch $n$ from the starting history until an alarm, exit or deadline, the sum of player $i$'s scores is at most $B_n+2\,2^{-4n}$. Indeed each update dominates the previous balance plus the score. The starting balance is nonnegative and the final update, even on the last date, overshoots $B_n$ by at most $2\delta_k$ by (1). The estimate applies also when another player triggers the alarm. Therefore the total score over every prefix is bounded above by
$$
\sum_{n\ge k_0}(B_n+2\,2^{-4n}).
\tag{6}
$$
Reflection is important here because an arbitrary starting history may follow an arbitrarily long string of negative scores.

Sum (5) until exit or the deadline. Every surviving translated output is at least $-\sup_{k\ge k_0}(\nu_k+r_k)$ in each coordinate. Thus the expected prize on exits through the deadline, counting zero on survival, is at most the starting translated output plus (4), (6), and $\sup r_k+\sup(\nu_k+r_k)$ over the same tail. All these errors tend to zero as $k_0$ increases. The physical average through the deadline is at most the credited prize pathwise because the live rewards are zero and the permanent prizes nonnegative.

Under honesty sum (5) on both sides using the mean in (1) instead of (6). The total expected absolute charge from the conditional means is at most $\sup_{k\ge k_0}\delta_k/\rho$ by disjoint exits. The expected surviving translated output vanishes as the deadline grows by step 4 and boundedness. The expected prize thus differs from the starting translated output by at most (4) plus $\sup r_k+\sup\delta_k/\rho$. Honest physical averages converge to that expected prize by bounded convergence.

Use $v^*$ from (3) as the fixed live target and the actual absorbing payoffs at absorbing starts. For any tolerance first choose $k_0$ so all tail errors and the initial target error are sufficiently small. Then use honest convergence at each history to choose its cutoff. The deviation bound holds for every deadline and every policy, so it also holds for the finite-horizon supremum. This proves the theorem. $\square$

## 6. Signed prizes and live rewards

**Extension.** Allow signed permanent prizes and an arbitrary live-date reward $g_i(a)$, including on the date of exit. For a player $i$ with at least two actions, a product $y$ of rival mixtures and a pure own action $a_i$, write $g_i(a_i,y)$ for the expected live reward. For a positive-hazard row write $\bar R_i(a_i,y)$ for the conditional mean prize on exit. Suppose for every such player, product and pure action,
$$
q_i(a_i,y)=0
\quad\Longrightarrow\quad
\exists b_i:\quad q_i(b_i,y)>0,\qquad
\bar R_i(b_i,y)\ge g_i(a_i,y). \tag{7}
$$
Then the unrestricted target holds. The comparison is made separately against each rival product. In the [isolated-safe case](uniform-subgame-perfection-isolated-safe.md), a zero-hazard row forces its rivals to be pure, so (7) specializes to the comparison at each safe tuple.

If nobody has a choice the unique profile gives convergent averages. Otherwise (7) excludes a safe tuple with only safe unilateral alternatives. Choose $M$ greater by more than one than the absolute values of all live rewards and prizes, and use $K=[-M,M]^I$. The thresholds still lie strictly inside their coordinate intervals. Steps 1–4 and the proof through (6) apply verbatim. In particular honest play exits almost surely, so its expected physical averages converge to the expected signed prize with the same error bound relative to the starting quote. We give the new deviation comparison.

Fix $\tau>0$. For some $c\in(0,1]$, common over the finitely many players with a choice, every row with $q_i(a_i,y)\le c$ admits $b_i$ with
$$
q_i(b_i,y)\ge c,\qquad
\bar R_i(b_i,y)\ge g_i(a_i,y)-\tau. \tag{8}
$$
Otherwise take a sequence with $c\downarrow0$ violating this claim and pass to fixed $i,a_i$ and a convergent subsequence of rivals. At the limit (7) supplies a positive-hazard row whose conditional prize is continuous nearby, contradicting the violations.

Fix a player $i$ with at least two actions, a starting history and a policy for $i$. Single-action players automatically satisfy the deviation comparison. On live date $t$ write $v_t$ for the current translated output in coordinate $i$, $a_t$ for the action actually chosen by $i$, $y_t$ for the prescribed rival product and $q_t=q_i(a_t,y_t)$. On survival let $d_t$ be the sup norm discrepancy in (4). Set $\lambda=\sup_{k\ge k_0}(2\delta_k+r_k)$ and $B=M+1$. For **every** pure row $b$ with hazard $q$ at $y_t$, on each realized survival we have
$$
q\bar R_i(b,y_t)+(1-q)v_{t+1}\le v_t+\lambda+d_t . \tag{9}
$$
The prize term is zero at $q=0$. Indeed apply the first inequality of (1) to $b$, translate both ends, then replace the translated input by the actual next output. This is a pointwise comparison to the common input, so it also covers an alarm caused by a different action.

Apply (9) to $a_t$. Then $(v_{t+1}-v_t)_+\le\lambda+d_t+2Bq_t$. The live dates ending in survival through horizon $N$ form a single initial interval. On that interval the sum of downward changes is at most the sum of upward changes plus $2B$ by telescoping. Since $\mathbb E\sum_{t\ {\rm live}}q_t\le1$ and (4) holds pathwise,
$$
\mathbb E\sum_{t\le N\ {\rm live,\ surviving}}(v_t-v_{t+1})_+
\le N\lambda+E_{k_0}+4B. \tag{10}
$$
On each such date with $q_t\le c$, apply (9) to the alternative in (8) and rearrange to get
$$
g_i(a_t,y_t)-v_t
\le \tau+\frac{\lambda+d_t+(v_t-v_{t+1})_+}{c}.
$$
The difference on any other live date is bounded above by $2B$. There is at most one exit date, and the expected number of dates with $q_t>c$ is at most $1/c$. Summing and using (10) yields
$$
\frac1N\mathbb E\sum_{t\le N\ {\rm live}}\big(g_i(a_t,y_t)-v_t\big)
\le \tau+\frac{2\lambda}{c}
+\frac{2E_{k_0}+4B}{cN}+\frac{2B(1+1/c)}N . \tag{11}
$$
The use of $g_i(a_t,y_t)$ here averages the actual reward conditional on reaching the date and choosing $a_t$, before the rival draws and transition. The split by survival bounds the resulting random variable on each path.

For each $t$ sum (5) through date $t-1$, using (4) and (6). This bounds the expectation of the prize on earlier exits or $v_t$ if still live by the starting translated output plus the same vanishing tail errors. Average these inequalities over $t=1,\ldots,N$ and add (11). The resulting left side is the expected physical average. First choose $\tau$ small, then the corresponding $c$, then $k_0$ large, then $N$ large. The upper bound is uniform over policies and starting histories. Honest convergence at each history and (3) at the original start give the target as in step 5. $\square$
