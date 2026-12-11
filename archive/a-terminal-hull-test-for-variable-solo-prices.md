# A terminal-hull test for quitting games with variable solo prices

There is one live state, public actions, and finitely many players. Each player can quit for sure or select a safe label from its finite nonempty menu. Any quit causes permanent absorption. The vector of conditional mean permanent receipts $r(a)$ may depend on everyone's action, including every safe label. Live rewards are arbitrary and bounded. For a safe independent product $u$, write $s_i(u_{-i})$ for the receipt to player $i$ when it quits alone against the others' safe marginals. Let $s(u)$ be the resulting vector and let $K$ be the convex hull of the receipt vectors $r(a)$ for all pure tuples containing at least one quit.

**Theorem.** Suppose for every safe product $u$ there is no $w\in K$ such that $w_i>s_i(u_{-i})$ for every player $i$. Then there is a uniform Nash payoff. Every tolerance admits one profile and one threshold that work against all unilateral behavioral deviations at all larger horizons and from every starting state. Randomizations are independent conditional on public history.

The hypothesis equivalently states that for each $u$ some nonnegative weights $\alpha_i(u)$, summing to one, satisfy
$$
 \sum_i\alpha_i(u)r_i(a)\le\sum_i\alpha_i(u)s_i(u_{-i})
 \quad\text{for every pure absorbing tuple }a .
$$
Indeed this separates $K$ from the disjoint open set $s(u)+\mathbb R_{++}^n$. The separating normal is nonnegative and the infimum of its functional on the open set is its value at $s(u)$. This condition permits the weights to differ across safe products and the own solo receipts to vary with the other players' actions. The physical minmax vector need not belong to the tested hull.

## Making a finite collection of dated incentives

It suffices to consider $n\ge2$. Bound all rewards by $C$. For $w\in K$ and $\delta>0$, consider the finite one-stage game in which the all-safe event pays $w$, every absorbing event pays its real receipt, and a player who chooses quit gets an additional $\delta$. Every Nash product in this game has positive hazard: at an all-safe product the hypothesis gives an $i$ with $w_i\le s_i(u_{-i})$, so quitting would strictly improve its payoff. There is a single positive lower bound $\eta(\delta)$ for the hazard of any Nash product over all $w\in K$, by compactness of the mixed product domain and $K$ and closedness of the finite-game Nash inequalities.

Fix $L>1$ and choose an integer $T>(L+3)/\eta(\delta)$. For a proposed product sequence $x_1,\ldots,x_T$ and seed $z\in K$, compute $w_{T+1}=z$ and recursively
$$
 w_t=(1-h_t)w_{t+1}+B_t,\qquad t=T,\ldots,1 ,
$$
where $h_t$ is the actual hazard and $B_t$ the unconditional expected terminal receipt on that date under $x_t$. These vectors are continuous and belong to $K$. They omit the quit subsidies. Let $p_{i,t}$ be the proposed quit probability and let $f$ be one on $[0,L]$, linear down to zero on $[L,L+1]$, and zero above. Put
$$
 f_t=f\!\left(\sum_{d>t} h_d\right),\qquad
 b_i=\exp\!\left(-\sum_t f_t\sum_{j\ne i}p_{j,t}\right).
$$
In a finite product of mixed simplexes and $K$, update each dated player's action by a best reply in the subsidized stage game at $w_{t+1}$ against its dated rivals. Update the seed by maximizing $\sum_i b_i z_i'$ over $z'\in K$, with $b$ held fixed. Each update is nonempty convex compact and has closed graph. Kakutani yields a fixed point. The seed is used only to construct the deterministic finite calendar.

At the fixed point every $h_t\ge\eta(\delta)$. Implement only the contiguous suffix of dates with $f_t>0$, starting at date $\ell$. Its total hazard lies in $[L,L+2]$: all late dates up to and including the first backward crossing of $L$ have weight one, and each date adds at most one. In particular $\sum_t f_t\sum_j p_{j,t}\ge L$ because $h_t\le\sum_j p_{j,t}$. Under honest play the timeout probability is at most $e^{-L}$. If only $i$ deviates, its rivals' entire dated plan ignores safe history and uses fresh independent draws. Its timeout probability is therefore at most
$$
 \prod_{t\ge\ell}\prod_{j\ne i}(1-p_{j,t})\le b_i .
$$
For any distinct $i,j$, the exponents of $b_i$ and $b_j$ together count every actor's quit probability at least once, so $b_i b_j\le e^{-L}$.

## Why a seed from the terminal hull suffices

First price timeout at $z$. In the physical unbonused one-stage problem with continuation $w_{t+1}$, any unilateral current action distribution of $i$ yields at most $w_{t,i}+\delta p_{i,t}$. Indeed the honest subsidized payoff is $w_{t,i}+\delta p_{i,t}$, and the deviation's own subsidy is nonnegative. Apply this inequality conditionally on every reached history and telescope through the finite prefix. The total possible regret is at most
$$
  \delta\sum_{t\ge\ell} p_{i,t}\le\delta(L+2),
$$
including for an actor who repeatedly refuses to quit and changes its safe label with the observed history. Honest provisional payoffs equal $w_\ell$.

Choose an actor $i_0$ maximizing $b_i$ and, if timeout actually occurs, have its rivals use a physical uniform upper-minmax punishment against it. Such punishments with arbitrary positive tolerance exist under public monitoring and independent behavioral actions in finite games. [Neyman, Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

If $b_{i_0}\le e^{-L/4}$, replacing the seed can change the payoff of any deviator by at most $2Ce^{-L/4}$, apart from the bounded finite prefix cost. Otherwise every $j\ne i_0$ has $b_j\le e^{-3L/4}$ and $b_j/b_{i_0}\le e^{-L/2}$. Take a point in $K$ maximizing coordinate $i_0$ and use optimality of $z$ for the $b$-weighted sum. It follows that
$$
 z_{i_0}\ge\max_{y\in K}y_{i_0}-2C(n-1)e^{-L/2}.
$$
The physical minmax $m_{i_0}$ is at most this maximum because some rival can quit immediately for sure and every possible permanent receipt in response is bounded above by it. Thus on timeout the deviator $i_0$ can gain at most the punishment tolerance plus $2C(n-1)e^{-L/2}$ compared with its seed coordinate. All other deviators reach timeout with probability at most $e^{-3L/4}$. Honest payoffs change by at most $2Ce^{-L}$. The scheduled prefix contributes an additional $O(CT/N)$ to average payoffs. For each fixed finite calendar take $N$ sufficiently large that its entire remaining horizon meets the physical punishment threshold and that this last error is as small as required. The same profile works for all larger $N$.

Let $L\to\infty$, then choose $\delta$ with $\delta(L+2)\to0$, punishment tolerances tending to zero, and a sufficiently large common horizon threshold for each calendar. Extract a convergent subsequence of the bounded honest provisional payoff vectors. Its limit gives a single payoff at every accuracy. At an initially absorbing state the prescribed permanent payoff suffices. With one player, the larger of its solo prize and its largest own live-stage reward is attained in the limit by immediate quitting or repeating that safe action.

## A distinction from bounds on the quitters' own premiums

Take four controllers with two safe labels 0 and 1. A solo pays its owner the indicator that its cyclic successor used label 1, charges that successor the same amount, and pays the others zero. If exactly players 1 and 2 quit, both get 2 and the two nonquitters each get $-2$. All remaining multiple quits pay zero throughout. Live payoffs are arbitrary. Every terminal vector sums to zero and each solo price is nonnegative, so fixed equal weights verify the theorem for every safe product. On the coalition $\{1,2\}$ both quitters get more than their largest solo price; no system of strictly positive weights on these quitters can offset those gains. This example distinguishes the sufficient conditions, without asserting novelty of equilibrium existence for that particular game.

The construction proves a sufficient condition. If some terminal lottery strictly exceeds every component of $s(u)$ at some safe product, an all-safe subsidized Nash product can persist at this continuation and the uniform lower bound on hazard can fail. The test then gives no verdict on existence. The seed optimality and horizon-uniform deviation argument were independently reconstructed on paper. No Lean replay is claimed.

## General absorbing games and affordable timeout seeds

The same argument provides a sufficient test without sure quitting. Let one public live state have an arbitrary finite hazard table $h(a)$. For each positive-hazard tuple use its true conditional absorbing mean $R(a)$ and let $K$ be their nonempty convex hull. For a product $x$, let $B_i(a_i,x_{-i})$ be the unconditioned absorbing contribution and $H_i^-(x)=\min_{a_i}h(a_i,x_{-i})$. A subset $J$ of players is *fundable* if some $z\in K$ gives $z_i\ge m_i$ for every $i\in J$. Assume both of the following.

1. For every safe product $x$ and every $w\in K$, some player $i$ has a probe $a_i$ with $h(a_i,x_{-i})>0$ and $B_i(a_i,x_{-i})/h(a_i,x_{-i})\ge w_i$.
2. For every subset $J$ that is not fundable, there is a $c_J>0$ such that $\sum_{i\in J}H_i^-(x)\ge c_Jh(x)$ at every product $x$.

Then a uniform Nash payoff exists. For the subsidized static game give every player an extra $\delta$ on absorption. A truthful stationary product that never absorbs cannot be Nash by condition 1. Compactness gives the same uniform dated hazard lower bound, and the unsubsidized one-step regret bound is now $\delta h_t$ because every deviating action's absorption subsidy is nonnegative. Repeat the dated fixed point above, changing only the seed's objective and weights. Put
$$
 b_i=\exp(-\sum_t f_t H_i^-(x_t)),\qquad
 z\in\arg\min_{y\in K}\sum_i b_i(m_i-y_i)^+.
$$
Continuity and convexity again give Kakutani. No unilateral adaptive deviation can have timeout probability larger than $b_i$: its conditional absorption probability before the deadline is at least $H_i^-(x_t)$ at each still-live date. If every subset is fundable the minimum is zero. Otherwise take the least $c_J$ over nonfundable subsets, denoted $c>0$. For such a $J$, $\prod_{i\in J} b_i\le e^{-cL}$. The subset of players with $b_i>e^{-cL/(2n)}$ must therefore be fundable. Substituting a witness for that subset in the objective bounds its minimum by $2Cn e^{-cL/(2n)}$. In particular $b_i(m_i-z_i)^+$ is that small for every player, including several players who can separately prolong survival substantially.

The honest timeout probability is at most $q=e^{-L}$. Use the finite public identification theorem to assign a single culprit on timeout: for every unilateral deviator the probability of timeout and a wrong assignment together is $O(\sqrt{nq})$. Observed physical chance transitions may be encoded by a separate chance coordinate. After timeout punish the assigned actor using its true uniform upper minmax. For a deviator $i$, the correctly assigned timeout contributes at most $b_i(m_i-z_i)^+$ plus punishment tolerance above what its provisional analysis permits. A wrong assignment contributes at most a bounded reward range times $O(\sqrt{nq})$. The rest follows the same finite prefix, regret and common horizon estimates. [Alon, Gunby, He, Shmaya and Solan, identification theorem](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf) · [Finite public timeout transfer](minmax-timeout.md#extension-of-the-sufficient-direction-to-several-live-states)

If $K$ has one vector above all physical minmaxs, condition 2 is vacuous. To check other cases, a player with an action forcing a uniformly positive hazard regardless of opponents can furnish a single seed covering every *other* player's physical minmax. Fix its forcing action. The remaining actors have a stationary Nash product for their terminal ratio objectives $B_i/h$ by Kakutani (positive affine denominators and affine numerators in each response). Its expected terminal vector is in $K$. Each remaining actor can do no better by an arbitrary behavioral strategy against that stationary rival profile: the pure ratio bound telescopes to absorption and the hazard is uniformly bounded below even under deviation. The corresponding limiting finite-horizon best payoff must be at least its physical minmax. This verifies fundability for that whole subset.

This more general sufficient test does not infer that every game satisfies either numbered condition. In particular, several players can each veto the same intended rare exit, in which case the sum in condition 2 can vanish. There are no computational or Lean claims in this extension.
