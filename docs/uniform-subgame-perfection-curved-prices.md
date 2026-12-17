# Paying for mismatched continuation prices after an alarm

**Theorem (paper proof).** Consider [common-subsequence witnesses](uniform-subgame-perfection-synchronous.md#three-equivalent-statements)
in the full model, with errors $e\downarrow0$. Normalize physical
rewards to $[0,1]$ by a common positive affine change. Use a further
common subsequence for each witness to obtain honest and best-reply
limits $(u,p)$ at every history. Write $A_s$ for the closure of the
attained upper prices at state $s$. One can leave out permanent states
with a fixed reward and no decisions. The following condition on the
remaining states suffices for the unrestricted target, with any
limiting root payoff vector of the witnesses.

For each witness, with $0<e<1/16$, suppose there are
$0<r<s_0/8$ and $0<s_0<e$. Write $b=1-s_0$. For every sufficiently
small $\alpha>0$ there are finite lists of actual records at each
state and a number $h>0$. For each $p\in A_s$ and designated player
$l$ one can select a record on the list at $s$, with upper price $p'$,
such that
$$
\begin{aligned}
 \|p'-p\|_\infty&\le e,\\
 \min(p'_j,b)&\le\min(p_j,b)+\alpha\mathbf1_{\{p_j>2r\}}
                                                &&\text{for all }j,\\
 p'_l&\le p_l-h                    &&\text{if } r/2\le p_l\le b+s_0/4 .
\end{aligned}                                                       \tag{1}
$$
The lists, $r,s_0,h$ and physical lengths can depend on the witness.
In particular $h$ may be arbitrarily small relative to $\alpha$.

This allows genuinely curved sets of prices, even if
[matching with a carried shift](uniform-subgame-perfection-shifted-prices.md#a-limitation-of-the-matching-test)
fails. We first give the argument for such sets and then the general
controller. The controller uses a different representative according
to the public attribution of an alarm. The attribution need only be
accurate from a fresh start. The proof accounts for an unbounded
number of incorrect attributions.

## Decreasing tradeoff curves

For two players suppose that at each nonpermanent state $A_s$ is the
graph of a continuous strictly decreasing bijection of $[0,1]$ onto
$[0,1]$, and that both endpoints are attained. The graphs can differ
across states. For example they may include $(x,(1-x)^2)$.

Choose $s_0<e$ so small that in either coordinate's parametrization
all points with parameter at least $1-2s_0$ are within $e/4$ of that
endpoint. Choose $r<s_0/8$ so small that parameter at most $4r$
implies the other coordinate is strictly above $b$, and the point is
within $e/4$ of the corresponding endpoint. Use the finitely many
graphs in making both choices. If a coordinate is strictly below $3r$
use its zero endpoint. The other coordinate is above $b$ and a
designated coordinate in $[r/2,b+s_0/4]$ must be the low one, provided
$r$ was chosen so that the other coordinate exceeds $b+s_0/4$
throughout this region. Impose this further condition, possible by
continuity.

On the compact remaining set both coordinates are at least $3r$.
Move the designated coordinate strictly down along the curve by a small
amount, keeping the other change strictly below $\alpha$ and both
changes strictly below $e$. By density one can use an attained point,
retaining all strict inequalities. Each such choice still works on a
relative neighborhood, with at least half its strict decrease. A
finite subcover supplies a common $h>0$, decreased to at most $r/2$
for the endpoint choices. This proves (1). In particular the theorem
does not require the number of exposed points on a lower boundary to
be finite.

## Prices at the two joins

Use the [downward-cover controller](uniform-subgame-perfection-downward-covers.md#one-controller-for-the-target)
for a fixed physical target $i$. A cycle begins with a fresh
preparation, followed on success by a stationary class. A failed
preparation, a class alarm or an unsupported action in the class
requests a physical block. The block is followed by the next fresh
preparation. Permanent states retire the controller at their true
price forever, from any mode. In a copied length-$L$ block this
convention gives exactly the original rewards and prices even past
retirement. A class at a permanent state needs no monitoring.

Use
$$
      \kappa=e/8,\qquad g(x)=x-\kappa x^2,\qquad
      F(x)=g(\min(x,g(b))),\qquad \Phi(x)= F(g(x))
                        \quad(0\le x\le1).
$$
In particular $\Phi$ is constant on $[b,1]$ and
$0\le x-\Phi(x)\le s_0+2\kappa$. Both occurrences of $g$ have
derivative between $1/2$ and one. Put $k=\kappa/4$. For an account
starting at $x<b$ and any $z\in[0,1]$,
$$
  \Phi(z)\le\Phi(x)+g'(g(x))(g(z)-g(x))-k(z-x)^2 .              \tag{2}
$$
Indeed use the uncapped quadratic as an upper bound at $z$. At
$x\ge b$ use simply $\Phi(z)\le\Phi(x)$.

Choose $\alpha$ in (1) so small that
$2\alpha<k r^2/16$ and $\alpha<r/4$. For this choice take $h$ and
the lists. Set
$$
        m=\min\{h/8,\ k h^2/4,\ k r^2/4\}>0 .
$$
Use **two** lists. At the request for a block use the above list with
the designated player selected below. At a block completion use a
list from (1) with error $\delta<\min(\alpha,m/4)$ and arbitrary
designation. Only the first two lines of (1) are needed at completion.
At initial starts use a representative within $e$ from either list.

### Preparing and attributing an alarm

Choose $\beta>0$ so small that
$$
                   (m+\alpha)\beta<m/4 .                         \tag{3}
$$
From all the finitely many preparation starts use the genuine
preparation and the recurrent class of the
[entry proof](uniform-subgame-perfection-downward-covers.md#why-a-qualifying-entry-occurs).
Use $g$ in place of its strictly concave price transformation.
Require entry to be within $e$ in honest labels as there. Choose
the preparation deadline and the class alarm threshold so the
probability under honesty of **any** block request from a fresh
preparation is at most $\min(e,\beta^2/|I|^2)$. This is possible by
the almost sure hitting proof and the Poisson alarm estimate. In
particular the small probability is chosen after $h$ and $\delta$.
The physical horizon $L$ is chosen last, common to the finite lists,
as in (4) of the controller proof.

At a class action unsupported by just one player, designate that
player and take the provisional pair at the actual successor with
its upper coordinate minimal in the closure. With several unsupported
actions choose arbitrarily. Otherwise the provisional pair at a
request is the last genuine pair on preparation failure or the class
pair on a supported alarm. Designate a player at these requests by
[public attribution](uniform-subgame-perfection-terminal-closure.md#identifying-a-deviation-at-a-rare-event).
For an infinite class use the diagonal limit of the finite-deadline
classifiers, as in the [restart argument](uniform-subgame-perfection-charged-restarts.md#the-public-switches).
Specifying the unique unsupported player on the indicated histories
can only reduce errors. From any fresh preparation, under any policy
of $j$, the probability of a request designating someone else is at
most $\beta$. Apply (1) to the provisional pair at the request.

For clarity, before this first rounding, from a fresh preparation
with initial upper coordinate $x$ of $j$, at any bounded stop up to
the request, the provisional coordinate $a$ satisfies
$$
                            \mathbb E g(a)\le g(x).              \tag{4}
$$
Use the accumulated observed-action charges of $g$ in the preparation.
They pay for the class entry, including entries from below. In the
class the comparison is constant on supported play, and follows by
concavity from the conditional expected successor minimum on an
unsupported $j$-action. This includes a stop or retirement before a
request. In a copied block starting at the rounded coordinate $d$,
the genuine coordinate $z$ at any bounded stop through completion has
$\mathbb E[g(z)\mid\text{entry}]\le g(d)$. No past charge is needed
in that block.

## Summing the comparisons

Fix player $j$ and any unilateral policy, and stop at any bounded
public time. In each cycle stop also at its completion if earlier.
Write $x$ for the price coordinate just before starting the
preparation and $w$ for the final coordinate of this stopped cycle,
including the new representative if it completes. Count a request
when the rounding into a physical block is made before or at the
stop. If the stop occurs at a fresh preparation before an instantaneous
class entry, evaluate the representative first. A zero-date entry
can only reduce the transformed price by the entry test.

At a request let $a$ be the provisional coordinate, $d$ the selected
block coordinate. For $a\le 2r$, (1) gives $d\le a$. At any request
$\Phi(d)\le\Phi(a)+\alpha$. Conditional on entry, the expected final
transformed price through the block is at most $\Phi(d)+\delta$ by
(2), the block comparison after (4), and the final rounding. It is
at most $\Phi(d)$ **without** the $\delta$ when $d\le3r/2$. Indeed a
positive rounding at completion requires $z>2r$, so the quadratic
term in (2) pays at least $kr^2/4$ there. These bounds also cover
partial blocks. If there is no request use $a=w$ with no rounding.

* When $x\ge b$ the final transformed price cannot increase.
* When $x\le r$, use (2) and (4) at the first stop or request.
  Requests at $a\le3r/2$ cost nothing by the previous paragraph.
  For $a>3r/2$ the term $k(a-x)^2$ pays for $\alpha+\delta$.
  Thus $\mathbb E\Phi(w)\le\Phi(x)$.
* When $r<x<b$, let $P$ be the conditional probability of a request
  through the stop and $P_{\rm err}$ the probability of a request
  designating someone other than $j$. Then
  $$
        \mathbb E\Phi(w)\le\Phi(x)-(m-\delta)P
                                      +(m+\alpha)P_{\rm err}.    \tag{5}
  $$
  For a correct request at $a<r/2$ or $a>b+s_0/4$ the first
  quadratic term pays at least $kr^2/4$. On a correct request in
  the middle interval $d\le a-h$. For $a\le b+h/2$ the drop in
  $\Phi$ is at least $h/8$, by the derivative bounds below the cap.
  For $a>b+h/2$ the quadratic term pays at least $kh^2/4$.
  Thus every correct request pays at least $m$ before the final
  rounding. On an erroneous request allow the full $\alpha+\delta$.
  Averaging (2) with (4) gives (5).

Let $N$ count the cycles begun with $r<x<b$ before the stop and $Q$
their requests through the stop. At most one such cycle can lack a
request, so $N\le Q+1$ pathwise. Conditional on each fresh entry the
error probability is at most $\beta$, even with the given stopping
rule. Summing (5) and the other two cases over all cycles gives
$$
       \mathbb E\Phi(p_j^*(\mathrm{stop}))-\Phi(p_j^*(0))
       \le -(m-\delta)\mathbb E Q+(m+\alpha)\beta\mathbb E N
       \le (m+\alpha)\beta .                                     \tag{6}
$$
At a fresh start use the representative price before any immediate
class entry for the right-hand reference. This proof works with
arbitrarily many cycles and every bounded stopping time. In
particular there is no assumption on the conditional probability of
correct designation given that a request occurs.

At an inherited history, use the original upper comparison to the
end of the inherited preparation if present, allowing at most $2e$
in upper price for its possible class entry. A class needs no
conditional classifier guarantee for this first cycle. Allow
$\alpha+\delta$ in transformed price at its joins using (1), (4) in
the class and concavity in the block. From the next fresh preparation
use (6). Together with $p-u\le e$ and $p-\Phi(p)\le s_0+2\kappa$
this gives upper stopping error at most $8e$ in honest prices, taking
$\beta$ small enough that $(m+\alpha)\beta\le e$. Under compliance
every join costs at most $2e$ in honest labels and the expected
number through any bounded stop is at most $3+3/(1-2e)$ by the
geometric bound. Hence the absolute difference of expected and
initial honest prices is at most $14e$. These conclusions include
histories at which an erroneous designation is conditionally certain.

The [physical estimate](uniform-subgame-perfection-downward-covers.md#physical-comparison)
applies with (6) for its stopped reference price. Its expectation
is at most $p_i(\mathrm{start})+s_0+2\kappa+(m+\alpha)\beta$.
With $C$ the finite preparation and alarm cost there, $C/L\le e$,
the best expected average from a fresh representative is at most
$$
                    p_i(\mathrm{start})+6e+(C+2L)/n .
$$
The proof counts complete blocks at entry and includes the one
possible short final block. If play enters a permanent state inside
a block, continue counting that block for its scheduled $L$ dates
with the true permanent rewards. Use the block-entry reference until
the scheduled end and the permanent reference afterward. Taking Hausdorff
limits and applying [separation and assembly](uniform-subgame-perfection-downward-covers.md#passing-to-the-fixed-vector)
gives a single profile at each tolerance for all feasible histories,
one cutoff at the original starts and the chosen limiting root vector.
This proves the theorem. $\square$
