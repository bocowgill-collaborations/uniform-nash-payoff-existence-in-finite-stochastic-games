# Controlled returns, multiple exit actions and arbitrary failure transitions

**Theorem (paper proof).** The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds for the class below. A single cutoff works at all histories at each tolerance. Witnesses use only finite public memory. This includes any number of players, controlled safe transitions, several exit actions, and failed attempts that can change the state arbitrarily.

There are finitely many live states and permanent absorbing prizes. At every live state each player's actions partition into a nonempty set of **safe** actions and a possibly empty set of **attempts**. Joint safe play stays live. Every tuple with an attempt has probability at least $\rho>0$ of absorption. The conditional mean prize and the live successor law on failure may depend on the whole tuple. The game has arbitrary bounded stage rewards, including on the exit date. Every pure stationary joint safe policy is assumed to induce an irreducible live chain.

For each player with any attempts, normalize by subtracting from all its payoffs the maximum own conditional prize over all solo attempts, states and safe rival actions. Call these players active. Suppose each active player has a state and an attempt there paying it zero conditionally on success against **every** safe rival tuple. We call this a best attempt. Assume there is at least one active player. With none, the stationary bias proof in the [one-stopper note](uniform-subgame-perfection-one-stopper.md#simultaneous-selection) applies.

The main case has no special state or special player. Require for each active player $i$ at least one of the following.

* The maximum long-run mean of its normalized live reward under joint safe control is at most zero. Equivalently every stationary safe occupation measure has nonpositive mean.
* There is a fixed attempt of another player at some state paying $i$ a nonpositive conditional prize against every tuple of safe actions by the others, including arbitrary safe overrides of $i$.

In particular if the live rewards on safe play are nonpositive after normalization, these conditions hold with arbitrary rival prizes. With one safe action, a single live state and certain exit on attempts, the second condition is the [cheap rival singleton condition](uniform-subgame-perfection-quitting-chains.md#signed-binary-quitting-with-a-rival-who-can-supply-the-low-price-alone).

### Optional interrupters

One may exempt a set $D$ of active players from those two conditions, subject to the following additional hypotheses. Let $I$ be the other active players, called the core. Require $I\ne\varnothing$.

1. There is a live state $o$ with the same safe successor law $\mu$ for all safe tuples. At $o$ each $d\in D$ has a distinguished attempt that, against all safe rivals, succeeds surely and pays a fixed vector $R^d$ with $R^d_d=0$ and $R^d_j>0$ for every other active player $j$. If $j$ also attempts while all remaining players are safe, $j$'s conditional prize is at most zero.
2. For each $i\in I$ choose a best attempt whose conditional prize to every $d\in D$ is nonnegative against every safe rival tuple.

All other attempts of the interrupters, their own prizes on joint attempts, and the outcomes of simultaneous attempts away from this distinguished test are subject only to the basic assumptions. The success floor still applies. If $D$ is empty, choose an arbitrary live state $o$ and use the return convention below that allows control at $o$ as well.

## 1. One return interval

If $D=\varnothing$, start at $o$ and end on absorption or on the next visit to $o$ after at least one transition, just before acting there. If $D\ne\varnothing$, start before drawing from $\mu$ and end on absorption or just after a joint safe action at $o$. On the latter event the next state's conditional law is exactly $\mu$, given everything through that action. Pay a timeout vector $w$ at a surviving end. The comparison before drawing from $\mu$ is an expectation over an actual state transition. No extra draw is needed. From other initial states or within an interval follow the same end rule.

Two constants $T<\infty$ and $\kappa>0$ will be used throughout.

* Under **any** policies, even from any interior history, interval duration has a uniform geometric tail in blocks of fixed length and mean at most $T$.
* In a complete interval, suppose fixed stationary marginals of some players have probability $q$ of at least one attempt at a given state. Under arbitrary play of the others, absorption before the interval ends has probability at least $\kappa q$.

For the first assertion, every adaptive joint safe policy hits $o$ in a bounded number of dates with uniformly positive probability. Otherwise the decreasing finite sets of states from which a joint safe controller can avoid $o$ surely for $l$ transitions stabilize to a nonempty set disjoint from $o$ closed under some pure safe rows. This contradicts irreducibility. Allow one initial transition in the return convention and include the action at $o$ in the other convention. For the second assertion every state $s$ has a uniformly positive probability of a pre-action visit within a bounded number of dates before the safe interval ends. For $s=o$ this follows from the first argument or the initial state. For $s\ne o$, if the infimum of these finite-window probabilities were zero for every window, compactness of the safe policy space and continuity on finite trees would give a safe policy avoiding $s$ surely until the end. Repeating it at each return would avoid $s$ forever from $o$ (in the $\mu$ convention first take a safe step at $o$). The same closed-set argument applied to $s$ excludes this.

Couple to safe play up to the first attempt, using the marginals conditional on safety, or any default safe action at a forced attempt. At a date when no earlier attempt has occurred, draw the attempt indicators before the conditional labels. An earlier attempt already counts toward having an attempt. Otherwise the policies agree up to the indicated visit and the fixed marginals have probability $q$ of attempting there. Thus the probability of some attempt is at least the safe visit bound times $q$. Every first attempt has conditional success probability at least $\rho$. This proves the second assertion. For the first, up to the safe return bound one sees either an earlier attempt, which succeeds with probability at least $\rho$, or the safe end itself. Iteration gives the geometric tail. Decrease $\kappa$ to at most one.

**Weaker recurrence hypothesis.** In the presence of attempts it suffices that every pure stationary joint safe policy hits every state with an available attempt almost surely from every live start. For $D=\varnothing$ take $o$ among those states. For $D\ne\varnothing$ the specified $o$ already has attempts. Both closed-set arguments above only need hitting of $o$ and states with attempts. The second assertion is automatic at any other state since $q=0$. The joint safe mean test in this version requires nonpositive reward on **every** stationary safe occupation measure. The bias argument in section 5 then applies directly, including starting states outside the recurrent set.

For stationary products put
$$
 a=\max_s\Pr_s(\text{some attempt}),\qquad
 q_i=\max_s\Pr_s(\text{some rival of }i\text{ attempts}).
$$
Honest absorption in a complete interval has probability at least $\kappa a$. Against any unilateral continuation of $i$ it has probability at least $\kappa q_i$. The probability of any attempt honestly is at most $Ta$ by summing over the dates reached. Also $q_i+q_j\ge a$ for $i\ne j$.

## 2. A finite Nash map and its prices

Take $B>1$ strictly bounding all absolute normalized rewards and mean prizes. Use the whole box $K=[-B,B]^n$ for timeout vectors, with $n$ the number of players. Write
$$
 A=\{w\in K:w_j\ge0\ \text{for active }j\},\quad
 F=\{w\in A:\min_{i\in I}w_i=0\},\quad A_*=A\setminus F .
$$
Here $I$ is the entire active set if $D=\varnothing$. Players without attempts have full signed coordinates throughout.

Fix $0<\eta<1/4$. We construct arrows $w\to Y$ with a stationary prescription inside an interval. For map arrows let $p$ be a point of the finite product of action simplexes, one marginal per state and player. Let $f$ be the largest attempt probability of an interrupter at any state, zero for empty $D$. In forming the actual product $x$ replace the marginal of a fixed core player at a fixed site of a best attempt by its mixture with that attempt, giving the latter extra weight $\eta f$. All other marginals are $p$. In particular $x=p$ when $D$ is empty.

Use the **honest** expected prize or timeout at every state under $x$. These values are continuous in $(w,p)$, by uniform convergence of truncations from the duration bound. The value at the complete interval start is $Y$. Score each action by its expected prize on success, timeout at a surviving end, or honest next value on continuation. These scores include the actual failure transition. For an interrupter subtract $\eta\sqrt f$ from each attempt score. Call the resulting score array $g$. Using Euclidean projection $\Pi$ onto the product of simplexes, take all zeros of
$$
 z\longmapsto z-\Pi\big(\Pi z+g(w,\Pi z)\big).
$$
These are exactly the $p$ maximizing each linear score on its simplex. Use any bounded open box strictly containing the product for the degree. Its total degree is one by the straight homotopy of the subtracted map to a constant in the product. Give these arrows weight $a$ evaluated at $x$.

The following comparisons hold with a fixed constant $C_0$ depending only on the game and return bounds. In a complete interval a deviator's expected prize or surviving timeout is at most its quote plus $C_0\eta$ times the deviating absorption probability. The honest absolute error is at most $C_0\eta$ times the honest absorption probability. From a partial interval one may instead charge $C_0\eta$ once per side.

Indeed on map arrows the honest error is zero. For an interrupter the row comparison with the true scores loses at most $\eta$ times its probability of choosing an attempt in the override, since the penalty on the prescribed action can be dropped. This costs at most $\eta/\rho$ times the chance of absorption on the date. A forced core mixture loses at most $2B\eta f$ per reached date. The total is at most $2BT\eta f$, and in a complete interval absorption under this player's deviation has probability at least $\kappa f$. Every other comparison is exact. Sum the one-step inequalities using the actual public next states and bounded terminal quotes, with the unfinished remainder vanishing by the common tail. These arguments also cover changes in the chance of completing the interval without absorption.

### The all-safe face

At $a=0$ the zeros exist precisely for $w\in A$, and then form the whole product face of safe mixtures. Evaluating all safe play gives $w$ at every state. A sole attempt by an active player with a negative price would strictly improve at its best site, because success gives zero and failure still has that price.

For each $\alpha>0$, when $w\in A$ and $\min_{i\in I} w_i\ge\alpha$, all other zeros have $a\ge h_\alpha$ for some $h_\alpha>0$. The all-safe face has degree one. For both claims homotope the subtracted map to a fixed safe product by a convex combination. At a zero of this homotopy with sufficiently small $a$, all honest values differ from $w$ by at most $2BTa$. All core attempt scores are strictly below every safe score, since at $a=0$ the gap is at least $\rho\alpha$, uniformly over safe labels. The input mass of the core attempts is small. Thus the projected response assigns no mass to those attempts. In detail, some safe coordinate is positive after projection because the response is continuous and equals the safe input on the all-safe face at these prices. Equivalently, the simplex projection subtracts a threshold and truncates at zero. The threshold is at least the smallest safe score minus the input attempt mass divided by the number of safe labels, by summing over safe labels. It therefore exceeds any attempt score plus its small input mass. The homotopy equation forces all core input attempts to be zero.

Now $a\le (|D|+\eta) f$. If $f>0$, every interrupter's unpenalized attempt score exceeds any safe score by at most $C a$, for a uniform $C$. Indeed solo prizes are nonpositive, the timeout is nonnegative on these coordinates, and the probability of a rival attempt and the changes of the continuation quotes are $O(a)$. The subtraction $\eta\sqrt f$ dominates $C a+2f$ for small $f$. The same threshold calculation forces every interrupter's projected attempt mass to be zero, a contradiction. If $f=0$ there are no attempts. This proves uniform isolation through the homotopy and the degree claim, including the case of a nontrivial safe face.

## 3. Boundary arrows

**Core directions.** Fix $w\in F$ and $i\in I$ with $w_i=0$. At the chosen site of its best attempt, player $i$ attempts with probability $t>0$ at each visit, and otherwise uses a safe mixture. All other actions everywhere are safe. Choose stationary conditional safe mixtures simultaneously maximizing each player's expected one-step score among safe labels at each state, computed with the actual attempt probability and honest continuation values. This means maximizing against the other marginals, with the player's own action fixed to the candidate safe label. Continuous scores and the projection map on the safe simplexes give a fixed point. Player $i$ receives zero everywhere, since the sole possible exit pays it zero conditionally and the timeout pays it zero. This makes its forced mix optimal as well.

At any node a safe override cannot raise the score. A different attempt can gain at most $C t$ by the same $2BTt$ quote estimate, the nonpositive own solo prizes, nonnegative active timeout and probability at most $t$ of a simultaneous rival attempt. Since such an override has success probability at least $\rho$, for $0<t\le\eta$ the same comparison bounds as in section 2 hold with an enlarged $C_0$. Use weight $a=t$.

If $\lambda_t$ is the honest probability of absorption from the interval start, then $\kappa t\le\lambda_t\le Tt$ and
$$
 Y=w+\lambda_t(R_t-w),
$$
where $R_t$ is the conditional prize, $(R_t)_i=0$, and $(R_t)_d\ge0$ on $D$. The directions $(Y-w)/t$ have limit points. Each has zero component $i$, is inward or tangent at the zero interrupter faces, and points inward at the upper and unrestricted lower faces of $K$. Continuity of the selected safe products in $t$ is unnecessary.

**Projection.** This paragraph is used only for $D\ne\varnothing$. At $w_d\le0$ and $d\in D$ prescribe its distinguished attempt at $o$ with probability
$$
 l\in[l_d(w),1],\quad
 l_d(w)=\max\left\{\min(1,-w_d/\eta),
 \max_{\substack{j\ne d\\ j\ {\rm active}}}
 \frac{(-w_j)_+}{R_j^d+(-w_j)_+}\right\}.
$$
Otherwise all players use fixed safe labels. Use $Y_d=0$ and $Y_j=(1-l)w_j+lR_j^d$ for $j\ne d$, at **every** state of the interval. Give this arrow weight zero. The vector is in $A$. At $o$, a rival’s safe override leaves the prize and timeout law unchanged. For $d$ a safe action pays $w_d$ and every attempt has value at most zero. Its honest shortfall is $(1-l)(-w_d)\le\eta l$. A rival attempting at $o$ gets conditional prize at most zero and on failure continues at $Y_j\ge0$, since the interval ends on safe play there. Thus the override gives at most $Y_j$. Away from $o$ a sole attempt also pays at most zero on success and returns to $Y_j$ on failure. Safe movement cannot alter the constant quote. The honest shortfall occurs at the single visit to $o$ under honesty, with absorption probability $l$. The deviation bounds telescope through all failures and visits to $o$. This proves the required comparisons.

## 4. Selecting a return

We spell out the application of [sublevel path projection](uniform-subgame-perfection-path-projection.md). Suppose a smooth $V$ drops by the weight along every arrow. A core direction $v$ at $w\in F$ from section 3 satisfies $DV(w)v\le-1$. Hence $w$ cannot minimize $V$ locally on $K$. This is true even when the direction leaves $A$.

There are uniform $\alpha,c>0$ such that from any $w\in A_*$ with $r=\min_{i\in I}w_i\le\alpha$ one can travel to $F$ inside $A_*$ until the endpoint, without increasing $V$ above $V(w)$. On an initial part every core coordinate stays at least $r/2$, and on the final part $V\le V(w)-cr$. For clarity, near $b\in F$ let $L$ be its zero core coordinates. If some such partial derivative is positive, lower that coordinate to zero, reserving the first $r/2$ of the distance as the initial part. Otherwise take the direction at $b$ for any $i\in L$ and replace its negative components in $L$ by zero. Its derivative remains at most $-1$, and it keeps component $i$ zero. The inward conditions in section 3 make a fixed short segment in that direction feasible from nearby points, preserving every core coordinate above $r/2$ and decreasing $V$ at speed at least $1/2$. Then lower coordinate $i$ to zero. Its initial value tends to zero as $w\to b$, so this costs at most half the strict decrease after shrinking the neighborhood. A finite cover of $F$ gives the uniform constants.

At any level $a_0$, the components of $\{w\in K:V(w)<a_0\}$ are polygonally connected. In one containing a point of $A_*$ and a point of $F$, there is a path between the former and **some** point of $F$ in $A_*$ until the endpoint. With no interrupters just stop at the first core zero. Otherwise use the projection arrows through each negative interrupter interval of a polygonal path, with $l=l_d(w)$. The projected path stays in the sublevel. At the right endpoint it either rejoins the path, hits $F$, or has a binding zero coordinate of another interrupter $k$ whose original price is negative. In the last case connect the projection to $R^k$ along the $k$ projection probabilities from zero to one, then back to the minimal $k$ projection of the original point. These segments are in the same sublevel by the zero-weight inequalities. Continue with $k$. Finitely many negative intervals suffice. Unrestricted signed coordinates never enter the stopping or switching tests.

In any strict sublevel component count the degree of the map zeros whose output lies in that component. This is constant over its inputs by isolation. All outputs are in the sublevel by the drop. Selection by component and its complement are relatively open and closed in the zero graph. Compactness gives fixed disjoint isolating neighborhoods locally and homotopy invariance gives local constancy. The same reasoning applies to just the nonzero-attempt products on paths in $A_*$ with all their outputs in the sublevel, using the uniform isolation from section 2 on compact subpaths.

Call a component meeting $F$ with selected degree one marked. The whole box is marked at high levels. On a marked component its minimum is attained by compactness and relative closedness inside the strict sublevel. At a minimizer $u$ a selected zero exists and all selected zeros must have zero weight. Thus $u\in A_*$, by the core directions excluding $F$. Its selected zeros constitute the all-safe face. The infimum $a_*$ of marked levels cannot itself have a marked component, since a compact path from $u$ to $F$ would already lie in a smaller sublevel, with the same selected face at $u$.

Choose a marked level $a_*\!<a_0<a_*+\min(h_{\alpha/2},c\alpha)$. Its component minimum $u$ has all core coordinates greater than $\alpha$ by the strict descent near $F$. Use the path in $A$ just proved up to the first core minimum $\alpha$, then use that descent. The final part lies in one component $C$ below $a_*$ meeting $F$, contained in the original component. Stop just before its endpoint. Every positive-attempt map zero along the path has output below $a_*$, by the weight lower bound before the final part and strict drop thereafter. The degree of positive-attempt zeros with output in $C$ is zero at $u$ by minimality, hence still zero at the stopping point. Adding the all-safe face gives degree one there, contradicting absence of a marked component at $a_*$. This rules out $V$.

By the [translated-list and smoothing proof](uniform-subgame-perfection-safe-degree.md#from-the-contradiction-to-physical-calendars), for arbitrary translation bound $r>0$ and total join bound $J>0$ this gives a periodic list of intervals of total weight at least one. Translate both endpoint prices of each interval by the same vector of sup norm at most $r$. The sum of the sup distances between consecutive translated prices, including the wrap, is at most $J$. This uses only the bounded box, weights in $[0,1]$, and exclusion of the smooth drop. All products, including the prescriptions for the two types of boundary arrows, are stationary inside each phase.

## 5. Deviations and the possibility of perpetual play

In every period $\sum a\ge1$, and for an interrupter $d$ one has $\sum q_d\ge \eta/(1+\eta)$. Indeed on map arrows $q_d\ge\eta f$ and $a\le q_d+f$, on core directions $q_d=a$, and projection arrows carry zero weight. Here $q_i,a$ always refer to the actual prescription. For any $i$ with $\sum q_i\ge\tau$ the probability of surviving $k$ complete traversals under an arbitrary deviation is at most $e^{-k\kappa\tau}$. The honest bound is $e^{-k\kappa}$. At every surviving return the next state has the specified start law. Translation costs at most $r$ times the conditional probability of absorption on either side, and join discrepancies are charged only on survival. From a complete interval start the terminal regret is at most
$$
 2(C_0\eta+r)+\frac{J}{1-e^{-\kappa\tau}}+\frac{J}{1-e^{-\kappa}} . \tag{2}
$$
Indeed apply the interval inequalities conditionally and telescope over traversals from the current phase. The absorption probabilities sum to at most one, the joins sum geometrically, and the bounded surviving remainder tends to zero. From an interior history or an arbitrary observed starting state add at most $2(C_0\eta+r+J)$ by completing the current interval first. This accounts for changes of exit date, attempt label, and destination after a failure.

Take $\eta\downarrow0$, $\tau=\eta/3$, and $r,J=o(\tau)$. If some player $i$ has $\sum q_i<\tau$, it is a core player and its summed maximum own attempt probabilities are at least $1-\tau$. Every other player has summed rival probabilities at least $1-\tau$. We give the repair because the exceptional player may be able to keep play live forever.

First, at every history the original honest terminal payoff to $i$ is at least $-o(1)$ uniformly. Have $i$ attempt its best label at its site on every visit and play safe elsewhere. This gives absorption probability at least $\kappa$ per complete interval. The probability of a rival attempt in any interval is at most $Tq_i$ at that phase, even conditionally under the deviation. Before absorption the total probability is $O(\tau)$ by summing over traversals and allowing one initial partial interval. In the absence of rival attempts every success has conditional mean zero for $i$ in the sense that the expected prize contribution on each solo success, conditional on its tuple, is zero. Thus the deviating terminal payoff is at least $-O(\tau)$. The same telescoping proof as (2) applies to this particular deviation with a fixed survival exponent $\kappa$, proving the honest lower bound.

Replace every rival attempt by a safe label, keeping the rest of its marginal. If $i$ has a cheap rival attempt as in the second condition, add that attempt with probability $\xi\downarrow0$ at its site in just one phase of the period. Otherwise leave only $i$ able to attempt. For honesty and for any unilateral deviation by a different player, these changes cost $O(\tau+\xi)$ in probability before absorption from any history. Indeed couple until the first changed action. The conditional chance per interval is at most $T(q_i+\xi\mathbf1_{\rm chosen\ phase})$ by the duration bound, and the unchanged attempts of $i$ give survival at most $e^{-\kappa(1-\tau)}$ per traversal on both sides. Include one initial partial interval. For a deviating rival use its same strategy on the common history. Consequently the repaired honest comparison and all the other players' regrets change by $o(1)$, and the honest payoff of $i$ remains at least $-o(1)$.

With the cheap attempt, every deviation of $i$ faces absorption probability at least $\kappa\xi$ in the chosen phase. The expected number of dates with an attempt by $i$ is at most $1/\rho$ by disjointness of successes. The chance of any simultaneous attempt with the added rival is therefore at most $\xi/\rho$ by conditional independence. Every solo success pays $i$ at most zero conditionally. This bounds its terminal payoff by $B\xi/\rho$. Without the cheap attempt use the first condition. There exists a bounded vector $v$ on live states with
$$
 g_i(s,a)+P_{s,a}v\le v(s)
$$
for all safe tuples. Indeed infeasibility by the finite linear alternative gives nonnegative row weights of positive total reward whose aggregate inflow equals outflow. Normalization gives a stationary safe occupation measure of positive mean. Conversely the inequality bounds every such mean. Under any continuation of $i$ sum this bias inequality on safe dates, extending $v$ by zero on absorption. On attempt dates the missing bias drop and reward cost at most $2\|v\|_\infty+B$ each, and their expected count is at most $1/\rho$. Each subsequent absorbing date has nonpositive expected contribution by conditioning at success. Thus $i$'s average payoff is at most
$$
 \big(2\|v\|_\infty+(2\|v\|_\infty+B)/\rho\big)/N
$$
even on policies that never attempt.

In every comparison using terminal payoffs, from any history the expected live duration is at most $T(1+P_*/(1-e^{-c}))$, where $P_*$ is the period length in intervals and $c>0$ is the applicable traversal exponent. Replacing the terminal payoff by the expected $N$-average costs at most $2B$ times this bound divided by $N$, counting the exit date. Extend any horizon-dependent deviation arbitrarily to apply the estimate. The bound is uniform over recorded phases and states for the chosen period. Absorbing starts earn the actual prizes. A convergent subsequence of honest terminal vectors at the original states fixes a target before the tolerance. Choosing one sufficiently accurate period, then a common cutoff for the finite-average errors, proves the theorem after restoring the normalization. $\square$
