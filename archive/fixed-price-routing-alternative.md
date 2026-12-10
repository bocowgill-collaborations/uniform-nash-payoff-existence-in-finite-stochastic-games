# An exact reachability test at fixed continuation prices

Let $S$ be a finite public state space and let $B$ be a set of implemented boundary states. An arrival at $b\in B$ without an alarm pays its specified vector $w(b)$ in the prefix test. Actual absorbers with their physical rewards are a special case. Write $m$ for physical minmax punishments, using the boundary continuation in the stopped game when appropriate. Fix bounded state prices $w(s)\ge m(s)$. At a live state and physical product $x$ put

$$
 C_s(x)=\|P_xw-w(s)\|_\infty+
  \sum_i \operatorname{Var}_{a_i\sim x_i}\big(P_{a_i,x_{-i}}w_i\big),
 \qquad
 D_s(x)=\max_{i,a_i}\big(P_{a_i,x_{-i}}m_i-w_i(s)\big)_+ .
$$

A start passes the fixed-price test if there exist honest, independently randomized public protocols with finite deterministic deadlines such that the chance of a live cutoff, the expected sum of $C$ before stopping, and the chance of ever prescribing $D>\delta_n$ all tend to zero for some $\delta_n\downarrow0$. Internal stopping at a live state counts as a cutoff. These protocols may depend on the entire history. The expected sum of local defects and the reward array are part of this test.

## State deletion and its dual

For $U\supseteq B$ say an edge from $s\in U\setminus B$ to $t\in U$ is admissible in $U$ if products $x_n$ exist with $p_n=P_{x_n}(t)>0$, $D_s(x_n)\to0$ and

$$
               [C_s(x_n)+P_{x_n}(S\setminus U)]/p_n\longrightarrow0.
$$

Starting with $U_0=S$, retain in $U_{k+1}$ just the boundaries and the states with a directed path to the boundary in the graph on $U_k$. The descending sets stabilize at $U_*$ within $|S|$ strict steps.

**Theorem.** $U_*$ is exactly the set of starts passing the fixed-price test. A single stationary product prescription for each accuracy works up to a finite deadline for all starts of $U_*$, stopping also at the first departure from $U_*$. There exists one bounded state potential $u:S\to[0,1]$, positive exactly outside $U_*$, and one $d>0$, such that

$$
                u(s)\le C_s(x)+P_xu
          \quad (s\notin B,\ D_s(x)\le d).
$$

This inequality certifies failure of arbitrary history-dependent protocols from any state at which the potential is positive.

**Construction on the surviving set.** In $U_*$ choose at every live state $s$ an admissible successor $t(s)$ one level closer to the boundary in graph distance. Fix a small $a>0$. Select a witnessing product at $s$ after choosing those at all strictly closer states. Let $q_{t(s)}$ be the product of the already-selected physical probabilities on its designated path to the boundary, equal to one when $t(s)\in B$. Choose $x(s)$ with $e_s=P_{x(s)}(t(s))>0$, $D_s(x(s))\le a$ and

$$
               C_s(x(s))+P_{x(s)}(S\setminus U_*)\le a e_s q_{t(s)} .
$$

From each visit to $s$, the chance of following its designated simple path to $B$ before a return to $s$ is at least $e_s q_{t(s)}$. For the process killed at $B$ or upon leaving $U_*$, its expected number of visits to $s$ from any start is at most the reciprocal, by successive returns. Summing the preceding inequality over expected visits at each state gives expected total cost plus chance of ever leaking outside $U_*$ at most $|S|a$. The killed process has finite expected duration. One common finite deadline gives additional cutoff probability at most $a$ from all the finitely many starts. This proves sufficiency and includes arbitrarily disparate scales among the selected local probabilities.

**Cut inequalities.** For a nonempty deleted layer $K_k=U_k\setminus U_{k+1}$ there is no admissible edge in $U_k$ from a member of $K_k$ to any member of $U_{k+1}$. Compactness of the finite index sets, or a direct sequential argument, gives a number $0<h_k\le1$ such that

$$
       h_kP_x(U_{k+1})\le C_s(x)+P_x(S\setminus U_k)
         \quad(s\in K_k,\ D_s(x)\le h_k).
$$

Indeed, failure at every $h_k=1/n$ would give a fixed source on a subsequence. Some fixed target $t\in U_{k+1}$ would receive at least $P_x(U_{k+1})/|S|$ along a further subsequence. The resulting ratios tend to zero, giving the forbidden edge. If the target set is empty the displayed inequality holds trivially.

Set $u=0$ on $U_*$. Set $0<u_0\le h_0$ on the first nonempty deleted layer, then successively choose positive

$$
        u_k\le \min\{h_k,\ u_{k-1}h_k/(1+h_k)\}.
$$

Earlier deleted states have potential at least $u_{k-1}$. Later states have nonnegative potential. At $s\in K_k$ the largest possible positive contribution to $u(s)-P_xu$ is $u_kP_x(U_{k+1})$. Earlier states subtract at least $(u_{k-1}-u_k)P_x(S\setminus U_k)$. The cut inequality and the choice of $u_k$ give $u(s)-P_xu\le C_s(x)$. At $k=0$ the earlier set is empty. Nonnegativity gives the same assertion when $u(s)=0$. The common threshold is $d=\min_k h_k$, with any positive choice if there were no deleted layers. Stop any finite protocol before its first product violating $D\le d$. Telescoping under its honest law gives

$$
     u(s)\le {\mathbb E}\sum C+
        \Pr(\text{live cutoff})+\Pr(\text{ever }D>d).
$$

This proves necessity without stationary behavior, precommitted route choices, or a bound on a deviator’s travel time. Over real algebraic data each edge predicate and every cut certificate are first-order in the real field. The probability-one path condition alone from an individual root would miss unwanted transitions into deleted states. The leakage term is needed in the graph on $U$.

## Physical implementation

Use the prescribed stationary honest protocol on $U_*$, with $B$ implemented and all other stops charged the physical minmax in the terminal comparison. At each played date publicly compute, for each own realized action, the conditional price change $G_i=P_{a_i,x_{-i}}w_i-w_i(s)$. Its predictable mean has magnitude bounded by $C_s(x)$. The centered action scores are martingale differences under honest play with total expected squared increments bounded by the total expected $C$. For any positive threshold $b$, the chance that a player's accumulated score crosses $b$ is bounded by $2{\mathbb E}\sum C/b+4{\mathbb E}\sum C/b^2$, by Markov and the martingale maximal inequality. Choose $b\downarrow0$ sufficiently slowly. Treat all scores' crossings and unsupported own actions as public alarms. Honest alarm probability then vanishes.

Against any player, expose that player's current action first for the mathematical comparison. If it is unsupported or makes its own cumulative score cross, use the true successor minmax at the very next step. Conditional on the past and the selected action its expected payoff is at most $w_i(s)+a$. This comparison is made before sampling the other players and next state. At a different player's triggering action or a routine live cutoff the continuation bound is at most the realized $w_i(s')$. A score alarm takes priority over a normal arrival at an implemented boundary, so it can charge the genuine physical punishment there. If boundaries are frozen unconditionally instead, value them at $w$ also in the cap test. At true absorbers the two conventions agree. The prefix telescopes with the cumulative score below $b$ before the first own trigger. The excess in the last conditional comparison is at most $a$. This proves the terminal regret bound since honest expected terminal payoff approaches $w_i(s)$ by the drift bound and rare cutoffs. Rare-timeout public attribution and physical punishments implement it against all unilateral deviations for all sufficiently long horizons. [Fixed-price action-score stopping](own-action-occupation.md) · [Timeout transfer](minmax-timeout.md)

## Why the route test does not characterize all physical Nash payoffs

At the only live state two players each have two waiting bits and the two numeric quitting actions 0,1. Two waiting actions stay live, with flow zero. Two matching numeric actions absorb at $(1,0)$ for 0 and $(0,1)$ for 1. Every other tuple absorbs at $(0,0)$. Prescribe fair independent waiting bits once, then prescribe that both players choose their bits' XOR as the numeric label. Every unilateral waiting bit leaves the XOR fair, and a first-date numerical action gives zero against a waiting opponent. On the next date a player can only forgo the promised outcome by mismatching it. This proves the uniform payoff $(1/2,1/2)$ and the finite prefix is exact in the terminal evaluation.

For a stationary product let $e>0$ be its total hazard and $p_j,q_j$ the two players' probabilities of numerical action $j$. At the stated state price, $C/e\to0$ would require both $p_0q_0/e\to1/2$ and $p_1q_1/e\to1/2$. By independence the crossed mass obeys

$$
   (p_0q_1+p_1q_0)/e
          \ge 2\sqrt{(p_0q_0/e)(p_1q_1/e)}\longrightarrow1 .
$$

The matched and crossed masses are disjoint and both lie in the exit event. Thus no sequence can satisfy the prerequisite. An admissible edge to any single absorber would imply that prerequisite because its probability is at most $e$. The strategic plan uses different actual continuation prices after two different public bit histories in the same physical state. This example distinguishes the fixed-state-price certificate from an obstruction to the existence of a payoff in FC #7957.

## A game in which every fixed state price fails

For Simon's four-player quitting game at $H=100$ an explicit positive constant exists in the following sense. Over all one-live-state price vectors $w\ge m$ in the physical payoff box, and all stationary products with positive hazard $e$, the infimum of $C_s(x)/e+D_s(x)$ is strictly positive. Thus every fixed state price fails the route test, even if a new price can be chosen at each accuracy. The physical game has a periodic uniform Nash payoff. [Verified periodic construction](simon-periodic-proof.md) · [Absence of a stationary approximate equilibrium](simon-stationary.md)

For completeness, the game is cyclically indexed by $i\in\mathbb Z/4$. A continuer earns $H$ if the opposite player quits, and zero otherwise. A quitter earns $-1$ if the successor also quits, $H-1$ when the successor waits and another player also quits, and 1 if alone. Perpetual continuation pays zero. All physical floors are nonnegative by always continuing. The proof below applies to every $H>3$ using the stationary exclusion at that $H$.

Suppose along a sequence that $C_s(x)/e+D_s(x)\to0$. Extract limiting prices $w$ and quit probabilities $p_i$. Because the mean drift equals $e$ times the difference between conditional honest terminal reward and the chosen live price, these two vectors approach each other.

If $e\to0$, extract $t_i=\lim p_i^{(n)}/e_n$, with $t_i\ge0$ and $\sum_i t_i=1$. Conditional collisions vanish by independence. The limiting payoff is $w_i=t_i+Ht_{i+2}$. The cap on quitting immediately gives $w_i\ge1$ for every $i$. The two own-action conditional expected prices tend to 1 on Quit and to $w_i$ on Continue. Hence the own-action variance divided by $e_n$ tends to $t_i(1-w_i)^2$, forcing $w_i=1$ for every positively weighted actor. Neither opposite pair can have both its $t$'s zero. If it has exactly one positive component, that component must equal one, leaving no mass for the other pair. Otherwise both opposite pairs are fully active, with both components in each pair equal to $1/(H+1)$ by the two payoff equations. Their total is $4/(H+1)<1$.

If the limiting hazard is positive, every supported own action pays exactly $w_i$ when survival carries price $w_i$. Every player's gain from quitting immediately is at most zero relative to this price, including for an unsupported quit. Any certain quitter $i$ would force the opposite player to wait. Indeed, waiting against that quitter gives $H$ irreversibly and is bounded by the cap, whereas joining pays at most $H-1$. The predecessor of $i$ must wait because quitting would pay $-1<w_{i-1}$. The successor of $i$ then earns zero from waiting and $H-1$ from quitting, and must quit surely by the cap and supported-action comparison. The initial certain quitter would now receive $-1<w_i$, a contradiction. Thus every Continue action is supported. At least two players have a positive limiting hazard, because with just $i$ active the successor's honest payoff is zero and its immediate quit earns at least one. Accordingly every player faces a rival with positive hazard. The equalities for supported actions and the quit inequalities give full Bellman optimality for this stationary product at $w$. Rivals force geometric absorption under any unilateral deviation. Iteration gives an exact stationary terminal equilibrium, contradicting the stationary exclusion. This proves strict positivity of the infimum.

On the other hand the registered construction uses finitely many public phases with varying continuation prices, giving an exact absorbing equilibrium in the corresponding finite public memory. For this game a universally valid fixed-price proof would therefore need at least the freedom to use public history in its prices.

**What every physical solution of Simon's game must do.** At $H=100$ there exist constants $\varepsilon_0,\gamma>0$ such that every terminal $\varepsilon_0$-Nash profile has a date $n$ satisfying all three conditions below. Write $V_n$ for the vector of honest conditional expected terminal payoffs after reaching a live date $n$.

1. The unconditional probability that at least three players quit together at $n$ is at least $\gamma$.
2. The unconditional chance that play remains live at $n+1$ is at least $\gamma$.
3. $\|V_n-V_{n+1}\|_\infty\ge\gamma$.

The [triple-date theorem](simon-absorption.md) supplies a constant $\alpha>0$ in the first condition at all sufficiently small regrets. Thus the honest survival to $n$ and the conditional probability of a rival quit at $n$ against each player are at least $\alpha$. All one-stage gains when continuing at the actual next-date price are bounded by $\varepsilon/\alpha$, by splicing the deviation into the root strategy. Every pre-price is at least $-\varepsilon/\alpha$ since always waiting earns at least zero. Positive survival at $n+1$ is uniformly bounded below at these dates as $\varepsilon\to0$. Otherwise along a subsequence some player $i$ quits with probability tending to one. By compactness in the [reached-date comparisons](simon-limit.md), its opposite partner must wait in the limit because waiting earns $H$ and quitting earns at most $H-1$. Its predecessor must wait in the limit because quitting earns $-1$ while its pre-price is nonnegative. These two zero hazards leave at most two potential quitters, contradicting the conditional triple mass at least $\alpha$.

There is also a direct bound on the required price change. Let $\kappa>0$ be the infimum stationary terminal regret and put $d=\|V_n-V_{n+1}\|_\infty$. Repeat the physical product used at $n$ forever. Replacing $V_{n+1}$ by $V_n$ in the honest one-stage recursion costs at most $d$. The repeated product's honest terminal payoff therefore differs from $V_n$ by at most $d/\alpha$, by iterating its stationary recursion. Each pure own action has expected next receipt, with continuation at $V_n$, at most $V_{n,i}+\varepsilon/\alpha+d$. Even an arbitrary unilateral deviation has probability at most $(1-\alpha)^k$ to survive $k$ such stages. Telescoping the preceding one-step comparison caps its gain over the new stationary honest payoff by $(\varepsilon/\alpha+2d)/\alpha$. Hence $2d\ge\alpha\kappa-\varepsilon/\alpha$. Choose $\varepsilon_0$ small and take the minimum of the three positive bounds for $\gamma$. For a uniform finite-horizon Nash profile its root terminal regret is at most its uniform tolerance by letting $N\to\infty$ for each fixed deviation. This gives the same conclusion for the physical FC witnesses.

All arguments here are on paper. No build or solver was run.
