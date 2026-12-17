# Carrying the error when replacing a continuation price

**Theorem (paper proof).** Take [common-subsequence witnesses](uniform-subgame-perfection-synchronous.md#three-equivalent-statements)
in a finite game, with errors $e\downarrow0$. As in the
[downward-cover theorem](uniform-subgame-perfection-downward-covers.md),
pass to a further common subsequence for each profile. Write $u(h),p(h)$
for the limiting honest and optimal unilateral averages at a feasible
history $h$, so $0\le p-u\le e$ coordinatewise. Let $Z_s$ be the closure
of these pairs at state $s$, and $A_s$ its projection onto the upper
prices $p$.

Suppose for each such profile there are a nonempty compact set of
shifts $E\subseteq[-e,e]^I$ common to all states and finite sets $C_s$
of **attained** upper prices at $s$ satisfying
$$
                A_s+E\ \subseteq\ C_s+E+[0,e]^I .                \tag{1}
$$
In particular $A_s+E\subseteq C_s+E$ suffices. The sets and their
cardinalities may vary with the profile. Then the
[unrestricted target](uniform-subgame-perfection.md#exact-target)
holds, retaining any limiting root vector of the witnesses.

At a replacement, carry the shift to the next record and adjust it to
pay for the change of representative. The resulting upper price can
decrease. The physical strategy needs only a finite list of starting
records even when the shift takes infinitely many values.

## Proof

### 1. Matching at a switch

Fix $0<e<1/8$ and one actual record for each member of $C_s$. Bounds
and distances below use the sup norm. For any $(u,p)\in Z_s$ and shift
$d\in E$, select a representative $r$ and $d'\in E$ with
$$
                0\le p+d-p(r)-d'\le e\mathbf1 .                   \tag{2}
$$
Then $\|p-p(r)\|_\infty\le3e$ and $\|u-u(r)\|_\infty\le4e$.
Use the new shift $d'$ throughout the next piece. All choices may be
fixed at the countably many public records. The shift uses only the
observed history.

### 2. An entry test uniform over shifts

Let $B\ge1$ bound absolute stage rewards. Use
$$
       \kappa=\frac{e}{4(B+1)^2},\qquad f(v)=v-\kappa v^2
                          \quad (|v|\le B+1).
$$
Then $0<f'(v)=1-2\kappa v<2$ and $0\le v-f(v)\le e/4$. Against the
prescribed rivals on a copied tree, let $\mathbb E_{j,a}$ use the
indicated pure action $a$ of $j$ and the actual joint action and
successor observations. By the [subsequence recursions](uniform-subgame-perfection-stopping-prices.md#prices-from-the-same-sequence-of-horizons),
$\mathbb E_{j,a}p'_j\le p_j$. With the shift held fixed the charge for
the observed action satisfies
$$
\begin{aligned}
 c_j(h,a;d)
   &=f(p_j+d_j)-\mathbb E_{j,a} f(p'_j+d_j)\\
   &=f'(p_j+d_j)(p_j-\mathbb E_{j,a}p'_j)
                        +\kappa\mathbb E_{j,a}(p'_j-p_j)^2\\
   &\ge\kappa\mathbb E_{j,a}(p'_j-p_j)^2 .
\end{aligned}                                                     \tag{3}
$$

Fix a target $i$. Use the [recurrent class construction](uniform-subgame-perfection-downward-covers.md#why-a-qualifying-entry-occurs)
from each representative. Its occupation argument uses only the
original profile and $b_j(t)=\min_{p\in A_t}p_j$. Almost surely under
compliance the pair converges to $(a,P)$, and some closed irreducible
class $D$ of stationary products consists of states visited infinitely
often. At every $t\in D$, $(a,P)\in Z_t$, every pure override of $j$
has $\mathbb E_{j,\mathrm{override}} b_j(t')\le P_j$, and the invariant
mean for $i$ is at most $a_i+e$.

Use the first entry test of that construction, requiring the current
state to lie in such a class, $\|u(h)-a\|_\infty\le e$, and
$$
  2(P_j-p_j(h))_+
       \le \kappa\sum_{\ell\ \mathrm{before}\ h}
                  \mathbb E_{j,a_{j,\ell}}(p'_j-p_j)^2
                    \qquad (j\in I).                             \tag{4}
$$
The sum starts at the current preparation's root and uses the recorded
actions. If any summand is positive, convergence eventually gives (4).
Otherwise $p_j$ stays exactly constant almost surely on the sampled
path, since a zero conditional second moment forces zero change on
every child of positive conditional probability. This applies at all
dates simultaneously. Thus the test eventually succeeds almost surely,
including when the price approaches its limit strictly from below.
By (3) and the derivative bound, (4) pays for replacing $f(p_j(h)+d_j)$
by $f(P_j+d_j)$ for **every** shift. Keep the shift unchanged on entry.

The test is independent of $d$. One finite deadline $T$ therefore
gives honest success probability at least $1-e$ from every representative.
Fix a choice of class and prices at each of the finitely many first hits
through $T$.

### 3. The controller and the stopped comparisons

Use the [controller for the target](uniform-subgame-perfection-downward-covers.md#one-controller-for-the-target)
with these preparations. In a class use the constant pair $(a,P)$ and
the same Poisson alarm for the physical rewards of $i$. At a failed
preparation or a supported alarm, apply (2) to the outgoing pair at
the actual state and start a physical block. At the end of a block
apply (2) and start a fresh preparation. Each block copies the chosen
record for $L$ dates. All finitely many preparations and classes are
fixed before choosing the alarm threshold and then $L$ on the common
sequence, as in (4) of the controller proof.

On a unilateral unsupported action of $j$ in a class, at the actual
successor $t'$ take a pair in $Z_{t'}$ with upper coordinate $b_j(t')$,
then apply (2) with the old shift and start a block. This works even
if the minimum is attained only in the closure. The conditional mean
of the new shifted coordinate is at most $P_j+d_j$. With several
unsupported actions choose any representative and shift at that state.

Write $y,p^*$ for the active unshifted honest and upper labels, using
the new piece at a switch. Under any policy of $j$ use the account
$f(p^*_j+d_j)$ plus the charges (3) since entry to the current
preparation, with no added charges outside preparations. It is a
supermartingale from a fresh start. During preparation (3) gives the
conditional equality before switching and (4) pays for entry. In a
block use concavity and the original upper inequality. In a class use
the constant shifted price and, on an unsupported action, concavity
and the conditional bound above. At every replacement (2) decreases
the shifted price weakly. Discarding unused charges can only lower
the account.

At any bounded public stop $S$ from a fresh representative $r$ this
gives
$$
       \mathbb E p^*_j(S)\le p_j(r)+2e+e/4 .                     \tag{5}
$$
The $2e$ pays for the shifts at both ends. From inside an inherited
preparation first use the uncorrected shifted supermartingale until
the stop or the end of that preparation. The shift is fixed through
this piece, and on entry to a class the upper price increases by at
most $2e$ by the honest entry test and the two gaps in $[0,e]$.
At failure (2) applies directly. For the rest use the corrected
account. Thus the unilateral upper error in $y_j$ is at most $6e$
from every history, allowing also $p^*_j-y_j\le e$.

Under compliance a fresh preparation leads to another block with
probability at most $2e$, counting failure and the class alarm.
Unsupported actions have probability zero. From any inherited history
the expected number of joins through a bounded stop is at most
$3+3/(1-2e)$ by the geometric bound in the controller proof. The
honest labels are martingales within pieces, and each join costs at
most $4e$, counting an immediate entry separately. Thus their absolute
stopped errors are at most $28e$.

### 4. The physical bound and assembly

The [physical comparison](uniform-subgame-perfection-downward-covers.md#physical-comparison)
uses unshifted upper prices. Let $C$ be its combined additive bound
for one preparation and class, so $C/L\le e$. Through $n$ dates there
are at most $1+n/L$ such pieces of each kind. The class excess is at
most $2e$ per date plus its additive bound, and a complete block costs
at most $e$ per date over its entry price in conditional expectation.
The unfinished block costs at most $2BL$. At each date use (5) for
the target, stopping at the date or, if in a block, at its entry.
The fixed length known at entry makes this a bounded stopping time.
The optimal expected physical total therefore satisfies
$$
           D_i(r,n)/n\le p_i(r)+6e+(C+2BL)/n .
$$

Pass to a simultaneous Hausdorff limit of the honest menus, preserving
the desired limiting root prices. Start near any member of a limit
menu by taking an approximating pair and applying (2) with any initial
shift. Its honest price changes by at most $4e$, plus at most $e$ for
an immediate class entry. All visited honest labels belong to the
current honest menus. The [normal tree construction and assembly](uniform-subgame-perfection-downward-covers.md#passing-to-the-fixed-vector)
now apply, since the stopped and physical errors vanish and the
original witnesses still supply the common subsequence at all
histories. This proves the theorem. $\square$

## Compact subsets of a tradeoff line

Suppose at state $s$ the closure $A_s$ consists of $(x,1-x)$ for $x$
in a nonempty compact subset $S_s$ of $[0,1]$. Assume that the two
extreme points of $S_s$ and both endpoints of each complementary
gap of length at least $2e$ between them are attained parameters.
The subsets may differ by state and may have infinitely many gaps.
Take $E=\{(t,-t):|t|\le e\}$. There is a finite set of attained
parameters $F_s\subseteq S_s$ with
$$
              S_s+[-e,e]=F_s+[-e,e].                            \tag{6}
$$
Indeed include these extreme points and gap endpoints. There are
finitely many such gaps. The corresponding closed intervals of
radius $e$ cover a relative neighborhood in $S_s+[-e,e]$ of each
point at distance exactly $e$ from $S_s$. At a gap of length exactly
$2e$ the two intervals meet and together cover a neighborhood.
Use the relative interior of the union of the selected intervals.
Every remaining point has distance strictly less than $e$ from
$S_s$ and so lies in an open interval of radius $e$ centered at
an attained parameter by density. Compactness gives a finite subcover.

Taking $C_s=\{(x,1-x):x\in F_s\}$ gives exact matching in (1).
In scalar terms the incoming price is $x+t$. Select a representative
$x_0$ with $|x+t-x_0|\le e$ and carry $t'=x+t-x_0$. Both shifted
coordinates agree exactly across the replacement. The same argument
applies if only one state has this tradeoff and the other states have
finite attained sets, by including their full sets in $C_s$.

## Polytopes of arbitrary dimension

There is a higher-dimensional version, allowing different affine spans
and orientations at different states. For a given profile suppose each
$A_s$ is a finite union of compact convex polytopes $P$. On **every
nonempty face** of each $P$, including $P$ itself, suppose upper prices
attained at that state are dense in the face. In particular all the
vertices are attained. Then (1) holds with no downward remainder.

Use one summand for every polytope in the finite list over all states.
Fix $c_P\in P$ and numbers $\delta_P>0$ so small that
$$
                 E=\sum_P\delta_P(P-c_P)\subseteq[-e,e]^I.
$$
Fix $P$ and write $\delta=\delta_P$. We claim there is a finite set
$C(P)$ of attained prices in $P$ with
$$
        P+\delta P=(1+\delta)P=C(P)+\delta P .                   \tag{7}
$$
At any $y=(1+\delta)p$ on the left let $F$ be the minimal face
containing $p$. Choose an attained $r\in F$ close enough to $p$ that
$(y-r)/\delta=p+(p-r)/\delta$ still belongs to the relative interior
of $F$. Then $r+\delta P$ contains a neighborhood of $y$ relative to
$(1+\delta)P$. Indeed an affine inequality $b\cdot x\le c$ defining
a facet at $p$ satisfies $b\cdot r=c$, so the two scaled inequalities
at $y$ have identical bounds $(1+\delta)c$. All the other inequalities
of the translate have strict slack at $y$. The two affine hulls agree.
This also works for singleton polytopes. Take a finite subcover by
these neighborhoods to prove (7).

In matching a price in $P$, use (7) on its own summand of $E$ and
leave all the other summands fixed. Taking the union of $C(P)$ for
each state proves (1). The same construction can include any finite
collection of compact subsets of lines using a short centered segment
per direction and the endpoint hypothesis of (6) at the corresponding
radius. One can also first lower every price by at most $e$ per
coordinate into the union being covered, provided its representatives
are still attained at that state. This gives precisely the downward
remainder allowed in (1).

## A limitation of the matching test

For each vector $\lambda\ge0$, minimize $\lambda\cdot p$ on both sides
of (1). The contributions from $E$ cancel and $C_s\subseteq A_s$,
so the minima on $A_s$ and $C_s$ agree. By separation this implies
$$
      \operatorname{conv} A_s+\mathbb R_+^I
                 =\operatorname{conv} C_s+\mathbb R_+^I .
$$
Both sums are closed, and a linear functional bounded below on either
has nonnegative coefficients. In particular an infinite set of distinct
unique minimizers for nonnegative linear objectives rules out (1).
On the arc $(x,(1-x)^2)$, $0\le x\le1$, the weights $(2(1-x),1)$
expose the indicated point uniquely. This obstruction applies to
matching a given set of upper prices at one accuracy. It says nothing
about the availability of different witnesses in the physical game.
