# Which one-state continuation games have a physical certificate?

Fix a public finite stochastic game, with genuine absorbing rewards $r_f$, live states $L$, physical upper minmax $m(s)$ against independent opponents, and cooperative stationary-policy limiting-payoff hull $Q(s)$. Put $D_s=Q(s)\cap\{x:x\ge m(s)\}$. For a source $s$ and an input array $u_t\in D_t$ for $t\in L\setminus\{s\}$, stop the physical game on its first departure from $s$, paying $u_t$ in the new state. A genuine terminal $f$ pays $u_f=r_f$. The one remaining live state keeps its actual actions, stage rewards and transition probabilities. This is the shadow game.

## Local inheritance

For every such input, the hull $H_s(u)$ of its positive-hazard row conditional exit means lies in $Q(s)$. For any signed linear functional $z$, let $V_z(t)=\max_{x\in Q(t)}z\cdot x$, the cooperative mean-payoff value. Its Bellman inequality gives $V_z(s)\ge\sum_t P_a(t)V_z(t)$ at each joint action $a$. For $h_a=1-P_a(s)>0$, subtraction and division give
$$
 z\cdot\sum_{t\ne s}\frac{P_a(t)}{h_a}u_t\le V_z(s).
$$
This holds for every $z$, hence for the hull of the rows by separation. If no positive-exit row exists, that hull is empty.

The shadow minmax $\widehat m(s)$ satisfies $\widehat m(s)\ge m(s)$. For each player the physical discounted upper minmax equation becomes exactly the shadow equation upon pricing departure to $t$ at the original discounted $m_i^\lambda(t)$. Independent product opponent mixing in both equations is identical. With $e_\lambda=\max_{i,t}|m_i^\lambda(t)-m_i(t)|$, replacing these prices by $u_t$ costs at most $e_\lambda$ under any strategy pair, since at most one boundary payoff is replaced and its remaining discounted weight is at most one. Discounted upper minmax convergence now proves the inequality. In particular
$$
 P_s(u)=H_s(u)\cap\{x:x\ge\widehat m(s)\}\ \subseteq D_s.
$$

If $\dim D_s\le1$, every input at $s$ has a one-live equilibrium by the [point and segment theorem](segment-terminal-ir-uniform.md), including its empty branch. More generally it suffices that the nonconstant coordinate functions on $\operatorname{aff}D_s$ have at most two positive-affine equivalence classes. Flat coordinates stay flat and the other classes can only coincide or become flat upon restriction to $\operatorname{aff}P_s(u)$, so the [two-utility theorem](two-terminal-utilities-on-feasible-set.md) applies. The relevant normalizations and coalitions can vary with $s$. Even the hypotheses used can vary from state to state.

## Turning existence into a usable physical row

A shadow equilibrium does not by itself assign its payoff to a successful physical terminal. Use the [finite-tree extraction equivalence](full-game-ceiling-certificates.md) at the shadow start. It supplies finite comparison trees with vanishing root regret and honest timeout probability. Each good leaf is an actually implementable diagonal occupation reward of a recurrent component. If such a component contains the shadow live state, it cannot contain an absorbing label as well, since the singleton cut consisting of that label could never be left. The live good leaf therefore consists entirely of genuine all-self products. For each such product, every original unilateral next-minmax cap is at most the shadow cap: the self-loop floor is smaller by the comparison above, a changed live state pays $m_i(t)\le u_{t,i}$, and a true absorber pays the same amount. Thus its honest mean and adversarial ceiling are physically implementable using the occupation theorem with original minmax punishments. Closure pairs use the same approximating products and the same limit honest rewards. An absorbing-state subtree of a shadow certificate, including its potential timeouts, redraws only its constant receipt under any behavior and can be stopped immediately. Lowering a residual self-timeout to $m(s)$ improves the upper comparison and changes the honest expected reward by at most the bounded range times its vanishing probability. These operations give the exact physical rows used in [the compatible-cycle proof](cycles-of-compatible-continuation-prices.md).

## State-dependent refinements

Let $\Pi_s$ be the convex hull of all positive-exit row distributions $\pi_a(t)=P_a(t)/h_a$ on the physical destinations $t\ne s$. At every fixed array $u$,
$$
 H_s(u)=\left\{\sum_{t\ne s}\pi(t)u_t:\pi\in\Pi_s\right\}.
$$
In particular $\dim\Pi_s\le1$ suffices at $s$, regardless of the dimension of $D_s$ or any successor payoff region. This includes at most two distinct normalized departure rows. Directions and tests at distinct states can be unrelated.

For compact convex outer domains $E_t\subseteq D_t$, with $E_f=\{r_f\}$ at physical absorbers, form the sharper statewise bound
$$
 J_s(E)=\operatorname{conv}\bigcup_{a:h_a>0}\ \sum_{t\ne s}\pi_a(t)E_t.
$$
The displayed weighted set sums mean Minkowski sums over the actual successor values. Every $H_s(u)$ with inputs in $E$ is contained in $J_s(E)$, and $J_s(D)\subseteq Q(s)$ by the same signed support inequality. The dimension or two-utility hypothesis can therefore be tested on $J_s(D)\cap\{x\ge m(s)\}$, even if $D_s$ is much larger. Alternatively test the exact $P_s(u)$ separately at each fixed input if the larger convex set loses a row correlation. The rank test for $\Pi_s$ is an example that exploits a common input shared across all rows. Good all-self tail payoffs do not need to lie in $J_s(D)$; the latter is used only to invoke the one-live theorem.

One can reduce the admissible domains before testing them further. Define $B_s=\operatorname{conv}\{g(s,a):P_a(s)=1\}$, the possibly empty hull of safe pure physical rewards. Every physically supported all-self occupation payoff belongs to $B_s$. Starting with $E_s^0=D_s$, retain $E_f^k=\{r_f\}$ and set
$$
 E_s^{k+1}=E_s^k\cap\operatorname{conv}\bigl(B_s\cup J_s(E^k)\bigr),\qquad E_s^\infty=\bigcap_k E_s^k .
$$
All $E_s^\infty$ are nonempty. Choose ordinary stationary discounted Nash profiles at $\lambda_n\downarrow0$ and pass to a common subsequence on which products and discounted honest values $v_s^{\lambda_n}\to v_s$ converge. Their limiting values are in $D_s$, by cooperative support and minmax. Write $h_n$ for the mixed exit probability in state $s$. The discounted honest equation expresses $v_s^{\lambda_n}$ as the convex combination of its current flow $g(s,x_n)$ and its mean genuine-or-other-state value conditional on exit, with flow weight $\lambda_n/(\lambda_n+(1-\lambda_n)h_n)$. If the limiting weight is positive, $h_n\to0$, so the limiting product has only safe support and its flow lies in $B_s$. When the exit weight is positive, the corresponding conditional value has limiting form $\sum\pi_a v_t$, mixed across pure positive-hazard rows with their conditional hazard shares. Thus $v_s\in\operatorname{conv}(B_s\cup J_s(\{v\}))$. This also covers zero weights by omitting their terms. Induction shows $v_s\in E_s^k$ for every $s,k$.

For any input in $E^\infty$, any limiting certified row at $s$ has output in $E_s^\infty$. Indeed its output is in $D_s$ by the cooperative and minmax inequalities. Conditional on a successful state change, the distribution of its new priced state or true award is a mixture of the row laws $\pi_a$, by summing the finite tree's probabilities of first departure at each state-$s$ action. Thus the entire honest limiting receipt lies in $\operatorname{conv}(B_s\cup J_s(E^\infty))$, since the surviving good rewards are all-self. Using $E^\infty\subseteq E^k$, induction gives membership in every $E_s^k$. It consequently suffices for the compatible-cycle theorem to have local certificates only for arrays in $E^\infty$ and to apply the emptiness-of-common-price or absence-of-viable-pair test on these reduced domains. The same reasoning works after any finite number $k$ of iterations, since an output from input $E^k$ lies in $E^{k+1}\subseteq E^k$. The domains are outer bounds, and a shared price that survives these tests still requires a physical continuation. No certificate or existence result for arbitrary viable cycles follows.

The decreasing compact-domain operator commutes with nested intersections: represent each point of $\operatorname{conv}(B_s\cup J_s(E^k))$ using its finite row weights and a separate successor value for each row-destination. Compactness and simultaneous subselection give limiting weights and successor values in $E^\infty$. Thus $E_s^\infty=D_s\cap\operatorname{conv}(B_s\cup J_s(E^\infty))$, the greatest family contained in $D$ whose members admit those decompositions.

For a strict example let $F=(0,0),U=(2,0),L=(0,2)$ be permanent rewards. State $t$ lets player 1 choose $U$ or $L$. In $s$, player 2 can choose $t$, $F$, or a lottery with probability $\alpha\in(0,1)$ on state $b$ and the rest on $F$. State $b$ moves surely to $s$. All live rewards are zero. Here $D_t=\{U\}$, whereas $D_s=D_b=\operatorname{conv}(F,U,L)$. Indeed player 2 can keep player 1's floor zero by choosing $F$, and player 1 can keep player 2's floor zero by choosing $U$ whenever $t$ is reached. Direct substitution gives $E_s^k=\operatorname{conv}(F,U,\alpha^{\lceil k/2\rceil}L)$ and $E_b^k=\operatorname{conv}(F,U,\alpha^{\lfloor k/2\rfloor}L)$. Every finite iterate is planar there, while the limit has dimension one.

A second example shows that a pricing cycle can be eliminated. From $A$ go with equal probability to $B$ or $X$; from $B$ go with equal probability to $A$ or $Y$. At $X$ player 1 chooses between permanent $U=(1,0)$ and $W=(3/4,3/4)$. At $Y$ player 2 chooses permanent $V=(0,1)$ or $W$. Here $D_X=\{U\}$, $D_Y=\{V\}$, while $m(A)=(2/3,1/3)$ and $m(B)=(1/3,2/3)$. The cooperative continuation always taking $W$ shows $W\in D_A\cap D_B$. Nevertheless the first coordinate in $E_B^1\subseteq(D_A+V)/2$ never exceeds $1/2$, while every value in $E_A^1$ has first coordinate at least $2/3$. The common-price intersection disappears in a single round. The example also has unavoidable physical leakage on the $A,B$ cycle, so it does not separate this criterion from the independent closed-rectangle criterion.

An independent reader reconstructed nonemptiness, invariance, greatest fixed-family characterization, and strict shrinkage. The same once-only discounted boundary substitution shows that freezing any subset at genuine equilibrium payoffs can only lower the residual cooperative supporting values and raise the residual upper minmaxs. Hence the original statewise dimension and utility-type criteria survive that operation at the remaining states.

This note checks a paper implication and uses the cited finite-game and finite-tree lemmas. No Lean or solver process was started.
