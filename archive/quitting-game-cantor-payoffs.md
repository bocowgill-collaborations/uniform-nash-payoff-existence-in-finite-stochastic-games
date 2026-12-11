# A quitting game whose uniform Nash payoff set is a Cantor set

December 10, 2026. This is a paper theorem in the finite stochastic game of Formal Conjectures #7957. There is one live state, public actions, deterministic transitions and independent behavioral randomization.

**Theorem.** An eight-player ordinary quitting game with integer receipts has the following complete set of uniform Nash payoffs from its live state. Player $D$ receives the last coordinate.

$$
\left\{(0,0,0,0,0,0,0,x):x=\tfrac59\sum_{k=0}^\infty(4/9)^k b_k,\quad b_k\in\{0,1\}\right\}.
$$

Every absorbing initial state has its prescribed permanent payoff. Consequently the full state-indexed payoff set is an affine copy of the same Cantor set.

## The game

Four ordinary players form the pairs $P_0=\{1,2\}$ and $P_1=\{3,4\}$. The other four are a banker $B$, two guards $U,V$, and the last player $D$. Every live move is quit or wait. All wait yields zero stage payoffs and returns to the live state. A nonempty quitting coalition $J$ yields the following permanent receipts, beginning on the quitting date.

* If $J$ contains only ordinary players, each member receives $1$ when $|J|=1$ and $-2$ when $|J|\ge2$. Every nonmember among the four receives zero. The banker receives minus the sum of the four ordinary receipts. Player $D$ receives one if $J\subseteq P_1$ and zero otherwise.
* If any special player $B,U,V,D$ quits, all four ordinary players, the banker and $D$ receive zero.
* For every coalition, apply the following separate guard rules. Guard $U$ receives $-1$ if she waits and either a member of $\{V,B,D\}$ quits or the coalition meets both ordinary pairs. Guard $V$ receives $-1$ if he waits and $U$ quits. All other guard receipts are zero.

After absorption, actions have no influence on payoffs or transitions. Perpetual waiting pays zero. No player sees anyone else's move before choosing.

## What the regret inequalities force

Take a sequence of witnesses for a specified uniform payoff with errors $\eta\downarrow0$. For each fixed profile and each fixed unilateral deviation, bounded convergence takes the expected average payoffs to the terminal expected receipts, counting perpetual waiting as zero. Thus every witness has terminal regret at most $\eta$ against every behavioral deviation, and its terminal expected receipt converges to the specified payoff. This direction only passes to the limit separately for each deviation.

At a live date $d$, all previous actions have been waits. Let $S_d$ be its honest reaching probability, $V_i(d)$ its conditional honest terminal payoff and $p_i(d)$ player $i$'s conditional quitting probability. Use zero for $S_d V_i(d)$ at an unreachable date. The four ordinary players each secure zero by always waiting. The banker and either guard each secure zero by quitting immediately. Splicing the corresponding policy at date $d$ proves $S_dV_i(d)\ge-\eta$ for every one of these seven players. The receipts of the four ordinary players and the banker sum identically to zero, so for each of these five players

$$
-\eta\le S_dV_i(d)\le4\eta .
$$

Both guard receipts are nonpositive. In particular each guard's overall probability of a penalized event is at most $\eta$.

Pass to a diagonal subsequence on which all eight probabilities converge at each fixed date. Reaching probabilities, and probabilities of any first termination by a fixed date, then also converge by finite products. At a date of positive limiting reach, write $p_i$ for its limiting probabilities. Independent randomization gives $(1-p_U)p_V=(1-p_V)p_U=0$ by the guard penalties. Either both guards quit for certain or both wait for certain.

If both guards quit, the game ends there with $D$'s payoff zero, regardless of all other choices. Each guard earns zero there. A unilateral change to waiting earns that guard $-1$ because the other guard still quits. The banker and $D$ can choose either action at that date without changing the digit. If both guards wait, $U$'s penalty rules out positive probabilities for $B,D$ and rules out active players from two different pairs. Indeed, positive quitting probabilities for players in distinct pairs would give positive cross-pair probability by independence.

Write $Q_i(d)$ for the expected payoff to an ordinary player from quitting on that date against the honest rivals. The exact honest recursion is

$$
S_dp_i(d)Q_i(d)=S_dV_i(d)-S_{d+1}V_i(d+1).
$$

A nonquitter's receipt is zero if any rival quits. Therefore the absolute value on either side is at most $5\eta$, even if the next reaching probability tends to zero. Immediate quitting after following the profile to $d$ also gives $S_d(Q_i(d)-V_i(d))\le\eta$. In the both-wait guard case at least one ordinary actor must be active. Otherwise quitting alone at the limiting product would give $Q_i=1$, contradicting this inequality at positive limiting reach. Each active actor $i$ has $Q_i=0$ by the recursion. For the active pair, if $j$ is its partner, this says $1-3p_j=0$. Thus the partner is active as well and the same reasoning gives $p_i=1/3$. The pair's joint wait probability is $r=4/9$. These conclusions do not assume credible play at an unreached history or optimality after every history.

Before any certain guard date there is therefore a deterministic sequence of labels $b_k\in\{0,1\}$. The unconditional limiting probability of a first exit by the selected pair in slot $k$, counted from zero, is $r^k(1-r)$. After $K$ such slots the residual mass is $r^K$, bounding the error in the limiting digit if the word continues. If a certain guard exit occurs first, its digit and the residual mass thereafter are zero. Consequently the digit has the stated expansion, with a zero suffix after a guard exit. The seven other payoff coordinates tend to zero by the security and budget bounds at the initial date.

## Implementation against every deviation

Fix any infinite binary sequence. On date $k+1$, prescribe independent quitting probabilities $1/3$ to the two members of $P_{b_k}$, and zero to everyone else. The honest digit is exactly the displayed geometric sum. Under this calendar, a designated actor gets zero in expectation from a pure quit since the partner attempts with probability $1/3$. A player outside the pair who quits receives at most $4/9-2(5/9)<0$. A player choosing to wait receives zero at every first exit at which she is an ordinary nonparticipant. Against these calendars, any behavioral deviation can only choose a distribution of first intended quitting dates on the unique all-wait history. The preceding comparisons give each ordinary player an upper bound of zero under every such deviation. The banker's expected receipt from exits at any date, conditional on reaching that date and waiting, is zero by the two active actors' indifference. Quitting itself gives the banker zero. Either guard gets zero honestly, and no coalition gives a guard a strictly positive receipt. Player $D$ earns a nonnegative receipt and can only replace the remaining lottery by zero when first quitting. Thus the calendar is an exact Nash equilibrium for terminal expected payoffs. In particular, the possible sure-guards fallback in the necessity proof creates no obligation to construct an additional equilibrium. Its truncated digit is realized by this ordinary calendar with a constant zero suffix.

At every date, even if one player deviates, at least one honest rival attempts with probability $1/3$. Survival after $K$ dates is at most $(2/3)^K$, uniformly over deviations and words. Writing $M$ for a bound on all receipt magnitudes, the absolute difference between terminal expected payoff and expected $N$-stage average is bounded by $M N^{-1}\sum_{k=1}^N(2/3)^k\le2M/N$ under any such profile. A common sufficiently large horizon threshold therefore verifies both FC inequalities. No external randomization is used.

## Consequences and scope

The first digit places $x$ in $[0,4/9]$ or $[5/9,1]$. Each subsequent digit makes the same split on a rescaled interval. The resulting compact set is infinite, has empty interior and contains all eventually constant addresses, whose payoffs are rational. A semialgebraic subset of the line is a finite union of intervals and points. Consequently no semialgebraic test can describe even the rational specified payoffs of this fixed integer game. Agreement on rationals precludes every nonempty interval, yet requires infinitely many points. The midpoint $1/2$ is excluded. A single fair public draw between the two constant calendars attains it under an external correlating device. Existence of ordinary uniform Nash payoffs in this game follows from the explicit calendars.

The [two-clock example](nonsemialgebraic-equilibrium-payoff-set.md) concerns a connected maximizing slice and gradual single-quitter absorption. This example has a positive probability of two simultaneous quits in every active slot. Earlier literature identifies fractal sets of pure-strategy subgame-perfect payoffs for repeated games with fixed discounts. The undiscounted quitting-game literature also studies limit payoffs of subgame-perfect approximate equilibria and continuous absorption paths. The present proof uses independent behavioral deviations and the common-horizon requirement on ordinary Nash payoffs. No priority conclusion is assumed. [Berg and Kitti](https://sal.aalto.fi/publications/pdf-files/mber12.pdf) · [Ashkenazi-Golan et al., §2](https://link.springer.com/article/10.1007/s00182-026-00982-6)

This result does not settle the full existence problem in FC #7957. An independent reviewer reconstructed the guard alternatives, terminal recursion and uniform deviation bounds. The proof is analytical and has not been formalized in Lean.
