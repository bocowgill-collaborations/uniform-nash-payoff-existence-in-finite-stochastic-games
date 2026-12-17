# Several isolated safe tuples in an absorbing game

**Theorem (paper proof).** Consider one live state with finite simultaneous action sets, independent behavioral choices and public actions and transitions. A pure tuple $a$ earns $g(a)$ on the current date and has probability $h(a)$ of exit to a permanent prize of conditional mean $R(a)$. Otherwise play returns to the live state. Call $d$ safe if $h(d)=0$. Suppose any two distinct safe tuples differ in at least two players' actions. At every safe tuple require, for each player with at least two actions,
$$
g_i(d)\le \ell_i^d,\qquad
\ell_i^d=\max_{a_i\ne d_i}R_i(a_i,d_{-i}). \tag{1}
$$
The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds. At each accuracy a periodic calendar on live dates works with a common cutoff at every history. In particular this proves the result for **nonnegative recursive games with one live state and isolated safe tuples**, with any number of players, actions and prize coordinates. In that case the live reward is zero and the prizes are nonnegative.

The proof extends [Schiffner's sublevel degree argument](uniform-subgame-perfection-path-projection.md#degree-descent) to several different sets of timeouts supporting safe equilibria. The sets can overlap. We track which safe equilibria persist throughout a connected component. In the physical comparison we allow several players to be able to prevent exit forever, possibly by moving to different safe tuples.

When distinct safe tuples differ in at least **three** actions, one may also allow violations of (1) if a rival has a sufficiently low unilateral exit prize for the affected player. [Rival departure extension](#7-a-rival-departure-when-safe-tuples-differ-in-three-or-more-actions)

For nonnegative recursive games further extensions allow entire rectangular components of safe tuples. They use comparisons of the receipts from a single rival departure. [Rectangular components](#8-rectangular-components-of-safe-tuples) · [Opposed interests](#9-opposed-interests-on-single-departures) · [Disjoint groups of selectors](#10-disjoint-groups-of-selectors)

## 1. Arrows of the continuation game

Omit players with a single action in the degree calculation. They receive their actual payoffs in the final implementation. If no player has a choice, the unique behavior gives convergent averages by the geometric exit law or perpetual repetition. Otherwise there is a positive-hazard tuple, since two tuples differing in one action cannot both be safe. Let $\rho>0$ be the minimum positive pure hazard and choose $M>1$ strictly above all absolute rewards and prizes. Write $K=[-M,M]^I$ for the box on the remaining players.

At an input $w\in K$ pay the prize on exit and $w$ on survival. Let $Y(w,x)$ be this game's expected payoff at product $x$ and $H(x)$ its exit probability. For a pure action $a_i$ against $x_{-i}$ write $q_i(a_i,x_{-i})$ for its exit probability and $Q_i(a_i,w,x_{-i})$ for its payoff in this game. Both use the true exit law. For a fixed $\eta>0$ use two types of arrows $w\to Y(w,x)$ of weight $H(x)$.

* Take all Nash products of the continuation game.
* For each safe tuple $d$ let $A_d=\{w\in K:w_i\ge\ell_i^d\ \forall i\}$, and let $F_d$ be the part of $A_d$ with equality in at least one coordinate. At $w\in F_d$ take any binding player $i$ and any maximizing action $a_i$ in (1). Starting at $d$, let just $i$ mix in $a_i$ with probability $0<\xi\le\min(1/2,\eta\rho/(8M))$. Writing $R=R(a_i,d_{-i})$, the output is $w+H(R-w)$ with $H=\xi h(a_i,d_{-i})>0$. We call these the short rays.

Every arrow satisfies
$$
Q_j(a_j,w,x_{-j})\le Y_j(w,x)+\eta q_j(a_j,x_{-j}) \tag{2}
$$
on every row. On a ray the mixing player is indifferent between its two actions and has no better action. For a rival $j$, its prescribed action earns its own output. Every alternative had weakly lower payoff before the mix and now has gain at most $4M\xi$. Its hazard is at least $(1-\xi)\rho\ge\rho/2$ by isolation of $d$. This proves (2). The honest payoff is always the exact output.

The zero-hazard products are exactly the pure safe tuples. Indeed a product support with more than one tuple contains two neighbors differing only in one action. A safe tuple $d$ is a Nash product exactly on $A_d$, and is strict on $A_d\setminus F_d$.

## 2. Degree on a sublevel component

Suppose there were a continuously differentiable $V$ on the ambient space with
$$
V(Y(w,x))\le V(w)-H(x) \tag{3}
$$
on every arrow. Set $\Sigma=\bigcup_d F_d$. Each ray at $w\in F_d$ gives
$$
DV(w)(R-w)\le-1 \tag{4}
$$
by letting its weight decrease to zero.

For clarity, the degree used here is the ordinary Brouwer degree. On the product of the mixed-action simplexes let $\Pi$ be Euclidean projection onto that product and let $Q$ be the array of pure action scores. The continuous map $T_w(x)=\Pi(x+Q(w,x))$ has exactly the Nash products as fixed points by the variational inequality for projection onto a convex set. Use the degree of $z-T_w(\Pi z)$ on a bounded open box containing the product in its interior. The total degree is one by homotopy of the subtracted term to a constant in the product. At a strict pure equilibrium the projected map is locally constant equal to that pure product. Indeed at the pure product each chosen coordinate of $x+Q$ beats each alternative of that player by strictly more than one, and this persists nearby. The local degree is one and this isolation persists for nearby inputs. We use additivity, excision and homotopy invariance as in the [degree selection proof](uniform-subgame-perfection-safe-degree.md#no-potential-decreasing-by-core-hazard).

For a component $C$ of $O_a=\{w\in K:V(w)<a\}$ and inputs in $C$, select the zeros with output in $C$. Every output belongs to $O_a$ by (3). Its components are relatively open because $K$ is convex and $O_a$ relatively open. Thus the selected and complementary graphs are both open and closed relative to the zero graph. At a fixed input separate the compact groups of zeros by disjoint open neighborhoods with disjoint closures inside the degree box. By compactness and relative closedness the same neighborhoods separate the groups at all sufficiently close inputs. Homotopy along short segments gives local constancy of the selected degree, hence a single degree $D(C)$ on $C$.

The minimum of $V$ on $C$ is attained, by compactness of $K$ and relative closedness of $C$ in $O_a$. At any minimizer $u$, every selected zero is safe by (3). Also $u\notin\Sigma$, since a short ray there would decrease $V$ inside $C$. Thus
$$
D(C)=\#\{d:u\in A_d\setminus F_d\}. \tag{5}
$$
In fact all safe Nash products at $u$ output $u$ and each contributes one. If there are no safe tuples, taking $a>\max_K V$ already contradicts total degree one.

Call $C$ marked if some safe tuple strict at some minimizer of $C$ fails to remain strict somewhere in $C$. If $C$ is unmarked, (5) supplies $D(C)$ distinct safe tuples strict **throughout** $C$. For $a>\max_K V$ the full box is marked, since its degree is one and each safe tuple fails to be Nash at the bottom of the box. Let $a_0$ be the infimum of levels with a marked component. There is no marked component at $a_0$. Otherwise join the witnessing minimum to a point of lost strictness by a path in that component. The compact path lies in a smaller strict sublevel, whose component containing the path still has the same minimizer and the same loss.

## 3. Moving paths near several threshold sets

We record two consequences of (4). The first concerns a single $A_d$. Put $r_d(w)=\min_i(w_i-\ell_i^d)$. There are $\alpha,c>0$ such that from any $w\in A_d$ with $0<r_d(w)\le\alpha$ there is a path in $A_d$ to $F_d$ with $V\le V(w)$ throughout and endpoint value at most $V(w)-c\,r_d(w)$.

To verify this, at $b\in F_d$ let $L$ be the binding coordinates. If $\partial_i V(b)>0$ for some $i\in L$, lower that coordinate of a nearby $w$ to its threshold. The derivative along this move is at most $-\partial_i V(b)/2$ per unit distance, and the move has length at least $r_d(w)$. Otherwise choose a binding $i$ and a ray direction $R-b$. Replace negative components in $L$ by zero. Since the partial derivatives there are nonpositive, the resulting direction $v$ still satisfies $DV(b)v\le-1$. We have $v_i=0$, and at every upper box face the direction is strictly inward. For all nearby $w\in A_d$, a fixed short segment to $w+\lambda v$ stays in $A_d$ and lowers $V$ by at least $\lambda/2$, with derivative at most $-1/2$ along the segment. Now lower coordinate $i$ to its threshold. Its distance to that threshold tends to zero as $w\to b$, so the absolute change of $V$ on this last segment is at most $\lambda/4$ after shrinking the neighborhood. Compactness of each $F_d$ and finiteness give common constants, taking $\alpha\le1$. In particular any component minimum strict for $d$ has $r_d(u)>\alpha$, since the path would otherwise decrease $V$ in the same component.

The second consequence is a single deformation of the box near **all** the sets $F_d$. At each $b\in\Sigma$ take a ray prize $R_b$. On a relative neighborhood $DV(w)(R_b-w)<-1/2$. Choose finitely many such neighborhoods covering $\Sigma$ and continuous nonnegative functions $\psi_j$ supported in them whose sum is at most one everywhere and equals one within distance $2\gamma>0$ of $\Sigma$. Such functions follow by taking bumps positive on a smaller cover and normalizing their sum wherever it exceeds a fixed small positive lower bound. With the corresponding prizes $R_j$ use
$$
\Psi_s(w)=w+s\sum_j\psi_j(w)(R_j-w),\qquad 0\le s\le s_0 .
$$
For $s_0\le1$ the segment stays in $K$. Uniform continuity of $DV$ and boundedness of the directions allow $s_0>0$ so small that
$$
V(\Psi_s(w))\le V(w)-\tfrac14 s\sum_j\psi_j(w),
\qquad \|\Psi_s(w)-w\|_\infty<\gamma .
$$
Indeed evaluate the derivative along the segment on the fixed directions $R_j-w$ and sum the bounds for the positive coefficients. This deformation fixes every sublevel component minimum, since any strict decrease along the segment would contradict minimality. If the endpoint $\Psi_{s_0}(w)$ is within distance $\gamma$ of $\Sigma$, its input was within $2\gamma$ and the drop is at least $s_0/4$.

At distance at least $\gamma$ from $\Sigma$ all positive-hazard Nash products have hazard bounded below by some $\kappa>0$. A sequence violating this would converge on a subsequence to a safe Nash product off $\Sigma$. Its strict isolation for nearby inputs excludes the sequence. If there are no positive-hazard products there use any $\kappa>0$.

## 4. The first loss of a strict equilibrium

Choose a marked component $C$ at a level
$$
a_0<a<a_0+\min(c\alpha,s_0/4,\kappa).
$$
Take a witnessing minimum $u$ and a path to a loss of strictness for a tuple $d$ strict at $u$. Stop on first reaching $r_d=\alpha$ and append the first path of step 3 to $F_d$. The new endpoint has $V<a_0$. Apply $\Psi_{s_0}$ to the entire path, then append the reverse deformation segment of the endpoint to finish at that same point of $F_d$. This gives a path $\gamma_*(t)$, $0\le t\le1$, in $C$ from $u$ with the following two properties.

* Every input on the path lying within distance $\gamma$ of any threshold set has $V<a_0$. This follows from the deformation drop, and the entire reverse segment already lies below $a_0$.
* Every positive-hazard Nash product at every input on the path has output in $O_{a_0}$. Away from the threshold sets use the bound $\kappa$ and (3).

Let $t_*>0$ be the first time **any** safe tuple strict at $u$ loses strictness. Such a time exists by the endpoint choice and finiteness. The input at $t_*$ lies on a threshold set, hence belongs to a component $C_0$ of $O_{a_0}$, contained in $C$. We show that every tuple strict at $u$ must stay strict throughout $C_0$.

If $u\in C_0$, then $u$ is also a minimum there, so this follows from unmarkedness at $a_0$. Otherwise let $\tau$ be the infimum of path times in $C_0$. We have $\tau<t_*$ by openness. The input at $\tau$ lies outside $O_{a_0}$, by openness and relative closedness of $C_0$ in $O_{a_0}$. In particular it lies off every threshold set.

Along the path up to $\tau$ select just the **positive-hazard** zeros with output in $C_0$. Their degree is constant. Indeed all positive-hazard outputs lie in $O_{a_0}$, so a limit of selected zeros can leave this group only by reaching zero hazard. Such a limit would be a safe product at an input on a threshold set by strict isolation elsewhere. Its output equals that input, belongs to $O_{a_0}$, and must belong to $C_0$ by relative closedness. This is impossible before or at $\tau$. The selected group is relatively open by positivity and openness of $C_0$, so the compact isolation and degree argument of step 2 applies along the path. It applies also for a small interval past $\tau$, since the input there remains off all threshold sets.

At $u$ this positive-hazard degree is zero, since such an output in $C_0\subset C$ would contradict minimality. Choose a time just after $\tau$ in $C_0$, before $t_*$ and still in the interval of isolation. There $D(C_0)$ therefore equals the number of strict safe products at that input. These include every tuple strict at $u$. By unmarkedness and (5), $D(C_0)$ distinct safe products are strict throughout $C_0$. Equality of the counts forces every tuple strict at $u$ to be among them. This contradicts the loss at $t_*$. Thus (3) is impossible.

## 5. Extracting calendars and rounding nearly pure rivals

Use the [translated-chain and smoothing argument](uniform-subgame-perfection-safe-degree.md#from-the-contradiction-to-physical-calendars). For any translation radius $r>0$ and join budget $J>0$ there is a periodic list of arrows in chronological order with total hazard at least one. Each arrow's input and output receive the same translation of sup norm at most $r$, and the sum of distances from translated inputs to the following translated outputs, including the wrap, is at most $J$. Indeed a uniform bound on total weight for lists of small join cost would give a smooth decreasing potential (3) by taking the supremum of weight minus a Lipschitz penalty and smoothing. Cutting unbounded lists at successive units of weight gives a return by compactness. This argument uses only bounded endpoints and weights in $[0,1]$.

Let $\eta,r,J$ tend to zero along a sequence with $r\le1$. Write $v_t$ for the translated output at phase $t$ and $j_t$ for its join discrepancy. Each pure row's expected prize or surviving $v_{t+1,i}$ is at most
$$
v_{t,i}+(\eta+r)q_i(a_i,x_{-i}(t))+j_t. \tag{6}
$$
Indeed a translation changes the comparison by at most its magnitude times the exit probability. Honestly the estimate holds on both sides, with the honest hazard.

For each active player $i$ put $q_i^*(t)=\min_{a_i}q_i(a_i,x_{-i}(t))$. Pass to a subsequence on which the period sum of each $q_i^*$ either tends to zero or stays bounded below by a positive constant. Call the former players veto players for this argument. For each such $i$ and every phase, round all its rivals to their most probable actions. These choices agree if required for several players, using fixed tie breaks.

To bound the rounding, choose a minimizing $a_i$ and let $d_{-i}$ be the modal rival tuple. Its probability is bounded below by a constant depending only on the finite action sets. Since $q_i^*(t)$ tends uniformly to zero, $(a_i,d_{-i})$ must be safe at all phases for sufficiently late calendars. For any rival $j$, the event that just $j$ differs from its mode among those rivals has probability at least a fixed positive constant times $1-x_j(t)(d_j)$. Every such tuple with $a_i$ is absorbing with probability at least $\rho$ by isolation. Consequently the sum of all marginal total variation changes $e_t$ at phase $t$ satisfies
$$
\sum_t e_t\le C\sum_{i\ \mathrm{veto}}\sum_t q_i^*(t)=o(1).
$$
The argument includes the empty rival tuple. If there are no veto players, keep all products as given.

The hazard on each row and the honest hazard change by at most $e_t$, by coupling the independent coordinates. The expected prize or surviving price changes by at most $2(M+1)e_t$. Thus (6) holds for the rounded products and their actual row hazards with $j_t$ replaced by $j_t+C'e_t$, also on both sides honestly. The new total join and rounding error per period is $J'=o(1)$. The summed honest hazard is at least $1/2$ eventually, and for all other players the sums of minimum row hazards are at least some common $\zeta>0$.

## 6. Physical comparison from every phase

Use the rounded calendar, advancing one phase on every live date after any recorded actions and survival. From any starting phase the probability of surviving $k$ periods honestly is at most $e^{-k/2}$. Under every unilateral policy of a player outside the veto group it is at most $e^{-k\zeta}$. This follows by multiplying the conditional survival bounds, valid at each history whatever action the player chooses. Summing (6) up to exit, the expected hazard charges sum to at most $\eta+r$ by disjointness of exits. The other errors cost at most $J'/(1-e^{-1/2})$ honestly and $J'/(1-e^{-\zeta})$ for these deviations. The bounded surviving price disappears in the limit. Thus the honest expected prize differs from $v_t$ by $o(1)$ uniformly in the initial phase, and every such deviation earns at most its price plus $o(1)$ in expected prize. At each fixed calendar the expected number of live dates is bounded uniformly over these policies and phases by the period length times the corresponding geometric sum. Hence the physical average comparison costs only an additional $O_{\rm calendar}(1/N)$, even for policies chosen for horizon $N$.

Each veto player $i$ now faces pure rivals with a safe completion at every phase. It is unique by isolation. Let $L_i$ be the largest conditional prize to $i$ over all positive-hazard actions and phases against these pure rivals. Such actions exist because $i$ has at least two actions. From any phase, player $i$ can take the safe actions until a maximizing phase and try the maximizing action at each visit to it, waiting safely in between. This policy earns $L_i$ in expected prize and survives $k$ periods with probability at most $(1-\rho)^k$. Applying (6) just to this policy gives
$$
L_i\le v_{t,i}+\eta+r+J'/\rho
$$
from every phase $t$. Under **any** policy of $i$, each safe date earns at most $L_i$ by (1) at its safe completion. The expected number of positive-hazard actions through any horizon is at most $1/\rho$ by counting disjoint exits, and each exit's conditional prize is at most $L_i$. Thus the expected physical average is at most $L_i+2M/(\rho N)$, including the possibility of perpetual play.

Restore single-action players, whose honest averages converge to their expected prizes by the honest duration estimate. Take a subsequence on which the full honest initial expected prize vectors converge and fix the limiting vector at the live start. Use the actual prizes at absorbing starts. At each tolerance choose one sufficiently late calendar and then a common cutoff for all phases using the duration and payoff estimates above. The same profile works after every feasible history, including zero-probability observations. This proves the theorem. $\square$

## 7. A rival departure when safe tuples differ in three or more actions

**Extension.** Suppose any two distinct safe tuples differ in at least three actions. For each pair $(d,i)$ violating (1), assume there are $j\ne i$ and $a_j\ne d_j$ with
$$
R_i(a_j,d_{-j})\le\ell_i^d .
$$
Then the same conclusion holds.

After rounding there can be at most one veto player. Otherwise the rivals of two different players are pure, so the entire prescription is pure at every phase. At each phase the two safe completions differ in at most two actions, hence are identical. Each completion agrees with the prescription outside its owner's action, so the prescription equals this common safe tuple. This contradicts the positive summed honest hazard.

With one veto player $i$, keep the value $L_i$ computed before the following modification. Its bound by the initial phase price used only (6) and the maximizing-phase policy. If every safe completion encountered pays $i$ at most $L_i$ on a live date, step 6 still applies. Otherwise choose one phase with safe completion $d$ paying more than $L_i$. Since $L_i\ge\ell_i^d$, the new hypothesis supplies a rival $j$ and action $a_j$. In just this phase of each period let $j$ independently replace its prescribed $d_j$ by $a_j$ with probability $\xi\in(0,1/2)$ tending to zero. This adds only $O(\xi)$ per period to the join and rounding errors and changes the honest and nonveto summed hazard bounds by at most $\xi$. Their geometric comparisons in step 6 persist.

For player $i$ at the modified phase, choosing $d_i$ now has hazard at least $\xi\rho$ and conditional prize at most $\ell_i^d\le L_i$. Any other action has hazard at least $(1-\xi)\rho$ and conditional prize at most $L_i+2M\xi/((1-\xi)\rho)$, since only the branch of probability $\xi$ can contribute a positive excess above $L_i$. At every other phase every positive-hazard action still pays at most $L_i$ on exit. Thus all policies of $i$ survive $k$ periods with probability at most $(1-\xi\rho)^k$ and receive expected prize at most $L_i+O(\xi)$. At each fixed accuracy the expected duration bound gives the same physical payoff comparison up to $O_{\rm calendar,\xi}(1/N)$, uniformly from every phase. Taking the limiting initial target and common cutoff as in step 6 proves the extension. $\square$

## 8. Rectangular components of safe tuples

**Theorem.** Suppose the live reward is zero and every prize is nonnegative. Join safe pure tuples differing in one action. Suppose each connected component is a rectangle $C=\prod_i D_i$. Let $M>0$ strictly bound the prizes. In each component select nonempty subsets $E_i\subseteq D_i$ satisfying the following two tests.

* For every player with actions outside $D_i$, one such action attains a constant conditional prize $\ell_i^C$ against every pure rival tuple in $\prod_{j\ne i}E_j$, and every outside action pays that player at most $\ell_i^C$ conditionally against each such tuple.
* For each action in $D_i\setminus E_i$ there is a fixed mixture on $E_i$ weakly dominating that action in expected score whenever exactly one rival of $i$ uses an action outside its factor $D_j$ and all other rivals use actions in their factors. The score to compare is
$$
h(a_i,a_{-i})\big(R_i(a_i,a_{-i})-w_i\big)
\qquad (0\le w_i\le M). \tag{7}
$$
  It suffices to check $w_i=0,M$ by affinity.

Then the unrestricted target holds. The cutoff at a continuation may depend on that history. Several players may have multiple safe actions in a component.

For singleton sets $E_i=\{d_i\}$ the first test is automatic, and the second asks only that $d_i$ maximize (7) over $D_i$. For example this holds when changing an in-factor action preserves the exit probability and the acting player's own prize on every single rival departure. Other players' prizes can change. At the other extreme $E_i=D_i$ for every player leaves only the first test. In that case a constant maximum conditional prize over **mixed** rival products suffices. Indeed the equality of a pure outside row to this constant is a polynomial equation after multiplying by its positive hazard. The product of these finitely many polynomials vanishes throughout the relative interior of the rival product of simplexes, so one factor vanishes identically on their affine hull. That outside row works for every rival tuple.

**Selecting the safe products.** If every tuple is safe, payoffs are zero. Otherwise each component has at least one player with an outside action. Every tuple with exactly one action outside its factors has hazard at least $\rho$, since a safe such tuple would be a neighbor in the same component. Every zero-hazard product is supported in one component because its support is a connected rectangle.

Fix $0<\eta<1$ and use $K=[-\nu,M]^I$ for $0<\nu<\min(M,\eta\rho/8)$. We will charge a small error for extending (7) below zero. At a product $x$ near the product face of component $C$ write $p_j=x_j(D_j^c)$ and $p_{-i}=\sum_{j\ne i}p_j$. Take disjoint neighborhoods $\sum_j p_j<\delta$ of the finitely many component faces, with $\delta<1/2$. Indeed two disjoint rectangles have disjoint sets in some factor, so the two outside probabilities at that factor sum to at least one. For $a_i\in D_i\setminus E_i$ write $\alpha_i$ for its dominating mixture. Extend $Q_i$ linearly in the own action. The true score difference satisfies
$$
Q_i(a_i,w,x_{-i})-Q_i(\alpha_i,w,x_{-i})
\le \nu p_{-i}+2M p_{-i}^2
\le \eta q_i(a_i,x_{-i}) . \tag{8}
$$
Indeed with no rival outside the difference is zero. With one outside it is at most $\nu$ by (7) and the hazard difference bound of one. With at least two outside the difference is at most $2M$ and the probability at most $p_{-i}^2$ by independence. The probability of exactly one outsider is at least $(1-\delta)p_{-i}$, giving $q_i\ge\rho p_{-i}/2$. Take $\delta$ sufficiently small for the last inequality.

In the projection map of step 2 subtract from the score of every $a_i\in D_i\setminus E_i$ the continuous penalty $(\delta-\sum_j p_j)_+$ for this component. All other scores there retain their true values. Use the fixed points of this modified map as arrows, always with their **true** honest output and hazard. For an unpenalized action its true score is at most the maximum modified score, which in turn is at most the true honest score by the support condition. For a penalized action apply (8) relative to its unpenalized mixture. Thus every arrow satisfies (2), including at products at which some prescribed actions incur a penalty.

**Degree of a selected face.** At zero hazard the penalty restricts every player to $E_i$. The first test implies that the entire product face $\prod_i\Delta(E_i)$ consists of fixed points exactly on the box $w_i\ge\ell_i^C$ for the players with outside actions. Indeed each comparison to the timeout is the hazard times the conditional prize minus the timeout times that hazard. Outside the box a common maximizing row gives a strict gain everywhere on the face.

Where all threshold inequalities are strict, every action outside $E_i$ is strictly worse in the modified scores, uniformly on the face. The projected map therefore sends a whole neighborhood into the face, also for nearby inputs. To verify this, simplex projection subtracts a common scalar from the coordinates and takes positive parts so they sum to one. At a face point the scalar for player $i$ equals $w_i$, and all excluded coordinates of the vector being projected are strictly below it. Continuity of the scalar and compactness give the neighborhood. Straight-line homotopy of the projected map there to a constant in the face puts every fixed point in the face at every parameter. In a small open tube around the face, composed with the input projection as in step 2, this gives local degree one. Thus each whole face replaces one strict pure root in (5), with the same isolation from positive-hazard zeros.

**Short rays.** At a threshold point select a binding $i$ and its common maximizing outside action. Hold that action fixed and take a mixed Nash equilibrium among the other players on their sets $E_j$ with payoffs given by the current one-stage prize or surviving timeout. Use those rival mixtures as the base. Let $i$ mix the chosen outside action with probability $\xi$ and any one member of $E_i$ otherwise. Its outside action is tied, and all its in-factor actions give the timeout. Each rival's prescribed mixture is a best reply among actions in $E_j$, since with probability $1-\xi$ they all give the timeout. For rivals choosing from $D_j\setminus E_j$, (8) bounds any additional gain by $\eta$ times the row hazard. For rivals leaving their factors the hazard is at least $\rho/2$ and the original $4M\xi$ estimate applies. Choose $\xi<\delta$ as well. This verifies (2). The direction in (4) uses the conditional mean prize under the chosen rival mixtures, independent of $\xi$ and equal to the timeout in the binding coordinate.

The proof of steps 2–4 now applies, counting isolated faces in place of isolated tuples. Each component has a nonempty list of threshold coordinates. In step 3 the minimum defining $r_d$ uses only those coordinates. In the segment construction at a lower box face the direction $R-b$ points inward since $R\ge0$, including in coordinates without a threshold. All thresholds lie strictly above $-\nu$. These facts give the same contradiction to (3).

**Concatenating the lists.** Use the translated lists of step 5 along $\eta,\nu,r,J\downarrow0$, keeping each period only once. Take a subsequence whose starting translated outputs $b_k$ tend to a common $v$ and for which $\sum_k(J_k+\|b_k-v\|_\infty)<\infty$. Concatenate in chronological order, starting at any sufficiently late index $k_0$. In the resulting single calendar the total join error is at most
$$
\sum_{k\ge k_0} \big(J_k+2\|b_k-v\|_\infty\big),
$$
since changing the wrap at the end of list $k$ costs at most $\|b_k-b_{k+1}\|_\infty$. Use every phase even after a zero-probability survival. From any live history the honest exit probability is one, since each subsequent whole list has summed hazard at least one.

The estimate (6) through any finite deadline has total expected hazard charge at most $\sup_{k\ge k_0}(\eta_k+r_k)$ by disjoint exits, plus the displayed join error. It holds on both sides honestly. Every surviving quote is at least $-\sup_{k\ge k_0}(\nu_k+r_k)$. Thus under any unilateral plan the expected prize credited on exits through the deadline, counting zero on survival, is at most the current quote plus errors tending to zero with $k_0$. The physical average is bounded above by this same quantity because the live rewards are zero and the prizes nonnegative. Honestly the surviving price has vanishing expected contribution as the deadline tends to infinity. The honest averages converge by bounded convergence to the expected prize, which differs from the current quote by at most the hazard and join errors.

For any omitted single-action players extract a further subsequence of starting indices $k_0$ on which their honest initial expected prizes converge. Use those limits together with $v$ and the actual absorbing prizes as fixed targets. At each tolerance a sufficiently late starting index and then the honest convergence cutoff at each history give the claim. There are only finitely many original starts. This proves the rectangular extension. $\square$

## 9. Opposed interests on single departures

**Theorem.** In the nonnegative recursive setting of step 8, each rectangular component may instead pass the two tests below. Different components can use different theorems. In particular the maximum conditional prize of a departing player may vary with the other players' safe mixtures.

Fix a rectangle $C=\prod_i D_i$ and a product $\sigma$ on its factors. A departure $e=(j,b)$ consists of a player $j$ and a pure action $b\notin D_j$. For $d\in C$ evaluate $h_e(d),R_{i,e}(d)$ at $(b,d_{-j})$. The functions ignore $d_j$, and $h_e(d)\ge\rho$. Extend expected scores and hazards multilinearly to products $y$ on the factors. For each player $j$ admitting departures put
$$
\ell_j=\max_{e=(j,b)}
\frac{\mathbb E_\sigma[h_e R_{j,e}]}{\mathbb E_\sigma h_e},
\qquad
L_e(d)=h_e(d)(R_{j,e}(d)-\ell_j).
$$
Define the rival scores and the sum of their gains from individually switching to their prescribed $\sigma_i$ by
$$
\begin{aligned}
S_{i,e}(d,w)&=h_e(d)(R_{i,e}(d)-w_i),\\
G_e(d,w)&=\sum_{i\ne j}
\big[S_{i,e}((\sigma_i,d_{-i}),w)-S_{i,e}(d,w)\big].
\end{aligned}
$$
Use the same expectation convention for $L_e,G_e$. The tests at $\sigma$ are finite.

1. For each $j$ admitting departures there is a probability vector $\pi^j$ on its departures with $\sum_{e=(j,b)}\pi^j_e L_e(d)\ge0$ for all $d\in C$.
2. For each departure $e$ and each vertex $w$ of $[-M,M]^I$ there is a scalar $\kappa_e(w)>0$ with
   $$
   G_e(d,w)\ge \kappa_e(w)L_e(d)\qquad(d\in C). \tag{9}
   $$

For every $w$ in the box, interpolation of the vertex constants gives (9) with a common positive constant for all $d$ at that $w$. Both tests then hold at every product $y$ by averaging. Since $L_e(\sigma)\le0$, the first test implies that $\pi^j$ uses only departures tied at $\sigma$.

**Example with one varying factor.** Suppose only $D_s$ has several actions. For each $j\ne s$ admitting departures, assume $\sigma_s$ minimizes the largest conditional exit prize of $j$ over mixtures on $D_s$. The same $\sigma_s$ must work for every such $j$. The first test follows by finite minimax applied to the matrix $L_e(d_s)$, since for every mixture some departure has expected surplus at least zero and at $\sigma_s$ the largest surplus is zero. Suppose also that on each such departure $e$ the hazard is independent of $d_s$ and $R_{s,e}=c_e-k_eR_{j,e}$ for some $k_e>0$. Then
$$
G_e(d,w)=k_e\big[L_e(d)-L_e(\sigma)\big]\ge k_e L_e(d).
$$
For a departure by $s$ the first test uses any maximizing action, and (9) holds since $G_e=0$ and $L_e\le0$. For instance take two safe choices of $s$ and one safe choice of $j$. Give $j$ two sure exits paying $j$ respectively $(2,0)$ and $(0,2)$ across the choices of $s$, paying $s$ the complementary amount out of two. The equal mixture works. No single safe choice of $s$ dominates the other against both exits, and the maximum exit prize of $j$ ranges from one to two, so neither choice of the size of $E_s$ in step 8 works.

**Safe products and their index.** Use the unmodified scores near this component in the map of step 8. At zero hazard the fixed points here are precisely products on the factors whose every outside action earns at most the owner's timeout. Such products exist exactly on the box $A_C$ given by $w_j\ge\ell_j$ for players admitting departures. Indeed $\sigma$ works on this box. Below any threshold the first test gives a departure earning strictly more than its owner's timeout at every product on the factors.

Fix an input $w$ with all these inequalities strict. To calculate the local degree near the whole product face $\prod_i\Delta(D_i)$, homotope the projection in the Nash map, for $0\le\lambda\le1$, to projection for each player $i$ onto
$$
P_i^\lambda=\operatorname{conv}\Big(
\{\delta_b:b\notin D_i\}
\ \cup\ \big[(1-\lambda)\Delta(D_i)+\lambda\sigma_i\big]\Big).
$$
Use the original projection of the ambient variable into the full product of simplexes before applying this map. The sets $P_i^\lambda$ vary continuously in Hausdorff distance, hence their projections are continuous in both arguments by compactness and uniqueness of the nearest point. At a fixed point each player maximizes the true linear score over $P_i^\lambda$. Whenever a player uses its safe factor with positive probability, its conditional mixture $y_i$ there maximizes the score over $(1-\lambda)\Delta(D_i)+\lambda\sigma_i$ and in particular weakly beats $\sigma_i$. Every outside action used is tied with this conditional mixture.

There is a uniform neighborhood of the face excluding positive-hazard fixed points of this homotopy, also for inputs near $w$. Otherwise take a sequence tending to the face with inputs tending to $w$. Write $p_e$ for the probability of departure $e$ and $p=\sum_e p_e>0$. We have $p\to0$. Pass to limits of the conditional products $y\to y^*$ and of $p_e/p\to\beta_e$. For each $e=(j,b)$ with $\beta_e>0$, the tie at $j$ gives in the limit
$$
L_e(y^*)=(w_j-\ell_j)h_e(y^*)>0.
$$
For each $i$ compare its conditional mixture $y_i$ to $\sigma_i$ against its actual rivals. With no rival departure the two scores coincide. With a single rival departure $e=(j,b)$ the gain from switching is the corresponding summand in $G_e(y,w)$, using the sequence's input. This event has probability $p_e+O(p^2)$, and the probability of two or more rival departures is $O(p^2)$ by independence. Sum over $i$, divide by $p$ and take limits. The best reply comparisons yield
$$
0\ge\sum_e\beta_e G_e(y^*,w)>0,
$$
where the last inequality uses (9). This proves the uniform exclusion.

Every zero-hazard product sufficiently near the face belongs to it, by disjointness of the rectangular components. Hence a small open tube around the face isolates the fixed points for the whole homotopy. At $\lambda=1$ its only fixed point is $\sigma$, and the projected map is constant equal to $\sigma$ near it. Indeed at $\sigma$ the score of $\sigma_i$ strictly exceeds that of each outside action for $i$. These strict inequalities give strict projection inequalities against each other vertex of $P_i^1$ at the vector $\sigma_i+Q_i$ and persist nearby. A singleton $P_i^1$ is immediate. The local degree is therefore one. This proves the index and isolation used in steps 2–4, allowing the safe fixed points themselves to vary inside the tube.

**Short rays.** At $w\in A_C$ with $w_j=\ell_j$ let $j$ attempt a departure with probability $\xi$, choosing its departure with probabilities $\alpha_e$ proportional to $\pi^j_e/\kappa_e(w)$. Otherwise it plays $\sigma_j$, and all rivals play $\sigma_i$. The player $j$ is indifferent across all prescribed actions. For any product $y$ on the factors,
$$
\sum_{e=(j,b)}\alpha_e G_e(y,w)\ge0
$$
by (9) and the first test. When $y$ differs from $\sigma$ in just one rival coordinate $i$, only the summand for $i$ survives in $G_e$. Thus $\sigma_i$ is optimal among actions in $D_i$ against the prescribed mixture of departures. With no departure all actions in $D_i$ are tied. As in step 8 each outside action has hazard at least $\rho/2$ for small $\xi$ and gains at most $4M\xi$ over the honest payoff. This proves (2) for sufficiently small $\xi$. The conditional mean prize of the ray is independent of $\xi$ and equals $w_j$ in coordinate $j$.

The index calculation, isolation and rays now give exactly the hypotheses used in steps 2–4 for this component. Use the concatenation in step 8 to finish the proof. $\square$

## 10. Disjoint groups of selectors

**Theorem.** Suppose the game is nonnegative recursive and its safe tuples form a single nonempty rectangle $\prod_i D_i$. Call any player $j$ with actions outside $D_j$ an owner. For each owner choose a set $B_j$ of rivals, called its selectors. The sets $B_j$ are pairwise disjoint and may be empty. A selector for one owner can be an owner in its own right. On each single departure $e=(j,b)$, with every rival in its safe factor, assume the following.

* The hazard $h_e>0$ is constant across the safe rivals' actions.
* The prizes of $j$ and the players of $B_j$ depend only on $e$ and the actions of $B_j$.
* Every other rival's prize is independent of that rival's own safe action.

Then the unrestricted target holds. All prizes in each game of an owner and its selectors can be arbitrary nonnegative numbers. The laws on simultaneous departures are arbitrary subject to the specified safe set and nonnegativity.

For example, suppose only one player $s$ can vary its safe choice. One rival $j$ may have arbitrary prizes for itself and $s$ depending on this choice at each of its departures. On any other rival's departure it suffices that the hazard, the departing player's prize and the prize of $s$ be independent of the safe choice of $s$. Use $B_j=\{s\}$ and take the other groups empty.

The proof uses the **signed** degree of all safe zeros together. It may take different values on different intervals of an owner's timeout. We use the locations at which a positive-hazard equilibrium can approach the safe face.

**The possible timeout levels.** If there are no owners the payoffs are identically zero. Otherwise for each owner $j$ form the finite simultaneous game in which $j$ chooses a departure $e=(j,b)$, the players of $B_j$ choose their safe actions, and each participant receives its conditional prize on the departure. Let $T_j$ be the set of payoffs of $j$ at mixed Nash equilibria of this game. It is nonempty and compact. Write
$$
m_j=\min_{y\in\prod_{i\in B_j}\Delta(D_i)}
           \max_{e=(j,b)}\mathbb E_y R_{j,e}.
$$
Then $T_j\subseteq[m_j,M)$, and for an empty group $T_j=\{m_j\}$. Use $K=[-\nu,M]^I$ as in step 8, and set
$$
A=\{w\in K:w_j\ge m_j\text{ for every owner }j\},\qquad
\Sigma=\{w\in A:w_j\in T_j\text{ for some owner }j\}.
$$
Use the original Nash map of step 2. Its safe zeros exist exactly on $A$. Necessity follows from the definition of $m_j$, and sufficiency follows by choosing the minimizing mixtures simultaneously in the disjoint groups and arbitrary safe actions elsewhere.

At each $w\in\Sigma$ and for **each** $j$ with $w_j\in T_j$, use an equilibrium of the game of $j$ giving that payoff. Prescribe its selectors' equilibrium mixtures and the minimizing mixtures in all other groups, completing the safe product arbitrarily. If $\beta_e$ is the equilibrium distribution of departures in the game of $j$, let $j$ attempt with probability $\xi$ and use probabilities proportional to $\beta_e/h_e$ conditional on attempting. Otherwise it uses its safe prescription. The player $j$ is indifferent between all prescribed actions, and every safe rival mixture is optimal among the rival's safe actions. Indeed, conditional on exit the distribution of departures is $\beta$, independent of the safe choices. The other single departures are weakly unprofitable at the base product by disjointness and the minimizing selections. Thus the same outside-action bound as in step 8 gives (2) for sufficiently small $\xi$. This ray gives (4) with $R_j=w_j$ for its conditional mean prize vector $R$.

We next show that any limit of inputs with positive-hazard Nash products whose hazards tend to zero belongs to $\Sigma$. Pass to a convergent subsequence of products and inputs. The limit is a safe Nash product, hence its input $w$ lies in $A$. As in step 9 write $p_e$ for departure probabilities, $p$ for their sum and $y$ for the product conditional on each player using its safe factor. We have $p\to0$ and may take $y\to y^*$. Choose an owner $j$ whose total departure probability is bounded below by a positive constant times $p$ along a subsequence. Pass to a limit
$$
\beta_e=\lim\frac{h_e p_e}{\sum_{f=(j,b')}h_f p_f}
\qquad(e=(j,b)).
$$
Every departure with $\beta_e>0$ is used eventually, so its owner is indifferent to its conditional safe mixture. At the limit this says $\mathbb E_{y^*}R_{j,e}=w_j$. All other departures of $j$ pay at most $w_j$ against the limiting safe rivals.

For $i\in B_j$ compare its conditional safe mixture to any pure safe action. All scores coincide in the absence of rival departures. On any single rival departure by an owner different from $j$, player $i$ is indifferent by disjointness. On a single departure $e$ by $j$ the score difference is $h_e$ times the conditional prize difference, with event probability $p_e+O(p^2)$. Multiple rival departures have probability $O(p^2)$. Divide the best reply inequality by $\sum_{f=(j,b')}h_f p_f\ge c p$ for some $c>0$ and pass to the limit. Thus $y_i^*$ is optimal against $\beta$ and the other limiting selectors. This gives an equilibrium of the finite game with owner payoff $w_j$, proving $w\in\Sigma$.

**Regular boxes with nonzero degree.** Suppose (3) holds for the Nash arrows and the rays just constructed. Define $D(C)$ on sublevel components as in step 2. At an input off $\Sigma$ the degree $k(w)$ of the group of all safe zeros is well defined and locally constant. Indeed positive zeros cannot limit onto this group by the preceding argument, so the same compact separation and homotopy proof applies. At a minimizer $u$ of a sublevel component $C$ we have $u\notin\Sigma$ by the short rays, and
$$
D(C)=k(u)
$$
because every selected zero there is safe. We use no sign restriction on $k$.

Whenever $k(w)\ne0$ the input belongs to $A$. Moreover $w_j>m_j$ for every owner, since a point with equality off $\Sigma$ can be approached by inputs outside $A$ where $k=0$. Take, for each owner, the interval component of $[-\nu,M]\setminus T_j$ containing $w_j$. This interval lies strictly above $m_j$, since otherwise, keeping all other coordinates fixed, it would connect $w$ to a point outside $A$ without meeting $\Sigma$. Thus the product of these intervals and the full intervals for nonowners is a relatively open box $P(w)$ on which $k$ is constant. Its entire relative boundary lies in $\Sigma$. At each boundary point and for any binding interval endpoint, the corresponding owner's ray has zero displacement in that coordinate.

Only finitely many of these boxes can contain a sublevel component minimum. Indeed (4) and compactness of $\Sigma$ give a fixed open neighborhood of $\Sigma$ in which every point admits a strictly decreasing short segment in $K$, using the ray prize at a nearby point of $\Sigma$. All component minima avoid that neighborhood. Distinct boxes containing such minima are separated at the minima by a fixed positive distance, since a segment between different boxes meets their relative boundary. Compactness proves finiteness.

**Descent from a box.** For any one of these finitely many boxes use its defining lower and upper interval constraints, omitting the sides inherited from $K$. The collar argument of step 3 applies to its closure. In detail, write the slack of a lower side as $w_i-a_i$ and that of an upper side as $b_i-w_i$. At a boundary point use inward coordinates on the binding sides, reversing upper coordinates. If some inward partial derivative is positive, lower that slack to zero from nearby interior points. Otherwise use a ray tangent to one binding side and clip negative inward components on the other binding sides to zero. This preserves the strictly negative derivative. The short segment and the final move to the tangent side now give the same collar estimate as in step 3. At inherited sides of $K$ every ray points inward. Take common constants $\alpha,c$ over the finitely many boxes. Thus a component minimum in a box is at slack greater than $\alpha$ from each of its defining sides.

Mark a sublevel component $C$ if $D(C)\ne0$ and $C$ leaves the box of some minimizer. The whole box $K$ is marked by total degree one and the existence of an owner. No component is marked at the infimum $a_0$ of marked levels, by the compact path argument of step 2. The simultaneous deformation of step 3 applies to the compact set $\Sigma$ by (4). Away from any fixed neighborhood of $\Sigma$ positive Nash hazards have a positive lower bound by the limit argument above.

Choose a marked component at a level sufficiently close to $a_0$ from above as in step 4. From its witnessing minimizer $u$ take a path to the first loss of membership in $P(u)$. Use the collar at slack $\alpha$ and then the simultaneous deformation, including the reverse segment at the endpoint. As in step 4 this yields a path to the boundary of $P(u)$ on which all inputs near $\Sigma$ and all positive-hazard outputs belong to $O_{a_0}$. Stop when it first reaches the boundary of $P(u)$. This point is in a component $C_0$ of $O_{a_0}$.

If $u\in C_0$, this component is marked already, a contradiction. Otherwise, up to and slightly beyond the infimum of path times in $C_0$, the positive zeros with output in $C_0$ have constant degree zero as in step 4. Indeed the first entry occurs before the wall, and on this initial path positive zeros cannot limit onto safe zeros. Their selected degree at $u$ is zero by minimality in the larger component. Just inside $C_0$ before the wall the safe degree equals $k(u)$, so $D(C_0)=k(u)\ne0$. Since $C_0$ is unmarked, it is contained in the regular box of its minimizer. This contradicts the presence in $C_0$ of a point of $\Sigma$. The contradiction excludes (3). Use the translated lists and concatenation of step 8 to obtain the result. $\square$
