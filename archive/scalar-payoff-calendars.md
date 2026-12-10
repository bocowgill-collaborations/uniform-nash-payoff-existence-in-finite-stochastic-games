# Uniform equilibrium when players have two opposing preferences over a scalar payoff

## Statement

Let $S$ and all action and player sets be finite. States and simultaneous actions are publicly observed. The transition kernel is arbitrary. Suppose there are a scalar stage reward $g(s,a)$ and constants $a_i,b_i$ such that the stage utility of every player is $b_i+a_i g(s,a)$. Then this game has a uniform Nash equilibrium payoff in the sense of FC #7957. The payoff is $v_i(s)=b_i+a_iW(s)$ for one state function $W$. For each accuracy a single profile of independent behavioral strategies and a single finite threshold work from every initial state, against every unilateral behavioral deviation and at every horizon above the threshold.

This statement permits arbitrarily many players with either sign of $a_i$. Transform each nonconstant payoff to $d_i g$, with $d_i=\operatorname{sgn}(a_i)$. A player with $a_i=0$ may be given the auxiliary payoff $+g$ during construction. Her eventual regret in the original game is zero. All subsequent inequalities use normalized payoffs. Write $M=\max(1,\|g\|_\infty)$. The physical game has no added correlating device. Punishments serve the Nash comparison from the initial history.

## Discounted equilibria and an identity for honest rewards

Use the evaluation $\sum_{t\ge1}\lambda(1-\lambda)^{t-1}g_t$. By Fink's stationary discounted equilibrium theorem there is, for each $0<\lambda<1$, a stationary product equilibrium $x^\lambda$. Its scalar expected discounted payoff from each state is $W_\lambda$. Write $g^\lambda,P^\lambda$ for the induced mean stage reward and transition kernel. The equilibrium conditions in each state are
$$
 W_\lambda=\lambda g^\lambda+(1-\lambda)P^\lambda W_\lambda,
 \qquad
 d_i[\lambda g(a_i,x_{-i}^\lambda)
 +(1-\lambda)P_{a_i,x_{-i}^\lambda}W_\lambda-W_\lambda]\le0.                 \tag{1}
$$
Here and below a pure deviation in (1) changes only the action at the state in question. Equality holds for every supported action, by averaging. These finite polynomial conditions and the simplex restrictions give a semialgebraic graph with nonempty fibers. Semialgebraic selection gives one branch $(x^\lambda,W_\lambda)$. Shrink the interval at zero so that each support is constant and the coordinates are differentiable. The bounded coordinates of $W_\lambda$ have convergent Puiseux expansions there. For some $0<\alpha<1$, a vector $W$ and a constant $C$,
$$
 \|W_\lambda-W\|_\infty\le C\lambda^\alpha,\qquad
 \|W'_\lambda\|_\infty\le C\lambda^{-1+\alpha}.                           \tag{2}
$$
For constant coordinates the derivative vanishes. For the others take $\alpha$ smaller than every strictly positive leading exponent. The selected limit $W$ is independent of all subsequent accuracy choices.

Differentiate the first equality in (1). At state $s$, the terms from differentiating player $i$'s probabilities are the sum over own actions of $x_i^{\lambda\prime}(a_i\mid s)$ times $\lambda g+(1-\lambda)PW_\lambda$ evaluated against the other players' product. For every supported action this multiplier equals $W_\lambda(s)$, for either sign $d_i$. Unsupported coordinates have derivative zero. Derivatives of the probabilities sum to zero. Thus *every* contribution from varying the policy cancels, including contributions from other members of the same team. We obtain
$$
 W'_\lambda=g^\lambda-P^\lambda W_\lambda+
 (1-\lambda)P^\lambda W'_\lambda.
$$
Put $\phi_\lambda=(1-\lambda)W'_\lambda$. Using (1) once more gives
$$
 g^\lambda-W_\lambda=(I-P^\lambda)\phi_\lambda+
                         \lambda P^\lambda\phi_\lambda.                    \tag{3}
$$
For $B_\lambda=1+\|\phi_\lambda\|_\infty$, equations (2)–(3) give $B_\lambda\le C'\lambda^{-1+\alpha}$ and $\|\phi_\lambda-P^\lambda\phi_\lambda\|_\infty\le2M+\lambda B_\lambda$, uniformly bounded near zero.

For each real player $i$, denote by $m_i(s)$ the upper uniform minmax for payoff $d_i g$ and by $m_i^\lambda(s)$ the discounted upper minmax. The opponents randomize independently at each public history in both definitions. Under the stationary discounted equilibrium no unilateral strategy earns more than $d_iW_\lambda(s)$, by iteration of (1). Taking the infimum over opponent profiles and then letting $\lambda$ tend to zero yields
$$
 m_i(s)=\lim_{\lambda\downarrow0} m_i^\lambda(s)\le d_i W(s).             \tag{4}
$$
Here the equality and the uniform punishment property below use Neyman's multiplayer minmax theorem.

## A deterministic sequence of blocks

Fix $0<\lambda_0<1/2$ in the preceding interval. For $j\ge0$ set
$$
 \lambda_j=2^{-j}\lambda_0,\qquad
 H_j=\lceil\lambda_j^{-1+\alpha/2}\rceil .
$$
In consecutive blocks of these lengths, play $x^{\lambda_j}$ at the actual current state. This defines the unmonitored profile. Write $\lambda(t)$ for the physical date's discount parameter. Geometric summation gives
$$
 D=\sum_{t\ge1} \left[
  2M\lambda(t)/(1-\lambda(t))+
  \|W_{\lambda(t+1)}-W_{\lambda(t)}\|_\infty\right]
 =O(\lambda_0^{\alpha/2}).
$$
The second term sums only over block boundaries and is $O(\lambda_0^\alpha)$ by (2). Set $\kappa=D+2C\lambda_0^\alpha$.

Let $\mathcal F_t$ be the public preaction history through state $s_t$. Against a unilateral deviation by $i$ during unmonitored play, (1) bounds the conditional expected increase of $d_iW_{\lambda(t)}$ from $s_t$ to $s_{t+1}$ by $2M\lambda(t)/(1-\lambda(t))$. Pricing the successor at its next date adds at most the boundary term above. If $T$ is an alarm decided after date $T$ and at latest on observing $s_{T+1}$, freeze this account at the successor price and state from $T+1$ onward. The event $\{T\ge t\}$ is known before playing at $t$. The stopped process therefore obeys the same deterministic expected drift bound at each date, including the transition triggered by crossing. Summing to any deterministic date $t$ and using (2) at both endpoints gives
$$
 \mathbb E[d_iW(s_{\,t\wedge(T+1)})]\le d_iW(s_1)+\kappa .                \tag{5}
$$
This includes $T=\infty$. Under honesty (1) is an equality and the expected drift bound is two-sided.

## Honest partial sums inside blocks

Fix a block and temporarily relabel its dates $1,\ldots,H$. Write $P,\lambda,\phi,B$ for its kernel, discount, potential and bound. For every $l\le H$, (3) gives
$$
 \sum_{t=1}^{l}(g_t-W(s_t))
 = U_l+V_l+\phi(s_1)-\phi(s_{l+1})
 +\sum_{t=1}^{l}[\lambda P\phi(s_t)+W_\lambda(s_t)-W(s_t)],
$$
where $U_l=\sum_{t\le l}(g_t-g^\lambda(s_t))$ and
$V_l=\sum_{t\le l}[\phi(s_{t+1})-P\phi(s_t)]$ are martingales under honest play. Conditional on any block start, $\mathbb E U_H^2\le4M^2H$. Orthogonality of the martingale increments gives
$$
\begin{split}
 \mathbb E V_H^2
 &=\mathbb E\sum_{t\le H}[P\phi^2-(P\phi)^2](s_t)\\
 &=\mathbb E[\phi^2(s_{H+1})-\phi^2(s_1)]
   +\mathbb E\sum_{t\le H}[(\phi-P\phi)(\phi+P\phi)](s_t)\\
 &\le 2B^2+C_1HB .
\end{split}
$$
Equation (3) supplies the uniform bound on $\phi-P\phi$ in the last inequality. These estimates also hold unconditionally for a random block-start state. The deterministic terms in the partial-sum display, divided by $H$, are bounded by $2B/H+\lambda B+C\lambda^\alpha$. This tends to zero since $B/H=O(\lambda^{\alpha/2})$. By Doob's squared maximal inequality the probability that either martingale maximum exceeds any fixed $\zeta H$ is bounded in total by
$C_\zeta[H^{-1}+B/H+(B/H)^2]$, summable over the blocks. Borel–Cantelli and countably many positive $\zeta$ show that the maximum absolute residual partial sum in block $j$, divided by $H_j$, tends to zero almost surely. Weighted averaging gives the same conclusion for the sums over completed blocks relative to total elapsed time. For a last partial block use the bounded ratio $H_j/H_{j-1}$, since by then at least $H_{j-1}$ dates have elapsed. Thus for every initial state
$$
 \frac1N\sum_{t\le N}[g_t-W(s_t)]\longrightarrow0
 \quad\text{almost surely under the unmonitored profile}.                  \tag{6}
$$
The bounded averages also converge in mean. Finite many initial states give a common convergence threshold. Equations (5)–(6) show that the honest unmonitored expected average payoff differs from $d_iW(s_1)$ by at most $\kappa+o_N(1)$.

## Monitor, identification and punishment

Fix $\eta,\delta,\rho>0$. By (6) the supremum over $n\ge1$ of $|\sum_{t\le n}(g_t-W(s_t))|-\eta n$ is almost surely finite. Choose one finite $K\ge0$ whose strict exceedance has probability less than $\delta$ from every initial state. Let $T$ be the first date of exceedance and observe its successor before switching. The event of never crossing is a closed set of public paths.

There is a deterministic label on each crossing prefix such that, for each unilateral behavioral deviation by $i$, the probability of crossing and labeling anyone other than $i$ is at most $\beta=2\sqrt{n\delta}$, with $n$ the number of strategic players. Here are details ensuring that the label is available at the actual alarm. Encode each physical date using a joint-action half-stage and a successor-draw half-stage. A chance participant chooses the successor according to the specified transition, and inactive participants use a fixed dummy action. In this auxiliary repeated experiment prescribe constant dummy actions for all participants forever after the first crossing. Give infinite histories the goal of never crossing. Its honest probability is greater than $1-\delta$. Theorem 2.6 of Alon et al. gives a deterministic Borel blame function on failed infinite histories with error at most $2\sqrt{n\delta}$, counting chance as one extra participant. Evaluate this function on the observed crossing prefix padded by the constant dummy tail. It depends only on that finite prefix. To bound its error for any real deviation, take the auxiliary deviation that copies the real one while the test is live and plays the dummy action afterward. Its failed paths have exactly that padded law. If the label is chance, transfer it to a fixed real player; this can only reduce the wrong-label probability for any strategic deviator. State-dependent feasible actions may be encoded in fixed finite alphabets with arbitrarily specified prescriptions on impossible histories. All identities above concern legal histories.

On a crossing labeled $k$, starting from $s_{T+1}$ the opponents of $k$ adopt public-history uniform $\rho$-minmax strategies against $k$. Prescribe any strategy for $k$ there. The upper minmax theorem supplies $H_\rho$ common across the finitely many starting states and punished players. Conditional on any correctly labeled history with $T<N$, write $L=N-T$. By (4), the remaining conditional expected total payoff to a deviator $i$ is at most
$$
 L[d_iW(s_{T+1})+\rho]+2M H_\rho .
$$
For $L\ge H_\rho$ the extra term is unnecessary. For a shorter tail it follows from bounded rewards. At a wrongly labeled history add at most $2MN$ to this bound. Conditional on the public history, any continuation of the original unilateral behavior is among the deviations covered by the minmax comparison.

For $k=T\wedge N$, the signed realized pre-punishment payoff satisfies
$$
 \sum_{t\le k}d_i g_t\le
 \sum_{t\le k}d_iW(s_t)+K+\eta N+2M .
$$
For a crossing the last step adds at most $2M$ to the pre-crossing residual. Without a crossing the reserve bound holds directly. Summing (5) over $t=1,\ldots,N$ controls the entire expected sum of state prices, including the $L$ copies of $d_iW(s_{T+1})$ while the account is frozen. Consequently the modified profile against *every* unilateral deviation satisfies
$$
 \gamma_i^N(s_1,\tau_i,\sigma_{-i})
 \le d_iW(s_1)+\kappa+\eta+\rho+2M\beta
 +[K+2M+2M H_\rho]/N.                                                      \tag{7}
$$
Under honest play one can couple the monitored and unmonitored profiles up through the alarm. Its honest probability is less than $\delta$, hence
$$
 |\gamma_i^N(s_1,\sigma)-d_iW(s_1)|\le\kappa+o_N(1)+2M\delta.             \tag{8}
$$
The vanishing term is uniform over the finitely many players and initial states for the fixed calendar. Given a normalized target accuracy, first choose $\lambda_0$ small to control $2\kappa$. Choose $\eta,\rho,\delta$ to control $\eta+\rho+2M(\beta+\delta)$. Finally choose one sufficiently large horizon threshold to control the finite reserve and the vanishing term. Equations (7)–(8) give both inequalities in the definition of a uniform Nash equilibrium payoff, comparing deviations to the actual honest payoff at the same horizon. All tests, prescriptions and punishments were fixed before this last choice. Transform the signed payoffs back by the constants $a_i,b_i$ and use normalized accuracy $\varepsilon/\max(1,\max_i|a_i|)$. This proves the statement.

## Dependencies and scope

The argument uses Fink, *Equilibrium in a stochastic n-person game* (1964), for stationary discounted independent Nash equilibria. Semialgebraic choice and one-dimensional Puiseux parametrization with real coefficients yield (2). [Neyman, *Real Algebraic Tools in Stochastic Games*](https://ratio.huji.ac.il/files/dp272.pdf)

Uniform punishment and discounted upper-minmax convergence use Neyman's independent-opponent result. Deterministic label selection uses the repeated-game identification theorem; dummy padding above converts an infinite-history label into a finite crossing-prefix rule. [Neyman, *Stochastic Games: Existence of the Minmax*, §1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf) · [Alon, Gunby, He, Shmaya and Solan, *Identifying the Deviator*, Theorem 2.6](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

This is a paper argument for a restricted payoff class. Two independent proof reviews reconstructed the differentiation, block estimate, stopped-price and punishment comparisons. No Lean verification or computational claim accompanies it. No claim of priority is made. For an arbitrary vector of stage rewards, a supported mixture of player $j$ may change player $i$'s Bellman payoff to first order. The differentiated equation then has an extra term with no bound supplied by the argument. Removing that obstruction or finding a construction that avoids it is a remaining obligation for FC #7957.
