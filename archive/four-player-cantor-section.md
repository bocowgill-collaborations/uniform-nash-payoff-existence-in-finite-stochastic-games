# A Cantor section in a four-player ordinary quitting game

There is one live state. Each of four players $A_1,A_2,B,D$ independently chooses quit or wait. Unanimous waiting gives every player zero and leaves the state unchanged. The first nonempty set $J$ of quitters gives permanent receipts according to the following rules.

- A waiting member of $\{A_1,A_2,B\}$ receives zero. A quitting $A_i$ receives $1-2\mathbf1_{B\in J}-4\mathbf1_{A_{3-i}\in J}$. A quitting $B$ receives $1-2\mathbf1_{J\cap\{A_1,A_2\}\ne\varnothing}$.
- Player $D$ receives $-1$ on quitting, and otherwise receives $\mathbf1_{A_1\in J}$.

All transitions are deterministic given the publicly observed action profile. From an absorbing state all future payoffs are its permanent receipts, independent of actions.

**Theorem.** Let $E$ be the full set of ordinary uniform Nash payoffs from the live state, with coordinates in the displayed player order. Then
$$
E\cap\{v_{A_1}=v_{A_2}=v_B=0\}
=\left\{\left(0,0,0,\tfrac12\sum_{k=0}^\infty 4^{-k}e_k\right):\ e_k\in\{0,1\}\right\}.
$$
This section is a scaled Cantor set. In particular no semialgebraic predicate describes even the rational specified payoffs of this fixed integer game. The theorem determines the indicated section only. An [eight-player construction](quitting-game-cantor-payoffs.md) determines the entire payoff set of a different game.

## What an arbitrary uniform Nash sequence must satisfy

Consider uniform profiles with errors $\eta\downarrow0$ and honest payoffs converging uniformly at long horizons to a vector on the displayed section. Taking the horizon to infinity separately for each fixed strategy profile or deviation gives terminal regret at most $\eta$. Terminal payoff means permanent receipts on first absorption and zero on perpetual waiting. Each of the first three players' honest terminal payoffs thus has absolute value at most $\eta$.

Until absorption the only public history is unanimous waiting. At date $d$, write $S_d$ for its honest reaching probability, $S^i_d$ for the probability that all rivals of $i$ would wait up to date $d$ (excluding that date), and $V_i(d)$ for the honest conditional terminal payoff from that history. All probabilities here may initially depend on the profile in the sequence. Let $B_i(d)$ be the supremum of conditional terminal payoffs from arbitrary deviations beginning at $d$ against the prescribed rivals. Each of the three players can achieve zero by always waiting. Waiting until $d$ and then approaching this supremum earns $S^i_d B_i(d)$ at the root, since that player's payoff is zero whenever a rival quits earlier. Consequently
$$
0\le S^i_d B_i(d)\le2\eta.
$$
Splicing always-wait after honest play until $d$ also gives $S_d V_i(d)\ge-\eta$. These two inequalities use initial Nash regret only and remain valid when a player would ordinarily have quit on an earlier date.

Player $D$ improves by at least one on every honest outcome where $D$ quits by replacing the entire plan by always waiting. Couple all planned first quitting dates on the unique live history. On outcomes where $D$ never executes a quit before or with a rival, the replacement leaves the realized receipt unchanged. On any honest executed quit its reward rises from $-1$ to a nonnegative receipt. The honest probability that $D$ quits at first absorption is therefore at most $\eta$.

Choose a diagonal subsequence whose four conditional quitting probabilities converge at each finite date. Suppose a date $d$ has positive limiting reach. Then $S^i_d\ge S_d$ implies that $B_i(d)\to0$, while $V_i(d)\to0$ by the splicing bound. The limiting hazard of $D$ is zero at this date by the preceding coupling. Write $p_1,p_2,p_B$ for the limiting core hazards. Conditional on a pure quit, the three expected receipts are
$$
F_1=1-2p_B-4p_2,\qquad F_2=1-2p_B-4p_1,\qquad
F_B=1-2(p_1+p_2-p_1p_2).
$$
Here the product in $F_B$ uses independence of the two rivals at their simultaneous move. Each $F_i\le0$ because pure quit is an admissible response and its payoff tends to $F_i$. Each $F_i$ vanishes if that actor's limiting hazard is positive: the other conditional action, waiting now and subsequently following the plan, earns at most $B_i(d)\to0$, and the honest convex combination tends to zero. This argument also permits a limiting hazard of one.

The inequality $F_B\le0$ requires the aggregate $A$ hazard to be at least $1/2$. If both $A$ hazards were positive, their equations would give $p_1=p_2=p=(1-2p_B)/4\le1/4$. Their aggregate would then be at most $7/16$, a contradiction. Thus exactly one $A$ has positive hazard. Its equation forces $p_B=1/2$, and $B$'s equation in turn forces the active $A$ hazard to equal $1/2$. The probability of continuing is $1/4$.

The first date has reach one, so induction proves this characterization at every finite date. For each fixed $h$, the probability of surviving $h$ dates in the subsequence tends to $4^{-h}$. This controls all terminal contributions omitted by using only those $h$ dates: their magnitude is bounded by the maximum absolute receipt times the survival probability. Sending $h$ to infinity shows that $D$'s limiting payoff is precisely the displayed series, with $e_{d-1}$ indicating that $A_1$ was the active actor at date $d$.

## Every digit sequence is attainable

Given any binary sequence designate the indicated $A$ and $B$ to try independently with probability $1/2$ at each date. The other $A$ and $D$ wait. Each core player's payoff from quitting at a date at which the rivals have not quit previously is zero if prescribed active and $-2$ if prescribed dormant. Its payoff when another player quits while it waits is zero. Against the fixed rival calendar every behavioral deviation induces a distribution of its first intended quit date, possibly infinity, independent of rivals' planned dates. Consequently none can obtain a positive terminal payoff. The honest terminal payoffs are zero. Player $D$ weakly prefers waiting under this profile, since its honest receipt is nonnegative on every path whereas quitting gives it $-1$.

While any one player deviates, at least one honest rival has hazard $1/2$ at every reached date. The probability of remaining live after $h$ dates is at most $2^{-h}$, uniformly over all deviations. Therefore the difference between a terminal expected reward and an expected $N$-stage average is at most $O(1/N)$ uniformly over deviations, by summing these tails across dates. The chosen profile satisfies the uniform Nash conditions for the stated payoffs at every sufficiently long horizon for each tolerance. Absorbing initial states use their permanent rewards.

Finally, splitting the first digit puts the last coordinate in $[0,1/6]$ or $[1/2,2/3]$, and each subsequent digit repeats the same disjoint split at scale $1/4$. The set is closed, contains infinitely many rational numbers (use eventually zero sequences), and has empty interior (the length of each surviving level interval tends to zero). Its complement is open dense. A semialgebraic subset of the line agreeing on every rational point would therefore contain no interval but infinitely many points, which is impossible. A fair external signal choosing the two constant calendars would yield $1/3$, in the first gap; this lies outside the ordinary Nash section.

This is a paper proof using exact elementary inequalities. It involves no solver output, Lean verification or novelty claim. Its economic content is different from the [two-clock parameter family](specified-payoff-parameter-locus.md), which transfers a continuous bounded-path constraint into equilibrium membership and has open strict regions on both sides of a nonsmooth boundary. Neither result proves nor disproves free uniform Nash payoff existence in arbitrary finite stochastic games.
