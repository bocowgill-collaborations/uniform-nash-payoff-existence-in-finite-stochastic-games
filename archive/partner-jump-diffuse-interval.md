# A physical jump that closes through a diffuse interval

The four singleton rewards in this quitting game are the usual [partner table](required-atom.md). Players $0,1,2,3$ are indexed cyclically, so $0,2$ are partners and $1,3$ are partners. A sole quitter gets zero, its partner gets four and the other two get minus one. Perpetual continuation pays minus one. Use the following vectors for larger quitting coalitions, in player order. The parameter $b$ is real.

| Coalition | Absorbing reward |
|---|---|
| $01$ | $(-2,-1,0,0)$ |
| $02$ | $(5,2,5,b)$ |
| $03$ | $(-2,0,0,-1)$ |
| $12$ | $(0,-1,-2,0)$ |
| $13$ | $(-2,5,0,5)$ |
| $23$ | $(0,0,-2,-1)$ |
| $012$ | $(0,1,0,0)$ |
| $013$ | $(0,-2,0,0)$ |
| $023$ | $(-2,0,0,1)$ |
| $123$ | $(0,0,-2,0)$ |
| $0123$ | $(-2,0,0,0)$ |

**Theorem.** For every $b\ge2/7$ this game has an ordinary uniform Nash payoff
$$
 v=(5/2,0,5/2,y),\qquad y=(7b-2)/24 .
$$
For $b>2/7$ an exact finite-period terminal equilibrium attains this payoff. At $b=2/7$ the same construction attains $v$ at every subdivision depth and its exact maximum terminal deviation gain is $\frac14(1-d)^{K-1}d$ with $d=1-(4/7)^{1/K}$. It tends to zero but is positive for every finite depth. At $b<2/7$ this construction has a positive lower bound on regret as the depth increases. These last two assertions do not exclude other equilibria.

Every period begins with one simultaneous move where $0$ and $2$ each quit with independent probability one half. Everyone else waits. If the game survives, player $1$ alone uses $K\ge1$ consecutive quit attempts of probability $d$. If these all fail, the same period repeats. The total intervening probability of a solo quit is $s=3/7$. The probability of surviving one honest period is $(1/4)(4/7)=1/7$. After the simultaneous move the true continuation is
$$
 w=(1-s)v+sAe_1=(1,0,1,12/7+4y/7).
$$
Indeed, on the simultaneous move each active player gets $5/2$ when quitting and $(4+w_i)/2=5/2$ when waiting, since its active rival is its partner. The two active actors are indifferent. Player 1 gets $(w_1-1-1+2)/4=0$ from waiting and $(-1-1+1)/4=-1/4$ from quitting. Player 3 gets $(w_3-1-1+b)/4=y$ from waiting and $(-1-1+1)/4=-1/4$ from quitting. The displayed $v,w$ therefore solve honest averaging for every real $b$, and geometric absorption identifies them as the actual values. For $y\ge0$ every player satisfies both one-shot comparisons at the simultaneous move.

Suppose $r$ solo attempts remain including the present date. Write $q_r=1-(1-d)^r$. Player 1 is indifferent at value zero at every such date. Players 0 and 2 get $-q_r+(1-q_r)5/2\ge1$ by waiting and $-2d$ by quitting. Player 3 gets $4q_r+(1-q_r)y$ by waiting and $5d$ by quitting. For $y>0$, its waiting payoff is at least $\min(4,y)>0$. Choosing $K$ sufficiently large gives all the one-stage Nash comparisons for honest continuation values.

For $y=0$, the only profitable one-stage change is by player 3 on the final solo attempt in each period. Its gain there is $d$. On an earlier date $q_r\ge 2d-d^2$ and $4(2d-d^2)>5d$ because $d\le3/7$. Player 3 is prescribed to wait everywhere, so any different play first quits at one stopping date and physically ends the game at that date. Up to that unilateral quit its history agrees with honest play. Conditioning on the attempted date, or coupling and stopping the honest value martingale there, bounds the expected advantage by $d$ from every phase, including arbitrary stopping rules that may never quit. At the last solo date, continuing once and then deviating optimally yields at most $(1-d)d$ of surplus above honest waiting. Joining there yields $d$, so immediate quitting is strictly best. At earlier solo dates and at the simultaneous move, quitting is worse than honest waiting and thus worse than continuing optimally. The exact best reply is to quit on the first reached last solo date. The probability of that event is $\frac14(1-d)^{K-1}$, which gives the exact gain stated above. This argument covers randomized behavioral deviations.

Every player faces a rival quitting independently with probability at least $1/2$ at the simultaneous move in each period regardless of the player's own behavior. Thus the expected time to absorption, uniformly over every unilateral deviation from the initial phase, is at most $2(K+1)$. The one-stage bounds for players 0, 1, 2, and for all four when $y>0$, imply their full terminal best-response bounds by iteration with a vanishing survival tail. For every player and deviation, the difference between the expected $N$-stage average payoff and the expected terminal payoff is at most a game-dependent constant times $(K+1)/N$. This also handles paying a different bounded amount on the exit date. For each required accuracy choose $K$ first, then a common $N_\varepsilon$ for the honest comparisons and all gains. The absorbing starts pay their true permanent rewards. The prescribed independent behavioral profile is the same at all horizons greater than this threshold.

For $y<0$ a deviation by player 3 that quits on the first final solo date if reached and otherwise follows the prescription gains exactly
$$
 \tfrac14(1-d)^{K-1}[d-(1-d)y].
$$
It tends to $-y/7>0$. At $y=0$ the same final-date argument also rules out every exact finite subdivision of the solo interval with total quit probability $3/7$, allowing unequal individual hazards: on the last positive attempt, of probability $a$, player 3 gets $5a$ by joining and $4a$ by waiting. It is reached with positive probability.

## Obstruction to all strict payoff potentials

At $b=2/7$ the physical one-shot Nash move at $v$ has hazard $3/4$ and continuation $w=(1,0,1,12/7)$. Both endpoints belong to the absorbing payoff hull since they are the actual expected terminal payments of a geometrically absorbing calendar. They are nonnegative and all physical minmaxs are at most zero by perpetual rival waiting. Define
$$
 u(t)=Ae_1+e^t(w-Ae_1),\qquad 0\le t\le\log(7/4).
$$
This traverses the line segment from $w$ to $v$. It stays in the individually rational absorbing hull, $u_1(t)=0$ everywhere, and $u'(t)=u(t)-Ae_1$. Each point thus supplies the genuine zero-hazard mode with singleton weight concentrated on player 1. A strictly positive generator for every mode would require $F(w)>F(v)$ at the positive-hazard Nash move and $\frac{d}{dt}F(u(t))>0$ throughout this interval. Integrating gives $F(v)>F(w)$. This excludes every continuously differentiable strict payoff comparison, allowing its diffuse derivatives to change arbitrarily. It is a particular obstruction in a game with a verified equilibrium, with one positive-hazard jump and one interval of limiting small moves. The failure of the exact last-date incentive explains why merely searching finite exact subdivisions misses this closed comparison. See the [mode definitions](hybrid-quitting-flux.md).

At the boundary table every pure immediate quit coalition has a strictly profitable one-date change, regardless of its unanimous-wait continuation. The singleton coalitions $0,2$ attract their partners to form $02$; $1,3$ attract their partners to form $13$. From $01,12,03,23$ the member indicated by $0,2,0,2$, respectively, can leave and improve from $-2$ to $-1$. From $02$, player 3 gains by joining ($1>2/7$); from $13$, player 0 gains by joining ($0>-2$). From $012$, player 1 gains by leaving ($2>1$). From $013,023,123,0123$, respectively, players $1,0,2,0$ improve from $-2$ to zero by leaving. This verifies only pure immediate coalitions. The construction need not classify all mixed immediate or stationary profiles to prove the uniform conclusion.

All payoff comparisons are on paper. No Lean or numerical job was run.
