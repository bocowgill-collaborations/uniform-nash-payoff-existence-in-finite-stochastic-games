# From a polynomial drift certificate to an explicit probability of simultaneous quitting

Consider an ordinary quitting game with $n$ players and one live state. Actions and states are public, and players randomize independently at each history. Normalize every player's own singleton receipt to zero by subtracting it from all of that player's receipts. Write $a_j=Ae_j$ for the vector when $j$ quits alone, $r(C)$ for the receipt of a nonempty coalition $C$, and $g$ for perpetual waiting. Let $R\ge1$ bound all absolute normalized receipts. Suppose $g_k\le-u<0$ for some player $k$. Let $M\le R$ bound the absolute singleton entries, and set $D_j=\{v\in[0,M]^n:v_j=0\}$. The input is a polynomial $H$ satisfying
$$
F_j(v)=\nabla H(v)\cdot(v-a_j)\ge1\quad\text{on }D_j,\qquad j=1,\ldots,n. \tag{1}
$$

**Theorem.** Suppose joining a rival can avert every harmful singleton, so $\max\{A_{ij},r_i(\{i,j\})\}\ge0$ for $i\ne j$. There are explicit positive constants $C_\eta,C_\rho$ such that every ordinary terminal $\eta$-Nash profile has
$$
1\le C_\eta\eta+C_\rho\rho,
\qquad \rho=\Pr(\text{at least two players quit at the first exit}). \tag{2}
$$
Explicit constants below give $\eta_0,\delta>0$ for which every such profile of regret at most $\eta_0$ puts unconditional probability at least $\delta$ on simultaneous first exit at a single date. Both conclusions apply to every horizon-uniform $\eta$-Nash profile in the same game. The constants can all be rational for rational data and certificate.

**Arbitrary receipts when players join.** For an explicit $r\in(0,1)$ defined below, call $(i,j)$ unprotected if $i\ne j$, $A_{ij}<0$ and $r_i(\{i,j\})<0$. Let
$$
U_r=\Pr\big(\text{the first exit is by a singleton }j
  \text{ at a date with }p_j>r\text{ and some }i\text{ has }(i,j)\text{ unprotected}\big),
$$
where $p_j$ is the prescribed conditional quit probability on that date if play is still live. Each terminal history is counted once. Without any assumption on multiple-coalition receipts,
$$
1\le C_\eta\eta+C_\rho\rho+C_U U_r. \tag{3}
$$
For all sufficiently small regrets a single date therefore has either a positive probability of a simultaneous first exit, or a positive probability of first exit by one specified singleton whose exit hurts a player both when the player waits and when she joins. The bounds concern unconditional probabilities on the honest path.

## Proof

Until absorption the public history is fixed by its date. Each player's behavior is represented by an independent, privately chosen first attempted quit date, with infinity allowed. Denote by $S_d$ the honest probability of survival just before date $d$, and by $S_\infty$ the probability of perpetual waiting. In every terminal $\eta$-Nash profile,
$$
S_\infty\le\eta/u. \tag{4}
$$
Modify player $k$'s planned date by replacing only infinity with a finite $b$. Along every realization with a finite attempt the outcome eventually agrees as $b\to\infty$. If all dates are infinite the modification gains $-g_k$ through a solo quit. Bounded convergence and the Nash inequality prove (4). This argument allows arbitrary simultaneous receipts.

Partition the cumulative terminal mass axis $[0,1]$: date $d$ has interval $[1-S_d,1-S_{d+1}]$, and the residual interval of length $S_\infty$ is labeled perpetual waiting. Spread each date's individual coalition masses uniformly along its interval. Let $F_c^*(x)$ be interpolated cumulative mass for label $c$ (all nonempty coalitions and the perpetual label). These functions are nondecreasing, sum to $x$, and are 1-Lipschitz. Write $b_c=r(c)$ for an absorbing coalition, and $b_c=g$ for the perpetual label. Put
$$
t=-\log(1-x),\qquad
z(t)=\frac{\sum_c b_c(F_c^*(1)-F_c^*(x))}{1-x},\qquad q_c(t)=(F_c^*)'(x).
$$
At a date start the value of $z$ is the honest conditional terminal payoff $V(d)$. The vector $z$ lies in $[-R,R]^n$, is locally absolutely continuous, and obeys $z'=z-\sum_c q_c b_c$ almost everywhere. The nonnegative rates sum to one. If $T>0$, $E\ge e^T$ and $b=\rho+\eta/u$, then
$$
\int_0^T\sum_{c\text{ multiple or perpetual}}q_c\,dt\le E b,
\qquad (z_i-M)_+\le (R-M) E b\quad(0\le t\le T). \tag{5}
$$
The first estimate uses $dt=dx/(1-x)$ and (4). For the second, only the remaining multiple or perpetual receipts can exceed $M$.

**Lower endpoint estimates.** If every participating quitter in every coalition receives a nonnegative payoff, immediate quitting guarantees at least zero. Following the honest plan to date $d$ and then quitting gives $S_d V_i(d)\ge-\eta$. The same bound holds for $S_\infty g_i$ by passing to the limit in the remaining numerator. The numerator defining $z_i$ is affine inside each date and perpetual interval, so
$$
(-z_i)_+\le E\eta\quad(0\le t\le T). \tag{6}
$$

For arbitrary receipts fix $0<r<1$ and call a rival $j$ dangerous for $i$ if $r_i(\{i,j\})<0$. Call a date high for $i$ if some dangerous rival has $p_j>r$ and select one such $j$ deterministically. From a chosen live date $d$, wait through successive high dates and quit at the first other date. If the high dates never end, the probability under this deviation of surviving $l$ of them is at most $(1-r)^l$. This rule therefore produces a terminal receipt. Compare it with original play on the same independent draws, following honesty up to $d$. All following probability bounds are unconditional from the root.

* Before the designated low date, the honest player $i$ could have quit when the deviator waits. The total probability of the first such mismatch is at most $\sum_{s\text{ high}}S_s p_i(s)\le\rho/r$, by multiplying at each date by the independent chance that its selected dangerous rival also tries. After mismatch charge the worst receipt.
* On high dates still coupled, any adverse singleton other than the selected rival requires some other player with a harmful singleton to try. The probability of such attempts while coupled is at most $\rho/r$ after summing over high dates, because the chance of a selected rival attempt exceeds $r$ independently of the other rivals' attempts. If the selected rival exits alone and its singleton harms $i$, this is an honest first exit counted in $U_r$. Any other adverse multiple exit there has probability at most $\rho$.
* On the first low date, joining just one rival can give a negative receipt only when that rival is dangerous. The union probability is at most $nr$ at this one date. If two or more rivals try while the paths are still coupled, the honest path also has a first collision, costing at most $\rho$ in probability.

Splicing this deviation after the honest prefix gives a lower bound $-D$ on every honest remaining numerator, including its limit $S_\infty g_i$, where
$$
D=\eta+R(2\rho/r+2\rho+nr+U_r).
$$
Consequently $(-z_i)_+\le E D$ throughout $[0,T]$. Under the pair protection in (2), $U_r=0$. This lower bound does not require any sign assumptions after the first mismatch.

**Activity by players with a positive continuation payoff.** For a date $d$, let $Q_i(d)$ be the payoff if $i$ quits then, let $w_{-i}(d)$ be the chance a rival tries then, and let $e_i(d)$ be the date's expected contribution to $i$'s terminal reward from all first exits conditional on reaching it. Both $|Q_i(d)|$ and $|e_i(d)|$ are at most $R w_{-i}(d)$ since the solo receipt of $i$ is zero. One admissible reply privately samples $i$'s original date. When that date arrives and $V_i(d)>Q_i(d)$, replace the planned quit with a fresh honest continuation starting on that date. Do this only once. The new private distribution of first dates is realizable using its own conditional hazard. Its gain is exactly the sum below, including triggers that choose Quit again under the fresh prescription:
$$
\sum_d S_d p_i(d)(V_i(d)-Q_i(d))_+\le\eta. \tag{7}
$$
At fraction $\theta$ of the date interval the remaining numerator of $i$ is $S_d(V_i(d)-\theta e_i(d))$. On $[0,T]$ this bounds $(z_i)_+$ by $E[(V_i(d)-Q_i(d))_++2R w_{-i}(d)]$. The honest solo-$i$ mass of that interval is at most $S_d p_i(d)$, and $S_dp_i(d) w_{-i}(d)$ is the date probability of a collision involving $i$. Changing the integration variable from $x$ to $t$ costs at most one more factor $E$. Thus
$$
\int_0^T\sum_j q_{\{j\}}(t)(z_j(t))_+\,dt
   \le n E^2(\eta+2R\rho). \tag{8}
$$
No smallness of an individual date interval was needed in (5)–(8). The cumulative absorption parametrization comes from [Ashkenazi-Golan, Krasikov, Rainer and Solan, §§4–5](https://link.springer.com/article/10.1007/s10107-022-01807-6).

**Computable constants.** On $[-R,R]^n$ take a common supremum-norm Lipschitz constant $L\ge1$ for the scalar polynomials $F_j$. Choose $B\ge1+\max_{c,z}|\nabla H(z)\cdot(z-b_c)|$ on the same box, $W\ge\max H-\min H$, and an integer $T\ge W+1$. Put $E=3^T$, $P=LTE$ and $d_M=R-M$. For each singleton $j$, replace $z_j$ by zero and clip the other stocks to $[0,M]$. By (5) and the lower endpoint estimate the displacement in supremum norm is at most $E(D+d_M b)+(z_j)_+$. The resulting point is in $D_j$, so (1) bounds the singleton drift below by $1-L[E(D+d_M b)+(z_j)_+]$. For multiple or perpetual modes the drift is at least $1-B$. Integrating the chain rule for $H(z)$, using (5), (8) and $H(z(T))-H(z(0))\le W$, gives
$$
1\le P(D+d_M b)+LnE^2(\eta+2R\rho)+BE b. \tag{9}
$$
With nonnegative receipts for all participating quitters, insert $D=\eta$ in (9). This proves (2) with
$$
C_\eta=P(1+d_M/u)+LnE^2+BE/u,\qquad C_\rho=P d_M+2RLnE^2+BE .
$$
For the weaker pair condition or arbitrary receipts use
$$
r=\min\{1/2,\ 1/[2(1+PnR)]\}.
$$
This choice gives $PnRr\le1/2$. Move this constant to the left of (9) and double the other terms. One may take
$$
\begin{aligned}
 C_\eta &=2[P(1+d_M/u)+LnE^2+BE/u],\\
 C_\rho &=2[P(d_M+2R/r+2R)+2RLnE^2+BE],\\
 C_U &=2PR.
\end{aligned}
$$
The threshold $r$ is fixed before the profile or its regret are given. This avoids the need for an endpoint sign estimate linear in $\rho$ at arbitrarily fine tolerances. For rational inputs choose rational $M,R,u$. Bound the absolute value of any polynomial on the physical box by the sum of its absolute coefficients times $R$ to their total degrees. Twice that bound for $H$ suffices for $W$, and summing it over partial derivatives of each $F_j$ suffices for $L$. Thus every displayed constant can be computed with rational arithmetic.

**A single date and the uniform horizon quantifier.** Let $c_d$ and $u_d$ be the unconditional date probabilities counted in $\rho$ and $U_r$. Set $K=\binom n2$; the case $n=1$ never satisfies (1), since its zero stock on the zero column has zero drift. With $\eta\le1/(2C_\eta)$, let $s=\min(1,1/[2\max(C_\rho,C_U)])$ in the arbitrary case. Then $\rho+U_r\ge s$. Use $s=\min(1,1/(2C_\rho))$ and set $u_d=0$ in the protected case. Discard dates after survival is less than $\kappa=s/4$, of total mass at most $\kappa$. On dates with every hazard at most $\theta$, the collision probability is at most $K\theta$ times the exit probability by independence, and $u_d=0$ if $\theta\le r$. Before the discarded tail, a date with some hazard above $\theta$ consumes at least $\kappa\theta$ of unconditional absorption mass. There are at most $1/(\kappa\theta)$ such dates. Thus
$$
s\le\kappa+K\theta+\max_d(c_d+u_d)/(\kappa\theta).
$$
Choose $\theta=\min(r,s/(4K))$ in the unrestricted case or $s/(4K)$ in the protected case. Some date has $c_d+u_d\ge s^2\theta/8$. In the protected case the bound is $s^3/(32K)$ on $c_d$ alone. In the unrestricted case this gives $c_d\ge s^2\theta/16$ or one specified unprotected singleton on that date with mass at least $s^2\theta/(16n)$. A positive supremum of the date masses is attained since their sum is finite.

Under any fixed physical profile or fixed unilateral deviation, the expected Cesàro average converges to its expected terminal payoff by bounded convergence, including perpetual waiting. Apply the assumed Nash inequality at all large horizons to each fixed deviation and pass to this limit. This gives terminal regret at most the same $\eta$ for the same profile against all behavioral deviations. The preceding bounds therefore apply to an FC uniform witness. The date may depend on the profile.

## Scope and checks

For the four-coordinate cyclic matrix $B$ with first column $(0,-1,3,-1)$ and its rotations, the [ring calculation](ring-quadratic-drift-certificate.md) gives an explicit rational $H$ with face drift at least $15/4$ on the entire nonnegative face. It directly supplies input (1) in a four-actor physical quitting game with that singleton table. The earlier ten-actor signed game reduces exactly to that inclusion for exact bounded paths. To use the displayed numerical formulas for the physical ten-actor game, take a certificate in its ten original payoff coordinates, obtainable by [complete polynomial enumeration](polynomial-drift-certificates-for-path-rejection.md) because the exact reduction rules out bounded paths. Transferring the four-coordinate constants directly would require quantitative bounds for that reduction on approximate physical stocks.

The local expense of handling negative receipts on joining is real. Give three players $i,j,k$ identically zero payoffs for $j,k$. Let the normalized receipts for $i$ be zero except for singleton $k$ and pair $ij$, both paying $-1$, with $g_i=-1$. Initially $i$ waits and $j,k$ independently quit with probability $p$. If play continues, $j$ quits surely at the second date and the others wait. At the first date Quit and Wait each earn $-p(1-p)$ for $i$, and waiting at date two is optimal. This is an exact terminal Nash profile with pair protection, yet its starting payoff for $i$ is of order $-\sqrt\rho$, since $\rho=p^2$. Thus a linear lower estimate at every endpoint would fail in this generality. This game has a bounded continuation path, so it does not challenge (2).

The proof quantifies the [earlier compactness and protected-singleton argument](necessary-simultaneous-quits.md). It proves a property of every sufficiently accurate equilibrium for the given quitting games. It leaves existence of an unrestricted uniform Nash payoff in arbitrary finite stochastic games open. All new estimates here are paper proofs.
