# True-floor trials with one player evaluated at a longer physical horizon

There is one live state. Actions and transitions are publicly observed, joint moves are simultaneous, and fresh player randomizations are independent. A pure joint move either returns to the live state or permanently awards a unit prize to one player. Every live date also pays one unit to one player. The physical upper minmax vector is $(m,0,\dots,0)$ with $m=m_A>0$. Use the permanent award on its exit date; another bounded exit-date convention costs at most $1/N$ in the $N$-stage average. All conclusions about finite floor-priced trials refer to their actual exit prize and the physical floor vector on live timeout.

## A covering inequality from the absence of a pure unit payoff

Suppose there is a pure tuple at which the live or absorbing winner is $A$, and no rival can change its own action alone to an immediate absorbing win for itself. Repeating the tuple when necessary implements $e_A$: $A$ already gets its maximum, and a rival who changes its action receives at most one transient unit on a nonabsorbing change, followed by its individual upper-minmax punishment from the surviving state. The uniform punishment and bounded prefix give uniform regret tending to zero. This also handles an initially absorbing tuple and a deviator whose change prevents that absorption.

Hence assume every $A$-winning tuple has a unilateral neighbor that immediately absorbs at that rival's own prize. Consider any $N$-date profile where every rival $j$ best responds for its probability $p_j$ of winning a terminal unit by date $N$. Write $p_i$ for honest terminal win probabilities, $p=\sum_i p_i$, $d_j$ for $j$'s action count, and $D=\max(1,\max_{j\ne A}d_j)$. Then $A$'s honest expected physical $N$-date average satisfies

$$
\gamma_h\le p_A+\sum_{j\ne A} d_j p_j\le D p.
$$

Indeed the contribution of all dates at or after an $A$-winning absorption is at most $p_A$. Take a uniform analysis date among the first $N$, independently of play. At every truly live pure tuple paying $A$ and remaining live, some witness $(j,b)$ is a unilateral immediate win. Sum the indicators that replacing $j$'s current action by $b$ wins, over all such pairs, at the honest live history and joint draw on the analysis date. Their sum covers this live contribution. For each pair its expectation is at most $p_j$: player $j$ could choose a uniform private date, mimic its prescription earlier, then use $b$ if still live. Equivalently average the finitely many admissible date-specific deviations. The success test uses only the other players' current actions, whose law is unchanged by this override. The argument also works if some of the profiles on the live tree are reached by unilateral deviations alone. A transition-date convention assigning an independent bounded live reward there adds at most $1/N$.

## Interpolating the physical and floor evaluations

For integers $N,K>0$ write $\lambda=N/(N+K)$. On the true $N$-date tree, give $A$ the expected utility

$$
(1-\lambda)T_A+\lambda\gamma_A^N,\qquad
T_A=p_A+(1-p)m,
$$

and give every rival its probability $p_j$ of an actual terminal unit. There is a Nash equilibrium in this finite public game, with independent behavioral implementation and comparison against every unilateral strategy by finite perfect recall.

For any fixed rival profile in the tree, extend their play after a live timeout by a $K$-stage upper-minmax cap at $m+\eta_K$, with $\eta_K\to0$. The best response to the extended profile at the physical horizon $N+K$ earns at least $m-\eta_{N+K}$, by convergence of the physical finite-horizon upper minmax. On any possible surviving history the last $K$ dates earn $A$ at most $m+\eta_K$ in expectation against these rivals; when absorption occurred earlier they pay the same unit winner throughout. Thus a best response for the hybrid payoff earns at least $m-\epsilon$, with $\epsilon=\eta_{N+K}+(1-\lambda)\eta_K$. No single physical security strategy is required to optimize two separate evaluations. Keep $\lambda$ fixed and rational while choosing $N,K$ large in that ratio. Along $\lambda\downarrow0$ choose them large enough for $\epsilon=o(\lambda)$ and $1/N=o(\lambda)$.

For the hybrid Nash profile the covering bound implies

$$
m-\epsilon\le(1-\lambda)[m+(1-m)p]+\lambda Dp .
$$

In particular $p$ is at least $(\lambda m-\epsilon)/[(1-\lambda)(1-m)+\lambda D]$, and hence at least a positive game-dependent multiple of $\lambda$ eventually. True floor regret for all rivals is zero. For every behavioral deviation $b$ by $A$, hybrid optimality and nonnegative **physical** payoffs give

$$
T_A(b)-T_A(h)
\le\frac{\lambda}{1-\lambda}\big(\gamma_h-\gamma_b\big)
\le\frac{\lambda D}{1-\lambda}\,p.
$$

The true floor regret is therefore $o(p)$ as $\lambda\downarrow0$. Moreover

$$
\frac{p_A}{p}-m=\frac{T_A(h)-m}{p}
\ge \frac{\lambda(m-Dp)-\epsilon}{(1-\lambda)p}.
$$

Thus the honest conditional terminal share of $A$ is at least $m-o(1)$. When $p=O(\lambda)$ this last estimate yields a strictly positive surplus above $m$ along the sequence, since $m>0$. When a subsequence has $p$ bounded away from zero, it already gives genuine floor-priced finite trials with fixed positive progress and vanishing regret. All quantities within a trial are evaluated at one deterministic cutoff $N$.

## When the conditional prize concentrates on A

If $p_A/p\to1$, these trials give the physical uniform payoff $e_A$, even if $p\to0$. Put $b=\max_{j\ne A}p_j/p\to0$. Choose $L\to\infty$ with $Lb\to0$. At each live timeout restart with the same trial and fresh independent strategies. Stop on genuine absorption or after $H=\lceil L/p\rceil$ trials. The resulting prefix is finite. Honest survival is $(1-p)^H\le e^{-L}$; the honest winner on absorption has law $(p_i/p)_i$. The honest floor-paid payoff at the new timeout tends to $e_A$.

A's largest possible terminal or floor payoff is one. For a rival $j$, conditional on every still-live restart reached under an arbitrary deviation, the chosen within-trial behavior against the prescribed rivals wins the rival's unit with probability at most $p_j$, by the original trial's exact terminal Nash comparison. A union bound gives $H p_j\le(L+p)b=o(1)$ for its whole prefix. Its final floor is zero. This handles deviations that deliberately keep the trials live. Thus floor-priced regret tends to zero with honest timeout probability tending to zero. The [finite public timeout implementation](minmax-timeout.md) now supplies a physical profile: its blame rule identifies the deviator on a live timeout up to a vanishing unconditional error and applies its physical upper-minmax punishment. The finite prefix and the terminal and punishment continuations then use one profile and all sufficiently large horizons for every prescribed accuracy. Absorbing initial states have their fixed unit payoffs.

## What the estimates leave open

When $0<m<1$, the proved inequalities allow $p$ of order $\lambda$ and two or more positive conditional win shares. Repetition then changes incentives. With $u_i=p_i/p$ and floor $m_i$, paying $u_i$ at a miss rather than $m_i$ changes a deviator's gain by $(p-p_b)(u_i-m_i)$, where $p_b$ is the deviation's probability of any genuine absorption. The true one-trial regret controls only the first term $T_i(b)-T_i(h)$. A rival may suppress wins of other players and keep its own one-trial probability unchanged. Its revised gain can be of order $p$; the finite comparisons proved here do not bound it by $o(p)$. As an illustration of what those inequalities permit, a rival with conditional share $1/3$ that can retain its win probability $p/3$ while suppressing all other wins is indifferent in the floor-paid trial but would win surely under unlimited repetition. This is an algebraic failure of the deduction, not a counterexample game.

If high strategic variance prevents the [public score monitor](monitored-relative-exit-trials.md) from amplifying these actual trials, the [supported payoff-preserving decision theorem](calibrated-trial-influence.md) selects two physical continuations at a reached history with separated exit probabilities. Their own incentive is controlled; rivals' responses to switching between them still require a comparison. Thus neither unrestricted fixed positive progress nor the full conjecture follows from this finite selection.

An independent paper check reconstructed the finite inequalities and the concentration case. No numerical search or Lean process was run.
