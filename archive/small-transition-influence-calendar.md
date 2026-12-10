# Controllers with small effects on public transitions

**Conditional theorem.** In a finite public stochastic game, partition the players into groups $C,J$. For each $i\in C$ the physical reward is an affine function of a common scalar $g(s,a)$, with nonzero slope. Every $j\in J$ may have an arbitrary physical payoff and affect the public transition. Fix a semialgebraic branch of all-state stationary discounted Nash equilibria $x^\lambda=(z^\lambda,y^\lambda)$; the two components are the products on $C,J$. Suppress the state argument of these products. Write $P_{c,d,y_{-j}}$ for the next-state distribution given a controller action tuple $c$, outsider $j$'s pure action $d$, and the prescribed strategies of remaining outsiders, and put
$$
 \Delta_j(\lambda)=\max_{s,d}\sum_c z^\lambda(s,c)
    \|P_{c,d,y_{-j}}(s)-P_{c,y}(s)\|_{\rm TV}.
$$
Let $m_j(\lambda)=\max_{s,d}[g_j(s,z,d,y_{-j})-g_j(s,z,y)]$ be immediate stage regret. Suppose for every $j\in J$ that $\Delta_j(\lambda)=O(\lambda)$ and $m_j(\lambda)\to0$. Then the original game admits a uniform Nash payoff with the full common-horizon profile quantifiers. The stronger condition $\Delta_j(\lambda)=o(\lambda)$ by itself suffices. When $C$ is empty one can use the same argument with a vacuous scalar audit.

The condition measures the next-state law jointly with the observed controller tuple. Taking the total variation only *after* averaging out that tuple can miss an outsider's effect on the physical monitor.

**Proof.** Use the calendar and projected monitor of [the strategic-spectator theorem](strategic-spectators-calendar.md), now with reduced transition kernel $P_{c,y}$ at each state and date. We record all modifications needed when outsiders change the kernel. Rewards can be scaled to absolute value at most one, and the scalar discount price $v^\lambda$ is bounded by one. Choose $a>0$ so all bounded differentiable branch coordinates and prices have derivative $O(\lambda^{-1+a})$.

1. In the derivative of the scalar Bellman equation the terms from changing the controllers' mixtures vanish by supported full-score indifference. A change of outsider $j$'s mixture contributes its bounded immediate-flow derivative times $\lambda$, together with
$$
 (1-\lambda)\sum_d(y_{j,d}^\lambda)'\sum_c z_c^\lambda
      (P_{c,d,y_{-j}}-P_{c,y})v^\lambda .
$$
The subtraction is exact because the derivative weights sum to zero. Its norm is at most $2\Delta_j\sum_d|(y_{j,d}^\lambda)'|=O(\lambda^a)$. Constants are uniform over finite states and players. The short-block Poisson comparison, drift bounds and concentration for the projected scalar reward therefore carry over unchanged, including signed one-step comparisons under any single controller's deviations. If $C$ is empty skip this step and the alarm entirely.

2. Under a unilateral controller deviation every outsider obeys its time-state product until the alarm. Conditional on a pre-stage full history and current controller tuple $c$, its action law is $y^\lambda$, independently of all current controller draws. Consequently the expected scalar reward there is $\widetilde g(s,c)=g(s,c,y^\lambda)$, and the marginal successor law is $P_{c,y}$. A history-dependent deviation using past outsider actions can be integrated against the conditional distribution of those past actions given the reduced public history to define a valid behavioral deviation on the reduced tree. The joint distribution of controller actions and states is exactly preserved. Correlation of the current actual scalar reward with the successor state causes no error: in the stopped prefix through the triggering stage, the indicator that the date is played before punishment is determined before that stage. Thus the expectations of actual and surrogate stopped cumulative rewards are identical at every deterministic horizon. The controller monitoring, attribution and physical minmax argument of [the scalar audit](scalar-calendar-audit.md) applies against every unilateral controller deviation. The convergence and two-price estimates for arbitrary honest outsider payoffs in [the strategic-spectator proof](strategic-spectators-calendar.md) use only the honest kernel, so they continue to give simultaneous honest physical targets at all sufficiently large horizons.

3. Fix $j\in J$ and consider an unmonitored calendar opponent profile which uses the prescribed time-state actions even after the virtual alarm. Given any full history before a date, a deviation by $j$ changes the joint distribution of the controller tuple and next state from its honest counterpart at the same reduced history by at most $\Delta_j(\lambda)$: first average over the deviating action and then apply the displayed bound for each pure action. This remains true conditioning only on the deviated reduced history. Successive coupling, or telescoping products of Markov kernels on the history tree, bounds the total variation of every finite reduced history by
$$
 D_j\le\sum_{k\ge1} H_k\Delta_j(\lambda_k)=O(\lambda_1^{1-r}).
$$
Here $\lambda_k$ declines geometrically and $H_k=\lceil\lambda_k^{-r}\rceil$ is the common calendar with $r<1$. This uniform bound also holds for the chance of ever raising the virtual alarm by monotone convergence. In particular that chance under the outsider's unilateral deviation is at most the honest chance plus $D_j$.

4. In unmonitored play the deviator's conditionally expected actual stage payoff is at most the honest mean at the present state plus $m_j(\lambda_k)$. The preceding state-law bound makes its unconditional expected stage payoff at most the honest unconditional mean plus $2D_j+\sup_{0<\lambda\le \lambda_1}m_j(\lambda)$. This estimate holds at every date. Reinstating punishment in both profiles costs at most the reward range times the sum of their alarm probabilities. All outsider deviation bounds become arbitrarily small by the calendar parameters, simultaneously over horizons and initial states. The honest physical targets and the controllers' incentive bounds supplied above complete the claim. Finally, the exact discounted best-response inequality at a state gives
$$
 0\le m_j(\lambda)\le 2(1-\lambda)\Delta_j(\lambda)/\lambda
$$
when the discounted outsider payoffs have absolute value at most one. This proves the last sufficient condition.

**An active transition at the order-$\lambda$ boundary.** Modify the three-player example in [the strategic-spectator theorem](strategic-spectators-calendar.md). On stopping, A's permanent scalar reward is $-a+\kappa(2d-1)$; B receives its negative, and C receives 2. Take $0<\kappa<1$. A and C are still fair and B stops with probability $q=\lambda/(1+\lambda)$: A's own sign has discounted coefficient $\lambda(1-q)-q=0$, fair signs give B zero for either action, and C ties under fair A. At continuation C's reward is its match indicator, as before. C has zero myopic regret. Given the two controllers' realized tuple, changing C's action changes the next absorbing label by total variation $1/2$ at every stop. Thus $\Delta_C=q/2=\Theta(\lambda)$, and the third player's choice genuinely changes the controllers' permanent payoffs. The theorem gives uniform physical payoff $(0,0,1/2)$ at the live state. The existing two-player Sorin game shows why myopic regret was checked separately at this order. Designate the row player as sole aligned controller and the column player as outsider. Its measured transition effect is $p/2=\Theta(\lambda)$ on Sorin's unique common-discount branch, while its immediate regret tends to $1/2$, since left yields live flow 1 and the honest column is fair. Thus the second hypothesis has a concrete failure even when the first holds. Sorin's game itself has uniform equilibria.

The estimates are paper proofs. No new Lean assertion or claim about the full vector-payoff conjecture follows. The next unresolved case includes outsiders whose discounted action incentives depend at leading order on $\lambda$-scale changes in successor prices and whose physical myopic regret stays positive.

## A criterion using actual visits and exact outsider regret

Retain the branch and scaled rewards above. Define the nonnegative **statewise** functions $\Delta_j^\lambda(s),m_j^\lambda(s)$ using the same maxima over pure $d$ at a fixed state. For the honest kernel write $K_\lambda(\beta)=\beta[I-(1-\beta)P_\lambda]^{-1}$. Take rational $0<r<1$, $r>1-a$, in the interior of one of the intervals of constant limiting honest resolvent described in [the two-scale occupation argument](strategic-spectators-calendar.md). Set $\beta=\lambda^r$. The preceding theorem also holds under the following weaker conditions for each outsider:
$$
 A_j(\lambda):=\beta^{-1}\|K_\lambda(\beta)\Delta_j^\lambda\|_\infty\longrightarrow0,
 \qquad B_j(\lambda):=\|K_\lambda(\beta)m_j^\lambda\|_\infty\longrightarrow0 .
$$
Both rates are positive powers or faster because these nonnegative one-variable functions are semialgebraic. The earlier pointwise conditions imply both on every admissible $r$.

For any nonnegative vector $f$, block length $H=\lceil1/\beta\rceil$, and small $\beta$,
$$
 \sup_s\mathbb E_s\sum_{t=0}^{H-1}f(S_t)
 \le e^2\beta^{-1}\|K_\lambda(\beta)f\|_\infty .
$$
Indeed $(1-\beta)^{H-1}\ge e^{-2}$ when $\beta\le1/2$, and the right-hand discounted occupation series includes every nonnegative term of the finite sum. In a successive coupling with an outsider deviation, the chance of the first reduced-history disagreement at a date is bounded by the expectation of $\Delta_j^\lambda(S_t)$ on previously matched histories, and hence by its unconditional honest expectation. Therefore the uniform bound on the probability of disagreement at any date or horizon becomes $D_j=e^2\sum_k A_j(\lambda_k)$, which is arbitrarily small on a sufficiently late geometric tail.

For the scalar derivative identity write $e_\lambda$ for the total error from outsider derivatives of the flow and continuation terms. Subtracting the honest successor law inside each mixture derivative gives the statewise estimate
$$
 |e_\lambda(s)|\le O(\lambda^a)+O(\lambda^{-1+a})\sum_j\Delta_j^\lambda(s).
$$
Consequently the expected sum of absolute errors over an honest block divided by $H$ is at most $O(\lambda^a)+O(\lambda^{r-1+a})\sum_j A_j(\lambda)$, uniformly in its start. This tends to zero at a positive power, so Markov's inequality and geometric summation control the maximal partial sum of absolute errors divided by $H$ almost surely over successive blocks.

Here a possible large pointwise error also enters the martingale variance calculation. The derivative potential $b=(v^\lambda)'$ still has $\|b\|\le K\lambda^{-1+a}$; its identity gives $|(I-P)b|\le O(1)+|e_\lambda|$, since $\lambda\|b\|=O(\lambda^a)$. In a fixed honest block the martingale with differences $b(S_{t+1})-(Pb)(S_t)$ has terminal second moment bounded by
$$
 2\|b\|^2+2\|b\|\,\mathbb E\sum_{t<H}|(I-P)b(S_t)| .
$$
This follows by summing $P b^2-(Pb)^2=(P-I)b^2+(b-Pb)(b+Pb)$. The last expected sum is $O(H)$ by the integrated error bound. Doob's inequality yields a maximal squared discrepancy divided by $H^2$ of order $O((\|b\|/H)^2+\|b\|/H)$, which goes to zero at a positive power since $r>1-a$. Thus honest scalar monitoring and all controller incentives are covered by the earlier argument. The signed controller price comparison under a controller's deviation is a one-step discounted equilibrium comparison and needs no estimate of the cross derivatives along that deviated path.

Finally consider any unmonitored horizon $N$. Write $R_{j,N}=N^{-1}\sum_{t\le N}\mathbb E_{\rm honest}m_j^{\lambda(t)}(S_t)$, where $\lambda(t)$ is the current block parameter. Then the outsider's maximal physical expected gain lies in $[R_{j,N}-2D_j,R_{j,N}+2D_j]$. For the upper bound, dominate its conditional stage payoff at each history by the honest statewise best stage payoff $h_j^\lambda+m_j^\lambda$. For the lower bound choose a stage maximizer at every state and date. In each direction compare the expectation of that bounded state function under the deviated and honest laws using the coupling. Reinstating the projected alarm of honest probability at most $p$ widens the interval by at most $4p+2D_j$ in either direction: expected payoffs are in $[-1,1]$, and any outsider's alarm probability is at most $p+D_j$. The occupation inequality makes the honest expected regret in a complete block at most $e^2 H B_j(\lambda)$; nonnegativity gives the same bound on any initial portion of it. Since after the first block the accumulated preceding time is at least a fixed fraction of the current block length and $B_j\to0$, $R_{j,N}\to0$. This proves the extension and provides a two-sided diagnostic when the second condition fails.

In Sorin's game, with the row player designated as sole controller, $\Delta_{\rm col}^\lambda=O(\lambda)$, but the statewise myopic regret at the live state tends to $1/2$. On the short calendar the honest probability of ever absorbing is bounded by $\sum_k H_k\lambda_k/(2+\lambda_k)$, arbitrarily small. The average regret diagnostic from the live state is therefore within an arbitrarily small error of $1/2$ in the limit of late initial discount and long horizons. A column deviation that always takes left achieves this live-flow gain up to the coupling and alarm bounds. This is the physical obstruction for calendars with negligible total transition exposure. It is distinct from the always-right gain of one under [public clocks with vanishing residual](sorin-public-discount-clocks.md), where absorption is almost sure.

## Combining scalar and vector criteria

The outsider argument also extends the [two-discount test](two-discount-test.md) with no affine assumption on any player's rewards. Fix a semialgebraic branch of exact stationary discounted Nash products, and choose $C,J$ as above. For every $i\in C$ suppose the honest values of the *same* profile satisfy
$$
 \|D_{2\lambda}(P_\lambda)g_{i,\lambda}-
       D_\lambda(P_\lambda)g_{i,\lambda}\|_\infty\to0 .
$$
For $C$ these are exactly the honest calibration and discounted incentive hypotheses in the existing vector test. Its resolvent proof gives $r_-<r<r_+<1$ in a common interval sufficiently close to one such that every tested coordinate has a small honest price/flow Poisson discrepancy with potential norm $O(\lambda^{-r_-})$. Assume the outsider exposure conditions in the preceding section hold for such a common rational $r$. Then the full uniform Nash conclusion follows for every player. In particular, the pointwise outsider tests $\Delta=O(\lambda),m\to0$ suffice regardless of the admissible exponent.

To see the reduction, monitor only the conditional mean flows $g_i(s,c,y)$ of $i\in C$ and the controller/state history. Apply the two-discount Poisson bound on blocks $H=\lceil\lambda^{-r}\rceil$. Its potential has norm $o(H)$ at a positive power, bounded one-step drift, and the approximation error goes to zero at a positive power. The estimated sum of full-block maximal errors divided by the corresponding block length then tends to zero almost surely along the geometric block calendar by the same variance estimate above. The discounted signed upper comparisons for each individual tested payoff still hold against any single controller deviation, so the existing stopped prefix and minmax checks apply after exact projection of the controller's policy. The arbitrary outsiders' honest payoffs are handled by the same two resolvents and their deviations by the total variation and stage-greedy tests just proved. Nothing in these steps requires the tested controllers' reward functions to have common span. The earlier rank-one controller theorem independently verifies its own honest comparison by the differentiated Bellman equation, including the error caused by small outsider transition effects. An unrelated multiplayer branch can still fail both types of test.
