# Matching upper prices from below

**Theorem (paper proof).** In the full finite game, suppose there are
[common-subsequence witnesses](uniform-subgame-perfection-synchronous.md#three-equivalent-statements)
with errors tending to zero. Take a further common subsequence for each
profile so the honest and optimal unilateral averages converge at every
feasible history, with respective limits $u(h),p(h)$. Suppose for errors
$e\downarrow0$ one can take the following finite lists of records, with
the subsequence regret at most $e$.

At each physical state $s$ every record $h$ ending there has a
representative $r$ in that state's list with
$$
       p(r)\le p(h)\quad\text{coordinatewise},\qquad
       \|u(r)-u(h)\|_\infty\le e .                               \tag{1}
$$
Then the [unrestricted target](uniform-subgame-perfection.md#exact-target)
holds. Any limiting root payoff vector of these witnesses can be
retained. The gaps between the common horizons, the sizes of the lists
and the nonzero changes of the prices are unrestricted.

Condition (1) is a joint lower approximation, using actual records. It
holds, for example, when the attained pairs form a compact set at each
state, and all but one of the upper coordinates have finite range. Cover
each slice with the finite coordinates fixed by finitely many closed
boxes of honest diameter at most $e$, and minimize the remaining upper
coordinate on each nonempty intersection. It also holds for infinite
ranges in every coordinate if, for example, each upper coordinate takes
values in $\{0\}\cup\{1/k:k\ge1\}$ and the attained pairs are compact.
In this case each pair itself serves all sufficiently close pairs,
since every nonzero entry is
isolated and zero is minimal. Take a finite subcover. In contrast, a
dense family of distinct points $(x,1-x)$ in upper prices would require
every point to represent itself. These observations concern (1) for
given witnesses.

## A charge for moving into a recurrent class

Bound all rewards by $B\ge1$ and take $0<e<1/8$. For a fixed witness
write $A_s$ for the closure of the pairs at $s$. The same finite lists
serve $A_s$ by closedness. At every actual record the
[one-step identities](uniform-subgame-perfection-stopping-prices.md#prices-from-the-same-sequence-of-horizons)
give
$$
    u=\mathbb E u',\qquad p_j=\max_{a_j}\mathbb E_{j,a_j}p'_j,
    \qquad u\le p\le u+e .
$$
The expectation with subscript uses the indicated action against the
prescribed rivals and the true successor law. In particular $p_j$ is a
supermartingale under compliance and under any deviation by $j$.
Set $b_j(t)=\min_{A_t}p_j$. Some representative attains that minimum by
(1).

Put $f(v)=v-e v^2/(4B^2)$ on $[-B,B]$. It is strictly increasing and
strictly concave with $|f(v)-v|\le e/4$. When copying a part of the
witness, keep the following account for each player, computed from its
**observed** action:
$$
       c_j(h,a_j)= f(p_j(h))-\mathbb E_{j,a_j}f(p'_j)\ge0 .       \tag{2}
$$
If the charge vanishes, $p'_j=p_j(h)$ almost surely on that row. This
uses both strict concavity and monotonicity. The same charge can be
recorded after every public action, even when some other player has
deviated.

Fix a target player $i$. The following finite preparation is available
at each representative, with a common length bound $T$ for the finite
list. Follow the genuine witness from that record until the first
qualifying entry described below, or until the deadline $T$. With
honest probability at least $1-e$ there is a qualifying entry. At such
an entry we install a stationary product at each state of a closed
irreducible class $D$ containing the actual current state, with constant
prices $(a,P)\in A_t$ for every $t\in D$. Require
$$
\begin{split}
  &\|u(h)-a\|_\infty\le e,\qquad
   f(P_j)\le f(p_j(h))+\sum_{\text{preparation before }h} c_j
                                                   &&(j\in I),\\
  &\mathbb E_{j,a_j} b_j(t')\le P_j
                      &&(t\in D,\ j\in I,\ \text{all }a_j),\\
  &\text{invariant mean reward of }i\ \le a_i+e .                \tag{3}
\end{split}
$$
Here $a_j$ in an action subscript denotes a pure action. The last test
is only for the targeted coordinate. Test entry also at time zero.
All choices can be fixed in advance on the finite preparation trees.

### Why a qualifying entry occurs

First run the original witness indefinitely under compliance from the
representative. Almost surely $u,p$ converge to some $a,P$ and there is
a nonempty set $C$ of states visited infinitely often. For each $t\in C$
the pair $(a,P)$ belongs to $A_t$. For almost every such path there is
a balanced probability distribution on state-product pairs, supported
on $C$, with mean reward $a$, transitions staying in $C$ and the second
line of (3) for all players.

Here are details of the conditioning in this assertion. Partition by
$C$ and by nested finite boxes for $(a,P)$ of diameters tending to zero.
Discard null cells at all levels. In a cell take a subsequential limit
of the conditional expected empirical measures of the state and
prescribed product through the common horizons. The limiting state
masses balance the induced successor masses by bounded martingale
differences and telescoping. On almost every path in this cell the
conditional leak probabilities out of $C$ are summable, by conditional
Borel–Cantelli applied separately for every fixed set of states.
At each date the cap against $b_j$ is at most the current $p_j$.
Hence all cluster points of visited state-products satisfy the support
and cap restrictions with the cell's upper bounds on $P$. Averaging
distances to these compact constraints gives the same support for the
measure. Its mean reward is the conditional mean of $a$. Indeed for
every cylinder event, conditioning at its finite date and deleting
that fixed prefix yields convergence of the integral of the realized
average to the integral of $a$, since $u$ is the martingale of its
limit. Approximation of events in probability by cylinder events
extends the assertion to the cell. Bounded martingale differences
permit use of the reward expected at the prescribed product. Taking
a further weak limit down the cells of a path proves the assertion
with the exact pair on that path.

Represent the measure by a finite convex combination preserving state
masses, successor masses and mean reward, by Carathéodory's theorem.
At each state retain the finitely many products as separate controls.
Minimize the mean of $i$ on the nonnegative balanced state-control
flows of mass one on these controls. An extreme minimizer has just one
product per positive-mass state. Indeed no positive-flow control can
leave the positive-mass set, and on $k$ such states balance and
normalization have rank at most $k$. More than $k$ positive variables
would allow a two-sided perturbation. The invariant flow is supported
on closed recurrent classes, of which at least one has mean at most
$a_i$. Take this class as $D$. This argument uses a single independent
product in each state and requires no common randomization.

The original path visits $D$ infinitely often. For each $j$, if a
strictly positive charge was ever recorded, eventually the first line
of (3) for $j$ holds by convergence. If none was ever recorded, then
the price was constant almost surely along that path by (2), so the
inequality holds with equality. These statements apply simultaneously
outside a single null set by countability of dates. Thus an entry
qualifies almost surely in finite time. The events of a qualifying
prefix are public since the test is an existence test on the finite
record. Take $T\ge1$ giving the stated probability at all representatives.
In particular this proof permits a price to converge strictly from
below to the required $P_j$.

## One controller for the target

Fix one choice at each qualifying first hit through $T$. In each of
these finitely many classes let $V$ solve the finite Poisson equation
$$
          \mathbb E[g_i+V(t')-V(t)\mid t]=\bar g_i ,
$$
where $\bar g_i\le a_i+e$ is the invariant mean. This equation is
solvable because the kernel of $I-P_D$ is the constants and the
invariant probability annihilates the centered right side. Bound
$|V|$ in all chosen classes by $J$.

Use these instructions at each fresh preparation.

* On failure to enter by $T$, start a physical block at a representative
  chosen by (1) for the last actual pair.
* On entry, run the stationary class. On a unilateral unsupported
  action of $j$, start a physical block at a representative minimizing
  $p_j$ at the **actual successor**. With several unsupported actions
  choose any representative there. Otherwise the state remains in $D$.
  Start a block at a representative for $(a,P)$ at the current state
  just after the first supported date on which the cumulative sum
  since entry of
  $$
                  g_i+V(t')-V(t)-P_i-2e
  $$
  exceeds a fixed constant $A$. This alarm has honest probability at
  most $e$ from a fresh class. Indeed the increments have conditional
  means at most $-e$ and are bounded in absolute value by
  $C_0=2B+2J+2$. For example the probability of a crossing at some
  $n$ is at most $\sum_{n\ge1}\exp(-(A+ne)^2/(8nC_0^2))$ by the
  martingale difference bound. This sum tends to zero as $A$ increases.
* A physical block copies the genuine witness from its assigned
  representative for a fixed length $L$, then begins a fresh
  preparation at a representative for the ending pair by (1). Choose
  $L$ on the common sequence **after** $T,J,A$ so that for every
  representative $r$ the optimal total of $i$ at length $L$ is at most
  $L(p_i(r)+e)$. Also require
  $$
               (2BT+A+C_0+2J)/L\le e .                          \tag{4}
  $$

Take the first mode to be a fresh preparation. Every new block has
positive length and a class runs for at least one date before an alarm.
At switching records use the new prices. All products are evaluated on
the corresponding copied or stationary tree using public observations.
Write $y$ for the active honest label ($u$ or $a$) and $p^*$ for the
active upper price ($p$ or $P$).

### Terminal comparisons

For each player $j$, during a preparation use the account
$f(p_j)+\sum c_j$ with charges since that preparation began. In the
class or physical block use $f(p^*_j)$. From a fresh start this account
is a supermartingale under every unilateral policy of $j$. Before an
entry the charge identity (2) gives equality in conditional expectation.
At entry (3) pays for the change. At failure or the end of a block the
change is downward by (1), discarding unused charges. In a class,
supported continuations keep the price constant up to a possible
downward move. On an unsupported action of $j$, the conditional upper
bound follows from (3) and concavity at the minimizing successor prices.
These comparisons hold even on the last date of a segment. If a fresh
preparation immediately installs a class, the charge sum is zero.

Thus from a fresh start at $r$, under any deviation of $j$, at every
bounded public stop $S$,
$$
                    \mathbb E p^*_j(S)\le p_j(r)+e/4 .           \tag{5}
$$
From inside an inherited preparation one may have a large past charge.
For that first segment only, stop at its end or $S$, using the original
supermartingale $p_j$ and **discarding** the inherited account. At
entry the change of upper price is at most $2e$ because the honest
prices differ by at most $e$ and both gaps lie in $[0,e]$. At failure
the change is downward. After this one transition (5) applies, also
from a new class or block. Thus from any history the expected increase
of the honest label under $j$ is at most $4e$ in its own coordinate.

Under compliance the label is a martingale within each piece. No
unsupported action occurs. Every join changes the honest label by
at most $e$ before accounting for any immediate further entry. From
a fresh preparation the probability of another block ever starting
is at most $2e$. Even starting in an inherited piece the expected
number of subsequent blocks begun is at most $1/(1-2e)$, since after
the first such block there is a fresh preparation. Counting entries,
block starts and completions, the expected number of joins through any
bounded stop is at most $3+3/(1-2e)$. Thus
$|\mathbb E y_j(S)-y_j(0)|\le8e$ for each honest label. These bounds hold at
zero-probability records too. No classification of a false alarm under
another player's deviation is used.

### Physical comparison

Under any unilateral continuation of $i$, a class segment of length
$l$ contributes at most
$$
                  l(P_i+2e)+A+C_0+2J
$$
pathwise, including a possible first unsupported date, by the threshold
before the final date and telescoping. On that last date if the state
leaves the class set the final potential to zero. Each preparation costs
at most $2BT$ in excess of its active upper prices. Through date $n$
there are at most $1+n/L$ preparations and at most as many classes.
For complete physical blocks use the length-$L$ comparison conditional
on their entry. Whether a block beginning at a given record will be
complete by $n$ is already known there. One unfinished block costs
at most $2BL$ in excess of its entry price.

In the resulting sum use the pre-action $p^*_i$ in preparations and
classes and the **entry** upper price throughout each block. The
expectation of this reference price at any fixed date is at most
$p_i(r)+e/4$. Indeed stop (5) at the date if outside a block and at
the block entry if the date is inside one. This is a bounded stopping
time because the length at entry is fixed. With $C=2BT+A+C_0+2J$,
we obtain from (4)
$$
       D_i(r,n)/n\le p_i(r)+4e+(C+2BL)/n .                       \tag{6}
$$
It covers arbitrary changes of entry time, successor and continuation,
including a deviation that keeps the play in a single class forever.

## Passing to the fixed vector

Pass to a simultaneous Hausdorff limit $X_s$ of the honest projections
of $A_s$, retaining the chosen limit of root prices. They satisfy
$X\subseteq\mathcal N(X)$ by rerooting at actual records approaching
each price, extracting the first products and all child pairs, and
passing to the one-step identities with $p-u\to0$. The rerooted
profiles have honest convergence along the common horizons and stopped
upper errors at most $e$ using $p$ in the preceding identities. Thus
these menus admit
[normal trees](uniform-subgame-perfection-terminal-closure.md#only-a-common-subsequence-is-needed-on-the-honest-side)
by the common-subsequence hypothesis. For any desired $x\in X_s$
start the controller above at a representative for an approximating
pair. The initial honest error is at most the Hausdorff error plus
$2e$, including an immediate entry. All subsequent labels are in the
projected sets. The terminal bounds and (6) give the targeted trees of
the [separation theorem](uniform-subgame-perfection-terminal-closure.md#a-normal-tree-and-one-targeted-tree-per-player)
as $e\to0$. A separate controller was allowed for each player in that
test. [Assembly](uniform-subgame-perfection-physical-prefix.md#assembling-one-profile-on-all-branches)
gives one profile per tolerance at all starts and all recorded
histories with one common root cutoff and any fixed $v(s)\in X_s$.

The remaining selection issue in (1) is simultaneous one-sided matching.
Replacing it by independent minima for distinct players does not supply
one representative in a block reached after supported actions. On such
a branch the proof of (5) would have an upward error each time the
block recurs. The [carried-shift proof](uniform-subgame-perfection-shifted-prices.md)
allows tradeoff lines and certain unions of polytopes. The
[player-specific proof](uniform-subgame-perfection-curved-prices.md)
handles continuous strictly decreasing tradeoff curves between attained
opposite endpoints. Transfer for arbitrary compact price sets remains open.
