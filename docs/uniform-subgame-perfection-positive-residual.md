# Live terminal mass in nonnegative recursive games

**Paper theorem.** In the [finite public model](target-and-sources.md)
with zero live rewards and nonnegative permanent prizes, the physical
test after the first menu is equivalent to making a nonnegative
terminal residual arbitrarily small. If there is a counterexample with
the fewest live states, at its first failed test **all** live states have
the same strictly positive minimum residual and the same minimizing
prices. Freezing any state at such a price forces asymptotically certain
arrival there from every other state in every sufficiently accurate
all-history terminal equilibrium of the smaller game. The same conclusions
hold simultaneously for every strictly positive continuous cost on
surviving leaves, with minimizers allowed to depend on the cost.

These are necessary conditions for a counterexample in this class.
The last section describes the remaining selection problem.

## 1. A terminal residual test

Write $S$ for the live states, $I$ for the nonempty player set, and
$R(t)\in[0,B]^I$ for the prize at each permanent state $t$, with $B\ge1$.
Infinite live play pays zero. Use the [physical iterates](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator)
$X^0,X^1,\ldots$ beginning at the full box. The first iterate consists
of the ordinary uniform Nash payoffs and is nonempty by
[#7957](../verification/fc7957/README.md). Thus for $m\ge1$ every
surviving $X^m$ is nonnegative and equals $\{R(t)\}$ at a permanent state.

At each such step use
$$
 X=C(X^m),\qquad X^{m+1}=\mathcal F(X).
$$
By [terminal closure and normalization](uniform-subgame-perfection-terminal-closure.md#removing-terminal-labels-with-no-exact-continuation),
$X$ is compact, nonempty at every state, closed under limits of
approximately credible terminal trees, and $\mathcal N(X)=X$ for the
one-stage Nash operator. Normalization matters here because it allows
**any** leaf with a price in $X$ to be extended by any prescribed
number of dates, preserving its price and all terminal comparisons
exactly. At each extension choose a Nash decomposition into $X$ and
continue by backward induction. The comparisons use the actual public
record, including unsupported actions and the realized successor.

A trial from $s$ is a finite public tree of bounded, possibly variable
length with independent products at all internal records, including
zero-probability ones. Stop at a permanent state for its prize, or at
a live leaf in state $t$ for a label $w\in X_t$. Allow the single root
leaf. Its error is the largest unilateral gain in the game paying only
these terminal vectors, over **all** nodes and full behavioral
continuations. Record the honest law $\lambda$ of the endpoint on
the compact disjoint union
$$
 E=\coprod_{t\in S}\{t\}\times X_t
       \ \sqcup\ \{\text{permanent states}\}.
$$
Write $E_L$ for its live part, and $W$ for the terminal vector on $E$.
Let $\mathcal L_s$ be the set of weak limits of such laws along trials
of error tending to zero. This set is compact by compactness of
probability laws on a compact metric space and diagonal choice. Every
law in it has price $y(\lambda)=\int W\,d\lambda\in X_s$, by terminal
closure. Every $x\in X_s$ occurs by the single leaf.

For a continuous nonnegative cost $c$ on $E_L$ put
$$
 r_s^c(x)=\min_{\lambda\in\mathcal L_s:\ y(\lambda)=x}
                  \int_{E_L} c\,d\lambda,\qquad
 c_0(t,w)=\sum_{i\in I} w_i,\qquad r_s=r_s^{c_0}.
$$
These minima exist and the functions of $x$ are lower semicontinuous
by compactness. At permanent states put all ranks equal to zero.

**Residual criterion.** For every live $s$,
$$
                 \mathcal F(X)_s=\{x\in X_s:r_s(x)=0\}.             \tag{1}
$$

For necessity take a physical witness of accuracy $d$ and length $T$.
At its root let $y$ be the honest expected terminal price. Every
realized physical average through $T$ is at most the prize on an exit
by $T$, counted as zero on survival. This uses nonnegativity and
includes the last transition, whose new prize may first be paid on
date $T+1$. The honest lower physical comparison at $T$ therefore gives
$$
       0\le\mathbb E[\mathbf1_{\rm live} W_i]\le d
                    \qquad(i\in I).
$$
Pass to a limiting law as $d\downarrow0$. Stopping a witness when a
permanent state is reached leaves all relevant terminal tests valid.

Conversely choose one trial of error at most $d$, maximum depth $l$,
price $y$ within $d$ of $x$, and honest expected live cost at most $d$.
Pad to **every** $T\ge l$ as above. Any unilateral plan through date
$n\le T$ can be extended to $T$ by compliance. Pathwise its physical
average through $n$ is at most the final terminal coordinate, because
all live labels and prizes are nonnegative and each prize is permanent.
Consequently its expectation is at most $y_i+d$. Under compliance the
exits of the original trial alone give a lower bound
$y_i-d-Bl/n$ for $n\ge l$. Take the cutoff at least
$\max(1,l,Bl/d)$ and let $d\downarrow0$. This proves (1) uniformly over
arbitrary horizon-dependent deviations, including changes of leaf,
time of exit or successor and deviations that prevent absorption.

Thus survival of the successive zero sets in (1) at every state is
equivalent to the [unrestricted target](uniform-subgame-perfection.md#exact-target)
for this class. Sufficiency follows from the
[physical assembly](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator),
choosing one vector in the intersection before the tolerance. For
necessity, under every profile from every history honest expected
averages converge by bounded convergence to the expected permanent
prize, counting infinite survival as zero. Hence the
[convergent-continuation characterization](uniform-subgame-perfection-physical-prefix.md)
applies. In this class the terminal all-history version is also directly
equivalent. Each fixed deviation passes from Cesàro to terminal tests by
bounded convergence. In the reverse direction every deviating physical
average is bounded above by its eventual prize pathwise. The honest
average approaches the honest terminal expectation at each history.
Starting at half the desired error leaves room for this convergence,
with one maximum cutoff at the finitely many roots. These statements
use a single profile at each accuracy, retaining the full recorded past.

## 2. Substitution and frozen states

The basic substitution estimate is independent of trial lengths. If a
trial has error $d$ and one replaces any collection of live leaves by
trials of error at most $e$ with honest prices within $e$ of the old
labels, then honest prices in the original tree change by at most $e$.
A deviator's expected terminal reward from an original node increases
by at most $2e$ by conditioning at the original leaves. The new error
is at most $d+3e$ throughout. Different leaves can receive different
trials, including leaves with zero honest probability. In particular a
one-stage Nash product with child labels $w(a,t)\in X_t$ and honest
output $y$ satisfies
$$
 r_s^c(y)\le
    \mathbb E[\mathbf1_{\{t\in S\}}r_t^c(w(a,t))] .               \tag{2}
$$
Use approximations to the minimizing laws at each live child. The
same substitution works on finitely many endpoint types of a limiting
trial if those types are exact in the approximations.

Fix a nonempty proper subset $A\subset S$. Freeze each $t\in A$ as a
permanent state paying $z_t\in X_t$, leaving the original prizes
unchanged. Suppose we are given a sequence of profiles in this smaller
game with all-history terminal regrets $d_k\to0$. For a record $h$
still outside the frozen and permanent states, write $u_k(h)$ for its
honest expected terminal payoff. Let $p_{k,t}(h)$ be the probability
that the first endpoint is frozen state $t$. Its sum over $t\in A$
can be less than one because a real prize or infinite live play is
also possible.

**Frozen-state lemma.** Uniformly over these records,
$$
            \operatorname{dist}(u_k(h),X_{s_h})\longrightarrow0.
                                                                    \tag{3}
$$
For any sequence of records with fixed last state $s$, limiting
price $u$ and limiting probabilities $p_t$,
$$
                  r_s^c(u)\le \sum_{t\in A}p_t r_t^c(z_t)
                          +p_\infty\max_{E_L}c,                  \tag{4}
$$
where $p_\infty$ is the limiting probability of infinite live play
after another extraction. For $c_0$ the last term can always be
omitted. If every live label in $X$ has positive coordinate sum,
$p_\infty=0$.

To prove (3), prove successively that all limiting prices belong to
$C(X^j)$ for $1\le j\le m$. At each step, once membership in $X^j$ is
proved for every sequence of records, the distances to those menus
vanish uniformly by compactness and finiteness of the states. For each
fixed depth extract a limit of the products and conditional prices
after rerooting. At a frozen child use the assigned $z_t$ and its
exact decompositions into $X$, hence into $X^j$. At an original
absorber use its prize. Honest prices satisfy conditional expectation,
and a one-step change followed by compliance costs at most $d_k$.
Thus the limiting tree gives exact Nash decompositions to every fixed
depth into $X^j$. This puts the initial limit in $C(X^j)$, again
uniformly over records.

For the first step, paste at each frozen arrival an ordinary uniform
Nash profile in the original game with target $z_t\in X^1_t$ and
vanishing error. Its terminal root expectation is within that error
of $z_t$, and its terminal unilateral upper bound is at most $z_{t,i}$
plus twice that error by taking limits for each fixed policy. Before
arrival copy the smaller game. Conditioning on the first arrival
gives an ordinary terminal Nash comparison at the chosen starting
record with vanishing error, including deviations that avoid arrival.
Pass to ordinary uniform Nash by the pathwise bound in Section 1.
Thus every limiting price belongs to $X^1$.

Suppose membership in $C(X^j)$ is already proved and $j<m$. Reroot
at any chosen records and truncate the smaller game at a finite date
so late that the expected honest sum of $u_k$ on still unended live
branches is at most $1/k$. Such a date exists for each profile and
record by conditioning on the eventual prize, which vanishes on
infinite survival. Pay $u_k$ on those branches, then project to
$C(X^j)$ at uniformly vanishing cost. The unprojected terminal
comparison follows by resuming the profile at the cutoff, even after
an arbitrary deviation. At frozen arrivals append trials for
$z_t\in X^{j+1}_t$ with leaves in $C(X^j)$, errors, price mismatches
and expected live costs $c_0$ tending to zero by (1). The substitution
estimate gives trials of vanishing error and residual. By (1) the
limiting price is in $X^{j+1}$, completing the induction.

Finally use the same truncation and projection into $X$ itself,
choosing the date also so late that each endpoint probability is
within $1/k$ of its eventual value, with the leftover probability
within $1/k$ of infinite survival. Graft trials approaching the
cost-$c$ minima at the frozen arrivals. This gives (4) and the
improvement for $c_0$ by the truncation bound. If the live prices in
$X$ have coordinate sum bounded below by a positive number, (3)
and the same truncation bound force the leftover probability to tend
to zero. This proves the lemma.

## 3. Equal minima and common prices

Assume a counterexample in the nonnegative recursive class with the
fewest live states. Every game formed by freezing a nonempty proper
subset at nonnegative prizes has the unrestricted property, hence
all-history terminal equilibria of arbitrarily small error. Take the
first empty physical test $X^{m+1}$ and use $X=C(X^m)$ as above.
There must be at least two live states by the
[one-live-state theorem](uniform-subgame-perfection-positive-absorption.md).

Set $a_s(c)=\min_{x\in X_s}r_s^c(x)$ and
$Z_s(c)=\{x\in X_s:r_s^c(x)=a_s(c)\}$. First use $c_0$. By (1),
$a=\max_s a_s(c_0)>0$. If the maximizing set is proper, freeze its
complement at minimizing prices for $c_0$. Apply (4) without its last
term at a maximizing state. A converging subsequence gives
$$
 a\le r_s(u)\le \max_{t\ {\rm frozen}}a_t(c_0)<a,
$$
a contradiction. Thus $a_s(c_0)=a$ everywhere. In particular,
$$
 \sum_i x_i\ge a\quad(x\in X_s),\qquad
 \lambda(E_L)\ge a/(|I|B)\quad(\lambda\in\mathcal L_s).          \tag{5}
$$
Use the single leaf for the first inequality and boundedness for the
second.

Now let $c$ be **any** strictly positive continuous live cost. By
(5) every $a_s(c)>0$. The same freezing argument using (4), now
with $p_\infty=0$, shows that these minima are equal, say to $a(c)$.
Freeze any nonempty proper set at prices $z_t\in Z_t(c)$. Regardless
of the sequence of smaller-game equilibria or the live records chosen,
$$
 a(c)\le r_s^c(u)\le a(c)\sum_{t\ {\rm frozen}}p_t\le a(c).
$$
Hence the limiting probability of a frozen arrival is one and its
limiting expected prize $u=\sum_t p_tz_t$ belongs to $Z_s(c)$.
These statements are uniform over records and over profiles of error
tending to zero by subsequence extraction. Freezing just one state
$t$ at any $z\in Z_t(c)$ gives $z\in Z_s(c)$ for every $s$. Reversing
the roles proves equality. Write $Z(c)$ for this common compact set.

Two further consequences will be useful.

* Every exact one-stage Nash comparison with **supported** live
  children priced in $Z(c)$ has zero absorption probability and output
  in $Z(c)$, by (2). Unsupported children may be arbitrary members of
  the actual successor menus. The same conclusion holds for a limiting
  trial whose live endpoint law is supported on these minimizing
  prices. To see this, for any $e>0$ choose a finite $e$-net of $Z(c)$
  and near-optimal trial witnesses at each net point and state. Graft
  them at live leaves within $e$ of $Z(c)$ using a point within $2e$.
  The remaining live mass tends to zero as the law converges for
  fixed $e$, by the closed-set bound for weak convergence. Substitution
  and then $e\downarrow0$ bound the output rank by
  $a(c)\lambda(E_L)$.
* Even the **full minimizing endpoint laws** are common to all initial
  states. Given a law of cost $a(c)$ from $t$ with price $z$, freeze
  $t$ at $z$. From any other state take smaller-game equilibria of
  vanishing error and cut them late enough that the frozen arrival has
  probability tending to one. Pay their conditional prices projected
  into $X$ on unended branches by (3). At frozen arrivals graft trials
  approaching the given law. Substitution gives the same limiting law
  from the new state. This argument uses no public randomizing device.

## 4. A finite routing restriction on a counterexample

For $z\in[0,B]^I$ give every live successor the same vector $z$ and
each other successor its prize. Write $T_i^z(s,b_i,q_{-i})$ for the
expected coordinate at a pure override against the product of the
other players. At state $s$ draw a directed edge to live $t$ when
there exist a product $q$ and a pure tuple $a$ with
$$
 \begin{split}
 &T_i^z(s,b_i,q_{-i})\le z_i\quad\text{for all }i,b_i,\\
 &\text{every tuple in }\prod_i(\operatorname{supp}q_i\cup\{a_i\})
          \text{ has zero absorption probability},\\
 &P(t\mid s,a)>0 .
 \end{split}                                                       \tag{6}
$$
The set of prices giving a fixed edge is upward closed in the box,
since increasing $z_i$ increases a row expectation by at most the
same amount. It is closed by compactness, passing to a constant tuple
and constant supports before taking limits. Supports can shrink in
the limit. These tests use finitely many polynomial comparisons and
existentially quantified mixed actions.

**Routing restriction.** The graph (6) is strongly connected for
**every** $z\in Z(c)$ and every strictly positive continuous $c$.

Fix a nonempty proper cut $D\subset S$ and freeze one state outside
$D$ at $z$. Take the smaller-game profiles of Section 3 starting in
$D$. All live pre-freeze prices are uniformly close to $z$ and
arrival at the frozen state has probability tending to one. At a
record before the first departure from $D$, let $H$ be the immediate
probability of a real prize and $J$ the immediate probability of a
live successor outside $D$, including the frozen state. The sums of
these quantities over records, weighted by their honest probabilities
before first departure, are the two first-departure probabilities.
The first tends to zero and the second to one. Thus one can choose a
record in each sufficiently accurate profile with $J>0$ and $H/J\to0$.
This summation uses nonnegative terms even when the mean departure
time is infinite.

Pass to a common state $s$ and products $q^k\to q$. The one-step
comparisons followed by compliance imply the first line of (6), also
for unsupported rows. Choose a common pure tuple $a$ contributing at
least $J$ divided by the number of tuples to the outgoing probability,
passing to a subsequence. Then $q^k(a)>0$ and $H/q^k(a)\to0$.
For each tuple in the enlarged rectangle of (6), its probability
under $q^k$ is at least a fixed positive constant times $q^k(a)$ for
all large $k$. Indeed each changed coordinate uses an action with
positive limiting probability and replaces a factor at most one.
Every such tuple must be safe. This gives an edge across the cut.
As the cut was arbitrary the graph is strongly connected.

The enlarged rectangle accounts for moves whose probabilities vanish
in the limit. Conversely, if (6) is strongly connected at a common
label $z\in\bigcap_s X_s$, one can implement a terminal route to any
chosen state at this label. At each non-target state choose an edge
decreasing directed distance to the target and play the independent
mixtures $(1-\theta)q_i+\theta\delta_{a_i}$, $0<\theta<1$.
Every supported tuple is safe. The finite chain reaches the target
almost surely, since the chosen edges all have strictly positive
probability. Stop there, at a fixed deadline, or at the first
unsupported action, paying $z$ at a live successor and the actual
prize otherwise. Against one deviator every supported own action
keeps the price fixed. At the first unsupported action its row
expectation is at most $z_i+B(|I|-1)\theta$ by coupling the rival
mixtures to $q_{-i}$. Conditioning on this first use gives the same
bound from every record, independently of the deadline. The deadline
can then make the honest failure probability arbitrarily small.
This is a terminal trial. Its live price still needs a physical
continuation.

### A common optimizing law for any prescribed set of endpoints

Let $K$ be any nonempty closed subset of $E_L$. Among the laws in
$\bigcup_s\mathcal L_s$ with live restriction supported on $K$,
there is a **single** law $\lambda$ minimizing live mass that is
attainable from every state. Here and below a common law means one
and the same distribution attainable separately from each state.

Indeed take a compatible metric on $E_L$ and minimize the costs
$c_d(e)=d+\operatorname{dist}(e,K)$, $d>0$. Section 3 gives common
minimizing laws $\lambda_d$. The single leaf at any point in $K$
costs $d$. Thus every limit $\lambda$ as $d\downarrow0$ has its live
restriction supported on $K$. Against any competitor $\nu$ with this
restriction the bound
$$
        d\lambda_d(E_L)\le\int_{E_L}c_d\,d\lambda_d
                        \le d\nu(E_L)
$$
proves minimality. The price $y=y(\lambda)$ is common to all states
and the graph (6) is strongly connected at $y$ by closedness of each
edge and finiteness of the cuts.

Every limiting trial with all its live endpoints priced $y$ has
**zero** absorption. Otherwise graft approximations to $\lambda$ at
those endpoints to get a law with live restriction on $K$ of strictly
smaller live mass. More precisely, graft at all live leaves within
$e$ of $y$ in a sufficiently close approximating trial, using the
appropriate initial state. The remaining live mass tends to zero
as in Section 3. The limiting live law is the original trial's
survival probability times the live restriction of $\lambda$, of
positive mass by (5).

In particular for any single endpoint $K=\{(t,w)\}$ there is a
common law with live part $\rho\delta_{(t,w)}$ and
$$
              y=\rho w+\sum_{r\ {\rm permanent}}\lambda(r)R(r),
       \qquad \rho\ge a/(|I|B).
$$
Either $\rho=1$ and $y=w$, or $\rho<1$ and $y\ne w$, by the preceding
zero-absorption property. In the latter case the trial moves the price
into the routing region of (6) with
$\|y-w\|_\infty\le B(1-\rho)$.

### Transfer above a common routing price

Suppose $z\in\bigcap_s X_s$ has strongly connected graph (6).
If $w\in X_t$ at **one** state and $w\ge z$ coordinatewise, then
$w\in X_s$ at **every** state. Moreover, the laws in $\mathcal L_s$
of price $w$ are identical across starting states, so $r_s^c(w)$
is independent of $s$ for every cost $c$.

First obtain $w\in X^1_s$ from each state. Use the route at $z$ to
$t$ with no deadline. At arrival play an ordinary Nash profile at
$w$ of terminal error and price mismatch at most $e$. At the first
unsupported action during routing, switch on a live successor to
an ordinary Nash profile there at $z$ of the same accuracy. These
are available by $X\subseteq X^1$ and the terminal comparison of
Section 1. Under compliance arrival occurs almost surely, and the
honest root price is within $e$ of $w$. A deviation reaching $t$
without an unsupported action gets at most $w_i+2e$ conditionally.
One that never arrives or triggers a switch gets zero. At the first
unsupported action, conditioning before the rivals draw, the expected
payoff is at most $z_i+B(|I|-1)\theta+2e$ by (6). These alternatives
give an ordinary terminal Nash witness of vanishing error as
$e,\theta\downarrow0$. Hence $w\in X^1_s$ everywhere.

Whenever $w\in X^j_s$ everywhere, it is also in every $C(X^j)_s$.
In fact the products $q$ in (6) are safe Nash products at constant
live label $w$ by monotonicity of the guard, so they supply exact
decompositions at every depth. Now for $j<m$ use the finite route of
Section 4 at $w$, with deadline failure probability tending to zero.
At arrivals to $t$ graft trials for $w\in X^{j+1}_t$ with leaves in
$C(X^j)$, vanishing error and residual by (1). All other live leaves
can carry $w$ by the preceding step. The total honest residual
vanishes, since the additional live mass is bounded by the deadline
failure probability. Substitution and (1) give $w\in X^{j+1}_s$
everywhere. This finishes the induction. Finally repeat the same
route at $w$ with arbitrary trials approaching a given law of price
$w$ from $t$, with leaves in $X$. The honest law converges to the
given one. Any state can now play the role of $t$.

## 5. Which live endpoints can be indispensable?

Call a pair $(t,w)$ rigid if every law in $\mathcal L_t$ of price $w$
gives full mass to live endpoints of price $w$. The endpoint state may
change. At the failed test every $x\in X_s$ admits a limiting trial of
price $x$ whose surviving law is concentrated on rigid pairs, with
positive surviving mass by (5).

Indeed, among laws of price $x$ first minimize live mass, then maximize
$\int_{E_L}\|W\|_2^2\,d\lambda$. Both choices are attained by
compactness. For any $\eta>0$ the set of live pairs admitting a law
of their own price with absorption probability at least $\eta$ is
compact, by projection from the compact sets of laws. If it has
positive mass in the chosen law, cover it by finitely many open
$e$-balls centered on it within each state. At their centers take
trials of error and price mismatch at most $e$ with absorption
probability at least $\eta/2$. On approximating the chosen law,
at least half the indicated positive mass lies in the open cover
for all sufficiently good approximations. Graft the center trials
at every covered leaf. As $e\downarrow0$ a limiting law keeps price
$x$ and strictly decreases live mass, a contradiction.

Likewise the pairs admitting a law of their own price with full live
mass and
$$
          \int_{E_L}\|W\|_2^2\,d\lambda\ \ge\ \|w\|_2^2+\eta
$$
form a compact set. If it has positive mass, repeat the cover and
substitution with trials whose live mass is at least $1-e$ and
whose live second moments approximate the selected ones within
$\eta/4$. By
uniform continuity the increase of second moment per covered leaf
is at least $\eta/2$ for small $e$. The limiting law preserves the
minimal live mass and increases its second moment. Taking a countable
sequence $\eta\downarrow0$ in the two exclusions proves the claim,
since a live law of mean $w$ has second moment $\|w\|_2^2$ exactly
when its price is constant.

For a rigid pair $(t,w)$ **every** exact Nash decomposition at $w$
has zero absorption and all supported children have price $w$ and
are themselves rigid. Otherwise substitute a violating limiting trial
at a positive-probability child. Thus the states rigid at $w$ contain
a closed live class of safe products using this one price. This is
a restriction on supported actions. For an unsupported row the
comparison can still rely on a different child price in $X$.

## 6. A false inference from an ordinary Nash subfamily

Even a closed, normalized family of ordinary Nash payoffs can have
all of the preceding obstructions in a solved game. Use two live
states $1,2$ and two players with actions Wait and Quit at both.
Both waiting gives either live state with equal probability. A sole
quitter receives $1$ and the other player $3$. Joint quitting pays
$(1,1)$. All exits lead to permanent states and live rewards are zero.

Keep only the price $w=(2,2)$ at both live states. This is an ordinary
uniform Nash price. At the first date both wait, then the player
named by the new state quits alone. On any further survival both
wait forever. A player who quits early gets $1$. Conditional on
being designated, a deviator can earn at most $1$ even by waiting
and quitting later. Conditional on the other designation it can earn
at most $3$. Thus every terminal deviation earns at most $2$ at the
root. The honest average is $2(N-2)/N$ for $N\ge2$, and every
deviating physical average is at most its terminal payoff.

In any terminal trial with the singleton live price, couple player
$i$'s always-Wait deviation with compliance until the first time it
would quit. If it would quit at the honest first exit, its honest
receipt is $1$, whereas the deviation receives at least $2$ whether
the other player quits immediately, quits later, or waits through
the leaf. On all other paths the two receipts agree. Thus the sum
of the two deviation gains bounds honest absorption from above.
In a trial of error $d$ the absorption probability is at most $2d$,
so the singleton family is closed under approximate terminal trees.
It is normalized since both waiting is an exact decomposition and
all exact one-stage decompositions are safe. Every price is rigid,
the graph (6) is strongly connected, and no live subset is protected.
Its residual is $4$ at each start.

This refutes inferring physical progress from these properties of an
arbitrary ordinary Nash subfamily. The full game has an all-history
solution prescribing that player 1 quits alone at every live record.
Player 1 can only delay its prize $1$ and player 2 can only lower its
prize $3$. The common root error is at most $3/N$. The full generated
menus therefore also retain prices omitted from the singleton test.

## 7. Scope and remaining implication

The universal nonnegative recursive question is equivalent to its
strictly positive prize version. Increase every prize coordinate by
$d>0$ and keep infinite survival at zero. For each strategy and each
history both terminal and physical expected payoffs change by at most
$d$ per coordinate. Thus an error-$d$ witness in the perturbed game
has regret at most $3d$ in the original one. Take a convergent
subsequence of root vectors as $d\downarrow0$, giving a fixed target
before choosing the tolerance. This reduction also preserves the
number of live states.

In a minimal counterexample there is no nonempty protected subset
of live states, meaning one with a pure tuple at each of its states
that keeps every unilateral override inside the subset almost surely.
Otherwise prescribe those tuples forever within it and solve the
smaller game freezing the subset at zero, then paste at first entry.
Every deviation from inside earns zero, so the terminal comparisons
are preserved even if a deviation from outside changes the entry
time or prevents entry. The whole live set being protected gives
the immediate zero solution.

The routing restriction gives a test for the remaining issue. In
the [logical tour construction](uniform-subgame-perfection-positive-navigation.md#a-deterministic-tour-with-credible-routes)
one needs routes at the continuation prices attained along the tour.
Section 4 supplies them at every common minimizing price and at higher
vectors. It remains to force sufficiently low routing thresholds or
to select a tour and its routes jointly. A terminal route between
two equal prices earns zero physically until it exits. Even composing
arbitrarily many such routes gives no decrease of live mass. The
separate [degree descent](uniform-subgame-perfection-positive-descent.md)
resolves nonnegative recursive games using a cost that also charges
unsupported public successors.
