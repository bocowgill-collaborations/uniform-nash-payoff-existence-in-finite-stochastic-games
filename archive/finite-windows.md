# Finite windows and an obstruction to a discounted proof

Let the absolute value of a stage reward be at most $M$. For integers $1\le H\le T$, minimize over one behavioral profile and a payoff target in $[-M,M]^{I\times S}$ the worst of two errors over the window $[H,T]$. The errors are the absolute prescribed payoff error and the maximum unilateral gain. Denote the minimum by $A_{H,T}$. At each finite horizon the best response can be taken pure by backward induction on the finite tree with fixed opponents. The number of histories, players, horizons and pure response tests in this minimization is finite. Joint reach probabilities are products of the successive behavioral and transition probabilities. Thus this is a finite polynomial optimization.

**Theorem 1.** A game has the uniform equilibrium payoff required in [FC 7957](https://github.com/google-deepmind/formal-conjectures/issues/7957) if and only if
$$
                   \inf_{H\ge1}\sup_{T\ge H} A_{H,T}=0.
$$
In particular a counterexample requires a single game, a fixed positive error, and for every proposed start a finite endpoint witnessing that error for *every* profile and payoff target.

**Proof.** The forward implication follows by restriction (a true target lies in the payoff cube). For the converse, at accuracy $a>0$ take $H$ with $\sup_{T\ge H}A_{H,T}<a$. In the compact space of all profiles (the product of all history-indexed finite simplexes) and bounded targets, the finite-window sets with errors at most $a$ are nonempty and closed. For fixed $N$ each test is continuous by its finite-prefix polynomial representation. The sets are decreasing in $T$, so there is one point satisfying every endpoint. Finally take $a\downarrow0$ and extract a convergent subsequence of the *targets*. For any prescribed error choose one profile and its threshold from far enough along this subsequence. The triangle inequality absorbs the target displacement. This selects one target for every tolerance. Clipping a finite-window target to the original payoff cube never increases its error. ∎

The theorem (in quantifier form), including continuity of the frozen trajectory-law integral and the assembly of one target, is checked in [FiniteWindow.lean](FiniteWindow.lean). Compactness does not permit $H$ to depend on $T$.

**Theorem 2.** There is a single finite deterministic-transition game and a single profile that is an exact discounted equilibrium at every discount, has limiting mean gain at most zero against each fixed behavioral deviation, and has limiting supremal finite-horizon gain $1/3$.

**Construction.** In initial state $s$, player 1 may wait or enter. Stage rewards there are zero. Entering moves permanently to state $b$, where player 2 chooses player 1's stage reward from $\{-1,0,2\}$. Player 2 always earns zero. The other player has only a dummy action at each state. Prescribe waiting forever. Following entry on stage $k$, prescribe in $b$ a block of $k$ rewards of $-1$, then $k$ of $2$, then $k$ of $-1$, then zero forever. From initial $b$ prescribe zero forever.

Let $q\in(0,1)$ be discount retention and normalize discounted totals by $1-q$. Entry at date $k$ pays
$$
             q^k(1-q^k)(-1+2q^k-q^{2k})
                   =-q^k(1-q^k)^3\le0.
$$
Waiting earns zero. A behavioral deviation is a distribution on entry dates, including infinity. The same best-response comparison holds after any waiting prefix by division by a positive power of $q$. After entry player 1 has no choice, and player 2 is always indifferent. This gives discounted subgame perfection at every discount. Each fixed entry date has zero limiting Cesàro payoff. Bounded convergence gives zero for each fixed behavioral deviation. At horizon $N=3k$, entering on stage $k$ earns $1/3$. For any date $k$, the positive running average increases up to the end of the positive block (date $3k$) and decreases afterwards. Thus it never exceeds $1/3$. Taking $k=\lfloor N/3\rfloor$ for $N\ge3$ gives a payoff tending to $1/3$ along all horizons. ∎

This defeats an implication from an all-rate discounted profile and pointwise deviation convergence to the FC witness for *that profile*. The game also has an exact uniform profile in which player 2 always gives zero. The example provides no lower bound on the optimization over all profiles in Theorem 1.

**A sufficient repair and its remaining obligation.** For a fixed profile, let $u_q(h)$ and $d_q(h)$ be its normalized discounted payoff and the best response discounted payoff to its opponents at an arbitrary public history. Fix a player and initial state. If both arrays converge uniformly in histories reachable from that state (including off-path histories) to the same *constant* $v$, their initial long Cesàro rewards satisfy the prescribed and best-response bounds near $v$. Indeed, for either discounted array the one-stage Bellman equality on the profile or inequality for any deviator yields upon summation an average upper bound of $v+\|d_q-v\|_\infty+2M/[N(1-q)]$, and an analogous two-sided bound using $u_q$ on the profile. First fix $q$ sufficiently close to one, then use all sufficiently large $N$. This strong hypothesis fails in the block construction. A general game can require different continuation values in different states. No construction of profiles with suitable control over their continuation values has been established.
