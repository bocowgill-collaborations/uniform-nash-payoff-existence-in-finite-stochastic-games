# A public discount clock for one live state

**Theorem (paper proof).** Consider a finite game with one live state and permanent absorbing prizes, with arbitrary action-dependent live rewards, exit probabilities and prize laws. Let $z=\lambda/(1-\lambda)$ for the normalized discount rate $\lambda$. Suppose along a sequence $z\downarrow0$ there are stationary discounted Nash products converging to $x^*$, with discounted payoff vectors converging to $v$. Write $r$ for the honest probability of exit on a live date along this sequence, and $A=g(x^*)$ for the limiting expected live reward. The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds in either of the following cases.

* If $r/z\to\infty$, the fixed live target is $V=v$. This includes positive limiting exit probability and allows $r\to0$.
* If $r/z$ stays bounded and $A\ge v$ coordinatewise, the fixed live target is $V=A$. In particular $r/z\to0$ suffices.

Every absorbing state has its actual prize as target. In fact the live payoff approximation holds from every feasible live history, with a cutoff that may depend on the history. Thus the singleton menus of these targets survive every [physical prefix iteration](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator), by truncating the profile and using the targets as leaf prices. We also verify this terminal comparison directly below.

The proof uses one public balance. A decreasing function of the balance prices the gain on exit. An increasing function, set to zero on exit, prices the live reward. In the first case a player's score can be large on a rare action. The loss of the increasing function on exit pays for that correction even if a deviator chooses the rare action repeatedly.

## 1. Select products at every small discount

Let $B\ge1$ bound the absolute rewards and prizes. For a product $x$, write $r(x)$ for the exit probability and $R_i(x)$ for the **unconditional** expected prize on exit, counting zero on survival. For a pure action $a$ of $i$, a subscript $i,a$ on $g,r,R$ means evaluation against $x_{-i}$, using player $i$'s payoff where relevant. The discounted payoff $w$ and product $x$ satisfy
$$
(z+r(x))w_i=z g_i(x)+R_i(x),\qquad
R_{i,a}-r_{i,a}w_i\le -z(g_{i,a}-w_i). \tag{1}
$$
Indeed the transition date earns the live reward and the prize starts on the next date. Multiply the normalized one-step equations by $1/(1-\lambda)$. Conversely the inequalities iterate against any policy, with a terminal error bounded by $2B(1-\lambda)^n$ after $n$ steps.

Pass to a subsequence on which $t=z/(z+r)$ converges to $t^*$. Wherever the fiber is nonempty, select a triple $(x(z),w(z),t(z))$ satisfying (1), the simplex and payoff box constraints and $t(z)(z+r(x(z)))=z$, nearest in Euclidean distance to $(x^*,v,t^*)$. The fibers are compact. Break ties by successive coordinate minima. The graph of the choice is semialgebraic, since distance minimization and the tie breaks use only real polynomial comparisons and quantification. For every positive tolerance the set of $z$ with distance below it is semialgebraic and contains a sequence tending to zero. A semialgebraic subset of the line is a finite union of intervals and points, so this set contains a full interval $(0,z_0)$. Hence the choice exists at every sufficiently small $z$ and converges to the specified limit. The external algebraic fact used here is real quantifier elimination, equivalently the Tarski–Seidenberg projection theorem. [Coste, *An Introduction to Semialgebraic Geometry*, 2002, §2](https://perso.univ-rennes1.fr/michel.coste/polyens/SAG.pdf)

Hereafter abbreviate $r=r(x(z))$, $G_i=g_i(x(z))$ and use the row notation of (1) at $x(z)$. In the second case $t^*>0$ gives $r\le L z$ on a tail for some finite $L$. If $r/z\to0$, (1) gives $|w_i-G_i|\le 2Br/(z+r)\to0$, proving $A=v$.

In the first case $t(z)\to0$. We need $r\ge c z^\alpha$ for some $c>0$ and $0\le\alpha<1$. To see this, the semialgebraic graph of $t$ lies in the zero set of a nonzero polynomial $P(z,t)$. Indeed in a finite sign description discard identically zero polynomials. At any point where none of the remaining polynomials vanish the signs persist on a neighborhood, whereas the graph has empty interior. Take the product of these polynomials. Remove its common power of $z$ so $P(0,t)$ is a nonzero polynomial. By convergence $P(0,0)=0$, so $P(0,t)=t^k Q(t)$ with $k\ge1$ and $Q(0)\ne0$. On the graph $|P(0,t)|=|P(0,t)-P(z,t)|\le C z$ for small $z$, by boundedness of the polynomial difference quotient on $[0,1]^2$. Hence $t(z)\le C' z^{1/k}$, and $r=z(1-t)/t\ge c z^{1-1/k}$ as claimed.

## 2. Define the public rule and bound its increments

Choose $p>1$ with $p\alpha<1$ in the first case, and take $p=2$ in the second. Fix $0<\delta\le1$. Start the balance at $K$ and, at every live history with balance $m\ge K$, play the independent product $x(z)$ for $z=m^{-p}$. Given the public actions $(a_j)_j$, form the score
$$
u=
\begin{cases}
\displaystyle\sum_j\left[g_{j,a_j}-V_j-\delta
 -(G_j-V_j-\delta)\frac{r_{j,a_j}}r\right],
 & r/z\to\infty,\\[5pt]
\displaystyle-\delta+\sum_j(g_{j,a_j}-G_j),
 & r/z\ \text{bounded}.
\end{cases} \tag{2}
$$
Set $m'=\max(K,m-u)$ after survival. For accounting also compute $m'$ on success, freezing the balance thereafter. The formula is defined after every feasible joint action, including zero-probability actions. At absorbing states choose any fixed product.

All estimates below conditional on a live history and a fixed own action $a$ of player $i$ use the actual product of the other players. Put $\Delta=g_{i,a}-V_i$, $F=R_{i,a}-r_{i,a}V_i$ and
$$
(J,d)=
\begin{cases}
(1/r,r_{i,a}/r),& r/z\to\infty,\\
(1,0),& r/z\ \text{bounded}.
\end{cases}
$$
In the first case $m r\ge c m^{1-p\alpha}\to\infty$. In both cases $J/m\to0$ and $zJ\to0$. Write $o_K(1)$ for errors tending uniformly to zero over $m\ge K$ and all rows as $K\to\infty$, with $\delta,p$ fixed. Constants $C$ may increase from line to line and are independent of $m,K$ and the deviation.

The honest mean of $u$ is zero in the first case and $-\delta$ in the second. Conditional on the fixed own action, each rival's summand has mean zero. Consequently
$$
|\mathbb E u-(\Delta-\delta)|\le o_K(1)+C d,\qquad
|u|\le C J,\qquad \mathbb E u^2\le C J(1+d). \tag{3}
$$
For the mean, the first case has correction $-(G_i-V_i-\delta)d$, and the second has error $V_i-G_i\to0$. For the second moment in the first case, a rival's hazard ratio has mean one and is bounded by $J$, so its second moment is at most $J$. The fixed row has $d^2\le Jd$. Bound the square of the sum by the number of summands times the sum of their squares. In the second case all terms are bounded. Increase $K$ so $|u|\le m/4$ throughout.

## 3. Control exit prizes at every prefix

Take $\phi(m)=m^{1-p}/(p-1)$, so $\phi'=-m^{-p}$ and $\phi''=p m^{-p-1}$. Since reflection increases the argument and $\phi$ decreases, Taylor's inequality on $[3m/4,5m/4]$ gives
$$
\mathbb E[\phi(m')-\phi(m)]
\le z\mathbb E u+C(z/m)\mathbb E u^2.
$$
By (1), $F\le-z\Delta+(z+r_{i,a})(w_i-V_i)$. Both cases give $(w_i-V_i)_+=o_K(1)$. Using (3), we obtain
$$
F+\mathbb E[\phi(m')-\phi(m)]
\le -\delta z+o_K(1)(z+r_{i,a})
   +C z d + C z (J/m)(1+d).
$$
Here $z d\le zJ r_{i,a}$, so the last two terms are $o_K(1)(z+r_{i,a})$. For any $\eta>0$, sufficiently large $K$ therefore gives
$$
F+\mathbb E[\phi(m')-\phi(m)]
\le -\tfrac12\delta z+\eta r_{i,a}. \tag{4}
$$

From any live history $h$ number future dates starting at 1. Let $I_l$ indicate that play is live before date $l$, and use a subscript $l$ for quantities evaluated there at the deviator's actual action. Conditional independence permits averaging each row inequality over the deviator's distribution at that history. The expected sum of $I_l r_{i,a_l}$ through any horizon is at most one, by disjointness of successes. Since the balance freezes after its update on success, (4) telescopes to
$$
\mathbb E\sum_{l=1}^n I_l F_l\le\phi(m(h))+\eta \qquad(n\ge0). \tag{5}
$$
No bound on the duration under a deviation enters this estimate.

## 4. Charge the live rewards to a potential that vanishes on exit

Let $b$ vanish on $(-\infty,K]$, with derivative $\theta(m)=\min(1,\max(0,(m-K)/K))$. Thus $b(m)=m-3K/2$ for $m\ge2K$, and $b(m')=b(m-u)$ even at reflection. Write $S$ for the indicator of survival on the current date. Since $\theta$ is $1/K$-Lipschitz, for $m<3K$ the Taylor remainder of $b$ is at most $3u^2/(2m)$. For $m\ge3K$ the whole segment from $m$ to $m-u$ lies above $2K$, where $b$ is linear, and $b(m')\ge 3m/4-3K/2\ge m/4$. Hence
$$
\begin{aligned}
b(m)-\mathbb E[S b(m')]
&=b(m)-\mathbb E b(m')+\mathbb E[(1-S)b(m')]\\
&\ge \theta(m)\mathbb E u-\frac{3}{2m}\mathbb E u^2
  +\mathbf1_{\{m\ge3K\}}\,m r_{i,a}/4 .
\end{aligned} \tag{6}
$$
For $m\ge3K$ the bound $b(m')\ge m/4$ holds pointwise on exit, even when the score and the exit event depend on the same actions.

Substitution of (3) costs at most $o_K(1)+C d$, since $J/m\to0$. For $m\ge3K$ increase $K$ so $C J\le m/4$. Then $C d\le m r_{i,a}/4$. For $K\le m<3K$, $J$ has a finite upper bound depending on $K$ by the power bound in step 1 or $J=1$. Hence $C d\le C_K r_{i,a}$ for a finite constant $C_K$. It follows that
$$
\theta(m)(\Delta-\delta)
\le b(m)-\mathbb E[S b(m')]+o_K(1)+C_K r_{i,a}.
$$
If $m\ge2K$ or $\Delta\le2\delta$, then $\Delta-\theta(m)(\Delta-\delta)\le2\delta$. Otherwise take $K$ so $w_i\le V_i+\delta$. By (1),
$$
-2B r_{i,a}\le R_{i,a}-r_{i,a}w_i
\le -z(g_{i,a}-w_i)\le-\delta z.
$$
Thus $r_{i,a}\ge\delta(2K)^{-p}/(2B)$ on these remaining rows. Increasing $C_K$ pays the bounded difference there. Taking $o_K(1)\le\delta$ gives
$$
\Delta\le b(m)-\mathbb E[S b(m')]+3\delta+C_K r_{i,a}.
$$
The potential $I_l b(m_l)$ telescopes through every exit. For every unilateral policy and horizon,
$$
\frac1N\mathbb E\sum_{l=1}^N I_l\Delta_l
\le 3\delta+\frac{b(m(h))+C_K}{N}. \tag{7}
$$

## 5. Verify the honest payoffs

In the first case, for $m\ge3K$ linearity in (6) and the zero honest mean of $u$ give $b(m)-\mathbb E[S b(m')]\ge m r/4\ge1$ for large $K$. On $[K,3K)$ we have $b(m')\le4K$ and $r\ge c(3K)^{-p\alpha}$. For a finite $D_K$ we therefore have
$$
1\le b(m)-\mathbb E[S b(m')]+D_K r
$$
at all live histories under honesty. Summing gives $\mathbb E\sum_{l=1}^N I_l\le b(m(h))+D_K$. Also (1) implies
$$
\left|R_i(x(z))/r-V_i\right|
\le |w_i-V_i|+2B z/r=o_K(1).
$$
The honest average differs from $V_i$ by at most $2B(b(m(h))+D_K)/N+o_K(1)$, since live dates cost at most $2B$ each and subsequent dates earn the prize. For terminal evaluation paying $V$ on survival at any finite deadline and the prize otherwise, the honest error is at most $o_K(1)$.

In the second case, $\mathbb E u=-\delta$ honestly and $u$ is bounded. The Taylor estimate of step 3 gives $\mathbb E[\phi(m')-\phi(m)]\le-\delta z/2$ for large $K$. Thus the probability of exit through any deadline is bounded by
$$
\mathbb E\sum_l I_l r_l\le L\,\mathbb E\sum_l I_l z_l
\le 2L\phi(m(h))/\delta.
$$
Here $r_l$ is the honest hazard. The honest live mean differs from $V_i=A_i$ by $o_K(1)$ uniformly. Both the average error and the terminal error at any deadline are therefore at most $o_K(1)+4BL\phi(K)/\delta$.

## 6. Pass to the physical horizons

The deviating average minus $V_i$ equals the left side of (7) plus
$$
\mathbb E\sum_{l=1}^N I_l\frac{N-l}{N}F_l
=\frac1N\sum_{n=0}^{N-1}\mathbb E\sum_{l=1}^n I_l F_l .
$$
Indeed exit at $l$ earns the prize for exactly $N-l$ dates. Apply (5) to each prefix of the same policy, even if chosen for horizon $N$. The total excess is at most
$$
3\delta+\eta+\phi(K)+\frac{b(m(h))+C_K}{N}.
$$
For terminal evaluation the excess is at most $\eta+\phi(K)$ by (5). Choose $\delta,\eta$ small, then $K$ large, then at each history take $N$ large enough that the honest and deviating errors are each below half the desired tolerance. The terminal estimates hold for every deadline at every history, with the same $K$. Thus for the physical prefix test, replacing $V$ by the honest expected leaf price at the root costs at most the other half of the tolerance. At the original live start $m=K$ and absorbing starts earn their targets exactly, giving a common root cutoff. This proves the theorem. $\square$
