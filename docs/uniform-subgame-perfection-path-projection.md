# Projecting sublevel paths in signed binary quitting games

**Theorem (paper proof).** Consider an ordinary finite binary quitting game with one live state. At each date players independently choose Quit or Wait conditional on the public record. A nonempty quitting set $S$ ends the game at a permanent prize vector of mean $R(S)$, and unanimous Wait earns the vector $c$ and stays live. Subtract each player's own solo prize from all of that player's rewards, so $R_i(\{i\})=0$. Put
$$
D=\{d:c_d>0,\ R_d(\{j\})>0\text{ for every }j\ne d\}.
$$
Suppose for every $d\in D$ and $j\ne d$,
$$
R_j(\{d\})\ge0,\qquad R_j(\{j,d\})\le0. \tag{1}
$$
Then the [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds, with a common cutoff over all histories. Prizes on sets of three or more quitters are arbitrary. So are pair prizes to $d$ against a player outside $D$, and the table among players outside $D$ can be any signed table consistent with the definition of $D$.

Call $D$ the interrupters and its complement $I$ the core. If all $c_i\ge0$, perpetual Wait suffices since a lone Quit pays zero. Otherwise $I$ is nonempty. A one-player game is immediate, so take at least two players. Let $B>1$ strictly bound all absolute rewards and prizes. Use the box $K=[-B,B]^{I\cup D}$, its nonnegative part $A$, and
$$
d_I(w)=\min_{i\in I} w_i,\qquad F=\{w\in A:d_I(w)=0\},\qquad A_*=\{w\in A:d_I(w)>0\}.
$$

We use [Schiffner's sublevel argument](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/QuittingGames/Topology.lean) with the collar only at $F$. The degree is taken over full sublevel components in $K$. To descend to a lower level, we will project a path in such a component into $A$, even when several interrupter quotes turn negative along that path. Small forced core probabilities keep the all-Wait zero isolated on $A_*$, including where interrupter quotes are zero.

## The one-stage map and three kinds of arrows

Fix $0<\eta<1$ and take $0<\rho<\eta/(8Bn)$, where $n=|I\cup D|$. Given an input $w\in K$ and quit probabilities $p$, pay $w$ at unanimous Wait. Write $Q_j,W_j$ for the values of Quit and Wait against the actual rivals, $g_j=Q_j-W_j$, $f=\max_{d\in D}p_d$ (zero for empty $D$), and $H=1-\prod_j(1-p_j)$. Let $\Pi$ denote projection onto the unit interval or cube. Define the continuous self-map of the cube
$$
T_{w,i}(p)=\max\{\rho f,\Pi(p_i+g_i)\}\quad(i\in I),\qquad
T_{w,d}(p)=\Pi(g_d/\eta)\quad(d\in D).
$$
Call the fixed points zeros, using the degree map $z\mapsto z-T_w(\Pi z)$ on $(-1,2)^n$. The total degree is one by homotoping the subtracted map to zero inside the cube. At the zero product $p=0$ the fixed-point condition is exactly $w\in A$.

An arrow specifies a product, a current quote $Y\in K$ and a weight $h$. For every arrow and each pure action with conditional exit probability $q$, the expected prize or surviving input is at most $Y_j+\eta q$. The honest evaluation differs from $Y_j$ by at most $\eta H$. We verify these comparisons for each kind.

**Map arrows.** Use any zero. Give the core its honest one-stage evaluation, and put $Y_d=\max(Q_d,W_d)$. Take $h=H$. For a core player a positive gain forces sure Quit, and a negative gain forces $p_i=\rho f$. In the latter case Wait beats honesty by at most $2B\rho f\le\eta q$ since some interrupter quits with probability $f$ if $f>0$. For an interrupter the honest shortfall is zero unless $0<g_d<\eta$, when it is $(1-p_d)g_d\le\eta p_d$.

**Core rays.** At any $b\in F$ with $b_i=0$ for $i\in I$, let $i$ alone quit with probability $0<t\le\eta/(2B)$. Use $Y=b+t(R(\{i\})-b)$ and $h=t$. The actor is indifferent. Each other player waits, and the gain from immediate Quit is at most $2Bt$ since the timeout is nonnegative. Quit has exit probability one.

**Projection arrows.** Write $b^d_d=0$ and $b^d_j=\max\{\eta,R_j(\{d\})\}$ for $j\ne d$. Whenever $w_d\le0$ with $d\in D$, let only $d$ quit, with any probability $s\in[s_d(w),1]$, where
$$
s_d(w)=\max\left\{\Pi(-w_d/\eta),\quad
  \max_{j\ne d}\frac{(-w_j)_+}{b^d_j+(-w_j)_+}\right\}.
$$
Give this arrow weight zero, and use output
$$
B_d(w,s)_d=0,\qquad B_d(w,s)_j=(1-s)w_j+sb^d_j\quad(j\ne d).
$$
This output lies in $A$. Every rival's immediate Quit pays $sR_j(\{j,d\})\le0$ by (1). Its actual Wait value, also its honest value, lies between its quote minus $\eta s$ and its quote. Player $d$ can secure zero, its optimal value, and its honest shortfall $(1-s)(-w_d)$ is at most $\eta s$ by the first term in $s_d$. In particular the choice $s=1$ gives $b^d$. The positive lower bound on $b^d_j$ is used only in the projection quotes, so physical solo receipts of zero remain available in the final implementation.

### Isolation of the all-Wait zero

For every $\alpha>0$ there is $h_\alpha>0$ such that throughout $\{w\in A:d_I(w)\ge\alpha\}$ all nonzero products solving $p=T_w(p)$ have $H\ge h_\alpha$. The zero product has index one there. In fact consider $p=\lambda T_w(p)$ for any $0\le\lambda\le1$. For small $H$ every core gain is strictly negative uniformly on this input set by continuity at $p=0$. Thus $p_i\le\rho f$ for $i\in I$, since otherwise $T_{w,i}(p)<p_i$. If $f>0$ take $d$ attaining it. A sole rival interrupter gives $d$ a nonpositive joining gain by (1), and no rival exit gives gain $-w_d\le0$. A core attempt has probability at most $n\rho f$, and two or more rival interrupters attempt with probability at most $\binom n2 f^2$. Hence
$$
\eta f\le g_d\le 2B\left(n\rho f+\binom n2 f^2\right),
$$
impossible for small positive $f$. If $f=0$ the core bound forces $p=0$. This isolates zero uniformly through the homotopy to the identity degree map.

## Two paths in a potential sublevel

Suppose a continuously differentiable $V$ on the ambient space satisfies
$$
V(Y)\le V(w)-h \tag{2}
$$
on every arrow. Put $O_a=\{w\in K:V(w)<a\}$. Its components are relatively open and polygonally connected because each point has arbitrarily small relatively open convex neighborhoods in $O_a$.

### Projecting a path to the nonnegative chamber

If a component contains $u\in A_*$ and meets $F$, there is a path in that component from $u$ to $F$ staying in $A_*$ until its endpoint. Start with a polygonal path to $F$. Follow it in $A$ until reaching $F$ or until some interrupter quote is about to turn negative. A core quote cannot turn negative first without reaching $F$.

Choose an interrupter $d$ entering a negative interval and, through the end of that interval, replace the original path point $w$ by $B_d(w,s_d(w))$. This replacement is continuous, starts at the original point and lies in $A\cap O_a$ by (2). Stop if it reaches $F$. At the end of the interval $w_d=0$. If $w\in A$, the replacement equals $w$ and we resume the original path. Otherwise $s_d(w)>0$, and a rival $j$ with $w_j<0$ realizes the maximum defining $s_d(w)$. Its coordinate at the replacement $y$ is zero. Unless we have reached $F$, this rival is another interrupter $k$.

To switch projections, connect $y$ to $b^k$ by $B_k(y,s)$ for $0\le s\le1$, possible because $y\in A$ and $y_k=0$. Then connect $b^k$ to $B_k(w,s_k(w))$ by decreasing $s$ from one to $s_k(w)$ at the original $w$. Throughout the first segment $V\le V(y)$ and throughout the second $V\le V(w)$, by (2). Both segments stay in $A\cap O_a$. Continue projecting with $k$ through the end of its current negative interval. Each projection consumes the rest of a distinct negative interval of a coordinate of the original polygonal path. There are only finitely many such intervals. Stopping at the first encounter with $F$ proves the claim.

### Descent near a zero core coordinate

There are constants $\alpha,c>0$ with the following property. From any $w\in A_*$ with $r=d_I(w)\le\alpha$ there is a path to $F$ in $A_*$ up to its endpoint, with $V\le V(w)$ throughout. On an initial part $d_I\ge r/2$, and on the remaining part $V\le V(w)-cr$. We give the local argument of [Schiffner's collar](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/QuittingGames/Collar.lean) for the present face.

Fix $b\in F$ and let $L=\{i\in I:b_i=0\}$. If $\partial_iV(b)>0$ for some $i\in L$, lower $w_i$ to zero starting from nearby $w$. The derivative in this direction stays at most $-\partial_iV(b)/2$. The first $r/2$ units preserve $d_I\ge r/2$, giving the claim with $c=\partial_iV(b)/4$.

Otherwise choose $i\in L$. The core ray gives $DV(b)(R(\{i\})-b)\le-1$. In this direction replace negative entries at coordinates of $L$ by zero. The derivative along the resulting direction $v$ is still at most $-1$ since the corresponding partial derivatives are nonpositive. We have $v_i=0$. At every zero interrupter coordinate the direction is positive by the definition of $D$. At every upper face it is negative by the strict reward bound. Thus for some fixed small $t>0$ and all $w\in A_*$ sufficiently near $b$, the segment to $w+tv$ lies in $A$, preserves $d_I\ge r/2$ and has derivative along $v$ at most $-1/2$. Indeed the coordinates in $L$ never decrease, and all other core coordinates stay uniformly positive after shrinking $t$ and the neighborhood. Then lower coordinate $i$ to zero. It still equals $w_i$, so by boundedness of the gradient on $K$ this last segment costs at most $t/4$ after shrinking the neighborhood. The final part has $V\le V(w)-t/4$ and $r\le1$ locally. This gives $c=t/4$. A finite cover of $F$ and compactness of $A$ give uniform constants.

## Degree descent

For a component $C$ of $O_a$ select the map zeros with $Y\in C$. At inputs in $C$ every map zero outputs into $O_a$ by (2), so the selected and complementary zero graphs are relatively open and closed. Their selected degree is constant on $C$. Indeed, at a fixed input enclose the two compact sets of zeros in disjoint open neighborhoods with disjoint closures in the degree box. They still contain the respective groups at nearby inputs by compactness of the cube and closedness of both graphs. Excision and homotopy invariance on small input segments give local constancy. We will also use this reasoning for **nonzero** products selected by $Y\in C$ along a path in $A_*$ on which every nonzero product outputs into $O_a$. The path need not be in $O_a$. The isolation estimate separates the discarded zero product locally along it.

Call $C$ marked if it meets $F$ and has selected degree one. Above $\max_K V$ the whole box is marked. Let $a_0$ be the infimum of levels with a marked component, bounded below by $\min_K V$. On any marked $C$, the potential attains a minimum at some $u$ by compactness of $K$ and relative closedness of $C$ in $O_a$. The degree gives a selected zero there, and each selected zero must have $H=0$ by (2). Thus $u\in A$. It cannot lie in $F$ because a short core ray stays in $C$ and decreases $V$. Therefore $u\in A_*$.

There is no marked component at $a_0$. Otherwise join its minimizer to $F$ inside it. The compact path lies in a smaller strict sublevel. Its component there is contained in the original component and at $u$ still selects exactly the zero product, of index one. This contradicts the infimum.

Take a marked component at level
$$
a_0<a<a_0+\min\{h_{\alpha/2},c\alpha\}.
$$
Its minimizer $u$ has $d_I(u)>\alpha$ by the descent near $F$, since a path with lower endpoint and $V\le V(u)$ would stay in its component. Project a path from $u$ to $F$ as above and stop at the first $w$ with $d_I(w)=\alpha$. From $w$ use the descent near $F$. Its final part lies in a single component $C_0$ of $O_{a_0}$ meeting $F$, because $V\le V(w)-c\alpha<a_0$. This component is contained in the original one. Stop at a point $w'$ of that final part just before $F$, so $w'\in A_*$.

Along the resulting path from $u$ to $w'$ every nonzero map product has output in $O_{a_0}$. Up to the final part the hazard is at least $h_{\alpha/2}$ and $V<a$. On the final part the input is already below $a_0$. Thus the degree of nonzero products with output in $C_0$ is constant along the path. At $u$ it is zero by minimality on the original component. At $w'$ the zero product also outputs into $C_0$ and adds one. Hence $C_0$ is marked, a contradiction. This rules out (2).

## Returning to physical play

By the [translated-chain and smoothing argument](uniform-subgame-perfection-safe-degree.md#from-the-contradiction-to-physical-calendars), at every fixed $\eta,\rho$ and arbitrarily small translation radius $r>0$ and join budget $J>0$ there is a periodic list of arrows whose total weight is at least one, with sup-norm translations at most $r$ applied equally to both endpoints of each arrow and total join discrepancies at most $J$ including the wrap. Indeed a bound on total weight at a fixed positive join budget would give (2) by smoothing, and cutting long lists at successive unit weights gives the required return. The proof uses only bounded endpoints and weights in $[0,1]$.

Write $q_j(t)$ for the probability of a rival quit at date $t$ of the period. On each map arrow, for every $d\in D$ we have $q_d\ge\rho f$ by any core probability and $H\le q_d+f$. The core rays give $q_d=H$ and the projection arrows have weight zero. Thus $\sum_t q_d(t)\ge\rho/(1+\rho)$ for every interrupter. Honest summed hazard is at least one.

Take $\eta\downarrow0$, choose $\rho$ as above and take $\tau\downarrow0$ with $\tau<\rho/(1+\rho)$ and $r,J=o(\tau)$. For each player with $\sum_t q_j(t)\ge\tau$ the one-stage comparisons give terminal regret from every phase at most
$$
2(\eta+r)+\frac{J}{1-e^{-\tau}}+\frac{J}{1-e^{-1}}.
$$
Indeed translation adds at most $r$ times the exit probability to each conditional comparison. The exit charges sum to at most $\eta+r$ per side, and joins are charged on survival. Survival over each full traversal is at most $e^{-\tau}$ under any unilateral continuation and $e^{-1}$ honestly. This proves the estimate by telescoping even for a deviation chosen separately for each horizon.

If some player $i$ fails this test, it is a core player with summed own hazard at least $1-\tau$. Use the [solo repair](uniform-subgame-perfection-quitting-chains.md#signed-binary-quitting-with-a-rival-who-can-supply-the-low-price-alone). Explicitly, delete all hazards except $i$'s. For honesty and every other player's deviations the change in outcome probability under coupling is at most $\tau/(1-e^{-(1-\tau)})$ by summing over traversals until $i$ quits. Every other player faced summed rival hazard at least $1-\tau$, so the resulting solo calendar has vanishing regret for them. Choose any phase where $i$'s hazard is positive, say $\beta$, and repeat that single phase. Every rival's planned quit date now yields a convex combination of the solo receipt and the immediate Quit receipt from that phase, so the same regret bound applies.

If $c_i\le0$ the solo actor cannot improve by waiting. Otherwise, by $i\notin D$, some rival's solo prize pays $i$ at most zero. Give that rival a stationary hazard $0<\xi=o(\beta)$. For the other players' tests and honest payoffs the coupling cost in probability is at most $\xi/\beta$ up to $i$'s first quit. For $i$ a planned quit date now gives at most $B\xi$ since a preceding rival exit pays at most zero and the probability of a tie at the planned date is at most $\xi$. Thus all regrets vanish.

In the proper calendars expected live duration is uniformly bounded over phases and unilateral policies at each fixed accuracy by the geometric survival estimate. In the pure solo repair with $c_i\le0$, this bound applies to honesty and all rivals' deviations, while the solo actor's own expected average is at most zero up to the exit-date correction $2B/N$. For the other comparisons the correction from terminal payoffs to physical averages is at most $2B$ times the mean live duration including the exit date divided by $N$. The public live date supplies a phase after every feasible history, even after zero-probability survival. Take a convergent subsequence of the honest initial terminal vectors, fix its limit before the tolerance, and then choose a sufficiently accurate calendar and a common sufficiently large cutoff. Restoring the subtracted constants gives the stated result. $\square$

## Fewer rows need the projection test

For each player $j$ let $\mu_j$ be the infimum, over independent stationary rivals with positive exit probability, of the larger of the immediate Quit payoff and the conditional mean waiting prize on rival exit. Use the [solo interruption test](uniform-subgame-perfection-global-selection.md#a-test-for-interrupting-a-dominant-quitter)
$$
\Phi_i=\min_{t\in[0,1]}\max_{j\ne i}
       \big(t R_j(\{i,j\})-R_j(\{i\})\big).
$$

**Corollary.** It suffices to test the columns
$$
D'=\{d\in D:\mu_d\le0,\ \Phi_d<0\}.
$$
For each $d\in D'$ and each $j\ne d$ with $\mu_j\le0$ impose (1). For $j$ with $\mu_j>0$ require only $R_j(\{j,d\})\le R_j(\{d\})$.

**Proof.** First fix a small $\zeta>0$. In each column $i\in D$ with $\Phi_i\ge0$, lower the nonowner entries of $R(\{i\})$ by $\zeta$. For every hazard $t$ in that column a rival's immediate Quit now beats its solo receipt by at least $\zeta$. All previously available cheap rival singletons remain cheap. The $\mu_j$ change by at most $\zeta$ because each of the defining evaluations does, and they can only decrease. Take $\zeta$ small enough that the positive $\mu_j$ remain positive and every player in $D'$ still receives strictly positive prizes from every rival singleton. The columns in $D'$ are unchanged. In the rest of the proof use the perturbed game and its $\mu_j$.

Use $D'$ as the interrupters, and all other players as the core. On rows with $\mu_j>0$ restrict the box to $[\mu_j,B]$. For any rival $i$, facing just that rival's hazard tending to zero gives $\mu_j\le\max\{0,R_j(\{i\})\}$, hence $R_j(\{i\})\ge\mu_j$ on these rows. If every core row has $\mu_j>0$, take an actor $i$ with $c_i<0$. A small stationary hazard of $i$ alone works, since every rival receives a strictly positive solo receipt and its immediate Quit payoff tends to zero. Otherwise $F$ is nonempty in the restricted box.

Use the same map, now with the narrower input box. On core rows with $\mu_j>0$ use $\max(Q_j,W_j)$ as the map output. This is at least $\mu_j$. With no rival exit, waiting earns the timeout. With positive rival exit probability, either immediate Quit or the conditional mean waiting prize is at least $\mu_j$, and the unconditional Wait value in the latter case averages that prize with the timeout. The honest shortfall from using the maximum is at most $2B\rho f\le\eta H$ as before. The core rays preserve these floors by the singleton bound. At a projection arrow such a row already has $w_j>0$, hence never binds the maximum in $s_d$. Its output is at least $\mu_j$ and at least $sR_j(\{j,d\})$ by the weakened inequality. All the other comparisons hold as above.

At a lower face $b_j=\mu_j>0$ the core ray direction in coordinate $j$ is nonnegative by the same singleton bound. In the descent argument the lowered coordinate has zero value at the reference point, hence has unrestricted lower face $-B$. The isolation, path projection and degree arguments therefore apply on the smaller box.

Finally, each positive-$\mu_j$ row has honest terminal payoff at least $\mu_j-o(1)$ at every phase of the extracted periods. Indeed its current quote is at least $\mu_j$ before translation and the honest two-sided telescoping error is at most $\eta+r+J/(1-e^{-1})$. A dominant sole actor on this row would have payoff tending to zero by the deletion coupling. Similarly a dominant actor in a perturbed column would contradict its rival's gain of at least $\zeta$ in the resulting solo calendar. Thus at fixed $\zeta$ only the already treated impatient or cheap-singleton cases can require solo repair. Restoring the table changes every terminal or physical expected payoff by at most $\zeta$ uniformly in histories and deviations. Send $\zeta$ to zero and use the same subsequence and common-cutoff argument. $\square$

## An interrupter whose solo exit pays some rival at most zero

**Extension.** In the corollary, impose the projection test only on those $d\in D'$ for which $R_j(\{d\})>0$ for **every** $j\ne d$. If some rival receives zero or less on the solo exit of $d$, that column needs no restriction on joint prizes. Both types of interrupters can occur in the same game.

**Proof.** Work after the corollary's perturbation, which leaves the tested solo columns in $D'$ unchanged. Use $D'$ as the interrupters and its complement as the core. For an interrupter $d$ with some $R_j(\{d\})\le0$, every such witness $j$ is a core player since all other interrupters get strictly positive rival singleton prizes. Also $\mu_j\le0$ by the singleton bound.

### Isolation with arbitrary joining gains

Keep the core part of the map and replace the interrupter updates and outputs by
$$
T_{w,d}(p)=\Pi\big(p_d+g_d-\eta\sqrt f\big),\qquad
Y_d=p_dQ_d+(1-p_d)W_d,\qquad f=\max_{k\in D'}p_k.
$$
At a fixed point, $p_d>0$ requires $g_d\ge\eta\sqrt f$, so switching to Wait never improves the honest value. If $p_d<1$ then $g_d\le\eta\sqrt f$, so switching to Quit gains at most $\eta$ and exits surely. Thus the true honest quote gives the required comparisons, even for a very small positive hazard. At $p=0$ the penalty vanishes and the fixed-point condition is still $w\in A$.

On $w\in A$ with $d_I(w)\ge\alpha>0$ the homotopy $p=\lambda T_w(p)$ still gives $p_i\le\rho f$ on core rows at sufficiently small $H$. If $f>0$, choose $d$ attaining it. Since $\lambda\le1$, the projected update must be at least $p_d>0$, which forces $g_d\ge\eta\sqrt f$. On no rival exit the gain is $-w_d\le0$. Every individual hazard is at most $f$, so
$$
\eta\sqrt f\le g_d\le 2B(n-1)f.
$$
This excludes small positive $f$. At $f=0$ the core bound gives the zero product. The uniform isolation and index-one argument therefore covers arbitrary signs on simultaneous exits by interrupters.

### Short solo arrows to the core face

Keep the earlier projection arrows for interrupters whose solo exit pays every rival strictly positively. For each remaining $d\in D'$ use instead the following weight-zero arrows at $w\in A$ with $w_d=0$. Let $d$ alone quit with any probability $0<t\le\eta/(2B)$, and take the honest output
$$
Y=(1-t)w+tR(\{d\}).
$$
The actor is indifferent. A rival's Wait value is its honest quote and its immediate Quit gain is at most $2Bt\le\eta$ because its timeout is nonnegative. Every positive-$\mu$ floor is preserved by the singleton bound.

Starting from $w\in A_*$ with $w_d=0$, follow the segment
$$
\gamma(s)=(1-s)w+sR(\{d\}),\qquad 0\le s\le1,
$$
up to its first meeting with $F$. Such a meeting exists because a core witness receives at most zero at $s=1$, while all other interrupter coordinates stay nonnegative. For any $s<1$ up to this meeting, choose a positive integer $m$ with $t=1-(1-s)^{1/m}\le\eta/(2B)$. If $s>0$, $m$ successive short arrows reach $\gamma(s)$, since each step multiplies the remaining distance to the solo prize by $1-t$. All inputs have zero $d$ coordinate and are in $A$. Hence $V(\gamma(s))\le V(w)$ by (2). If the first meeting occurs exactly at one, continuity gives the same inequality there. The full segment through the meeting stays in the original strict sublevel.

Use this segment whenever the path is about to leave $A$ through such a zero interrupter coordinate. It also covers a switch from an earlier projection. If the original path returns to $w_k=0$ after an interval with $w_k<0$ and the minimal $k$ projection $y$ has a binding zero coordinate $d$ of the new type, then $y\in A$ and $V(y)\le V(w)$. Stop at $y$ if it is already in $F$. Otherwise follow the short-arrow segment from $y$ to $F$ and stop there, even though the original $w_d$ is negative. All other switches use the earlier construction. The path lemma follows, and the core collar and degree descent apply. Map arrows still carry weight $H$ and force the same core probabilities. All added arrows have weight zero, so the rival-hazard and implementation bounds give the claimed common-cutoff result. $\square$
