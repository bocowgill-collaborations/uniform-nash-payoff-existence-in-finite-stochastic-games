# What a strict recursive minmax gap implies

Let $F$ consist of permanent states with fixed payoffs, including states previously replaced by attained uniform equilibrium payoffs. The *recursive comparison* retains the public states, independent behavioral actions, transitions and payoffs at $F$, and pays zero at every live stage. A move into an absorber pays its permanent reward beginning at the next stage. Write $m_i,u_i$ for the physical and recursive independent-opponent upper minmax values. A solved state admits a uniform Nash equilibrium payoff from that initial state, with one profile for all sufficiently large horizons at each accuracy.

## A closed occupation for the player with a gap

Suppose $\Delta=\max_s(m_i(s)-u_i(s))>0$ for some player $i$. Write $E$ for the maximizing states. These are live, since the values agree at $F$. There exist a stationary product, a nonempty closed recurrent class $K\subseteq E$, and an invariant occupation on $K$ with physical payoff $b_i$ satisfying, at every $s\in K$,

$$
 b_i\ge m_i(s)\ge \max_{a_i}P_{a_i,y_{-i}(s)}m_i(s).
$$

Here $P_{a_i,y_{-i}(s)}f(s)$ denotes expected successor $f$. The rival product $y_{-i}(s)$ minimizes the recursive successor comparison. The conclusion covers this player's incentives.

**Proof.** Both values satisfy the limiting Bellman equation $v(s)=\min_y\max_{a_i}P_{a_i,y}v(s)$ by convergence of their normalized discounted minmax values. At each $s\in E$, fix a minimizing rival product $y$ for $u_i$. Let $\kappa>0$ be the smallest difference between $\Delta$ and the gap outside $E$, taking $\kappa=1$ if that complement is empty. For every action,

$$
 P_{a_i,y}m_i(s)
 \le P_{a_i,y}u_i(s)+\Delta-\kappa P_{a_i,y}(E^c\mid s)
 \le m_i(s)-\kappa P_{a_i,y}(E^c\mid s).
$$

Some action attains $m_i(s)$ by the physical Bellman equation. It stays in $E$ with certainty. [Neyman, §3 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

Against these fixed rivals, give player $i$ its physical flows on $E$ and freeze the subsequent reward at $m_i(z)$ on first exit to $z$. In this finite control problem, temporarily using the physical discounted minmax $m_i^\lambda(z)$ on exit makes $m_i^\lambda$ on $E$ a Bellman subsolution. Fixing $y$ can only increase the maximum response relative to the minimum over rival products. Replacing the boundary by $m_i$ changes each discounted return by at most $\|m_i^\lambda-m_i\|_\infty$. Choose a deterministic stationary discounted optimal policy that recurs along a sequence $\lambda\downarrow0$. It exists by finite discounted control and finiteness of the set of such policies. Its limiting average payoff from each start in $E$ is at least $m_i(s)$, since Abel and Cesàro means of a finite stationary Markov chain have the same limit.

The displayed drift inequality applied until exit bounds the expected level $m_i$ at time $t$, frozen at exit, by $m_i(s)-\kappa\Pr(\text{exit by }t)$. On a live recurrent class $K$, invariance of its positive stationary distribution forces equality in the superharmonic comparison throughout $K$, so $m_i$ is constant there. Letting $t$ tend to infinity gives the same bound on the mixture of exit levels and recurrent-class levels. If exit has probability one, this contradicts the average-payoff lower bound. Otherwise, if every reached live recurrent class paid strictly below its level, replacing these levels by the actual class means would also give a strict contradiction. At least one reached class has $b_i\ge m_i(K)$.

For example, consider one live state where only player 2 acts. Stay keeps the state and pays $(1,1)$. Exit leads to permanent $(2,2)$, with any bounded reward on the exit date. Player 1 has $m_1=1,\ u_1=0$. Its unique recursive minimizing rival action is Stay. The resulting live occupation pays player 2 one, while its Exit successor floor is two. The physical state is solved by Exit.

## A strict gap can be introduced at every unsolved live state

Every reduced game can be embedded in a game with positive terminal rewards, preserving solvability at each original live root. Two added players have physical minmax $4$ and recursive minmax $4-p^*(s)$, where $p^*(s)$ is the maximum probability under joint control of avoiding the original $F$ forever from $s$.

**Construction.** Normalize all original players' physical rewards, including those at $F$, to $[1,2]$ by positive affine maps. At every live state two new players independently choose Wait or Quit. On this stage the original players receive their normalized rewards, and the new players receive $4$, including on a Quit. Two Waits use the original transition. A Quit leads to a new permanent state where all original players get $3$. A sole quitter gets $3$ and the other guardian gets $5$. On a simultaneous Quit their ordered payoffs are $(5,3)$. At an original absorber both guardians receive $4$. In the recursive comparison all live stage rewards, including the date of a Quit, become zero.

Prescribing Wait forever extends any original witness. Each guardian guarantees $4$ by waiting, and against a rival who waits forever its best payoff is $4$. For extraction let $T$ be the first Quit date. A guardian simulates its prescribed actions until its first intended Quit before any earlier exit, then waits forever. This is a behavioral deviation by perfect recall. On a sole first Quit its gain per subsequent date is at least one. On a simultaneous first Quit one guardian's gain is zero and the other's is two. Summing the two regret bounds gives $\mathbb E[(N-T)_+/N]\le 2\eta$ in a fixed uniform witness of regret $\eta$ for all large $N$, with zero contribution on never quitting. The lifetime probability of Quit is at most $2\eta$. Restrict the original players' strategies to the public histories with both guardians always waiting. Coupling up to first Quit changes each honest average by at most $4\eta$. Any original unilateral deviation lifts with weakly higher payoff, since after a guardian Quit it receives $3$ in place of rewards at most $2$. The original regret is at most $5\eta$, and the honest payoffs approximate the old-player coordinates of the extension target. This holds separately at each original root. [Guardian reduction and behavioral coupling](binding-pair-universal-extension.md)

To compute either guardian's recursive floor, let $q_T(s)$ be the greatest probability of avoiding $F$ during the first $T$ transitions under joint control. Then $q_T(s)\downarrow p^*(s)$, attained by a pure policy. Extract a pointwise convergent subsequence of pure finite-horizon maximizers on the countable history tree. Every fixed finite survival probability is continuous and dominates the longer-horizon probabilities on this subsequence. For the upper bound prescribe a maximizing ordinary policy and rival Wait forever. Couple any guardian response to that ordinary path until it quits. On paths that would survive forever the response earns at most $3$, and on the others it earns at most $4$.

For the lower bound wait for $T$ dates, then quit if still live. Any earlier rival Quit pays $5$, any earlier old absorption pays $4$, and one's own Quit pays at least $3$. The probability of neither exit before the scheduled Quit is at most $q_T(s)$. Extend the old players' prescriptions along all-Wait histories, and expose the rival's Quit draws up to its first such move. Missing the first $T+1$ stages of the permanent reward costs at most $5(T+1)/N$ in the average. Taking $N$ and then $T$ to infinity gives $4-p^*(s)$.

If $p^*(s)=0$, the original root is solved. At deadline $T$ take a Nash equilibrium of the finite game paying the old terminal reward if reached by $T$, and any fixed bounded fallback otherwise. Its strategies can be realized behaviorally by perfect recall. The probability of using the fallback is at most $q_T(s)$ under every profile, including deviations. With arbitrary continuations the finite and physical average payoffs differ by $O(q_T(s)+T/N)$ uniformly. Take $T\to\infty$ along a convergent subsequence of honest terminal payoffs, then choose one deadline per accuracy. Hence every unsolved live root has $p^*(s)>0$. The embedding gives a strict gap at every live state of a putative reduced counterexample while preserving the absence of a solved live state. Extracting a new solved live state from an arbitrary strict gap would resolve FC #7957 by collapsing already solved states. [Statewise reduction](recursive-survival-transfer.md)

These are paper proofs. The occupation's remaining players may have profitable deviations. No Lean or numerical computation was used here.
