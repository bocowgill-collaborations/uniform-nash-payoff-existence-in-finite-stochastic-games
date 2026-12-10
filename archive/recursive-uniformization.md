# From terminal Nash payoffs to uniform Cesàro payoffs in finite recursive games

## Statement

In a finite recursive stochastic game all live-stage rewards are zero. Upon absorption the players receive a fixed, bounded vector forever. Write $F_i$ for the absorbing reward, with $F_i=0$ on perpetual nonabsorption. Either convention for paying the reward already on the transition stage gives the same conclusion. There may be many live states and action profiles, and absorbing coordinates may have either sign. States and actions are public, and strategies use independent behavioral randomization.

**Theorem.** The set of limits of terminal Nash equilibrium payoffs as the allowed regret tends to zero is equal to the set of uniform Cesàro Nash payoff vectors in FC #7957. The terminal comparison tests all unilateral behavioral deviations for expected $F_i$. In particular, existence for either evaluation is equivalent to existence for the other in each finite recursive game. The replacement profile may differ from the original profile.

The theorem does not give existence of the terminal equilibria. This remains an open step even in the subclass of ordinary quitting games. For a single nonabsorbing action profile there is already a transfer using the original profile. Fixed-profile equality of the limiting evaluations is a different, easier assertion. [Solan, Theorems 11.5 and 11.8](https://www.math.tau.ac.il/~eilons/book.pdf) · [Ashkenazi-Golan, Krasikov, Rainer and Solan](https://doi.org/10.1007/s00182-026-00982-6)

## Dependencies

Solan and Vieille's Remark 2.9 establishes the positive absorbing case by monotonicity. The signed example below explains why that particular argument does not extend. The literature audit located no general signed payoff-set statement with multiple live states, and does not establish priority. The extension of deterministic identification to public stochastic transitions also appears in Theorem 6 of Flesch and Solan. [Solan and Vieille, Remark 2.9](https://arxiv.org/html/2512.04306v1#S2) · [Flesch and Solan](https://arxiv.org/abs/2208.12096)

1. In each finite stochastic game player $i$'s upper minmax $m_i(s)$ is uniform against independently randomizing opponents. For any $\rho>0$, the opponents have a profile that caps the deviator's expected average by $m_i(s)+\rho$ at every horizon at least $H_\rho$. Against any fixed opponent profile the deviator can also attain expected pathwise liminf average at least $m_i(s)-\rho$. The thresholds can be chosen uniformly over the finitely many states and players. [Neyman, definition (1)–(4) and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)
2. For a public strategy profile with a closed target of honest probability greater than $1-\delta$, there is a deterministic rule on exit prefixes such that under any unilateral deviation the probability of exit *and incorrect identification* is at most $2\sqrt{(k-1)\delta}$, where $k$ counts participants. Include chance as one extra participant: a public half-stage after the strategic joint move draws precisely the successor under the original kernel, and everyone else has a dummy action then. This is an encoding for the proof of the identification bound. Actual play uses its original transitions. Reassign any chance label to a fixed real player. [Alon, Gunby, He, Shmaya and Solan, Theorem 2.6 and §4](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

## Proof

Fix an initial state and a profile $\sigma$ of terminal regret at most $a$; let $|g_i|,|F_i|\le M$. At each feasible pre-action public history $h$, start the continuation problem with the opponents' prescribed subtrees. Define
$$
 b_i(h)=\mathbb E_{h,\sigma} F_i,\qquad
 D_i(h)=\sup_{\tau_i}\mathbb E_{h,\tau_i,\sigma_{-i}}F_i .
$$
These are defined by continuation laws also at histories of zero prescribed probability. The absorbing payoff or zero is unaffected by deleting a finite prefix. At the initial history $h_1$ we have $b_i(h_1)\le D_i(h_1)\le b_i(h_1)+a$. Everywhere $D_i(h)\ge b_i(h)$ and $D_i(h)\ge m_i(s(h))$: apply the lower minmax bound to the actual opponent subtrees and use the pathwise equality between $F_i$ and the limiting average.

As long as the opponents continue with $\sigma_{-i}$, the process $D_i(h_t)$ is a bounded supermartingale against every unilateral deviation. For any current own action, one can play it and paste a response within $\xi$ of $D_i$ separately at each possible next public history. There are finitely many immediate successors. The supremum defining the current $D_i$ bounds that expected next value minus $\xi$; let $\xi\downarrow0$ and average over the deviator's current mixed action.

On honest play $b_i(h_t)=\mathbb E[F_i\mid h_t]\to F_i$ almost surely, since the increasing public history determines $F_i$. Also the stage rewards eventually equal $F_i$, or stay zero forever. Consequently
$$
       \limsup_{t\to\infty}t^{-1}\sum_{l=1}^t
            (g_i(s_l,a_l)-D_i(h_l))\le0
       \quad\text{almost surely}.
$$
Fix $e,\delta>0$. The supremum over $t$ of the sum on the left before division by $t$, minus $et$, is almost surely finite. Choose $C\ge0$ so that the probability that *any* player's sum ever exceeds $C+et$ is strictly less than $\delta$. This test uses the finite observed history; its no-alarm event is closed in the infinite public path space. At the first crossing, after the current stage is paid and its successor observed, assign blame using dependency 2 and switch to a $\rho$-minmax punishment from the state actually reached. If the identification rule supplies a label already at a shorter minimal incompatible prefix, the players retain it until the crossing. Off the path define all choices by the original profile or the designated punishment. The resulting profile is behavioral and uses no shared random draw.

Fix a deviator, its arbitrary adaptive strategy, and a horizon $N$. Before and through the first crossing stage keep the account $D_i(h_t)$. Freeze it at $D_i(h_{k+1})$ from the next stage onward if stage $k$ triggers. The expected account at each deterministic date is at most $D_i(h_1)$, by the preceding one-step supermartingale inequality. This convergence-free bound remains valid under all deviations, including those that bring about an alarm with high probability.

At horizon $N$ the cumulative reward in excess of the account up to and including any crossing is at most $C+eN+2M$ pathwise. The extra $2M$ allows the last unchecked increment. On a correctly identified exit the remaining $L=N-k$ stages have conditional expected reward at most $L(D_i(h_{k+1})+\rho)+2M H_\rho$, including $L<H_\rho$. If the assigned player differs from the deviator the additional loss of the upper bound is at most $2MN$. The probability of this latter event is at most $\beta=2\sqrt{n\delta}$ under a unilateral deviation by any of the $n$ strategic players. The exit law is the same as in the identification test through the first crossing. Therefore
$$
 \gamma_i^N(\tau_i,\widehat\sigma_{-i})
 \le D_i(h_1)+e+\rho+2M\beta+
             \frac{C+2M+2M H_\rho}{N}.
$$
Every quantity on the right is independent of the horizon-specific deviator. On honest play the modified and original laws couple until an alarm, with probability of ever parting less than $\delta$. Hence their honest expected averages differ at every horizon by at most $2M\delta$. The original honest average converges to $b_i(h_1)$ by bounded convergence. Combine these bounds and choose $a,e,\rho,\delta$ sufficiently small before choosing the common threshold $N_\varepsilon$.

For a prescribed limit vector of terminal payoffs, choose one sufficiently accurate terminal profile whose payoffs are close to it. If only existence of terminal profiles at every precision was assumed, extract a limit vector by compactness in the finite set of player-state coordinates. Separate tests and punishment plans for different initial states can be combined by conditioning on the publicly recorded initial state; take the maximum of their thresholds. This proves both FC inequalities in the requested order.

Conversely, fix one FC witness at a tolerance and keep one unilateral deviation fixed while sending $N$ to infinity. Bounded convergence applies on both the compliant and the deviating path, since every play's average converges to its terminal reward. This yields the terminal Nash inequalities for that profile and the terminal payoff bound. The reasoning applies separately to every deviation and does not exchange a supremum with a limit. ∎

## An actual profile that needs replacement

At a live state player 1 may wait or enter. Entry gives a fair lottery between permanent $+1$ and another live state. In the latter, indifferent player 2 controls when to absorb at $-1$; both live rewards are zero, and player 2 earns zero everywhere. From the original live state prescribe perpetual waiting. After entry at stage $k$, prescribe waiting at the bad live state for $k^2$ stages before absorption. Specify immediate bad absorption when that state is initial. Every fixed deviation by player 1 has expected terminal payoff zero from the original state, by conditioning on its entry date. The profile is exact terminal Nash. At horizons of order $k^2/2$, entering at $k$ gives expected average tending to $1/2$. Prescribing prompt bad absorption after any entry repairs the example. Signed terminal rewards and the adverse consequences of horizon-dependent deviations both matter.

## Limit of the reduction

The forward proof applies more generally if an ordinary equilibrium evaluates a bounded prefix-independent payoff $F_i$, the honest averages converge almost surely to that payoff, and its continuation best-response values dominate the true uniform minmax. An unrestricted finite stochastic game need not have convergent averages under every play or under a selected Borel equilibrium. The ordinary terminal equilibrium existence problem is also unsettled for the recursive subclass. Simon's proposed finite-truncation converse involves arbitrary assignments of continuation rewards, which may lie below minmax; this proof uses the actual continuation best-response bounds and does not establish that different converse. [Simon, §5](https://eprints.lse.ac.uk/63353/1/__lse.ac.uk_storage_LIBRARY_Secondary_libfile_shared_repository_Content_Simon%2C%20R_Challenge%20of%20non-zero-sum_Simon_Challenge%20of%20non-zero-sum_2015.pdf)
