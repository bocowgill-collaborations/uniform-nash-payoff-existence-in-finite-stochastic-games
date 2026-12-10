# Amplifying trials by monitoring unilateral exit probabilities

Fix a finite set of live restart states $C$ and the true physical upper minmax $m$. A trial from $s\in C$ is a finite public strategy tree. Its leaves are genuine terminal outcomes with their actual payoff $r$, or live failures in $C$ paying $m(s')$. All unilateral actions have specified branches. The length of a trial may grow with its index. On repetitions the players start its prescriptions anew from the observed restart state, using independent behavioral draws.

For a unilateral trial strategy $b$ of player $i$, denote by $p_b$ its probability of genuine exit. At every nonterminal history $h$, after player $i$'s action $a_i$, let $\ell_i(h,a_i)$ be the probability of an immediate successful leaf given that action, the prescribed independent rival actions, and the transition. Allow nature nodes by taking a singleton action. On the realized trial record put

$$
 A_i=\sum_{h\ {\rm visited}}\ell_i(h,a_i).
$$

This is public at the end of the trial, nonnegative, and $\mathbb E_b A_i=p_b$ under every unilateral behavioral strategy by the tower property, including at off-path histories. Rewards from genuine exits are counted once, as terminal receipts. Write $p_s>0$ for the honest exit probability and $G_{s,i}(b)$ for the expected trial payoff including true floors on failures, less $m_i(s)$.

## Monitored repetition theorem

Suppose there are indexed families of trials on $C$ and bounded common surplus vectors $z\ge0$, possibly changing with the index. Assume uniformly over $s,i$ that $\max_s p_s\to0$ and

$$
 G_{s,i}(\sigma)=p_s z_i+o(p_s),\qquad
 \sup_b G_{s,i}(b)\le p_s z_i+o(p_s),\qquad
 z_i^2\operatorname{Var}_{\sigma,s}(A_i)=o(p_s).
$$

Then finite trees with true floor on every remaining timeout have honest genuine exit probability tending to one and regret tending to zero from every state of $C$. The original floors can vary across $C$. The homogeneous quantity is the surplus per unit exit probability. In the one-restart-state case it is the honest conditional mean exit reward less the floor. A negative component tending to zero can be replaced by zero at an $o(p_s)$ cost.

**Proof.** Put $W_i(s)=m_i(s)+z_i$. Paying $W$ on failure would change the expected trial payoff under $b$, relative to its starting benchmark $W_i(s)$, by $G_{s,i}(b)-p_bz_i$. This is at most
$$
 \rho p_s+\mathbb E_b[z_i(p_s-A_i)],
$$
where $\rho\to0$ bounds both payoff error ratios and the variance ratios in the assumptions. On honest trials the benchmark drift is bounded in absolute value by $\rho p_s$. The statistic can be calculated even when $i$ suppresses all genuine progress.

Choose $L\to\infty$ so slowly that $(L+1)\rho\to0$. Run trials until genuine exit, until the sum of the scheduled $p_s$ reaches $L$, or until some player's cumulative signed score $\sum z_i(p_s-A_i)$ first exceeds $h>0$, checking both thresholds after each trial. Pay the true floor at a live stop. Choose $h\to0$ with $(L+1)\rho/h^2\to0$. The tree is finite since $C$ is finite and each $p_s>0$ at each index. The total prescribed risk spent is at most $L+\max_s p_s$ on every path.

The honest scores are stopped martingales. For each player the sum of their expected conditional variances is at most $(L+1)\rho$. The $L^2$ maximal bound and finiteness of the player set imply vanishing honest probability of any score alarm. In the process without alarms, sample the path of successive states and records conditional on failure at each trial until the risk budget is reached. Its unconditional survival likelihood is the product of the corresponding $1-p_s$, at most $e^{-L}$ at that stopping point. Thus the honest probability of a live cutoff tends to zero. Summing the honest benchmark drifts, and bounding the surplus lost on a cutoff by $\|z\|_\infty$ times its probability, gives honest payoff $W_i(s)+o(1)$.

For a unilateral deviation condition at every reached restart. The conditional comparison displayed above applies to its full adaptive within-trial strategy. On every path its actual stopped signed score is at most $h+\|z\|_\infty\max_s p_s$, including at the terminal success, since $A_i\ge0$ and the previous score has not crossed the threshold. Its expected sum of conditional score increments equals the expected stopped score. At a live stop the actual floor is at most the benchmark. Telescoping bounds the deviator's payoff by $W_i(s)+(L+1)\rho+h+\|z\|_\infty\max_s p_s$. This proves vanishing regret. No external randomness or identification of a deviator is used by the finite tree. When exits are genuinely absorbing or have already been implemented, the finite-prefix implementation gives a physical uniform equilibrium payoff after taking a convergent subsequence of the bounded targets. [Physical implementation](minmax-timeout.md)

A sufficient observable condition for the variance hypothesis is $z_i=0$, or $A_i=o(1)$ uniformly over honest trial records while $\|z\|_\infty$ stays bounded. Indeed $\mathbb E_\sigma A_i=p_s$. Different players can have different conditional hazards.

The argument permits any public scalar $Y_i$ whose expectation equals $p_b$ under every $i$-deviation. The variance hypothesis applies to $Y_i$, and the pathwise overshoot bound needs $\sup z_i(-Y_i)_+=o(1)$. For a fixed finite tree the minimum honest variance among nonnegative such statistics is a finite convex quadratic program, with one linear expectation equality per pure unilateral plan.

There is also an exact lower bound on that program. Let $V(h)$ be the prescribed probability of final success from $h$ (including off-path histories), and set $V=1$ or $0$ at terminal leaves. For each visited simultaneous move define
$$
 D_i(h,a_i)=\mathbb E_{a_i,\sigma_{-i}}[V(h')\mid h]-V(h).
$$
For an unrestricted signed statistic the least possible honest variance is $\sum_h \Pr_\sigma(h)\mathbb E_\sigma[D_i(h,a_i)^2\mid h]$, attained by $Y_i^*=p_s+\sum D_i(h,a_i)$. Indeed, under any response the expected sum telescopes to $p_b-p_s$. On honest paths the centered increments are orthogonal across dates. For any other unbiased $Y_i$, change only the player's move at an honest history to any supported action and then resume the prescription. Comparing this law with honesty shows that $Y_i-{\bf1}_{\rm success}$ has the same conditional mean at each supported own action as before that action. Hence the covariance of $Y_i$ with each reached increment is its squared norm. Subtracting the sum of the orthogonal increments gives the variance lower bound. In a one-move trial $Y_i^*=\ell_i(h,a_i)\ge0$, so the original conditional-hazard statistic already attains the minimum. In a longer trial a signed optimizer requires the separate overshoot check.

In particular, suppose one-move trial products converge to a product $x^0$, and no player with a positive limiting surplus can cause immediate success unilaterally against $x^0_{-i}$. For such a player, finiteness and continuity imply $\max_{a_i}\ell_i(h,a_i)\to0$, so the variance condition holds. If $z_i\to0$, it holds because $\operatorname{Var}(\ell_i)\le p_s$. Thus rare successes requiring simultaneous moves by multiple players at the limiting prescription admit the amplification as soon as the floor-default regrets are $o(p_s)$ and the common-surplus hypothesis holds.

## A game where monitoring changes the conclusion

Three players simultaneously signal or wait. At least two signals absorb. At exactly two signals the nonsignaller earns one and the signallers earn zero. Three signals pay zero. Otherwise the game returns to the same state, with all actions publicly observed. Live flow and true floors are zero, since rivals who always wait preclude absorption.

In one trial each player signals with probability $t$. Then $p=3t^2-2t^3$ and the honest individual payoff is $(1-t)t^2$. Waiting surely earns $t^2$, so the exact one-trial regret is $t^3=o(p)$. Each player's own conditional hazards after Signal and Wait are respectively $2t-t^2$ and $t^2$. The honest variance of $A_i$ is $4t^3(1-t)^3=o(p)$. All three conditional surplus coordinates tend to $1/3$. The theorem therefore gives monitored finite trees with vanishing regret and almost certain genuine progress. In contrast, repeating blindly for $K\sim c/t^2$ trials, $c>0$, gives a player who always waits an asymptotic gain
$$
 1-e^{-c}-(1-e^{-3c})/3>0 .
$$
Writing $x=e^{-c}$, three times this difference equals $(1-x)^2(x+2)$. The failed single signals are observed before resumption, providing information about all three players' exposure to exit risk. [Earlier phase-count monitoring for guarded departures](statewise-guarded-departures.md)

## Failure when a sole signal absorbs

Two players quit or wait. A sole quitter earns zero and the other earns one. Both quitting pays zero. Live flow and true floors are zero. A symmetric trial with individual quit probability $t$ has $p=2t-t^2$ and exact regret $t^2=o(p)$. Now a surviving public trial always records two Waits.

Allow arbitrary calendars of symmetric hazards and arbitrary public survival-based stopping or private dummy cutoffs that pay the floor. Conditional on the random schedule generated along all Waits, write $X$ for the product of the per-player waiting probabilities through its cutoff. The schedule is generated independently of the players' fresh physical draws. Honest genuine success is $P=1-\mathbb E X^2$, and each honest player's payoff is at most $P/2$ by symmetry. Waiting forever instead earns $1-\mathbb E X$. Thus regret at any retained success probability $P$ is at least
$$
 1-\sqrt{1-P}-P/2=(1-\sqrt{1-P})^2/2\ge P^2/8 .
$$
Taking $X$ for an infinite schedule uses its decreasing product limit. The inequality covers adaptive hazard or stopping dates on this unique surviving public history. Assigning asymmetric roles changes the problem: the physical game has a pure designated-quitter equilibrium with complete absorption. [Earlier two-block obstruction](prefix-obstruction.md)

The unresolved selection problem is whether, at a genuine positive minimum in a reduced game, actual trials can furnish a common surplus and sufficiently small unilateral exposure variances, or whether different roles or continuations can replace that condition. This is a paper proof. No computation or Lean build was used.
