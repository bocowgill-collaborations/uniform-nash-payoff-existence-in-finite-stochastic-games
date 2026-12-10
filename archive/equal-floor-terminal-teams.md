# Equal security floors for two teams at absorption

Let a finite game have one live state and absorbing labels $f$. Let $e(a)$ be the probability of absorption after pure joint action $a$ and $r_i(f)$ the fixed subsequent reward. Write $g_i(a)$ for the current reward at the live state, and extend multilinearly to products. All current actions and transitions are public and simultaneous private randomizations are independent. Up to positive affine normalizations applied separately to players, assume that their absorbing payoffs have at most two types. Thus $r_i(f)=r_G(f)$ for each member $i$ of team $G$. In the same normalized units assume that the original independent-opponent uniform upper minmax equals one number $m_G$ for everyone on team $G$. The $g_i$ can differ arbitrarily within each team.

**Theorem.** The original game has a uniform Nash payoff. One independent behavioral profile per accuracy works from all initial states, across all sufficiently large horizons and against all unilateral behavioral deviations. Equality of security floors within teams matters for the argument. No equality of stage rewards within teams is assumed.

## One selection at two small scales

Write $m_i=m_G$ for $i\in G$. For $0<t\le1$ and a mixed product $x$, assign the artificial current reward
$$
           h_i(x)=m_i+t\min\{g_i(x)-m_i,0\}.
$$
This reward is a function of the prescribed mixed product. It is used only for a mathematical fixed point. Set $D_i(x)=\sum_f P(f\mid x)r_i(f)$, $e(x)=\sum_f P(f\mid x)$. Fix a current-date discount rate $\delta\in(0,1)$ and let $\alpha=\delta/(1-\delta)$. The stationary value of $x$ is
$$
 V_i(x)=\delta h_i(x)+(1-\delta)[D_i(x)+(1-e(x))V_i(x)].
$$
It is continuous in $x$. For each player maximize the right hand side over their current mixed action against the given rival product, keeping $V_i(x)$ frozen. The maximizing correspondence is nonempty, closed-graph, convex-valued because $h_i$ is concave in the player's own mixture. Kakutani on the product of simplexes gives a fixed point. Bellman iteration proves optimality against all stagewise choices of mixtures against the frozen stationary rivals in this auxiliary discounted problem. Only this local stationary property is needed.

Here is an elementary proof that this fixed point satisfies all the original security floors up to an error $o(t)$. For any stationary rival product $y$, write $e_y(z),D_y(z),g_y(z)$ at own mixed action $z$, suppressing index $i$. Put
$$
  \kappa_\delta=\max_{i}\sup_{0<\lambda\le\delta}|m_i^\lambda-m_i|,
  \qquad w=m_i-\kappa_\delta ,
$$
where $m_i^\lambda$ is the ordinary discounted upper minmax in the physical game. This quantity tends to zero by the finite-game independent-opponent upper-minmax theorem. For $\theta\in[0,1]$ define
$$
 L(z,\theta)=D_y(z)-e_y(z)w+
          \alpha t\theta(g_y(z)-w)+\alpha(1-t\theta)(m_i-w).
$$
For $\theta>0$, set $\lambda'=\alpha t\theta/(1+\alpha t\theta)\le\delta$. The discounted minmax Bellman equation and $w\le m_i^{\lambda'}$ give an own pure move making the sum of the first three terms nonnegative. Indeed at $m_i^{\lambda'}$ the corresponding maximum against this particular $y$ is nonnegative, and lowering the tested scalar to $w$ adds $(e_y(z)+\alpha t\theta)(m_i^{\lambda'}-w)$. The final term is nonnegative. For $\theta=0$ the same conclusion follows from the limiting Bellman inequality at $m_i$. Thus $\min_\theta\max_z L(z,\theta)\ge0$. The two variables range over compact convex sets and $L$ is affine separately, so the finite-dimensional minimax theorem gives a single mixed action with $\min_\theta L(z,\theta)\ge0$. That minimum is
$$
        D_y(z)-e_y(z)w+\alpha[h_i(z,y)-w].
$$
Repeating this mixed action against the stationary rivals pays at least $w$ in the auxiliary discounted problem by its scalar Bellman formula. Hence $V_i(x)\ge m_i-\kappa_\delta$ at every selected fixed point. Take for example $t\downarrow0$ and $\delta=\delta(t)\downarrow0$ sufficiently small that $\kappa_\delta\le t^2$. [Neyman, §3 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

## Discounted comparisons and physical exits

Pass to a subsequence of the fixed points with product limit $x^*$ and value limit $v$. When $a=e(x)>0$, let $U_i=D_i(x)/a$, the actual conditional absorbing payoff. It agrees within teams. Put
$$
    \xi=\frac{a}{\alpha+a},\qquad V_i=(1-\xi)h_i(x)+\xi U_i .
$$
When $a=0$, set $\xi=0$ and ignore $U$. Since $h_i=m_G+O(t)$, the above identity and the common discount imply $|V_i-V_j|=O(t)$ within a team, regardless of the absorption speed. Thus $v_i=v_G\ge m_G$ in each team.

Against the incumbent rivals put $P_d=D_i(d,x_{-i})-e(d,x_{-i})V_i$, and let $P_x=\sum_d x_i(d)P_d=D_i(x)-aV_i=\alpha(V_i-h_i(x))$. Optimality against a pure action gives $P_d\le P_x+O(\alpha t)$, because $h_i$ has range $O(t)$. For every positively supported $d$ we also have $P_d\ge P_x-O(\alpha t)$ uniformly, even when $x_i(d)\to0$. If $x_i(d)<1$, the direction $x_i-\delta_d$ from $x_i$ is feasible for a sufficiently small positive distance (depending on its actual weight). Optimality along that direction and the $O(t)$ Lipschitz bound for $h_i$ bound $P_x-P_d$ by $O(\alpha t)$ after division by that distance. If $x_i(d)=1$ the formula is immediate. No fixed lower bound on the support probability is used. In particular, every unilateral move at the limiting base has conditional absorbing reward at most $v_i$ when its departure probability is positive. It follows that its expected successor minmax, under a one-step deviation and immediate public punishment, is at most $v_i$ for *every* move, including when the move cannot depart.

If $e(x^*)>0$, the honest absorption times for the selected profiles have uniformly bounded means and $U\to v$. At a supported action of $x_i^*$ which can depart, the comparison with equality just obtained implies that its conditional absorbing reward equals $v_i$. Thus Solan's Lemma 4.2 gives the original equilibrium; it applies with the original security floors by the preceding bounds. Alternatively, truncate the stationary products at $\lfloor\delta^{-1/2}\rfloor$, compare each prefix deviation by a best response in the auxiliary problem after timeout using the floor bound, and implement by the [finite timeout procedure](minmax-timeout.md). A bounded artificial current reward makes an $O(\sqrt\delta)$ error in that comparison. In using the nonlinear $h_i$, a deviation is evaluated at its actual mixed prescriptions; their finite prefix still incurs only the bounded early-weight error. [Solan, Lemma 4.2](https://www.math.tau.ac.il/~eilons/team.pdf)

Henceforth $x^*$ is all-live. If $\xi/t\to0$, then $V_i\ge m_i-o(t)$ and $(1-\xi)h_i+\xi U_i=h_i+o(t)$ by boundedness. The defining clipped formula implies $g_i(x^*)\ge m_i=v_i$. The preceding one-step successor caps thus hold at thresholds $g_i(x^*)$. Repeat $x^*$ while monitoring unsupported actions and cumulative physical rewards, punishing at the actual state after a rare alarm. This implements the constant vector $g(x^*)$ as a uniform Nash payoff by [the live monitoring proof](full-game-obstruction.md), or by Solan's Lemma 4.2.

Otherwise pass to a subsequence with $\xi\ge c t$ for a constant $c>0$. Then $a>0$. Since $h_i\le m_i$, we have $V_i-h_i\ge-\kappa_\delta$, and
$$
 U_i-V_i=\frac{1-\xi}{\xi}(V_i-h_i)\ge-\kappa_\delta/(ct).
$$
Along a further subsequence $U\to u$ with $u\ge v$. This includes $\xi\to0$ as slowly as order $t$.

## Primitive exit labels and incentive comparisons

Call an action of player $i$ rare when it lies outside $\operatorname{supp}x_i^*$; every such action has probability tending to zero. Partition the pure tuples by the exact set $S$ of players using rare actions and their specified choices $b_S$, with the other players using actions from the limiting support. Keep only classes with positive limiting share $\mu_{S,b}$ among honest departures, passing to subsequences of supports and weights. Since $x^*$ stays live, these have $S\ne\varnothing$. The conditional probability of departure at such a class has positive limit $e(x^*_{-S},b_S)>0$. Indeed if this row has zero departure probability then every pure tuple in its support has zero departure probability and the class contributes exactly zero at every date in the sequence. Given this class and departure, its mean tends to
$$
          r_{S,b,i}=D_i(x^*_{-S},b_S)/e(x^*_{-S},b_S).
$$
If a proper subset $T\subsetneq S$ can already depart with $b_T$, the weights of the two classes before taking the departure indicator differ by the disappearing product $\prod_{j\in S\setminus T}x_j(b_j)$ up to factors tending to one. The class with $T$ has positive limiting conditional departure probability, so the ratio of departure masses of the $S$-class to the $T$-class tends to zero. This contradicts positive limiting share for $S$. Thus every retained label is a primitive neighbor in Solan's terminology. We obtain $u=\sum\mu_{S,b}r_{S,b}$. For a singleton neighbor of player $i$ with positive mass, supported one-step equality gives $r_{\{i\},b,i}=v_i$.

More generally, for every rare action $d$ of player $i$, we have the *incidence equality*
$$
  \sum_{(S,b):i\in S,\ b_i=d}
      \mu_{S,b}\big(r_{S,b,i}-v_i\big)=0 .
$$
Indeed $x_i(d)P_d/a=x_i(d)(U_i-V_i)+O(x_i(d)\alpha t/a)$ by the supported comparison; the same conclusion holds with both sides zero if $x_i(d)=0$ since it then has no marked mass. The right side tends to zero because $\alpha t/a=t(1-\xi)/\xi\le1/c$. On the left, disintegrate over the exact marked exit classes; the number of classes is finite. This controls actions that matter only through simultaneous rare moves even when $e(d,x_{-i})\to0$. These incidence equations hold with arbitrarily many terminal types whenever their minmaxs agree within type. The following deletion step uses the bound of two types.

## Two terminal coordinates

Every unilateral successor-minmax comparison at $x^*$ is at most $v_i$. If a singleton retained label's reward vector dominates $v$, activate that sole volunteer using an independent rare move of theirs at $x^*$. Solan's Lemma 4.3 implements the target absorbing vector from the genuine live game. Its hypothesis is exactly the physical one-step cap at the base; teammates may have different physical live payoffs. If no singleton retained label dominates $v$, each such label agrees with $v$ in the actor's whole team and is strictly below $v$ in the other team. With a single type no such label is possible. With at most two types they are all coordinatewise at most $v$, each strict somewhere. Removing them from a mean $u\ge v$ leaves positive mass on the remaining classes whenever singleton labels were present; otherwise all retained labels already have size at least two. The renormalized remaining mean is coordinatewise at least $v$. When all singletons were absent this simply uses $u\ge v$. Solan's Lemma 4.5 implements that mean by a deterministic public cycle over these primitive neighbors of size at least two and privately independent perturbations at each date. The proof of this lemma is for general $n$-player absorbing games and tests using the *physical* minmax values, so the original heterogeneous live rewards are admissible. Its perturbed equilibrium meets the usual uniform finite-horizon Nash estimates, after shrinking tolerances to account for the target-vs-honest regret convention. Absorbing starting states already pay their unique vectors. This proves the stated theorem. [Solan, Definitions 2.3 and 4.1, Lemmas 4.3 and 4.5, and Case 4 in §5](https://www.math.tau.ac.il/~eilons/team.pdf)

## Why changing the physical rates alone fails, even with minmax tilts

Choose $0<c<1$. In the live state row chooses $T$ or $U$, column $C$ or $Q$, and a third player is passive. Write $p=\Pr(T)$, $q=\Pr(Q)$. On every live action day, the current rewards are $(-{\bf1}_T,0,1)$. Column $C$ returns to the live state. On $Q$ the game enters the absorber paying
$$
    (c+(1-c){\bf1}_T,\ 1-2{\bf1}_T,\ c+(1-c){\bf1}_T).
$$
Row and the third player share terminal utility. Their physical floor vector together with column's, in player order, is $(0,0,c)$. Row and column respectively secure zero with $U$ and $C$, and can be held to zero by $C$ and $T$ respectively. All rewards to the third player are at least $c$, and immediate $U,Q$ yields $c$ after one bounded stage.

Allow each player an arbitrary fixed personal rate $\delta_i>0$, possibly selected endogenously at the incumbent and subsequently frozen for comparisons. Also allow live rewards tilted to their physical floors independently, with coefficients $0\le\theta_i\le1$, so the live flow is now $(-\theta_{\rm row}{\bf1}_T,0,c+\theta_3(1-c))$. Componentwise clipping the mean live flow at its floor additionally makes the third flow exactly $c$ and leaves the other calculations intact. For sufficiently small rates, if $\theta_{\rm row}>0$, every stationary discounted equilibrium has
$$
 p=1/2,\qquad q=\frac{\delta_{\rm row}\theta_{\rm row}}{(1-\delta_{\rm row})(1-c)},
 \qquad V_{\rm row}=\frac{c\theta_{\rm row}}{1-c+\theta_{\rm row}}
                  \le\frac c{2-c}<c.
$$
Indeed row's gain of $T$ over $U$ is $(1-\delta_{\rm row})q(1-c)-\delta_{\rm row}\theta_{\rm row}$. Each corner $q=0,1$ is ruled out by column's choice against the resulting pure row. Interior column mixing then forces $V_{\rm col}=0$ by indifference to returning with zero flow; $Q$ therefore requires $p=1/2$. Row indifference and the stationary value from $U$ give the formulas. If $\theta_{\rm row}=0$, $q>0$ would force $T$, making $Q$ suboptimal for column, so $q=0$, $p\ge1/2$ and $V_{\rm row}=0$. In all cases the third player's value is at least $c$. This proves a fixed within-team price gap for every choice of rates and tilts. At every incumbent limiting all-live row the physical row flow is at most $-1/2$, below its genuine security floor. The ratio $q/\delta_{\rm row}$ stays bounded, preventing a cutoff $T$ with both $\delta_{\rm row}T\to0$ and honest timeout $(1-q)^T\to0$. Thus forced common prices, live implementation of this base, and that fast-cutoff condition can all fail together. The physical game nonetheless has a uniform solution: at the fair row and all-continuing column, the column singleton trigger pays $((1+c)/2,0,(1+c)/2)$, which dominates all successor-minmax caps at that base. Apply Lemma 4.3. This counterexample is to the rate-selection proposal only.

Even at a fixed product with $0<e<1$, exact discounted price alignment in a team is constrained by its live flows. A common price $P$ strictly between $c_i$ and $U_G$ can be achieved with odds $\delta_i/(1-\delta_i)=e(U_G-P)/(P-c_i)$. With genuinely opposite signed gaps or a zero gap the only possible shared endpoint in the limit is $U_G$; each teammate whose gap has nonzero limit then requires $\delta_i/e\to0$. The example supplies a physical equilibrium calculation forcing the obstruction.
