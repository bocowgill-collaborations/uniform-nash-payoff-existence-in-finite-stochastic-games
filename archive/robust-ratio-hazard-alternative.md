# A physical test for general one-live-state games, and its unresolved scale

Let $B_i(a), h(a), g_i(a), m_i$ denote unconditional absorbing reward, absorption probability, live-state flow and physical minmax, respectively, as in the [point theorem](singleton-terminal-ir-uniform.md). There is no dimension or individual-rationality assumption on the absorbing rewards in this note.

For a small $t>0$ (using at least two players), set $\alpha=\beta=t^{3/2}$. At a product $x$ let the opponents' test distributions for actor $i$ be the incumbent $r=x_{-i}$ and each $(1-t)r+t(d_j,x_{-i,-j})$, for one rival action replacement. For each test distribution let the ratio's numerator be $B_i+\beta m_i$ and its denominator be $h+\beta$, both as functions of the alternative own mixed action. Add a copy of the incumbent column with an additional $\alpha g_i$ in the numerator and $\alpha$ in the denominator. Let $W_i$ be the largest lower bound on all these ratios achievable with one mixed response. All denominators exceed or equal $\beta$. Equivalently, at $W_i$ the finite matrix of numerator minus $W_i$ times denominator has value zero. Continuity and compact convex maximizer sets for this centered matrix give a simultaneous product by Kakutani. No data from the artificial columns will be paid in the physical game.

Uniformly over these products, $W_i\ge m_i-o(1)$. At $m_i-\kappa$ use the physical independent-opponent Bellman floor for every discount odds in $[0,\alpha]$, where $\kappa$ bounds its discounted floor errors. A column lottery with mass $\theta$ in the extra true-flow column is approximated by independently trembling each rival's marginal with its lottery mass times $t$. The difference of expectations of a bounded row is $O(t^2)$ for the terminal score and $O(\alpha t)$ for the flow. This follows by expanding the product of the perturbed marginals; constant and linear terms agree exactly. The appropriate odds of the physical Bellman test are $\alpha\theta$. Therefore the centered matrix value at $m_i-\kappa$ is at least $-C(t^2+\alpha t)$. Lowering this test price by $C(t^2+\alpha t)/\beta$ makes the value nonnegative, proving the floor. True floor convergence uses [Neyman, Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf).

Write $h=h(x)$ and $s_i(d)=B_i(d,x_{-i})-h(d,x_{-i})W_i$. By a dual minimizing lottery of centered columns all supported rows tie against that lottery and no other row exceeds them. It differs from the incumbent scores, up to their common constant $\beta(m_i-W_i)$, by at most $O(t+\alpha)$ uniformly in the row. Thus every supported $s_i(d)$ is within $O(t+\alpha)$ of its maximum, and the same holds for its honest mean $s_i(x)$. The latter is bounded by $Ch$. At the chosen product every centered primal column has nonnegative mean and at least one has mean zero. Accordingly

$$
o(1)(-\beta)\le h(y_i-W_i),\qquad
h(y_i-W_i)\le C(t+\alpha+\beta),\qquad y=B(x)/h\quad(h>0).
$$

The first inequality uses the incumbent column and the recovered floor. In the second compare a minimizing column with the incumbent, retaining the $\beta$ shift. The true-flow column also gives

$$
\alpha (g_i(x)-W_i)\ge-h(y_i-W_i)+\beta(W_i-m_i).
$$

Here and below an asymptotic branch denotes a subsequence of these products, with bounded prices and products taken convergent wherever needed.

* If $h/t\to\infty$, $y_i-W_i\to0$. The supported own scores at $y$ are $o(1)$: the $O(t+\alpha)$ range estimate and $s_i(x)=h(y_i-W_i)$ suffice. Each score's absolute value is also bounded by $C h(d,x_{-i})$, so the total own-action variance divided by $h$ tends to zero. The limiting price covers the floors and all pure caps, by the same maximum-score estimate. The [score monitor and physical deadline](calendar-routing-audit.md) implement the limit of $y$ (one may use the varying $y$ first). Changing $y$ to its limit adds $o(h)$ mean drift and $o(h)$ variance.
* If $h/\alpha\to0$, including a sequence of exactly safe products, true flow satisfies $g_i(x)\ge W_i-o(1)\ge m_i-o(1)$. All pure price-$W$ probe scores have upper bound $O(h+t+\alpha)$. In the limit each physical successor-minmax probe is bounded by $W_i$, since $m_i\le W_i$. The limiting safe product therefore implements its true live flow.
* If $h/t\to0$ and $h/\alpha$ is bounded below by a positive constant, then $y_i\ge W_i-o(1)$ and every pure own price-$W_i$ cap has upper bound $o(1)$. Moreover, at any fixed rival override's centered column,

$$
t[B_i(d_j,x_{-j})-h(d_j,x_{-j})W_i]\ge -C h-o(\beta).
$$

Thus at the limiting safe product every unilateral departure by another player with positive limiting hazard pays at least $W_i$ in conditional mean to $i$. A retained rare singleton by $j$ pays $W_j$ to its owner by the supported-score tie. If any such singleton exists, its entire vector covers the true caps (bounded by $W$), and its owner is indifferent at its own receipt. Repeating that physical attempt at a vanishing rate implements its conditional reward vector. If no retained singleton exists, the absorption-weighted mixture of genuine minimal composite exits has mean $\lim y\ge\lim W$. The same capped base and the independent multi-person trials from the [minimal-exit proof](singleton-absorbing-calendar-audit.md) implement that mean. A singleton never used by this product can also solve if its actual conditional reward meets the caps. These statements concern the underlying physical behavioral game and its full horizon quantifiers.

The only remaining scale for this specific selector along an unsolved branch is therefore $h/t\to c\in(0,\infty)$. This is a substantive failure. The [four-player additive waiting table](asymmetric-robust-quitting-obstruction.md) has an exact robust fixed point at that scale with wait payoffs strictly exceeding the price of a volunteering actor. The first-order singleton cone has no zero-regret solution. Perturbing all rival scales hierarchically does not remove it. This physical game has other equilibria. In the [singleton-IR theorem](singleton-terminal-ir-uniform.md) the exposing sum bounds the incumbent slack much more sharply, which forces the needed protection even on this scale. In general the center price loss $y_i-W_i$ and the exposed rival's shortfall can both remain macroscopic. The open problem is to select a different physical equilibrium, synthesize changing continuation prices across the actual exits, or prove impossibility for the entire strategy class.
