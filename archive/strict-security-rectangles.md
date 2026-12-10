# Uniform equilibrium from rectangles of best actions at the security values

Let $S$, $I$, and the statewise action sets be finite. States and simultaneous actions are publicly observed. Behavioral choices are independent conditional on history. Write $g_i(s,a)$ for the stage reward, $P_a f(s)$ for the expected value of $f$ at the next state, and $m_i(s)$ for the independent-opponent uniform upper minmax. All rewards are bounded. A permanent absorber with fixed rewards can be retained as an ordinary singleton-action state.

**Theorem.** Suppose that at each state $s$ there are nonempty sets $T_i(s)\subset A_i(s)$ with the following property. For each player $i$ and every pure rival tuple $a_{-i}\in\prod_{j\ne i}T_j(s)$, the set of all maximizers over $d_i\in A_i(s)$ of
$$
                  P_{d_i,a_{-i}}m_i(s)
$$
is exactly $T_i(s)$. Then the game has a payoff vector satisfying both inequalities of FC #7957 from every initial state, against every unilateral behavioral deviation and for one profile at each accuracy across all sufficiently large horizons.

The sets can be singletons, as when the one-stage game of expected successor minmax payoffs has a strict pure Nash equilibrium at every state. They can also contain all actions. The hypothesis places no restriction on stage reward interactions. In an additive-transition game the part of an expected successor minmax affected by $i$'s action is independent of rivals' moves. Its full set of maximizers provides the required $T_i$. A switching-controller game is an example.

The construction follows the restriction and recurrent-class arguments of Flesch, Thuijsman and Vrieze, especially Lemma 11, Theorem 12 and Remark 13. Their evaluation on p. 484 is the liminf of expected finite-horizon means. The argument below gives the uniform finite-horizon inequalities directly and uses rankings only against the selected rival rectangles. No priority claim is intended. [Primary paper, §§1 and 5](https://dke.maastrichtuniversity.nl/f.thuijsman/additive.pdf) · [Journal version](https://doi.org/10.1016/j.ejor.2006.03.031)

## The restricted discounted floors

For present-stage weight $0<\lambda<1$, let $v_i^\lambda$ be the physical discounted upper minmax against independent opponents. It obeys the discounted Bellman equation
$$
 v_i^\lambda(s)=\min_{x_{-i}\ {\rm product}}\max_{d_i}
 \left[\lambda g_i(s,d_i,x_{-i})+
      (1-\lambda)P_{d_i,x_{-i}}v_i^\lambda(s)\right],
 \qquad v_i^\lambda\longrightarrow m_i .
$$
The uniform upper punishment caps all sufficiently long expected averages against every behavioral response. These results are for independent opponents. [Neyman, §1.1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

The positive gap between the permitted and excluded actions against permitted pure rivals has a positive minimum over the finitely many strict comparisons, whenever any exist. It survives averaging over permitted rival products. Bounded stage payoffs and $v_i^\lambda\to m_i$ then imply that, for every sufficiently small $\lambda$, an unrestricted maximizer of the displayed discounted expression against any permitted rival product is permitted. Restrict all players at all states to $T_i(s)$. At $v_i^\lambda$ the restricted Bellman operator is at least $v_i^\lambda$ because shrinking the opponents' menu can only increase the minimum and a maximizing own action was retained. Iteration of its monotone discount contraction gives $v_i^{\lambda,T}\ge v_i^\lambda$. Also, for any permitted pure tuple $a$, passing to the limit in the unrestricted equation gives
$$
 m_i(s)\ \le\ \max_{d_i}P_{d_i,a_{-i}}m_i(s)
       =P_a m_i(s).
$$
In particular an unrestricted own deviation against a publicly prescribed permitted pure tuple has expected successor minmax at most $P_a m_i(s)$.

## Recurrent states with individually rational honest rewards

Select an everywhere fully mixed product on the restricted actions and list its closed irreducible classes $E_1,\ldots,E_\ell$. Every permitted joint tuple at a state of $E_j$ stays in $E_j$, by full support. The vector $m_i$ is subharmonic under this chain by the preceding inequality, hence constant on each $E_j$: integrate against its strictly positive invariant weights to get equality, then use the maximum principle.

For every sufficiently small $\lambda$, choose a stationary discounted Nash equilibrium $x^\lambda$ in the restricted game. For completeness, the discounted value under any stationary product is continuous in that product, by the discounted resolvent. The correspondence taking it to the product of distributions supported on the best one-stage discounted actions given those values has a fixed point by Kakutani. At a fixed point each player's Bellman optimality against the prescribed stationary rivals holds for arbitrary behavioral deviations, by discounted iteration. In particular its value $u_i^\lambda(s)$ is at least $v_i^{\lambda,T}(s)$.

Inside each $E_j$ choose a closed irreducible class $K_j^\lambda$ of $x^\lambda$. Take one sequence $\lambda\downarrow0$ on which all these nonempty sets are fixed, writing $K_j$, and on which their invariant payoff vectors converge. For the invariant law $\nu_j^\lambda$ of $x^\lambda$ on $K_j$, stationarity and its discounted payoff equation yield
$$
 b_{i,j}^\lambda=\sum_{s\in K_j}\nu_j^\lambda(s)g_i(s,x^\lambda(s))
       =\sum_{s\in K_j}\nu_j^\lambda(s)u_i^\lambda(s)
       \ \ge\ \min_{s\in E_j} v_i^\lambda(s).
$$
Since $m_i$ is constant on $E_j$, each limiting mean $b_{i,j}^*$ is at least that constant. Mixed stage rewards here are the actual joint-action averages, with no separability condition and no replacement of each noncontroller's actual utility by a security reward.

Fix $\rho>0$ and an index for which $b^\lambda$ is within $\rho$ of all these limits. At every state $s\in K_j$ approximate the joint-action probabilities $x^\lambda(s)(a)$ by rational weights $q_s(a)$ with exactly their positive support. The averaged kernel remains irreducible on $K_j$ with the same edges. Its unique invariant distribution varies continuously at that kernel, by compactness and uniqueness. Choose the approximation so its invariant reward $\widehat b_j$ is within another $\rho$ of $b_j^\lambda$.

Implement $q_s$ by a finite public list of pure joint tuples at $s$, having the prescribed integer multiplicities and advancing one position per visit to $s$. The players know exactly which action each must take; no random selection device is used. On every path, tuple counts after any number of visits differ from their prescribed proportions by at most the list length. The bounded martingale strong law for successor indicators gives balance for every empirical accumulation point. Its state marginal is therefore invariant for the irreducible averaged kernel and unique; all tuple frequencies and stage payoffs converge almost surely to the prescribed invariant frequencies and $\widehat b_j$. This holds from every choice of initial counters. All augmented states and counters are finite, so honest expected averages approach $\widehat b_j$ uniformly over these starts. [Finite public lists and occupation proof](survival-occupation-bridges.md)

## Transient routing and all-horizon incentives

From each state outside $K=\bigcup_jK_j$, there is a path in the graph of permitted pure tuples to $K$. Indeed the full-support chain can reach some $E_j$, from which irreducibility connects to $K_j$. Choose a deterministic permitted joint tuple at each state outside $K$ with a positive-probability successor one edge nearer to $K$. From every such state the resulting chain hits $K$ with a common geometric block tail, since there are finitely many states and positive transition probabilities. Fix this routing policy once, independent of $\rho$, and write $p_j(s)$ for the probability of first hitting $K$ in $K_j$. When $s\in K_j$ let $p_j(s)=1$. Begin the corresponding list controller at that hit.

The honest finite-state plan has limiting expected payoff
$$
 \widehat v_i(s)=\sum_jp_j(s)\widehat b_{i,j},\qquad
 v_i(s)=\sum_jp_j(s)b^*_{i,j}.
$$
Its expected averages converge to $\widehat v_i$ uniformly over the finitely many initial physical states and legal counter phases. This follows from the bounded means on $K$, the proper transient segment and bounded convergence. The same functions apply to all phases at a given physical state and $\|\widehat v-v\|_\infty\le2\rho$.

On $K$, $\widehat v_i(s)\ge m_i(s)-2\rho$. Elsewhere the same inequality follows by bounded optional stopping of the $m_i$ submartingale along the proper route. At each prescribed tuple $a$, all its successors follow the honest controller and $P_a\widehat v_i(s)=\widehat v_i(s)$, including within $K$. For every unrestricted alternative $d_i$,
$$
           P_{d_i,a_{-i}}m_i(s)
       \le P_a m_i(s)
       \le \widehat v_i(s)+2\rho .
$$
This is an expectation conditional on the deviator's chosen action before observing the successor.

At the first action different from the current public prescription, identify its actor and, starting at the observed successor, use a physical uniform $\rho$-upper-minmax punishment for that actor. Fix any unilateral behavioral deviation, any initial state and any horizon $N$. Couple the deviating and honest paths up to the first disagreement. At a reached pre-action history where a disagreement is chosen, the honest continuation with $L$ stages left, including the current one, has expected average at least $\widehat v_i(s)-\rho$ if $L$ exceeds a common honest threshold. The deviator thereafter earns at most the bounded deviation-stage reward plus $(L-1)(\widehat v_i(s)+3\rho)$ if $L-1$ exceeds the uniform punishment threshold. Shorter remainders have a total difference bounded by the payoff range times a common constant, independent of $N$ and the deviator. The planned and deviating paths coincide if no disagreement occurs through $N$. Integrating these conditional comparisons shows that the initial normalized gain is at most $4\rho+O_\rho(1/N)$. All thresholds are uniform over starts and deviations. Choose $\rho$ sufficiently small for the desired accuracy, then $N_\varepsilon$ sufficiently large. The same profile for that accuracy gives both FC inequalities for every larger horizon with fixed target $v$.

## What a proper policy to an exceptional anchor supplies

If there are exceptional anchors where the rectangle hypothesis fails, a proper deterministic permitted policy from the other states supplies finite return/exit excursions and the pointwise physical minmax comparisons above. Properness by itself does not supply the discounted lower consistency needed by the unequal-duration macro reduction.

For example let $h$ be a compulsory zero-payoff anchor leading to a state $z$. At $z$, a player can return to $h$ with zero reward or stay at $z$ with reward one. There are no other strategic choices or true absorbers. The physical minmax is one at both states and every action is a permitted successor-minmax maximizer. The only proper deterministic **stationary** routing policy returns immediately, while another permitted policy keeps $z$ forever. Along the proper route a round has $D=2,\ G=0$, with sure endpoint $h$. The transformed macro flow $m+\kappa(G-Dm)$ is $1-2\kappa$, so its upper minmax falls strictly below the physical one by $2\kappa$. The honest physical payoff along that route is zero at every horizon. Repeating stay forever solves the actual game. This witness refutes the inference from existence of a proper routing policy to the required price comparison, even within a full rectangle. It does not rule out selecting other histories or solving an interior class first. The [multi-anchor audit](multi-anchor-excursions-audit.md) gives sufficient discounted and endpoint conditions when a routing policy is available.
