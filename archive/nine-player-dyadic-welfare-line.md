# When can uniform Nash equilibrium attain maximum welfare in a nine-player quitting game?

**Theorem.** There is a family of nine-player quitting games with fixed states, binary actions, deterministic transitions, and stage rewards affine in one parameter $0<r\le1$. The sum $W$ of the first six players' payoffs has upper bound one. From the live state, an ordinary uniform Nash payoff attains one exactly when

$$
r=\frac{1}{2^k-1},\qquad k=1,2,\ldots .
$$

The first parameters are $1,1/3,1/7,1/15$. Every game in the family has a uniform equilibrium. The theorem concerns which equilibrium payoffs attain the same fixed welfare bound as the reward table varies. One profile per tolerance must work against every unilateral behavioral deviation at all sufficiently large horizons.

## Physical game and fixed welfare bound

There are two triplets $T_1,T_2$ of players and three auxiliary players $a,b,o$. Everyone chooses quit or wait simultaneously at the live state. Unanimous waiting gives every player $-1$ and returns to that state. A solo quit by player $j$ pays column $j$ of the matrix $A_r$ and moves to a dedicated absorbing state paying that column forever. Two or more quits pay zero and move to a common absorbing state paying zero forever. This gives eleven fixed states. The absorbing states may have the same binary actions, which have no effect there. Actions and states are public and behavioral randomizations are independent.

Here is the entire solo table. Let $C_g$ have columns indexed cyclically modulo 3, giving zero to the quitter, $g$ to its successor, and $-1$ to its predecessor. Set $h=1+1/r$. The $T_1$ rows have block $C_2$ on $T_1$ and zero elsewhere. The $T_2$ rows have block $r C_h$ on $T_2$ and zero elsewhere. Write $Q_i=\sum_{j\in T_i}q_j$ for any test vector $q$. The next two rows are

$$
(A_rq)_a=Q_1-Q_2-q_b-q_o,\qquad
(A_rq)_b=Q_2-Q_1-q_a-q_o .
$$

In each triplet choose one designated peak coordinate and let $\ell_i$ sum the other two coordinates. On column $j$ of triplet $T_i$ the last row is $r(2\ell_i(C_{g_i}e_j)-3/4)$ with $(g_1,g_2)=(2,h)$. It is zero on all auxiliary columns. All diagonals vanish. Every entry is rational affine in $r$ since $rh=1+r$. Every stage reward has absolute value at most $M=4$ throughout the parameter range.

Define $W(x)=\sum_{j\in T_1\cup T_2}x_j$ for the live-state payoff $x$. Its value on any solo from either triplet is one since the column sums are $2-1=1$ and $r(h-1)=1$. Auxiliary solos and multiple quits have welfare zero, and perpetual waiting has welfare $-6$. Thus one is the feasible maximum. Everyone quitting immediately is an exact Nash equilibrium at every horizon, because after any unilateral deviation at least eight players still quit. Its live-state payoff is zero. The payoffs from each absorbing initial state are its permanent receipts under every profile.

## Bounded-path criterion for this matrix

A bounded continuation path is a bounded, nonnegative, locally absolutely continuous stock $v$ with $v'=v-A_rq$, where $q$ lies in the nine-player simplex and $v_iq_i=0$ almost everywhere. The matrix $A_r$ is obtained from $M(2,h,3/4)$ in the [nine-actor resonance theorem](nine-actor-resonance-test.md) by multiplying the three $T_2$ rows and row $o$ by $r$. Positive row scaling gives a bijection of bounded paths by the same scaling of stocks and no change of rates.

The resonance theorem gives the following exact consequences. The two enforcer stocks vanish and all auxiliary rates vanish. Each triplet has total rate $1/2$, carried by one actor almost everywhere. Within a clock leg this actor's stock is zero up to and including both endpoints. Switches are locally finite. The $T_1$ stock sum is $1/2$, and the scaled $T_2$ stock sum is $r(h-1)/2=1/2$. Consequently $W(v(t))=1$ on every bounded path.

For completeness, the numerical cutoff follows from the general threshold in that theorem. For incommensurable $\log 2,\log h$ the maximum admissible guard threshold is zero. For $h=2^{p/q}$ with coprime positive $p,q$ it is $\min(1,h-1,2^{3/(2q)}-1)$. For $q\ge2$ this is at most $2^{3/4}-1<3/4$, since $8<(7/4)^4$. For $q=1$ it is one. Hence a path exists exactly at $h=2^k$ with $k\ge1$. The change of variable $h=1+1/r$ gives the stated parameters.

## From a maximum-welfare uniform payoff to a path

Let $x$ be a uniform Nash payoff with $W(x)=1$. Take profiles at tolerances $\varepsilon_n\downarrow0$. For each fixed profile and each fixed deviation the $N$-stage averages converge in expectation to the permanent prize at absorption or to $-\mathbf1$ on perpetual waiting. This follows by bounded convergence. Passing to the limit in the uniform inequalities therefore gives honest terminal payoffs $x_n\to x$ with terminal regret at most $\varepsilon_n$ against every deviation. Since $W(x_n)\to1$, the total probability of every outcome other than a triplet solo tends to zero.

The [terminal extraction proof for zero multiple-quitter payoffs](nonsemialgebraic-equilibrium-payoff-set.md#every-equilibrium-on-the-section-gives-a-bounded-path) applies. We record the argument because welfare concentration alone allows a single date to absorb a large mass. Suppress $n$ and write $S_t$ for survival to date $t$, $p_i(t)$ for $i$'s conditional quit hazard and $U_i(t)$ for its honest conditional terminal payoff. A deviator who follows honesty until date $t$ and then quits earns zero on reaching that date, so $S_tU_i(t)\ge-\varepsilon_n$. Moreover

$$
\sum_t S_t p_i(t)\,(U_i(t))_+\le\varepsilon_n.
$$

To see this, draw the player's honest intended quit date along the unique unanimous-wait history. If its intended date arrives with $U_i(t)>0$, replace its planned quit by a fresh honest continuation including the present action. Each replaced outcome had paid the player zero and the new continuation has mean $U_i(t)$. These switching events are disjoint. This private mixture over intended dates and fresh actions induces an ordinary behavioral stopping hazard at every surviving history. Rivals' future randomizations remain independent.

Spread each date's unconditional masses of quitting coalitions uniformly over $[1-S_t,1-S_{t+1}]$ and assign any residual interval to perpetual waiting. Their cumulative mass functions are uniformly 1-Lipschitz, sum to the identity, and have a common uniformly convergent subsequence. In the limit only triplet solos carry mass, with nonnegative densities $p_i(s)$ summing to one almost everywhere. Let $F_i(s)$ be the resulting tail payoff numerator $\int_s^1(A_r p(z))_i\,dz$. The approximating numerators converge uniformly. They have date-endpoint values $S_tU_i(t)\ge-\varepsilon_n$ and are affine on each cell, hence $F_i\ge0$.

For precision on complementarity, set $V_{i,n}(s)=F_{i,n}(s)/(1-s)$ in the approximations, and let $\mu_{i,n}$ be the interpolated solo-$i$ mass. At fraction $\eta$ of date $t$ its numerator is $S_t[U_i(t)-\eta e_i(t)]$, where $e_i(t)$ is the conditional expected stage-exit receipt including its probability. Its magnitude satisfies $|e_i(t)|\le M u_{-i}(t)$, with $u_{-i}(t)$ the probability of some rival quit, since own cash always pays zero. The solo mass of the cell is at most $S_t p_i(t)$. For $0<\kappa<1$ these facts bound

$$
\int_0^{1-\kappa}(V_{i,n})_+\,d\mu_{i,n}
\ \le\ \frac{\varepsilon_n+M\rho_n}{\kappa},
$$

where $\rho_n$ is overall collision probability. Indeed $\sum_t S_t p_i(t)u_{-i}(t)$ equals the collision probability involving $i$ by independent moves. The right side vanishes. On $[0,1-\kappa]$ the normalized values converge uniformly and the limiting measures have no atoms, so $F_i p_i=0$ almost everywhere there. Setting $s=1-e^{-t}$, $v(t)=F(s)/(1-s)$ and $q(t)=p(s)$ gives $v'=v-A_rq$ almost everywhere. The stocks are nonnegative and bounded by $M$, $v(0)=x$, and they satisfy complementarity. Thus existence of a qualifying uniform payoff forces the exact resonance just computed.

## From a path to one profile for all long horizons

Fix a bounded path and a mesh bound $d>0$. Subdivide operational time at every switch of either clock and further into positive intervals of length $\ell\le d$, using finitely many intervals on each bounded time range. Within each cell the active owners $i\in T_1$, $j\in T_2$ and their solo columns are fixed. Give the cell two successive physical dates. On the first, only $i$ tries to quit with probability $b_\ell=(1-e^{-\ell})/2$. On the second, only $j$ tries, with probability $b_\ell/(1-b_\ell)$. Thus conditional on starting the cell, each solo occurs with probability $b_\ell$ and survival is $e^{-\ell}$. The schedule uses only independent personal randomization and public dates.

Honest terminal payoffs at cell boundaries are exactly the prescribed stocks. On each cell the integral of the two equally weighted columns reproduces the two solo masses and the same continuation multiplier. Iteration gives the infinite-horizon identity since honest survival through operational time $t$ is $e^{-t}$. At the intermediate date the honest vector is $(v(t)-b_\ell A_r e_i)/(1-b_\ell)$. Every coordinate is at least

$$
-M\,\frac{b_\ell}{1-b_\ell}
=-M\tanh(\ell/2)\ \ge\ -Md/2 .
$$

Both active owners' stocks are zero at both boundaries and both receive zero on each of the two active solo columns. Thus either can quit or wait on its own scheduled date with exactly the same expected continuation payoff, zero.

Fix an arbitrary unilateral behavioral deviation. Up to its first off-schedule quit, its choices on scheduled dates preserve its assigned conditional value in expectation, including omission of any number of scheduled attempts. At other dates continuing agrees with the assigned-value recursion. An off-schedule quit ends the game with own receipt zero even if it joins the scheduled owner. Its expected gain at this single stopping event is at most $Md/2$. Equivalently stop the conditional-value recursion at the first off-schedule quit or at a finite deadline, give the honest assigned value at that deadline on survival, and iterate the preceding comparisons. The only possible positive error is $Md/2$ times the probability of the stopping event.

At least one of the two prescribed offers in every cell belongs to a rival and has hazard at least $b_\ell$. Under any deviation, survival through completed cells of total length $t$ is at most

$$
\prod_{\rm cells}(1-b_\ell)
\le \exp\!\left(-\frac{1-e^{-d}}{2d}\,t\right).
$$

Here $(1-e^{-\ell})/\ell\ge(1-e^{-d})/d$. The bound tends to zero, so removing the finite deadline gives terminal regret at most $Md/2$. Let $s_k$ be the upper survival bound from fully completed cells before physical date $k$. Then $s_k\to0$ for this fixed mesh. Uniformly over all deviations and the honest profile, the difference between terminal and $N$-stage payoffs is at most $(2M/N)\sum_{k=1}^N s_k$, which tends to zero. Choose $d$ first with $Md/2<\varepsilon/2$, then one threshold making the two average-to-terminal errors together below $\varepsilon/2$ for every larger $N$. This proves the required common-horizon profile, with the fixed absorbing-state payoffs at every other initial state.

One cannot claim zero regret from the two sequential offers themselves. The enforcer $a$ receives one on the first triplet's first-date success and ordinarily earns zero at the initial boundary. If that first offer fails, $a$ can quit immediately and obtain zero. This deviation gains precisely $b_\ell$. Refining the mesh with the tolerance is essential to this implementation.

## Implications and limits

No fixed predicate definable in an o-minimal expansion of the ordered real field can decide whether ordinary uniform Nash equilibrium attains this welfare bound for all rational tables on this line. Its pullback is a subset of the real parameter interval definable with real parameters. It must contain infinitely many accepting rationals. It can contain no interval of positive length, since every such interval contains rejecting rationals. This contradicts the one-dimensional o-minimal property.

There is a strict welfare gap at each rejecting parameter. More generally the gap persists in some neighborhood of its stage-reward table with the transitions fixed. To see this, consider any convergent sequence of bounded reward tables and any convergent sequence of their uniform Nash payoffs. The limit payoff is uniform Nash at the limit table. For each tolerance take a sufficiently close table and one sufficiently accurate profile there. With transition and observation laws fixed, every strategy and horizon has expected payoff differing by at most the sup-norm reward difference, and every deviation comparison differs by at most twice that distance. The same profile therefore witnesses the limit payoff within the tolerance. Payoffs are bounded, so any sequence tending toward welfare one or higher at tables approaching a rejecting member would yield a limiting equilibrium there with welfare at least one, impossible. This argument gives a local gap without an explicit numerical size. On the displayed line every accepting parameter is isolated, so exact attainment there fails under arbitrarily small perturbations along the line.

The affine table also extends continuously to $r=0$ although the unscaled gain $h$ does not. Compactness and the same closed-graph argument along the accepting sequence give a welfare-one uniform payoff at that endpoint.

The [twelve- and eighteen-actor constructions](parameter-locus-bounded-path.md) give two-dimensional parameter regions bounded by continuous curves with infinitely many corners. Here one affine parameter in a bounded nine-player game determines whether *some* ordinary uniform equilibrium attains a fixed, feasible welfare level. The all-quit equilibrium exists throughout. The arithmetic obstruction therefore concerns welfare selection and leaves the general equilibrium existence question in FC #7957 open. The two-clock resonance and the economic transfer are paper proofs.
