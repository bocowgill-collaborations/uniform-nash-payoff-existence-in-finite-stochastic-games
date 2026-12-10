# Uniform equilibrium with collinear singleton exit payoffs

## Statement

Let $B$ be a finite set of publicly observed live states. Each player has a nonempty finite set of continuing moves at each state and at least one attempted quitting move somewhere in $B$. A pure joint continuing move stays inside $B$ surely. Each joint move containing an attempt absorbs with probability at least $\beta>0$, otherwise remaining in $B$. Any stationary pure selection of joint continuing moves makes $B$ irreducible. This implies the same condition for stationary mixed products by choosing supported pure rows. Live stage rewards are arbitrary. Each actual absorber has a permanent payoff. All rewards are bounded.

If $i$'s move $d$ at $z$ is the sole attempt, suppose the conditional expected absorbing vector $r(z,i,d)$ is independent of the opponents' continuing moves. The absorption probability itself may depend on those moves. Assume that the singleton means $r(z,i,d)$ lie on one affine line. Joint attempts can have arbitrary terminal payoffs.

**Theorem.** The uniform Nash payoff of FC #7957 exists for this class. In Markov quitting games with one continuing move and certain absorption on any attempt, a common affine line per recurrent class suffices, even when the all-continuing chain has transient states. Each player must have an available attempt somewhere in each class.

## The residual exit law

We invoke the three-alternative theorem of [regional adaptive clocks](regional-adaptive-clocks.md), including the implementations of its first two alternatives. We show its third alternative also gives a uniform equilibrium in this class. This input is a local mathematical paper proof. No Lean check covers the entire dependency or theorem.

Put $S_i=\max_{z,d}r_i(z,i,d)$. On the residual branch stationary independent products approach an irreducible all-continuing product. Positive anchor-excursion exit probabilities $q_n$ tend to zero. The limiting conditional terminal mean $u$ satisfies $u_i\ge v_i\ge S_i$: every unilateral attempt against the limiting rivals has positive exit probability and pays $r_i(z,i,d)$ conditionally. The one-stage hazard $a_z$ is $O(q_n)$, because $q_n=\sum_z h_z a_z$ and the expected visit counts $h_z$ per excursion converge to positive finite numbers. Every individual attempt probability is at most $a_z/\beta$. Conditional independence bounds the probability of two or more attempts by $O(q_n^2)$ at each live stage. Since expected visits per excursion are bounded, the fraction of exits marked by multiple attempts tends to zero. Every singleton exit has the specified conditional mean even after weighting continuing moves by their absorption probabilities. Thus $u$ is in the convex hull of the singleton means alone.

## Two actual singleton actions

For $n\ge3$ we select a volunteer $k$ with actual singleton mean $R$, and a different actor $j$ with actual singleton mean $D$, such that
$$
 R_i\ge S_i \text{ for all }i,\qquad R_k=S_k,\qquad D_k\le S_k .
$$
If all singleton means coincide, any two players suffice. Otherwise express the line as $b+d\theta$. Let $L$ be the largest parameter of any singleton move *by a positive-slope player*, and $U$ the smallest parameter *by a negative-slope player*. Omit a bound whose group is empty. Since $u\ge S$, its parameter satisfies $L\le\theta(u)\le U$ for bounds present. Every point between these bounds dominates $S$.

For the positive group choose a player attaining $L$. The attaining move is a volunteer if any other actor has a singleton parameter at most $L$; that other move supplies $D$. If this fails, the positive group contains exactly one player and every other player's entire menu is strictly above $L$. Likewise choose the negative-group player attaining $U$. If no other actor can supply $D$, this group is a singleton and every other player's entire menu lies strictly below $U$.

When neither available test succeeds, at most two players have nonzero slope. Choose a zero-slope player $k$. Its entire singleton menu satisfies both bounds that are present. Any of its moves supplies $R$ and any other player's move supplies $D$, since all singleton means agree for $k$. This also handles missing sign groups and equality of bounds. The single-player case is a finite average-reward Markov decision problem. For two players invoke Vieille's existence theorem. [Part I](https://doi.org/10.1007/BF02810663) and [Part II](https://doi.org/10.1007/BF02810664).

## Physical implementation

Fix any continuing prescription at each state. A designated actor attempts its specified quit action with independent probability $\eta$ whenever its designated state is reached. Otherwise it continues. All other honest players continue. Two estimates hold when any player other than this actor deviates.

1. Physical absorption time $T$ has a uniform geometric tail over starts and deviations at fixed $\eta>0$. Maximize survival for $m$ further stages using finite single-controller Bellman recursion. The survival functions decrease to a fixed point because pure actions are finite. A positive maximum of the limit would give a nonempty set $C$ of maximizing states on which the deviator can choose rows staying alive inside $C$ surely. The designated state is excluded, because there the hazard is at least $\eta\beta$. Every sure-survival row outside that state is a continuing row. Extending its selections arbitrarily to other states gives an all-continuing profile with proper closed $C$, contradiction. Some common block length therefore has survival at most $1/2$, which iterates conditionally.
2. A joint attempt before or on absorption has probability at most $\eta/\beta$. The expected number of reached stages with a deviator attempt is at most $1/\beta$: multiply by $\beta$ and bound by the sum of probabilities of absorbing on such stages, at most one. At each such stage independent designated randomization gives overlap probability at most $\eta$. This accounts for every repeated attempt and for decisions after observed failed attempts.

Write $A$ for a common bound on payoff ranges. Designating actor $j$ at the selected $D$ gives a punishment against $k$. Any singleton absorption gives $k$ mean at most $S_k$, whether the singleton is $k$ or $j$. The expected $N$-stage average is at most
$$
 S_k + A\eta/\beta + A C(\eta)/N ,
$$
where $C(\eta)$ uniformly bounds expected time to absorption. The last term pays for the finite prefix through the actual exit date. These inequalities concern expected conditional receipts; realized prizes need not lie on the line.

For equilibrium first designate $k$ at its selected $R$. Choose a finite $H(\eta)$ so the chance of surviving to the cutoff is at most $\eta$, honestly or against any deviation by $i\ne k$, by estimate 1. On survival switch to the specified punishment against $k$, irrespective of past moves. For $N>H$, honest payoff differs from $R_i$ by at most $A(\eta+H/N)$. Against $i\ne k$, any pre-cutoff singleton absorption has expected $i$-reward at most $R_i$, because its own singleton pays at most $S_i$ and a singleton by $k$ pays $R_i$. Joint attempts and a live cutoff together cost at most $A(\eta/\beta+\eta)$; the early prefix costs at most $AH/N$. Against $k$, pre-cutoff absorptions have own mean at most $S_k$. Every history still live starts the punishment, which in the remaining $N-H$ periods has the uniform upper bound above. The prefix costs at most $AH/N$. First choose $\eta$ small, then $N_\varepsilon$ large. This yields honest convergence within the requested tolerance and the required Nash inequalities simultaneously from every state for every $N\ge N_\varepsilon$, with no shared random source. In this branch the target is $R$.

For Markov quitting with certain absorption, transient states under any profile are visited no longer than under the exogenous all-continuing chain up to class entry: any prior attempt absorbs immediately. Thus timeout before class entry or absorption has probability tending uniformly to zero over all profiles and starts as cutoff $H$ grows. Solve a finite terminal game by backward induction with class payoff at entry, actual reward at absorption and any bounded timeout value. Append the class equilibria at entry. Arbitrary continuations at a transient timeout cost $o(1)$ even under deviations. Prefix costs are $O(H/N)$; after each entry there remain at least $N-H$ stages. Taking tolerances to zero and a common convergent subsequence of finite-game equilibrium payoffs gives a fixed target at all transient starts as well.

## Boundary

A continuing move can change the conditional award to its actor on someone else's hidden quit date in the unrestricted model. For example, give a rival two continuing moves awarding 0 and 1, respectively, when $k$ alone quits at a single live state. Against the unmonitored volunteer, always choosing the second move changes expected payoff by almost one when honest prescription is the first. The overlap probability is zero. This refutes an extension of the volunteer estimate, and gives no failure of equilibrium existence. The case of noncollinear singleton means also remains outside the selection proof. No reachability claim for failed attempts that leave $B$ is made.

A primary comparator is Solan and Solan's ordinary-versus-sunspot alternative for quitting games, [Theorem 2.11](https://arxiv.org/pdf/1707.02598). No priority claim follows from the bounded comparison.
