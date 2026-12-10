# Deterministic deadlines and the timing of a private exit

Consider an ordinary multi-label quitting game with one continuing action per player, a unique live state, and certain absorption on every nonempty set of exits. Pay the bounded vector $w$ at a still-live deterministic deadline. Each player independently draws her first exit date and label along the unique all-continue history. A behavioral deviation can use any distribution on such pairs, including perpetual continuation. We first test a stationary prefix against arbitrary continuations, then remove stationarity for the high-price obstruction.

## Exact comparison for a stationary finite prefix

Repeat a given mixed product for the first $M$ dates. For one owner let $p$ be its total exit probability and $q$ the probability of any rival exit on a date. Write $H=p+q-pq$. If $q>0$, let $A$ be her conditional receipt when she waits and a rival exits. Let $U$ be her expected receipt from her prescribed conditional mix of labels when she exits on a given date. Rivals' same-date exits are included in $U$. With a fixed best label one may instead take $U$ to be its payoff. If $U$ is common to all supported labels and maximal, this gives the best payoff from a forced date:
$$
G(d)=A+(1-q)^{d-1}(U-A),\qquad 1\le d\le M.
$$
The payoff from never quitting before the deadline and then complying with an arbitrary appended continuation of value $x$ is $A+(1-q)^M(x-A)$. Hence only first date, last date, and waiting through the block have to be compared for maximal quit returns within the block. A deviator who is free to deviate after the block can, of course, improve on a nonoptimal continuation there.

There is a test that eliminates $x$ entirely. Independently presample the player's original geometric date $K$ and its supported label. On $K\le M$ use that label immediately; on $K>M$ wait throughout the prefix, then follow the actual continuation. This is an admissible private lottery and expands into a mixture of behavioral plans. Under the coupling, the result on $K>M$ is the same as under compliance. Conditional on $K=d\le M$, the original expected payoff is $G(d)$, whereas acceleration pays $U$. The exact gain is
$$
 (U-A)\left[1-(1-p)^M-\frac pH\bigl(1-(1-H)^M\bigr)\right].
$$
For $U>A,\ 0<p,q<1,\ M\ge2$ the gain is strictly positive. If $U<A$, delay every originally scheduled in-block quit instead to date $M$. Its gain is
$$
(A-U)\left[\frac pH\bigl(1-(1-H)^M\bigr)
  -\bigl(1-(1-p)^M\bigr)(1-q)^{M-1}\right],
$$
also strictly positive under these nondegeneracy conditions. These formulas permit every possible physical continuation, and they use only the original owner's independent private draw. When $U=A$, all forced dates before the deadline have the same value; waiting through the deadline must still be tested against $x$. In particular $x=U=A$ makes the block exactly consistent in that coordinate if all other labels also pay at most $U$. When $q=0$, no rival can preempt a scheduled label. When $p=0$, only the outsider's unilateral first, last and post-block options remain.

## Applying the calculation to the local index branch

In the geometric comparison game a true exit takes priority. After each wholly surviving date, an independent stop occurs with probability $\lambda$ and pays $w$. Write $z$ for the stationary equilibrium payoff. At a mixing owner $0<p<1$, quitting any supported label pays $U=z_i$; the pure action of waiting is also optimal. Consequently
$$
 q(U-A)=\lambda(1-q)(w_i-U).
$$
For a strictly high price at the unique safe tuple, $w_i$ strictly exceeds the player's maximal solo receipt $s_i$. Along a vanishing-hazard stationary branch, if an owner carries positive relative exit mass, a supported label can be retained along a subsequence and $U$ tends to one of her solo receipts. The equilibrium inequalities for all labels force this to be $s_i$. Suppose the physical exit share has an interior limit, equivalently $\lambda/H\to c\in(0,\infty)$, and take one of the finitely many owners with $p/H\to\theta>0$. Since $q/H\to1-\theta$, the exact waiting identity and bounded receipts rule out $\theta=1$. Furthermore $U-A$ has a strictly positive lower limit (in fact it converges to $c(w_i-s_i)/(1-\theta)>0$). Thus there are at least two owners with positive relative mass.

The geometric equilibrium's honest true exit probability is $H/[H+\lambda(1-H)]$. A deterministic length matching it up to $o(1)$ has
$$
 HM\to L=\log(1+1/c).
$$
More generally, for any deterministic lengths with $HM\to L\in(0,\infty]$, the bracket in the acceleration gain tends to
$$
 1-e^{-\theta L}-\theta(1-e^{-L})>0.
$$
For $L<\infty$, use strict concavity of $x\mapsto1-e^{-Lx}$ between zero and one. At $L=\infty$ the value is $1-\theta$. Hence *any macroscopic stationary prefix* on this branch has regret bounded away from zero, whatever is appended. An arbitrary number of copies of the same product up to their first change are one such prefix.

One can also see the direction of the specific matching error if the fallback is exactly $w$. The rivals-only survival probability through $M$ tends to $(1+1/c)^{-(1-\theta)}$. The stationary geometric waiting identity assigns the coefficient $1/(1+(1-\theta)/c)$ to $w_i$ in the waiting price. Strict concavity of the logarithm makes the former larger, and $w_i>A$. An owner who always waits therefore gains, despite the correct population-wide honest stopping probability. The private-date test above continues to work after an arbitrary change in the boundary payoff itself.

For an explicit local index-zero example, two players have one quit each, paying the sole quitter 1, its rival $1/2$, and both simultaneous quitters 2. The live flow is zero. The strict high point $w=(3/2,3/2)$ lies in the true terminal triangle. The centered singleton matrix has zero diagonal and off-diagonal $-1/2$; its homogeneous normal map has only the origin over zero and misses every strictly positive target, so its local degree is zero. The symmetric mixed geometric equilibrium has the unique $p\in(0,1/2)$ solving
$$
 p(1/2+p)=\lambda(1-p)(1/2-p).
$$
This equation is just the two pure actions' equality with $U=1+p,\ A=1/2$. Its left side strictly increases and its right side strictly decreases on the interval. Thus $p\sim\lambda,\ H\sim2\lambda,\ \theta=1/2$. For the matched cutoff $L=\log 3$ the acceleration gain tends to $1/3-1/(2\sqrt3)>0$. The original physical game has an immediate joint-quit equilibrium. The calculation excludes only the particular timeout reduction.

## Any deterministic fine calendar at a strictly high terminal price needs an atom

Now allow the prescribed products, owners and labels to change arbitrarily by date. Let $R$ bound the difference of any two possible payoff coordinates for a fixed player, including fallback $w$, and let $g=\min_{i}(w_i-s_i)>0$ over owners having exit labels. Assume the probability of genuine absorption by the deterministic deadline $M$ lies in $[a,1-a]$, for some fixed $a>0$. Let $d$ be the number of owners and $h_t$ the conditional total exit hazard on date $t$. Choose
$$
 \alpha=\min\{a/2,\ g/[4(g+R)]\}.
$$
If $\max_t h_t\le\alpha$, the ordinary terminal regret is at least $a\alpha g/(2d)$.

Indeed, $Q_t=1-\prod_{j=t}^M(1-h_j)$ is the conditional probability of any exit in the suffix. Take the last $t$ with $Q_t\ge\alpha$; it exists since $Q_1\ge a$. Since $Q_t-Q_{t+1}=h_t(1-Q_{t+1})\le\alpha$, we have $\alpha\le Q_t\le2\alpha$. Conditional on reaching $t$, the prescribed first exit dates of the owners remain independent and at least one owner has a private probability at least $Q_t/d$ of attempting in the suffix. Let that owner comply until $t$ and then wait until the deadline. Couple to its private planned date and label. If it had no suffix attempt, the outcomes coincide. Conditional on any particular planned suffix attempt, the probability that the rivals make no planned attempt in the entire suffix is at least $1-Q_t$: their private dates are independent of the owner's planned date even after conditioning on initial survival. On this event the deviator gains at least $g$ by replacing its own lone exit with $w$. On the complement it loses at most $R$. The root probability of reaching the suffix is at least the full survival probability $a$. Thus its gain is at least
$$
 a\,(\alpha/d)\bigl[g-(g+R)Q_t\bigr]\ge a\alpha g/(2d).
$$

It follows that any sequence of deterministic blocks with an interior limiting absorption share and vanishing regret at a fixed strict high $w$ must have a genuine macroscopic date of absorption. A conditional atom of size greater than $\alpha$ is also an unconditional atom of size at least $a\alpha$. This necessity survives concatenation of arbitrarily many changing fine products ending at $w$, or at realized continuation payoffs uniformly close to $w$. A deterministic live alarm on the sole surviving public history would itself occur honestly with probability at least $a$. An alarm of vanishing honest probability cannot distinguish the deviation above. With extra continuing signals, physical failed exits, or a live terminal probability tending to zero, the proof no longer gives this conclusion.

## Equivalence with a single stage at the same high price

More is true. For a fixed strictly high fallback $w$, the following two assertions are equivalent, with the constant $a>0$ allowed to be chosen in the first assertion.

1. There are finite deterministic-horizon profiles of ordinary root regret tending to zero whose genuine absorption probabilities lie in $[a,1-a]$.
2. The one-stage game $G(w)$, paying $w$ on unanimous continuation, has a Nash product with absorption probability strictly between zero and one.

For the forward implication let $\epsilon$ denote a given profile's root regret. The suppression proof applies *to any suffix of small total conditional absorption* without any separate bound on its date hazards. Thus for every $t$,
$$
 Q_t\le\frac{g}{2(g+R)}
 \quad\Longrightarrow\quad
 \epsilon\ \ge\ a\,Q_t g/(2d).
$$
With $\alpha$ as above, let $t$ again be the last date with $Q_t\ge\alpha$, setting $Q_{M+1}=0$. Since $Q_{t+1}<\alpha$, the displayed implication gives $Q_{t+1}\le2d\epsilon/(ag)$. Consequently
$$
 \alpha-2d\epsilon/(ag)\ \le\ h_t\ \le\ 1-a .
$$
The upper bound follows from $\prod_{s\le M}(1-h_s)\ge a$. Let $u$ be the actual honest continuation vector after all players wait on date $t$. This history is reached with positive probability since $h_t<1$, and $\|u-w\|_\infty\le RQ_{t+1}$. Each player may switch only its action at $t$ conditional on reaching it, then comply. This is an admissible deviation from the root. Every resulting exit is permanent, and every remaining live history is the same all-continue history with honest continuation $u$. Since the root reaches $t$ with probability at least $a$, its product is $\epsilon/a$-Nash in $G(u)$. It is therefore $\epsilon/a+2RQ_{t+1}$-Nash in $G(w)$. Choose a convergent subsequence of these one-date products; continuity of finite-game payoffs gives a Nash product of $G(w)$, with hazard in $[\alpha,1-a]$.

Conversely, a strictly interior-hazard equilibrium in $G(w)$ provides the terminal prefix with $M=1$ and zero regret. This equivalence concerns existence of *some* interior absorption share. A prescribed limiting share can impose additional conditions. At prices where the only one-stage equilibria are safe or absorbing with certainty, even combining multiple macroscopic deterministic blocks fails to produce a new intermediate share through approximate incentives. The constructive cases of near-certain honest absorption, contingent live signals, or openly distinct continuation payoffs at different block ends need a separate analysis.

The [earlier public-calendar result](revealed-stopping-calendar.md) studies when concentration makes a public marking process replaceable by an ordinary private-hazard calendar. Its adverse example uses a particular infinite-horizon game requiring a genuine atom. Here the impossibility at a strict high finite terminal price applies to every ordinary quitting table and does not require any general nonexistence of equilibrium. The [local index extraction](high-rectangle-discount-index.md) supplies the geometric branch, but a physical implementation at a narrow rectangle would need macroscopic moves, a different continuation construction, or further public information. Both the exact acceleration calculation and the deterministic suffix estimate were independently reconstructed on paper. No Lean or numerical process was run.
