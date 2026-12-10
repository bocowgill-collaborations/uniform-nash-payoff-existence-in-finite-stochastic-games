# A certified three-date equilibrium at the unresolved coalition premium

Take the [oriented four-player quitting table](generic-partner-pair-cycle.md) with $B=K=1$, $c=1/10$ and last-triple-quitter receipt $H=21/5$. In particular the outsider facing a triple gets one, and the high-receipt member of $\{i,i+1,i+2\}$ is $i+2$ modulo four. The previously tested two-date alternating-pair and four-date rotating-triple prescriptions fail here. This table has an ordinary uniform equilibrium with three dates per period.

| Phase | Player 0 | Player 1 | Player 2 | Player 3 |
|---|---:|---:|---:|---:|
| First | .500622014087050 | .479706825893705 | .018650347787002 | 0 |
| Second | .194871702481358 | 0 | .392044216526546 | .530578908212370 |
| Third | 0 | .420355152083983 | .524047196808600 | .191726999568941 |

These nine nonzero decimal entries are rational centers for quit probabilities. The theorem gives exact indifference at a point within $10^{-8}$ of each entry simultaneously. The other three probabilities are exactly zero. Independent private draws at each live date and the deterministic cyclic order define the whole profile. No device or public signal is used.

## Rational polynomial verification

For each phase $t$ let $S_t$ be its honest survival probability, $G_{ti}$ its unconditional absorbing payoff contribution, $e_{ti}$ its rival survival probability, $C_{ti}$ its unconditional absorbing contribution if $i$ waits, and $Q_{ti}$ its expected payoff if $i$ quits. Use $D=1-S_0 S_1 S_2$. The numerator of the true expected terminal return from the following phase $u=t+1$ is

$$
 U_{ui}=G_{ui}+S_u(G_{vi}+S_v G_{ti}),\qquad v=t+2\pmod 3 .
$$

Consequently the exact continuous comparison of waiting and immediately quitting is $F_{ti}/D$, where

$$
                F_{ti}=D(C_{ti}-Q_{ti})+e_{ti}U_{ui}.
$$

Impose $F_{ti}=0$ at the nine active coordinates and $F_{ti}>0$ at the three inactive ones. Each factor in each displayed product is multiaffine across the nine hazards. For $U$ this follows also from its interpretation as expected bounded terminal reward using independent pre-sampled draws in the three phases, zero upon complete survival. Thus each $F_{ti}$ has degree at most two in any individual coordinate. At a rational center $x$, column $j$ of its true Jacobian is given exactly by $(F(x+e_j)-F(x-e_j))/2$, as a polynomial identity even outside the probability cube.

On the probability cube, a multiaffine function bounded in absolute value by $A$ has every first partial derivative bounded by $2A$ and every second partial by $4A$, by taking finite differences at endpoints. In the displayed terms $D,e$ are bounded by one, $C-Q$ by $2M$ and $U$ by $M$, with $M=21/5$. The product rule bounds each first derivative of $F$ by $12M$ and each second derivative by $48M$, including repeated indices. We use the looser bounds $16M,64M$ throughout.

The [exact checker](check_oriented_period_three.py) forms the nine active residuals explicitly, inverts the rational Jacobian $J$ at the printed center $x$, and makes the following exact comparisons. With $B_0=J^{-1}$ and $R=10^{-8}$ it verifies

$$
 \|B_0\|_\infty<100,\quad \|B_0F(x)\|_\infty<R/10^4,\quad
 \|B_0\|_\infty\,9^2\,64M R<1/4.
$$

Every inactive residual at the center exceeds $7/10+9\cdot16M R$. All nine active probabilities on the closed box of radius $R$ lie between $1/100$ and $3/5$. For every $y$ in this box the derivative norm of $y\mapsto y-B_0 F(y)$ is at most the third bound, by the mean value theorem and $B_0 J=I$. Its value at $x$ is within $R/10^4$ of $x$. The entire box therefore maps strictly into itself, and contraction gives its unique zero of the active equations within the box. The inactive inequalities persist there by the stated first-derivative bound. These inequalities have positive margins and the root Jacobian is invertible throughout the certified box. The same support equilibrium persists throughout a neighborhood of the **entire** reward table by the implicit function theorem.

At every visited phase the honest expected terminal return equals $G_{ti}+S_t U_{ui}/D$. The comparisons imply that following any unilateral deviation weakly decreases this conditional terminal account in expectation. This assumes an arbitrary move at each date selected from all histories available to the deviator. At least two rivals use positive hazards in each phase for every deviator; a lower bound of $1/100$ on any such hazard yields geometric decay of survival and mean time to absorption at most 100. Iterating the comparison gives Nash optimality for terminal payoffs, including the option of always waiting. Relative to terminal evaluation the deviation's $N$-stage expected average differs by at most $100$ times the game reward range divided by $N$ (with one more possible decision date for a delayed absorbing reward). This is uniform in the deviation at fixed $N$. Thus the true expected terminal return vector from the first phase gives the live-start target, and the permanent rewards give the absorbing-start targets. One horizon-independent profile satisfies the two FC conditions.

## Reproduction and scope

Run `python3 -B check_oriented_period_three.py` in this folder. It uses Python's standard library and exact rational arithmetic, caps CPU at eight seconds with a nine-second hard limit, sets a twelve-second wall alarm, and prints its PID. The verification completed with status zero on November 29 in the recorded PID 61988. No Lean build or external solver was needed. The candidate came from a bounded serial search of 4,072 attainable pair and triple continuations, followed by four-dimensional Newton refinement of a returned three-step composition. Only the subsequent exact inclusion calculation is used for the theorem.

The [parameter interval certificate](check_three_phase_interval.js) verifies a three-date branch throughout $4.18\le H\le4.30$. Combined with the [two-date and rotating-triple or stationary solutions](oriented-triple-calendar.md), this proves existence for every real $H$ in this oriented family with $B=K=1$. The earlier support restrictions remain valid failures of the proposed constructions. The full conjecture remains open.
