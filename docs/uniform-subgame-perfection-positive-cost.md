# A continuation cost for nonnegative recursive games

Consider a finite stochastic game with zero rewards at live states and permanent prizes in $D=[0,B]^I$ at absorbing states, $B\ge1$. The player set is $I$. Actions are simultaneous and independently randomized conditional on the public record. Norms in this note are Euclidean. We use the [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target), allowing the cutoff to depend on the continuation history.

**Theorem (paper proof).** Suppose a counterexample has the fewest live states among counterexamples in this class. Fix **any** $b>0$. There exist $\eta,\mu,c>0$ and smooth coercive functions $F_s:\mathbb R^I\to[\mu,\infty)$ on the live states satisfying the following test. The functions can be chosen Morse on the entire price space with finitely many critical points, and equal critical values across any states imply the same critical price vector.

At a live state $s$, give each feasible live record $e=(a,t)$ after the current date a price $w_e\in\mathbb R^I$. Feasibility means that the actual successor kernel assigns $t$ positive probability at the joint action $a$. Include actions of prescribed probability zero. At an absorbing record use the permanent prize. For an independent product $x$ let $W$ be the random vector given by these prices or prizes, and write
$$
 Y=\mathbb E_x W,\qquad
 Z_i(a_i)=\mathbb E_{a_i,x_{-i}}W_i-Y_i,\qquad
 V=\sum_{i\in I}\mathbb E_{x_i} Z_i^2.
$$
The override uses the same record-specific prices. Assume
$$
 Z_i(a_i)\le\eta\quad\text{for every action},\qquad
 |Z_i(a_i)|\le\eta\quad\text{on the prescribed support}.                 \tag{1}
$$
Write $H$ for the probability of absorption, $p_e$ for the honest probability of a live record, and $M=\max_{e=(a,t)\ {\rm live}}F_t(w_e)$, including unsupported records. In a minimal counterexample every live state has a feasible live successor. Then
$$
\begin{aligned}
 F_s(Y)\le M+bV-\min\bigg\{\frac{\mu}{8},\
 \frac{\mu}{2}H
 +\sum_{e=(a,t)\ {\rm live}}p_e\big(M-F_t(w_e)\big)
 +c\,\mathbb E_x\|W-Y\|^2\bigg\}.                                  \tag{2}
\end{aligned}
$$

In particular an exact Nash product for these continuation prices has $V=0$. Its output has cost strictly below $M$ unless there is no absorption, every honest successor price equals $Y$ and every honest successor attains $M$. The proof also gives a sufficient condition for the target from a single state in terms of finite trees. The [degree descent](uniform-subgame-perfection-positive-descent.md) excludes these functions in a minimal counterexample.

## 1. Finite trees and their cost

Fix $0<\eta\le1$. A finite tree starts at a live state $s$ with a specified label $y\in\mathbb R^I$. Every internal node uses data satisfying (1) and a common translation $z$ with $\|z\|\le\eta$. For **each** feasible live record $e=(a,t)$ attach a subtree rooted at $t$ with label $y_e=w_e+z$. Absorbing records have their real prizes and no further cost. Write
$$
 d=\|y-(Y+z)\|,\qquad A=d+bV.
$$
For a live leaf use cost $1+\operatorname{dist}(y,D)$. At an internal node use
$$
 C=A+\max\left\{\sum_{e\ {\rm live}}p_e C_e,\
                 \tfrac12\max_{e\ {\rm live}} C_e\right\}.           \tag{3}
$$
Take an empty maximum of child costs to be zero. Here $C_e$ is the cost of the chosen subtree. In particular a single unsupported action never receives a fictitious continuation at a different state.

Let $f_s^\eta(y)$ be the infimum of root costs over all these finite trees. It is nonnegative, $1$-Lipschitz in $y$, and nondecreasing as $\eta$ decreases. Indeed one can change the root label alone at cost at most the size of the change, and decreasing $\eta$ restricts both (1) and the translations. We have
$$
 \operatorname{dist}(y,D+\overline B_\eta)\le f_s^\eta(y)
 \le1+\operatorname{dist}(y,D),                                      \tag{4}
$$
where $\overline B_\eta$ is the closed ball about zero of radius $\eta$. The upper bound uses a leaf. For the lower bound, $Y+z$ averages the child labels and the absorbing prizes shifted by $z$. The latter belong to $D+\overline B_\eta$. Convexity of distance to this set, the join charge $d$ and induction on the tree prove the claim.

For data as in (1) and any common $\|z\|\le\eta$, the infimum therefore satisfies
$$
 f_s^\eta(Y+z)\le bV+
 \max\left\{\sum_{e=(a,t)\ {\rm live}}p_e f_t^\eta(w_e+z),\
 \tfrac12\max_{e=(a,t)\ {\rm live}}f_t^\eta(w_e+z)\right\}.          \tag{5}
$$
Choose an arbitrarily accurate subtree at each of the finitely many records and use zero join charge at the root.

## 2. Arbitrarily small cost gives credible continuations

Define the compact menus
$$
 X_s=\bigcap_{m\ge1}\{y:f_s^{1/m}(y)=0\}\subseteq D.
$$
They are precisely the limits of labels with costs tending to zero at tolerances tending to zero, by (4), Lipschitz continuity and monotonicity. Conversely every member admits arbitrarily cheap finite trees at every positive tolerance. The following uniform consequence will be used at restarts. For any $\alpha>0$ there exists $\theta\in(0,\min(\alpha,1/4))$ such that
$$
 \eta\le\theta,\quad C\le2\theta
 \quad\Longrightarrow\quad
 X_s\ne\varnothing,\quad\operatorname{dist}(y,X_s)\le\alpha           \tag{6}
$$
at a live node with label $y$ and residual subtree cost $C$. Otherwise take offending roots with $\theta\downarrow0$, pass to a fixed state and extract convergent labels using (4). Their limit belongs to the required menu.

Let $U$ be the set of live states with nonempty menus. It is closed under every feasible live transition. Indeed take successively cheaper trees from a menu member at errors tending to zero. Roots with cost below one are internal, and each live child has cost at most twice the root cost by (3). Apply (6) to each record. This uses the maximum term even when the prescription never reaches that record.

We prove the target on $U$ and the absorbing states, with **any** fixed choice of roots in the corresponding menus. We adapt the [reflected score construction](uniform-subgame-perfection-positive-absorption.md#3-matching-continuation-values-after-alarms). Put $\alpha_n=2^{-n}$, $n\ge1$, take $\theta_n$ from (6) for $\alpha_n$ and choose $0<\eta_n\le\theta_n$. An epoch of level $n$ starts at a member of $X_s$ and uses a finite tree there of tolerance $\eta_n$ and root cost at most
$$
 \min\{\theta_n/4,\ b\alpha_n^2/16\}.
$$
Start at a sufficiently large level $n_0$ with the fixed root at the initial state. At each epoch start the accumulated charges and all player balances are zero. Play the prescribed products. On each date add $A$ to the charges, and update each balance using that player's actual action,
$$
 L'_i=\max(0,L_i+Z_i(a_i)).
$$
After absorption use the absorbing prescription. On a live successor restart if any of the following occurs.

* The arriving subtree has cost above $\theta_n$.
* The accumulated charges exceed $\alpha_n$.
* Some updated balance exceeds $\alpha_n$.

At a restart take a nearest menu member at the actual arriving state to the arriving label and begin level $n+1$. Otherwise continue the tree with the new balances. Before each played date the cost is at most $\theta_n$, so every arriving live child has cost at most $2\theta_n$. Thus a live leaf cannot be reached, and (6) bounds every restart change by $\alpha_n$. All choices and tie breaks can be fixed on the countable public tree. The rule applies at every feasible history. Each epoch ends after finitely many dates even under deviations.

### Honest absorption

In a fresh epoch stop after the first reset or absorption, including the last date's charges and scores. Write $C_{\rm end}$ for the arriving cost before any reset, zero on absorption. Iterating (3) under compliance gives
$$
 \mathbb E\left[C_{\rm end}+\sum A\right]\le C_{\rm start}.
$$
The probability of either of the first two reset conditions is at most $C_{\rm start}/\theta_n$. Each player's stopped partial sums of scores are a martingale since $\mathbb E_{x_i} Z_i=0$ at each node. The sum of their final second moments is $\mathbb E\sum V\le C_{\rm start}/b$ by orthogonality of the increments. Each reflected balance is the raw partial sum minus its running minimum including zero. If it exceeds $\alpha_n$, some absolute partial sum exceeds $\alpha_n/2$. The maximal inequality for the squared martingales and the union bound give probability at most $4C_{\rm start}/(b\alpha_n^2)$ for such an alarm. Thus a fresh epoch restarts with conditional probability at most $1/2$. At any given live history the first remaining epoch may already have high balances. After its first restart all epochs are fresh. It follows that honest play absorbs almost surely from every history.

### The comparison for arbitrary deviations

At a played node let $y'$ be the actual next label after any reset, or the permanent prize on absorption. Write $q_i(a_i)$ for the conditional absorption probability under the specified override. Given the public history and the player's actual action, independence gives
$$
 \mathbb E[y'_i-y_i\mid\text{history},a_i]
 = Z_i(a_i)-q_i(a_i)z_i+(Y_i+z_i-y_i)
    +\mathbb E[\Delta_i\mid\text{history},a_i],                      \tag{7}
$$
where $\Delta$ is the reset change, zero otherwise. This accounts for a deviation that changes the public record and hence the timing and destination of a reset.

From an arbitrary live history, over any remaining part of a level-$n$ epoch up to its end or a deadline, the sum of player $i$'s scores is at most $\alpha_n+\eta_n$. Each update dominates the previous balance plus the score. The initial balance is nonnegative and the last update overshoots the threshold by at most $\eta_n$, even on an unsupported action, by (1). The sum of join charges is at most $\alpha_n+\theta_n$ because $A\le C\le\theta_n$ on each played date. A reset costs at most $\alpha_n$. The translation charges in expectation over the entire play are at most $\sup_{n\ge n_0}\eta_n$, since the conditional absorption probabilities on reached dates count disjoint first absorptions.

Sum (7) to any finite deadline, stopping at absorption. The resulting expected final label is at most the starting label plus
$$
 E_{n_0}=\sup_{n\ge n_0}\eta_n+\sum_{n\ge n_0}(3\alpha_n+\theta_n+\eta_n).
$$
All expectations here are finite because the stopped public tree up to that deadline is finite. A surviving label at a pre-action node is at least $-\theta_n-\eta_n$ coordinatewise by (4). Thus the expected prize on absorptions through the deadline, counting zero on survival, is at most the starting label plus $E_{n_0}+\sup_{n\ge n_0}(\theta_n+\eta_n)$. This bounds the deviating expected physical average at **every** horizon, since live rewards are zero and permanent prizes nonnegative.

Under honesty the score term has conditional mean zero, so (7) gives a two-sided bound of $E_{n_0}$ on the difference between the expected final label and the starting label. By (4) these labels are uniformly bounded. Honest absorption and bounded convergence show that honest averages converge to the expected prize, within $E_{n_0}$ of the starting label. All errors vanish as $n_0$ increases. Choose one initial level for all initial states, then the horizon cutoff for each history and the maximum of the finitely many root cutoffs. This proves the claim on $U$.

## 3. The consequence of minimality

If $U$ is nonempty and proper, replace each state in $U$ by a permanent state paying the chosen menu member there. This is a smaller game of the same type, so it satisfies the target by minimality. Use its profile until entry into $U$, then use the profile just constructed, starting at the actual entering state with its suffix record. Closure of $U$ justifies this prescription at all histories. The fixed target combines the smaller game's outside targets and the chosen menu members.

In detail, use tolerance $\varepsilon/6$ in each game. In any continuation starting outside $U$, condition on the full record of the first entry into $U$ under the policy being compared. A continuation depending on this record is an admissible policy from the actual entering state. On a remaining horizon of at least the common root cutoff $K$ for $U$, the suffix's honest average is within $\varepsilon/6$ of the replacement prize, and a unilateral average is at most that prize plus $2\varepsilon/6$. A shorter suffix costs at most $BK/N$ in the entire $N$-average. The original comparison in the smaller game and the two suffix errors therefore fit within $\varepsilon$ for large enough $N$, also for horizon-dependent policies. Histories already in $U$ use their actual suffix and its own cutoff. If $U$ contains all live states Section 2 already suffices. Hence in a minimal counterexample all $X_s$ are empty.

Consequently there is some $0<\eta\le1$ and $\mu>0$ with $f_s^\eta(y)\ge\mu$ for all live $s$ and all $y$. Failure would give states and labels of vanishing cost with $\eta\downarrow0$, contradicting (6). If a state had no feasible live successor, an ordinary Nash equilibrium of its finite game of permanent prizes would yield a zero-cost root by (3). Thus each state has a feasible live record in the maximum in (2).

## 4. Smoothing the maximum

Fix these $\eta,\mu$ and abbreviate $f_s=f_s^\eta$. Choose $0<h<\min(\eta,\mu/12)$ and convolve with a smooth probability density supported in the radius-$h$ ball, writing $\bar f_s(y)=\mathbb E_z f_s(y+z)$. This preserves the common lower bound and Lipschitz constant. For the data of (1), let
$$
 A(z)=\sum_{e=(a,t)\ {\rm live}}p_e f_t(w_e+z),\qquad
 L(z)=\max_{e=(a,t)\ {\rm live}}f_t(w_e+z),\qquad
 L_*=\max_{e=(a,t)\ {\rm live}}\bar f_t(w_e).
$$
Either $A(z)\ge L(z)/2$ throughout the ball, in which case (5) integrates to
$$
 \bar f_s(Y)\le bV+\sum_{e=(a,t)\ {\rm live}}p_e\bar f_t(w_e),       \tag{8}
$$
or at some $z_0$ the reverse strict inequality holds. In the latter case $L(z)\le L_*+2h$ throughout the ball by Lipschitz continuity. Also $A(z)\le A(z_0)+2h<L_*/2+3h\le3L_*/4$ since $L_*\ge\mu$. Thus
$$
 \bar f_s(Y)\le bV+3L_*/4,\qquad
 \sum_{e=(a,t)\ {\rm live}}p_e\bar f_t(w_e)\le3L_*/4.              \tag{9}
$$

For a common parameter $u\in\mathbb R^I$ with $\|u\|<1$, set
$$
 F_s^u(y)=\bar f_s(y)+c\|y-u\|^2
 =\bar f_s(y)+c\|y\|^2-2c\langle u,y\rangle+c\|u\|^2 .
$$
This gives a common linear tilt and an additive constant. The functions are smooth, bounded below by $\mu$ and coercive. We choose $c>0$ independently of $u$. For the estimates let $F_s=F_s^u$ and use these functions in $M$.

In case (8), the identity $\|Y-u\|^2=\mathbb E\|W-u\|^2-\mathbb E\|W-Y\|^2$ gives
$$
 F_s(Y)\le bV+M-\sum_{e=(a,t)\ {\rm live}}p_e(M-F_t(w_e))
 -H\big(M-c(R+1)^2\big)-c\mathbb E\|W-Y\|^2,
$$
where $R=\max_{v\in D}\|v\|$. Take $c(R+1)^2\le\mu/2$.

In case (9) put $D_0=R+\eta+h$. By (4),
$$
 \|w\|-D_0\le\bar f_t(w)\le1+\|w\|+h .
$$
It follows that $\|Y-u\|\le 3L_*/4+D_0+1$ by averaging the norms of live labels and permanent prizes. At a live maximizer $e_*$ for $L_*$ we have $\|w_{e_*}-u\|\ge L_*-2-h$. If $L_*\ge T=4(D_0+3+h)$ then $\|w_{e_*}-u\|\ge\|Y-u\|$, so $F_s(Y)\le bV+M-L_*/4$. Otherwise $\|Y-u\|\le T+D_0+1$. Take $c(T+D_0+1)^2\le\mu/8$ as well. Then $F_s(Y)\le bV+3L_*/4+\mu/8\le bV+M-\mu/8$. This proves (2) on the entire price space for every such common tilt.

## 5. A common tilt and critical levels

For almost every $\|u\|<1$, all $F_s^u$ are Morse functions on $\mathbb R^I$, their critical sets are finite, and
$$
 \nabla F_s^u(y)=\nabla F_t^u(y')=0,\quad F_s^u(y)=F_t^u(y')
 \quad\Longrightarrow\quad y=y'.                                  \tag{10}
$$
The states $s,t$ may coincide. Moreover, given any fixed Lebesgue-null set of prices, we can simultaneously require that all critical points avoid that set.

Indeed, a critical point solves
$$
 G_s(y)=u,\qquad G_s(y)=y+\frac{\nabla\bar f_s(y)}{2c}.
$$
The derivative of $G_s$ is the Hessian of $F_s^u$ divided by $2c$. By Sard's theorem almost every $u$ is a regular value of every $G_s$, since there are finitely many states. Such critical points are isolated. All of them satisfy $\|y\|\le1+1/(2c)$ since $\bar f_s$ is $1$-Lipschitz. The critical set in each state is closed, hence compact and finite. The image of any fixed null set under each $G_s$ is null by Lipschitz continuity on each closed ball and a countable exhaustion. Excluding these images gives the additional avoidance property.

Near any such regular parameter, the finitely many critical points continue as smooth branches $y_j(u)$ by the inverse function theorem. They exhaust all critical points at nearby parameters. Otherwise, by the uniform bound, a sequence of additional critical points would converge along a subsequence to one of the original points, contradicting local uniqueness. Write $s_j$ for the state of a branch. By stationarity, its critical value $a_j(u)=F_{s_j}^u(y_j(u))$ satisfies
$$
 \nabla_u a_j(u)=2c\big(u-y_j(u)\big).
$$
At any equality $a_j(u)=a_k(u)$ with $y_j(u)\ne y_k(u)$, the gradient of the difference is nonzero. The corresponding exceptional set lies locally on a smooth hypersurface, so it has measure zero. A countable cover of the regular parameter set by these branch neighborhoods and the finitely many pairs on each neighborhood prove (10).

**Local agreement at a tie.** We may further choose the common tilt so that whenever $y$ is critical for $F_s^u$ and any state $t$ satisfies $F_t^u(y)=F_s^u(y)$, the two functions agree on a neighborhood of $y$. In particular $y$ is also critical for $F_t^u$ with the same Hessian. To see this, take one of the regular branch neighborhoods inside any given small parameter ball. For every branch $j$ and every state $t$ exclude the relative boundary of the closed equality set
$$
 \{u:F_t^u(y_j(u))=a_j(u)\}.
$$
The finitely many boundaries are nowhere dense, leaving a nonempty open subset. There we can still require (10) and the prescribed null-set avoidance. Any equality at the chosen parameter persists throughout a parameter neighborhood. Its two common quadratic terms cancel, giving $\bar f_t(y_j(u))=\bar f_{s_j}(y_j(u))$ there. Since $y_j$ is a local inverse of $G_{s_j}$, these prices fill a neighborhood of the original price. Restoring the common quadratic at the chosen tilt proves local agreement. $\square$
