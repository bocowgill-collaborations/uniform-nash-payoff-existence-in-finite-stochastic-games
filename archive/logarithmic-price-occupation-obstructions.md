# A two-price obstruction to conditional balance of logarithmic occupations

The [logarithmic occupation argument](logarithmic-occupation-and-one-residual-player.md) gives an unconditional reward identity. Conditional balance at each vector of remaining-horizon payoffs can fail even for exact finite-horizon Nash equilibria with a fixed payoff at the root. In the example below there is just one independent payoff coordinate. Its two possible prices are separated by actual physical minmax floors.

**Game.** There are two live states $z=0,1$, two payoff recipients and an indifferent controller. Put $v_0=1/3$ and $v_1=2/3$. The recipients independently choose Wait or Claim. If either claims, the current and all subsequent payoffs to the recipients are $(v_z,1-v_z)$. Otherwise the controller's prize bit $y$ pays $(y,1-y)$ at this stage, and its switch bit decides whether to flip the public state. Both bits belong to a single finite action of the controller. All state transitions are deterministic; all actions are public. The controller receives zero. The recipients' physical upper minmaxs at $z$ are exactly $(v_z,1-v_z)$. Each can claim immediately to guarantee its coordinate, and its rival can claim immediately to cap it there.

**Exact finite-horizon equilibria.** Both recipients always wait. At $k\ge2$ remaining dates let the controller pay $y=z$ and switch with probability $1/(k-1)$. With one date left it pays $y=1$ with probability $v_z$. At any live history the first recipient's expected payoff averaged over the remaining dates is exactly $v_z$. Indeed, with $p_k=1/(k-1)$,
$$
 k v_z=z+(k-1)[(1-p_k)v_z+p_k v_{1-z}].
$$
Claiming gives the same payoff as waiting and continuing optimally. Backward induction therefore controls every behavioral deviation, including stopping policies using the entire public history. The second recipient has the complementary payoffs. These profiles are exact Nash at every horizon, from either start. Their root payoffs already agree across horizons. They do depend on the horizon.

**Logarithmic sample.** Start in state zero with $N$ dates remaining. Sample an independent remaining date $k\in[K,N]$ with weight $1/(kH)$, where $H=\sum_{k=K}^N 1/k$, $K\to\infty$, and $N/K\to\infty$. For $k\ge3$,
$$
 \mathbb E[(-1)^{z_k}]
 =\prod_{r=k}^{N-1}(1-2/r)
 =\frac{(k-1)(k-2)}{(N-1)(N-2)}.
$$
The logarithmically weighted mean of this expression tends to zero, since its unnormalized weighted sum is bounded. The limiting law puts mass $1/2$ at each mode. Its one-step transitions preserve the price, since $p_k\le1/(K-1)$. At the lower price the current first reward is zero; at the upper price it is one. Hence
$$
 \mathbb E[g-V\mid V=1/3]=-1/3,\qquad
 \mathbb E[g-V\mid V=2/3]=1/3
$$
for this coordinate, although $\mathbb E[g-V]=0$. The squared one-step change in price has expectation $1/[9(k-1)]$. Its *unweighted* sum divided by $H$ tends to $1/9$. Thus a quadratic term can survive the logarithmic normalization even though switches disappear at a typical sampled date. The [separate triangular example](logarithmic-occupation-and-one-residual-player.md) shows how deterministic circulation can defeat conditional balance with no such jumps.

**Natural future-date coupling.** In any honest finite-horizon profile, having chosen $k$, draw $j$ uniformly from $1,\dots,k$, independently of the play. The reward at the future stage with $j$ dates remaining has conditional mean equal to the honest remaining payoff vector $V_k$, given $k$ and the public history at $k$. This is just the definition of the remaining average. The marginal weight of $j$ is
$$
 u_j=H^{-1}\sum_{k=\max(K,j)}^N k^{-2}.
$$
Its total variation distance from the logarithmic weights is $O(1/H)$. For $j\ge K$, integral comparison gives $\sum_{k=j}^N k^{-2}=1/j+O(j^{-2}+1/N)$, and the total mass below $K$ is at most $(K-1)H^{-1}\sum_{k=K}^{\infty}k^{-2}$. Thus the coupling asymptotically preserves the marginal law of the physical sampled rows, while making their *future* rewards have the correct conditional mean at the starting price. In particular the limiting current reward marginal dominates the limiting price marginal in convex order.

It cannot in general preserve the necessary deviation ceilings at the reassigned starting price. In this example the full recipient prices are $(1/3,2/3)$ and $(2/3,1/3)$. A row at the opposite physical state has an immediate claim strictly above one coordinate of the proposed price. Consequently **every** coupling that keeps the sampled state-action marginal and respects both starting-price caps must pair each state with its own price. The size of the obstruction can be read off exactly. In any coupling of the two uniform mode marginals, let $q$ be the conditional probability of pairing to the opposite mode, which is the same from either mode. The absolute conditional reward error for the first coordinate is $|q-1/3|$ in each mode. The expected maximum positive coordinatewise floor violation is $q/3$. Exact reward balance therefore entails an expected violation of $1/9$. The same cost remains in the limit for vanishing conditional reward error. This defeats a repair by arbitrary rearrangement of the sampled rows, not just the particular future-date coupling.

For comparison, any continuously differentiable convex test $f$ obeys the one-sided limit constraint $\int \nabla f(V)\cdot(g-V)\ge0$. Conditional convexity and the honest recursion give $\mathbb E[f(V_{k-1})-f(V_k)\mid h_k]\ge\nabla f(V_k)\cdot(V_k-\mathbb E[g_k\mid h_k])/(k-1)$. The unweighted sum telescopes to bounded endpoints; replacing $1/(k-1)$ by $1/k$ costs $O(1/K)$ before dividing by $H$. In the scalar example $f(v)=v^2/2$ gives strict inequality, with left side $1/18$.

**Scope.** The game itself has a uniform equilibrium: the two recipients can both claim at the root. The example rules out an inference about an arbitrary sequence of finite-horizon equilibria. It leaves open changing the equilibrium sequence or using rows outside its limiting occupation. If exactly one unit must be paid at every date, implement a claim by a deterministic three-date cycle paying the first recipient once or twice according to $z$. Its total on any prefix differs from the desired fractional sum by a bounded constant. A unilateral claim can then improve the horizon-$N$ mean by at most $O(1/N)$, and all the limiting assertions and physical upper floors are unchanged. The periodic terminal components are closed. No numerical search or Lean claim is used.
