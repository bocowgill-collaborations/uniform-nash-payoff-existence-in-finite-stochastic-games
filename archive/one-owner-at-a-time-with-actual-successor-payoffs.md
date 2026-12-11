# A cycle with one exercising owner per phase and genuine continuation payoffs

One active owner who mixes between cash and wait produces a singular support-indifference Jacobian: its own probability cannot affect its own indifference. Here that singularity can be handled directly. The proof prices the **previous** owner's promised receipt using the current owner's exercise probability.

There are $n\ge3$ core owners in cyclic order and any finite number of other strategic players. At every public live state every owner simultaneously chooses wait or cash. If any owner cashes the game absorbs. Conditional on all core owners waiting, the additional players can control the public transition in any way. All live-stage rewards and all extra players' preferences are arbitrary and bounded.

Set $e=1/40$. At every site and every joint action of the extra players, suppose the expected permanent core receipts from solo owner $j$ differ coordinatewise by at most $e$ from the following values: zero to $j$, minus one to its predecessor $k=j-1$, two to its successor $l=j+1$, and one to every other owner. Require that any owner who joins the scheduled owner's exercise gets at most $-1+e$ from that two-owner exit. It suffices to bound the joiner's own reward for each such pair, at every extra action tuple. No event with three or more quitters is used even under a single deviation.

**Theorem.** Every such game has an exact terminal Nash profile with $O(1/N)$ payoff error and regret from every initial state. Each phase has only one mixing owner. The inherited payoff of its predecessor can be chosen anywhere in $[-e,e]$ at the root. The result allows perturbations of singleton prices by strategic participants, arbitrary safe transitions, and arbitrary state-dependent payoffs to the extra players. For comparison, the earlier [one-state cyclic sign conditions](cyclic-order-beneficiaries.md) do not need the present strict upper bound on pay from joining, and the [Markov quitting result](markov-quitting-sparse-transfer.md) uses exogenous safe transitions and personal best sites. Those proofs and this one apply under different hypotheses.

## Construction

At a node in phase $j$, only $j$ mixes. Given the current prescribed extra marginals, let $r_i$ be each owner's actual expected receipt from a solo cash by $j$. The active owner's current target is $r_j\in[-e,e]$. On every surviving public child, prescribe exactly $r_j$ as the payoff of $j$, now the preceding owner. This prices waiting and exercising identically for $j$.

At the current node let $z\in[-e,e]$ be the payoff promised to its preceding owner $k$. At the children the new active owner is $l$. Its payoff is its own actual solo cash receipt at that child, in $[-e,e]$. For all owners other than $j,l$, keep candidate child values in $[3/4,5/4]$. Denote the conditional child means by $W_i$, using the physical transition and the extra actions on unanimous waiting. In particular $W_k\in[3/4,5/4]$ since $n\ge3$. Set the current owner's cash probability to

$$
p=\frac{W_k-z}{W_k-r_k}.
$$

This makes the preceding owner's honest payoff exactly $z$. The denominator is at least $2-1/4-e$, and

$$
|2p-1|=\frac{|W_k+r_k-2z|}{W_k-r_k}
\le \frac{1/4+3e}{2-1/4-e}=\frac{13}{69}.
$$

Thus $p$ stays strictly between $2/5$ and $3/5$. The current payoff of $l$, equal to $p r_l+(1-p)W_l$, differs from one by at most $e+13/69<1/4$. A remaining owner outside $\{k,j,l\}$ receives a convex combination of two values already in $[3/4,5/4]$. These are the updates to the current free coordinates. Any waiting owner who instead cashes gets at most $(1-p)e+p(-1+e)=e-p<-e$, below every current prescribed value. All comparisons concern actual unilateral actions. The initial payoff $z$ may be prescribed separately at each observed starting state.

For completeness the child values can be chosen jointly with the extra players' strategies. On a finite physical forest of depth $H$, take as variables all free core payoffs in $[3/4,5/4]$ and all behavioral marginals of the extra players. At artificial leaves fix the free coordinates to one and the active coordinate to zero. Given the inputs, the active coordinate at any interior node is the actual solo self receipt calculated from the input extra marginals there. Starting with the chosen $z$ at each root, apply the displayed equations forward, passing the current $r_j$ as predecessor value at each live child. All outputs to the core variables are continuous and remain inside their box. For each extra player freeze the complete computed core plan and the other extra strategies; use zero as its terminal cutoff reward. Finite backward induction yields a product of convex mixed best-action sets, one at each history, with closed graph. Kakutani supplies a fixed point. The frozen-policy best replies concern every history, including those reached only after a deviation. The core equalities and inequalities hold at every node with the actual child labels.

Under every unilateral deviation a distinct owner exercises with probability at least $2/5$ on at least one date in each $n$-phase lap until absorption. Thus the chance of surviving $h$ complete laps is at most $(3/5)^h$. Conditional on any history the same argument applies. The bounded artificial terminal labels can be removed by finite-prefix compactness and this geometric bound, exactly as in [the finite-tree argument](hyperbolic-continuations-in-quitting-games.md#3-removing-the-cutoff-and-preserving-all-horizons). Expected physical duration is uniformly bounded under every unilateral deviation. This proves both FC inequalities for the resulting single profile. Endogenous state signals and all current actions are public; no extra device is used.

## Boundary

If the sign or gap between the previous owner's actual child mean $W_k$ and its solo receipt $r_k$ disappears, there may be no probability in $[0,1]$ implementing the inherited payoff. If joining pays well, a different owner may prefer to cash on the same date. Earlier [joint-exercise bounds](two-owners-must-sometimes-exercise-together.md) show that some games genuinely require that possibility. There is no general proof that a finite stochastic game admits either this order of volunteers or a compatible simultaneous-exercise continuation.
