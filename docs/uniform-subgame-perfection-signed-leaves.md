# A negative price sustained by finite terminal trees

In a signed recursive game, exact incentives through every node of a finite
tree and arbitrarily small [continuation cost](uniform-subgame-perfection-positive-cost.md#1-finite-trees-and-their-cost)
can certify a root price that is impossible in the infinite game. This
happens with one live state, with all labels at or above their own state's
ordinary minmax floors and with zero on every surviving leaf. The failure
persists if each player gets an extra half unit on survival in the upper
comparison. A second game admits exact decompositions of the leaf price
to every depth inside the minmax box. For every fixed number of physical
menu iterations, Section 7 gives a finite game in which the normalized
iterate still contains all the finite-tree prices.

## 1. The game and its minmax values

Use the [finite public model](target-and-sources.md) with three players
$A,B,C$. We call $B,C$ the two rivals throughout. The unique live
state pays zero, including on the date of exit.
Each player has Wait and Quit. Player $A$ has one additional action,
Shirk, which always leads to the permanent prize $(-2,0,0)$ regardless
of the other choices. Otherwise let
$$
                         h=\tfrac34,\qquad r=\tfrac78 .
$$
If everybody waits, play remains live. A sole Quit by $B$ or $C$
absorbs with probability $h$ and otherwise returns to the live state.
All other nonempty sets of quitters absorb surely. On absorption the
prize is determined as follows.

* $A$ receives $-1$ if $A$ quits or both $B,C$ quit, and $1$ otherwise.
* Each of $B,C$ receives $r$ if quitting and $1$ if waiting.

Terminal evaluation pays the prize on absorption and zero on perpetual
live play. The ordinary upper minmax vector at the live state is
$$
                              m=(-1,0,0).
$$
Indeed $A$ can quit at once for $-1$, and the other two can both quit
at once to cap $A$ at $-1$. Players $B,C$ always get nonnegative rewards
and either can be capped at zero by $A$ choosing Shirk. These are
opposing security and cap strategies against arbitrary policies. For the
$N$-stage expected average the value for $A$ is $-(N-1)/N$ and for
normalized discount weights $\lambda(1-\lambda)^{t-1}$ it is
$-(1-\lambda)$. The other two values are zero in both evaluations.
Thus the same $m$ is obtained with the [limiting discounted minmax convention](uniform-subgame-perfection-benchmarks.md).

## 2. Exact finite trees with small root cost

For any integer $n\ge1$, prescribe $A$ alone to quit at each of the
first $n$ dates, then $B,C$ together to quit with $A$ waiting at date
$n+1$. Use the indicated prescription after every surviving record,
including a failed solo attempt that the profile assigned probability
zero. Stop on absorption for its prize, and pay zero on survival through
the last date.

Let $u$ denote the honest expected terminal payoff at a node. For each
player $j$ let $p_j$ be the best unilateral terminal payoff, allowing a
bonus $\delta\in[0,1/2]$ to that player on a live leaf. Thus $p$ at a
live leaf is $\delta\mathbf 1$, and $u=0$ there. The following identities
hold at every internal live node.
$$
\begin{array}{c|c|c}
\text{date}&u&p\\ \hline
1,\ldots,n&(-1,1,1)&(-1,1,1)\\
n+1&(-1,r,r)&(-1,r,r)
\end{array}
$$
At the last date $A$ gets $-1$ by either Wait or Quit and $-2$ by
Shirk. If $B$ switches to Wait, $C$ attempts alone and $B$ gets at most
$h+(1-h)\delta\le r$. The same holds with $B,C$ interchanged.
At every earlier live node $A$ can wait into an upper price of $-1$,
quit for $-1$, or shirk for $-2$. Each rival gets $1$ by waiting and
$r$ by joining. Backward induction proves the identities for full
behavioral deviations. In particular the prescribed products are Nash
both at the honest child prices and at the upper child prices. With
$\delta=0$ the two prices coincide everywhere, including the leaves.

Charge each live leaf one unit, each permanent successor zero, and
each internal node
$$
               \max\left\{\mathbb E_{\rm honest} C_{\rm child},
                         \tfrac12\max_{\rm feasible} C_{\rm child}\right\}.
$$
The second maximum includes unsupported records. At every internal
node honest play absorbs surely, and some record stays live. Hence the
root cost is $2^{-(n+1)}$. All price joins are exact and supported
actions have zero score variance, so the corresponding extra charges
in the continuation cost vanish. For $\delta=0$ this gives arbitrarily
cheap trees in the direct signed version with leaf cost one at zero.
The same computation works with any fixed multiplier in $(0,1)$ in
place of $1/2$, raising that multiplier to the power $n+1$.

## 3. Infinite continuation incentives

Consider any profile with terminal regret at most
$0<\varepsilon\le1/2000$ after every feasible history. We prove that
at every live history its honest terminal payoff to $A$ is at least
$-\varepsilon$.

Fix a live history. Write $s$ for the probability of Shirk and $b,c$
for the probabilities that $B,C$ quit. We have $s\le\varepsilon$,
since $A$ can move the Shirk probability to Quit for a gain of $s$.
The bound on $A$'s prescribed choice holds also at every live history
reached by a rival's deviation. In particular $B$ can guarantee at
least $r-2\varepsilon$
against the prescribed opponents by quitting until absorption. At each
live date of this deviation absorption has probability at least $h$,
so the expected number of live dates is at most $1/h$. The probability
of Shirk before or on absorption is at most $\varepsilon/h$. Every
other exit pays $r$, giving at least $r(1-\varepsilon/h)\ge
r-2\varepsilon$. The same guarantee holds for $C$.

Let $Q$ be $B$'s value from quitting now and then complying, and $W$
the value from waiting now and then quitting until absorption. Compare
these plans conditional on the current choices of $A,C$.

* Against Shirk their difference $W-Q$ is zero.
* Against $A$ quitting it is $1-r$.
* Against $A$ waiting and $C$ quitting it is at least
  $h+(1-h)(r-2\varepsilon)-r\ge h(1-r)-2\varepsilon$.
* If $A,C$ both wait, $Q\le hr+(1-h)$ and
  $W\ge r-2\varepsilon$. The difference is at least
  $-(1-h)(1-r)-2\varepsilon$.

Conditional independence gives
$$
 W-Q\ \ge\ (1-s)\big[(1-r)(c+h-1)-2\varepsilon\big]
       \ \ge\ (1-r)(c+h-1)-3\varepsilon .
$$
The best unilateral value is at least $W$ and at least the value of
waiting now and then complying. Subtracting the honest mixture gives
regret at least $b(W-Q)$. Hence
$$
          b(1-r)(c+h-1)\le4\varepsilon,\qquad
          c(1-r)(b+h-1)\le4\varepsilon .                         \tag{1}
$$
If $b,c\ge1/3$, the first left side is at least
$(1/3)(1/8)(1/12)=1/288>4\varepsilon$. Consequently
$\min(b,c)<1/3$ at every live history.

Now let $A$ wait forever. Conditional on each reached live history, the
current probability of a $+1$ exit is
$$
             h[b(1-c)+c(1-b)]\ge\tfrac12\max(b,c),
$$
and the probability of a $-1$ exit is $bc\le\tfrac13\max(b,c)$.
Summing the expected prize contributions of these disjoint first exits
gives $A$ at least zero, including zero on infinite survival. Terminal
regret gives the claimed honest lower bound.

Under any fixed profile and deviation the realized averages converge
to the terminal payoff. Bounded convergence therefore takes the
[unrestricted Cesàro inequalities](uniform-subgame-perfection.md#exact-target)
at each history to the terminal inequalities just used. At a root with
payoff approximation error $\varepsilon$, the proposed target must have
$A$-coordinate at least $-2\varepsilon$. In particular $(-1,1,1)$
cannot be the target.

## 4. Scope of the example

The last finite date relies on assigning zero to the continuation after
a failed unilateral attempt. In the infinite game a rival can obtain at
least $r-2\varepsilon$ there. The feasibility of Shirk explains the zero
minmax cap, while the incentive to replace Shirk by Quit prevents
enforcement of that cap. The example tests finite terminal prices and
the discounted maximum of child costs. Requiring the live leaf itself
to belong to a [normalized menu](uniform-subgame-perfection-terminal-closure.md#removing-terminal-labels-with-no-exact-continuation)
would discard this example. Indeed at any one-stage Nash product with
all live child prices at least $m$, Shirk has probability zero because
Quit pays $A$ strictly more. An immediate Quit then gives $B$ at least
$hr$ using nonnegativity of its live continuation price. Thus zero
already fails the first exact decomposition test with these floors.

The game has a stationary solution with live target $(1,r,1)$. Prescribe
$B$ alone to quit at every live history. Under compliance the exit time
has mean $1/h$, and $A,C$ receive their maximum prize. Against these
opponents any $B$-deviation receives either $r$ on exit or zero on infinite
play. At every horizon $N$ the honest expected average differs from the
target by at most $1/(hN)$ in each coordinate, and every unilateral
expected average is bounded above by the target coordinate. This gives
the full all-history comparison.

## 5. A leaf that decomposes at every depth

Here is a variant with one live state and four binary players. Keep
$h,r$ as above. Delete Shirk, add player $D$ with Wait and Quit, and
make the following changes.

* When $D$ waits, the absorption probabilities for $A,B,C$ are as
  before. A sole quitter among $B,C$ with $A$ waiting now gets zero
  on its exit. Its waiting rival still gets one and $A$ gets one.
  On these two exits $D$ gets zero. On every other exit with $D$
  waiting, keep the original prizes of $A,B,C$ and pay $D$ one.
* When $D$ quits, absorption is certain with $D$ receiving one.
  Player $A$ gets $-1$ if $A$ quits or $B,C$ both quit and one
  otherwise. Each of $B,C$ gets $r$ if quitting and one if waiting.

The live minmax vector is $(-1,0,0,1)$. The bounds for $A$ are as
before. Against three opponents who always wait, $B$ can obtain only zero,
and its prizes are nonnegative. The same holds for $C$. Player $D$
can quit for one and has no higher prize. These arguments again work
for terminal payoffs and for both limiting minmax conventions.

Give every live leaf price $\ell=(0,0,0,1)$. With all live children
priced at $\ell$, unanimous Wait is a Nash product of output $\ell$.
An immediate Quit gives $A$ less, $B,C$ each zero on their respective
attempts, and $D$ one. Iteration supplies exact decompositions to every
depth. In particular $\ell$ is in the largest family preserved by the
one-stage Nash operator inside the box between the minmax vector and
the coordinatewise maximum rewards, taking permanent prices as fixed.

Run the finite trees of Section 2 with $D$ waiting throughout and
$\delta=0$, using $\ell$ on survival. At the last date, a rival who
waits instead of joining still gets $h$ in expectation. Player $D$ gets
one at every internal node, its maximum. All the other comparisons are
unchanged. Thus the negative root $(-1,1,1,1)$ again has exact finite
incentives and cost $2^{-(n+1)}$. The intermediate live labels have
exact decompositions to arbitrary depth as well, by extending the leaves.

In any all-history terminal $\varepsilon$-equilibrium, at each live
history $D$ can quit for one. Therefore the honest probability of an
exit paying $D$ one is at least $1-\varepsilon$. Every such exit
pays each of $B,C$ at least $r$. In particular their honest
continuations at **every** live history are at least $r(1-\varepsilon)$.

Compare $B$ quitting now to waiting now, with compliance afterwards in
both cases. The gain from waiting is $1-r$ if $A$ or $D$ quits.
If both wait and $C$ quits, the gain is at least
$h+(1-h)r(1-\varepsilon)-r$. If all three opponents wait, quitting
earns at most $1-h$ because the sole attempt pays zero on success,
whereas waiting earns at least $r(1-\varepsilon)$. Each lower bound
is at least $1/16$ for $\varepsilon\le1/2000$. Thus $b,c\le16\varepsilon$
at every live history. If $A$ always waits, conditional on $D$ waiting
the exit comparison of Section 3 applies. Conditional on $D$ quitting,
$A$ gets an expected $1-2bc>0$. So $A$ can again achieve at least
zero and the negative root is impossible. Having $D$ alone quit at
every live history gives a stationary solution with all four prices one.

This last leaf fails a stronger test. Even in an ordinary terminal
$\varepsilon$-Nash profile from the live state, $D$'s root incentive
forces both rivals' honest payoffs to be at least $r(1-\varepsilon)$.
Consequently $\ell$ is excluded by the [first physical menu](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator).

## 6. All labels in the normalized ordinary Nash menu

Modify the game of Section 5 by adding one action for $D$ and two
transient live states. Call the original live state $s$. All live
rewards are zero.

* At $s$, Announce by $D$ overrides the other three choices and moves
  to $t$. The original Wait and Quit options of $D$ remain available.
* At $t$, players $B,C$ each choose Accept or Request. Two Accept
  choices absorb at $\ell=(0,0,0,1)$. Any Request leads to $v$.
* At $v$, player $A$ chooses Award, absorbing at $\mathbf1=(1,1,1,1)$,
  or Refuse, absorbing at $\ell$. Players without a choice at $t,v$
  have a single action.

The price $\ell$ at $s$ is now an ordinary uniform Nash payoff.
Prescribe Announce, two Accept choices, and Refuse if either player
requests. Player $A$ cannot cause a request, and no unilateral request
changes the prize. Player $D$ already receives its maximum. The honest
path and all unilateral paths by $A,B,C$ reach absorption within three
dates. This gives the ordinary uniform comparison, including against a
change of $D$'s initial action.

In the finite trees of Section 5 use Request by both players and then
Award after every announcement. This is exact at both transient states.
At $s$ it gives $D$ one for Announce, which preserves every prescribed
comparison. The transient subtrees have cost zero, so the root still
costs $2^{-(n+1)}$. Moreover the following family is contained in
the [normalized first menu](uniform-subgame-perfection-terminal-closure.md#removing-terminal-labels-with-no-exact-continuation)
$C(X^1)$:
$$
\begin{aligned}
 s&:\quad \ell,\quad (-1,r,r,1),\quad (-1,1,1,1),\\
 t,v&:\quad \mathbf1,
\end{aligned}
$$
with the actual prizes at permanent states.

Indeed the two negative prices are ordinary uniform Nash payoffs by
taking the corresponding finite trees and pasting the ordinary witness
for $\ell$ at their live leaves. Against any unilateral plan the
conditional continuation comparison holds at each such leaf, with
the same finite cutoff. For a fixed tree of maximum depth $L$, the
effect of its prefix and of shortening the suffix in an $N$-average
is at most $2L/N$ when $N>L$. At $t,v$ Request and Award give the
ordinary payoffs directly. Thus all the displayed labels belong to
$X^1$. They also have exact one-stage decompositions within the family,
using the finite prescriptions and, for $\ell$, unanimous Wait with
price $\ell$ on every return to $s$ and $\mathbf1$ after Announce.
Iterating these decompositions proves membership in $C(X^1)$.

The next section proves that the only possible limiting price at each
live state in this game is $\mathbf1$. The prescribed refusal behind
the ordinary witness is incompatible with $A$'s incentive at $v$.

## 7. Any fixed number of physical tests

**Proposition.** For each integer $m\ge1$ there is a signed recursive
game with four players and $2m+1$ live states with the following
properties.

* There are exact finite terminal equilibrium trees with root
  $(-1,1,1,1)$ and arbitrarily small root cost, all of whose prices
  belong to the normalized physical menu $C(X^m)$ at the corresponding
  states. Their live leaf prices belong to $\{\ell,\mathbf1\}$.
* The only limiting all-history equilibrium price at each live state
  is $\mathbf1$, and that price is attainable.

Here the game may depend on $m$. Use copies $s_j,t_j$ of $s,t$ from
Section 6 for $1\le j\le m$, and just one state $v$. At $s_j$ every
return stays at $s_j$ and Announce goes to $t_j$. At $t_j$ two Accept
choices still absorb at $\ell$, but any Request goes to $s_{j-1}$,
where we write $s_0=v$. Keep Award and Refuse at $v$. Section 6 is
the case $m=1$.

### Membership in the iterates

The profile prescribing $D$ alone to quit, two Request choices and Award at
their respective states gives $\mathbf1$ from all live histories after
at most two live dates. Each payoff is bounded above by one. This
proves attainability and gives $\mathbf1$ in every physical iterate
at every live state. Directly, truncate this profile at any length
with price $\mathbf1$ on every surviving leaf. All terminal tests are
exact at every node and the honest physical error is at most
$2/N$ at horizon $N$. This proves the membership by induction
from the full box. Keep the true prizes at permanent states.

Put $\kappa=(-1,1,1,1)$ and $\lambda=(-1,r,r,1)$. We prove that
$$
            \ell,\ \kappa,\ \lambda\ \in X^k_{s_j}
                  \qquad(1\le k\le j\le m).                      \tag{2}
$$
At $j=1$ this follows from Section 6. The lower states cannot reach
higher ones. Suppose $j\ge2$ and the assertion holds at $j-1$.
Induct on $k$ from the full box at $k=0$, so that for the step
$1\le k\le j$ we may use the leaf $\ell$ at both $s_j$ and $s_{j-1}$
in $X^{k-1}$. We give witnesses for the
[physical prefix operator](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator)
for every truncation length $T\ge3$.

At either of those two states a waiting continuation prescribes
unanimous Wait while there, pays $\ell$ if still there at the final
date, and switches to the $\mathbf1$ profile at any announcement.
Every terminal test is exact. Only $D$ can announce, and $D$ already
gets one under the terminal evaluation. A unilateral $B$ or $C$
always gets zero in this continuation, including physically at every
horizon. Player $A$ can only reduce its zero receipt by quitting.
Use the $\mathbf1$ profile and its truncation rule at all other
unspecified subtrees.

* For $\ell$ prescribe Announce and then two Accept choices. After
  a request use the waiting continuation at $s_{j-1}$. Request
  gives its owner zero, both in the terminal test and physically.
  The other initial choices cannot affect the announcement, and
  $D$ gets its maximum. This verifies the terminal tests and bounds
  the root physical errors by $2/N$.
* For $\lambda$ prescribe $B,C$ to quit together and $A,D$ to wait.
  After a return to $s_j$ use the waiting continuation. A rival's
  switch to Wait gets one with probability $h$ and zero otherwise,
  so its terminal and physical upper bounds are at most $h\le r$.
  Player $A$ faces a certain $-1$ exit, and $D$ gets one.
* For $\kappa$ prescribe $A$ alone to quit, then use the preceding
  $\lambda$ trial on every return to $s_j$. Under any unilateral
  change by $A$, the $-1$ exit occurs within two dates. The other
  players already get their maxima.

In the last two cases the root physical errors are again at most
$2/N$ and the terminal tests at all nodes are exact. This proves
(2) with a cutoff independent of $T$. All prescriptions cover
unsupported records by the same rules.

At $s_m$ the three prices now have exact one-stage decompositions
using one another and the $\mathbf1$ profile after announcements.
For $\ell$ use the waiting continuation. Together with $\mathbf1$
at all live states and the permanent prizes this gives a family
inside $X^m$ closed under the specified decompositions, proving
membership in $C(X^m)$.

Use the Section 5 tree at $s_m$ with $n$ dates of $A$ quitting
alone, then the joint Quit by $B,C$. Attach to every announcement
the $\mathbf1$ profile for $2n$ further dates, giving $\mathbf1$ to
any surviving leaf of this attachment. It has cost at most $2^{-n}$.
Indeed the honest path from any live node of the attachment is
deterministic and absorbs within two dates. Each surviving path through
a pair of consecutive dates must therefore take an unsupported action,
whose child cost enters with multiplier $1/2$. The cost at every node
is the maximum of its deterministic honest child cost and half the
largest child cost, so induction over the $n$ pairs gives the bound.
Each announcement is itself unsupported in the main tree. Its attached
cost thus contributes at most $2^{-(n+1)}$ to the root. The path of
$n+1$ unsupported returns to $s_m$ ending at $\ell$ contributes
exactly $2^{-(n+1)}$, which is the root cost. All labels belong to
the family just described.

### Uniqueness of the limiting prices

We give uniform estimates over all histories, even histories reached
only under deviations. Fix a profile with all-history terminal
regret at most $\varepsilon$. At $s_0=v$ every coordinate is at
least $1-\varepsilon$ in expectation, since $A$ can choose Award.
Suppose every coordinate at $s_{j-1}$ is at least $1-e$. At $t_j$
either rival can force entry to $s_{j-1}$, so each has expected
payoff at least $1-e-\varepsilon$. Thus the probability of two
Accept choices is at most $e+\varepsilon$. Every coordinate at
$t_j$ is consequently at least $1-\delta$, where
$$
                  \delta=2e+\varepsilon,\qquad
                  q=\delta+\varepsilon .
$$
Assume $q\le1/1000$. We show that every coordinate at $s_j$ is
at least $1-200q$.

Player $D$ can quit for one. The probability of leaving $s_j$ by
an announcement or an exit paying $D$ one is at least
$1-\varepsilon$. Both types of departure give each rival at least
$r$ in conditional expectation since $1-\delta\ge r$. Hence the
honest continuation values of $B,C$ at $s_j$ are at least
$r(1-\varepsilon)$ at every history.

At any such history let $a,g$ be the probabilities of Announce and
Quit by $D$, and $b,c$ the Quit probabilities of $B,C$. Conditional
on no announcement, switching from Quit to Wait and then complying
gains each rival at least $1/16$ by the three comparisons in Section 5.
Conditional on Announce the loss is at most $\delta$, even across
different action records. The regret bound therefore gives
$$
                  (1-a)b\le16q,\qquad (1-a)c\le16q.                \tag{3}
$$

Let $A$ wait while at $s_j$ and comply after departure. Conditional
on reaching a date there, write $H$ for its probability of leaving
$s_j$ on that date. The probability of an immediate $-1$ exit is
$(1-a)bc$. We claim
$$
                            (1-a)bc\le96q H .                       \tag{4}
$$
For $a\ge1/2$ this follows from (3) and $H\ge a$. Otherwise
$b,c\le32q$. Writing $x=\max(b,c)$ and $f=1-a-g$, we have
$$
 H\ge g+fhx(1-\min(b,c))\ge g+\tfrac38fx,\qquad
 (1-a)bc\le32q(g+fx),
$$
which proves (4). All other departures yield $A$ at least
$1-\delta$ in conditional expectation. Thus the current expected
contribution, counting announcements at their continuation values,
is at least $(1-193q)H$. Summing over the disjoint departures gives
a nonnegative deviation payoff even with possible infinite survival.
The honest payoff is therefore at least $-\varepsilon$.

In fact this deviation leaves $s_j$ almost surely. Under honest
play infinite local survival has probability at most $\varepsilon$
by $D$'s guarantee. Let $p$ be the honest probability of an announcement
or an immediate $+1$ exit for $A$ at the eventual departure from $s_j$.
The honest payoff to $A$ is at most $2p-1+\varepsilon$, whence
$p\ge(1-2\varepsilon)/2$. Couple the deviation to honest play until
the first prescribed Quit by $A$. Such a Quit immediately ends local
play and gives $-1$ unless $D$ announces simultaneously. A simultaneous
announcement still occurs under the override. Therefore the departure
probability under the deviation is at least $p$. This lower bound
holds anew at every surviving history. The probability of never leaving
is at most $(1-(1-2\varepsilon)/2)$ times the probability of still
being there at date $N$ for each $N$. Taking $N$ to infinity gives
zero. The contribution bound now yields an honest payoff to $A$ of
at least $1-194q$.

Finally, under honest play the probability of any immediate $-1$
exit for $A$ before an announcement is at most $97q$, and that of
an exit paying $D$ zero or perpetual local survival is at most
$\varepsilon$. Outside these events local play ends by Announce
or by $D$ quitting. A rival who waits at the latter exit gets one.
The probability of $B$ joining a Quit by $D$ is at most $32q$,
since at every date $gb\le32q(a+g)$ by (3), treating $a\ge1/2$
and $a<1/2$ separately. The events of Announce or Quit by $D$
are disjoint across reached dates. The same bound holds for $C$.
With the $\delta$ loss after an announcement, each rival's expected
payoff is at least $1-97q-\varepsilon-32q-\delta$. This proves the
claimed bound for every coordinate.

Starting with $e_0=\varepsilon$, set $e_j=200(2e_{j-1}+2\varepsilon)$.
For fixed $m$ the smallness requirement holds at every step for all
sufficiently small $\varepsilon$, and $e_j\to0$ for every $j\le m$.
The terminal conclusion transfers to the unrestricted Cesàro target
by bounded convergence as in Section 3. This proves the proposition.
