# Charging the returns to normal play

Consider a finite stochastic game with publicly observed actions and states, independent behavioral draws conditional on the record, and stage rewards in $[-B,B]$, with $B\ge1$. Write $r$ for the number of players. Let $X_s\subseteq[-B,B]^I$ be nonempty compact menus. Distances use the sup norm. Suppose the menus admit the normal trees of the [separation theorem](uniform-subgame-perfection-terminal-closure.md#a-normal-tree-and-one-targeted-tree-per-player) at arbitrarily small errors, for every state and every price in its menu.

We give a finite graph test for the **targeted tree of one player $i$**. The graph can depend on $i$ and the accuracy. A successful test for every player gives $X\subseteq\mathcal F(X)$ by separation. The application below allows infinitely many prices of the target and arbitrarily sparse test horizons.

## The graph test

For arbitrarily small $e>0$ take a finite graph with nodes $q$, physical states $s(q)$ and labels $v(q)\in[-B,B]^I$. In each state the Hausdorff distance of the set of labels to $X_s$ is at most $e$. After **every** feasible observation of joint action and next state there is a specified successor node over that state. For each small $z>0$ let $x(z,q)$ be a product prescription. Write $P$ for its row on nodes, and $P_{j,a}$ for the row with player $j$ choosing pure $a$. Write $g_{j,a}$ for that player's expected stage reward under the override. All rows refer to the current $z,q$.

Require bounded semialgebraic functions of $z$ for the prescriptions and the following accounts, on a sufficiently small positive interval. All little-oh bounds are uniform on the finite graph, for fixed $e$.

* The target has an account $w(z,q)\in[-B,B]$ with limit $v_i(q)$. For every pure $i$-action,
  $$
    R_a=w-P_{i,a}w-z(g_{i,a}-w)\ \ge -o(z).
    \tag{1}
  $$
  On actions with $x_i(z,q)(a)>0$ require in addition $R_a\le e+o(1)$. In particular a discounted upper bound with vanishing loss on the support suffices.
* For each $j\ne i$ there are two accounts $t_j^0(z,q),t_j^+(z,q)$ whose limits are each within $e$ of $v_j(q)$, satisfying
  $$
    |P t_j^0-t_j^0|\le o(z),\qquad
    P_{j,a}t_j^+-t_j^+\le o(z)\quad\text{for every pure }a .
    \tag{2}
  $$
  One may use $v_j$ for both accounts when it passes these tests. One may also split the absolute value test into $P t_j^{0,U}-t_j^{0,U}\le o(z)$ and $t_j^{0,L}-P t_j^{0,L}\le o(z)$ using two honest accounts, each with the same limit tolerance.

We allow the following relaxation of the support test. Take a semialgebraic account $D(z,q)\in[0,e]$ and nonnegative allowances $r_a(z,q)$ with
$$
 R_a\le e+r_a+o(1)\quad\text{on the support of }x_i,\qquad
 \sum_a x_i(a)r_a\le D-PD+o(z).                                 \tag{2a}
$$
The original test takes $D=r_a=0$. This relaxation allows a large loss on a supported action when its expected cost can be paid out of the small account.

**Theorem.** The graph test and the normal trees give a targeted tree for $i$ at every requested error $d>0$, state $s$ and $x\in X_s$. In particular all players' terminal comparisons hold from every feasible history and at every bounded public stopping time. Only player $i$ needs a physical comparison in this tree.

### One visit to the graph

Fix $0<\theta,\alpha<1$, then take a graph at small error $e$. Use the [signed clock](uniform-subgame-perfection-stopping-prices.md#the-signed-clock), with $p>1$ sufficiently close to one and floor $K$. Put
$$
 z=M^{-p},\qquad
 W(M,q)=w(z,q)+\frac{M^{1-p}}{p-1},\qquad
 M'=\max\{K,M-u\},\qquad u=g_{i,a}-w(z,q)-\alpha/2
$$
when the observed $i$-action is $a$. In particular the update uses the expected reward against the announced rivals, even after an unexpected action. Each visit starts at $M=K$. Define a public charge for that action by
$$
 c(M,q,a)=W(M,q)-\mathbb E_{i,a} W(M',q').
$$
The expectation always uses the prescribed rivals and the actual conditional transition rule. This defines a number even at actions of zero prescribed probability.

For a common choice of $p$ and all sufficiently large $K$ we have
$$
 \begin{split}
 &|W-v_i|\le e,\qquad |w-v_i|\le e,\qquad |t_j^b-v_j|\le2e\quad(b=0,+),\\
 &\alpha z/4\le c\le 2B+2,\qquad
 c\le 2e+r_a\quad\text{on the support of }x_i .
 \end{split}                                                     \tag{3}
$$
Indeed, choose $p$ so each account changes by $o(z)$ under any bounded increment of $M$. The [one-variable power estimate](uniform-subgame-perfection-public-block-clock.md#the-shorter-honest-horizon) gives a common derivative bound $O(z^{\nu-1})$ in $z$, for some $\nu>0$, so it suffices that $1+p\nu>p$. The added term in $W$ changes by $-z(M'-M)+o(z)$. As $M'-M\ge-u$, we get $c\ge R_a+\alpha z/2-o(z)$, and $c=R_a+O(z)$ for the upper estimate. The same bounded increment argument allows $M'$ in the successor accounts of (2) with errors still $o(z)$, including under deviations by $j\ne i$.

For the physical test, put
$$
 L_K=\frac{4(2B+1)(2K)^p}{\alpha},\qquad
 F(M,q)=M+L_K W(M,q),\qquad A_K=2L_K(B+1).
$$
Then
$$
 g_{i,a}-w(z,q)\le F(M,q)-\mathbb E_{i,a}F(M',q')+\alpha/2 .
 \tag{4}
$$
Without reflection this follows from $c\ge0$. Reflection costs at most $2B+1$ and occurs only for $M<2K$ if $K>2B+1$, so (3) pays for it. From $K$ the initial $F$ exceeds its global lower bound $K-L_K(B+1)$ by at most $A_K$ for $e\le1$. Summing (4) up to any bounded public stop $S$ within a fresh visit gives
$$
 \mathbb E\sum_{\ell< S}(g_{i,\ell+1}-v_i(q_\ell))
 \le A_K+(\alpha/2+e)\mathbb E S .                              \tag{5}
$$

End a visit just after the accumulated charges first reach $\theta$. Use the provisional graph successor to evaluate the last transition. From any starting point in a visit, including a history partway through, the sum of the $z$'s through the end or an earlier stop satisfies pathwise
$$
 \sum z\le 4(\theta+2B+2)/\alpha .
$$
This bound uses the charge computed from the observed $i$-action even if a rival deviates. Increase $K$ so the accumulated little-oh error allowances in each of (2) and (2a), with the parameter changes in the successor accounts, are at most $e$ on every such segment. Here only the second inequality of (2a) is summed. Its conditional version under compliance follows by averaging over the realized $i$-action, since the parameter change costs $o(z)$ uniformly. Thus on any bounded stopped segment of a visit the honest expected sum of $r_a$ is at most $2e$, by telescoping $D$.

Consequently, on a segment stopped at the earlier of the visit end and any bounded stopping time, the expected terminal label of a deviating $j\ne i$ is at most its starting label plus $5e$. Its honest expectation is within $5e$ of the starting label. These bounds use the appropriate account at both ends and telescope the conditional inequalities, separately for each sign in the split version of (2). For $i$ under any unilateral policy we have
$$
 \mathbb E[v_i(q_{\rm end})]-v_i(q_{\rm start})
 \le 2e-\mathbb E\sum c .                                      \tag{6}
$$
Indeed the corresponding equality for $W$ holds after conditioning on each observed $i$-action against the prescribed rivals. Under compliance the sum of charges on the segment is at most $\theta+2e+\sum r_a$ almost surely, by applying (3) to the possible crossing action. Its expectation is at most $\theta+4e$, so the absolute honest error for $i$ is at most $\theta+6e$. These comparisons use the provisional label before a switch.

### The public switches

Use a finite $e$-net of each $X_s$ consisting of members of $X_s$. At every net point select a normal tree of error at most $e$, with a common finite additive bound $A$ in the normal path test (7) of the separation theorem. In each such tree monitor the first violation of that test, measured from the tree's root, in any player's coordinate. Call it the alarm. Fix a deterministic attribution of each first alarm to a player so that, under any unilateral policy of player $j$, an alarm attributed to someone else has probability at most
$$
 \beta=r\sqrt e .
$$
For this infinite tree apply [finite public attribution](uniform-subgame-perfection-terminal-closure.md#identifying-a-deviation-at-a-rare-event) up to growing deadlines. Take a diagonal subsequence with eventually constant decisions at each first-alarm history. For any policy and any fixed deadline the limiting decisions obey the bound through that deadline, by finiteness. Take the increasing union over deadlines. The resulting classifier works simultaneously for all policies.

Start at a graph node over $s$ within $e$ of $x$. Use the following switches, always at the actual state.

* At the end of a graph visit choose the normal tree at a net point within $2e$ of the provisional label. The change to its root label costs at most $3e$.
* At an alarm attributed to $i$, start a new graph visit at a node within $2e$ of the normal label, resetting the charge sum to zero. At an alarm attributed to any other player, continue that same normal tree forever with monitoring disabled.

Use the active tree's label $y$ **after** the switch at a switching history. All labels lie within $e$ of their menus. Choices can be fixed deterministically everywhere, including at histories impossible under the prescriptions. Both kinds of visits take at least one date before a switch. A normal segment ends on an $i$-attributed alarm or at the imposed stop. Even if a different alarm has occurred, this segment uses the original normal tree and hence has its full stopping comparisons.

### Arbitrary starting histories

Fix a history and a bounded public stop measured from there. Let $N$ count graph completions after that history through the stop, including a completion exactly at the stop. There are at most $2N+2$ segments and $2N+1$ joins. Conditional segment comparisons telescope by conditioning at each entry, evaluating the segment's old terminal label, then charging the change to the new label. The first segment may be inherited. In particular (6) and the normal comparisons imply under an $i$-deviation
$$
 \mathbb E[y_i({\rm stop})]-y_i({\rm start})
 \le 20e(\mathbb E N+1)-\mathbb E\sum_{\rm graph} c .
 \tag{7}
$$
Every completed graph visit except possibly the first inherited one pays at least $\theta$ within the interval. Since the labels are bounded, for $20e\le\theta/2$,
$$
 \mathbb E N\le \frac{2B+\theta+20e}{\theta-20e}
 \le C_\theta:=\frac{4B+4}{\theta}.
 \tag{8}
$$
Dropping the nonnegative charges in (7) now gives the upper error $20e(C_\theta+1)$.

Under compliance or a unilateral policy of $j\ne i$, every graph completion starts a fresh normal tree. Conditionally the probability of a further graph visit is at most $\beta$, by the honest alarm bound or the attribution bound. An inherited normal history requires no conditional classifier guarantee. Thus $\Pr(N\ge l)\le\beta^{l-1}$ for $l\ge1$ and $\mathbb E N\le2$ if $\beta\le1/2$. Using the segment tests and joins, the upper error for $j\ne i$ and the absolute honest error for every coordinate are bounded by
$$
 (20e+2\theta)(\mathbb E N+1)\le 60e+6\theta.
 \tag{9}
$$
This proves the terminal comparisons uniformly over all histories and bounded stops.

### Physical comparison from the root

Take any horizon $n$ and any unilateral policy of $i$, possibly chosen for that horizon. All graph visits begin fresh. Apply (5) conditionally at each entry, stopping at completion or the horizon. Each normal visit through its first alarm or the horizon has pathwise excess over its pre-action labels at most $A+e\,{\rm length}+2B$, including the crossing date. After an alarm attributed to another player the remaining excess is at most $2Bn$. The probability of such a wrong attribution by $n$ is at most $\beta\mathbb E N\le\beta C_\theta$, by conditioning at each normal entry. There are at most $N+1$ visits of each kind. At every pre-action date (7)–(8) bound the expected label by $x_i+e+20e(C_\theta+1)$. Consequently
$$
 \frac{D_i(s,n)}n\le x_i+2e+20e(C_\theta+1)+\alpha/2
       +2B\beta C_\theta
       +\frac{(A+2B+A_K)(C_\theta+1)}n .
 \tag{10}
$$
Choose $\theta$ and $\alpha$ small compared with $d$, then $e$ sufficiently small compared with these choices, then $K$, and last the horizon cutoff. The bounds (7)–(10), the root error and the menu distances meet the requested accuracy. The graph size and the two additive constants need only be finite after these choices. This proves the theorem.

## Application to finitely many prices of the other players

Suppose a profile from all states has a common subsequence $n_k\to\infty$ on which, at **every** feasible history $h$,
$$
 \frac{U(h,n_k)}{n_k}\longrightarrow b(h),\qquad
 \frac{D_j(h,n_k)}{n_k}\longrightarrow b_j(h)\quad(j\in I).
 \tag{11}
$$
Here $U$ is the expected honest total and $D_j$ the best unilateral total. Let $X_s$ be the closure of the prices at histories ending at $s$. Fix $i$ and suppose the set of vectors $b_{-i}(h)$ is finite. Then the graph test holds for $i$ at arbitrarily small errors, giving the targeted tree of $i$ on all of $X$.

Indeed the bounded difference of totals at adjacent lengths and the one-step recursions give the exact honest martingale and all unilateral upper inequalities for $b$. Every supported action attains its own coordinate's upper price, by averaging. These comparisons yield the bounded stopping tests at all histories. Compactness of products and the finitely many successor labels at the first step gives $X\subseteq\mathcal N(X)$ by taking limits of decompositions. The [common subsequence construction for the honest side](uniform-subgame-perfection-terminal-closure.md#only-a-common-subsequence-is-needed-on-the-honest-side) supplies the normal trees, starting from histories approximating the requested root prices.

Fix a width $\rho>0$. Partition histories by state, exact $b_{-i}$ and a bin of width at most $\rho$ for $b_i$. Keep only attained cells $q$ and choose a representative history in each. Let $v^0(q)$ be its full price and $l(q)=v_i^0(q)$. In a cell allow a minimizing selector to choose a product and an assignment of successor cells over the actual next states for every feasible observation. Require
$$
 \begin{split}
 P v_j^0&=v_j^0(q),\qquad P_{j,a}v_j^0\le v_j^0(q)
                     &&(j\ne i,\ \text{all }a),\\
 P_{i,a}l&\le l(q)+2\rho &&(\text{all }a),\\
 P_{i,a}l&\ge l(q)-2\rho &&(x_i(a)>0).
 \end{split}                                                     \tag{12}
$$
These sets are compact semialgebraic. The last constraint is $x_i(a)(l(q)-2\rho-P_{i,a}l)\le0$. The product and assignments of the original profile at **any** history in its cell are allowed, since replacing each current or successor target price by the cell representative costs at most $\rho$.

After observing the selection, player $i$ can stop for $l(q)$ on this and every subsequent date, or take any physical action against the selected rivals. The normalized discounted values satisfy
$$
 w(z,q)=\min_{\text{allowed selections at }q}
   \max\left\{l(q),\ \max_a\frac{z g_{i,a}+P_{i,a}w(z)}{1+z}\right\}.
 \tag{13}
$$
The contraction has a unique solution in the reward box. The solution and a minimizing selection are semialgebraic by real quantifier elimination and successive coordinate tie breaking. On a sufficiently small interval all selected successor assignments are constant, by finiteness and semialgebraicity. Put $m(q)=\lim_{z\downarrow0}w(z,q)$.

We claim
$$
 l(q)\le m(q)\le l(q)+\rho .                                    \tag{14}
$$
Stopping gives the first inequality. For the second, begin at the representative history of $q$ and have the selector follow the original profile at its current full record, projecting each observation to its cell. One may retain the observed joint action and next state as public signals. For every selection the maximum in (13) is at least $w(z,q)$. The lower [signed clock](uniform-subgame-perfection-stopping-prices.md#the-signed-clock) therefore gives, for any $\epsilon>0$, **one horizon-independent response** guaranteeing limiting lower expected average at least $m(q)-\epsilon$. The response can calculate the original selection from the actual record. Up to its first Stop it is a feasible unilateral policy in the original game.

At Stop resume the original honest prescription instead, starting on the stopping date. The stopping rule is fixed as $k$ varies. At each fixed first-Stop history $h'$ after $t$ physical dates, the expected remaining honest total divided by $n_k$ tends to $b_i(h')$ by (11) and the bounded change over the fixed shift $t$. In the stopped game the corresponding limit is $l(q(h'))$, within $\rho$. The two policies have identical laws up to Stop, and on paths with no Stop their payoffs coincide. Bounded convergence over the countable first-Stop histories, assigning difference zero when $t\ge n_k$, bounds the limiting loss from resumption by $\rho$. The original best-reply upper test at the representative now gives $m(q)-\epsilon-\rho\le l(q)$. Let $\epsilon\downarrow0$.

Use the minimizing products of (13), their eventually fixed assignments and labels $v=(m,v^0_{-i})$ in the corresponding coordinates. The Hausdorff error is at most $2\rho$, including closure points. Equation (13) gives (1) with nonnegative residuals, and (12) gives (2) exactly for the constant non-target accounts. For every supported action, (12) and (14) imply
$$
 w(z,q)-P_{i,a}w(z)-z(g_{i,a}-w(z,q))
 \le 3\rho+o(1).
$$
Indeed $w\ge l$ throughout, and $w(z,q)\le l(q)+\rho+o(1)$. Thus taking $e=4\rho$ suffices. The bin width can be arbitrarily small before the clock floor is chosen. This finishes the application.

The argument also works if for every $\rho>0$ the non-target coordinates admit **finite-valued pairs of accounts on the original histories**, each within $\rho$ of its coordinate of $b$, with exact honest martingale equality for the first and all unilateral upper inequalities for the second. Form cells by state, the finite account pairs and bins of width $\rho$ for the full vector $b$. In the first line of (12) use the first account for the equality and the second for the inequality. Both accounts are then within $\rho$ of the representative price and satisfy (2) exactly. The proof of (14) still uses only the target coordinate. This version permits infinite ranges in the non-target coordinates as well.

### Approximate subsequential comparisons

For errors $\eta\downarrow0$ suppose profiles from all states have simultaneous limits $u(h),p(h)$ of honest and best unilateral averages on a common sequence for each profile, with $0\le p_j(h)-u_j(h)\le\eta$ everywhere. For the target $i$, suppose that on each profile the joint range of
$$
       \big((u_j,p_j)_{j\ne i},\ p_i-u_i\big)
$$
is finite. There is no cardinality bound across profiles. The individual target prices may have infinite range even on a single profile.

Pass to a subsequence on which the closures of the honest price sets converge in Hausdorff distance at all states to compact nonempty menus $X_s$. The same one-step limit argument gives $X\subseteq\mathcal N(X)$, since the two prices coalesce. At each accuracy the honest prices are martingales and the upper prices are unilateral supermartingales, by the [subsequential recursions](uniform-subgame-perfection-stopping-prices.md#prices-from-the-same-sequence-of-horizons). Hence the honest labels have stopping error at most $\eta$. Rerooting at histories approximating the desired prices and using the common subsequence construction gives the normal trees on $X$.

Use cells given by the state, the finite data above and a bin of width $\rho$ for $p_i$. Let $l$ be the representative's $p_i$ and $D$ the exact cell value of $p_i-u_i$. In (12) use the honest and upper accounts separately for $j\ne i$. Keep the upper inequality for $P_{i,a}l$ and replace the support inequality by the existence of $r_a\in[0,2B]$ satisfying
$$
        l(q)-P_{i,a}l\le r_a+2\rho,\qquad
        \sum_a x_i(a)r_a\le D(q)-PD .
$$
These compact semialgebraic constraints admit every original row. Indeed take $r_a=p_i(h)-\mathbb E_{i,a}p_i(h')\ge0$. Its prescribed average is exactly $D(q)-PD$ by the honest equality for $u_i$.

Use (13) again. For (14), at a stop use a best response in the original continuation for the remaining dates of the test horizon. Its average tends to $p_i(h')$ for each fixed stop record, within $\rho$ of the stop price. The rule up to Stop remains fixed, so the same bounded convergence proof applies. Thus the minimizing selection gives $R_a\le r_a+3\rho+o(1)$ and (2a). Give each node label $m$ in coordinate $i$ and the cell's honest prices in the other coordinates. The Hausdorff error relative to $X$ is at most $2\rho+\eta$ plus the Hausdorff distance of the profile's honest price sets to $X$. Taking $\rho\downarrow0$ along the profiles, all graph errors can be covered by a common $e\downarrow0$. The theorem gives the targeted tree for $i$ on $X$.

For example, under (11) with the finite non-target projection, if every $j\ne i$ also has $\limsup_{n\to\infty}D_j(h,n)/n\le b_j(h)$ at every history, all targeted trees follow. For each such $j$ take the original continuation at a history approximating the desired root price, with its exact stopping comparisons. The graph construction supplies the remaining tree for $i$. Separation gives the physical menu inclusion even if the available subsequence for $i$ has unbounded successive ratios.

## Infinite price ranges with separated jumps

In the approximate subsequence result, replace finiteness of the displayed joint range by the following condition on changes along edges. For each fixed profile there exists $\gamma>0$ such that each of the scalars
$$
           u_j,\ p_j\ (j\ne i),\qquad d_i=p_i-u_i
$$
either stays unchanged or changes by at least $\gamma$ in absolute value in one step. Test the outgoing edges at **every feasible source history**, even a history of zero root probability. For $u_j,d_i$ include edges conditionally possible under compliance and for $p_j$ include those conditionally possible under an arbitrary $j$-action against the prescribed rivals. The bound may tend to zero arbitrarily fast across the profiles. It places no lower bound on the probability of the change.

**Claim.** These hypotheses suffice for the targeted tree of $i$. In particular if they hold for each choice of target on the same profiles, separation gives $X\subseteq\mathcal F(X)$ and hence the unrestricted conclusion for games admitting these witnesses.

Fix a profile, taking $\eta\le1$. Round each displayed scalar by a fixed finite partition of its range into intervals of width at most $\rho<\gamma/4$, choosing a value in that interval and in its bounding box, $[0,\eta]$ for the gap. Let $b$ be any one scalar and $t$ its rounding. For any relevant row, with $\Delta$ denoting successor minus current, put $V=\mathbb E(\Delta t)^2$. Then
$$
   |\mathbb E\Delta t-\mathbb E\Delta b|
       \le 2\rho\,\Pr(\Delta b\ne0)\le \delta V,\qquad
   \delta=8\rho/\gamma^2 .                                      \tag{15}
$$
Indeed, equal values round identically, and on each genuine change $|\Delta t|\ge\gamma/2$. More generally a lower bound of $\gamma$ on the **conditional root mean square change given a change**, on each relevant row where a change is possible, suffices. Conditional on that event the $L^2$ distance between $\Delta t$ and $\Delta b$ is at most $2\rho$, so the conditional root mean square of $\Delta t$ is at least $\gamma/2$ and (15) still follows.

Write $\kappa=2\delta$ and take $\rho$ small enough that $2\kappa B\le1/2$. The corrected upper and lower accounts are
$$
              f(t)=t-\kappa t^2,\qquad h(t)=t+\kappa t^2 .
$$
If $\mathbb E\Delta b\le -R$ with $R\ge0$, then
$$
 \mathbb E\Delta f(t)
  =(1-2\kappa t)\mathbb E\Delta t-\kappa V
  \le -R/2+(3\delta/2-\kappa)V\le -R/2.
$$
If $\mathbb E\Delta b=0$, the other sign likewise gives $\mathbb E\Delta h(t)\ge0$. Apply the two signs to $u_j$ under compliance, and the upper sign to $p_j$ for each $j$-override. For $d_i$ take $R=\sum_a x_i(a)r_a$, using the original row losses in the preceding proof. Thus $D=2f(t)$ for the rounded gap belongs to $[0,2\eta]$ and satisfies $D-PD\ge R$.

Form cells from the state, these finitely many rounded scalars and the target upper-price bin of width $\rho$. Use the corrected non-target accounts just obtained in the split inequalities (2), with zero errors, as constraints on the minimizing selector. Use $D$ in the constraints on $r_a$. Every original row is still allowed by (15) and the correction calculation. These are closed semialgebraic tests on the selector since the corrected accounts are just constants on cells. The same stopping argument therefore gives (14) and the target residual bound. At the representative take the other coordinates of $v$ equal to its original honest prices. All corrected non-target accounts are within $\eta+\rho+\kappa B^2$ of these labels. Within any cell two honest non-target prices differ by at most $\rho$, and the target price has the preceding $2\rho+\eta$ approximation. Choose $\rho$ separately for each profile so that $\rho+\kappa B^2\to0$. This verifies the graph test on the same Hausdorff limit menus, proving the claim.
