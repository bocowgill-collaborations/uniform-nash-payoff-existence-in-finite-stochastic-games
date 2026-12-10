# Finite reachability cutoffs with one residual winner

At every live date a designated player $A$ receives the unit prize. Terminal states pay permanent unit prizes. For $j\ne A$ write $U_j^T$ for the probability of $j$ winning by date $T$. Set $U_A^T=1-\sum_{j\ne A}U_j^T$. Thus a still-live cutoff belongs to $A$. The functions $U_j^T$ increase to $U_j$ for $j\ne A$, and $U_A^T$ decreases to $U_A$. The stage average is $N^{-1}\sum_{T=1}^N U_i^T$ when the exit prize starts that date. A different bounded payment on the single transition makes an $O(1/N)$ difference. These arguments apply to finitely many live states with the same residual winner, independent behavioral strategies and public actions and states.

## Horizon transfer at a fixed profile

For a fixed profile of opponents write $b_i^T=\sup_{\tau_i}U_i^T(\tau_i,\sigma_{-i})$ and $b_i=\sup_{\tau_i}U_i(\tau_i,\sigma_{-i})$. Each $b_i^T$ depends continuously on the opponents because the finite game tree has finitely many deterministic replies. For a reach player, $b_j^T\uparrow b_j$ by interchanging two suprema. For the safety player $b_A^T\downarrow b_A$: the upper-level sets for the decreasing continuous functions on the compact behavioral reply space are nested compact sets. Every level strictly below $\inf_T b_A^T$ has nonempty intersection across all $T$, which proves the equality. The independent behavioral strategy space is the countable product of the finite-history action simplexes.

Consequently an approximate Nash profile for ultimate reachability and safety is a uniform approximate Nash profile up to an arbitrarily small additional tolerance. At horizon $N$, a reach deviation earns at most its own ultimate win probability. The safety player's deviating payoff is at most $N^{-1}\sum_{T=1}^N b_A^T\to b_A$, uniformly over all its deviations at that horizon. The honest payoffs converge coordinatewise. Conversely the FC inequalities for a fixed accuracy pass to ultimate-payoff inequalities by fixing each deviation and sending $N\to\infty$. Compactness along vanishing tolerances gives the FC payoff vector, and separate initial-state prescriptions can be conditioned on the public start.

## One cutoff condition for the entire equilibrium

Suppose $n_k\to\infty$ and behavioral profiles for the $n_k$-cutoff games have coordinatewise regrets at most $\eta$. Extend them arbitrarily beyond their cutoffs. Along a subsequence let the profiles converge coordinatewise to $\sigma$ and their honest cutoff payoff vectors to $w$. For each reach player $j$ and finite $H$, monotonicity gives $U_j^H(\sigma)\le w_j$. The same fixed-$H$ test after any deviation gives $b_j^H(\sigma_{-j})\le w_j+\eta$ by continuous dependence on finite opponent prefixes. Letting $H\to\infty$ yields $U_j(\sigma)\le w_j$ and $b_j(\sigma_{-j})\le w_j+\eta$.

Write $d_j=w_j-U_j(\sigma)\ge0$ for $j\ne A$. Constant sum implies $U_A(\sigma)=w_A+\sum_{j\ne A}d_j$. In the case of vanishing finite cutoff regret, the sum of the actual limit-profile regrets is exactly

$$
 b_A(\sigma_{-A})-w_A-
     \sum_{j\ne A}(w_j-b_j(\sigma_{-j})) .
$$

In particular it is at most the single defect $b_A(\sigma_{-A})-w_A$. With cutoff regret $\eta$, it suffices to have a fixed $H$ and, throughout the selected subsequence,

$$
 b_A^H(\sigma^{n_k}_{-A})\le U_A^{n_k}(\sigma^{n_k})+\eta .
$$

Indeed $b_A(\sigma_{-A})\le b_A^H(\sigma_{-A})\le w_A+\eta$, so $\sum d_j\le\eta$. Each reach regret is at most $d_j+\eta\le2\eta$ and the safety regret is at most $\eta$. This finite test involves the best safety reply through the early cutoff, including histories reached by its unilateral deviations.

Existence of such approximate cutoff profiles and a common early cutoff for arbitrarily small $\eta$ is equivalent to ultimate, hence uniform, approximate equilibrium existence. For necessity, fix an ultimate approximate equilibrium with tolerance much smaller than $\eta$. Choose $H$ with $b_A^H$ close to $b_A$. For this fixed profile all $b_i^n$ and $U_i^n$ converge to their ultimate counterparts, so its restrictions to all large $n$ give the required witnesses. Sufficiency was just proved. This equivalence does not supply the early-cutoff estimate.

## Every exact truncation can lose a full unit in the limit

Use the one-position, two-action Purgatory game $P(1,2)$. The reach player $R$ chooses Stop or Wait and $A$ chooses Hold or Challenge. Stop/Hold and Wait/Challenge give $e_R$. Stop/Challenge gives $e_A$. Wait/Hold returns live, paying $e_A$. In the original guessing formulation the labels are Stop=2, Wait=1, Hold=2, Challenge=1. [Hansen, Ibsen-Jensen and Miltersen, §1.1, arXiv:1007.1812v3](https://arxiv.org/pdf/1007.1812)

If $v_r$ is $R$'s value with $r$ dates remaining, then $v_0=0$ and its one-stage payoff matrix is

$$
 \begin{pmatrix} 1&0\\ v_{r-1}&1\end{pmatrix}.
$$

For $v_{r-1}<1$ both players have unique optimal mixed actions. Thus $v_r=1/(2-v_{r-1})=r/(r+1)$, the Stop rate is $1/(r+1)$, and the Hold rate is $r/(r+1)$. This also fixes the action laws for an arbitrary finite Nash profile at every reached live history. In a zero-sum game both Nash strategies are optimal from the root. Against any first-date own marginal, the opponent can play a minimizing action for the continuation-value matrix and enforce the remaining value if play survives. The resulting necessary conditions for optimality give the two unique marginals. Wait/Hold then has positive probability; conditioning on this branch preserves the equilibrium inequalities by splicing a profitable continuation deviation if one existed. There is only one live history of each length.

Every exact $n$-cutoff equilibrium consequently survives the first $k\le n$ dates with probability $((n-k+1)/(n+1))^2$. For every fixed $k$ this tends to one. The unique live-history limit waits and holds forever, while $R$'s immediate Stop wins one. The limiting cutoff vector gives $R$ one and $A$ zero. In the limit profile the scalar defect above is exactly one, realized entirely as reach-player regret. No selection of exact cutoff equilibria repairs this failure.

For comparison give $R$ a fixed Stop probability $p\in(0,1)$ at every live date and prescribe Hold to $A$. Under any safety-player deviation the date of absorption has mean at most $1/p$. Its sole winning outcome requires Stop at its first Challenge while still live, of probability at most $p$, by independence of that date's fresh Stop draw. Honest terminal play gives $R$ one. This one profile has arbitrarily small ultimate and uniform regret for sufficiently small fixed $p$. The related [signed cutoff example](two-player-horizon-gap.md) uses a different table and finite-average objective. The [planned-date payoff graph](quitting-payoff-graph.md) describes tail discontinuities more generally.

## Honest winners can arrive immediately while a punishment escapes

$R$ has Offer and Enforce, and $A$ has Accept and Block. Enforce always awards $e_R$ and Offer/Accept awards $e_R$. Offer/Block returns live with $e_A$. In the $n$-cutoff game prescribe Offer/Accept at every earlier date and Enforce/Accept on the last. At every live subgame $R$ obtains one and $A$ cannot prevent that outcome even by blocking all prior offers. These are exact subgame-perfect equilibria. Honest absorption takes place at date one at every cutoff. The pointwise limit offers and accepts at every finite history. Blocking forever now pays $A$ one. The entire scalar defect is safety-player regret with $d_R=0$. A separate selection enforcing immediately is an equilibrium at every horizon and in the ultimate game.

The one-safe-tuple examples above lie within the already established [categorical quitting subclass](single-prize-quitting.md). They distinguish failed limit arguments from existence for the physical games. The unsolved step is to choose approximate truncation equilibria whose safety best-response probabilities satisfy the common early-cutoff bound. No computation or Lean build was used.
