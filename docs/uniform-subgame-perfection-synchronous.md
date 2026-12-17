# One common test horizon in the all-history subsequence problem

**Theorem (paper proof).** Failure of all-history common-subsequence
existence in a finite game implies a finite number $m$ and an error $d>0$
such that **every positive integer** $N$ fails the $m$-step test below.
Every step uses the **same** length $N$. At fixed accuracy
one can instead use a finite grid of continuation prices, delete failing
prices, and test the remaining menus. The number of deletions is bounded
independently of $N$.

The [physical prefix iteration](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator)
tests all sufficiently large physical horizons through a deadline. Here
each finite tree has just one physical test at its deadline. The weaker
conclusion asks for one sequence of good horizons common to all histories.
The [unrestricted target](uniform-subgame-perfection.md#exact-target)
implies this conclusion, so failure of the test at all lengths would
disprove that target.

## Three equivalent statements

Use the [finite public game model](target-and-sources.md) with absolute reward
bound $B\ge1$, payoff box $Q=[-B,B]^I$ and sup norm. Write $U_i(h,n)$
for the expected honest total of the next $n$ rewards from the public
history $h$, and $D_i(h,n)$ for its maximum over unilateral behavioral
continuations of $i$. Both can be evaluated by backward induction in a
finite tree. At every pre-action node one takes the prescribed product
for $U$, and for $D_i$ maximizes over current pure actions of $i$ against
the prescribed rivals, followed by the appropriate optimization in each
actual child. The maximizer may depend on the horizon and the entire
record.

Fix a proposed root vector $v\in Q^S$. The three statements below are
equivalent. They are also equivalent with the clauses about $v$ omitted
throughout, in which case one fixed $v$ can be recovered.

1. **Common subsequence.** For every $q>0$ there is one independent
   public profile and one sequence $n_j\to\infty$ such that at every
   feasible history $h$, including those of zero probability, for all
   sufficiently large $j$ depending on $h$,
   $$
   D_i(h,n_j)\le U_i(h,n_j)+qn_j\qquad(i\in I).
   $$
   At all original starts $s$ also require
   $\|U(s,n_j)/n_j-v(s)\|_\infty\le q$ for all sufficiently large $j$.
2. **Finite iteration.** For every $d>0$ and $m\ge1$, some integer
   $N\ge1$ has all state menus nonempty after $m$ iterations of
   $H_{N,d}$ from $Q$ and, at each state $s$, a remaining price within
   $d$ of $v(s)$.
3. **Finite grid.** For each $d>0$ fix any finite $d/8$-net $G_d$ of
   $Q$ consisting of members of $Q$. For every $d>0$, some integer
   $N\ge1$ admits nonempty sets $Z_s\subseteq G_d$ in every state with
   $Z\subseteq H_{N,d}(Z)$ and $\operatorname{dist}(v(s),Z_s)\le d$.

Equivalently one can require arbitrarily large $N$ in statements 2
and 3. The proof of $1\Rightarrow3$ already gives this stronger form.

### The finite operator

For a family $X_s\subseteq Q$, membership $x\in H_{N,d}(X)_s$ requires
$x\in Q$ and a full $N$-stage public tree from $s$. At every internal
history prescribe independent mixed actions, and give each leaf $h$ a
price $z_h\in X_{s_h}$ at its actual last state. Let $y(h)$ and $p_i(h)$
be respectively the honest expected leaf vector and player $i$'s best
expected leaf coordinate from $h$. These use the same prescriptions and
successor laws as the physical tests, with zero interim rewards and the
assigned prices at the leaves. Require
$$
\begin{aligned}
 p_i(h)&\le y_i(h)+d &&\text{at every internal history, for every }i,\\
 \|y(s)-x\|_\infty&\le d,\\
 x_i-d&\le U_i(s,N)/N\le D_i(s,N)/N\le x_i+d &&\text{for every }i .
\end{aligned}                                                        \tag{1}
$$
The first test covers a unilateral plan through the whole remaining
tree, including one that changes the successor or the date of exit.
The last line tests the physical payoffs only at the root, at length
$N$. The operator is monotone in $X$ and $d$, permits empty menus, and
maps compact menus to compact menus by finite-tree continuity and
compact projection.

## Proof of equivalence

### Common subsequence gives a finite grid

Fix $d$ and use statement 1 with $q\le d/8$. Along a further subsequence
all honest averages converge at every feasible history to vectors $b(h)$.
There are countably many histories. For every fixed finite length $L$
the prices $b$ at that depth have honest expectation $b(h)$ from $h$,
and under any unilateral policy through that depth their expected
coordinate is at most $b_i(h)+q$. Indeed use the finite policy and then
resume compliance. The first $L$ dates have vanishing weight, and at
each of the finitely many leaves replacing $n_j-L$ by $n_j$ changes
totals by at most $BL$. Take the limit in the honest and deviation
comparisons. This reasoning applies for every integer $L$ separately.

Round each $b(h)$ to a fixed nearest point of $G_d$. At state $s$ let
$Z_s$ consist of all rounded prices attained at records ending there.
Select one such record for each of these finitely many prices. Choose
$N=n_j$ sufficiently large that at **all** selected records the honest
physical average is within $d/8$ of $b(h)$ and the physical regret is
at most $q$. Reroot the profile at each selected record and pay the
rounded $b$ at depth $N$. The unrounded terminal comparison just proved
applies at each internal node with its own remaining length. Rounding
costs at most $d/4$ in terminal regret and at most $d/4$ in the difference
between the honest root terminal price and its assigned rounded point.
The physical error in (1) is at most $q+d/4$. The rounded prices at the
original starts are within $q+d/8$ of $v$. Every sufficiently late $n_j$
therefore works in statement 3.

### Iteration and the deletion bound

Statement 3 implies statement 2 by monotonicity. Conversely, fix $d$ and
write $M=|S|\,|G_d|$. At a given $N$ define
$$
 Z_s^0=G_d,\qquad Z_s^{k+1}=G_d\cap H_{N,d}(Z^k)_s .
$$
The families decrease. Each strict decrease removes at least one of the
$M$ state-price pairs, so $Z^M=Z^{M+1}$. This is the largest grid family
satisfying the inclusion in statement 3.

Let $X^k$ be the unrestricted box iteration at the same $N$ with error
$d/2$. Rounding every member of $X_s^k$ to its nearest grid point gives
a subset of $Z_s^k$. For induction, round just the initial price and all
leaf prices of a witness in (1). The terminal regret and the honest root
price error each increase by at most $d/4$, and the physical comparison
error by at most $d/8$. The rounded leaves belong to the preceding grid
family by induction. Thus statement 2 at $m=M$ and error $d/2$ supplies
statement 3, including the root distance bound. This proves the claimed
uniform bound on the depth needed to witness failure at the smaller error.

### Assembling a profile at common horizons

Suppose statement 3 holds. Choose a sequence $d\downarrow0$ with
corresponding grids, menus and witnessing lengths. Pass to a subsequence
on which the lengths tend to infinity or have a single fixed value $N_*$
and on which the menus converge in Hausdorff distance
in every state to nonempty compact sets $X_s$, using compactness of the
space of nonempty compact subsets of $Q$. Then $v(s)\in X_s$. If no
root requirement was imposed, choose any $v(s)\in X_s$ now, before the
requested tolerance.

For every $e>0$ there are arbitrarily large common lengths $N$ with
$$
                     X\subseteq H_{N,e}(X).                         \tag{2}
$$
For lengths tending to infinity, take a witnessing grid family $Z$ at
distance at most $e/4$ from $X$ and tolerance at most $e/4$.
For any $x\in X_s$ start with the tree
of a point in $Z_s$ within $e/4$ of $x$. Move every leaf to a nearest
member of the corresponding $X$ menu. Each expectation, honest or
deviating, moves by at most $e/4$. Counting the initial price change
and both sides of each comparison gives (2). The length works for the
entire family, even if the menus $X_s$ are infinite.

In the fixed-length case the same reasoning gives
$X\subseteq H_{N_*,e}(X)$ for every $e>0$. At each starting price take
a converging subsequence of the finitely many products and leaf labels
in these trees as $e\downarrow0$. By compactness of the menus and
continuity of finite-tree payoffs, $X\subseteq H_{N_*,0}(X)$. Concatenate
any number of these exact trees, using the leaf price as the next entry
price. The terminal tests on the concatenation follow by conditioning at
the boundaries, including from an internal history of the first partial
tree. The honest entry prices are martingales and the deviator's own entry
prices are supermartingales under its unilateral policy. Summing the
physical tests on full blocks gives (1) at error zero for every multiple
of $N_*$. This proves (2) also in this case. In fact repeating the exact
trees gives the full uniform target directly, since the two incomplete
blocks from any history cost at most $4BN_*/n$ at horizon $n$ on each
side of the comparison.

Fix $q>0$ and choose positive errors $e_k$ with $4\sum_{k\ge1}e_k<q$.
Inductively choose lengths $N_k$ satisfying (2) at $e_k$ and
$$
 N_k\ge k\left(1+\sum_{\ell<k}N_\ell\right).
$$
At root $s$ use the first tree for $v(s)$. At every leaf of a
generation-$k$ tree start the generation-$(k+1)$ tree for that leaf's
price at the realized state, including after off-path observations.
All selections can be made deterministically at the countably many
records. The strategy is one profile on the original observations.

Fix a history $h$ in generation $k$, treating boundaries as entries to
the new generation. Use as its comparison price $b$ the current tree's
honest expected leaf vector from $h$, except at a block entry where we
use the assigned entry price itself. For $j>k$ let $Z_j$ now denote
the random entry price of generation $j$. Successive conditioning in
(1) gives
$$
 \|\mathbb E_\sigma Z_j-b\|_\infty\le\sum_{\ell=k}^{j-1} e_\ell,
 \qquad
 \mathbb E_{\tau_i,\sigma_{-i}}(Z_j)_i
       \le b_i+2\sum_{\ell=k}^{j-1}e_\ell .                         \tag{3}
$$
On the first partial block the terminal test holds at $h$ itself.
Each later block costs at most $e_\ell$ honestly and $2e_\ell$ for a
deviator relative to the assigned price. The conditioning permits any
changes of the observed route and all future contingent actions.

Use $n_j=N_j$ as the common sequence of test horizons, measured afresh
from $h$. The number $P$ of dates before generation $j$ is deterministic
and at most $\sum_{\ell<j}N_\ell$. Compare the next $N_j$ dates with the
entire generation-$j$ block. Removing the first $P$ and appending the
last $P$ dates of that block changes totals by at most $2BP$. A deviating
policy can be extended to the appended dates by any rule. Applying the
physical test at the entry to generation $j$ and (3) gives
$$
\begin{aligned}
 \|U(h,N_j)/N_j-b\|_\infty
    &\le \sum_{\ell=k}^j e_\ell+2B/j,\\
 D_i(h,N_j)/N_j
    &\le b_i+2\sum_{\ell=k}^j e_\ell+2B/j .
\end{aligned}                                                       \tag{4}
$$
Thus the regret is below $q$ eventually at every history, and the
original roots have the required approximation to $v$. The maximum
over the finitely many roots gives a common starting index. This
proves statement 1. $\square$

## Common windows of arbitrarily large relative width

The same hypotheses give more than isolated successful horizons.
Choose integers $L_j\ge j^2$ in advance, with any desired growth.
There are lengths $N_j\to\infty$ such that, for every tolerance and
every choice of roots in the limiting menus $X_s$, a single profile
for that choice has convergent honest and optimal expected averages
at every history as $j\to\infty$, **uniformly in the horizon** over
$$
                     jN_j\le n\le L_jN_j .                         \tag{5}
$$
The limits obey the common-subsequence requirements. For each such
profile the limiting regret tends to zero uniformly over histories as
their depth tends to infinity.

To see this, choose $e_j>0$ with $\sum_j L_j e_j<\infty$. Choose $N_j$
from (2) at this error, with
$N_j\ge j(1+\sum_{\ell<j}L_\ell N_\ell)$. Use $L_j$ consecutive
generation-$j$ blocks, always starting the next one at the assigned
leaf price. For a requested $q$, start the profile at generation $k_0$
so late that $4\sum_{\ell\ge k_0}L_\ell e_\ell<q$. This leaves the
windows independent of the tolerance and the choice of root prices.

Fix a history $h$ in generation $k$ and $j>k$. Let $Z_j$ be the first
entry price in generation $j$. From $h$ put
$$
 A_j=\mathbb E_\sigma Z_j,\qquad
 W_{ij}=\max_{\tau_i}\mathbb E_{\tau_i,\sigma_{-i}}(Z_j)_i.
$$
These are finite-tree expectations. Write $R_{j,r}=\sum_{j\le\ell<r}L_\ell e_\ell$.
For $r>j$, conditioning over the intervening blocks gives
$$
 \|A_r-A_j\|_\infty\le R_{j,r},\qquad
 -R_{j,r}\le W_{ir}-W_{ij}\le2R_{j,r}.
$$
For the lower bound maximize to the first entry of generation $j$
and comply thereafter. Thus both sequences converge. Their limits
are within the honest and upper bounds of (3) with the corresponding
infinite weighted sums in place of the finite sums.

At any $n$ in (5), discard the prefix of length $P$ from $h$ to the
first generation-$j$ entry and any final incomplete block. There are
only generation-$j$ blocks between them. The discarded dates cost at
most $2B(P+N_j)/n\le4B/j$ in a comparison of averages for $j\ge2$.
On each complete block the conditional physical test costs $e_j$
relative to its assigned price. The expected price at that entry
differs honestly from $A_j$ by at most $(L_j-1)e_j$, and is at most
$W_{ij}+2(L_j-1)e_j$ in the deviator's coordinate. For a lower bound
on the optimal physical payoff, maximize to the first entry and then
comply throughout the generation. These estimates give
$$
 \|U(h,n)/n-A_j\|_\infty\le L_je_j+4B/j,\qquad
 |D_i(h,n)/n-W_{ij}|\le 2L_je_j+4B/j .
$$
This proves convergence over (5). At all histories in generation $k$
the limiting regret is at most $3\sum_{\ell\ge k}L_\ell e_\ell$.
Each generation has finite duration, proving the assertion about depth.
At a root the honest limit is within $\sum_{\ell\ge k_0}L_\ell e_\ell$
of its selected price.

## When a fixed block length can be repeated

Here is a sufficient test for the **full uniform target** using only
endpoint changes of price in the synchronous blocks. Suppose there
are grid witnesses as in statement 3 along $d\downarrow0$ with the
following additional inequalities for some $\kappa\downarrow0$.
At each entry $(s,x)$ let $Z$ be the leaf price in its selected tree.
For each player $i$, require
$$
\begin{aligned}
 |\mathbb E_\sigma(Z_i-x_i)|
   &\le\kappa\,\mathbb E_\sigma[(Z_i-x_i)^2],\\
 \mathbb E_{\tau_i,\sigma_{-i}}(Z_i-x_i)
   &\le\kappa\,\mathbb E_{\tau_i,\sigma_{-i}}[(Z_i-x_i)^2]
                     &&\text{for every unilateral block plan.}
\end{aligned}                                                       \tag{6}
$$
Both tests are finite because it suffices to check pure contingent
plans. There is no restriction on individual jumps inside the tree.

At a fixed accuracy repeat the length-$N$ trees, selecting the next
tree from the actual state and assigned terminal price. For each
coordinate let $f(t)=t-2\kappa t^2$, $l(t)=t+2\kappa t^2$ and take
$4\kappa B\le1$. Under any unilateral continuation of $i$, conditionally
on the full entry record,
$$
 \mathbb E[f(Z_i)-f(x_i)]
=(1-4\kappa x_i)\mathbb E(Z_i-x_i)-2\kappa\mathbb E[(Z_i-x_i)^2]\le0 .
$$
The prefactor lies in $[0,2]$, so the last inequality follows from (6).
Under compliance the analogous difference for $l$ is nonnegative by
the other sign in (6). Consequently every later entry price has expected
coordinate at most $x_i+2\kappa B^2$ under the deviation and within
$2\kappa B^2$ of $x_i$ honestly. This is the quadratic correction of
the [separated-jump proof](uniform-subgame-perfection-charged-restarts.md#infinite-price-ranges-with-separated-jumps)
applied across entire finite trees.

From any history inside a block, take as reference its honest expected
leaf vector $y(h)$. On the inherited part ending at that leaf, (1)
charges zero honestly and at most $d$ for the deviator in the terminal
comparison. The subsequent entry bounds apply conditionally at the
leaf. From a block entry take reference $x$ directly. Summing (1) over
the complete physical blocks and allowing at most two partial blocks
gives, for every horizon $n$ and either reference $b$,
$$
\begin{aligned}
 \|U(h,n)/n-b\|_\infty&\le d+2\kappa B^2+4BN/n,\\
 D_i(h,n)/n&\le b_i+2d+2\kappa B^2+4BN/n .
\end{aligned}
$$
The conditioned plans can change every later entry and may depend on
$n$. Choose the accuracy first and then a common cutoff. The root
distance from $v$ adds at most $d$, or one can take a convergent
subsequence of the finitely many states' starting vectors before
choosing accuracies. This proves the full target under (6).

**Unchecked repetition can fail.** In a one-player game a live state
pays zero. Wait loops there and End enters an absorber paying $-1$.
Take singleton menus $\{0\}$ and $\{-1\}$, using a grid containing
both values. For every $N$ and $0<d<1$, prescribe Wait through date
$N-1$, then End with probability $d$ if still live. Every live node
has honest terminal value $-d$ and optimal terminal value zero. The
root physical test at $N$ is exact because the first possible prescribed
exit occurs on the last date. The absorbing tree passes exactly.
Repeating these blocks gives eventual absorption almost surely, hence
honest average tending to $-1$, while always waiting earns zero.
In (6) the absolute honest drift and the second moment are both $d$.
This refutes unrestricted repetition of the **selected** trees.
The game has the exact solution Wait at every live history.

## A uniform finite test over game parameters

Fix the numbers of players and states and the action sets at each state.
Normalize absolute rewards to at most one. Use rational grids $G_d$
as above for positive dyadic $d$, and omit the prescribed-root clauses.
The following are equivalent.

* Every game of these dimensions has the common-subsequence property.
* For every such $d$ there is a **single finite bound** $L$ such that
  every game of these dimensions passes statement 3 at $d$ for some
  $1\le N\le L$. The length and the chosen grid family may depend on
  the game.

Equivalently, a real counterexample to the common-subsequence property
of these dimensions exists exactly
when for some fixed dyadic $d$, **for every finite $L$ there is a
rational game** of these dimensions failing the grid test at $d$ for
all $1\le N\le L$. The rational game may vary with $L$.

**Perturbation bound.** Measure distance between games by the maximum
of their sup reward difference and the largest total variation distance
between corresponding transition rows. Suppose a game passes the grid
test at $d/2$ and length $N$. Any game within $d/(16N)$ passes at $d$
and that same length.

To prove this, round the entry and leaf prices in the old witnesses to
$G_d$ and retain one witness at each attained entry point in each state.
All state menus remain nonempty. As in the deletion proof the errors
in (1) are at most $3d/4$. Complete every tree to all formal state-action
records, allowing transitions with zero probability. At each first
infeasible record, choose arbitrary leaf labels in the corresponding
rounded menus and prescribe by backward Nash induction in the remaining
terminal-only game, treating that record as a fresh start. At a leaf
just assign its price. This gives zero terminal regret on the added
subtrees under the old transition law and leaves all earlier expectations
unchanged. Thus the terminal tests hold at every formal history.

For a fixed plan profile used in both games, couple equal actions while
the two records agree and couple the next states with disagreement
probability at most the game distance $\delta$. Through any $n\le N$
dates the probability of disagreement is at most $n\delta$. Expected
leaf coordinates therefore move by at most $2N\delta$, and expected
physical averages by at most $\delta+2N\delta$. The same bounds apply
to the optima since they are uniform over plans on the completed trees.
The terminal regret can thus increase by at most $4N\delta\le d/4$,
and the other errors by at most $3N\delta\le d/4$. Restriction to the
new feasible histories gives the asserted perturbation bound.

**Compactness.** If every game has witnesses, take for each game one
length at $d/2$ and the open neighborhood in the perturbation bound.
The product of the normalized reward box and transition simplexes is
compact, so the maximum length in a finite subcover works. Conversely
the bound at each dyadic scale gives witnesses at vanishing errors for
every game. The assembly proof needs only such a sequence of errors.

For the rational formulation, a real failure at $2d$ for all lengths
persists at $d$ through length $L$ for any rational game within
$d/(8L)$, by the perturbation bound in reverse. One can use the finite
lattice of denominator $M=\lceil8|S|L/d\rceil$. Round rewards to
nearest lattice values and each transition row by first rounding down
the row times $M$, then distributing the missing units to coordinates
of largest fractional part. Every probability moves by at most $1/M$,
so row total variation is at most $|S|/(2M)$. This meets the distance
bound. A dyadic failure
level exists if the property fails, since success at all dyadic scales
would give the property. In the other direction, take a convergent
subsequence of the rational games as $L\to\infty$. A successful test
at $d/2$ at any fixed length for the limit would give a successful
test at $d$ for all sufficiently late games in that subsequence. This
contradicts their defining failures. The limiting game therefore fails
the common-subsequence property and the unrestricted target.

For each fixed $d,L$ the universal bounded assertion is a finite sentence
over the real closed field, by using completed formal trees and the
encoding below. This supplies no bound on $L$ as a function of $d$.

## Scope of the obstruction

For rational game data and a rational grid and tolerance, each fixed
$N$ gives a finite real-algebraic test. At a proposed state-price pair
enumerate maps of feasible leaves into the previous state menus. Use
simplex variables at every internal history. Compute honest leaf and
physical expectations by the finite product recursions, and the optimal
values by finite maxima over pure rows with subsequent optimal child
values. Each maximum is expressible by domination of every row and
equality with at least one. Impose (1) and perform the grid deletions
above. There is no bound here on the first successful horizon, when one
exists.

The first box iteration always survives without prescribed $v$. Use
a finite-horizon subgame-perfect equilibrium by backward induction,
take its honest average as the initial price, and assign that same
price at every leaf of its tree. The remaining existence problem is
to rule out a fixed later iteration failing for every $N\ge1$.
The grid bound permits varying $N$ while keeping the universe of
candidate prices fixed.

## A global potential on menus

For the existence question without a prescribed root price, failure
in fact excludes **every ordered list** of $m$ positive lengths for
some fixed $m,d$. The length may change between successive iterations.
There is a corresponding strict potential on the space of menus.

Let $\mathcal K$ be the compact space of families of nonempty compact
subsets of $Q$, with the maximum Hausdorff distance over states. Define
$$
 c(X,Y)=\inf\{d\ge0:\ \exists N\ge1,\ X\subseteq H_{N,d}(Y)\}.
$$
This is finite, since an error of $2B$ always suffices. Write $d_H$ for
the distance. For any witness from $X$ to $Y$, an entry in $X'$ can
use the tree of a nearest entry in $X$, moving every leaf to a nearest
point of $Y'$ at its actual state. Applying this comparison in both
directions gives
$$
 |c(X,Y)-c(X',Y')|\le d_H(X,X')+2d_H(Y,Y').
$$
The cost increases weakly upon enlarging $X$ and decreases weakly
upon enlarging $Y$.

**Path criterion.** The common-subsequence property holds exactly when
there is an infinite path $X^0,X^1,\ldots$ in $\mathcal K$ with
$c(X^{j-1},X^j)=0$ for every $j\ge1$. Necessity follows from (2) by
using the same $X$ throughout. For sufficiency choose any root vector
in $X^0$ and errors $e_j>0$ with $4\sum_j e_j<q$. For each edge choose
one length $N_j$ with $X^{j-1}\subseteq H_{N_j,e_j}(X^j)$. Concatenate
these blocks as in (3), which applies without any growth assumptions.

Use test horizons $S_j=\sum_{\ell=1}^j N_\ell$. At a fixed history $h$
of depth $r$ in block $k$, compare the next $S_j$ dates to the full
blocks $k+1,\ldots,j$. The inherited remainder and the $r$ dates after
the end of block $j$ have combined length $S_k$. For each full block
$\ell$, apply (3) to its entry and then the physical comparison at its
length $N_\ell$. Its expected average from the earlier start is within
$\sum_{t\ge k}e_t$ of the comparison price $b$ honestly and at most
$b_i+2\sum_{t\ge k}e_t$ for the deviator. The lengths are deterministic.
Weighting by $N_\ell/S_j$ and allowing $2B S_k/S_j$ on each side for
the discarded dates gives the required limits since $S_j\to\infty$.
This proves the converse, even if the chosen lengths stay bounded.

**Potential criterion.** Failure is equivalent to the existence of
a bounded Lipschitz function $P:\mathcal K\to\mathbb R$ decreasing
weakly under menu inclusion, and $a>0$, such that
$$
                P(X)\ge 1+P(Y)-a\,c(X,Y) \quad(X,Y\in\mathcal K). \tag{7}
$$
Such a function decreases by at least one on every zero-cost edge and
therefore excludes an infinite path. Conversely, if no infinite path
exists, compactness and continuity imply that for some $m\ge1$
$$
 \gamma=\min_{X^0,\ldots,X^m\in\mathcal K}
               \sum_{j=1}^m c(X^{j-1},X^j)>0 .
$$
Indeed a zero minimum at every length gives arbitrarily long zero-cost
paths and an infinite one by diagonal extraction. For $d<\gamma/m$
no list of $m$ lengths can have all its box iterates nonempty. If it
did, reading the successive output menus in reverse order would give
a path of total cost at most $md$.

Take $a>m/\gamma$ and let $P(X)$ be the supremum over all finite paths
starting at $X$ of the sum of $1-a\,c$ over their edges, allowing the
empty path of weight zero. Any final $m$ edges have strictly negative
total weight, so the supremum is attained on a path of length less
than $m$. Thus $0\le P\le m-1$. Only the first edge depends on the
initial point when one fixes the remaining vertices, giving Lipschitz
constant at most $a$ and the required monotonicity. Prepending any
single edge to a maximizing path proves (7).

**Testing just the final menus.** With varying lengths the intermediate
menus need not be nested. Even if the test looks only at the final
output, failure still excludes every list of some fixed length $m$
at some fixed error $d>0$. Let $R$ consist of the states reachable
from a directed cycle of the graph of all feasible transitions,
including the cycle states themselves. This set is closed under all
successors and every member has a predecessor in $R$.

If the game on $R$ has the property then so does the whole game.
Take its fixed vector $v_R$, set $K=|S|$ and use backward Nash induction
through $K$ dates with terminal prices $v_R$. Every feasible path of
that length has repeated a state and therefore ends in $R$. Use the
backed-up honest prices as the fixed initial targets. On arrival at
depth $K$ restart the witness on $R$ at error $q/4$. At a history with
$l$ dates left in the initial tree and honest terminal price $y$, the
honest average at its common horizons $n_j$ is within
$q/4+2Bl/n_j$ of $y$ eventually. The optimal average is at most
$y_i+q/2+2Bl/n_j$, by the terminal equilibrium comparison and the
root bounds in $R$. Here removing $l$ dates from a residual horizon
costs at most $Bl$ in totals by truncation and extension of policies.
Later histories use the witness on $R$ directly.

Thus a failure already occurs on $R$. Apply the ordered-list result
there, obtaining $m,d$ for which some intermediate state menu empties
in every list. The full box iterates restrict to exactly those on $R$.
An empty menu at a state of $R$ forces an empty output at some state
of $R$ after the next iteration of any length $N$. Trace $N$ predecessor
edges in $R$ backwards from the empty state. The public tree from that
predecessor requires a price on the resulting feasible leaf, even when
the prescriptions give this path probability zero. Induction propagates
emptiness to the final output.

Consequently one route to existence is to show that for every such
candidate $P$ and arbitrarily small $\eta>0$ one can choose nonempty
menus and a single common length with
$X\subseteq H_{N,\eta}(Y)$ and $P(X)\le P(Y)+\eta$.
This is also necessary by (2). It permits the menus on both ends of
the proposed comparison to vary with the potential.

The profile in (4) may have very long intervals between test horizons.
Repeating a single grid block indefinitely would instead charge its
terminal error at every boundary. A proof of the full uniform target
by repetition needs further control of this accumulation, as in the
[charged restart comparison](uniform-subgame-perfection-charged-restarts.md).
