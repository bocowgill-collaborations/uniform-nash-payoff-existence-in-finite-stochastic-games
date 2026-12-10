# Periodic approximation and a finite-deadline counterexample

## Scope and notation

There is one live state, zero live reward, binary actions and immediate absorption at the first nonempty coalition $S$, with vector $r(S)\ge0$. Each solo prize $s_i=r_i(\{i\})$ is positive. The players' behavioral randomizations are independent. Write $R>0$ for an upper bound on every true payoff. There are at least two players. Along the unique public live history, each player has a planned first quit date, possibly infinite. The players' dates are independent. Against fixed rivals, the supremum over deterministic dates, including infinity, equals the behavioral best response. Let $m_i$ be the infimum of this supremum over rival calendars.

Set

$$
d=\min_{k,\,0\le p\le1}\max_{i\ne k}
\{(1-p)s_i+p r_i(\{i,k\})-r_i(\{k\})\}.
$$

Let S2 denote a product with at least one sure quitter that is a Nash equilibrium of the one-stage game in which universal waiting pays $m$. This is the sure-quitter alternative in Ashkenazi-Golan, Krasikov, Rainer and Solan's Theorem 3.4. Perpetual continuation pays zero. The terminal and uniform-average payoff formulations for physical quitting games agree by the argument in [finite certificates](finite-certificates.md).

## A local test for arbitrary timeout payoffs

For each $\xi>0$ there is a finite $L$ such that, against any rival calendar, a deterministic quit date at most $L$ pays at least $m_i-\xi$. Indeed the finite-date sup dominates the never-quit payoff by taking a deterministic quit increasingly late, which adds the nonnegative solo payoff on perpetual rival survival. Each finite-date reward is continuous on the compact product space of rival behavioral probabilities. The open sets where a finite-date reward exceeds $m_i-\xi$ cover this space and admit a finite subcover. Maximize $L$ over the finitely many players. The same guarantee applies to a finite calendar with at least $L$ real dates remaining by extending it arbitrarily.

Suppose S2 fails and fake deadline payoffs are uniformly bounded above by $R$, increasing $R$ if necessary. There are constants $\alpha,e>0$ and an integer $L$ such that any finite synthetic suffix with Nash regret at most $e$ and at least $L+1$ dates remaining has first-date survival at least $\alpha$. The statement also holds for infinite physical suffixes. To prove it, if no such constants existed, take suffixes with regrets and first-date survivals tending to zero and remaining lengths tending to infinity. Extract first-date products converging to a product $x$ with a sure quitter. Each honest coordinate has upper limit at most the immediate absorbing contribution at $x$, because the honest survival probability tends to zero and the conditional continuation is bounded above. For any player test quitting immediately, and test waiting immediately followed, on rival survival, by a finite quit date guaranteeing $m_i-\xi$. The latter date fits for all sufficiently large terms. Passing to the limit and then sending $\xi$ to zero gives both one-stage Nash inequalities with boundary $m$. Hence $x$ is S2, a contradiction.

Consider now a consecutive group of dates in a suffix with regret at most $e'$, ending with conditional honest survival at most $\rho$. For fixed $k$, write $a$ for the probability that a rival of $k$ plans any quit in the group, conditional on being at the start. Let $p$ be $k$'s first-date probability. For every $i\ne k$ the honest payoff is at most $r_i(\{k\})+R(a+\rho)$, since except on these two events the first coalition equals $\{k\}$. The reward to $i$ for quitting on the first date is at least $(1-p)s_i+p r_i(\{i,k\})-Ra$, by coupling away all other rival attempts. Consequently

$$
                     d\le e'+R(2a+\rho).
$$

This bound requires only an upper bound on the synthetic timeout.

## Transfer theorem

Assume $d>0$, S2 fails, the fake timeout payoffs have a uniform upper bound, and $T_n$-date synthetic profiles have regret $e_n\to0$. Let $S_n(t)$ be honest survival after $t$ dates. If for every fixed $L$ we have $T_n>L$ eventually and $S_n(T_n-L)\to0$, then there exist periodic physical profiles whose unrestricted terminal regret tends to zero. If the synthetic timeout payoffs are uniformly bounded on both sides, these periodic profiles can preserve every accumulation point of the synthetic honest payoffs.

**Proof.** Fix an integer $b\ge1$. Choose $\rho>0$ and $e'>0$ with $e'\le e$ and $\kappa=(d-e'-R\rho)/(2R)>0$. Starting at date 1, end a block at the first date where survival has fallen by a factor $\rho$ from its start. Do this $b$ times, using dates only through $T_n-L$. Put $S=1$ initially. At all tested histories prior to the end of the $b$th block, conditional regret is at most $e_n/S$ by splicing. Each completed block ends at survival at least $\alpha\rho$ times its starting survival. We prove both claims by induction. Before the first crossing in a block, survival exceeds $\rho$ times that block's starting survival, so for large $n$ the one-date bound applies. Existence of each crossing before the reserved dates follows from $S_n(T_n-L)\to0$. In particular the tested probabilities exceed a positive constant depending only on $b$, and $e_n/S\le e'$ for large $n$. Reserve at least one genuine date after the chosen endpoint.

For each possible deviator, its rivals' joint survival through each block is at most $1-\kappa$. Thus the honest profile and every unilateral deviation reach the prefix endpoint with probability at most $z_b=(1-\kappa)^b$. This multiplies conditional rival survival along the single live history and holds for arbitrary deviation-dependent stopping.

Repeat the prefix. For any deviator, a finite synthetic plan can copy its behavior up through the endpoint, and then quit surely on the next reserved genuine date. This compares two true, bounded continuations, and costs at most $Rz_b$. The synthetic honest payoff can exceed the periodic honest payoff by at most $Rz_b$, even with unbounded negative timeout payoffs. Thus periodic terminal regret is at most $e_n+2Rz_b$. If timeout payoffs also have a common lower bound, the honest payoff comparison holds in both directions using the joint coordinate range. Send $b$ to infinity along a diagonal sequence. For each resulting period, honest and deviating absorption times have uniformly bounded tails geometrically in the number of periods. Bounded rewards then turn its terminal regret bound into an asymptotic uniform-average bound by truncation. Compactness of true payoff vectors gives the assertion. ∎

For an infinite physical $e_n$-equilibrium sequence the same proof applies to each payoff limit. If $q$ is honest perpetual survival, then $q\min_i s_i\le e_n$. To see this, replace one player's planned date infinity by a deterministic increasingly late date, leave all its finite dates unchanged, and use bounded convergence. This ensures all the required block crossings. A finite approximate synthetic trial can thus be selected from a physical equilibrium. The theorem does not show how to select a synthetic equilibrium with the required survival decay for any given game.

When $d\le0$, an owner $k$ at a minimizing $p>0$ may use that fixed stationary quit probability while all others wait. A waiting rival gets $r_i(\{k\})$ and faces an immediate-quit payoff no greater than this at every date. The owner gets its solo payoff and cannot improve. At a minimizing $p=0$, let $k$ quit at an arbitrarily small positive probability. Rival regrets tend to zero. This proves existence in that branch and does not transfer every target payoff.

## A strictly positive example where exact absorption at the final date fails to transfer

Take four players, one distinguished player $k$ and three rivals in a directed cycle. For nonempty $S$, write $e_a=\mathbf1_{a\in S}$, and write $l$ for the predecessor of rival $j$. Use the payoffs

$$
r_k(S)=\begin{cases}1&k\in S,\\11/10&k\notin S,\end{cases}
\qquad
r_j(S)=1+2e_ke_l+e_j(1/2-e_l).
$$

Every terminal reward is positive. The solo vector has entries $(1,3/2,3/2,3/2)$. For anchor $k$ take any rival $j$ in the definition of $d$. For a rival anchor take a different rival $j$ whose predecessor differs from the anchor. In both cases the comparison is exactly $1/2$, for every $p$. Thus $d\ge1/2$.

No S2 product exists. A sure rival forces $k$ to wait, since waiting receives $11/10$ and joining receives 1. The sure rival forces its successor to wait and the next successor to quit, forcing the originally sure rival to wait as well. Each comparison in this chain occurs against a certain rival exit. If $k$ is sure, each rival's joining gain is $1/2-p_l$, where $p_l$ is its predecessor's probability. A boundary probability forces the other two to alternate opposite pure actions, contradicting the initial action. Consequently all three mix and each probability equals $1/2$. The distinguished player's true minmax is 1, since it can quit immediately for 1 and all rivals can wait forever. Waiting on the tested date and earning 1 on all-wait thus gives $1+(1/10)(7/8)>1$.

Use a synthetic timeout of zero at any deadline $T\ge1$. Everyone waits until $T$. On date $T$, $k$ quits surely and each rival quits independently with probability $1/2$. Each rival is indifferent and earns 2. Player $k$ earns 1 by quitting, whereas waiting earns $(11/10)(7/8)<1$. Any strictly earlier solo quit earns 1 for $k$ and $3/2$ for a rival. Checking deterministic planned dates therefore proves exact finite Nash. Its honest timeout probability is zero at every $T$ and its honest payoff vector is $(1,2,2,2)$.

This vector is unattainable as a physical uniform equilibrium payoff. In a physical terminal profile let $a$ be the probability that some rival plans a finite quit date. A sufficiently late solo quit gives $k$ a payoff arbitrarily close to $1+a/10$. Thus if the honest $k$ payoff tends to 1 and regret tends to zero, then $a\to0$. Outside the event of a rival planned quit, every rival gets at most 1. All rewards are bounded, so all three honest rival payoffs have upper limit at most 1. More quantitatively, every physical $\varepsilon$-terminal equilibrium payoff $u$ has $u_k+\varepsilon\ge1+a/10$ and $u_j\le1+2a$, since the maximum rival reward is 3. Rearranging gives $\|u-(1,2,2,2)\|_\infty\ge(1-20\varepsilon)/21$ when $\varepsilon<1/20$. The physical terminal-to-uniform equivalence applies. The same game has a physical stationary equilibrium in which $k$ waits, and each rival quits with probability $1/2$. A rival quitting immediately obtains 1 and a waiting rival obtains 1 on every rival-only exit. Player $k$ always prefers waiting. Geometric absorption under every unilateral deviation gives uniformity.

Thus even exact finite equilibria with zero honest timeout and a bounded nonphysical boundary need not preserve their payoff. The example satisfies both structural hypotheses in the transfer theorem. The obstruction occurs precisely in the final bounded strip, where a finite truthful minmax response no longer fits. The earlier [minmax-timeout theorem](minmax-timeout.md) applies when the boundary itself equals the true minmax vector.

## A separate boundary for periodic payoffs

Two players suffice for a strictly positive example outside the exclusions. On each true exit, player $i$ earns 1 if it participates and 2 otherwise. Player $j$ earns 1 on all exits. Player $j$ attempts once on date 1 with probability $p\in(0,1)$ and never again. Player $i$ waits, then quits on date 2 if still live. This is exact terminal Nash with payoff $(1+p,1)$. Player $i$ captures the entire probability of a rival-only exit, and every other true outcome pays at most 1. Every $j$-deviation earns at most 1. In a periodic calendar, if $j$ has any positive quit hazard then $i$ can earn 2 by waiting forever. If all $j$ hazards are zero then $i$'s honest payoff is at most 1. Hence the displayed vector cannot be approximated by periodic profiles of vanishing regret. This is a payoff obstruction, stronger than the fixed-atom obstruction in [periodic near returns](periodic-near-returns.md).

## Status

Paper derivations. The finite-date minmax lemma, one-date bound, finite transfer with a reserved strip, and four-player counterexample had an independent paper check by the wall reviewer. The source's sequential approximate perfection characterization does not itself state the payoff-preserving periodic conclusion. See [Ashkenazi-Golan et al., Theorems 3.4–3.5](https://link.springer.com/article/10.1007/s10107-022-01807-6). No Lean assertion or computer search is used here. The next selection problem is to prove physical absorption before the final bounded strip, or eliminate the artificial payoff loss to the potential sole remaining deviator.
