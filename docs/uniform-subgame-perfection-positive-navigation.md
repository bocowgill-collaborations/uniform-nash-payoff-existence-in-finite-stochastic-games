# Strategic movement between safe regions in nonnegative recursive games

Consider the [finite public game](target-and-sources.md) with zero live
rewards and permanent prizes in $[0,B]^I$, $B\ge1$. Let $S$ denote its
nonempty set of live states. Games with only absorbers are immediate.
Write $F$ for the permanent prize on absorption and zero on
perpetual survival. Use the actual successor law throughout. For a scalar
function $z$ on the live states, write
$$
 T_i^z(s,a)=
 \sum_{t\in S}P(t\mid s,a)z(t)
 +\sum_{t\notin S}P(t\mid s,a)R_i(t)
$$
and extend this expression to mixed tuples by expectation. A safe tuple
has zero probability of absorption.

**Navigation theorem (paper proof).** The [unrestricted target](uniform-subgame-perfection.md#exact-target)
holds if one player can force an almost sure visit from any live state
to any desired live state against all rival policies using actions that
keep play live against every rival tuple. In particular it suffices that
for each nonempty proper $C\subset S$ there is a state $s\in C$ such
that against each pure rival tuple at $s$ some universally safe action
of this player gives positive probability of leaving $C$. The action
can depend on the rival tuple in this test. All other
actions and all nonnegative prizes are unrestricted. Different players
can also administer routes under the joint test below. The
[relabeling theorem](#relabeling-successors-using-state-specific-prices)
permits local routes to a chosen subset of trial states.

**Averaging theorem (paper proof).** Independently, the same target
holds under the following conditions.

1. Retain a nonempty set $A_i^0(s)$ of actions for each player at each
   live state. Each omitted action must pass the test in Section 3.
   It suffices to have one retained witness sequence and convergent
   subsequence passing that test. One may retain all actions.
2. Choose a set $J$ of players and a full-support independent product
   $\mu$ on their retained actions at each state. Average the transition
   rows over these draws. For every $j\in J$ there is a nonnegative
   function $l_j$ on $S$ such that for each retained tuple $a$ of the
   remaining players,
   $$
   T_j^{l_j}(s,a,\mu)=l_j(s),\qquad
   T_j^{l_j}(s,a,b_j,\mu_{-j})\le l_j(s)
                 \quad(b_j\in A_j^0(s)).                         \tag{1}
   $$
   Here $\mu_{-j}$ denotes just the other members of $J$. For example,
   a player receiving the same nonnegative amount on all exits can use
   that amount as $l_j$.
3. In the averaged game there is no nonempty proper subset of $S$ in
   which at every state some retained tuple of the remaining players
   keeps the process inside the subset almost surely.

The test in condition 3 can hold when the original game has several
disjoint or overlapping regions that players can keep closed indefinitely.
Players in $J$ can affect both the transition law and the prizes, including
one another's payoffs. With $J$ empty and all actions retained this is
the [controlled-return theorem](uniform-subgame-perfection-positive-regeneration.md).

## A deterministic tour with credible routes

Order the live states in a cycle. Form a logical game using the actual
actions, probabilities of absorption and terminal laws at each scheduled
state. On survival move to the next scheduled state, whatever the
physical live successor would have been. This game meets the hypotheses
of the [controlled-return theorem](uniform-subgame-perfection-positive-regeneration.md).
It thus has a fixed vector $v$ and for each $e>0$ a profile $\pi$ with
terminal regret at most $e$ after every logical history and honest
terminal root values within $e$ of $v$. Indeed, for a fixed deviation,
pass to the limit in its Cesàro inequalities by bounded convergence.

For a feasible live logical record $h$, let $u_j(h)$ be its honest
expected terminal payoff and let $D_j(h)$ be the supremum over full
unilateral continuations of $j$ in the logical game. We have
$u_j(h)\le D_j(h)\le u_j(h)+e$. With the permanent prize as the value
of an absorbing child, the Bellman comparisons are
$$
 D_j(h)=\max_{a_j}\mathbb E_{a_j,\pi_{-j}(h)}D_j(h').
$$
Conditioning gives one direction and pasting near-best replies at the
finitely many children gives the other. Put
$$
 m_j(s)=\inf_{h:\ s_h=s}D_j(h),\qquad m_j=\min_{s\in S}m_j(s).
$$
Here the second symbol is a scalar, the infimum over **all** live
logical records, including those off path.

### Joint test for routing products

For a desired logical record $h$ and actual live state $r$ consider
independent products $y$ at $r$ with zero absorption probability and
$$
        T_j^{\,m_j\mathbf1}(r,a_j,y_{-j})\le D_j(h)
           \qquad\text{for all players and all pure rows}.        \tag{A}
$$
Make a directed graph on the physical live states by including $r\to t$
when some such product at $r$ gives positive probability to $t$.
The graph is allowed to depend on the desired record. Suppose **from
each live state there is a path to the scheduled state of $h$**, for
every live record $h$ of each selected logical witness as $e\downarrow0$.
The destination itself needs no routing product. This joint test
suffices for the unrestricted target.

For each $h$ fix a product at every non-target state giving positive
probability to a state closer to the target in this graph. Under these
prescriptions a target is reached almost surely. Indeed for this fixed
$h$ there is a positive minimum of the finitely many probabilities of
getting closer. There is therefore a positive chance of reaching the
target within $|S|$ steps from any state. Iterate the bound. No common
bound over logical records is required.

Choose $\xi_k>0$ for $k\ge1$ with $\sum_k\xi_k\le e$, and for each
$j,k$ choose a live logical record $h(j,k)$ with $D_j(h(j,k))\le
m_j+\xi_k$. Maintain a desired logical record and a counter initially
one. At an original root take the logical root of that state.

* If the physical state agrees with the desired state, play $\pi(h)$.
  On survival append the actual action tuple and the **scheduled**
  successor to the logical record. The actual physical state for the
  next decision is the one drawn by the game.
* Otherwise use the chosen routing product. When the realized tuple
  is supported, retain the desired record. On an unsupported tuple
  with live successor, choose by fixed priority a player $j$ whose
  action was unsupported, change the desired record to $h(j,k)$ and
  increase the counter by one. Route from the actual successor using
  the new record's graph.

At a scheduled step a physical survival has positive probability only
if the logical survival does also. At a routing step a supported tuple
cannot absorb. These rules therefore specify feasible references on
all feasible public histories, including after arbitrary deviations.
All actions use the existing public observations and independent draws.

Under compliance each route arrives almost surely. A countable union
over successive scheduled trials suffices even when the durations have
no common mean bound. Starting from any physical record with desired
logical record $h$, the expected terminal payoff is consequently $u(h)$.
Under a deviation by $j$ use $D_j(h)$ throughout a route and the actual
prize after exit. At a trial the expected next price is at most the
current one by the logical Bellman inequality. This conditions on the
whole physical past, so the deviator may use information gathered while
routing. During a route a supported own action keeps the price fixed
almost surely. On an unsupported action the deviator is the only
possible owner and the expected next price is at most
$$
        T_j^{\,m_j\mathbf1}(r,a_j,y_{-j})+\xi_k
                    \le D_j(h)+\xi_k .
$$
The charge occurs at most once per counter value, even when the next
override precedes arrival at the replacement target. Absorption takes
priority over every memory update. Sum to any deadline. By nonnegativity
the expected prize on exits through that deadline, zero on survival,
is at most $D_j(h)+e$. The physical average is bounded above by the
credited prize on every path. This covers a deviation that keeps play
live forever, changes the date of a trial, changes the actual successor
or deviates again while implementing a replacement.

Honest physical averages converge to the actual terminal payoff in
expectation from each history. Taking $e$ less than a quarter of the
requested tolerance gives that history's cutoff for all deviations,
including those chosen anew for every horizon. The original roots
approximate the same $v$ as in the logical game. Taking the maximum of
their cutoffs proves the joint test.

### Why unilateral navigation suffices

Suppose first $|S|\ge2$ and player $i$ has the ability in the theorem.
At every state this player has at least one action safe against every
rival tuple. Hence at a scheduled live state $s$,
$m_i(s)\ge m_i(s^+)$ where $s^+$ is the next scheduled state, by using
that action and the Bellman inequality. Around the cycle this makes
all these infima equal to $m_i$. Take a sequence of logical records at
$s$ approaching that infimum, and extract a converging subsequence of
their prescribed rival products. The limiting product $q_{-i}(s)$
satisfies
$$
        T_i^{\,m_i\mathbf1}(s,a_i,q_{-i}(s))\le m_i
                           \quad\text{for every }a_i.              \tag{B}
$$
Indeed before taking limits each surviving child price is at least
$m_i$.

At each route state prescribe a pure safe action of $i$ and the rivals'
product $q_{-i}(s)$. For $i$ use (B). For any other player $j$ an
override is safe because $i$'s prescribed action is safe against all
rivals, so the left side of (A) is just $m_j$. The graph for (A)
therefore contains the transitions of every pure safe action of $i$
against $q_{-i}$. It reaches every target by the navigation hypothesis.
For the stated cut condition, if there were states unable to reach a
target, their set would have a positive outgoing edge under a designated
safe action against some tuple in the support of $q_{-i}$, a
contradiction. Conversely the cut condition itself permits forcing
each target by independent randomization over safe actions. Starting from the
target, enlarge the reached set by using the cut condition on its
complement. At the new state give every universally safe action
positive probability. Finiteness gives a uniformly positive probability
of moving to an earlier layer against every rival tuple, so the same
finite-step geometric bound applies. No current rival action has to
be observed before playing.
For $|S|=1$ the logical game is the physical game. This proves the
navigation theorem. $\square$

### A test using only the game data

One can replace $m_j$ and $D_j(h)$ on the two sides of (A) by a
single common lower bound $p_j$ if
$T_j^{p_j\mathbf1}(r,a_j,y_{-j})\le p_j$ on the tested rows.
Indeed the unconditional prize contribution is then at most the
row hazard times $p_j$, hence also at most that hazard times $m_j$
when $p_j\le m_j$. For the logical tour start with $z^0_j=0$ and put
$$
 z_j^{n+1}(s)=\min_{x_{-j}\ {\rm independent}}\max_{a_j}
           T_j^{\,z_j^n(s^+)\mathbf1}(s,a_j,x_{-j}).
$$
The iterates increase in the payoff box by monotonicity. Their limit
is the least nonnegative fixed point by continuity and induction
against any nonnegative fixed point. The Bellman inequalities give
$D_j(h)\ge z_j^n(s_h)$ for every $n$ by induction. Thus
$p_j=\min_s\lim_n z_j^n(s)$ is an available bound. Strong connectivity
of the corresponding single graph suffices. This permits routes
administered by several different players, including mixed safe products.

For example, at every live state let player 1 have an action moving
to the next state of a cycle against every rival tuple. In addition
allow arbitrary actions, including ones that hold in place, move to a
different state chosen by rivals, or give positive probability to
arbitrary permanent prizes. The navigation theorem applies even if
players strictly disagree about the desired exit and all these other
actions remain available at every trial.

Movement can require mixing. For example give player 1 two safe
actions labeled by bits, and label each rival tuple by a bit, using
both labels at every state. Under a safe action advance to the next
state if the bits match and stay otherwise. Give player 1 any additional
actions with positive hazard against some tuple. A known pure safe
action can be blocked, whereas fair independent bits advance with
probability $1/2$ at every date against every policy.

## Relabeling successors using state-specific prices

**Theorem (paper proof).** Choose a nonempty set $T\subseteq S$ of
trial states. At a trial state $s$ keep every action and permanent
outcome and replace each possible live successor $r$ of $(s,a)$ by
a designated label $t=\varphi(s,a,r)\in T$. Sum the probabilities
of outcomes with the same label. Suppose this logical game has
all-history terminal equilibria of vanishing error, with a convergent
vector of honest root payoffs. This holds, for example, under any
of the [controlled-return and composition criteria](uniform-subgame-perfection-positive-regeneration.md).

Write $z_i(t)$ for the limit of the recursion from zero in this
logical game,
$$
 z_i^{n+1}(s)=\min_{x_{-i}\ {\rm independent}}\max_{a_i}
    \mathbb E_{a_i,x_{-i}}\left[
       R_i\,\mathbf1_{\rm exit}
       +z_i^n(\varphi(s,a,r))\,\mathbf1_{\rm live}\right].
$$
The expectation includes the action tuple and the actual successor
draw. As before $z_i(t)\le D_i(h)$ at every logical record ending
at $t$. For each $t$ choose a physical domain $A_t$ containing $t$.
Require that the domains cover $S$ and that every possible live
successor $r$ of a trial belongs to $A_{\varphi(s,a,r)}$. At each
$r\in A_t\setminus\{t\}$ choose an independent product $y^t(r)$ with
the following properties.

* The prescribed product is safe. Its positive-probability transitions
  permit a path to $t$ from every state of $A_t$.
* For each player $i$ and pure own action $a_i$ against this product's
  rivals, every possible live successor is in $A_t$, and
  $$
       T_i^{z_i(t)\mathbf1}(r,a_i,y^t_{-i}(r))\le z_i(t).          \tag{C}
  $$

Then the physical game satisfies the unrestricted target. In (C)
the conditional own prize on a positive-hazard row can be as large
as the floor at the **destination**. There is no bound on the
number of visits to a domain or overlap between domains.

At each physical start $r$ select once and for all a label $t$ whose
domain contains $r$, using $t=r$ for trial states. Initialize the
desired record at that logical root. On arrival at its label use
the logical prescription and append the actual joint action and
the relabeled successor on survival. During routing retain the
desired record whenever the new state is in its domain. If the state
leaves the domain on survival, use its original initialization rule.
This last case has probability zero under compliance and under each
unilateral deviation from any record, by the row condition. The
rule still defines all continuations following simultaneous changes.

Honest routes arrive almost surely by the same finite graph argument
as for (A). The distribution of the logical process is its prescribed
law, so the honest terminal value at any inherited history equals
$u(h)$ at its desired record. Conditional on any physical past at a
trial, the logical Bellman bound applies to the deviator's current
action, since the distribution after relabeling is exactly the logical
row. At a routing date with pending label $t$, put $d=D_i(h)$.
The conditional expected change of the upper price is
$$
            \mathbb E[(R_i-d)\mathbf1_{\rm exit}]\le0
$$
by (C) and $d\ge z_i(t)$. Thus the expected prize credited by any
deadline, zero on survival, is at most the initial $D_i(h)$. The
finite averages and all-history cutoffs follow as for (A), now
without a switching charge. At the roots take the limit vector of
the selected logical starts, using the same labels at every accuracy.
$\square$

For example take two trial states $A,B$ and two other states $P,Q$.
At $A,Q$ each of two players has a Guarantee action ensuring immediate
absorption with its own coordinate of $(3,1)$, regardless of the
other action. At $B,P$ use $(1,3)$. At each state let the entire
receipt on any Guarantee be the indicated vector. At $A$ allow
arbitrary other prizes and transitions with live successors in
$\{B,P\}$, and at $B$ with live successors in $\{A,Q\}$. Include
safe choices of each of these successors. At $P$ let a prescribed
pair of actions move to $B$, and at $Q$ to $A$. Allow other
non-Guarantee choices there to stay in place or move to that same
destination. In particular allow a self-loop at each.

Relabel $\{B,P\}$ as $B$ and $\{A,Q\}$ as $A$. The logical game is
a deterministic tour on survival, and its floors are exactly $(3,1)$
at $A$ and $(1,3)$ at $B$, by Guarantee for either side. Use the
two preimages as the domains. Condition (C) holds even though the
common minimum of the logical floors is only $(1,1)$ and cannot
price the Guarantee rows at either routing state. Physical safe
policies can have the two disjoint singleton traps, the class
$\{A,B\}$ or the overlapping class $\{A,B,P,Q\}$. The example
separates the two tests on game-data floors.

### Signed prizes and possible failures to arrive

The relabeling theorem also holds with permanent prizes in $[-B,B]^I$
and zero live rewards. Assume the same terminal equilibrium hypothesis
on the logical game, now with signed prizes. Compute $z_i$ starting
the iteration at $-B$ to retain monotonicity and the lower bound on
$D_i$. Keep (C), the cover, the safe paths and the successor conditions.
For every $i,t$ with $z_i(t)<0$ require that from every state in
$A_t$ each unilateral policy of $i$ during routing almost surely
reaches $t$ or absorbs. Equivalently, in $A_t\setminus\{t\}$ there
is no nonempty set in which at every state one pure action of $i$
against the given routing rivals keeps the next state in the set
almost surely. One direction uses these actions forever. In the
other direction successively delete states without such an action
for the remaining set. The deletion order and the least positive
probability of leaving a remaining set under a pure row give a
uniform positive probability of termination in at most $|S|$ steps.
Iterate in blocks, allowing history-dependent choices.

Use the very same routing prescriptions. We first prove a bound
on the **terminal** payoff of every fixed physical deviation from
any history. Consider the current route with logical record $h$
ending at $t$, including a zero-length route if already there.
Call the route interrupted if it absorbs before arrival or stays
live forever without arrival. In the latter case the physical
terminal prize is zero. Conditional on the physical past at route
entry, write $L$ for interruption. Then
$$
           \mathbb E[F_i\mathbf1_L]\le D_i(h)\Pr(L).               \tag{D}
$$
Indeed sum the row comparison (C) on the disjoint events of
absorption at successive routing dates. Replace $z_i(t)$ by the
larger $D_i(h)$. A perpetual stall either has probability zero
or $D_i(h)\ge z_i(t)\ge0$, so it satisfies the same comparison.

To turn (D) into a global bound, fix $\alpha>0$. Construct a
logical deviation using supplementary private simulation, later
averaged out. At every route entry sample the conditional outcome
of the physical deviation against the routing prescriptions. This
is a distribution on the countable set of finite arrival records
and interrupted outcomes, with one additional outcome for an
infinite stall. On arrival use the physical deviator's distribution
at that arrival for the next logical action. After the trial's
joint tuple and logical live successor have been observed, sample
the physical successor conditionally on its relabeled value and
the tuple. This is the original transition kernel restricted to
the corresponding preimage and normalized. A zero-probability
conditioning event needs only an arbitrary convention. A permanent
trial outcome is identical in the two games. At an interruption
switch instead to a logical unilateral continuation within $\alpha$
of $D_i(h)$, starting immediately at $h$, and end the simulation.

At each logical record the prescribed rivals draw independently
of this simulation and of the deviator's current choice. The
conditional distribution of the deviator's action given just the
logical record therefore defines a behavioral deviation with the
same finite-dimensional logical laws, hence the same terminal law.
The auxiliary simulation is used only to prove this comparison.
Up to interruption, projecting the sampled physical outcomes gives
the physical law through all completed trials, by induction on
their number. On infinitely many live trials both terminal payoffs
are zero. At the first interrupted route use (D) to bound the
physical contribution by the corresponding logical contribution
plus $\alpha$ times its probability, conditioning at route entry
before the interruption is sampled. Sum over disjoint first
interruptions. The total loss is at most $\alpha$, even with
unboundedly many trials and no bound on their physical duration.

Letting $\alpha$ tend to zero bounds the physical deviator by
the initial logical $D_i(h)$. The honest expected terminal payoff
is still $u(h)$ since every honest route succeeds almost surely.
Thus the logical all-history terminal errors and limiting root
vector transfer to the physical game. The
[signed recursive theorem](uniform-subgame-perfection-recursive.md)
now gives the unrestricted finite-average conclusion, including
horizon-dependent deviations. The sign qualification is needed
for this price argument. At a negative pending price a deviator
who can stay in a safe routing loop forever obtains zero.

## 1. A uniform positive probability forces almost sure absorption

Suppose every player receives a prize in $[\eta,B]$ at every absorber,
where $\eta>0$. Call a nonempty set $D$ of live states
protected if at each of its states there is a pure tuple for which all
unilateral changes, including compliance, keep the next state in $D$
almost surely. In the absence of a protected set, **every sufficiently
accurate all-history terminal equilibrium absorbs almost surely from
every history**.

To prove this, repeatedly delete from the remaining live states any
state with no such tuple for the remaining set. If the procedure stops
with a nonempty set, that set is protected. Otherwise, at any state
deleted in a given round, against every product some player can choose
a pure action giving positive probability to absorption or to an earlier
round. Indeed, take any supported tuple. Some unilateral change has this
property, and that player's rivals draw their specified part of the
tuple with positive probability. By continuity of the maximum of the
finitely many row probabilities and compactness of the product simplex,
the maximum has a common lower bound $\beta>0$ over all these states
and products.

Write $k=|S|$. From any history we can therefore force absorption by
date $k$ with probability at least $\beta^k$ if allowed to replace the
action of **one possibly different player at each date**. At each step
choose a row as above using the prescription at the current record. The
event of moving to an earlier round or absorbing at every live step
has the required probability. This experiment will use only individual
one-step inequalities from the original profile.

Let $u(h)$ be its honest probability of eventual absorption, with
$u=1$ at absorbing states. In an all-history terminal equilibrium of
error $e$, any one-step override by $i$ followed by compliance gives
$$
       \eta\,\mathbb E_{i,b_i}u(h')\le B u(h)+e .                \tag{2}
$$
The left side bounds the deviating terminal payoff from below. The
right side bounds it from above by the honest payoff plus the allowed
gain. This holds also at zero-probability records. Set $C=B/\eta$.
Iterate (2) under the preceding experiment, keeping $u=1$ after an
exit, to obtain
$$
 \beta^k\le\mathbb E u(h_k)
 \le C^k u(h)+(e/\eta)\sum_{r=0}^{k-1}C^r .
$$
For $e$ sufficiently small the last term is at most $\beta^k/2$.
Then $u(h)\ge\beta^k/(2C^k)$ uniformly. Under honest play from any
fixed history the process $u(h_n)$ is the conditional probability of
eventual absorption, hence converges almost surely to its indicator.
The positive bound makes that indicator one almost surely.

## 2. Averaging over the players who control movement

Use the retained game for now. Write $I_0=I\setminus J$. The reduced
game has players $I_0$, the same states, and the transition law averaged
over the prescribed product $\mu(s)$ at each state. The reduced public
record erases the actions of $J$. If $I_0$ is empty, one may add a
dummy with one action and prize one at every absorber. Its elimination
does not affect any choice or observation.

If all of $S$ is protected in the reduced game, use the protecting pure
tuples at the corresponding states and $\mu$ for $J$. Every unilateral
change of a remaining player is safe. Since $\mu$ has full support,
the protecting tuples are safe against every retained tuple of $J$,
including after a unilateral change of one of their actions. All
players have the exact live payoff zero after every history.

Otherwise there is no protected set, by condition 3. Choose $\eta>0$
and add $\eta$ to each remaining player's permanent prizes in the
reduced game. Its transitions still satisfy condition 3. The
[controlled-return theorem](uniform-subgame-perfection-positive-regeneration.md)
gives all-history terminal equilibria of arbitrarily small error by
taking limits of its Cesàro comparisons for each fixed deviation.
Choose an error small enough for Section 1 with bounds $\eta,B+\eta$.
The resulting profile absorbs almost surely under compliance at every
history. Removing the bonus changes each terminal expectation by at
most $\eta$. Let both $\eta$ and the chosen errors tend to zero.

In the retained game prescribe $\mu(s)$ independently for $J$ and let
each remaining player follow the reduced profile at the erased history.
Every feasible retained history erases to a feasible reduced record
because the erased draws have full support. Under compliance the projected
law from that history is the reduced law. Under any unilateral deviation
by a remaining player the projected law is also implementable by a
unilateral deviation in the reduced game. At each projected record use
the conditional distribution of the deviator's next action given that
record, defining it arbitrarily at null records. Conditional on the
entire past the other remaining players already use the prescribed
distributions at the projected record. The new draws of $J$ are independent
with law $\mu(s)$, so conditioning on the shorter record preserves
both independence and the required transition law. Induction gives
the same law at every finite depth, hence the same terminal expectation.

For a player $j\in J$, put $l_j$ on live states and its actual prize
on absorbing states. This bounded process is a martingale under
compliance and a supermartingale under every unilateral retained
deviation of $j$, by (1) after conditioning on the record. Almost sure
honest absorption gives honest terminal payoff exactly $l_j(s)$.
Nonnegativity gives the upper bound $l_j(s)$ on expected prizes credited
through any finite date under a deviation. Take limits to get the same
bound on its terminal payoff, even if the deviation keeps play live.

This proves existence of vanishing-error all-history terminal profiles
in the retained game. The proof also works with any other solution of
the averaged game for the small positive prize perturbations if the
averaged game has no protected set. The estimates for $J$ use the
unperturbed prices in (1) throughout.

## 3. Restoring delays, redirects and other actions

This part applies to **any** nonnegative recursive game with vanishing-error
all-history terminal profiles on the retained actions. For such a sequence
$\pi^k$, put
$$
 u_i^k(h)=\mathbb E_{h,\pi^k}F_i,\qquad
 D_i^k(h)=\sup_{\tau_i}\mathbb E_{h,\tau_i,\pi^k_{-i}}F_i,\qquad
 m_i^k(s)=\inf_{h:\ s_h=s}D_i^k(h).
$$
All deviations in these definitions use retained actions. The infimum
uses all feasible retained histories ending at the state, including
the original start. Take a subsequence on which the root vectors $u^k(s)$
and $m^k$ converge jointly, to $v(s)$ and $m$ respectively.

Here is the omitted-action test for the theorem. For each $i,s$, each
omitted action $a_i$, and every independent rival product $x_{-i}$ on
the retained actions, require
$$
 T_i^{m_i}(s,a_i,x_{-i})
 \le\max\left\{m_i(s),\
       \max_{b_i\in A_i^0(s)}T_i^{m_i}(s,b_i,x_{-i})\right\}.      \tag{3}
$$
It suffices to check this on the closure of the rival products prescribed
at that state by the sequence. One may instead impose the test for
every $m_i\in[0,B]^S$ independently of the chosen witnesses. In particular
each of the following passes.

* An action that simply stays at the current state, or a safe redirect
  to any distribution of states whose mean $m_i$ is at most $m_i(s)$.
* An action for which, against each retained rival product, some mixture
  of retained actions and the certain self-loop has weakly larger live
  transition probabilities at every state and weakly larger unconditional
  own prize contribution. This implies (3) for all nonnegative $m_i$.

Actions omitted by different players can have arbitrary effects when
used simultaneously. One can also impose (3) only up to an error
tending uniformly to zero along the chosen sequence of prescriptions.
The proof below includes this relaxation.

Pass to a further subsequence so that the terminal regrets, the errors
in (3) at the actual prescribed products, and $\|m^k-m\|_\infty$ are
each at most $\xi_k=2^{-k}$. For every player and state choose a
retained history there with $D_i^k\le m_i^k(s)+\xi_k$. Begin at an
original root using a sufficiently large index $K$. A profile remembers
its current index $k$ and a reference history $h$ at the actual state.
Use $\pi^k(h)$ and extend $h$ normally after every retained tuple.
After an omitted action and a live successor $t$, choose an owner $i$
of an omitted action by fixed priority. Increase $k$ by one and use
the chosen reference for $(t,i,k+1)$. At an absorbing successor use
the permanent prize. This is a deterministic public rule at every
history. The independent prescriptions themselves never use an omitted
action.

For a deviation of $i$, use the current $D_i^k(h)$ as upper price and
the actual prize at an absorber. On a retained row the conditional
expected next upper price is at most the current one. This is the
terminal Bellman inequality, obtained by pasting arbitrarily accurate
continuations at the finitely many children. In particular
$$
 \max\left\{m_i(s),\
       \max_{b_i\in A_i^0(s)}T_i^{m_i}(s,b_i,x_{-i})\right\}
            \le D_i^k(h)+\xi_k,                                   \tag{4}
$$
since $m_i$ at the current or any successor state is at most the
corresponding $D_i^k+\xi_k$. On an omitted row this deviator is the
only possible owner. The expected upper price after the transition is
at most $T_i^{m_i}(s,a_i,x_{-i})+2\xi_{k+1}$, by the selected references
at the actual successors. Thus (3) and (4) charge at most
$2\xi_k+2\xi_{k+1}$ to that row. A charge with index $k$ occurs at
most once, including an omitted action causing absorption. Conditioning
also on the current own action proves the same cumulative bound for
randomized deviations.

From an arbitrary history with inherited index $k$ and reference $h$,
telescoping until any deadline $n$ gives the upper bound
$$
 D_i^k(h)+4\sum_{\ell\ge k}\xi_\ell
$$
for the expected prize credited on absorption by $n$ with zero on
survival. The surviving upper price is nonnegative. The physical
average through $n$ is at most this credited prize pathwise because
live rewards are zero and permanent prizes nonnegative. The comparison
is uniform in the deviation and in its choices of dates and successors,
including repeated changes during a continuation.

Under compliance from that same record there are no further switches.
The honest physical expectation converges to $u_i^k(h)$ by bounded
convergence, and $D_i^k(h)\le u_i^k(h)+\xi_k$. Thus the limiting upper
regret is at most $\xi_k+4\sum_{\ell\ge k}\xi_\ell$. Choose $K$ large
enough for this bound to be strictly below the desired tolerance and
for the honest root price errors relative to $v$ to be strictly below
it as well. Honest convergence gives a cutoff for each history and a
common cutoff at the finitely many roots. This proves the theorem
with the fixed vector $v$. $\square$

### State-specific live rewards on delays and redirects

**Extension.** Use the retained recursive game and the reference
profiles of Section 3 as an auxiliary game. Here permanent prizes
may have either sign. Assume vanishing all-history terminal errors
in the retained game, using its possibly signed minima $m_i$.
Keep its
transition and permanent prize tables, restore any omitted actions
passing (3), and allow bounded physical live rewards $g_i(s,a)$ of
either sign. The following two tests suffice.

1. Under every retained witness used in the construction, from every
   retained history, the expected physical average converges to the
   witness's honest terminal payoff. This holds if all retained live
   rewards are zero, or if the witnesses absorb almost surely under
   compliance from every history.
2. For each $i$ let $p_i$ be a real function on states, extended by
   zero on permanent states. At live states, against the retained
   rival products of (3), on **both retained and omitted** own rows,
   require
   $$
   \begin{aligned}
     &g_i(s,a_i,x_{-i})+
        \mathbb E_{a_i,x_{-i}}p_i(s')-p_i(s)\\
     &\qquad\le\max\left\{m_i(s),
         \max_{b_i\in A_i^0(s)} T_i^{m_i}(s,b_i,x_{-i})\right\}.
   \end{aligned}                                                    \tag{5}
   $$
   As in (3), a uniform error tending to zero along the sequence
   is allowed. Thin the sequence so this error is at most $\xi_k$.

Indeed, keep the reference strategy and the deviation price process
$D$ of Section 3, with its permanent value after absorption. The
row comparisons through (4) use only the order of the prices and
the approximation errors, so hold for signed prices too. For any
unilateral policy from index $k$, the same transition comparison,
now keeping the surviving price, gives at every subsequent date $n$
$$
               \mathbb E D_n\le D_0+4\sum_{\ell\ge k}\xi_\ell .
$$
Conditioning at a live record of current index $r\ge k$, (4) and
(5) bound its expected immediate reward plus bias increment by
$D_n+2\xi_r$. At a permanent record this holds with equality
before the error. Sum over the $N$ dates and telescope the bias
to obtain the physical upper bound
$$
     D_0+4\sum_{\ell\ge k}\xi_\ell+2\xi_k+
                              \frac{2\|p_i\|_\infty}{N}.          \tag{6}
$$
This permits repeated changes in the live payoff and successor
throughout the deadline. Honest play makes no further switches,
so test 1 and $D_0\le u_i^k(h)+\xi_k$ give the required regret
and fixed root vector with the same cutoff argument.

In particular for nonnegative permanent prizes keep all retained
live rewards zero and take $p_i=0$.
At any state $s$ one may add a unilateral Pause action keeping $s$
fixed and paying its owner up to $m_i(s)$, with arbitrary receipts
to rivals. Its transition passes (3) automatically. Even an
unending sequence of strategically chosen pauses obeys (6).
For instance, at two states where both players can independently
force immediate common prizes $1$ and $3$, respectively, take
the retained profile that exits there immediately. The respective
pause bounds are $1$ and $3$ despite a global floor of $1$.
For an extension from arbitrary solved games with continuing
stage rewards see the [public simulation theorem](uniform-subgame-perfection-public-emulation.md).

## Overlapping traps with strategic rewards

Take live states $0,1,2$ indexed cyclically. Players 1 and 2 can Wait
or Quit. If either quits, pay any nonnegative permanent prizes to the
first two players. Players 3 and 4 each choose a bit. On exit player
3 gets one for equal bits and zero otherwise, and player 4 gets the
opposite. When both active players wait, the bit pair $00$ keeps the
state fixed, $01$ advances by one, $10$ moves back by one, and $11$
stays. Actual absorption outcomes are encoded by finitely many permanent
states, one for each required prize vector.

The safe policies can preserve each singleton and can make any pair
a closed communicating class. Thus the safe regions can be disjoint
or overlap. Setting $\mu$ to two independent fair bits gives (1) with
$l_3=l_4=1/2$. Under any own bit and the other fair bit, an exit has
expected own prize $1/2$ and a surviving successor retains that price.
The averaged safe transition visits all three states irreducibly.
The theorem applies even when each of players 1 and 2 also has a
unilateral Hold action at each state that keeps the state fixed against
the retained rivals, including a rival Quit. The effect of two
simultaneous Holds is arbitrary.

The [degree descent](uniform-subgame-perfection-positive-descent.md) now
handles all nonnegative recursive games, including incompatible
preferences over exits among players needed to connect safe regions. Condition
(1) resolves those incentives by state prices, while (3) requires a
compatible alternative at a successor reached through an omitted action.
