# Strict floor perturbations and actual exit menus in a one-live-state game

Let $m_i$ be the physical independent-opponent upper minmax. At the unique live state, let $e(a)$ be the probability of absorption after joint action $a$, and $b_i(a)$ its unconditioned payoff contribution from the fixed absorbing labels. Write $r(a)=b(a)/e(a)$ for $e(a)>0$. The live stage reward is unrestricted; terminal rewards begin on the subsequent stage. Use the [flat-flow Bellman formula](terminal-team-prices.md) and put
$$
     \Phi_i(w)=\min_{x_{-i}}\max_d (b_i(d,x_{-i})-e(d,x_{-i})w).
$$
This continuous nonincreasing function vanishes at $m_i$. Call $i$ protected if $\Phi_i(m_i-\eta)>0$ for every $\eta>0$.

**Criterion.** Choose a nonempty set $D$ of protected players and positive numbers $h_i$ for $i\in D$, with $h_i=0$ otherwise. Take $c=m-h$. If the game has no physical uniform Nash payoff, there exist a genuinely all-live product $x^0$, an exit distribution $\nu$ among the pure joint tuples with $e(a)>0$, $p\in(0,1)$, and $V$ satisfying all the following conditions.
$$
  y=\sum_a \nu_a r(a),\quad V=pc+(1-p)y,\quad V\ge m,\quad
  b_i(d,x^0_{-i})-e(d,x^0_{-i})V_i\le0\quad(i,d).
$$
The law $\nu$ is a possible conditional exit law from products tending to $x^0$ with positive, vanishing exit rate. An explicit parametrization is below. Furthermore, for each action $d$ absent from $x_i^0$,
$$
                  \sum_{a:a_i=d}\nu_a\bigl(r_i(a)-V_i\bigr)=0.
\tag{1}
$$
In particular $y\ge m$, with strict surplus for every $i\in D$. If even the convex hull of all actual absorbing rewards contains no such vector then there is a physical uniform equilibrium. The finer test need only consider $\nu,x^0,V,p$ satisfying all the displayed conditions for one chosen $h$.

**Proof.** Replace each physical live flow by its constant $c_i$. The discounted upper minmax at current-stage weight $\delta>0$ converges to the projection of $c_i$ on the zero interval of $\Phi_i$. For protected players $m_i$ is its finite lower endpoint, and for unperturbed players $c_i=m_i$ is inside. Thus the auxiliary upper minmax converges to $m_i$ for everyone, for any fixed positive costs on the protected coordinates. Take a stationary discounted equilibrium $x^\delta$, which exists by fixed point and gives optimality against arbitrary behavioral deviations. Write
$$
 p_\delta=\frac{\delta}{\delta+(1-\delta)e(x^\delta)},\qquad
 \nu^\delta_a=\frac{x^\delta(a)e(a)}{e(x^\delta)} .
$$
With $e>0$ its actual auxiliary payoff is $V^\delta=p_\delta c+(1-p_\delta)\sum\nu^\delta_a r(a)$. At $e=0$ it is $c$, impossible for small $\delta$ by the floors. Pass to a convergent subsequence. The floors give $V\ge m$, whence $p=1$ is excluded.

If $p=0$, a finite physical prefix gives a uniform payoff. For instance take $T=\lfloor\sqrt{p_\delta}/\delta\rfloor$. Since $p_\delta\ge\delta$, $T\delta\to0$, and the geometric honesty survival $(1-e)^T\to0$ by the displayed formula for $p_\delta$. On honest absorption pay the real terminal reward; on a live timeout pay the true $m$. For a deviating prefix extend it at time $T$ by a best response in the auxiliary discounted game to the prescribed rivals. Its value is at least their discounted upper minmax, uniformly within $o(1)$ from below of $m_i$, even if that deviation causes timeout surely. The discrepancy of discount and the first $T$ physical stages costs $O(T\delta)$, and the honest cutoff replacement costs $O((1-e)^T)$. The resulting finite terminal regret tends to zero. [Public timeout attribution and physical uniform punishment](minmax-timeout.md) give a profile independent of every sufficiently large evaluation horizon. Compactness of finite-dimensional payoffs supplies the single target. Thus nonsolvability forces $0<p<1$ and $e(x^\delta)$ is of order $\delta$.

Exact auxiliary optimality against a unilateral action reads
$$
 (1-\delta)\big[b_i(d,x^\delta_{-i})-e(d,x^\delta_{-i})V^\delta_i\big]
           \le\delta(V^\delta_i-c_i).
$$
It is an equality at every positively supported action. The inequality gives the displayed limit test. Multiply by $x^\delta_i(d)$ (yielding equality also if its probability vanishes), divide by $e(x^\delta)$, and send $\delta$ to zero. Since $\delta/e(x^\delta)$ stays bounded, an action absent in the limit satisfies (1). The strict coordinate surplus follows by solving $V=pc+(1-p)y$.

**An explicit product menu.** For a fixed $x^0$, choose any subset of the actions outside its support which may appear with small positive probability; all other missing actions are permanently omitted. Among feasible tuples $a$ with $e(a)>0$, write $T(a)$ for their set of chosen outside action labels (including the identity of their player). Assign each retained outside label a positive integer $d_\ell$ and a positive coefficient $u_\ell$. Choose only tuples minimizing $\sum_{\ell\in T(a)} d_\ell$. On them assign mass proportional to
$$
      e(a)\prod_{i:a_i\in\mathrm{supp}(x_i^0)} x_i^0(a_i)
            \prod_{\ell\in T(a)}u_\ell .
$$
This gives exactly all the possible limits $\nu$ of rare conditional exit laws, including restrictions on their relative probabilities. Each listed menu is realized by giving the retained labels probabilities $u_\ell t^{d_\ell}$ and redistributing the leftover mass proportionately over the old support, with $t\downarrow0$.

For necessity, fix a subsequence of the actual positive supports and put $z_{\ell,n}=-\log x^\delta_i(\ell)\to+\infty$. Each type $T$ (a nonempty set of rare labels producing at least one absorbing tuple) has raw weight $\exp(-\mathbf1_T\cdot z_n)$ times a factor tending to a strictly positive number. Retain the types $T$ with positive limiting conditional mass, and select one of them $T_0$. For these types $(\mathbf1_T-\mathbf1_{T_0})\cdot z_n$ converges to a finite number. For all other types it tends to positive infinity. The orthogonal projection of $z_n$ onto the span of the bounded differences therefore converges to a finite vector $b$: the scalar products against any basis of that span converge. The orthogonal complement part has all coordinates tending to positive infinity and strictly separates the other types for large $n$. The complement is defined by integer equations, so perturb within it to a rational vector preserving these finitely many strict inequalities and clear denominators. This supplies positive integer exponents. Coefficients $u_\ell=\exp(-b_\ell)$ reproduce all ratios within the surviving face of types. The positive prefactors from the original support and $e$ then give exactly the formula above.

**Ordinary quitting.** Every player with $m_i\le s_i$, the own solo receipt, is protected. For any fixed rival product with a positive quit hazard, every own action has positive exit probability; some action has nonnegative excess at $m_i$ because $\Phi_i(m_i)=0$. That action gives strict positive excess below $m_i$. Against all-continuing rivals, quitting alone yields $s_i-m_i+\eta>0$. Strictness of the minimum follows by continuity and compactness. In a slow auxiliary equilibrium every player's hazard tends to zero. Rare conditional exit laws consequently give mass only to singleton outcomes. The pure-quit comparison gives $V_i\ge s_i$, and (1) gives $V_i=s_i$ whenever the corresponding singleton has positive weight. In particular if all players have $m_i\le s_i$ and there is no singleton lottery simultaneously giving *each* player a strict surplus over their own solo receipt, the physical uniform equilibrium exists: choose all players in $D$, so $c_i<s_i$, and $y_i>V_i\ge s_i$ for everyone under the putative obstruction. This condition need not hold for the four-player partner game, where equal singleton weights give every player $1/2>0$.

The floor, menu and transfer arguments here have been checked on paper. The underlying rare-action zero-excess identity for controlled recurrent regions is also in [the earlier rate note](rare-action-exit-balance.md). This note does not assert solvability when the displayed conditions are simultaneously feasible.


**Strict distinction from the full hull.** Take four players, all own solo receipts zero, all other singleton receipts minus one and live payoff minus one. Give each player a joining gain of one against each singleton. Against each pair use the outsider rule in [the explicit pair-forcing obstruction](near-certain-pair.md): one specified outsider has joining gain one and the other minus one. At a triple the sole nonparticipant earns two and would earn one by joining. The nonparticipant payoffs at pairs may be set to zero. Every $m_i\le0$ since opponents who always wait cap the player's reward at zero. The grand coalition pays everyone one, so the unrestricted terminal hull has a strict common surplus. No singleton lottery can weakly cover the four solo levels since every singleton column has sum minus three. The ordinary-quitting conclusion therefore guarantees a uniform payoff. No immediately fixed quitting coalition works: each singleton or pair can be joined profitably, each selected triple has a member wishing to leave by the displayed rule, each nonselected triple has no pair targeting it and so also has a member wishing to leave, and the grand coalition has a profitable departure. Perpetual continuation also fails at the physical flow minus one. The example shows that restricting to actual rare exit menus strengthens the full-hull criterion even when no pure immediate solution is available.
