# Regeneration and degree with several strategic live states

**Theorem (paper proof).** The class below satisfies the [unrestricted Cesàro target of FC #7960](uniform-subgame-perfection.md#exact-target). One cutoff at each accuracy works at every feasible history. The live transition matrix can be any finite irreducible stochastic matrix, including a periodic one. The quitting tables may differ across states. Every live state can have strategic exits, including by the player who can interrupt the core.

This extends the [safe-degree argument](uniform-subgame-perfection-safe-degree.md). We take the Nash map of the entire interval between returns. A deviation can change the exit date inside that interval or keep waiting through arbitrarily many returns. We count core attempts against an interrupting player who always waits. Finite truncations enter only the degree calculation. The physical strategy uses the full interval.

## Game and sufficient conditions

There are $n\ge 2$ core players and one further player $g$ (player 5 in the benchmark). At each live state $s$ they independently choose Wait or Quit conditional on the recorded public history. Unanimous Wait leads to the next live state with law $P_s$. The matrix $P$ is irreducible on the finite live set $S$. Every other tuple leads to a permanent prize, possibly a lottery with the stated mean. All stage rewards, including those on the exit date, are arbitrary and bounded.

If a nonempty core set $A$ quits, the mean prize vector is $R_s(A)$ irrespective of $g$'s action. If only $g$ quits, the vector is $(b_s,0)$ with every core entry of $b_s$ strictly positive. Assume the following.

1. Each core player's own solo receipt is zero. Every exit has strictly positive sum of mean core receipts. Player $g$ receives strictly positive mean prizes on core singletons. Its prizes on larger core sets can have either sign.
2. At every state $s$, pay a core vector $w$ at unanimous Wait and let $g$ wait. When $w$ is strictly positive the unique core Nash product is all Wait. For every nonnegative $w$ with positive sum and some zero coordinate, at some state in the support of $P_{s_*}$ a single core player with zero coordinate can quit alone with every probability in $[0,t_0]$ for some $t_0>0$, in core Nash products. Here $s_*$ is one fixed live state.
3. For each core player $k$ there is a fixed other core player $j$ such that in every live state
   $$
   R_{s,j}(\{k\})<0,\qquad R_{s,j}(\{j,k\})\ge 0.
   $$

For example take the strict four-core table at every state and allow state-dependent positive rescalings of the core prizes, arbitrary strictly positive $b_s$, and arbitrary prizes for $g$ subject to condition 1. For the core Nash test with scaling $a_s>0$, the gain of $i$ is $a_s(10p_{i-1}-30p_{i+1}-30p_{i+2})-w_i\prod_{j\ne i}(1-p_j)$. At a nonnegative timeout the sum of gains weighted by own hazards is at most $-20a_s\sum_{i<j}p_ip_j$, and is nonnegative at Nash. A singleton requires its own coordinate to be zero. A zero followed by a positive coordinate gives the ray by taking $10a_st\le(1-t)w_{i+1}$. The successor witnesses condition 3. The [benchmark receipts](uniform-subgame-perfection-safe-degree.md#the-one-stage-relation) verify the positive core sums. We use no bound on the relative sizes of the collision penalties across states.

## An interval ending just after a visit

Begin an interval before drawing a live state with law $\mu=P_{s_*}$. Include the first date in state $s_*$ and end the interval just after that date if everyone waits. The next state then has precisely law $\mu$ conditional on the whole preceding record and survival. At an arbitrary initial state or after a history inside an interval, use the same end rule. Under perpetual waiting the length $T$, counting the last date, has a uniform geometric tail in blocks of finitely many dates. Indeed, from each state some finite positive-probability path reaches $s_*$. Take the maximum path length plus one and the minimum of those probabilities, and iterate the resulting bound conditionally. Write $D_0$ for a uniform upper bound on the expected length. Exits can only shorten the interval.

Let $B\ge 1$ bound the absolute rewards and prizes. Choose $\sigma>0$ no larger than the smallest core sum on exit, and small enough that $\sigma<B$. Use the compact convex set
$$
K=\{w\in[-B,B]^n\times[0,B]:\ \textstyle\sum_{i=1}^n w_i\ge\sigma\}.
$$
Here $w$ is the promised vector before the next draw from $\mu$. Fix $\delta>0$. We construct arrows $w\to Y$ with both endpoints in $K$.

### Core products and the interrupting player's quote

The nodes of the interval tree are all finite positive-probability state paths under perpetual waiting, stopping at the first visit to $s_*$. At every node prescribe a core product $p$, with one probability per core player. The space $X$ of all these assignments is a compact metrizable product of intervals. It includes choices at nodes made unreachable by earlier prescribed quits.

Use the following backward equations. At a node in state $s$, let $c$ be the expected vector at the next node under $P_s$, or $w$ at the last date. Let $C$ be the probability of no core quit and put
$$
L_i=\sum_{A\ne\varnothing}\Pr_p(A)R_{s,i}(A)
$$
for each player, including $g$. Prescribe the independent quit probability
$$
f(c_g)=\min\{1,(-c_g)_+/\delta\}
$$
for $g$. Use the current quotes
$$
y_g=L_g+C\max(0,c_g),\qquad
y_i=L_i+C\big(f(c_g)b_{s,i}+(1-f(c_g))c_i\big)\quad(i\le n). \tag{1}
$$
Require the core product to be Nash at this node with the indicated effective timeout $f(c_g)b_s+(1-f(c_g))c_{\rm core}$. This includes every pure override against the actual prescribed rivals. The quote of $g$ is its optimal stopping value. Every action of $g$ respects it. Under the prescription the shortfall is
$$
C(1-f(c_g))(-c_g)_+\le \delta C f(c_g). \tag{2}
$$
The right side is charged only to the probability of an exit by $g$ alone. This permits continuous selection of its probability even at zero.

For arbitrary $p\in X$, define the quotes first by truncating at depth $m$, paying $w$ after $m$ dates still live, including on an unfinished interval. The resulting recursion has a unique bounded limit at every node. For $g$, any two such truncations differ by at most $2B$ times the probability of an unfinished interval at the earlier cutoff, by the $1$-Lipschitz maximum in (1) and backward iteration. Given these limiting quotes, the core values are the honest expectations with the indicated $f$ and timeout. They agree with the limits of the core recursions. On each fixed finite prefix the probabilities $f$ converge uniformly in $(w,p)$ by the bound for $g$ and continuity of $f$. Beyond that prefix the total effect is bounded by $2B$ times the perpetual-Wait tail probability. The argument applies from each fixed node. It gives continuity in $(w,p)$ and uniform convergence there as $m\to\infty$. All core quotes have sum at least $\sigma$ by averaging the corresponding bounds on prizes and timeouts.

Write $Y$ for the initial expectation of $y$ under $\mu$. Define $H$ as the probability of at least one core quit in this interval **against $g$ always waiting**, using the prescribed core products along the observed live path. Its truncations converge uniformly by the same tail bound. In particular $H=0$ exactly when every prescribed core probability on the tree is zero. If any is positive, follow a positive-probability path to a first such node. Against a waiting $g$ this gives a positive chance of a core quit.

Call a product assignment a zero if the core Nash tests hold at every node. Its graph over $K$ is closed by continuity at each node. For each zero with $Y_g\ge0$, use the arrow $w\to Y$ of weight $H$. The bounds above give $Y\in K$. When $H=0$, all nodes have $c_g=w_g\ge0$, $f=0$ and output $w$. A negative core coordinate in $w$ rules out such a zero by the solo test at the final state.

### A second arrow and a small-weight estimate

If $w_g=0$ and $\min_{i\le n}w_i\le0$, at the final state $s_*$ mix $g$ alone with probability $q$ until
$$
\min_{i\le n}\big((1-q)w_i+qb_{s_*,i}\big)=0 .
$$
Continuity and strict positivity of $b_{s_*}$ give such a $q$. Use this resulting core vector and zero for $g$ at all earlier nodes by prescribing everyone to wait there. The visit occurs almost surely under waiting. Every core player can quit for zero against those rivals, and $g$ is indifferent throughout. This gives an additional arrow of weight zero with output in
$$
F=\{w\in K:\min_{i\le n}w_i=0\}.
$$
The same local comparisons (1)–(2) hold, allowing the indicated tie choice at the final node.

For sufficiently small $H$, the first kind of assignment always has $Y_g\ge0$. To see this, let $h_s$ be the core exit probability on the first date conditional on state $s$ in the support of $\mu$. Then $\mu_s h_s\le H$. Each individual first-date hazard is at most $h_s$, so the chance of two or more core quits there is at most $\binom n2 h_s^2$ by independence. If $\ell>0$ is the minimum singleton prize of $g$, (1) gives
$$
y_g\ge \ell h_s-(B+\ell)\binom n2 h_s^2\ge0
$$
when $H$ is small enough, uniformly on the finite support. This estimate uses only the first physical date. A large collision probability at a rare late node is compatible with it.

## Contradicting a decreasing potential

Suppose a smooth function $V$ on the ambient space satisfies
$$
V(Y)\le V(w)-H \tag{3}
$$
on every arrow. Let $a=\min_F V$, attained at $u$. The second arrow gives $V(w)\ge a$ whenever $w_g=0$ and $\min_i w_i\le0$, where minima without $g$ range over the core.

By condition 2, at one first state of positive $\mu$-mass a core player with zero quote can use a singleton ray. Prescribe all Wait at every other node. This is a zero, since all continuations after the first date are evaluated at $u$ and no earlier decision precedes that first state. Its initial output is $u+t d$, with $d=\mu_s(R_s(\{i\})-u)$ and $H=\mu_s t$. The $g$ coordinate is nonnegative. Thus $DV(u)d\le-\mu_s<0$. For small fixed $t>0$ let $v=u+td$. Every point in
$$
O=\{w\in K:V(w)<a\}
$$
sufficiently close to $u$ connects to $v$ inside $O$. Indeed along the segment from $u$ to $v$ the derivative in direction $v-u$ is strictly negative by continuity for small $t$. The same holds uniformly along the segment from nearby $x$ to $v$ in direction $v-x$, by compactness of the segment parameter. Convexity keeps the segments in $K$.

Let $D$ be the path component of $O$ containing $v$. The singleton ray retains its actor's zero and lies below $a$ for positive $t$, so it must have a negative core minimum. The sign cannot change in $D$ since $F$ is disjoint from $O$. Also $w_g>0$ throughout $D$ by the second arrow. Components of $O$ are relatively open and closed in $O$, since small relative balls in $O$ are convex. The function $V$ attains a minimum at some $w^*\in D$. Indeed a minimizing sequence has a convergent subsequence in $K$ with limiting value below $a$, and $D$ is relatively closed in $O$.

### Which zeros carry the degree

Take a continuous input path from $u$ along the short singleton ray to $v$ and then within $D$ to $w^*$. Write it $w(t)$, $0\le t\le1$, with $w(0)=u$. Over this path select zeros with output in $D$. At $t=0$ also select the all-Wait assignment.

The selected graph and its complement within the joint zero graph are disjoint compact subsets of $[0,1]\times X$. For a converging sequence of selected zeros with limiting $H>0$, the limiting output has $Y_g\ge0$ and belongs to $O$ by (3) because $V(w(t))\le a$. Relative closedness gives $Y\in D$. If instead $H=0$ at the limit, the limiting assignment is all Wait and the input must be $u$. Conversely, a zero with output in $D$ has $Y_g>0$, so nearby zeros have outputs in $K$ and then in $D$ by relative openness. At the all-Wait assignment over $u$, nearby zeros with $H>0$ have $Y_g\ge0$ by the first-date estimate. Their outputs are in $O$ by (3), approach $u$ and hence lie in $D$ by the segment argument. Nearby zeros with $H=0$ are the same selected assignment over $u$. This proves both closedness assertions, covering positive-weight arrivals and branches born at zero weight.

### Finite maps and the infinite interval

At depth $m$ keep every node through date $m$, with the artificial timeout described above. Let $d_m$ count the core probability coordinates at these nodes. For each coordinate let $G_m(w,p)$ give the gain of Quit over Wait under the backward equations at that node. These continuous functions use the true rivals and the continuous $f$ in (1). With $\Pi$ coordinatewise projection onto $[0,1]$, set
$$
T_{m,w}(z)=z-\Pi\big(\Pi z+G_m(w,\Pi z)\big)
\quad\text{on }(-1,2)^{d_m}.
$$
The zeros are exactly the finite core Nash assignments by the projected best-response inequalities. Their total Brouwer degree is one by homotoping the subtracted map, whose range is in the cube, to a constant in the cube. No zero can meet the boundary during this homotopy.

Embed a finite assignment into $X$ by filling omitted coordinates with zero. If $m\to\infty$ and finite zeros along the path converge in $[0,1]\times X$, the limit is an infinite zero. For each fixed node the core gains converge by the uniform truncation estimates and continuity, and the projected inequalities pass to the limit. Thus for any disjoint open neighborhoods $U_+,U_-$ with disjoint closures of the selected and complementary compact graphs, all finite zeros on the path lie in their union for every sufficiently large $m$. Otherwise a subsequence outside the union would have an infinite zero as a limit. One may use the empty neighborhood for an empty graph.

For each such $m$ count at $t$ the degree on the part of the open box where $(t,\operatorname{embed}_m(\Pi z))\in U_+$. There are no zeros on its boundary. The count is constant in $t$. In detail, at a fixed $t$ enclose the two compact parts of the zero set in disjoint open sets with closures in their respective neighborhoods in the box. By continuity and compactness these fixed sets still lie in the respective neighborhoods and contain every zero in its correct part for all nearby parameters. Excision and homotopy invariance on the fixed sets give local constancy. This uses only the ordinary finite-dimensional Brouwer degree.

At $u$ the neighborhood containing the all-Wait assignment has degree one. To compute it use the same fixed open domain at $t=0$ and move the timeout to $u+\lambda\mathbf1$ for $\lambda>0$ small, evaluating the finite equations in the ambient space. At every positive $\lambda$ the only finite zero is all Wait by backward induction from condition 2 and $f=0$ on nonnegative quotes. This zero lies inside the domain, and at $\lambda=0$ the boundary was already zero-free. Homotopy invariance gives the total degree one there. Thus at $w^*$ a selected finite zero exists for each sufficiently large $m$. A convergent subsequence gives an infinite zero in the closure of $U_+$, hence a selected one because the other graph lies in $U_-$. It has $H>0$ and $Y\in D$, contradicting minimality in (3). No such potential exists.

## Returning to physical play

### Repetition and translation

For every $r,e>0$ finite lists of arrows in backward order, translating both endpoints of each arrow by its own vector of sup norm at most $r$, have unbounded summed $H$ at total join discrepancy at most $e$. Here a join costs the sup distance of one translated output from the next translated input. For completeness, if $M>0$ bounds the weight at cost at most $e$, cut greedily before each join that would exceed $e$, discarding that join. Each completed piece together with its discarded join costs more than $e$. At cost $J$ the weight is at most $M(1+J/e)$. Set $L=M/e$. Take $W(x)$ to be the supremum over nonempty lists of their weights minus $L$ times their costs and minus $L$ times the distance from $x$ to the first translated input. This is finite and $L$-Lipschitz. Prepending one translated arrow gives $W(w+z)\ge H+W(Y+z)$ for every allowed $z$. Integrating against a smooth probability density supported in the translation ball gives a smooth $V$ satisfying (3), a contradiction.

Reverse a list into chronological order. Place cuts immediately after each first crossing of one unit of summed $H$, restarting the count. Use the translated timeout of the crossing interval as its cut quote. By compactness of the enlarged quote box, sufficiently many cuts give two cut quotes within $\lambda>0$. Repeat the intervals between them. Their total $H$ is at least one. Writing $v_k=Y_k+z_k$ and $u_k=w_k+z_k$ at phase $k$, the total discrepancy around the period satisfies
$$
J_*=\sum_k\|u_k-v_{k+1}\|_\infty\le e+\lambda .
$$
Indeed the closing discrepancy is bounded by the distance between the cut quotes plus the join just after the earlier cut. The phases count completed intervals. No artificial cutoff is used within a phase.

At every node translate its quote by the same $z_k$ as the interval endpoints. For a pure override with conditional exit probability $q$, evaluating the next live quote or the exit prize gives at most the current translated quote plus $rq$. Translation changes the difference by $-qz_{k,i}$, and the original upper inequality follows from the core Nash tests or the maximum in (1). Under honest play the absolute discrepancy is at most $(r+\delta)q$ by (2). At the final state use the next phase's actual ex ante quote on survival, charging at most $\|u_k-v_{k+1}\|_\infty$ times the probability of survival. This substitution is valid conditionally because the upcoming draw has law $\mu$. The inequalities hold against arbitrary behavioral continuations by conditioning and averaging. They telescope to the interval end by boundedness and the geometric tail of $T$.

### Uniform survival for every deviator

For a player $i$ let $q_{i,k}$ be the probability of a rival quit before or at the final date of phase $k$ when $i$ waits throughout, starting before the draw. Against the prescribed rivals no policy of $i$ survives with greater probability than perpetual waiting, by coupling on the same live paths. In particular $q_{g,k}=H_k$. The honest exit probability $h_k$ satisfies $h_k\ge H_k$. For distinct players $i,j$, $q_{i,k}+q_{j,k}\ge h_k$, since each honest first exit involves a rival of at least one of them and its path up to that exit also occurs in the corresponding waiting comparison. This coupling includes ties.

Whenever $\sum_k q_{i,k}\ge\tau>0$, any deviation survives $l$ full periods with probability at most $\exp(-l\tau)$ from any pre-draw phase. Honest survival has the same bound with $\tau=1$. Telescope the preceding inequalities through whole periods. Exit charges sum to at most $r$ for the deviation and $r+\delta$ for honest play, since the first exits are disjoint. Join charges per traversal are bounded by $J_*$ times the probability of starting it live. The remaining bounded quote vanishes in expectation. Thus at every pre-draw phase the terminal regret of $i$ is at most
$$
2r+\delta+\frac{J_*}{1-e^{-\tau}}+\frac{J_*}{1-e^{-1}} . \tag{4}
$$

Choose periods with $\delta,r,e,\lambda\downarrow0$. The minimum over players of the summed rival probabilities stays bounded away from zero along this sequence. Otherwise some fixed core player $k$ has summed rival probability tending to zero on a subsequence. Its witness $j$ from condition 3 has summed rival probability at least $1-o(1)$, so (4) gives vanishing regret for $j$. Under honest play from the first pre-draw phase, the probability that any rival of $k$ quits before or together with $k$ is at most $\sum_l q_{k,l}/(1-e^{-1})$, by summing the coupling bound over periods. Therefore $j$'s honest terminal payoff is bounded above by $\max_s R_{s,j}(\{k\})+o(1)<0$ for large indices. Its immediate Quit earns zero alone or a nonnegative prize against $k$ alone, and the probability of any other rival joining on this first date is at most $q_{k,1}=o(1)$. This contradicts vanishing regret. We can consequently fix a common $0<\tau\le1$ for the retained periods.

### Every recorded history and the horizon quantifiers

Start in the first phase at each original live state. Use the current interval's recorded live state path at every later history and advance the phase just after each surviving visit to $s_*$. For an original start outside the support of $\mu$, its first interval may contain paths absent from the pre-draw tree. To cover these paths, extend each phase's assignment to each such initial state. For the first kind of arrow, take a finite-depth zero on the separate tree rooted at that state, with the same boundary $w_k$. Existence follows from the total degree computation. A convergent subsequence gives an infinite zero by the same truncation estimates. For the second kind use the same final mix and earlier waiting. Keep these initial trees separate until the first completed interval. All decisions are independent conditional on the public record. The prescriptions apply even after survival with prescribed probability zero.

From any fixed node of a partial interval the same translated comparisons hold, with its own current quote on both sides. The remaining interval ends in expected time at most $D_0$. At its boundary the additional join charge on each side is at most $J_*$. Subsequent whole periods start with a fresh draw. Thus (4) plus $2J_*$ bounds terminal regret at every live history, including every original state. If the period has $p$ intervals, expected time to exit under any unilateral continuation or honest play is at most
$$
D_0\left(1+\frac{p}{1-e^{-\tau}}\right).
$$
Indeed each full period entered live has expected duration at most $pD_0$, and the probabilities of entering successive full periods are bounded by the geometric survival estimates. Absorbing histories have constant receipts.

Extend any horizon-dependent deviation beyond its horizon. Replacing the terminal receipt by the expected $N$-average costs on each side at most $2B D_0(1+p/(1-e^{-\tau}))/N$, counting the exit date among the live dates. This is uniform over histories and deviations. The terminal regret bound tends to zero along the sequence. Take a convergent subsequence of the bounded honest terminal payoff vectors at all original states and fix its limit before choosing a tolerance. For each tolerance take a sufficiently late period so both the terminal regret bound and the root distance to this limit are below one third of it. Choose one cutoff so the average correction on each side is also below one third. The resulting profile and cutoff satisfy both required comparisons. $\square$

## Strategic choices of the live successor

**Extension.** Give every player, including $g$, any nonempty finite set of safe labels at each state in place of Wait. Preserve the exit prizes and conditions 1–3 above, with the exit means independent of safe labels. A joint safe tuple $a$ leads from $s$ to a live state with law $P_s(a,\cdot)$. At $s_*$ all these laws are the same $\mu$. At every other state assume all safe rows have the same support for that state and the resulting directed graph is irreducible. For a possible live edge define
$$
\rho(s,t)=\frac{\min_a P_s(a,t)}{\max_a P_s(a,t)}>0.
$$
Assume some $\kappa>0$ bounds from below the product of the $\rho$'s on every path beginning in the support of $\mu$ up to and including its first visit to $s_*$, or any prefix of such a path. The empty product is one. This holds, for example, if the number of visits to states where safe choices change the transition probabilities is uniformly bounded before the return. The exact target with a common cutoff at every history holds for this class as well.

The strategy will use the state record within the interval and ignore the safe labels in that record. Deviations may use all the labels. The minimum probabilities on the finitely many edges of chosen paths to $s_*$ give the same uniform geometric tail under **every** joint safe policy. In particular the bound $D_0$ can again be chosen independently of the entry history and subsequent choices.

### The additional Nash coordinates

At every state-path node add a simplex coordinate $\alpha_i$ for each player's distribution of safe labels conditional on choosing safe. Retain that coordinate even for a sure quitter. Let $c_i(a_i)$ be the expected next quote of $i$ conditional on a safe tuple, fixing its label to $a_i$ and drawing the others from $\alpha_{-i}$ with the actual transition law. At the final node this is $w_i$. Put
$$
\bar c_i=\sum_{a_i}\alpha_i(a_i)c_i(a_i),\qquad m_g=\max_{a_g}c_g(a_g).
$$
Use $f=f(m_g)$ as the prescribed probability that $g$ quits. The backward equations are
$$
y_g=L_g+C\max(0,m_g),\qquad
y_i=L_i+C\big(f b_{s,i}+(1-f)\bar c_i\big)\quad(i\le n).
$$
Require $\alpha_i$ to maximize the linear score with coefficient vector $(c_i(a_i))_{a_i}$ over its simplex for every player, including $g$. Require the core quit probabilities to satisfy the binary Nash inequalities using the gains of Quit over the mixture of safe labels at the prescribed $\alpha_i$. These gains hold the rivals' current choices, including $f$, fixed when evaluating an override.

These tests cover every pure action. For a core player $i$ the part of the safe payoff depending on its own label is its $c_i(a_i)$ multiplied by $(1-f)\prod_{j\le n,\ j\ne i}(1-p_j)\ge0$. All other terms are independent of that label. Thus the prescribed safe mixture is optimal among safe actions even when the multiplier is zero. The binary comparison now covers Quit. Player $g$ has $\bar c_g=m_g$ at a zero, so its honest error is at most $\delta C f$ as in (2), and every pure action respects its upper quote. This remains valid when a chosen safe label changes the entire distribution of the next state.

For arbitrary assignments the $g$ recursion uses a finite maximum over labels. The difference between two truncations is bounded by $2B$ times the maximal probability of surviving the earlier cutoff under safe policies. This follows by backward iteration, bounding the difference of maxima by the maximum absolute difference and dropping the factor $C\le1$. The uniform tail bound and the finite-prefix argument for (1) then give continuity and convergence of all the core recursions and label scores at each fixed node. The weight $H$ now uses $g$ always safe with its prescribed conditional safe labels. Its truncation has the same tail bound. Common support implies that $H=0$ still forces zero core hazards everywhere. Indeed a state path to the first positive hazard has positive probability under every assignment of safe labels. With all core hazards zero, every quote is $w$, by the constant finite truncations, and $f=0$.

For the finite Nash map use the product of the core probability intervals and all safe-label simplexes. Project onto it by Euclidean projection, and in the added coordinates use the label score vectors in place of the binary gains. The identity $x=\Pi(x+d)$ is equivalent to $\langle d,z-x\rangle\le0$ for every feasible $z$, by the nearest-point characterization of convex projection. Thus zeros enforce exactly the stated tests. In the ambient box $(-1,2)^{d_m}$ the same homotopy into the product gives total degree one even though each simplex lies in a proper affine subspace. Embed omitted nodes by zero hazards and any fixed safe mixtures.

At $u$ select the entire zero-hazard face along with the zeros whose output lies in $D$. All safe mixtures are allowed on that face because each next quote equals $u$. At $u+\lambda\mathbf1$ with $\lambda>0$, induction from the last date shows that every finite zero has all hazards zero and arbitrary safe mixtures. At each step the continuation is constant across states and labels, so condition 2 applies to the binary game. All those embedded assignments lie in the selected neighborhood at $t=0$. The positive-timeout homotopy therefore gives selected degree one. The singleton ray and final-state mix use arbitrary safe mixtures with constant continuation quotes. The first-date small-weight estimate still holds because $\max(0,m_g)\ge0$. The isolation and finite-to-infinite argument consequently apply with the whole zero-hazard face in place of the single zero assignment. This proves the potential contradiction and produces periods with the same small join and translation bounds.

### Survival when a deviation redirects play

For each phase $k$ define $q_{i,k}$ using a player who stays safe with its prescribed conditional safe mixture. The simultaneous coupling through the first honest exit still gives $q_{i,k}+q_{j,k}\ge h_k\ge H_k$ and $q_{g,k}=H_k$. We claim that **every** deviation of $i$ exits in this phase with probability at least $\kappa q_{i,k}$ from the pre-draw start, conditional on any preceding record.

At each history redirect the deviator's Quit probability to one fixed safe label available there. Until the first intended Quit the paths can be coupled, so the replacement can only increase survival. For a policy that stays safe, sum the probabilities of each possible state path ending at its first rival quit. On each earlier date the chance of no rival quit, conditional on the state prefix, is the same as in the reference policy because the rivals ignore recorded labels. Conditional on all players being safe, the probability of the next state $t$ from $s$ is a convex combination of the safe transition probabilities even after conditioning on the full past. Hence it is at least $\rho(s,t)$ times the corresponding reference probability. The current probability of a rival quit at the last node is again the same for both policies. By multiplication the probability of each such path is at least $\kappa$ times its reference probability. Zero reference terms need no comparison. Summation proves the claim, including for policies using past labels or changing behavior with the horizon.

Accordingly the deviation term in (4) has denominator $1-e^{-\kappa\tau}$ when $\sum_k q_{i,k}\ge\tau$. The honest denominator stays $1-e^{-1}$. If a core player's reference sum tends to zero, its witness from condition 3 has reference sum at least $1-o(1)$, so the same contradiction follows from this modified estimate. In that argument the honest first-exit coupling uses the reference mixtures, and the immediate Quit test precedes any possible redirection. Hence all reference sums have a common positive lower bound along the retained periods. At partial histories the local comparisons use the deviator's actual successor distribution. At the next visit to $s_*$ the common law $\mu$ restarts the full-period bound. Replacing $\tau$ by $\kappa\tau$ in the duration estimate and retaining the partial-interval join charges proves the same all-history and fixed-root assertions. $\square$

For instance use live states $s_*,x,y$ with the strict four-core table and positive singleton prizes for $g$. After safe play at $s_*$ move to $x$, and at $y$ move to $s_*$. At $x$ give each player two safe labels, 0 and 1. If their sum is even, move to $y$ with probability $1/3$, and if odd with probability $2/3$, moving to $s_*$ otherwise. Each player can change the successor law. The only nontrivial edge ratios are $1/2$ on the outgoing edges of $x$, visited once per interval, so $\kappa=1/2$ works. The exit tables at $x$ and $y$ may use different positive core rescalings and different collision prizes for $g$.

## Controlled loops with a low rival singleton

**Second extension.** Retain the common support, irreducibility and final law $\mu$ of the safe-label game. Drop the bound on products of edge ratios and replace condition 3 by the following assumption. For each core $i$ there is a number $\ell_i\le0$ bounding below every mean exit receipt of $i$ when $i$ stays safe. In some state $s(i)$ of positive $\mu$-mass a core rival $j(i)$ quitting alone pays $i$ exactly $\ell_i$. Then the exact target again holds with a common cutoff at every history.

For instance use the original unscaled strict core table, so $\ell_i=-1$ for every $i$ and either neighbor supplies the required singleton. Use states $s_*,x$, moving to $x$ after safe play at $s_*$. At $x$ let the parity of the safe labels choose probability $1/3$ or $2/3$ of staying at $x$, returning to $s_*$ otherwise. This permits arbitrarily many changes to the live successor law during one interval, and the product of the edge ratios on $m$ consecutive self-transitions is $2^{-m}$.

### Counting exits on paths common to all policies

Intersect the timeout set $K$ with $w_i\ge\ell_i$ for all core players. At any infinite zero, every current core quote $y_i$ has this lower bound. Indeed, telescope the unshifted core inequalities within the interval against always staying safe, including from any node. The interval ends almost surely with a bounded tail, and every possible mean prize or timeout in this comparison is at least $\ell_i$. The additional final-state mix also respects the bound. Thus the outputs used in the potential proof are still in the new box whenever $Y_g\ge0$. The singleton ray from $F$ remains feasible, since its actor gets zero and every other core player stays safe.

Define the substochastic kernel
$$
Q(s,t)=\min_a P_s(a,t).
$$
For counting only, draw the first state from $\mu$ and at each subsequent live transition use $Q$, stopping the count without an exit on the missing row mass. Stop at the last date as before. Use the actual prescribed quit probabilities along these state paths. Write $H^0$ for the chance of a core quit in this experiment with $g$ always safe. For each player $i$, let $q_i^0$ be the chance of a rival quit with $i$ always safe, and let $h^0$ be the chance of an honest exit in the experiment. Conditional safe labels play no role in the transitions of this experiment.

The artificial path can be sampled all the way to its first missing transition or visit to $s_*$, independently of the uniform random variables used for the players' quit decisions. Couple the experiments by this path and these same random variables. If a core quit occurs against a safe $g$, an honest exit occurs by then, possibly earlier by $g$. At the first honest exit at least one of any two distinct players $i,j$ has a quitting rival. For that player the waiting experiment has identical earlier quit decisions and that rival still quits. Hence
$$
q_g^0=H^0,\qquad q_i^0+q_j^0\ge h^0\ge H^0\quad(i\ne j). \tag{5}
$$
In the physical game every unilateral policy of $i$ exits with probability at least $q_i^0$ from the pre-draw start. Redirect the policy's Quit probabilities to safe labels as before. Along each prefix the physical transition probabilities conditional on remaining safe dominate $Q$ entrywise, and the rivals' quit probabilities depend only on the state path. Multiplication and summation over the first-rival-quit paths give the bound. The same argument gives physical honest exit probability at least $h^0$.

Use $H^0$ as the arrow weight throughout the potential and degree proof. It is continuous by finite truncation, since $Q$ is dominated by any fixed safe kernel with the uniform return tail. The small-weight estimate still uses $\mu_s h_s\le H^0$ on the first date. If $H^0=0$, every core hazard at every node is zero. Otherwise a path to a first positive hazard has positive initial mass and a product of strictly positive $Q$ entries by common support. The counting experiment overrides $g$ to safe at **all** earlier nodes, even if $f=1$ there. Thus that first hazard gives strictly positive $H^0$. In particular any limit of first-kind assignments with $H^0\to0$ has zero core hazards everywhere, hence constant continuation $w$ and $f=0$ by the backward equations. The zero-hazard face and the degree argument are the same as in the safe-label extension. We obtain periods with $\sum_k H_k^0\ge1$ and the same translated comparisons and join bound.

### Protecting the one possible exception

For a fixed period let $a_i=\sum_k q_{i,k}^0$. By (5), $a_g\ge1$ and at most one core player has $a_i<1/2$. Honest play survives a full period with probability at most $e^{-1}$, and every deviation by a player with $a_i\ge1/2$ survives with probability at most $e^{-1/2}$. All the preceding terminal comparisons therefore apply to these players with $\tau=1/2$. If there is no exception, use the period as it stands.

Otherwise call the exceptional core player $i$, let $j=j(i)$ and let $s=s(i)$. At the first date of one fixed phase per period, only if the state is $s$, give $j$ an extra independent chance $\beta\in(0,1)$ to quit. Equivalently replace its distribution by $\beta$ on Quit plus $1-\beta$ times its former distribution. Use the same rule after every recorded history with this phase and first state, and keep the original continuation prescriptions on survival. This uses only independent behavioral choices. Against any deviation by $i$ a traversal from a pre-draw phase survives with probability at most $1-\mu_s\beta$, since reaching the designated phase live gives a fresh draw from $\mu$.

At a changed node fix any pure action of $i$ and denote the exit probabilities before and after the change by $q,q'$. Then $q'\ge q$. In the extra-Quit branch, if $i$ stays safe and all players other than $i,j$ stay safe, its mean receipt is $\ell_i\le y_i$. The complementary event has probability at most $q$, including when $i$ itself quits. Thus the extra branch pays at most $y_i+2Bq$ in expectation. The original action pays at most $y_i$ with the unshifted next quote. After mixing and translating, the upper error is at most
$$
2B\beta q+rq'\le (2B\beta+r)q'.
$$
In particular this cost is paid only on the scale of actual exits, even if $i$ repeatedly redirects the next state to avoid other departures.

For honest play and for deviations by any player other than $i$, couple the new prescription to the old one from the specified history. A first difference can occur only at an extra Quit, which ends play. Under a deviation by $j$ itself the opponents are identical and the same deviation gives exactly the same law. For all these comparisons the expected number of designated opportunities before exit in the old process is at most
$$
C_0=1+\frac{1}{1-e^{-1/2}},
$$
allowing one in the partial interval and at most one per subsequent traversal. The expected terminal receipt changes by at most $2B C_0\beta$ on each side. Thus the regret bound for every player other than $i$, **including $j$**, is (4) with $\tau=1/2$ plus $2J_*+4B C_0\beta$. The coupling starts afresh at any feasible history, even after a prescribed quit failed to occur.

For $i$, use the new upper inequality against its deviation and the old honest lower inequality, with the honest coupling correction. From any partial interval both estimates start at the same translated quote. The upper exit charges sum to at most $r+2B\beta$ and the old honest exit charges to $r+\delta$. There is at most one initial join charge on each side before the fresh draws. Summing the remaining joins over traversals with the respective survival bounds gives regret at most
$$
2r+\delta+2B(1+C_0)\beta+
J_*\left(2+\frac{1}{\mu_s\beta}+\frac{1}{1-e^{-1}}\right).
$$
Take $\beta\downarrow0$ with $e+\lambda=o(\beta)$. There are only finitely many possible $s(i)$, all of positive $\mu$-mass. Both regret bounds vanish. Under the modified prescription honest play and all nonexceptional deviations end no later in the coupling than in the original comparison. For $i$ use the new survival estimate. Thus the expected duration from any history is at most
$$
D_0\left(1+\frac{p}{\min\{1-e^{-1/2},\mu_s\beta\}}\right)
$$
for a changed period. The same finite-horizon correction and extraction of one limiting root vector from the resulting profiles prove the claim. $\square$

**A later low singleton also suffices.** The state $s(i)$ can be anywhere in the live set. By irreducibility choose one finite path $s_0,\ldots,s_d=s(i)$ starting in the support of $\mu$ and avoiding $s_*$ before its last node. Such a path follows the segment after the last departure from $s_*$ on a walk to $s(i)$, using a return walk when $s(i)=s_*$. Put the extra chance to quit at exactly this state prefix in the designated phase. The probability of an exit in that phase under any deviation by $i$ is at least
$$
\beta\,\mu_{s_0}\prod_{l<d}Q(s_l,s_{l+1}).
$$
At the last node this follows from the extra Quit. At an earlier node an immediate exit counts in full, while conditional on no exit the chance of the specified next state is at least the corresponding entry of $Q$. Backward induction proves the bound. Substituting the positive path mass for $\mu_s$ in the preceding estimates proves the assertion. There is still at most one extra opportunity per traversal.

## Safe labels that also change prizes on exit

Both safe-label extensions allow the core receipts on a nonempty core exit to depend on the full action tuple. The receipt of $g$ on such an exit may depend on the core tuple but must be independent of $g$'s action. Keep the $g$-only exit vector $(b_s,0)$ fixed. Impose the core sum, own solo, singleton and relevant rival bounds on every tuple to which they apply. A sole core quitter earns zero even when $g$ quits too. In the controlled-loop extension this includes the low singleton at its chosen state for every labeling of the remaining players.

Use condition 2 in the labeled stage game. At a strictly positive common timeout and for any fixed safe mixture of $g$, every core Nash product must have zero quit hazards. On the specified boundary require a singleton ray with fixed conditional safe mixtures for all players, at one state of positive $\mu$-mass. At a sure quitter one may specify a best conditional safe mixture separately. These are tests on the one-stage table with a common continuation vector after a safe tuple.

To prove the extension, use $L_i=\mathbb E[\mathbf1_{\{A\ne\varnothing\}}R_{s,i}]$ in the backward equations, integrating all the labels and the action of $g$. For $g$ this term is independent of its own action, so the same maximizing score $m_g$, continuous $f$ and error bound (2) apply. For core player $i$ use as each simplex score the **entire** expected payoff of that pure safe action against the prescribed rivals, using the prize on exit and the expected next quote otherwise. Hold all rivals' laws fixed in this calculation. Compare Quit to the prescribed mixture of these scores for the binary gain. The projection equations now make the safe mixture optimal among safe labels and enforce the full unilateral inequalities. The scores are continuous by the same finite-prefix and tail estimates, since changing future quotes affects the bounded prize expectations only through the continuous prescribing rule.

With no core hazards and a nonnegative timeout the only realized outcome is safe continuation, so all safe mixtures are still allowed on the zero-hazard face. At a strictly positive common timeout, backward induction uses the new condition 2. On the singleton ray all later continuations are constant, and the fixed mixtures give an affine output of the same form with the conditional mean prize. The final-state mix uses only the fixed $g$-only vector. These checks preserve the selected degree. The survival comparisons involve only the probabilities of exits and safe transitions. The terminal comparisons use the new full scores and the uniform rival bounds, so they give the same conclusions after every recorded history.

For an explicit instance, in the two-state controlled loop above add $1/4$ to a core player's own receipt at $x$ when it uses safe label 1 and a core rival quits. At $s_*$ retain the original prizes. Against a safe $g$ in the stage test with constant timeout, label 1 at $x$ maximizes every core player's safe score. Relative to the strict table, its Quit gain falls by one fourth of the probability of a rival core quit. The weighted gain inequality still excludes two actors at nonnegative timeouts. A singleton actor requires zero timeout and its successor's constraint becomes $(10-1/4)t\le(1-t)w_{i+1}$, giving the required ray with label 1 for every safe core choice. The floor $-1$ remains available on a neighbor's singleton at $s_*$. At $x$ the very same label now changes the live successor distribution on a safe tuple and the player's receipt on a rival exit.

These arguments use an actual common return law. If a safe override can prevent a return or remove a path on which all rival hazards occur, the survival proof requires a separate argument accounting for the physical rewards on continued play.
