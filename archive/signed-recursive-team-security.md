# Uniform Nash play with a stationary securing team in signed recursive games

Let a nonempty finite team have identical payoffs and let its single opponent have the negative of that payoff. The game has finitely many states and finite nonempty action sets. Actions are simultaneous and publicly observed, and the successor state is public. A live state pays zero. Absorbing states pay a scalar $r\in[-1,1]$ forever, of either sign. The team uses a product of individual behavioral strategies at every public history. Let $U_N(s,x,y)$ denote the team's expected average. Write $m(s)$ for the team's independent security level, equal to the negative of the opponent's uniform upper minmax for its own reward.

**Theorem.** The payoff $m(s)$ to each teammate and $-m(s)$ to its opponent is a uniform Nash equilibrium payoff. For each accuracy the team component can be a stationary product $x$, common to all initial states. This same $x$ uniformly secures $m$ from every public history. The singleton may condition on public history. The profile uses no public lottery and admits every unilateral behavioral deviation, including deviations chosen as a function of the horizon.

The project's [antagonistic-team theorem](antagonistic-team-uniform-payoffs.md) already gives the payoff conclusion, including for general live rewards, by taking the scalar independent-team security selector in the team-against-one case. The argument here is a different proof for signed recursive games. It retains a stationary securing team in the final profile and gives an explicit bound on time spent at histories with an adverse continuation estimate. The earlier [one-sign proof](team-single-minimizer.md) uses monotonicity, which fails for signed terminal payoffs.

## 1. Two one-step security inequalities

Let $L$ be the live state set. Attach $r$ to all terminal coordinates. For a product mixed action $x'$ of the team and a pure singleton action $b$, write $P_s(w;x',b)$ for the expectation of $w$ at the next state. Set
$$
 H_s(w)=\max_{x'\in\prod_i\Delta(A_i(s))}
             \min_{b\in B(s)}P_s(w;x',b),\quad s\in L.
$$
The maximum is attained and $H$ is nonexpansive for the sup norm. The discounted independent team security $v_\lambda$ satisfies $v_\lambda=(1-\lambda)H(v_\lambda)$ at live states and equals $r$ on absorption. This follows by taking the negative of the singleton's discounted upper minmax recursion. Equivalently, choose a maximizing product everywhere for the lower bound and, against any prescribed team behavior, respond to its current product everywhere for the reverse bound; iteration with discount $1-\lambda$ proves the recursion. Neyman's independent-opponent minmax theorem gives $v_\lambda\to m$, hence $H(m)=m$ on $L$. [Neyman, *Stochastic Games: Existence of the Minmax*, Theorem 1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

Fix $0<\kappa<1/8$. Choose $\lambda\in(0,1)$ so that $\omega=\|v_\lambda-m\|_\infty\le\kappa$, and $2\omega\le\kappa\min\{|m(s)|:s\in L,\ m(s)\ne0\}$ if this set is nonempty. Define
$$
 u(s)=
 \begin{cases}v_\lambda(s)-\kappa-\omega&m(s)>0,\\
                 (1-\kappa)m(s)-\kappa&m(s)\le0,\end{cases}
 \quad
 z(s)=
 \begin{cases}v_\lambda(s)+\kappa+\omega&m(s)<0,\\
                 (1-\kappa)m(s)+\kappa&m(s)\ge0.\end{cases}
$$
At absorbing states instead set $u=z=r$. Both vectors lie within $3\kappa$ of $m$. Everywhere $u$ dominates both $v_\lambda-\kappa-\omega$ and $(1-\kappa)m-\kappa$. At a positive live coordinate compare $m-\kappa-2\omega$ to $(1-\kappa)m-\kappa$. At a nonpositive live coordinate use $(1-\kappa)m\ge m\ge v_\lambda-\omega$. At a terminal coordinate use $|r|\le1$. Applying these comparisons with signs reversed shows that $z$ is bounded above by both $v_\lambda+\kappa+\omega$ and $(1-\kappa)m+\kappa$.

For $m(s)>0$ choose $x(s)$ attaining $H_s(v_\lambda)$. For all $b$,
$$
 P_s(u;x(s),b)\ge u(s)+\lambda v_\lambda(s)/(1-\lambda)>u(s).
$$
For $m(s)\le0$ choose $x(s)$ attaining $H_s(m)$. Then $P_s(u;x(s),b)\ge u(s)$ for all $b$. Consequently $u(S_t)$ is a bounded submartingale against every singleton strategy under the one stationary product $x$. Each live state where $u>0$ has strictly positive drift bounded below by a common positive constant, by finiteness. The expected number of visits to these states up to any date is bounded by the range of $u$ divided by that constant, by summing the conditional drifts. If there are no such states the number is zero. The actual stage reward equals $u$ after absorption and is at least $u-\|u\|_\infty{\bf1}_{\{S_t\in L,\ u>0\}}$ elsewhere. Hence for a finite $C_u$,
$$
         U_N(s,x,y')\ge u(s)-C_u/N                         \tag{1}
$$
for every $N,s,y'$, including continuations starting after any public history.

For each specified present product $x'$, at $m(s)<0$ choose a minimizer of $P_s(v_\lambda;x',b)$. This gives
$$
 P_s(z;x',b)\le z(s)+\lambda v_\lambda(s)/(1-\lambda)<z(s).
$$
At $m(s)\ge0$ choose a minimizer at $m$, giving $P_s(z;x',b)\le z(s)$. Let $C=\{s\in L:m(s)<0\}$. Choose $0<\delta<1$ so small that adding a uniform singleton tremble of weight $\delta$ at each state in $C$ retains at least half the preceding downward drift there. The untrembled strict margin $\min_{C}\lambda|v_\lambda(s)|/(1-\lambda)$ is positive if $C\ne\varnothing$, and the effect of a tremble is at most $\delta\,\mathrm{osc}(z)$. If $C=\varnothing$ no restriction is imposed. Call singleton behavior *admissible* here if every action at $s\in C$ is given probability at least $\delta/|B(s)|$. This temporary restriction applies to the constructed response, never to a physical deviator.

Against every specified team there is thus an admissible response making $z(S_t)$ a supermartingale with strictly negative drift at every live $z<0$, since such a state belongs to $C$. The same visit count with signs reversed gives a constant $C_z$, independent of that team or the initial state, such that for every team $x'$ there is an admissible $y'$ with $U_N(s,x',y')\le z(s)+C_z/N$ for every $N$. Write $e=4\kappa$. For all $N\ge N_0(\kappa)$, (1) secures $m(s)-e$, and the indicated response to any specified team holds it to $m(s)+e$.

## 2. One singleton response to every unilateral team deviation

Fix an initial state $s$ and $N\ge N_0$. In a finite test game, the row selects a teammate $i$ and its complete pure deviation plan $d_i$ through $N$; all teammates other than $i$ use the stationary $x$. A pure column prescribes a singleton's intended pure action at every public history. At each physical visit to $C$ replace this prescription with an independent uniform action with probability $\delta$. Columns are finite, and the test payoff is $U_N(s,d_i,x_{-i},y')$.

Fix any row distribution with index weights $\alpha_i$ and conditional mixed plans $d_i$. In the physical game independently switch member $i$ to its mixed plan with probability $t\alpha_i$ where $0<t\le1$. These are independent private coins. By perfect recall the resulting team is realization-equivalent to a behavioral product. Compared with a lottery putting weight $1-t$ on $x$ and $t\alpha_i$ on the sole switch of $i$, the total variation difference of the switch patterns is at most
$\sum_i t\alpha_i\sum_{k\ne i}t\alpha_k\le t^2$. Indeed the no-switch probability in the physical construction is at least $1-t$ and only the singleton-switch probabilities can be deficient. The expected payoff difference is at most $2t^2$, uniformly over responses.

The admissible response constructed in §1 for this team earns at most $m(s)+e$ for the team; it is a pure intended-action table plus the physical trembles. Under this same response $x$ earns at least $m(s)-e$. Thus the tester's mean is at most $m(s)+(2-t)e/t+2t$. Setting $t=\sqrt e$ and applying finite zero-sum minimax gives a mixed column with
$$
       U_N(s,d_i,x_{-i},y_N)\le m(s)+4\sqrt e              \tag{2}
$$
for every member and every deviation.

Here $y_N$ is an admissible physical behavioral policy. To convert the mixed column, condition its distribution of intended tables on the history using the likelihoods of the singleton's preceding actual actions in those tables. The other factors in a public path probability cancel since conditional on the past they are independent of the singleton's table. At zero singleton likelihood use any admissible action. Mixing current trembled distributions preserves their lower bounds. This construction works against every deviator simultaneously. Extension beyond stage $N$ can be chosen admissible everywhere.

## 3. Continuation bounds along a single response

Pass to $N\to\infty$ through one subsequence along which every behavioral coordinate of $y_N$ converges to $y$. Simultaneously extract limits $D_i(h)$ of the optimal expected remaining averages for member $i$ against $x_{-i},y_N$ from each feasible public pre-action history $h$ after the specified initial state. There are countably many bounded coordinates. Each fixed prefix has length eventually less than $N$; these remaining averages disregard its past stages. At a history ending in absorption set $D_i(h)=r$.

By (2), $D_i(s)\le m(s)+4\sqrt e$. At all histories including those that have zero probability under the prescription, $D_i(h)\ge m(s(h))-e$ by (1) applied to the remaining horizon, since $i$ can follow $x_i$. Against each pure action of member $i$ the finite Bellman best-response inequality holds. Its current stage weight tends to zero and its continuation weight tends to one. The successor set is finite, so taking limits gives
$$
       {\mathbb E}\,[D_i(h')\mid h,a_i,x_{-i},y]\le D_i(h).
$$
It follows that $D_i(h_t)\in[-1,1]$ is a supermartingale under every behavioral deviation of that member. The singleton $y$ is admissible by closedness.

## 4. Uniform escape from the negative-security states

Suppose $C\ne\varnothing$. Set $C_0=C$ and let $C_{j+1}$ consist of those $s\in C_j$ where some pure team tuple has its successor in $C_j$ with probability one for every singleton action. The stabilized set must be empty. Otherwise the associated statewise pure tuples keep play there forever against every singleton, securing zero from every state there, whereas $m<0$. In particular if $K=|C|$ then $C_K=\varnothing$. Give a state in $C$ rank $j$ if it first leaves at $C_j$, and give rank zero to all states outside $C$. At a positive-rank state, for each fixed team tuple some singleton action has a positive chance to reach a state of strictly lower rank.

Let $p_*>0$ be the minimum positive physical transition probability and $B_*=\max_s |B(s)|$ over live states. Conditional on any public history and then on the team's current tuple, the singleton's behavioral draw assigns probability at least $\delta/B_*$ to every action in $C$. Thus the probability to lower rank at one step is at least $\rho=\delta p_*/B_*$. This bound applies to arbitrary team deviations and to any admissible $y$. Repeated conditioning shows the chance of leaving $C$ in at most $K$ steps is at least $\rho^K$. At any stopping time starting in $C$, the conditional expectation of the number of consecutive stages spent there is consequently at most $L_*=K/\rho^K$, by the geometric tail in successive blocks. Set $L_*=0$ if $C$ is empty.

## 5. One profile for all sufficiently long horizons

Fix member $i$, an arbitrary deviation, and $0<d<1$. Along this play write $D_t=D_i(h_t)$. Cover the live stages where $D_t<-e-d$ by successive disjoint intervals: start at the first as-yet-uncovered such date, and end at the first later date with $D_t\ge-e$ or absorption. Exclude the ending date from the interval. All interim live stages are in $C$, since $m\ge0$ implies $D_t\ge-e$. Each interval has conditional mean duration at most $L_*$ given its start, by §4.

On each completed interval ending with $D_t\ge-e$ buy one unit of the process at its starting date and sell at its ending date; equivalently hold one unit at every increment within any interval, irrespective of how it will end. This is predictable for the transition from $t$ to $t+1$, so the expected cumulative gain through any deterministic date is at most zero. Each sale at a value at least $-e$ gains at least $d$. There can be at most one remaining holding (unfinished at the horizon or ending in absorption below $-e$); its loss is at most $2$. Thus the expected number of completed holdings gaining at least $d$ is at most $2/d$; for this count take only the specified sales at values at least $-e$. Through any finite horizon the expected number started is at most $1+2/d$. Summing conditional mean durations at the random starts now bounds the expected total count of live stages with $D_t<-e-d$ through any horizon by $L_*(1+2/d)$. These bounds hold uniformly over the deviator.

At a terminal state the physical reward equals $D_t$; at other dates it is at most $D_t+e+d+2\,{\bf1}_{\{S_t\in L,\ D_t<-e-d\}}$. The supermartingale inequality therefore gives
$$
 U_N(s,d_i,x_{-i},y)
 \le m(s)+4\sqrt e+e+d+\frac{2L_*(1+2/d)}{N}.             \tag{3}
$$
The same upper bound holds for the honest team. Against every singleton deviation (1) gives $U_N(s,x,y')\ge m(s)-e$ for $N\ge N_0$. It follows that each unilateral deviation gains at most $4\sqrt e+2e+d+2L_*(1+2/d)/N$. Honest payoffs are at least as close to their designated security payoffs. For any desired accuracy choose first $\kappa,d$ and then one threshold for all larger horizons. Use the response constructed for each recorded initial state and take the maximum of finitely many thresholds. The team component $x$ is the same at all starts. This establishes the stated quantifiers. Paying the absorbing reward already on the transition date changes each path's average by at most $1/N$, uniformly in all profiles. $\square$

**Verification and scope.** An independent reviewer reconstructed the two envelope inequalities, the conditional realization of the mixed singleton strategy, the negative-state rank bound and the uniform upcrossing estimate. Verification is on paper. The common team objective allows one scalar continuation estimate to bound every member's reward. Extending this step to independent payoff coordinates remains open, as does the unrestricted question in FC #7957.
