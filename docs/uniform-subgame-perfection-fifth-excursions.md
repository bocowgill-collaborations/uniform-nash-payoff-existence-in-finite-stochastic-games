# Fifth-player exit receipts away from zero

Use the five-player positive fifth-only receipt game with $b=1/100000$ and $M=K=3600$. There are four core players in a directed ring, with opposite players partnered. Use periodic independent products and terminal regret against every unilateral continuation from every phase. Write $H_t$ for the probability of any core quit, $X_t$ for the probability of at least two core quits, $C_t=1-H_t$, and $f_t$ for the fifth hazard. Set

$$
\kappa=\frac1{3601},\qquad Z_t=H_t-3601X_t.
$$

Here $Z_t$ is the unconditional fifth receipt from core quits on that date. An exit by player 5 alone pays it zero. Let $U_5(t)$ be its honest terminal value and $D_5(t)$ its optimal terminal deviation value. [Game and period-independent hazard bounds](uniform-subgame-perfection-positive-reset.md)

## A positive receipt after any substantial core hazard

**Proposition.** Fix $a>0$. There exist $J\in\mathbb N$ and $\delta,\varepsilon_0>0$ such that, in every periodic calendar with terminal regret at most $\varepsilon_0$ at all phases, a phase with $H_t\ge a$ is followed within $J$ dates, including the phase itself, by a phase $u$ with $Z_u\ge\delta$. The constants are independent of the period.

If this failed, for every integer $n$ choose a periodic calendar of regret at most $1/n$ and shift its time origin to a phase with $H_0\ge a$ and $Z_t<1/n$ for $0\le t\le n$. The shift preserves every continuation comparison. Pass to a diagonal subsequence of all products and honest quotes at nonnegative dates. The one-stage comparisons and the honest recursion pass to the limit. The period-independent bounds keep all five hazards below one, exclude a positive fourth core hazard, and give $U_i\ge-1$ for the core and $U_5\ge0$. The aggregate core quote is nonnegative because each absorbing outcome has positive core total, and each nontrivial finite periodic calendar absorbs almost surely. The anchor $H_0\ge a$ ensures nontriviality. These are the hypotheses of the [calibrated forward exclusion](uniform-subgame-perfection-calibrated-return.md). We show that the limiting sequence satisfies its calibration condition.

At every limiting date $Z_t\le0$. If $H_t>0$, then $X_t\le H_t^2$ by independence, so $Z_t\le0$ forces $H_t\ge\kappa$. For the independence bound, with all hazards below one the probability of exactly one core quit is $C_t$ times the sum of the core odds. The sum of the odds is at least $H_t$, so $H_t-X_t\ge C_tH_t$. A nonempty date with $Z_t\le0$ has at least two core actors. At an adjacent pair the predecessor has strictly negative joining gain and therefore a negative next quote. At an opposite pair both joining gains and both next quotes are negative. At a triple the first actor has strictly negative joining gain, giving a negative next quote. In each case the actor mixes and its effective next quote equals its joining gain divided by its core rival survival. The effective next quote is a convex combination of $b>0$ and the actual next quote. An empty core date has all core quotes nonnegative by the immediate Quit comparison, since an immediate core singleton gives its actor zero. Thus $H_0>0$ implies $H_t\ge\kappa$ at every subsequent date.

Player 5's exact positive hazard can occur only when its next quote is zero, by the one-stage comparison with Wait and the positive core survival. Its honest recurrence is therefore

$$
U_5(t)=Z_t+C_t U_5(t+1).
$$

Iterate this equation from any phase through a finite horizon. The surviving quote vanishes in the limit since $C_t\le1-\kappa$ and the quotes are bounded. Each raw contribution has sign at most zero. With $U_5(t)\ge0$, the sum equals zero, forcing $Z_t=0$ at every phase. The marked nonempty phase and the calibrated forward exclusion contradict this limit. $\square$

The [third-hazard theorem](uniform-subgame-perfection-triple-hazards.md) provides anchors with $H_t$ uniformly bounded below in sufficiently accurate calendars. In particular, every such calendar has a positive raw fifth receipt bounded below independently of the period.

## A negative receipt after substantial fifth intervention

**Proposition.** Fix $\alpha>0$. There exist $A<\infty$ and $\eta,\varepsilon_0>0$ with the following property. If a periodic calendar has all-phase terminal regret at most $\varepsilon_0$ and $f_r\ge\alpha$ in some phase $r$, there is a later phase $s$ such that

$$
\sum_{t=r+1}^{s-1}H_t\le A,qquad Z_s\le-\eta .
$$

Let $d_c>0$ be a common lower bound on $C_t$ for all sufficiently accurate periodic calendars. Applying the one-date deviation that waits at $r$ and follows the profile thereafter gives $f_r C_r U_5(r+1)\le\varepsilon$. Put $G_t=(D_5(t))_+$ and $t_0=r+1$. Since $D_5(t_0)\le U_5(t_0)+\varepsilon$,

$$
G_{t_0}\le \varepsilon\bigl(1+1/(\alpha d_c)\bigr).
$$

The [significant-fifth-to-triple bound](uniform-subgame-perfection-triple-hazards.md#reaching-a-triple-from-a-significant-fifth-intervention) supplies constants $A_0<\infty$ and $a>0$ and a phase $v\ge t_0$ with $H_v\ge a$ and $\sum_{t=t_0}^{v-1}H_t\le A_0$. Apply the preceding proposition at $v$ to get $u\in[v,v+J]$ with $Z_u\ge\delta$. Set $A=A_0+J$. Write $L_{p,q}=\prod_{t=p}^{q-1}C_t$. Since $-\log C_t\le (1-C_t)/d_c$, we have $L_{t_0,u}\ge e^{-A/d_c}$.

The exact best-reply equation is $D_5(t)=Z_t+C_t\max(0,D_5(t+1))$. Thus

$$
G_t=Z_t+C_t G_{t+1}+(D_5(t))_-,\qquad G_u\ge Z_u\ge\delta.
$$

Let $m$ be the maximum of $(Z_t)_-$ on $[t_0,u)$, taking $m=0$ for an empty interval. A negative $Z_t$ requires $H_t\ge\kappa$ by the independence bound. Therefore $(Z_t)_-\le m H_t/\kappa$ on this interval. Summing the recurrence with core-only survival and dropping the nonnegative corrections gives

$$
G_{t_0}
\ge L_{t_0,u}G_u-\sum_{t=t_0}^{u-1}L_{t_0,t}(Z_t)_-
\ge e^{-A/d_c}\delta-m/\kappa .
$$

The last inequality uses $\sum_{t=t_0}^{u-1}L_{t_0,t}H_t=1-L_{t_0,u}\le1$. Taking $\varepsilon_0$ small enough gives $m\ge\eta=\kappa e^{-A/d_c}\delta/2>0$. A phase attaining $m$ is in $[t_0,u)$ and satisfies the claimed accumulated hazard bound. $\square$

These two estimates force excursions of both signs whenever the fifth hazard remains substantial somewhere in a sequence with regret tending to zero. The positive excursion has a bounded delay in dates after any substantial core hazard. The negative excursion has bounded delay measured by summed core hazard after a substantial fifth intervention.

## Nonnegative receipts with a fixed inactive core player

**Proposition.** There is no exact periodic terminal equilibrium with $Z_t\ge0$ at every phase and a core player who waits throughout the calendar.

If $Z_t=0$ at every phase, the [calibrated forward exclusion](uniform-subgame-perfection-calibrated-return.md) applies from a nonempty core phase. A triple phase exists by the third-hazard theorem applied to a constant sequence. Otherwise some $Z_u>0$. The fifth's exact recurrence $U_5(t)=Z_t+C_tU_5(t+1)$ and the positive core survival imply $U_5(t)>0$ at every phase, since from every start the phase $u$ occurs after finitely many dates. Thus $f_t=0$ throughout by the fifth player's Wait comparison.

Call the fixed inactive core player $W$ and label the other three $L,J,R$ in cycle order. Opposite active pairs would have both current quotes negative, since each actor receives $-26$ times its partner's hazard. The [opposite-negative exclusion](uniform-subgame-perfection-triple-transitions.md#opposite-negative-quotes-cannot-persist-in-the-limit) rules these pairs out. At any triple in this support let $x,y,z$ be the respective core hazards. The lead $L$ has a negative next quote, so its opposite $R$ has a nonnegative next quote. The active $R$ comparison gives $10y-30x\ge0$ and hence $y\ge3x$.

For core player $i$ let $P_i$ be the probability all its core rivals wait and let $B_i$ denote the unconditional receipt when it waits and its core rivals do not all wait. At the triple set $A_1=x/(1-x)$, $D_1=y/(1-y)$ and $E_1=z/(1-z)$. The [odds inequality](uniform-subgame-perfection-calibrated-triples.md#the-remaining-edge-and-fifth-hazard-bounds) uses only $D_1\ge3A_1$ to give

$$
\frac{A_1E_1+D_1(A_1+E_1)}{A_1+D_1+E_1}
\ge \frac{27}{10}\frac{A_1E_1}{A_1+E_1}.
$$

The condition $Z_t\ge0$ gives $3600(e_2+e_3)\le e_1$ for the elementary symmetric sums of these odds. This follows by expanding $H_t/C_t=e_1+e_2+e_3$ and $X_t/C_t=e_2+e_3$. Consequently $3600 A_1E_1/(A_1+E_1)\le10/27$. The middle actor's two rivals are both nonpartners, so

$$
B_J=-x-z+3602xz
\le-\frac{17}{27}(x+z-2xz)
\le-\frac58(1-P_J).
$$

For the final inequality, the share of collisions conditional on a quit for the pair with hazards $x,z$ is at most the triple's share $\kappa$. Indeed adding an independent hazard to a product with union probability $H$ and collision probability $X$ has a nonnegative derivative for that share, with sign $H^2-X\ge0$. Thus $(x+z-2xz)/(1-P_J)\ge1-\kappa$ and $(17/27)(1-\kappa)>5/8$. On all other phases $J$ has at most one core rival with positive hazard, since its only possible two rivals form the excluded opposite pair. With one such rival its receipt is $B_J=-(1-P_J)$, and with none its receipt is zero. This proves the same upper bound at every phase.

Wait belongs to every core player's support because there is no certain quit. With $f=0$, the middle actor's Wait equation is $U_J=B_J+P_J U'_J$. Repeating the inequality over future dates gives $U_J\le-5/8$ at every phase. The product of the rival survivals decays geometrically over periods, because a triple occurs. This rules out both an active pair $L\to J$, whose successor receives a positive quote, and a singleton $J$, whose own quote is zero. At every triple, $U_J=9x-31z+3602xz\ge-31z$. At every remaining pair $J\to R$, $U_J=-31z$ with $z$ the hazard of $R$. In either case $z\ge(5/8)/31$. The lead's raw Wait receipt is

$$
B_L=4z-y+3597yz\ge0,
$$

since $3597z>1$. This receipt is also nonnegative on singletons of $R$ and on empty core dates. The lead has a negative next quote after every triple. It stays negative through every following phase with nonnegative raw Wait receipt, by $U_L=B_L+P_LU'_L$. A first later singleton of $L$ would require its quote to be zero, so no such phase occurs. Thus after a triple all the lead's raw receipts are nonnegative. Its Wait recursion then gives $U_L\ge0$ on this tail, again using geometric decay of rival survival. This contradicts its negative next quote after the triple. $\square$

An exact periodic terminal equilibrium with nonnegative receipts would therefore require positive hazards from all four core players somewhere in its period. Existence under that restriction remains open. The [degree argument](uniform-subgame-perfection-safe-degree.md) gives periodic calendars with vanishing regret when $Z_t$ may have either sign.
