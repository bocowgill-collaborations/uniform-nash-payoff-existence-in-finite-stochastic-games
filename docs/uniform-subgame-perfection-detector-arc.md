# A stationary return through an activating detector

This is a positive result for one family of proposed counterexamples to [unrestricted FC #7960](uniform-subgame-perfection.md#exact-target). The detector can make it costly for a guard to quit often. Even if the detector's participation constraint binds, an arc of stationary products can keep the guard and two other players indifferent until the detector becomes willing to participate. The two endpoints need opposite signs only for the **best** detector action.

## Game and result

There is one live state. Everyone waits or quits, with a nonempty finite set of Quit labels for player $E$. Unanimous Wait keeps the game live. Every other action tuple leads to a permanent prize. There are two core players $A,B$, a guard $G$, a detector $E$, and optionally other core players. Write $S$ for the set of core quitters. Use fixed constants
$$
 q>1,\qquad r>0,\qquad b>0,\qquad 0\le N\le b/2,\qquad t\ge0 .
$$
Let $K$ be large, $h=1/K$, and $\delta=h^{3/2}$. All entries refer to actual terminal prizes.

* With $E$ waiting and only $G$ quitting, $A,B$ receive $b$. When $S$ consists of one of $A,B$, the other receives $-1$ and the quitter receives $N$ if $G$ also quits, zero otherwise. When $S=\{A,B\}$, their receipts are $(-q,r)$, independently of $G$. With $E$ quitting, $A,B$ receive $-t$ if $S=\varnothing$ and zero otherwise.
* If $G$ quits with $E$ waiting, its receipt is $K$ on $S\ne\varnothing$ and zero otherwise. If both quit, $G$ receives $-K^3$ on $S\ne\varnothing$ and $-1$ otherwise. When waiting, $G$ receives one except that it receives $-1$ if $E$ quits and $S\ne\varnothing$.
* $E$ earns zero when waiting. Label $\ell$ gives $\mathbf 1_{\{G\ \mathrm{quits}\}}-\delta-c_\ell(S,a_G)$, with any nonnegative costs, possibly different for each $K$. The label affects only $E$'s receipt.

Live flows are arbitrary fixed bounded numbers. The example motivating the table has core flows $-1$, guard flow one and detector flow zero. The remaining entries when an additional core player quits can be arbitrary subject to the guard and detector rules and the additional players' incentive test below.

**Theorem.** For all sufficiently large $K$ this four-player game has an exact stationary terminal equilibrium with finite expected absorption time against every unilateral policy. It satisfies the unrestricted Cesàro target. The threshold on $K$ is independent of the number and costs of the labels. The same holds with additional core players who strictly prefer waiting along the entire limiting arc below, including its one-sided limits, provided their fixed receipts do not depend on $K$. A sufficient condition for these players is a strictly positive receipt on every rival exit when waiting and a nonpositive receipt whenever quitting.

For the [repaired four-player core](../archive/four-player-test.md#the-repaired-table-is-also-positive), take $q=31,r=9$ and any $\delta\ge0$, including a value depending on $K$. With $E$ waiting keep its table, except for the $G$-only prize $b$ to each and the prize $N$ to a sole core quitter joined by $G$. When $E$ quits use the same rules for all four core players as for $A,B$. There is a constant $\kappa>0$ such that the conclusion holds for all large $K$ whenever every label costs at least
$$
 \left(\frac{1}{2b}-\kappa\right)\mathbf 1_{\{S\ne\varnothing\}}.
$$
Thus even a detector that imposes a linear cutoff on the guard's hazard below the small-hazard indifference ratio can be accommodated. The full-arc hypothesis for arbitrary costs is stronger than the local test used for this core.

## The limiting arc

Keep all other core players waiting. Write $x,y$ for the **odds** of quitting by $A,B$, $p,f$ for the quit probabilities of $G,E$, and
$$
 H=1-\frac{1}{(1+x)(1+y)}
$$
for the core exit probability. For $i=A,B$ put $l_A=-q,l_B=r$ and use $u=y,x$, respectively. Immediate Quit and waiting until a rival exit have values
$$
 Q_i=(1-f)\frac{pN+l_i u}{1+u},\qquad
 W_i=\frac{(1-f)(p b-u)-tf}{u+p+f(1-p)} .
$$
These formulas count simultaneous exits and allow $G$ to quit on the same date as $E$. Thus $W_i=Q_i$ is the equation
$$
 F_i(u,p,f)=(1+u)\left(p b-u-\frac{tf}{1-f}\right)
             -(u+p+f(1-p))(pN+l_i u)=0 .                    \tag{1}
$$

First set $f=0$. For $0\le y\le Y=1/(q-1)$, solve $F_A(y,p,0)=0$ for $p=p_0(y)$. At $p=0$ the expression is $y((q-1)y-1)$, and at $p=1$ it is $(1+y)(b-N+(q-1)y)>0$. Its derivative in $p$ is $b-2Np+y(b-N+q)$, strictly positive for $p<1$. Thus the solution is unique, vanishes at both endpoints and is positive in between. The endpoint derivatives of $p_0$ are nonzero. For this $p$, $F_B(x,p,0)$ is a strictly concave quadratic with leading coefficient $-(1+r)$ and constant $p(b-pN)$. It has a unique nonnegative zero $x_0(y)$ with strictly negative derivative in $x$, including at $p=0$, where the zero is zero and the derivative is $-1$.

This is the limiting arc. The additional core players' test is that their stationary value from waiting for the first rival exit exceeds their immediate Quit receipt everywhere on it, using the limit from the right at $y=0$. One-sided limits there exist because $p_0(y)=y/b+O(y^2)$ and $x_0(y)=y+O(y^2)$. At $y=Y$ the positive hazard of $B$ already gives a positive chance of exit.

## Keeping the guard indifferent

The guard's Quit and always-Wait values at $H>0$ are
$$
 Q_G=K(1-f)H-f(K^3 H+1-H),\qquad
 W_G=1-\frac{2 fH}{H+f(1-H)} .
$$
For $H\ge h$ the difference at $f=0$ is $KH-1\ge0$, and its derivative in $f$ is at most $-K^3H+2$. For large $K$ there is a unique root $f=J(H)$ in $[0,2h^2]$, since the drop over this interval exceeds $KH-1$. Extend $J$ by zero for $H\le h$. This is continuous and Lipschitz with constant $O(h)$. Indeed on $H\ge h$ the partial derivative of the difference in $H$ is $O(K)$ for $0\le f\le2h^2$, and $K^3H-2\ge K^2-2$.

The two nonzero derivatives in the limiting-arc proof and the implicit function theorem give smooth solutions $p(y,f),x(y,f)$ of (1) near the compact arc, with uniformly bounded derivatives and distances $O(f)$ from $p_0,x_0$. This uses the triangular order, first $p$ and then $x$. The solutions agree on overlapping neighborhoods by local uniqueness, or directly by the simple quadratic roots. Restrict to
$$
 h/4\le y\le y_1,\qquad p_0(y_1)=\delta/2,\quad y_1\longrightarrow Y .
$$
The nonzero endpoint derivatives and interior positivity give $p_0,x_0\ge c\delta$ on this interval for a fixed $c>0$, since $x_0=b p_0+O(p_0^2)$ near either endpoint. Thus $p,x$ remain strictly positive for $0\le f\le2h^2$, with $p<1$. At each $y$ the map
$$
 f\longmapsto J\left(1-\frac1{(1+x(y,f))(1+y)}\right)
$$
maps that interval of $f$'s into itself and has Lipschitz constant $O(h)<1$. Its unique fixed point is continuous in $y$ by compactness and uniqueness. Along the resulting perturbed arc the two core players are indifferent. The guard is indifferent on $H\ge h$.

At $y=h/4$, $H=h/2+O(h^2)<h$. At $y_1$, $H\to1/q$. Let $y_*$ be the last point with $H=h$. It satisfies $y_*=O(h)$ because $H\ge y/(1+y)$. We have $f=0$ there and $H>h$ on the remaining interval. All the additional players' strict comparisons on the limiting arc persist for large $K$ on $[y_*,y_1]$. To see this, pass to any converging subsequence of the $y$'s. Away from zero this follows from continuity. Near zero the rival exit probability is at least $H\ge h$, so the $O(h^2)$ changes of the product probabilities perturb the conditional waiting receipts by $O(h)$ at most. The immediate Quit receipts are continuous without conditioning.

## Crossing and physical play

On $[y_*,y_1]$ the detector's best Quit payoff is the continuous function
$$
 P(y)=p(y)-\delta-\min_\ell\mathbb E[c_\ell(S,a_G)] .
$$
Here $p(y)$ includes the fixed point for $f$. If $P(y_*)\le0$, the detector waits and the profile at $y_*$ works. Otherwise $P(y_1)\le-\delta/2+O(h^2)<0$. At a zero of $P$ choose any best label and mix with Wait at the prescribed $f$. The other players' equations do not depend on the choice of best label. This proves the four-player and full-arc assertions.

For the repaired core it suffices to use a short initial segment. At the limiting left endpoint, each of the two waiting core players receives
$$
 \frac{4b-b+b}{1+2b}>0
$$
in the limit from waiting, while immediate Quit tends to zero. The two neighbors $A,B$ have hazards asymptotic to $b p$ each, and one is the waiting player's opposite. Therefore strict comparisons persist on a fixed short segment and its perturbations. At $f=0$, expansion of (1) near this endpoint gives
$$
 \begin{aligned}
 y&=b p+(1+b)(qb-N)p^2+O(p^3),\\
 x&=b p-(1+b)(rb+N)p^2+O(p^3),\\
 H&=2b p+\left((1+b)((q-r)b-2N)-3b^2\right)p^2+O(p^3).
 \end{aligned}
$$
The quadratic coefficient of $H$ is positive for $q=31,r=9$ and $0\le N\le b/2$. Thus a fixed, sufficiently small positive $y_2$ on this segment has $p_0(y_2)/H_0(y_2)<1/(2b)-2\kappa$ for some $\kappa>0$, where $H_0$ uses $x_0$. For all large $K$, the perturbed ratio at $y_2$ is below $1/(2b)-\kappa$. The stated cost lower bound gives $P(y_2)<0$. The same crossing works on $[y_*,y_2]$. Here one constructs the perturbed arc just on $[h/4,y_2]$, where $p_0,x_0$ are bounded below by a positive constant times $h$. This construction is independent of $\delta$, and the last sign comparison uses only $\delta\ge0$.

At each selected product both $A$ and $B$ have positive hazards. Put $\beta=\min\{x/(1+x),y/(1+y)\}>0$. Every player faces a rival exit with probability at least $\beta$ at every live stage, irrespective of its own policy. For any player, its always-Wait value $W$ solves the one-step waiting equation with surviving price $W$, since the conditional rival exit prize has mean $W$. Every immediate Quit label is worth at most $W$, with equality on prescribed Quit labels. Iterating gives the terminal bound against arbitrary behavioral policies with an unpriced remainder at most $2B_0(1-\beta)^n$ after $n$ stages, where $B_0$ bounds the game's rewards and prizes. Honesty attains $W$. The mean time through the exit date is at most $1/\beta$. Thus the honest $n$-stage average is within $2B_0/(n\beta)$ of the fixed terminal vector, and the gain from any deviation is at most $4B_0/(n\beta)$, even if the policy is chosen separately for each horizon. The same product is used after every live history and absorbing states pay their own prizes. A common cutoff $\lceil4B_0/(\varepsilon\beta)\rceil$ works for the initial states and all feasible histories, including zero-probability histories.

The argument excludes these detector families as counterexamples under the stated conditions. For the repaired ring it leaves open the case where a spectator's inequality becomes tight before the detector payoff reaches zero. A concrete next test is to continue the arc on a three-actor support at that first spectator equality and check whether the detector's payoff changes sign before the next support boundary.
