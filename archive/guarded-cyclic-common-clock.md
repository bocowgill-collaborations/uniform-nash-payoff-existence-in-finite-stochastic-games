# A stationary deadline with a positive failure probability in a zero-floor game

There is a deterministic-transition game with one unit prize per stage, one strategic state, and zero original upper minmax there for every player, with the following properties.

1. Under a geometric deadline paying the original minmax, the probability of virtual termination tends to $1/4$ along **every** selection of stationary auxiliary equilibria.
2. The original game admits a period-three uniform Nash payoff. The same virtual deadline, with the physical date modulo three available to the prescription, admits exact periodic auxiliary equilibria whose virtual termination probability tends to zero.

The example separates the stationary and periodic implementations of the same clock. Its three-player component comes from the cyclic game of Flesch, Thuijsman and Vrieze. The earlier calculation of a sharp stationary regret bound concerns the unclocked table. [Original game, §2 and Theorems 3.2–3.3](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf) · [Unclocked calculation](reachability-stationarity-witness.md)

## The game and its floors

Contestants $1,2,3$ simultaneously choose Wait or Quit. A guard $G$ chooses Allow or Punish($j$), $j=1,2,3$. A residual recipient $D$ is passive and receives the live-stage prize. Under Allow, unanimous waiting returns to the same state. Each nonempty quitting coalition $J$ enters a forced eight-stage cycle awarding four prizes to $G$, $r_i(J)$ prizes to contestant $i$, and all remaining prizes to $D$. Fix any order in each cycle. The three singleton rows $r(1),r(2),r(3)$ are $(1,3,0),(0,1,3),(3,0,1)$. The pair rows $r(12),r(23),r(13)$ are $(1,0,1),(1,1,0),(0,1,1)$, and the triple row is zero. Under Punish($j$) the game enters a permanent prize state for the lowest-index quitting contestant other than $j$, or for $D$ if none exists. All states and actions are public. No lottery is needed for the transitions.

All original live upper minmax payoffs are zero. The guard caps contestant $j$ by Punish($j$) immediately. The contestants cap the guard by always waiting. The guard and contestants cap $D$ by Allow and a prescribed singleton quit on the first date. These prescriptions give at most one transient live-stage prize above the claimed bounds. Payoffs are nonnegative. Every forced cycle is genuinely solved from every phase at its mean vector with at most $8/N$ error.

## The stationary clock

Replace the forced outcomes by their genuine means and omit actual live-stage flow. Before each live action the common virtual clock rings with probability $\lambda\in(0,1)$ and pays zero to everybody. Otherwise the physical actions and transitions take place. A player gets no actual clock signal to use in the physical implementation. Write $d=1-\lambda$.

In any stationary auxiliary equilibrium some contestant quits with positive probability. If everyone waits then every contestant earns zero. There is a contestant whose immediate quit wins a positive reward with positive probability: Allow gives any sole quitter $1/8$, and Punish($j$) gives any sole quitter other than $j$ one. This holds for any distribution of the guard. If the contestants' quit hazard is $h>0$, the guard's Allow has post-clock value at least $h/2$, whereas every Punish yields the guard zero. Consequently the guard always Allows. The contestants then play the clocked three-player game with rewards $r_i$ in units of $1/8$.

Let $x,y,z$ be the stationary quitting probabilities in contestant order, $h=1-(1-x)(1-y)(1-z)$, and $u_i$ the probability at least one rival of $i$ quits. The probability of virtual termination at the live root equals
$$
q_\lambda=\frac{\lambda}{\lambda+(1-\lambda)h}.
$$
In fact the stationary equilibrium is unique at the live state for every such $\lambda$. For contestant 1 put $u=y+z-yz$, $Q=1-z$ for its immediate quit payoff after clock survival, and $W=z(3-2y)$ for the contribution of rival exits when it waits, conditional on clock survival. Against stationary rivals its optimal before-clock value satisfies
$$
V=d\max\{Q,W+(1-u)V\}.
$$
This scalar contraction has value $\max\{dQ,dW/[1-d(1-u)]\}$, attained by quitting immediately or waiting forever. Thus the sign of
$$
F(z,y)=W-[1-d(1-u)]Q
=z(2+z)-y(1+z^2)-\lambda(1-y)(1-z)^2
$$
is positive when waiting is strictly optimal, negative when quitting is strictly optimal, and zero at indifference. The same calculations apply cyclically. If $z=1$ then $F(1,y)=3-2y>0$ and $x=0$. If $z=0$ then $F(0,y)=-y-\lambda(1-y)<0$ and $x=1$. So a boundary value would force its opposite in cyclic order from $z$ to $x$ to $y$ to $z$, which is impossible. All coordinates are interior and all three equations hold with equality.

Solving $F(z,y)=0$ gives $y=f(z)$ where
$$
f(z)=1+\frac{2z-1}{1+z^2-\lambda(1-z)^2},\qquad
f'(z)=\frac{2[1+(1-\lambda)z(1-z)]}{[1+z^2-\lambda(1-z)^2]^2}>0.
$$
The denominator is positive on $[0,1]$ because $\lambda<1$. A strictly increasing function has no nonconstant three-cycle. Hence $x=y=z=t$, where
$$
t(1+t-t^2)=\lambda(1-t)^3.
$$
The left side increases strictly from zero to one on $[0,1]$, while the right side decreases from $\lambda$ to zero. At the unique interior solution all three contestants are indifferent and the guard strictly prefers Allow, so this also proves equilibrium existence. The equation gives $t\to0$ and $t/\lambda\to1$ as $\lambda\downarrow0$. In particular $h/\lambda\to3$ and $q_\lambda\to1/4$.

## A three-phase solution of both games

At phase $j$, only contestant $j$ tries to quit, with probability $t$, and $G$ always Allows. The phases advance $1,2,3,1,\ldots$ on joint waiting. With $d$ close to one choose $t=t(d)$ near $1/2$ by solving
$$
d^2(1-t)[3t+(1-t)d]=1.
$$
At $d=1$ the left side is $1+t-2t^2$, with derivative $-1$ at $t=1/2$, so a solution exists continuously near that point. For contestant 1 the before-clock values in phases $1,2,3$ are
$$
d,\quad 1,\quad d[3t+(1-t)d].
$$
These satisfy the recursions. In phase 1 both Quit and Wait give $d$. In phase 2 an immediate quit gives $d$, compared with the assigned value $1$. In phase 3 an immediate quit gives $d(1-t)$, compared with the assigned value tending to $2$. These comparisons hold at $d=1$ as well. Relabel cyclically for each contestant. The guard's Allow yields a strictly positive value in every phase whereas any Punish gives it zero. For the clocked game the one-step inequalities bound all behavioral deviations by iteration and geometric killing. When $d=1$ the same argument applies because under each unilateral contestant deviation two rival trials per full block of three give survival at most $(1-t)^2$ per block; a deviating guard can at most survive the three scheduled attempts. Thus the three-phase strategy is an ordinary Nash equilibrium in the physical terminal evaluation and an exact auxiliary equilibrium for each $d$ sufficiently near one. In the periodic clocked equilibrium $q_\lambda=\lambda/[\lambda+dt(d)]\to0$.

From the live root the physical payoff in order $(1,2,3,G,D)$ is $(1/8,1/4,1/8,1/2,0)$. Uniform geometric survival against every unilateral behavioral deviation gives a common bound on the expected time to reach a forced outcome. The expected first-$N$ average differs from the expected terminal mean by at most that bound divided by $N$, plus $8/N$ for the forced reward cycles. One physical strategy therefore meets the uniform Nash and approximation inequalities from every start for every sufficiently large horizon. The three-phase construction uses only the public date and independent action draws.

These calculations supply a persistent stationary timeout in a solved game and its precise periodic repair. Whether arbitrary finite games possess a suitable periodic reduction, possibly with richer physical continuations, remains open.
