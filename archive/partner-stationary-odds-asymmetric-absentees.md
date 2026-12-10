# Stationary and first-date equilibria with four different absentee prizes

Index four players in two partner pairs. The singleton rewards are the usual $0$ to the quitter, $4$ to its partner and $-1$ to its two nonpartners. All exact-pair rewards are zero, except each outsider to a partner pair gets $D$. At a triple the intact pair members each get $V$, the unpaired member gets zero, and the missing player $j$ gets its own arbitrary $E_j$. At the grand coalition everyone gets zero. All-wait flow is $-1$; any bounded change on the decision date is allowed.

**Theorem.** For every $D,V\in\mathbb R$ and every $(E_j)_{j=1}^4\in\mathbb R^4$ the game has a uniform Nash payoff. The construction gives either a pure first-date terminal coalition, a proper stationary product with three active members, or a first-date product with one sure quitter and punishment after unanimous waiting. No equality among the four absentee prizes or nonnegative actual minmax assumption is needed.

If all $E_j\le0$ use the grand coalition. If $V\le0$ a pure nonpartner pair is stable: its members get zero, whereas leaving pays $-1$, and each outsider prefers zero to joining for $V$. Now take $V>0$ and some $E_j>0$. If $D\le0$, use the complementary triple missing $j$; the intact pair earns $V$ rather than zero by staying, its unpaired member earns zero rather than $D$, and the absentee gets $E_j>0$ rather than zero upon joining.

Suppose henceforth $D,V>0$. Put $x=2/D$, and find the unique $0<z<4x$ with
$$
 \frac{4x-z}{x+z+xz}=\frac{Vxz}{(1+x)(1+z)} .
$$
The left side strictly decreases from four to zero on that interval, while the right side strictly increases from zero. Use three active players, one intact pair each with quit odds $x$ and the unpaired member with odds $z$. For each active player's rivals uniform absorption is geometric under any own deviation. Its one-stage mixed indifference is therefore equality between its immediate quit receipt and its terminal always-wait receipt. For intact members this is the preceding equation, since against one partner and one nonpartner the actual waiting conditional numerator is $4x-z$. For the lone member both endpoints are zero: its waiting absorbing numerator is $-2x+Dx^2=0$, and its immediate quit gives zero against every possible rival tuple. Put
$$
                 E_3=(2V/x)\big[1-(1+x)^{-2}(1+z)^{-1}\big]-4/x^2.
$$
For the missing player $j$, the always-wait conditional receipt has numerator $4z-2x+Dx^2+E_jzx^2=z(4+E_jx^2)$ and denominator $(1+x)^2(1+z)-1$. Its immediate quit receipt is $2Vxz/[(1+x)^2(1+z)]$. Thus this product is Nash precisely when $E_j\ge E_3$. Use any such $j$, if present. The three active indifferences do not involve any of the $E_j$.

In the remaining case $0<\max_j E_j<E_3<VD-D^2$. Choose a partner pair denoted $\{\ell,m\}$ containing an actor with positive $E$, and write $\{i,k\}$ for its complement, labeling so $E_i\le E_k$. Prescribe that $i$ quits for sure on the first date, that $k$ has quit odds $u$, and that $\ell,m$ have odds $t_\ell,t_m$. If unanimous waiting occurs despite the sure quitter prescription, every rival waits forever from the successor. Under any single deviation, only $i$ can cause that event.

For $\ell$, the unnormalized gain from Quit over Wait is $1+Vt_m-u(D+E_\ell t_m)$: the four cases are sole rival $i$, the two pairs $i,m$ or $i,k$, and the three simultaneous rivals $i,k,m$. The same formula with $\ell,m$ exchanged holds for $m$. Therefore set
$$
        t_m(u)=\frac{uD-1}{V-uE_\ell},\qquad
        t_\ell(u)=\frac{uD-1}{V-uE_m},\qquad
        1/D<u<V/\max(E_\ell,E_m).
$$
The interval is nonempty by $\max E<VD-D^2$, and both denominators are positive there. The functions increase strictly from zero; their derivative numerators equal $DV-E_\ell>0$ and $DV-E_m>0$, respectively. At least one tends to infinity at the right endpoint.

The unnormalized gain to $k$ is
$$
               H(u)=-4+V(t_\ell+t_m)-E_k t_\ell t_m .
$$
It starts at $-4$. If $1/t_\ell+1/t_m$ reaches $D$, at its first crossing $t_\ell+t_m=Dt_\ell t_m$, and $t_\ell t_m\ge4/D^2$ by arithmetic-geometric mean. Consequently $H\ge-4+(VD-E_k)4/D^2>0$. If that reciprocal sum stays above $D$ on the whole interval, one odds tends to infinity and the other tends to some $0<T\le1/D$. Then $V-E_kT>0$ since $E_k<VD$, so again $H$ becomes strictly positive. There is thus an interior root $H=0$ with $1/t_\ell+1/t_m\ge D$.

The remaining sure quitter's gain is compared to the actual absorbing receipt on any rival exit and the ceiling $0$ on unanimous waiting. In odds units it is
$$
 (t_\ell+t_m)-Dt_\ell t_m+
 u\big[-4+V(t_\ell+t_m)-E_i t_\ell t_m\big]
 =(t_\ell+t_m)-Dt_\ell t_m+u(E_k-E_i)t_\ell t_m\ge0 .
$$
The first two terms are nonnegative by the reciprocal-sum condition, and the last by labeling. All three mixed actors are indifferent, and any deviation by one of them still results in honest $i$'s immediate sure quit. If the certain quitter deviates and obtains a unanimous wait, its opponents' eternal Wait constrains it to a terminal receipt of at most zero: a later own quit earns zero and perpetual unanimous waiting earns $-1$. For average payoffs, any first-date deviation and all its continuations have conditional punishment payoff bounded above by $O(1/N)$ in additive root-average terms because all subsequent live stages before a solo quit pay $-1$ and at most one transition-date flow can differ from the absorbing prize. Thus its conditional expectation satisfies the requisite bound irrespective of chosen delay. In the three-active proper stationary case every single deviation instead faces a strictly positive rival hazard each date, permitting the usual comparison by geometric iteration with $O(1/N)$ average error from bounded transient stages. All cases fix the same profile at every horizon, give a uniform payoff in the full FC sense, and permit genuine absorbing initial states.

With $E_i$ common, the sure-quitter construction reduces to equal $t_\ell=t_m=t$ with $-4+2Vt-Et^2=0,\ t<x$, and $u=(1+Vt)/(D+Et)$. The [alternating pair construction](partner-price-first-variation.md) also applies to part of this family. These are mathematical subcases of the four-player partner problem; the general coalition table can give distinct joining rewards to intact pair members, positive unpaired receipts and arbitrary grand-coalition payoffs, outside this proof. No solver or Lean build was used.

An independent second reader reconstructed every odds numerator, the strict monotonicity and two endpoint alternatives for the reciprocal sum, the sign of the sure quitter's remaining surplus, all pure-branch boundaries, and the physical all-wait punishment. The proof is on paper.

## Audit checkpoint on the more general degree argument

The [stationary degree proof](partner-swap-stationary-degree.md) covers arbitrary multiple-quitter tables invariant under swapping one partner pair, and the no-symmetry case with solo partner-to-nonpartner magnitude ratio $r=A/B<2$. I independently checked the latter's possible degeneracies. With player 1's own heterogenous quit rate $h>0$, its partner's rate $k$, and the other two actors' rates $\ell_3,\ell_4$, a fixed point converging to zero cannot have $\ell_3=0$. Indeed $F_4=B(h+k)+O((h+k)^2)>0$ there and its clipped response would force $\ell_4=1$. The reverse implication gives both positive. Because $F_3$ is independent of its own $\ell_3$, its equation has remainder $O((h+k+\ell_4)^2)$ with coefficient $-A$ on $\ell_4$. Thus $\ell_4=(h+k)/r+O((h+k)^2)$ by the scalar implicit function theorem, and the symmetric calculation with unrelated higher-order rewards gives the same estimate for $\ell_3$. Both estimates hold regardless of the ratio $k/h$.

At $k=0$ the remaining score $F_1=2Bh/r+O(h^2)>0$. At $k>0$ the equation $F_2=0$ forces $(2B/r)(h+k)=Ah+O((h+k)^2)$, so $h+k=O(h)$ and $k/h\to r^2/2-1$. For $r<\sqrt2$ this case cannot occur. At $r=\sqrt2$ the rate $k=o(h)$ is permitted; in every actual positive-$k$ branch up to $r<2$, $F_1/h\to A(2-r^2/2)>0$. This leaves the low negative group empty as required by the degree argument. The uniform rival-hazard proof of the stationary-to-behavioral implication is unchanged. At $r=2$ small equal quit probabilities give an approximate uniform equilibrium by selecting the rate before the evaluation horizon. In the unsymmetric case $r=4$, the three-dimensional negative fixed point index can be $+1$, and this argument has no degree contradiction. These checks are paper calculations only.
