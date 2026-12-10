# Pinned guardians facing one strategic player

Let $Q(s)$ be the cooperative limiting payoff polytope, $m(s)$ the vector of uniform upper minmaxs against independent opponents, and $K(s)=Q(s)\cap\{y\ge m(s)\}$. Suppose only the coordinate of player $p$ can vary in $K(s)$, and write $b_G(s)$ for its fixed vector of guardian coordinates. Fixing a policy of $p$ can yield a solved guardian game. Different policies may require incompatible guardian strategies, even with publicly observed actions, unrestricted punishments, and an exactly binding sum of guardian payoffs.

## A separate guardian equilibrium for each commitment

Suppose at every state the projection of $Q(s)$ onto the guardians' coordinates satisfies
$$
  \operatorname{proj}_G Q(s)\cap\{z:z_i\ge m_i(s)\text{ for all }i\in G\}
      =\{b_G(s)\}.
$$
This follows from the vertical-segment hypothesis at any state where some member of $K(s)$ has $p$-coordinate strictly above $m_p(s)$. Indeed take any feasible lift of a vector in the left-hand side. A sufficiently short segment from the strictly slack point toward the lift still respects every floor, so its guardian coordinates must be fixed. The projection property also holds at every fixed-payoff absorber. At a singleton with the free coordinate binding, the short-segment argument requires a separate check.

Fix any finite-memory physical policy of $p$ whose memory is a public update of observed actions and states. This policy can randomize freshly at the current move. It may change both the transitions and the guardians' rewards. The remaining game is finite after adjoining the memory and the observed action of $p$ to the state. Draw that action as an independent chance outcome conditional on the old public memory, and reveal it after the current guardian choices, as in the original game. Current rewards may be replaced by their conditional expectations when the reduced game uses deterministic stage rewards. The augmentation preserves all the public observations used by subsequent play.

From any augmented initial state with physical coordinate $s$, every guardian's reduced upper minmax weakly exceeds its original one. Fixing $p$'s policy restricts the opponents in the original upper-minmax problem. Every reduced cooperative payoff belongs to $\operatorname{proj}_G Q(s)$: the original joint controller can use the same finite memory and randomization, and the cooperative support bound applies to every finite horizon of that play. The reduced individually rational polytope is nonempty, since a cluster point of stationary discounted Nash payoffs is feasible and dominates the limiting reduced upper minmaxs. The projection property therefore makes this polytope the singleton $b_G(s)$ at every augmented state. The [singleton individually rational payoff theorem](singleton-ir-blocks.md) gives an ordinary uniform guardian equilibrium for the chosen policy.

This result permits a different guardian profile for each commitment. It leaves two requirements for a full equilibrium: the free player's honest averages must approach one target, and the free player must prefer compliance to deviating in the physical game.

## A commitment-independent guardian prescription can fail

Consider a signed recursive game with one simultaneous live move paying zero. Every joint action immediately leads to a fixed-payoff absorber, so from horizon $N$ the root average is $(N-1)/N$ times the expected terminal reward. The free player chooses a bit $z$. Guardian A chooses $U,D$, guardian B chooses $L,R$, and their terminal rewards are $M_z,-M_z$, where
$$
 M_0=\begin{pmatrix}1&-1\\-2&2\end{pmatrix},
 \qquad M_1=\begin{pmatrix}2&-2\\-1&1\end{pmatrix}.
$$
The free player earns one when bit one coincides with $U$ or bit zero coincides with $D$, and zero otherwise.

If $t=\Pr(z=1)$, the guardian zero-sum matrix is $(1-t)M_0+tM_1$. Its value is zero. B's unique optimal probability of $L$ is $1/2$, and A's unique optimal probability of $U$ is $(2-t)/3$. The guardian upper minmaxs are therefore zero. In detail, for either guardian and any fixed independent rivals, optimizing against the other guardian's fixed mixture yields at least the value of this matrix at the given $t$. The opponents can cap the guardian at zero by fixing any $t$ and the corresponding optimal opposing guardian strategy. The free player's upper minmax is $1/2$ by the matching payoff and a fair guardian A. The cooperative guardian sum is zero, and fair B allows any free payoff between zero and one by mixing matching and mismatching rows under joint control. Thus $K=\{(0,0,w):1/2\le w\le1\}$ at the root.

Fix any proposed guardian prescription and denote its root probabilities of $U,L$ by $r,s$. Write $(a_0,b_0)=(1,2)$, $(a_1,b_1)=(2,1)$. When the free player chooses pure $z$, the sum of the two guardians' terminal best-response gains equals
$$
    \max\{a_z(2s-1),-b_z(2s-1)\}+|3r-b_z|.
$$
Indeed the two honest rewards cancel, the maximum is A's best pure response against B, and the absolute value is B's best pure response against A. Either $|3r-1|$ or $|3r-2|$ is at least $1/2$. Hence some pure commitment gives some guardian a gain of at least $(N-1)/(4N)$ at every horizon $N$. Observation of the free player's action or the deviating guardian's action comes after the transition to a compulsory absorber. No continuation punishment alters this inequality. This rules out making a single guardian prescription a uniform equilibrium against *every* free-player policy. It does not put joint deviations into the definition of Nash equilibrium.

The original game has the unique uniform Nash payoff $(0,0,1/2)$, attained when all three players randomize fairly. Indeed any one-stage equilibrium requires $r=(2-t)/3$. At $t=0$ the free player strictly prefers bit one, and at $t=1$ it strictly prefers zero. An interior best reply requires $r=1/2$, giving $t=1/2$. Vanishing-regret one-stage profiles can cluster only at a one-stage equilibrium by compactness and continuity, so the uniform payoff is unique. Strategic compatibility of the free player's policy and the guardian responses remains necessary even where the guardians' aggregate security is tight at every outcome.
