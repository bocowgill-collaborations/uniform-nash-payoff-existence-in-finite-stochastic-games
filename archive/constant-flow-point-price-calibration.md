# Calibration at a singleton individually rational terminal price

Let $H$ be the convex hull of true conditional absorbing cell means of a finite one-live-state game. Let $m$ be its true upper minmax vector, and assume $H\cap\{y:y\ge m\}=\{v\}$. Write $B=\{i:v_i=m_i\}$. If $y\in H$ and $y_B\ge m_B$, a sufficiently small positive step from $v$ towards $y$ meets all the other, strictly slack, floors. Hence $y=v$. By compactness there is a modulus $a(\kappa)\to0$ with $\|y-v\|_\infty\le a(\kappa)$ whenever $y\in H$ and $y_B\ge m_B-\kappa$.

Replace the live stage flow by a constant vector $d$ while preserving all actual transitions and absorbing rewards. In the following calculation the constant is paid on each date that starts live, including an absorbing transition. Assume $m_i-\kappa\le d_i\le m_i$ for $i\in B$, and $|d_i-v_i|\le\kappa$ for every other player. At any discount $\lambda\in(0,1)$, let $x$ be a stationary Nash equilibrium of this modified game. Write $h$ for its one-step hazard, $B_i(b)$ for the weighted absorbing receipt from response $b$, and $h_b$ for the corresponding one-step hazard (the symbol $B_i(b)$ has a different role from the coordinate set $B$). Suppose $h>0$ and put $y=B(x)/h$. Its discounted equilibrium value $V$ is
$$
 V=\theta d+(1-\theta)y,\qquad
 \theta=\lambda/(\lambda+(1-\lambda)h).
$$

For every binding player $i$ and every rival product, the physical upper-minmax Bellman inequality gives a pure action with $B_i(b)-h_bm_i\ge0$. Finite-horizon upper minmax convergence proves the Bellman inequality, since a live immediate reward is bounded and the residual horizon tends to infinity. Thus an action also attains $B_i(b)-h_bd_i\ge0$. In the modified game choosing such responses successively keeps the expected discounted value at least $d_i$: backward induction with $d_i$ at a terminal live truncation gives the estimate, and geometric discounting removes the truncation. Consequently $V_i\ge d_i$. As $h>0$, the preceding discounted decomposition yields $y_i\ge d_i\ge m_i-\kappa$ on every binding coordinate. Thus $y\to v$ as $\kappa\to0$ uniformly even when $h/\lambda\to0$. If $d_B=m_B$ exactly, $y=v$ identically.

Stationary optimality bounds every pure response by
$$
 B_i(b)-h_bV_i\le h(y_i-V_i),\qquad
 B_i(b)-h_b y_i\le (V_i-y_i)(h_b-h).
$$
The common absolute bound $e=\|V-y\|_\infty\le\kappa+a(\kappa)$ tends to zero. Repeat the physical product $x$ through a fixed finite deadline $T$, paying true $m_i$ on survival in the terminal comparison. Under an arbitrary behavioral deviation total reach-weighted $h_b$ is at most one. Honest survival is at most $\exp(-hT)$. Telescoping the displayed inequalities with fallback $y_i$, then replacing the fallback by $m_i\le y_i+a(\kappa)$, yields comparison payoff at most $y_i+e(1+hT)+a(\kappa)$. Choose $T$ with $hT\to\infty$ and $e hT\to0$ along the approximating sequence. If $e=0$, the second condition is automatic. Honest payoff tends to $v$. The ordinary deterministic-blame and physical-minmax implementation supplies $\varepsilon$-Nash strategies for all sufficiently long horizons. [Physical deadline lemma](minmax-timeout.md)

Equivalently one may look directly for an absorbing one-stage Nash equilibrium in the physical return-price game $G(w)$, along prices with $w\to v$ and $w_B\le m_B$. Its best action scores are bounded by $h(y_i-w_i)$; on binding coordinates the maximum is nonnegative, giving $y_B\ge w_B$ directly. Substitute $w$ for $V$ in the preceding comparison. This avoids a root search involving an additional discount parameter. The result is conditional on obtaining an absorbing product. If all stationary products have zero hazard, constant live rewards give no information about the actual flow incentives along their surviving paths. The two-guardian construction supplies an exact witness: in an open neighborhood of price zero the two guardians' only equilibrium behavior is both waiting and the old players' physical live stage rewards can be arbitrary in their prescribed interval. [Two-guardian construction](binding-pair-universal-extension.md)

No Lean or solver was run for this calculation.
