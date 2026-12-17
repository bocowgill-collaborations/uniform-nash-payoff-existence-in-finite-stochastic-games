# Terminal and uniform subgame perfection in signed recursive games

**Theorem (paper proof).** Fix a game in the [finite public model](target-and-sources.md)
with finitely many live states, zero rewards at every live state, and absorbing
states paying permanent vectors of either sign. The transitions between live
states and into absorbing states are unrestricted. Write $F$ for the permanent
vector on absorption and put $F=0$ on infinite live play. For each fixed
state-indexed vector $v$, the following properties are equivalent.

1. For every $q>0$ there is one independent public behavioral profile $\pi$
   with $\|\mathbb E_{s,\pi}F-v(s)\|_\infty\le q$ for every initial state $s$.
   At **every** feasible history $x$, every unilateral behavioral continuation
   has expected $F_i$ at most $\mathbb E_{x,\pi}F_i+q$ for its player $i$.
2. The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target)
   holds for $v$, with the same profile for all roots and all histories at
   each tolerance, a common root cutoff, and possibly different continuation
   cutoffs at different histories.

Both tests start a fresh trajectory with the recorded history retained.
Property 1 concerns actual infinite-play payoffs, including the zero outcome
on perpetual survival. It is stronger than just requiring inequalities for
finite trees with assigned continuation labels. The theorem reduces the
existence question in this class to existence for the terminal game.
Subtracting the same vector from every stage reward gives the corresponding
result for a constant live reward vector, with that vector paid on infinite
live play in the terminal test.

For $2\Rightarrow1$, fix a profile and a deviation. Realized averages
converge pathwise to $F$ and are uniformly bounded. Take limits in each
root and history inequality, separately for each fixed deviation. The
converse has to control deviations chosen anew for each horizon. We
construct a new profile by occasionally switching to a continuation of
$\pi$ at the same state. Negative deviation values force some probability
of absorption in finite time. We schedule the switches so that each player
can use this fact under their own deviations, even when other players
interrupt the schedule.

## 1. Terminal values and finite absorption tests

Let $p$ be the number of players and $B\ge1$ a bound on the absolute
prizes. Fix $\varepsilon>0$, put $d=\min\{B/4,\varepsilon/16\}$ and take a
witness $\pi$ to property 1 at $q=d$. For every feasible reference history
$x$ put
$$
 b_i(x)=\mathbb E_{x,\pi}F_i,\qquad
 D_i(x)=\sup_{\tau_i}\mathbb E_{x,\tau_i,\pi_{-i}}F_i.
$$
These numbers are in $[-B,B]$, agree with the prize at absorbing histories,
and satisfy $b_i\le D_i\le b_i+d$. For the next reference history
$x'=(x,a,s')$,
$$
 b_i(x)=\mathbb E_{\pi(x)} b_i(x'),\qquad
 D_i(x)=\max_{a_i}\mathbb E_{a_i,\pi_{-i}(x)}D_i(x').                  \tag{1}
$$
The expectations include the actual successor law. For the second equality,
condition any continuation on the first observation for the upper bound.
For the reverse bound use the maximizing first action and paste arbitrarily
accurate continuations at the finitely many possible children. This also
covers actions outside the prescribed support.

If $x$ is live and $D_i(x)\le-d/2$, every $i$-deviation has eventual
absorption probability at least $d/(2B)$, since its expected prize is at
least $-B$ times this probability. Put $\alpha=d/(4B)$. There is a finite
$K(x,i)\ge1$ by which **every** such deviation has absorption probability
at least $\alpha$. Indeed the sets of deviations giving probability
strictly greater than $\alpha$ by date $k$ are open in the product of
behavioral simplexes and increase to cover it. The probabilities depend
continuously on finitely many coordinates, and the product is compact.

For each integer $k\ge1$ choose $\eta_k>0$ with
$$
 E:=p\sum_{k\ge1}\eta_k\le d/4.
$$
For each live state and each $k$, choose a finite $\eta_k$-net in sup norm
of the pairs $(b(x),D(x))$ ending there, using actual reference histories
as representatives. Boundedness in finite dimension gives these nets.
Fix a deterministic choice of a nearby representative for every $x,k$.
Let $K_k$ be the maximum of 1 and all $K(x,i)$ defined above for the
representatives of levels $1,\ldots,k$ and all players satisfying the
negative-value test there. Each $K_k$ is finite, and no growth bound on the
nondecreasing sequence is needed.

## 2. One public rule for interruptions

At a physical history $h$ keep a reference history $x$ ending at its actual
state, integer counters $c_j\ge1$ for all players, and either no active
block or one active block of index $k$ with a positive remaining duration.
At an original root start with $x=h$, all counters one and no active block.
At a later history use the memory inherited from the preceding transition,
**before** the following pre-action decisions.

* At an absorbing state clear the block and use $\pi$ at the reference.
* At a live state consider all $j$ with $D_j(x)\le-2d$. If a block of
  index $k$ is active, restrict consideration to $c_j<k$. If there is
  an eligible player, choose one of smallest counter, breaking ties by a
  fixed order. Call this a start for $j$. Discard any active block, set
  $\ell=c_j$, increment $c_j$, replace $x$ by its level-$\ell$
  representative at the same state, and start a block of index $\ell$
  with $K_\ell$ dates remaining.
* Repeat this test immediately with the **new** quotes, before playing.
  When no player is eligible, play $\pi(x)$ using independent draws. Append
  the actual joint action and successor to $x$. Reduce the remaining duration
  of any block by one, clearing it at zero. This is natural completion.
  At the next live date test again before acting.

An uninterrupted block runs for exactly its assigned duration unless
absorption intervenes. A chain consists of a start and all its subsequent
interruptions through the first natural completion or absorption. Along
the chain the indices strictly decrease. A player who starts a block of
index $k$ has next counter $k+1$, so cannot start another in that chain.
Thus any chain has at most $p$ starts, including zero-duration interruptions.
In particular each pre-action procedure terminates. A start of index $k$
and its chain finish within $pK_k$ physical dates. At completion we count
the arriving reference history as the endpoint, before any new starts.

This rule defines a single profile $\sigma$ on all feasible records.
Each reference extension is feasible because the physical state, action
sets and transition law coincide there. All switches and counters are
deterministic functions of the public record, including after histories
of zero probability. A deviation can use the whole record even when the
reference has been replaced.

## 3. A bound on starts under a unilateral deviation

Fix any physical history $h$, player $i$, and behavioral continuation of
$i$ against $\sigma_{-i}$. Let $x_h$ be the inherited reference. View each
switch as a separate instant, with a quote just before and just after it.
An ordinary action and transition form one more step. There are at most
$p+1$ steps per physical date, so one may insert idle steps to use a
deterministic grid. Write $A$ for the sum of the $\eta_k$ charged at
switches since $h$. Each player starts each index at most once, so
$0\le A\le E$ on every path. By (1)
$$
 Y=D_i(x)-A
$$
is a supermartingale on this grid, taking values in $[-B-E,B]$. At a
switch $D_i$ increases by at most its charge. On a physical step conditional
on the entire record, the opponents use the reference prescription and
any action of $i$ satisfies the inequality in (1). Under compliance, the
expected change of $b_i$ on a physical step is zero and its absolute change
on a switch is at most the charge. In particular at any deterministic
physical date, before or after its pre-action decisions,
$$
 \mathbb E_{\tau_i,\sigma_{-i}}D_i(x)\le D_i(x_h)+E,\qquad
 \big|\mathbb E_\sigma b_i(x)-b_i(x_h)\big|\le E .                    \tag{2}
$$

Consider a start for $i$ from $h$ onward. Call it successful if, from the
instant just before its switch through the endpoint of its chain, either
absorption occurs or the raw reference quote $D_i$ ever reaches $-d$ or
higher. Both sides of every switch and the last arrival are tested.
Conditional on the record just before this start, its probability of
success is at least $\alpha^p$.

To prove the bound, consider any start in this chain before success,
including an interruption by another player. The raw quote for $i$ just
before the switch is below $-d$. Just after the switch it is at most
$-d+\eta_k\le-d/2$ for the new block index $k$. For this representative,
following the reference without further switches for $K_k$ dates forces
absorption with probability at least $\alpha$ under the given deviation.
More precisely, use the deviation with its recorded past up to the next
interruption and extend it arbitrarily in the uninterrupted reference
experiment after that stopping event. Until the interruption the two
experiments agree, including the observation that triggers it. Thus in
the actual block the probability of success by its end **or** a further
interruption before success is at least $\alpha$. A quote crossing on
arrival before an interrupting switch already counts as success. A crossing
caused by the switch counts in the new block. If there can be at most $r$
starts left including the current one, induction gives success probability
at least $\alpha^r$. For $r=1$ interruption is impossible. For $r>1$ the
interruption cases have conditional success probability at least
$\alpha^{r-1}$, and the immediate successes have probability one of ultimate
success. This proves the claim since $r\le p$.

Successes are scarce. The chains starting for $i$ have disjoint interiors
because $i$ cannot interrupt its own chain. There can be at most one success
charged to absorption. Every other success contains a passage of $Y$ from
at most $-2d$ to at least $-d-E$. The expected number of such disjoint
passages is at most $(2B+E)/(d-E)$. Indeed, hold one unit of $Y$ from the
first observation at or below the lower level until the first observation
at or above the upper level, then repeat. This counts at least as many
completed passages as any disjoint choice. Through any finite grid time
the predictable holding strategy has expected gain at most zero. Each
completed passage gains at least $d-E$, and the one unfinished holding
can lose at most $2B+E$. Take the increasing limit of the counts.

Let $T_i$ be the number of future starts for $i$, including any at the
initial pre-action procedure at $h$. Summing the conditional success bound
at the successive starts gives
$$
 \mathbb E_{\tau_i,\sigma_{-i}}T_i
 \le C:=\alpha^{-p}\left(1+\frac{2B+E}{d-E}\right).                 \tag{3}
$$
Indeed the probability that the $m$-th start occurs and succeeds is at
least $\alpha^p$ times the probability it occurs. Sum over $m$ by monotone
convergence. No bound on the number of starts for a different player
under this deviation is needed.

## 4. Physical payoff bounds

For $N$ dates from $h$, let $L_i(N)$ count live dates with $D_i(x)\le-2d$
at the final pre-action reference, after all switches. On any such date
there must be an active block of index at most the current $c_i$, since
otherwise $i$ would still be eligible. Put $u=c_i(h)$ before the initial
tests. On $T_i\le m$ all such indices are at most $u+m$. Across the entire
play each index can have at most $p$ blocks and each lasts at most its
assigned duration, including a partial block inherited at $h$. Hence for
every integer $m\ge1$,
$$
 \frac{\mathbb E L_i(N)}N
 \le \frac{p(u+m)K_{u+m}}N+\mathbb P(T_i>m)
 \le \frac{p(u+m)K_{u+m}}N+\frac C m.                               \tag{4}
$$
This is where the priority rule matters. Other players can run arbitrarily
many long blocks, but their large indices cannot delay a test of a low
quote for $i$.

At an absorbing date the reward equals $D_i(x)$. At a live date the reward
is zero, bounded above by $D_i(x)+2d$ except for the dates counted in
$L_i(N)$, where an extra $B$ suffices. The date of transition into an
absorbing state has the live reward, as in the state-action convention of
the model. Summing (2) and (4) gives, for every $N$ and every deviation,
$$
 \gamma_i^N(h,\tau_i,\sigma_{-i})
 \le D_i(x_h)+E+2d+
 B\left(\frac{p(u+m)K_{u+m}}N+\frac C m\right).                     \tag{5}
$$
Choose $m$ so that $BC/m\le d/2$, then $N$ large enough for the other
term in parentheses times $B$ to be at most $d/2$. The upper bound becomes
$D_i(x_h)+E+3d$ uniformly over all horizon-dependent deviations. A policy
specified only through the horizon can be extended arbitrarily afterward.

For compliance, (3) applies to every player simultaneously, so there are
almost surely only finitely many switches. We show that the inherited
reference values $b_i(x)$ then converge almost surely to the actual $F_i$.
From any fixed reference start under $\pi$, they are the conditional
expectations of $F_i$ given the successive observations and converge to it
by bounded martingale convergence, since the full play determines $F_i$.
In the switched play consider each possible finite public record just
after a switch, and also the initial record at $h$. From that record
couple to uninterrupted reference play until the next switch. On the
event of no further switch the plays coincide forever, so failure of
convergence on that event has probability zero. There are countably many
such records. This argument avoids conditioning the reference law on
having made its last switch.

Bounded convergence and (2) now give
$$
 \left|\mathbb E_{h,\sigma}F_i-b_i(x_h)\right|\le E,\qquad
 \gamma_i^N(h,\sigma)\longrightarrow\mathbb E_{h,\sigma}F_i.
$$
In particular for all sufficiently large $N$ the honest average is within
$E+d$ of $b_i(x_h)$. Combining this with (5) and $D_i-b_i\le d$ bounds
regret by $5d+2E\le\varepsilon$. The cutoff can be chosen for all players
at this $h$ by a finite maximum. The proof used a fresh law from arbitrary
inherited memory, so it applies also to all zero-probability histories.

At a root $s$, $x_h=s$ before any switches and $b(s)$ is within $d$ of
$v(s)$. The honest payoff error is therefore at most $2d+E\le\varepsilon$.
Take the maximum of the finitely many root cutoffs. The public rule uses
one $\pi$ and one set of nets for this tolerance at every root and after
every history. This proves $1\Rightarrow2$. $\square$

If only a sequence of terminal profiles with vanishing all-history regret
is given, first pass to a jointly convergent subsequence of their honest
root vectors in the finite payoff box. Its limit gives the single $v$ in
property 1. The unresolved selection step for general signed recursive
games is to obtain those terminal profiles. The proof above uses the
zero live reward in (5) and in the finite absorption tests. Both steps
extend when the game forces convergence of realized averages under every
profile.

## Extension to games with convergent realized averages

**Corollary.** Suppose that from each state, under every behavioral profile,
the realized vector of Cesàro averages converges almost surely. Let $F$ be
this limit, with $F=0$ on all nonconvergent paths.
Then properties 1 and 2 are equivalent for every fixed $v$.
The convergence hypothesis is equivalent to the following finite test.
Regard joint actions as the actions of a single controller. For every
deterministic stationary policy and every recurrent class of its Markov
chain, assign its invariant mean reward vector to the states of that class.
All assignments to the same state must agree.

### The finite test and uniform bounds

Necessity follows by alternating two policies that assign different vectors
to the same state $s$. Each policy returns to $s$ almost surely from its
class. Starting at $s$ in block $k$, run the selected policy for at least
$k$ times the elapsed number of dates and at least one date. Choose this
length at block entry large enough that the block average is within $1/k$
of the class mean with conditional probability at least $1-2^{-k}$. Such
a length exists by the finite irreducible chain ergodic theorem, including
for periodic classes. Record the endpoint, continue that policy to the
first visit to $s$ at or after the endpoint, and start the next block
there with the other policy. All starts are finite almost surely. The
probabilities of the exceptional block averages are summable, and at
the recorded endpoints the prior dates affect the average by at most
$2B/(k+1)$, where $B\ge1$ bounds all absolute stage rewards. The two
subsequences thus have different limits almost surely. The deterministic
joint policy uses only public observations and factors into individual
pure strategies.

For sufficiency let $r(s)$ be the common assigned vector, taking zero at
unassigned states. The following elementary control bound will give both
convergence and uniform estimates. For a bounded scalar reward $w(s,a)$
of invariant mean zero in every recurrent class of every deterministic
stationary policy, there is a bounded function $H$ with
$$
 w(s,a)\le H(s)-\sum_{s'}P(s'\mid s,a)H(s')\qquad\text{for all }s,a.    \tag{6}
$$
Indeed for any fixed such policy with transition matrix $P_0$ and reward
column $w_0$, the equation $w_0=(I-P_0)h$ is solvable. The left nullspace
of $I-P_0$ is spanned by the class invariant distributions, by the transient
and recurrent decomposition of a finite Markov chain. In particular
$\sum_{t\ge0}\beta^tP_0^tw_0$ has sup norm at most $2\|h\|_\infty$ for
$0<\beta<1$ by telescoping. There are finitely many deterministic stationary
policies. At every $\beta$ the discounted optimal total for the joint
controller is attained by one of them, by maximizing in the discounted
Bellman equation. The optimal totals are therefore bounded independently
of $\beta$. Along a sequence $\beta\uparrow1$ take a convergent subsequence
and pass to the limit in the Bellman inequalities to obtain (6).

Apply (6) to each sign of $g_i(s,a)-r_i(s)$ and also to
$$
 w_*(s,a)=\sum_{s'}P(s'\mid s,a)\mathbf 1_{\{r(s')\ne r(s)\}} .
$$
All these rewards have the required zero means because $r$ is constant
on every recurrent class with its assigned mean. Summing (6) and taking
expectations gives finite constants $A_0,J$, uniform over all starting
histories, profiles and horizons, such that
$$
 \left|\mathbb E\sum_{t=1}^N(g_i(s_t,a_t)-r_i(s_t))\right|\le A_0,
 \qquad
 \mathbb E\sum_{t\ge1}\mathbf 1_{\{r(s_{t+1})\ne r(s_t)\}}\le J.        \tag{7}
$$
One may use twice the largest sup norm of the respective functions $H$,
and monotone convergence for the second bound. Hence $r(s_t)$ stabilizes
almost surely. Pathwise, the sum of the right side of (6) equals the
bounded boundary difference $H(s_1)-H(s_{N+1})$ plus the sum of the
bounded martingale differences
$H(s_{t+1})-\sum_{s'}P(s'\mid s_t,a_t)H(s')$. Their average tends to
zero almost surely by the martingale strong law. Using both signs gives
convergence of the realized averages to the eventual $r(s_t)$. This
proves sufficiency of the test from every fresh start.

### Changes to the scheduled switches

The easy direction again follows by bounded convergence. For the other
direction use the same $b,D$ and (1), since removing any finite prefix
does not affect the limiting average. The rules and estimates above apply
with the following changes.

* At a state $s$ with $D_i(x)\le r_i(s)-d/2$, every $i$-deviation must
  have probability at least $d/(4B)$ of a future change in $r$. Indeed,
  on no change its terminal value is $r_i(s)$ almost surely, and a change
  can lower it by at most $2B$. Compactness as in Section 1 gives a
  finite deadline for a change with probability at least
  $\alpha=d/(8B)$. Use these tests to define $K_k$.
* Run the live rule in every state, with eligibility
  $D_j(x)\le r_j(s)-2d$. A transition changing $r$ ends the chain and
  clears the active block before any starts at the arriving state.
  In the chain of a start for $i$ at state $s$, success means a change of
  $r$ or reaching $D_i\ge r_i(s)-d$. Prior to success the vector $r$ stays
  fixed, including during switches. Thus the pre-switch and post-switch
  inequalities of Section 3 give the new finite test at each interruption.
  The same induction gives success probability at least $\alpha^p$.
* Each success by a change of $r$ uses a distinct transition for this
  player. Its expected total count is at most $J$. For the other successes,
  group starts by $z=r_i(s)$. Each group gives disjoint passages of the
  same supermartingale $Y$ from at most $z-2d$ to at least $z-d-E$.
  Summing the upcrossing bounds over at most $|S|$ groups gives (3) with
  $C=\alpha^{-p}(J+|S|(2B+E)/(d-E))$.
* Count dates with $D_i(x)\le r_i(s)-2d$ in (4). At every other date
  $r_i(s)\le D_i(x)+2d$, and on a counted date an extra $2B$ suffices.
  By (7) the resulting bound is
  $$
  \gamma_i^N(h,\tau_i,\sigma_{-i})\le
  D_i(x_h)+E+2d+\frac{A_0}{N}
  +2B\left(\frac{p(u+m)K_{u+m}}N+\frac C m\right).
  $$
  Choose $m$ and then $N$ so the terms after $2d$ sum to at most $d$.

Under compliance (3) again ensures finitely many switches almost surely.
The last-switch coupling applies because the limit of averages is
unchanged by the discrepancy between the two finite pasts. Section 4 now
gives the same $5d+2E$ regret and $2d+E$ root error bounds, with the same
order of quantifiers. $\square$

The finite test can fail already in a repeated game where two constant
action profiles yield different rewards. Its failure concerns this
extension of the transfer, leaving the general selection problem open.

## Adding pauses at state-specific terminal prices

**Corollary.** Take any solved game passing the finite convergence
test above, including a solved signed recursive game. Choose retained
profiles $\pi^k$ with vanishing all-history terminal errors and a
common limiting root vector. Write $D_i^k$ for (1) in that game.
By a subsequence fix the limits
$$
              m_i(s)=\lim_k\inf_{x:\ s_x=s}D_i^k(x)
$$
simultaneously for all players and states. At any state one may add
actions of player $i$ that against all ordinary rival tuples keep
the state fixed and give that player at most $m_i(s)$. All other
players' receipts on such a pause and all effects of simultaneous
pauses are arbitrary. The enlarged game has the unrestricted target
at the same limiting root vector. It need not itself pass the
convergence test.

Fix the small parameter $d$ above, choose a retained witness with
terminal errors, root errors and errors of the displayed infima all
at most $d$, and use the scheduled-switch construction with that
witness. For a definite choice within any requested tolerance one
may take $d=\min(B/4,\varepsilon/16)$ and the same $E$ as above.
At a date perform the pre-action tests and prescribe the retained
actions. On a single pause keep the current reference **after**
the tests and freeze the counters and remaining duration. On the
next date the same tests make no further switches because they
already ran to exhaustion at the same state. An ordinary tuple
advances everything as above. On simultaneous pauses initialize
the rule afresh at the actual successor. This last event has
probability zero in every unilateral comparison, and its rule
specifies the inherited continuation after any such history.

Against an arbitrary deviation from any inherited record, the
expected reference price at each pre-action date after the tests
is still at most $D_i^k(x_h)+E$. A pause keeps the price fixed
and all other comparisons used in (2) persist. The expected
reward on a pause by the deviator is at most the current price
plus $d$, directly by the infima. On ordinary dates we need the
low-quote count (4) only for those ordinary dates.

Indeed fix a physical deadline $N$. Erase all pauses and append
retained play after the last resulting ordinary record until
there are $N$ ordinary dates. These dates have the law of a
retained unilateral continuation against the scheduled-switch
profile. Conditional on the next ordinary date and its preceding
physical record, the rivals still draw the prescribed independent
product at the corresponding retained history. This holds because
whether a date is ordinary is determined by the deviator's own
action almost surely. The prescribed record and counters agree
with those of the retained process, since a sequence of pauses
applies the pre-action tests only once. If the inherited memory
follows a pause, begin the retained rule with those already tested
counters and reference. The proof of (4) applies to such an
initial memory by the same chain and upcrossing bounds. Conditional
on needing an appended date use fresh compliant draws from that
retained record. Mixing the next own actions over these cases
gives the required behavioral policy by induction, as in the
[public simulation argument](uniform-subgame-perfection-public-emulation.md#the-comparison-at-a-deterministic-deadline).
Consequently the expected count of low-price ordinary dates among
the physical $N$ dates is at most the bound for the padded list
of length $N$.

The upper inequality (6) for $g_i-r_i$ on ordinary dates still
telescopes with the same boundary cost $A_0$, since a pause leaves
the state and hence the bias fixed. On ordinary dates use $r_i(s)$
at most the current price plus $2d$ except for the low-price count,
where the extra $2B$ suffices. On pauses use the actual reward
bound just proved. This gives the same finite-average upper bound
as in the preceding corollary, for every horizon-dependent policy,
including one that never resumes ordinary play. Under compliance
from the inherited memory every subsequent date is ordinary.
The same honest convergence, regret, and root estimates complete
the proof. $\square$

## A shorter route with one targeted tree per player

The [separation theorem](uniform-subgame-perfection-terminal-closure.md#a-normal-tree-and-one-targeted-tree-per-player)
allows a proof of the same transfer without interruptions or upcrossings.
It uses the finite test and (7) above. Let $X_s$ be the set of all limits
of honest terminal values from $s$ along profiles on the tree from $s$
whose all-history terminal regrets tend to zero. Under property 1 these
sets contain $v(s)$ and are compact by diagonal choice. Uniformly over
all such trees and all their histories, the distance of $b(x)$ from
$X_{s_x}$ tends to zero as the regret bound tends to zero. Otherwise
reroot at offending histories, pass to a common state and a convergent
sequence of values, and use the defining limit property of that menu.

Fix the desired separation tolerance $\theta>0$, a state $s$ and $z\in X_s$.
Take $0<d\le\min\{B/4,\theta/8\}$ and a terminal witness $\pi$ from $s$
with regret at most $d$, root within $d$ of $z$ and all its labels $b$
within $d$ of the menus. Use only its feasible reference histories in
the nets. The normal tree is $\pi$ with labels $b$. Equation (1) gives
the bounded stopping comparisons by optional sampling, since
$b_i\le D_i\le b_i+d$. Under compliance the realized averages converge to $F$,
and $b(x)$ converges to $F$ almost surely as well. Thus the cumulative
reward minus the sum of the pre-action labels, divided by time, tends
to zero. The supremum over dates and players of the absolute cumulative
discrepancy minus $\theta$ times the date is finite almost surely, and
one finite bound covers it with probability at least $1-\theta$.

For the tree targeting $i$, use just the counter for $i$ and trigger
only at $D_i(x)\le r_i(s_x)-2d$ when idle. At its $k$-th start replace
$x$ by its level-$k$ representative and run for $K_k$ dates or until
$r$ changes, regardless of quote changes. Use the inherited $b(x)$ before the
pre-action procedure as labels. Their expected change through any
bounded stopping time from any history is at most $E$ in absolute value
under compliance. Under a unilateral deviation by **any** player $j$,
their expected $j$ coordinate at that time is at most the initial
$D_j+E\le b_j+d+E$ by the supermartingale of Section 3. Both bounds
hold by optional sampling on the padded grid. The labels stay within
$d$ of the menus, even on paths with infinitely many switches.

Under an $i$-deviation the finite test at each start gives conditional
probability at least $\alpha=d/(8B)$ of a change in $r$ within that
block. There are no interruptions. Each success uses a distinct change,
so (7) gives $\mathbb E T_i\le J/\alpha$ by summing over starts. With
$C=J/\alpha$, $u=1$ the last physical bound in the corollary therefore
applies from the root of this tree. For all large horizons the bound is
at most $D_i(s)+E+3d\le z_i+5d+E\le z_i+\theta$.
These trees pass the separation theorem, giving
$X\subseteq\mathcal F(X)$ and the unrestricted target for the original
$v$. The direct proof above instead provides an explicit schedule
implementing the transfer from a single terminal witness at each accuracy.
