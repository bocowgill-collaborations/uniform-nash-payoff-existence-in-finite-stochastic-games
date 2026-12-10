# Reconstruction of the scalar calendar and stopping argument

Consider a finite stochastic game and a stationary discounted Nash branch $x_\lambda,W_\lambda$ where every player maximizes either $g$ or $-g$, up to positive affine normalization; $W_\lambda$ is the honest discounted payoff in scalar units. A player constant at every physical state and action may be assigned a fictitious copy of $g$, or fixed to a deterministic stationary move. Let $P_\lambda$ and $\bar g_\lambda$ denote its honest transition and expected flow. This note checks the probabilistic and incentive-sensitive parts of the scalar-class proof.

**Derivative.** Differentiate $W=\lambda\bar g+(1-\lambda)PW$. In the terms with a derivative of $x_i(s)$, each entry of the own probability derivative gets multiplied by the full one-step scalar payoff for that action. On the support these payoffs all equal $W(s)$ under the equilibrium. This holds for both signs. On a sufficiently small interval the supports are fixed by semialgebraicity, and the probability derivatives sum to zero. Thus $(I-(1-\lambda)P)W'=\bar g-PW$. Bounded semialgebraic functions have convergent Puiseux expansions near zero. Choose $0<\alpha<1$ below the smallest positive leading exponent of any nonconstant $W(s)$; the maximum of $|W'|$ is $O(\lambda^{-1+\alpha})$. Let $W_0=\lim_{\lambda\downarrow0}W_\lambda$. Each player's physical upper minmax $m_i(s)$ satisfies $m_i(s)\le c_i W_0(s)$ in normalized units $c_i=\pm1$, by the discounted Nash inequalities and uniform upper-minmax convergence. [Neyman, *Stochastic Games: Existence of the MinMax*](https://ratio.huji.ac.il/files/dp295.pdf)

**Block maxima.** Set $F=W'-W$, $K=\|F\|_\infty$, and $C=\|(I-P)F\|_\infty=O(1)$. In a block of $H$ equal-discount dates, the partial sum of realized $g_t-W(S_t)$ through date $n\le H$ equals
$$
 F(S_1)-F(S_{n+1})+M_n+\lambda\sum_{t=1}^n PW'(S_t),
$$
where the martingale differences of $M$ are $g_t-\bar g(S_t)+F(S_{t+1})-PF(S_t)$. This follows from $(I-P)F=\bar g-W-\lambda PW'$. The expected total conditional variance of the $F$ innovations equals
$$
  \mathbb E[F(S_{H+1})^2-F(S_1)^2]
   +\sum_{t=1}^H\mathbb E[(F-PF)(F+PF)(S_t)]
  \ \le K^2+2KCH.
$$
The flow noise contributes $O(H)$; its covariance with the $F$ innovation is bounded by the sum of the two variances. Doob's $L^2$ maximal inequality gives $\mathbb E\max_{n\le H}|M_n|^2=O(K^2+(K+1)H)$, uniformly in the starting history.

For geometric $\lambda_j\downarrow0$ and $H_j=\lceil\lambda_j^{-1+\alpha/2}\rceil$, the ratio $K/H_j$ is $O(\lambda_j^{\alpha/2})$, and $\lambda_j\|W'\|_\infty=O(\lambda_j^\alpha)$. Hence the maximal absolute block sum divided by $H_j$ exceeds $\lambda_j^{\alpha/8}$ with probability $O(\lambda_j^{\alpha/4})$. Borel–Cantelli applies. Partial sums at interior dates are normalized globally: from the second block on, elapsed time at the beginning of a block is bounded below by a positive constant times its length. The weighted average of complete-block errors tends to zero, and the unfinished block obeys the same global conclusion. Thus $N^{-1}\sum_{t\le N}(g_t-W_{\lambda(t)}(S_t))\to0$ almost surely under the calendar.

**Stopping and attribution.** Select the initial price small so that the sum of all $H_j\lambda_j/(1-\lambda_j)$, the variation of successive $W_{\lambda_j}$, and $\sup_j\|W_{\lambda_j}-W_0\|_\infty$ are within the allowed error. For tolerance $\eta$, select a deterministic date $n_0$ such that the honest probability of ever seeing
$$
 \left|\sum_{t\le n}(g_t-W_{\lambda(t)}(S_t))\right|>\eta n,\qquad n\ge n_0,
$$
is at most $p$, uniformly over initial states. This follows from the almost sure convergence and finiteness of states. Let $T$ be the first such date. Record the action and resulting successor before any punishment. On every path up to $N\wedge T$, the absolute prefix error is at most $\eta N+2B(n_0+1)$, with $B$ bounding all scalar rewards and prices. In particular a deviation that forces the first tested date to fail does not invalidate the prefix bound.

For finite-time blame, represent the transition draw as a chance coordinate acting immediately after the joint physical action. In an auxiliary public-play model, after the first alarm and its transition prescribe a fixed dummy move for every coordinate forever. Each prefix at the alarm now has a unique padded continuation if everyone plays the dummy. Apply the Borel blame theorem to that auxiliary model and define the physical blame by applying its function to this continuation. For each physical unilateral deviation consider the auxiliary deviation agreeing up to alarm and then always playing dummy. Thus the physical unconditional probability of assigning wrong blame on the alarm event is $O(\sqrt{np})$ uniformly over deviations. Reassigning a chance blame to an arbitrary physical player cannot increase this error. No future observation or randomization is required at the alarm. [Alon et al., *Identifying the Deviator*, Theorem 2.6](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

**Expected payoff under a deviation.** Fix a deviator $i$, and write $Z_t=c_iW_{\lambda(t)}(S_t)$ with $c_i=\pm1$. Before the alarm the signed discounted Nash inequality gives
$$
  \mathbb E[Z_{t+1}\mid h_t]\le Z_t+
     2B\lambda(t)/(1-\lambda(t))+
     \|W_{\lambda(t+1)}-W_{\lambda(t)}\|_\infty .
$$
This holds at the move that triggers the alarm. The stopped process uses $T+1$, the first post-alarm state. The total deterministic allowance is small, so each $\mathbb E Z_{t\wedge(T+1)}\le Z_1+\text{allowance}$. Conditional on correctly identified blame, the prescribed independent punishment caps $i$'s expected payoff in every long enough remaining horizon by $m_i(S_{T+1})+\eta\le Z_{T+1}+O(\eta)$. Conditioning on a particular alarm prefix makes the subsequent unilateral continuation an admissible arbitrary behavioral strategy. If fewer than the common punishment threshold $R$ stages remain, the error in the overall expected average is at most $2BR/N$. Wrong attribution adds $O(B\sqrt{np})$. Up to the bounded crossing and early-testing allowances, the payoff comparison is therefore against
$$
                \frac1N\sum_{t=1}^N Z_{t\wedge(T+1)} .
$$
Averaging the stopped expectation bounds gives the desired upper bound from the initial state. In honest play the discounted Bellman equation gives both signs of the drift bound, and the probability of punishment is at most $p$, giving closeness to $W_0(s)$ on all sufficiently large horizons. Dividing the tolerances across these terms gives the FC payoff and regret comparisons for both signs. Per-start blame functions can be selected by the public initial state.

The derivative cancellation is specific to common scalar incentives. At general vector payoffs the equilibrium indifference of player $j$ places no such equality on player $i$'s one-step payoffs when $j$'s action changes. These cross terms persist in the differentiated equation. This audit establishes no reduction of the full question to the scalar class.

**Concrete obstruction with noncollinear rewards.** At a live state player 1 chooses $L,R$ and player 2 chooses continue or stop. Under continue, player 1's stage reward is $+1,-1$ according to $L,R$, and the state stays live. Under stop it receives $-1,+1$ respectively both that date and at every future date. Player 2 receives the negative of these rewards. Player 3 receives zero on continuing moves and one from the stopping date on. It may instead force a terminal outcome paying itself $1/4$ and the other players zero, including on the exit date.

At every $0<\lambda<1$, an exact stationary discounted Nash profile has player 1 mixing fairly, player 2 stopping with $q_\lambda=\lambda/(1+\lambda)$, and player 3 continuing. Against the stop law the two actions of player 1 both have value zero since $\lambda(1-q_\lambda)=q_\lambda$; against the fair mix both actions of player 2 have value zero. Player 3's value is $q_\lambda/(\lambda+(1-\lambda)q_\lambda)=1/2>1/4$. Hence it strictly prefers continuing at this discount. In a calendar of blocks with $\sum_j H_j\lambda_j<\xi$, the probability of any honest stop is at most $\xi$, and on perpetual survival the third player's average is zero despite its discounted price $1/2$. Without a false-alarm intervention that player can obtain $1/4$ by quitting immediately. This is a counterexample to the general-vector block estimate and its unmodified policy, while leaving open the existence of a different uniform equilibrium profile.
