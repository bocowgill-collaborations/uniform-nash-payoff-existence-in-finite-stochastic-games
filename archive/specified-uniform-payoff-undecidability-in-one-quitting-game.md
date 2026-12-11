# Undecidability of a prescribed uniform Nash payoff in one ordinary quitting game

**Theorem.** There exists a single finite rational quitting game with simultaneous quit/wait choices, publicly observed actions, one live state and deterministic transitions, in which the following decision problem is co-recursively-enumerable hard. Given a full rational payoff target from every initial state, determine whether it is an ordinary uniform Nash payoff. Hardness persists on a computable sequence of targets on one fixed rational affine line. All targets agree at all absorbing initial states. This game has an ordinary uniform equilibrium. The proof concerns the specified payoff decision.

The dependencies are the [two-bank clock simulation](undecidability-of-bounded-continuation-path-existence.md), the [polyhedral guarded dynamics representation](polyhedral-guarded-dynamics-as-quitting-matrices.md), and the [realization of initial stocks as actual equilibrium payoffs](specified-payoff-parameter-locus.md#realization-in-ordinary-quitting-games). Here the machine, clock system, matrix and quitting game will all be fixed. Only the rational target carries the input.

## A fixed rational partial map and computable starting points

Fix a deterministic universal Turing machine that, on a tape containing a positive unary integer $k$, simulates machine $k$ on its own index. Such a machine first converts unary to the usual encoding. Whether this fixed computation runs forever is co-recursively-enumerable complete. Its initial control state has a defined first transition on reading the first unary symbol, for instance by an unconditional preliminary step. Identify tape configurations with two stacks, the nearest symbol first on the left, and the head symbol first on the right. The published simulation of tape machines by planar affine maps assigns real numbers to these stacks. We spell out a gapped version so that every prescribed point stays on an unambiguous branch, including eventually blank tapes. [Jarkko Kari, §2, pp. 75–76](https://pageperso.lis-lab.fr/~shantanu.das/imdseminar/papers/Kari2008.pdf#page=3)

For the finite tape alphabet choose distinct positive odd integer codes $d(a)$ and an integer base $B>2\max_a d(a)+2$. A stack $w$ is coded by $s(w)=\sum_{i\ge1}B^{-i}d(w_i)$. Its values lie in $(0,1)$, and if the first code is $d$ they lie in $I_d=[d/B,(d+1)/B]$. The finitely many such closed intervals are disjoint. For control state $q$ numbered by a nonnegative integer and stack codes $L,R$, use the planar point $(2q+L,R)$. For each nonhalting transition and each possible left-top symbol $b$ put the rule on the compact rectangle $(2q+I_{d(b)})\times I_{d(a)}$, where $a$ is the current right-top symbol. A halting state has no rectangle. Missing transitions may be sent into such a state. Because of the gaps the rectangles are pairwise disjoint.

To pop a known symbol $a$ from a stack, use $P_a(r)=Br-d(a)$. To push $a$, use $Q_a(r)=(d(a)+r)/B$. After writing symbol $a'$ the new stack codes, in the cases of right, left and stationary head movement, respectively, are
$$
(Q_{a'}(L),P_a(R)),\qquad
(P_b(L),Q_b(Q_{a'}(P_a(R)))),\qquad
(L,Q_{a'}(P_a(R))).
$$
Add twice the new control-state index to the new left coordinate. Each branch is rational affine and maps each encoded configuration exactly to its successor. A fixed rational affine change of coordinates places all rectangles and all encoded configurations in $[0,1]^2$. Call the resulting partial map $F$. The graph pieces may be intersected with $y\in[0,1]^2$ without affecting the encoded computation.

For each finite unary input the initial stacks are eventually blank, so both codes and the first successor are computable rationals. Write $x_k$ for the normalized initial configuration. Its entire forward orbit is in the domain of $F$ precisely when the machine never halts on $k$. This is an individual-start statement derived from the actual transition formula. Undecidability of free-start immortality alone would not imply it.

## Pinning the simulation at the prescribed start

Use the finite clock and bank system in the linked simulation. It has a rigid three-leg $C_2$ clock with successive vertices $P,Q,R$ separated by $\log2$ time units apiece. At $P$ the banks must be $(U,V)=(x,F(x)/2)$ for some $x$ in one graph branch. At $Q$ they must satisfy $U=V/4$. On $P\to Q$ the register $V$ obeys $V'=V$, giving $V(Q)=F(x)$. On $Q\to R\to P$ the register $U$ obeys $U'=U$, giving $U$ at its next $P$ equal to $F(x)$. Thus every path which starts at
$$
z_k=(X(P),x_k,F(x_k)/2)
$$
and exists for all future time encodes the orbit of this particular $x_k$.

The clock always leaves every vertex in the prescribed direction and cannot wait there. Both mixed and pure available modes have the same coasting equation on an edge interior. The guarded regions are a finite union of closed hulls of their two endpoint pieces. At a clock vertex each individual hull restricts to its own endpoint piece, and continuity enforces this even at the measure-zero switching times. There is no omission of the initial orbit constraint or averaging between distinct branches at a switch. Conversely the explicit writable-bank interpolation in the clock proof lifts each immortal orbit starting at $x_k$ with the displayed initial banks. All of these regions and centers are rational and fixed after choosing the universal machine.

Use the matrix with coordinate readers in the linked guarded dynamics representation. Given any rational $z$, its canonical full stock vector $b(z)$ is computable without knowing any subsequent motion:
* For the affine inequality $\ell(z)\ge0$, each tested mode copy for this inequality and its negative-part passive reader have stock $(-\ell(z))_+$. Its other passive reader has stock $(\ell(z))_+$.
* Each coordinate reader has stock $C+z_h$, where $C$ is the construction's fixed rational shift. All dummy modes, zero-row rate-control actors and equality enforcers have zero stock.

The coordinate readers make this map injective. The construction uses the derivatives of the negative parts only to choose admissible **rates** on a known trajectory; it never uses a derivative or a future integral to compute these **initial stocks**. Precisely, if $a$ is the instantaneous mixed center, $\ell(z)'=\ell(z)-\ell(a)$. The controlled input to the negative-part reader is $-\ell(a)$ where $\ell(z)<0$ and zero where $\ell(z)\ge0$ almost everywhere. It is uniformly bounded by the prescribed rational control range. At a sliding boundary the derivative vanishes almost everywhere on its level set. This verifies the canonical lift for the same $b(z_k)$ even when the future trajectory starts on a clock endpoint. Conversely any bounded matrix path from $b(z_k)$ projects by its coordinate readers to a guarded trajectory with initial state exactly $z_k$. We have proved
$$
b(z_k)\text{ starts a bounded matrix path}\quad\Longleftrightarrow\quad
\text{the fixed computation on }k\text{ never halts}.
$$

## Prescribing every player's payoff in the fixed game

Apply the quitting-game realization to this one matrix. On original-player solo quits the original receipts are its columns, the watcher earns zero and the recorder one. Otherwise the originals and recorder earn zero, and the watcher earns one exactly when it quits together with an original player. At the live state prescribe $(b(z_k),0,1)$. At each absorbing initial state prescribe that state's permanent receipt, the same for every $k$.

The realization theorem identifies this entire target with initial-stock membership. The recorder requirement forces almost all honest mass onto original-player solo exits. The watcher's timing deviations force each individual date's mass to vanish as regret tends to zero. This gives the necessary continuous path, including the root stock, against the full behavioral class. In the reverse direction the finite calendars preserve the endpoints of the path and after a fixed deadline the permanent-wait continuation is available. Every tolerance uses one calendar and one horizon threshold for all larger horizons. Starting from the absorbing states introduces no additional strategic condition. Hence deciding membership for these effectively given rational vectors would decide nonhalting of the fixed universal machine.

Write $d_1,d_0$ for the codes of unary one and blank. For $k\ge1$ the left stack and the first branch are fixed, and the right stack code is
$$
R_k=\frac{d_1}{B-1}+\frac{d_0-d_1}{B-1}B^{-k}.
$$
Thus both $x_k$ and $F(x_k)$ are rational affine functions of the single parameter $\theta=B^{-k}$. Each canonical stock is affine or the positive part of an affine function of $\theta$. There are finitely many rational breakpoints. On a computably determined tail the complete target has the form $p+\theta w$ with fixed rational vectors $p,w$. The direction is nonzero because the coordinate readers recover $x_k$. Throwing away finitely many machine inputs preserves the hardness. An identical reduction rules out even an o-minimal payoff set on this line: its intersection with the line would eventually be either everywhere present or everywhere absent near $\theta=0$ on the positive side, whereas accepting and rejecting machine inputs both occur arbitrarily far along the integer sequence.

For an upper bound specialized to the targets in the reduction, finite-time viability is effectively compact-testable in the mesh hierarchy, or one can simply simulate the encoded computation to recognize rejection on the indicated sequence. For general rational targets of this fixed game the [rational piecewise-polynomial certificate theorem](piecewise-full-game-certificates.md) supplies semidecision of nonmembership by enumeration of finite certificates and their polynomial checks. With that separate theorem the full fixed-game specified-payoff problem is co-recursively-enumerable complete. The lower bound above does not rely on that upper bound.

## Scope

The [earlier stopping-game reduction](specified-payoff-stopping-undecidability.md) has ten players, several live states, a turn-based arena and chance transitions; it varies only one player's coordinate and all profiles absorb. This theorem gives deterministic transitions, one live state, simultaneous binary actions and a generally larger fixed player set. Its payoff targets vary along a rational affine line and the all-wait profile need never absorb. Thus the two restrictions are different. Earlier undecidability results for constrained stochastic multiplayer equilibria provide pertinent comparisons. [Ummels and Wojtczak](https://lmcs.episciences.org/1209) · [Brice, Henzinger and Thejaswini](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.FSTTCS.2026.14)

All-wait is itself an ordinary uniform equilibrium in this construction: a unilateral solo quit earns its author zero. This result gives no counterexample to free payoff existence in FC #7957. It is a paper proof conditional on the cited representation and realization lemmas. The machine encoding, specified-stock compilation and equilibrium reduction have not been formalized in Lean.


A different fixed machine yields a rational quitting game in which no welfare-maximizing uniform Nash payoff is computable, although the maximum feasible sum of payoffs is attained and there is a rational all-wait equilibrium. [Welfare-maximizing payoff proof](noncomputable-welfare-maximizing-quitting-payoffs.md)
