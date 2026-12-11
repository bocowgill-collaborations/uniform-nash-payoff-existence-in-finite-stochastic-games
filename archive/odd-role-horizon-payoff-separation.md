# A finite-horizon equilibrium payoff separated from every uniform payoff

There are $n\ge3$ cyclically ordered roles, with two players in each role. The motivating case has $n$ odd. At the sole live state every player chooses wait or quit independently and actions are public. All waiting gives each player $-1$ for that stage and returns to the live state. Any nonempty set $S$ of quitters results in a permanent payoff beginning on that date. Write $m_j=|S\cap\text{role }j|$ and take $0<c<1$. Every quitter receives zero. Each player of role $j$ who waits receives
$$
 -m_j+m_{j+1}-c\,\mathbf1_{\{m_{j-1}=2\}} .
$$
Subscripts are cyclic. Write $M=2n$ for the number of players and $\kappa=\min(1,2(1-c))>0$.

**Theorem.** For every announced finite horizon there is an exact subgame-perfect equilibrium with zero expected payoff for each player from the live state. Along this family the probability of a simultaneous quit by two or more players is $n/N+O(N^{-2})$ at horizon $N$. Every uniform Nash payoff $v$ from the live state satisfies
$$
 \sum_i v_i\ge\kappa,\qquad \|v\|_\infty\ge\kappa/(2n).
$$
The result compares the specified finite-horizon payoff field with the whole uniform payoff set. At absorbing starts all games and profiles give the corresponding permanent vector.

## An exact announced-horizon equilibrium

With $k\ge1$ stages left, have every player independently quit with probability $p_k$, where
$$
 k(p_k-cp_k^2)=(1-p_k)^{M-1},\qquad 0<p_k<1. \tag{1}
$$
The difference between the left and right sides changes sign between 0 and 1. The solution is unique: the logarithmic derivative of $p(1-cp)/(1-p)^{M-1}$ is $1/p-c/(1-cp)+(M-1)/(1-p)>0$.

Use unnormalized total payoffs for the backward induction, with value zero at zero remaining stages. Quitting earns zero against any rivals. Conditional on the player's own choice to wait, the mean sibling count is $p_k$, the mean successor-role count is $2p_k$, and both predecessor-role members quit with probability $p_k^2$. The formula for the permanent prize is zero if all rivals wait, so its unconditional contribution, paid for $k$ dates if someone quits, is $k(p_k-cp_k^2)$. If all rivals wait, which has probability $(1-p_k)^{M-1}$, this date pays $-1$ and the induction hypothesis gives zero future total payoff. Thus waiting also earns zero by (1). Both Bellman actions are optimal from every live history, and induction covers behavioral deviations through the remaining horizon. The absorbing histories have fixed rewards. The resulting equilibrium uses the known remaining horizon at each date.

## Probability of a collision

Equation (1) gives $p_k\le[k(1-c)]^{-1}$, and substitution then yields $p_k=k^{-1}+O(k^{-2})$. To reach the live date with $k$ remaining stages from initial horizon $N$, everyone must have waited at each previous date. Its probability is
$$
 S_{k,N}=\prod_{j=k+1}^N(1-p_j)^M
       =(k/N)^M[1+O(k^{-1})] . \tag{2}
$$
The error is uniform for $1\le k\le N$: take logarithms, use $\log(1-p_j)=-1/j+O(1/j^2)$ for large $j$, sum the absolutely summable errors from $k+1$ onward, and use the harmonic-sum estimate $\sum_{j=k+1}^N 1/j=\log(N/k)+O(1/k)$. Enlarging the constant covers the finitely many small $k$. Conditional on that history, the probability of at least two quitters is
$$
 1-(1-p_k)^M-Mp_k(1-p_k)^{M-1}
   =\binom{M}{2}k^{-2}+O(k^{-3}).
$$
A terminal coalition is observed at most once. Multiplying by (2) and summing gives
$$
 \mathbb P_N(\text{at least two quit at the terminal date by }N)
 =\binom{M}{2}N^{-M}\sum_{k=1}^N k^{M-2}
   +O\!\left(N^{-M}\sum_{k=1}^N k^{M-3}\right)
 =\frac{M}{2N}+O(N^{-2}).
$$
This includes plays with no exit by the announced horizon in the denominator.

## Uniform incentives put a lower bound on welfare

Fix one behavioral profile $\sigma$ that has regret at most $\alpha$ at every sufficiently large horizon. On any fixed play the average converges to its permanent payoff at a finite exit and to $-1$ under perpetual waiting. Bounded convergence applies to $\sigma$ and to each **fixed** unilateral deviation. Write $U_i$ for the resulting honest expected terminal payoff with $-1$ on perpetual play, $T$ for the first terminal date, and $\pi=\Pr(T=\infty)$. The gain of every fixed deviation under this terminal evaluation is at most $\alpha$.

First $\pi\le\alpha$. Follow $\sigma_i$ until date $K$, then exercise surely if still live. As $K\to\infty$ the deviation gains 1 on the perpetual event, and agrees in terminal payoff eventually on each finite-exit path. Coupling on the all-wait history and bounded convergence give the claim.

For a second deviation, postpone the player's first intended quit by one date and quit then if still live. This is an admissible independent behavioral deviation. Before termination the only public history at a given date consists of unanimous waits. The honest first intended quit time $T_i$ therefore has a distribution on $\mathbb N\cup\{\infty\}$, obtained by exposing its private draws along that history. These times are independent across players. The law of $T_i+1$ (infinity unchanged) can be implemented directly by its ordinary conditional date hazards and uses no shared signal or observation of current rivals. For the sharpened bound, implement $\min(T_i+1,K)$ and then let $K\to\infty$.

On a finite honest exit $S$ not containing $i$, the untruncated postponement changes nothing. If $i\in S$, with role $j$, its original payoff is zero. When another player in $S$ exercises it receives the waiting payoff for the actual coalition $S\setminus\{i\}$, equal to
$$
 d_i(S)=1-m_j+m_{j+1}-c\,\mathbf1_{\{m_{j-1}=2\}} .
$$
If $S=\{i\}$ the expression is zero: no rival exercises at the original date, and the sure quit next date pays zero even if a rival joins. The one additional live date does not affect terminal evaluation. On perpetual play the truncated deviation earns zero by exercising alone at $K$. For each finite exit the truncation eventually agrees with the postponement. Consequently
$$
 \mathbb E[\mathbf1_{\{T<\infty,\ i\in S\}}d_i(S)]+\pi\ \le\ \alpha
 \qquad\text{for every }i. \tag{3}
$$

Let $W(S)$ be the sum of actual permanent prizes. For each nonempty coalition,
$$
 \begin{aligned}
 W(S)+\sum_{i\in S}d_i(S)
 &=\sum_j\left[(2-m_j)\left(-m_j+m_{j+1}-c\mathbf1_{\{m_{j-1}=2\}}\right)
  +m_j\left(1-m_j+m_{j+1}-c\mathbf1_{\{m_{j-1}=2\}}\right)\right]\\
 &=\sum_j\left(m_j-2c\mathbf1_{\{m_j=2\}}\right)\ \ge\ \kappa .
 \end{aligned} \tag{4}
$$
A singly represented role contributes 1 and a doubly represented role contributes $2(1-c)$. For the grand coalition every actual prize is zero, but each individual postponement earns $1-c$, in agreement with (4).

Since $\sum_i U_i=\mathbb E[\mathbf1_{\{T<\infty\}}W(S)]-M\pi$, summing (3) and applying (4) yields
$$
 \sum_i U_i\ge \kappa(1-\pi)-M\alpha
               \ge\kappa-(\kappa+M)\alpha . \tag{5}
$$
If the same profile approximates a specified vector $v$ coordinatewise to $\beta$ at every sufficiently large horizon, then $\sum_i v_i\ge\kappa-(\kappa+M)\alpha-M\beta$. Taking the uniform-equilibrium quantifiers, $\alpha,\beta\downarrow0$, proves the theorem. At the original table, a profile that both $\varepsilon$-approximates zero and has regret at most $\varepsilon$ for all sufficiently large horizons therefore requires $\varepsilon\ge\kappa/(\kappa+2M)$.

The bound is stable in the payoff arrays. Keep the state/action and termination rules fixed and perturb every live and permanent payoff by at most $\delta$. Each fixed finite-horizon evaluation changes by at most $\delta$, and its unilateral regret can increase by at most $2\delta$ when transferred back to the original table. Applying (5) to the transferred witnesses shows that every perturbed uniform Nash target $v'$ satisfies $\sum_i v'_i\ge\kappa-(2\kappa+3M)\delta$. The announced-horizon profiles above still earn within $\delta$ of zero with regret at most $2\delta$ in the perturbed game; exact finite-horizon indifference is asserted at the original table. This paper proof concerns a particular finite-horizon equilibrium payoff. It establishes neither a general counterexample to uniform Nash existence nor a classification of the game's remaining payoff fields. The [Lean replay](odd-role-welfare-verification.md) verifies identity (4) and its strictly positive coalition lower bound. The deviation coupling and equilibrium conclusions are paper proofs.
