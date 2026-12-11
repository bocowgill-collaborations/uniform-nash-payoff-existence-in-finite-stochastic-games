# Simultaneous selection for successor minmaxs and residual incentives

Fix a state $s$ in a finite stochastic game and partition the players into a nonempty protected set $B$ and residual players $R$. Write $m_i$ for the independent upper minmax, $w_i>0$ for weights on $B$, and $W$ for the cooperative optimal mean of $\sum_{i\in B}w_i g_i$. Assume $W(s)=\sum_{i\in B}w_i m_i(s)$. Write $h_i(a)=P_{s,a}m_i$ for the expected successor minmax at a joint move. Give each residual player $r$ an arbitrary real one-stage payoff table $b_r(a)$.

**Lemma.** There is a product of mixed actions $x$ such that:

1. For each $i\in B$, $h_i(x)=m_i(s)$ and $h_i(d_i,x_{-i})\le m_i(s)$ for every pure $d_i$.
2. For each $r\in R$, $i\in B$ and pure $d_r$, $h_i(d_r,x_{-r})=m_i(s)$.
3. Every residual player best responds in the supplied table: $b_r(d_r,x_{-r})\le b_r(x)$.

All successors of $x$, or of any such unilateral residual replacement, satisfy the same tight cooperative equality. If the residual mixed actions are specified in advance one can hold them fixed and obtain 1 and 2.

**Proof.** The limiting independent upper Bellman equation is $m_i(s)=\min_{y_{-i}\text{ product}}\max_{a_i} h_i(a_i,y_{-i})$. It follows by passing to the limit in the discounted equation. Also $W(z)\ge\sum_i w_i m_i(z)$ at every $z$, by finite-horizon Nash and cooperative comparison. Thus $\sum_i w_i h_i(a)\le P_{s,a}W\le W(s)$ for every $a$. [Neyman, §1.1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

Introduce a finite auxiliary game. There is an honest residual agent for each $r$, choosing a mixed action to maximize $b_r$ on the honest tuple. For every arm $\theta=(r,j,\pm)$, with $j\in B$, a separate tester chooses a replacement action for $r$ to maximize or minimize $h_j$; in that arm the other players keep their honest actions. Let $u_i^\theta$ denote $i$'s expected $h_i$ there, and use $\theta=0$ for the honest tuple. For $0<\delta<1$, give protected $i$ utility
\[
 U_i=\min_\theta[(1-\delta)u_i^0+\delta u_i^\theta].
\]
The auxiliary game has an equilibrium by Kakutani: payoffs are continuous, concave in each actor's own mixed action, and the mixed strategy spaces are finite simplices.

Against fixed choices of all other actors, $i$ can secure $U_i\ge m_i(s)-O(\delta^2)$. To prove this, let $\rho$ be any probability on the arms. The distribution placing mass $1-\delta$ on the honest tuple and selecting an arm from $\rho$ otherwise differs by $O(\delta^2)$ in total variation from a physical product of the opponents' mixed actions. Indeed, have each residual $r$ independently select a tester of its own with probability $\delta\rho_\theta$ for each such arm, using its honest action otherwise. The probability of two or more selections is $O(\delta^2)$, the discrepancy in each singleton probability is $O(\delta^2)$, and the same holds for the no-selection probability. Honest protected rivals use their unchanged independent marginals. The bound is uniform in the actions and in $\rho$. The original Bellman equation supplies a pure response giving at least $m_i(s)$ against the approximating product. Finite minimax between $i$ and the arm selector now gives one mixed response working for every $\theta$.

At auxiliary equilibrium the same lower bound holds for every protected player and every contaminated arm. In each such arm the cooperative bound gives $\sum_i w_i[(1-\delta)u_i^0+\delta u_i^\theta]\le W(s)=\sum_i w_i m_i(s)$. Positivity of all the weights forces each contaminated coordinate to equal $m_i(s)+O(\delta^2)$. The honest arm gives $u_i^0=m_i(s)+O(\delta^2)$. Subtracting yields $u_i^\theta=m_i(s)+O(\delta)$ for every individual test. The maximizing and minimizing testers consequently bound every unilateral residual replacement.

Take a convergent subsequence of the honest products as $\delta\downarrow0$. Since $U_i$ differs uniformly from $u_i^0$ by $O(\delta)$, protected best replies give 1 at the limit. Extremal tests and continuity give 2. Honest residual agents already best respond for $b_r$ at each $\delta$, giving 3. To keep specified residual moves instead, omit the honest agents' optimizations. Finally, in the honest law and under each residual replacement, $\sum_i w_i\mathbb E m_i(S')=W(s)\ge\mathbb E W(S')$. The reverse inequality holds pointwise at every successor. Equality forces every supported successor to be tight.

This proves a one-stage result. Iteration preserves the expected protected minmaxs under residual deviations, but a recurrent class can still pay its protectors less than those minmaxs on its actual stage rewards. No long-horizon incentive estimate follows from these successor comparisons alone. The auxiliary arms prove existence of a physical product; the actual prescription needs no auxiliary type, randomization device, or signal.
