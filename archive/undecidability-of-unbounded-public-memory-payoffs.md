# Rational uniform payoffs requiring unbounded public memory in one quitting game

In the [fixed rational quitting game](specified-uniform-payoff-undecidability-in-one-quitting-game.md), deciding whether a rational target is an unrestricted uniform equilibrium payoff that **cannot be approximated with any fixed bound on public memory** is co-recursively-enumerable complete on a computable target sequence. On this sequence the absorbing-state coordinates are fixed. The targets can lie on the same rational affine line as in the prescribed-payoff theorem. For every accepted target and each accuracy a finite public calendar exists by the underlying realization. The number of memory states needed along any family of such approximations tends to infinity as the accuracy goes to zero.

There is also a necessary condition on any proposed reduction to *free* payoff existence. If a computable family of finite rational stochastic games has some unrestricted uniform Nash payoff precisely on nonhalting inputs, it can be effectively reindexed so that on every positive input **no payoff at all** is achievable with any fixed public-memory bound. This applies even if the proposed bound may depend arbitrarily on the individual game and need not be computable. The fixed quitting game itself has an always-wait equilibrium, so only the first claim applies to it unconditionally.

## What can be decided with a fixed memory bound

Use the original all-state, all-player uniform payoff and regret inequalities. A profile with at most $m$ public memory states has an initial memory label for each physical start and a deterministic update of its label after observing the current state, action tuple and successor. Each player uses a mixture depending on the current physical state and public memory. The action draws are independent conditional on the public history. All of the controller data may change with the requested accuracy. Finite lists of separate publicly updated player controllers are covered by taking their product. The results below allow arbitrary behavioral deviations from such a profile, including deviations with unbounded memory.

For a fixed controller $C$, form the finite game on augmented states $(s,b)$ by attaching its public update to the state transition. Fixing its independently mixed policies gives the honest stationary gain $G_i(C;s)$ from the initialized state. Fixing only the rivals gives a finite Markov decision process for $i$. Write $B_i(C;s)$ for its maximum average gain, the maximum of the gains for finitely many deterministic stationary policies on the augmented states. Against the fixed rivals, a deviation observing the full history can also be bounded by this same gain to within $O_C(1/N)$ at every horizon. The constant is allowed to depend on the controller. The finite-state gain and bias proof and the bound for honest play are given in [the stationary-bias note](prescribed-payoff-gates-and-stationary-bias.md#a-stationary-regret-bound-and-its-consequence-for-every-discount). The projected transition and rewards after an action depend only on its current augmented state and the action, so the bias inequalities apply conditional on any full history. No other source of public randomness is introduced by this representation.

For a finite rational game $H$, define $E_m(H)$ by the following formula on the *whole* payoff field $w$. For every real $\eta>0$ there is a controller $C$ with at most $m$ public labels such that, for every $i,s$,
$$
|G_i(C;s)-w_i(s)|\le\eta,\qquad B_i(C;s)-G_i(C;s)\le\eta.
$$
This describes exactly the payoffs for which the original uniform-equilibrium definition has witnesses of size at most $m$ at every accuracy. In one direction take $N\to\infty$ in the original comparisons for each fixed stationary response on the augmented state space. In the other use the displayed comparisons at half the requested accuracy and then increase the threshold until the finite-horizon bias errors for that particular controller fit in the other half. The resulting profile is independent of the horizon.

There are only finitely many choices of the initialization and update tables at fixed $m$. Quantify over the real coordinates of the action mixtures in their simplices. Each stationary gain in the preceding formulas is specified by
$$
Pg=g,\qquad g+h=r+Ph
$$
with the polynomial expressions for $P,r$ corresponding to the selected policy or response. These equations have a unique gain even for a multichain policy, as proved in the linked note. Because there are finitely many response policies, both $E_m(H)$ and the predicate $\exists w\, [w\in E_m(H)]$ are effectively semialgebraic. In particular the latter allows a payoff field with arbitrary real coordinates. Enumerating $m$ semidecides both bounded-public-memory attainment of a rational specified target and bounded-public-memory free existence. Here “bounded” means that one bound works to every accuracy.

## A computable sequence that avoids every fixed bound

By the fixed-game theorem there is an effective assignment $k\mapsto w_k$ of rational targets with unrestricted attainment equivalent to nonhalting of machine $k$ on input $k$. Let $B$ be the recursively enumerable set of indices for which $w_k\in\bigcup_m E_m(H)$, where $H$ is the fixed quitting game. Every index in $B$ is nonhalting in that diagonal test.

On input $j$, compile the following one-input program $R_j$. On argument $z$ it simulates machine $j$ on $j$ and enumerates $B$, in parallel, and halts if the first computation halts or $z$ appears in the enumeration. Let $f(j)$ be the program index of $R_j$. This compilation is effective. For $e=f(j)$, the hypothesis $e\in B$ forces $R_j(e)$ to halt. Bounded-memory attainment would then imply unrestricted attainment at an index for which the fixed-game theorem rules it out. Thus $e\notin B$ for **every** $j$. Consequently $R_j(e)$ halts precisely when $j(j)$ halts. This yields
$$
j(j)\text{ runs forever}
\quad\Longleftrightarrow\quad
w_{f(j)}\text{ is uniformly attainable, and }w_{f(j)}\notin\bigcup_m E_m(H).
$$
Programs receive the tested index as an ordinary input; they need no oracle for their own code. In the standard program numbering, unused instructions can pad the compiled programs past any prescribed finite prefix, retaining the affine-line tail of targets. Membership in the right-hand payoff class along the original target sequence is co-recursively-enumerable: rejection occurs if the simulated computation halts or if the bounded-memory enumeration accepts. This proves completeness. Taking a known nonhalting program for $j$ already specifies a particular positive index effectively, without deciding the outcome of any unknown computation.

For every such target and each fixed $m$, one can compute a positive dyadic $\eta_m$ for which no $m$-state controller meets both displayed inequalities, by testing successive dyadic tolerances. Nevertheless the finite calendars in the [quitting-game realization](specified-payoff-parameter-locus.md#realization-in-ordinary-quitting-games) approximate each positive target to any requested accuracy and then stop attempting to quit. In an ordinary quitting game the only nonabsorbed public history at each elapsed date consists entirely of waits. Consequently a deterministic public-memory controller produces an eventually periodic sequence of mixed-action products on the live path. Conversely an eventually periodic sequence can be maintained by a finite public clock for its initial segment and period. In this description the theorem says that no bound on the combined prefix and period lengths works at every accuracy, even with freely chosen real quitting probabilities.

## Consequence for a physical gate seeking free nonexistence

Suppose a computable map $k\mapsto H_k$ into rational finite stochastic games satisfies
$$
H_k\text{ has some unrestricted uniform Nash payoff}
\quad\Longleftrightarrow\quad k(k)\text{ runs forever}.
$$
Apply exactly the program construction with the recursively enumerable set
$$
B_{\mathrm{free}}=\{k:\exists m,\ \exists w,\ w\in E_m(H_k)\}.
$$
Membership still implies nonhalting by the assumed equivalence. For every input index produced by the compilation, the image game has no bounded-public-memory uniform payoff. Its unrestricted free existence still distinguishes nonhalting and halting. If a prospective successful gate were to produce a bounded-memory equilibrium at *some* payoff on every positive input, this theorem would contradict that proposal, even when which payoff and which memory size are allowed to vary across positive inputs.

This condition strengthens the [stationary gate obstruction](prescribed-payoff-gates-and-stationary-bias.md), which addresses $m=1$. It does not furnish the required free-existence reduction. The definition of public memory here does not subsume hidden Markov memory with privately randomized state updates. This proof uses no claim about that model. The fixed program numbering, payoff realization, and specified-payoff theorem are inherited paper dependencies. The finite controller formula and the diagonal argument have also been independently reconstructed on paper.
