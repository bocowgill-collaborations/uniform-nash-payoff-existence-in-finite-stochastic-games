# From a finite balance on one price mesh to a physical tree

Use the state spaces, bounded price box $[-M,M]^n$, Bellman modes and leaf charges of [the finite balance criterion](finite-price-balances-for-uniform-nash-existence.md). Assume nonnegative finite weights on finitely many modes with exact balance of parent minus honest child mass in every state-price cell, equal to a unit source at the designated initial cell. Denote the source price by $w_0$. Each cell has sup-norm diameter at most $\delta$. Write $L$ for the total weight of all modes, including leaves, and $e$ for their total charge, including $\|w_0-v\|_\infty$ if a target is specified.

For every positive integer $T$, there is an actual finite tree of depth at most $T$ whose charge with the same target convention is at most

$$
 e+(1+2nM)L/T+(2n+1)(T+1)\delta. \tag{1}
$$

**Generating a nominal tree.** At each cell with positive parent mass, choose one of its modes in proportion to the parent weights there. Follow a selected internal mode with the honest transition; stop at a selected leaf. The resulting substochastic transition matrix on cells is $Q$. Its initial mass is $a$, the unit at the initial cell. If $u$ denotes the cell marginal of parent weights as a row vector, cell balance reads $u=a+uQ$. Iterating gives $\sum_{j=0}^k aQ^j\le u$ componentwise, so the expected total number of visits is at most $L$. The expected charge of used nominal modes is at most their given aggregate charge, since costs are nonnegative. Zero-mass cells have zero honest visit probability.

Truncate the sampled process after at most $T$ internal decisions, replacing any surviving child by timeout at its assigned price $Z$. The probability of this replacement is at most $L/T$. It adds at most $(1+2nM)L/T$ in expected charge. Sample instructions at every untruncated child reached by a physically possible action tuple, including deviations away from the sampled honest product. If a child cell has zero parent mass, append a timeout at its assigned price $Z$; this case costs nothing in the honest expectation. Each resulting finite random tree has one instruction per public history. The conditional distribution of its honest histories is precisely the corresponding process above averaged over the sampled tree.

**Repairing every action comparison.** At a node $h$ of depth $k$ let $w_h$ be its instruction's nominal parent price, using $Z$ at specially appended timeouts. At an ordinary child of a nominal internal mode, $w_{h'}$ lies in the same state and mesh cell as its nominal assigned successor $Z(a,t)$, giving $w_{h'}\le Z(a,t)+\delta\mathbf1$ coordinatewise. This holds along every possible branch. Replace each parent price by

$$
 W_h=\min(M\mathbf1,\,w_h+(T-k)\delta\mathbf1)
$$

coordinatewise. It still exceeds the physical floor and preserves all leaf feasibility. At an internal node,
$W_{h'}\le\min(M\mathbf1,Z(a,t)+(T-k)\delta\mathbf1)$ at every child. The scalar clipping map is increasing and concave. Against every unilateral pure action, its expected child ceiling in that player's coordinate is bounded by $\min(M,w_{h,i}+(T-k)\delta)=W_{h,i}$ by original mode feasibility. Hence the repaired tree is feasible for every realization of the sampling.

**Cost.** For a fixed sampled tree let $q$ be its honest timeout probability and $b$ the honest mean of its nominal leaf comparison rewards. The repaired total charge telescopes to $q+\sum_i(W_{\rm root,i}-b_i)$. The nominal total of this same sampled tree, computed using $Z$ in each running charge and $w_h$ at each mode, equals $q+\sum_i(w_{\rm root,i}-b_i)$ plus the honest expected sum over edges of $\sum_i(w_{h',i}-Z_i)$. Its absolute edge correction is at most $nT\delta$. Raising the root adds at most $nT\delta$ more. Its repaired discrepancy from the target exceeds $\|w_0-v\|_\infty$ by at most $(T+1)\delta$, since the sampled root belongs to the source cell. This gives (1) in expectation. The distribution on sampled finite instruction trees has finite support, so one deterministic assignment costs at most this expectation. The profile implemented from that tree uses independent local randomization and requires no shared tape.

In particular a sequence of meshes with $\delta L\to0$ converts to actual trees within $o(1)$ additional cost by choosing $T=\lceil\sqrt{L/\delta}\rceil$. For each fixed positive tolerance one may also take that limit with a bound on $L$ depending only on the tolerance. The $\Theta(d)$ lower example for the specified payoff [still satisfies this growth condition on the factorial mesh](why-the-mass-of-finite-bellman-balances-must-grow.md). The proof supplies a sufficient mass-versus-mesh estimate. It gives no bound on the growth of occupation mass for arbitrary games. Paper calculation only.

An independent paper reviewer reconstructed the bound for the truncated timeout, the signed mismatch in the honest telescoping sum, and the root lift and target error. The check covered zero-honest-probability cells and clipping at the top of the price box. Also $L\ge1$ by the source identity, so the integer rounding in $T$ gives an $O(\sqrt{L\delta})$ extra charge along the stated limit.
