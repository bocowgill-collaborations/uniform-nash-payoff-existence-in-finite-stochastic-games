# Uniform equilibrium with individual rights to stall

## Statement

Consider a finite stochastic game with simultaneous moves, public states and actions, independent behavioral randomization, and permanent absorbing prize states. Absolute values of stage payoffs and permanent prizes are bounded by $M$. At each live state $s$, each player $i$ may have a subset $B_i(s)$ of stall actions. If any player selects a stall action, the state stays at $s$ and the stage payoff vector is $c(s)$, whatever the other actions. Transitions and payoffs on tuples without a stall are arbitrary. Assume the joint controller who chooses among the tuples without a stall reaches a prize almost surely under every policy in the reduced game. States at which some player's entire menu consists of stalls can first be treated as permanent $c(s)$ states.

**Theorem.** There is a single finite-memory independent behavioral profile $x$ and a vector $V$ such that at every initial state $s$, for every player $i$, every horizon $N\ge1$ and every unilateral behavioral deviation $\tau_i$,
$$
 |\gamma_i^N(s,x)-V_i(s)|\le 2M H(s)/N,
 \qquad
 \gamma_i^N(s,\tau_i,x_{-i})\le V_i(s)+2M H(s)/N .
$$
Here $H(s)$ is the maximum expected number of decisions before absorption by the reduced joint controller and $H=0$ on permanent states. In particular regret is at most $4M\max_s H(s)/N$. This covers multiple stall holders at a state, different holders in different states, and stochastic transitions among live states on ordinary decisions.

## Uniform properness and a virtual equilibrium

For completeness, let $U_0$ be all live states and inductively $U_{k+1}$ be those live states with some ordinary tuple supported on $U_k$. This decreasing sequence stabilizes. A nonempty limit would allow a stationary joint policy to stay live forever there, so $U_L$ is empty for some finite $L$. Finite-horizon dynamic programming gives maximum survival probabilities over $L$ steps strictly below one at every live state, because a state has maximum survival probability one exactly when it belongs to $U_L$. Iterating the common bound gives a geometric tail. Thus $H$ is finite and $H(s)\ge1+\sum_{s'}P(s'\mid s,a)H(s')$ for each ordinary tuple $a$, by concatenating actions with near-optimal continuation policies.

Form a virtual finite game by paying a permanent prize $c(s)$ immediately whenever anybody stalls. At all other steps retain the transition kernel. Use the expected eventual prize as the virtual criterion. Conditional on play up to its first virtual termination, the $H$ potential decreases by at least one in expectation on each ordinary date. The expected number of ordinary dates before termination is bounded by $H(s)$ under every strategy. There is at most one additional stall date, so expected virtual duration is bounded uniformly under all profiles.

Take stationary discounted equilibria for discount factors approaching one, with zero flows at live states and permanent flows equal to terminal prizes. Such equilibria exist for every finite discounted stochastic game. For every policy profile, the difference between its discounted evaluation and its expected permanent prize tends uniformly to zero by the common duration bound and $1-\beta^t\le t(1-\beta)$. Take a convergent subsequence of the stationary profiles. Expected prize is continuous in the stationary profile: truncate the process after $k$ dates, use continuity of the finite tree probability and the common $O(1/k)$ tail, then let $k$ grow. The same argument works with an arbitrary fixed deviator, since its behavior at each history of the finite tree is fixed. It follows that the limit stationary profile $z$ is a Nash equilibrium for the expected permanent prize in every state. Denote its expected prize by $V$. In particular, for each pure action of $i$, using it for one date and then following $z_i$ prices the expected next virtual state at most $V_i(s)$ against $z_{-i}(s)$. Whenever $B_i(s)$ is nonempty, $V_i(s)\ge c_i(s)$.

The external input is A. M. Fink's stationary discounted equilibrium theorem. [Fink, 1964](https://doi.org/10.32917/hmj/1206139508).

## Implementation with public memory

Begin with an empty set of locked players. At state $s$, each unlocked player draws from $z_i(s)$ independently. Each locked player selects a fixed stall action there. After a stall date, set the next locks equal to the players who actually selected stall actions on that date. After an ordinary date, clear the locks. An honest player who ever stalls is locked forever at the same state, even if any other player changes their actions.

Under honest play the physical and virtual games coincide through the first stall or true absorption. All physical payoffs on and after a first stall equal that virtual prize. Each earlier ordinary date can differ from the final prize by at most $2M$. The expected number of ordinary dates before virtual termination is at most $H(s)$, so the first displayed inequality follows. This argument also covers horizons that end before the first prize.

Fix an arbitrary unilateral behavioral deviation by $i$. For the analysis only, treat the first stall by any rival as a permanent prize at $c(s)$, since that rival is honest and will keep stalling. Let $Y_t$ be $V_i(s_t)$ before the first rival stall or true absorption, and the permanent prize thereafter, with $Y_1=V_i(s)$. This is a bounded supermartingale. Before the first rival stall, all rivals are unlocked and draw independently from $z_{-i}(s_t)$. If $i$ selects an ordinary action, the conditional expected next price equals the value of the one-date virtual probe, even when a rival stalls. If $i$ stalls, the next price is either $c_i(s_t)$ on a rival stall or $V_i(s_t)$ on a lone stall, each weakly below the current price. Conditioning on the deviator's actual randomization and then averaging proves the assertion at all histories. True absorption and previously permanent prices are immediate.

On each stall date the deviator's stage payoff is at most $Y_{t+1}$. At a perpetual prize the payoff equals the price. On each outstanding ordinary date before any permanent prize the payoff is at most $Y_{t+1}+2M$. Apply the reduced-game potential $H$ to the outstanding process, setting it to zero at the first rival stall or true absorption. Its conditional drift is at most minus the conditional probability of an outstanding ordinary date, by the ordinary-tuple inequality; a lone stall leaves it fixed. Thus the expected total outstanding ordinary dates through any horizon is at most $H(s)$. Summing the payoff inequalities and $\mathbb E Y_{t+1}\le V_i(s)$ proves the second displayed inequality.

## Boundary of the reduction

Joint waiting need not be a stall that any individual can enforce. In the following two-player zero-sum game the live flow at (Wait,Wait) is zero and the game remains live. Any other tuple absorbs immediately. Player 1 receives one for a solo quit by either player and zero for a joint quit; player 2 receives its negative. Artificially replacing (Wait,Wait) by a permanent zero prize gives the one-shot matrix with diagonal zero and off-diagonal one. Its value for player 1 is $1/2$.

In the physical game, player 1 quits with fixed independent probability $p\in(0,1)$ each live date. Against any behavioral opponent, the probability of a simultaneous quit is $p$ times the probability that player 2 quits on a reached date, hence at most $p$. The expected number of dates through first absorption is at most $1/p$. At horizon $N$ the guaranteed average is at least $1-p-1/(pN)$. All payoffs are at most one, so the uniform value is one. In particular a physical uniform Nash payoff cannot give player 1 one half. The individual veto condition is used precisely when a rival's lock turns a temporary physical wait into a permanent prize.

## Scope and review

A second researcher reconstructed the supermartingale, the ordinary-date potential and the explicit horizon estimate from the theorem statement. This is a paper theorem. Priority and a Lean formalization remain unchecked. In an arbitrary finite game, a live component may have no individual right to hold a prize, and ordinary decisions may remain inside it forever. The present reduction supplies an existence leaf of the proof tree conditional on the specified exit and stall structure.
