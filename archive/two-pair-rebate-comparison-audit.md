# Checking an alternating two-pair quitting equilibrium

Assign positive finite quitting odds to two disjoint pairs in alternating phases. At its scheduled phase an actor randomizes independently; in the other phase it waits. For player $i$ let $j$ be its scheduled partner, let $a=-A_{ij}>0$, and write $x=x_j$, $u=x_k$, $v=x_l$ for the odds of the partner and the two opponents in the other phase. Own solo receipts have been centered at zero. Let $Z=(1+u)(1+v)$ and $c=(1+x)^{-1}$.

With equal Luce weights the quit payoff at the scheduled phase is $V=-axc/2$. The scheduled action is indifferent precisely if the expected payoff at the next phase is $W=ax/2$, because waiting at the scheduled phase earns $(-ax+W)/(1+x)$. For $s=A_{ik}+A_{il}$, put $B=A_{ik}u+A_{il}v+suv/2$. At the opposite phase waiting earns $(B+V)/Z$. Hence the two-period Bellman equations are consistent precisely when $B=ax(Z+c)/2$. The product of all four one-period survival factors is below one, so the resulting periodic Bellman solution agrees with honest expected terminal payoffs.

A nonscheduled quit at the opposite phase yields
$$
 [A_{ik}u/2+A_{il}v/2+suv/3]/Z=[B/2+suv/12]/Z .
$$
Consequently it is unprofitable precisely when
$$
 3ax(Z-c)\ge s uv .
$$
If each of the four scheduled indifferences and nonscheduled inequalities holds, both pure actions satisfy the Bellman comparisons at every surviving history. All unilateral behavioral deviations are covered by iteration, with residual expectation vanishing since at least one rival continues to use a positive hazard in every complete period. This geometric bound also bounds expected time to absorption uniformly over all unilateral deviations. For the fixed profile both honest and deviating finite-horizon averages differ from the corresponding expected terminal payoffs by $O(1/N)$, with constants depending on its odds and reward bound.

## Automatic inequalities for equal weights

The inequality follows at once when $s\le0$. It also holds when both opposite singleton rewards are nonnegative, or when the signs are mixed and the positive singleton belongs to the opponent with the higher odds. To verify this, express $B=B_k+B_l$ for $B_k=A_{ik}u(1+v/2)$ and $B_l=A_{il}v(1+u/2)$. After using the scheduled equality and multiplying by $Z+c$, the difference between the left and right sides of the inequality is
$$
 D=L(v)B_k+L(u)B_l,\qquad
 L(t)=6(Z-c)-(Z+c)t/(1+t/2).
$$
Here $L$ decreases in $t$ and is positive for $0\le t\le\max(u,v)$. Indeed $Z\ge1+t$ and $c\le1$, so, dividing by $Z+c$, the first term $6(Z-c)/(Z+c)\ge6t/(2+t)$ exceeds $2t/(2+t)$ for $t>0$. Also $B>0$. These signs imply the two stated tests. In the table of [the four-player example](four-luce-unanchored-path.md), rows 1, 2 and 4 are automatic; the opposite-phase inequality of row 3 also needs a numerical or exact bound on the certified odds.

The inactive test is independent of the scheduled equalities in general. For example take $x=u=1$, $v=2$, $a=1$, $A_{ik}=107/4$ and $A_{il}=-67/4$. Then $B=13/4=ax(Z+c)/2$, but $3ax(Z-c)=33/2<20=suv$. Other players' independent rows can satisfy their scheduled equalities by taking equal positive opposite-phase rewards of an appropriate magnitude. For this fixed calendar those equalities alone do not suffice.

## Unequal weights

Let $I,J,K,L>0$ denote the weights of $i,j,k,l$. Put $\kappa=K/(K+L)$, $\phi=(I+K)/(I+K+L)$ and define
$$
 B_k=A_{ik}u(1+\kappa v),\quad
 B_l=A_{il}v(1+(1-\kappa)u),\qquad
 \delta=\frac{Jc}{IZ+Jc}.
$$
The scheduled comparison gives $V=-axcJ/(I+J)$, $W=axI/(I+J)$, hence $B_k+B_l=ax(IZ+Jc)/(I+J)$. For each winning label let $\lambda_k$ be the proportional decrease in its expected contribution incurred by $i$ joining the opposed phase. With $\lambda_l$ given by interchanging $k,l$,
$$
 \frac{\lambda_k}{1-\lambda_k}
 =\frac I K\,\frac{1+\kappa\phi v}{1+\phi v}.
$$
This follows by adding the two probabilities, single $k$ and pair $kl$, with their respective dilution factors $I/(I+K)$ and $I/(I+K+L)$. The weighted nonscheduled comparison is exactly
$$
 (\lambda_k-\delta)B_k+(\lambda_l-\delta)B_l\ge0.
$$
Indeed the unnormalized cost of disappearing the unfavorable continuation $V$ by immediately quitting is compensated by the two dilution terms precisely when their sum exceeds $-V=\delta(B_k+B_l)$.

Since $Z\ge1+v\ge1+\phi v$, one has $Z\lambda_k/(1-\lambda_k)\ge I/K$ and analogously for $l$. Thus if $I^2\ge J\max(K,L)$, both proportional decreases are at least $\delta$. Nonnegative opposite rewards then suffice. When the signs are mixed, the inequality follows if the positive singleton's $\lambda$ is at least both the other $\lambda$ and $\delta$. These statements concern actual behavioral and horizon-invariant incentives in the given physical calendar. They do not imply the existence of odds satisfying the scheduled equalities.
