# Changing the rate of play in the finite public model

**Theorem (paper proof).** Let a physical game and a logical game have
the same players in the [finite public model](target-and-sources.md).
Both may have arbitrary signed stage rewards and arbitrary successor
graphs. Suppose the logical game satisfies the
[unrestricted target](uniform-subgame-perfection.md#exact-target).
The public simulation and two price inequalities below suffice for
the physical game to satisfy the same target. A deviator can change
the rate of logical play, even to zero forever.

This gives a finite-horizon alternative to the
[terminal relabeling argument](uniform-subgame-perfection-positive-navigation.md#relabeling-successors-using-state-specific-prices).
It prices the dates spent routing, so it can also be used when play
continues indefinitely with nonconstant stage rewards.

## Tests on individual rows

Write $g$ for the physical rewards and $\bar g,\bar P$ for the
logical rewards and transition law. Fix a map from physical starts
to logical starts. For each logical witness $\pi$ along a sequence
of accuracies tending to zero assume the following data exist.

* Each feasible physical record carries a feasible logical record
  $h$, initially the indicated root. After the physical observation
  the logical record is either retained or extended by one logical
  action tuple $a$ and successor $t$. Call the latter event an
  emission and let $E$ denote its indicator. This rule is a
  deterministic function of the physical public record. On an
  observation impossible both under compliance and under every
  unilateral row one may instead assign any feasible logical record.
  Such a reassignment has probability zero at every future date
  of each comparison, including a comparison begun after an earlier
  reassignment.
* Prescribe an independent product at every physical history. Under
  compliance, conditional on an emission of positive probability,
  the law of $(a,t)$ is
  $$
            \pi(h)(a)\bar P(t\mid s,a),\qquad s=s_h .
  $$
  For any pure row of player $i$ against the prescribed physical
  rivals, the analogous conditional law must have the form
  $$
            x_i(a_i)\pi_{-i}(h)(a_{-i})\bar P(t\mid s,a)
  $$
  for some distribution $x_i$. The emission probabilities may
  depend on the row. Impose no conditional law when the emission
  probability is zero.
* Choose a number $\lambda>0$ and bounded real functions $C,B_i$
  of the physical public history. Write $\Delta$ for the next value
  minus the current value. At each history, for each tested row put
  $$
  \begin{aligned}
    d&=\mathbb E[1+\Delta C-\lambda E],\\
    b_i&=\mathbb E[g_i+\Delta B_i-\lambda E\bar g_i(s,a)] .
  \end{aligned}                                                    \tag{1}
  $$
  Interpret an absent logical reward in a product with $E=0$ as
  zero. Require $d=b_i=0$ under compliance for all $i$. For each
  pure override of player $i$, require
  $$
             b_i\le l_i d,\qquad b_i\le u_i d,                     \tag{2}
  $$
  where $l_i\le u_i$ bound the logical stage rewards from below
  and above. The [bias version](#using-long-run-reward-bounds)
  below allows tighter bounds.

All parameters and the bounds on the functions can depend on the
chosen witness. The map of initial states is fixed across accuracies.
Prices are used in the proof only. The physical strategies are
the stated products, with no auxiliary public draw. All row
comparisons also hold for behavioral overrides by conditioning
on the current action. For the emission law, mix the $x_i$ using
the conditional weights given emission.

## The comparison at a deterministic deadline

Start afresh at an arbitrary physical record with logical record
$h$. Use any unilateral policy of player $i$ and any horizon
$N\ge\lambda$. Let $M$ count the emissions in these $N$ dates and
put $m=\lfloor N/\lambda\rfloor$. If $M<m$, extend the list of
emissions to $m$ by fresh draws according to $\pi$ from the last
logical record, conditional on the complete physical record at $N$.
This extension is for the comparison only.

The first $m$ entries have the law of a behavioral unilateral
continuation from $h$ against $\pi_{-i}$. Indeed, condition on
any logical prefix of length $k<m$. For the next entry, partition
according to the physical history just before the next emission
and the event of emission then, or the need to use the appended
logical play. For an entry already in the appended part condition
on that part's prefix as well. Every conditional law is a product
of the indicated form with the same rivals and transition kernel.
Their mixture has this form too. Use its own marginal as the next
behavioral action and assign arbitrary actions at null records.
Induct on $k$. Under physical compliance the resulting law is
exactly the honest logical law. This argument allows a deviation
that uses the entire additional physical record or depends on $N$.

Let $Y_j$ be the sum of the first $j$ logical rewards of player $i$
in this list, using the entries through $\max(m,M)$. Write
$$
    f(x)=\min(l_i x,u_i x),\quad L=\max(|l_i|,|u_i|),\quad
    K=1+2\|C\|_\infty+\lambda .
$$
The function $f$ is superadditive and $L$-Lipschitz. Counting
extra entries at their upper reward bound and missing entries
at their lower bound gives
$$
           \lambda(Y_M-Y_m)\le -f(\lambda m-\lambda M).           \tag{3}
$$
Let $d_j$ denote (1) conditional on the physical history before
date $j$ under the current policy. The difference
$$
       Z_N=N+C_N-C_0-\lambda M-\sum_{j=1}^N d_j
$$
is a sum of martingale differences bounded in absolute value by
$2K$ each. Thus $\mathbb E|Z_N|\le2K\sqrt N$ by orthogonality.
For the physical total reward $G_N$, summing (2), using (3) and
then superadditivity yields
$$
\begin{aligned}
 \mathbb E(G_N-\lambda Y_m)
 &\le 2\|B_i\|_\infty+
      \mathbb E\left[\sum_{j=1}^N f(d_j)-f(\lambda m-\lambda M)\right]\\
 &\le 2\|B_i\|_\infty+
      L\left(\lambda+2\|C\|_\infty+2K\sqrt N\right).
\end{aligned}                                                      \tag{4}
$$
Here the two arguments after combining the sum differ by
$N-\lambda m+C_N-C_0-Z_N$. There is no estimate on the number
of altered rows. The same computation under compliance applies
to the negatives of the rewards and $B_i$, with endpoints
$-u_i,-l_i$, because $d=b_i=0$ under compliance. This gives the
two-sided honest comparison.

Divide (4) by $N$. Replacing $\lambda\mathbb E Y_m/N$ by
$\mathbb E Y_m/m$ costs at most $\lambda\|\bar g_i\|_\infty/N$.
Write $a_N$ for the resulting bound, using the maximum over the
players. It tends to zero for this witness uniformly over physical
histories and unilateral policies. Thus whenever logical regret
at $h$ through $m$ dates is at most $q$, physical regret through
$N$ dates is at most $q+2a_N$. The honest physical root payoff
is within $q+a_N$ of the logical target at its fixed initial
label when the logical root error is at most $q$.

For a requested tolerance choose one witness with $q$ less than
half that tolerance. Its prescriptions apply at every history.
Since $m$ tends to infinity with $N$, use the logical cutoff
for the inherited $h$ and the bound on $a_N$ to obtain the
physical continuation cutoff. Take the maximum at the finitely
many original starts. The logical target composed with the fixed
map of starts is independent of the tolerance. $\square$

## Using long-run reward bounds

It suffices that there are functions $p_i^+,p_i^-$ on the logical
states satisfying, for every logical tuple,
$$
\begin{aligned}
   \bar g_i(s,a)&\le u_i+p_i^+(s)-\sum_t\bar P(t\mid s,a)p_i^+(t),\\
   \bar g_i(s,a)&\ge l_i+p_i^-(s)-\sum_t\bar P(t\mid s,a)p_i^-(t).
\end{aligned}
$$
In (3) take expectations. For extra emissions include a physical
date when the count **before** it is at least $m$ and the date
emits. Conditional on that history and emission, the logical
successor law given the tuple is still $\bar P$. Summing the upper
inequality therefore telescopes over the extra entries, with
endpoint cost at most $2\|p_i^+\|_\infty$. For the appended
entries use the lower inequality conditional on the physical
record at $N$, with cost at most $2\|p_i^-\|_\infty$. This adds
only $2\lambda(\|p_i^+\|_\infty+\|p_i^-\|_\infty)$ to (4).
For the reverse honest bound interchange and negate the biases.
The same conclusion follows. The two inequalities are feasible
if the interval contains the invariant means of all recurrent
classes of deterministic stationary joint policies, by the
[finite flow alternative](uniform-subgame-perfection-positive-regeneration.md#5-live-rewards-and-state-dependent-baselines)
applied to both signs.

## A strategic lower bound for delays

**Strengthening.** For the lower endpoint in (2) one may use
$$
 l_i^*=\lim_{n\to\infty}\frac{\min_s w_i^n(s)}n,\qquad
 w_i^0=0,\qquad
 w_i^{n+1}(s)=\min_{x_{-i}\ {\rm independent}}\max_{a_i}
       \mathbb E_{a_i,x_{-i}}[\bar g_i(s,a)+w_i^n(t)].
$$
This endpoint allows the player to respond to the actual prescribed
rival distributions. Use the previous upper bound $u_i$, with
$l_i^*\le u_i$. No lower bias function is needed.

Indeed the operator in this recursion is monotone and commutes
with addition of a constant. Thus $a_n=\min_s w_i^n(s)$ is
superadditive and bounded in absolute value by $n\|\bar g_i\|_\infty$.
The limit exists and equals $\sup_{n\ge1}a_n/n$ by the
superadditive lemma. Against any prescribed independent logical
rivals, at any history ending in $s$, a best reply for the next
$n$ dates earns at least $w_i^n(s)$ in expectation. Backward
induction proves this by using the actual rival product at that
history, then the corresponding reply at the observed child.
In particular
$$
            r_m=\max_{0\le k\le m}(k l_i^*-a_k)=o(m)
$$
by the convergence of $a_k/k$, separating a fixed finite prefix
from the tail.

In the deviation comparison only, when $M<m$ append an
$(m-M)$-date logical best reply from the inherited logical record.
The projection proof permits this choice since only the deviator's
conditional law changes. The expected missing reward is at least
$(m-M)l_i^*-r_m$ conditional on the complete physical record. For
the extra entries use the previous upper bound. This gives (4)
with $l_i=l_i^*$ and the additional term $\lambda r_m$, as well
as the upper bias cost if used. The extra error divided by $N$
tends to zero, uniformly over records and deviations. Under
compliance retain the original honest comparison using both
stage extrema, which is always applicable there since $d=b_i=0$.

One can even use the witness-specific endpoint
$$
       \lim_{n\to\infty}\inf_h \frac1n
              \sup_{\tau_i}\mathbb E_{h,\tau_i,\pi_{-i}}
                                   \sum_{j=1}^n \bar g_i(s_j,a_j).
$$
Here $h$ ranges over every feasible logical history. The unnormalized
infima are again superadditive by pasting best replies at the end
of the first block. They dominate $a_n$. The same proof uses
these infima in the definition of $r_m$.

**Pause corollary.** To any solved logical game add arbitrary
actions that, when used by player $i$ alone against ordinary
actions, keep the current state fixed and pay $i$ at most $l_i^*$.
Their receipts to rivals and the effect of simultaneous special
actions are unrestricted. The enlarged game satisfies the target.
Use the logical actions, erase unilateral pauses, and take
$C=B_i=0,\lambda=1$. A unilateral pause has $d=1,b_i\le l_i^*$.
An ordinary date is an emission with $d=b_i=0$. If simultaneous
special actions reach an unrelated state, start the corresponding
new logical root there. More precisely, the emulation tests only
need to hold from a history until the first such simultaneous
change. That event has probability zero from **every** inherited
record under compliance and each unilateral policy. Defining the
reference anew there keeps the comparison valid from records
that already contain any number of such changes.

For a concrete separation take one logical state and matching
pennies with rewards $+1,-1$ to the matching and mismatching
players respectively on a match and reversed rewards on a
mismatch. Both strategic floors are zero by independent fair
mixing, whereas each player's lowest recurrent reward under
joint policies is $-1$. The corollary permits a zero-paying
pause for either player.

## A family with both speeds and indefinite delays

Start with any solved logical game, using its reward extrema for
$l_i,u_i$. A physical trial normally uses the same actions,
emits the logical tuple and successor $t$, pays $\bar g(s,a)$,
and enters a state recording $(s,a,t)$. That intermediate state
normally pays $\bar g(s,a)$ again and moves to the trial at $t$
without an emission. Its pending logical state is already $t$.
At either type of state any player can choose Pause to stay
there without emitting and receive $l_i$. At a trial each can
also attach Sprint to an ordinary action, issuing the same
logical transition but going straight to the trial at $t$ and
receiving $2\bar g_i(s,a)-u_i$ on that date. For definiteness
let any Pause take priority and pay the vector $l$, and on any
Sprint with no Pause pay $2\bar g(s,a)-u$. These define finite
physical tables. Use the logical root of the pending state at
each physical start, including intermediate states.

Prescribe ordinary play. Set $\lambda=2$ and $C=B_i=0$ at
trials, $C=1$ and $B_i=\bar g_i(s,a)$ in the intermediate
state recording that tuple. Ordinary rows have $d=b_i=0$.
A Pause has $d=1,b_i=l_i$ and a Sprint has $d=-1,b_i=-u_i$.
Thus (2) holds in both directions of change. The conclusion
also holds with any smaller own receipt on either unilateral
special action. No bound on the cumulative number of pauses
or skipped intermediate states is required.
