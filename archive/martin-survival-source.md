# A source of surviving occupations in the original stochastic game

Let $G$ be a finite game as in FC #7957. Work also in any reduced game obtained by replacing already solved states with absorbers bearing selected uniform payoffs. All minmax values below belong to the game after this replacement. Let $F$ denote the designated absorbers with constant payoffs $r(f)$, and $B=S\setminus F$. A solved state is one admitting the original, horizon-uniform Nash payoff from that public starting state. Take $|g_i|\le M$.

**Alternative.** At each accuracy $\eta>0$ there is a nonempty family of ordinary behavioral profiles defined by local Nash equilibria of the one-stage games below. If at arbitrarily small $\eta$ some such profile, started at some live history, has positive probability of avoiding $F$ forever, a nonempty subset of $B$ admits a common uniform Nash payoff from each of its states. The survival probabilities may tend to zero arbitrarily fast. Consequently, if the reduced game has no solved live state, there is $\eta_0>0$ such that every such profile for every $0<\eta<\eta_0$, from every live history, reaches $F$ almost surely. The construction uses an existence theorem for Martin functions.

## The honest prescription and its pathwise consequences

Let $f_i=\liminf_{N\to\infty}N^{-1}\sum_{t=1}^N g_i(S_t,A_t)$. This is a bounded Borel function and dropping finitely many stages leaves it unchanged. Its upper minmax against independently randomizing opponents, in the expectation-of-$f_i$ game after any history $h$, is the usual uniform upper minmax $m_i(s_h)$. Indeed, Neyman's (2) bounds even the expectation of the limsup against every response, and (4) gives against each fixed opponent profile a response whose expected liminf is at least $m_i(s_h)-\xi$, for any $\xi>0$. The physical state identifies the subgame for this prefix-independent payoff. [Neyman, §1.1 and Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf)

Fix $\eta>0$. For each player let $D_i$ be a minmax Martin function for $f_i$. Its value lies in $[m_i(s_h)-\eta,m_i(s_h)]$ at every history $h$. At every history prescribe any mixed Nash equilibrium $x(h)$ of the finite one-stage game with action payoff $\mathbb E[D_i(h,A,S')\mid h,A=a]$. The players randomize independently.

State-dependent finite actions cause no extra public randomization in this application of the fixed-action-set source. Use the union of each player's menus as an alphabet. A first joint move with a nonempty set $J$ of infeasible actors leads to an absorbing label which pays $-K$ to every member of $J$ and $K$ to every other player, with $K>M+\eta$. At legal histories the upper minmax for $f_i$ equals its original value. For the upper bound prescribe original minimizing opponents, always legal. Project any response to its legal-action conditional distribution on valid prefixes, using an arbitrary legal fallback when required. Couple the two plays until the first invalid move, at which the augmented deviator receives the minimum reward $-K$. For the lower bound, against given augmented opponents project each rival by the same rule and choose a legal near-best response against these projected opponents. Couple until a first illegal move by some rival, where player $i$ receives $K$. In both couplings, on disagreement the alternative original payoff lies in $[-M,M]$, so the claimed directions follow. This projection is done separately for each actor and respects product randomization. At a legal history an infeasible action for $i$ gives expected successor Martin function at most $-K$, even when another player also violates. A legal action gives at least $-M-\eta$ at a legal continuation and at least $K-\eta$ when a rival violates. Thus local Nash equilibria always use legal actions on all legal histories. Only their restrictions to the original histories occur below.

Let $h_t$ be the pre-action history and $\mathcal F_t$ its public sigma-field. Write $D_{i,t}=D_i(h_t)$, and define the nonnegative predictable increase
$$
d_i(h)=\mathbb E_x[D_i(h,A,S')\mid h]-D_i(h).
$$
It is nonnegative because a Nash payoff in the one-stage game dominates its upper minmax, which in turn dominates $D_i(h)$ by Martin property 2. Under the honest law $D_{i,t}$ is a bounded submartingale. Telescoping shows $\mathbb E\sum_t d_i(h_t)\le 2M+\eta$. Hence $d_i(h_t)\to0$ almost surely, and $D_{i,t}\to D_{i,\infty}$ almost surely. For every own action $a_i$, including unused ones, the one-stage Nash inequality and the uniform $\eta$ approximation to the successor minmax give
$$
\mathbb E_{a_i,x_{-i}}m_i(S')\le
     \mathbb E_x[D_i(h,A,S')\mid h]+\eta
     =D_i(h)+d_i(h)+\eta.                                      \tag{1}
$$
At all descendants the honest product earns at least the one-stage minmax in the $D$-game. Martin property 3 therefore implies $\mathbb E_x[f_i\mid\mathcal F_t]\ge D_{i,t}$. This conditional expectation converges almost surely to $f_i$. Thus $D_{i,\infty}\le f_i$ almost surely for every player. [Flesch and Solan, *Stochastic Games with General Payoff Functions*, arXiv v1, Theorems 3.1 and 4.4](https://arxiv.org/pdf/2208.12096)

These claims also hold when play starts with any fixed legal history, using the restriction of the prescriptions and Martin functions to its continuation. The finitely many initial physical stages omitted or prepended leave $f$ unchanged.

On a typical trajectory avoiding $F$ forever, let $C\subseteq B$ be the states visited infinitely often. Choose any weak cluster point $\mu$ of the empirical state-product occupations, and set $b_i=\int g_i(s,x)\,d\mu$. The conditional mean reward $g_i(s_t,x_t)$ differs from realized reward by a bounded martingale difference. The same observation for successor-state indicators gives balanced state flow for $\mu$. Thus $b_i$ is a subsequential limit of physical averages and $b_i\ge f_i$ simultaneously for all $i$. By (1) and continuity of the unilateral cap, **every** cluster prescription at every state of $C$, including states of zero mass under $\mu$, has all its unilateral successor-minmax caps at most $b_i+\eta$. The probability-one recurrence event needed for the [closed-product bridge theorem](survival-occupation-bridges.md) can be intersected with these probability-one events before choosing a surviving trajectory. If survival has positive probability a trajectory in this intersection exists.

The bridge theorem gives from all states of $C$ one profile per extra slack, with common honest payoff close to $b$ and regret bounded by $\eta$ plus that slack for every sufficiently large horizon. For a sequence $\eta_n\downarrow0$, the finite number of possibilities for the nonempty recurrent set allows selection of a single $C$; compactness then gives a subsequence with $b_n\to b^*$. Given any target accuracy, choose one member of this sequence with its bridge tolerance and target distance sufficiently small. Its threshold works for every larger horizon, all states in $C$, and every unilateral deviation. This proves the alternative. Starting histories may vary with $n$, and the resulting equilibrium is from the recurrent states, which may differ from their starting states.

## A sufficient condition in the absorbing branch

Suppose a family of honest local-Nash prescriptions as above, indexed by $n$ with $\eta_n\downarrow0$, starts at live histories $h_n$ and reaches $F$ almost surely in each instance. Write $\tau=\inf\{t\ge1:S_t\in F\}$ and
$$
 A_i=\sum_{1\le t<\tau}d_i(h_t),\qquad a_i=\mathbb E A_i .
$$
The starting history is treated as date one. At an absorber $r_i(S_\tau)-\eta\le D_{i,\tau}\le r_i(S_\tau)$. Bounded stopped convergence for $D$, monotone convergence for the nonnegative drift, and telescoping give
$$
 D_i(h_n)+a_i\ \le\ \mathbb E r_i(S_\tau)\
                   \le\ D_i(h_n)+a_i+\eta_n .                       \tag{2}
$$
If there are $\beta_n\downarrow0$ with
$$
  \Pr\{\exists i:\ A_i>a_i+\beta_n\}\longrightarrow0,               \tag{3}
$$
some live state occurring among the $s_{h_n}$ has a genuine uniform payoff. The hypothesis includes the case $\sum_i a_i\to0$, by Markov's inequality.

To prove this, stop before playing any live stage whose already known $d_i(h_t)$ would put some player's cumulative drift above $a_i+\beta_n$. Also stop at a finite live cutoff so late that its honest probability tends to zero, and stop on reaching $F$. The total honest probability $q_n$ of stopping while live tends to zero. In the resulting finite tree pay $r$ at absorption and $m$ at any live stop. On coupled honest paths the finite payoff agrees with the original terminal payoff except on probability $q_n$. By (2) its expected coordinate is at least $D_i(h_n)+a_i-2Mq_n$. At every played stage under any unilateral deviation the expected increment of $D_i$, conditional on the past, is at most $d_i(h_t)$ by the local Nash inequality. The decision to play that stage is already known before its actions, and the pathwise sum of these upper bounds is at most $a_i+\beta_n$. Thus under any deviation the expected value of $D_i$ at the stop is at most $D_i(h_n)+a_i+\beta_n$. Both types of terminal reward in the tree are at most $D_i+\eta_n$ there. Every deviator's finite-tree gain is bounded by $\beta_n+\eta_n+2Mq_n$.

The [finite-prefix transfer](minmax-timeout.md) applies to this bounded stopping tree: one may freeze any early live-stop label until the common tree depth, or use the same rare-event identification on the stopping prefixes directly. On actual live alarms, punish the identified player starting at the real state when the alarm was called. False identification under any unilateral deviation has probability tending to zero. After the fixed finite prefix, its bounded duration costs $O(T_n/N)$ at horizon $N$. A convergent subsequence of the finite honest vectors at one recurring starting state therefore yields a uniform payoff. The prerequisite is small honest alarm probability; deviations that deliberately cause an early alarm are included.

Consequently, in a reduced game without a solved live state, there are $\kappa>0$ and $\eta_1>0$ such that every local-Nash Martin prescription for $0<\eta<\eta_1$, starting at every live history, reaches an absorber almost surely and satisfies
$$
       \Pr\{\exists i:\ A_i>\mathbb E A_i+\kappa\}\ \ge\ \kappa .
$$
Otherwise a sequence with $\eta<1/n$, thresholds $1/n$, and failure probability below $1/n$ would satisfy (3).

**A geometric obstruction to counterexamples.** No connectivity assumption is needed. In a reduced game with no solved live state, for each live state $s$ there is a probability law on physically reachable absorbing labels whose mean $u$ satisfies $u\ge m(s)$ and $\sum_i(u_i-m_i(s))>0$. The law is a subsequential limit of honest absorption laws of actual independent behavioral Martin prescriptions started at $s$. Indeed, $\Pr(\exists i:A_i>a_i+\kappa)\ge\kappa$ implies $\sum_i a_i\ge\kappa^2$ by Markov's inequality. From (2) the mean terminal payoffs exceed $m_i(s)-\eta$ for all $i$, and their total exceeds $\sum_i m_i(s)+\kappa^2-|I|\eta$. Take any sequence $\eta\downarrow0$, choose a source for each term, and select a convergent subsequence of the finite endpoint laws.

Thus, if at even one live state $s$ the reachable terminal hull contains no payoff weakly above $m(s)$ with at least one strict coordinate, some live state in the reduced game has an original uniform payoff. In particular a strictly positive weight vector $\lambda$ satisfying $\lambda\cdot r(f)\le\lambda\cdot m(s)$ at all reachable absorbers suffices. The state obtained on the survival branch may lie downstream of $s$. In a game with one live state the test solves that state. More generally any solution found in a reduced game lifts by starting the selected continuation on first entry to each collapsed state. [Lifting lemma](full-game-obstruction.md)

For a boundary check, two players can permit or veto a project. Both permissions give probability $1/2$ of absorption at $(1,1)$. Every other transition returns to the live state, with all live-stage rewards zero. The two minmax values are zero, and $D_i=m_i$ on all histories is a Martin function: the one-stage minmax is zero at the live state, all path payoffs are nonnegative, and absorber payoffs are constant. Both players permitting is a valid one-stage selection. Its cumulative drift is $A_i=L/2$, where $L$ is geometric with parameter $1/2$, so $\Pr(A_i>\mathbb EA_i+1/4)=1/4$ from every live history. This selection is an original uniform solution since honest payoffs tend to $(1,1)$ and no deviator can earn more than 1. Positive drift dispersion tests the particular implementation criterion and, by itself, cannot establish nonexistence. The full question remains open.
