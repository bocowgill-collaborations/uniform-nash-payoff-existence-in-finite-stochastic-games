# Selecting player-specific discounts in a game with one live state

**Theorem (paper proof).** In the [one-live-state model](uniform-subgame-perfection-discount-clock.md), the fixed points below exist for every $0<t<1$. Choose any semialgebraic branch as $t\downarrow0$. The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds unless the branch has **all three** of the following properties.

1. The honest probability $r$ of exit at a live date satisfies $r/t\to c\in(0,\infty)$.
2. Some player $i$ strictly prefers the limiting conditional prize $B_i$ to the limiting live reward $A_i$.
3. For that player some action $a$ has positive exit probability against the limiting rival product and carries a positive limiting fraction of honest exits, $\lim x_i(a)r_{i,a}/r>0$.

Thus the proof covers mixed preferences when exit at the selected limit requires at least two players to change their actions. It also covers positive unilateral exit probabilities on unused actions, on actions of negligible exit share, and for all players weakly preferring live play. The exceptional case describes a limitation of the selection argument. A branch here uses the endogenous discounts specified below.

**A condition on the game.** At a product $x^*$ with zero exit probability, consider a player $i$ with some unilateral action giving positive exit probability. Let $U$ be the maximum conditional prize to $i$ over such actions against $x^*_{-i}$. The theorem gives existence if there is no such pair $(x^*,i)$ with both

* $g_i(x^*)<U$, and
* a pure tuple with positive exit probability at which $i$ uses an action in $\operatorname{supp} x_i^*$ and receives a conditional prize strictly above $U$.

In particular the second requirement fails if every possible exit requires that player to leave the limiting support. The [last step](#7-a-necessary-configuration-in-the-game) proves this condition using the true prize laws.

## 1. Select the comparisons

Use $M\ge1$ to bound all absolute rewards and prizes. Write $G_i=g_i(x)$, $r=r(x)$ and $R_i=R_i(x)$ for the expected live reward, exit probability and unconditional prize contribution at the product $x$. Use $g_{i,a},r_{i,a},R_{i,a}$ after a pure override by $i$ against $x_{-i}$. Introduce discount odds $z_i\in[t^2,t]$ and put
$$
w_i=\frac{z_i G_i+R_i}{z_i+r}.
$$
On the product of the action simplexes and the intervals for $z_i$, use these simultaneous responses.

* The action response of $i$ consists of the mixtures over maximizers of $z_i g_{i,a}+R_{i,a}-r_{i,a}w_i$.
* The discount response is $t$ if $R_i>rG_i$, $t^2$ if $R_i<rG_i$, and the full interval at equality.

The domain is nonempty compact convex in finite dimension. Continuity of the scores and the inclusion of every discount at ties give a closed graph with nonempty compact convex values. Kakutani gives a fixed point. Averaging the maximizing scores gives $z_iw_i$, so every row satisfies
$$
R_{i,a}-r_{i,a}w_i\le -z_i(g_{i,a}-w_i). \tag{1}
$$
The fixed-point conditions are semialgebraic, since all denominators are positive. Successive coordinate minima in the compact fibers give one semialgebraic selection by real quantifier elimination. [Kakutani, 1941](https://doi.org/10.1215/S0012-7094-41-00838-4) · [Algebraic selection argument](uniform-subgame-perfection-discount-clock.md#1-select-products-at-every-small-discount)

All bounded semialgebraic functions on a sufficiently small interval have limits at zero. Indeed the preimage of each half-line is a finite union of intervals and points, so two distinct cluster values are impossible. Every such function tending to zero is $O(t^\beta)$ for some $\beta>0$ by the polynomial argument in the linked selection proof, applied to its absolute value. We will also use
$$
z_i=f_i(t)(1+O(t^\beta)),\qquad f_i(t)=c_i t^{q_i},\qquad c_i>0,\quad 1\le q_i\le2. \tag{2}
$$
To justify this, take a nonzero polynomial vanishing on the graph of $z_i$. At each small $t$ the largest absolute monomial term must be balanced by another of at least its magnitude divided by the number of other terms. A fixed pair works on a full interval at zero by semialgebraicity and finiteness. Their powers of $z_i$ differ, since otherwise the ratio of distinct powers of $t$ would be bounded above and below away from zero. Comparing them gives $z_i\asymp t^{q_i}$ for some rational $q_i$. The bounded ratio has positive limit $c_i$, and its deviation from that limit obeys the power bound. We can decrease $\beta$ for finitely many simultaneous estimates.

Write $A_i=\lim G_i$ and, where $r>0$ on a tail, $P_i=R_i/r$ and $B_i=\lim P_i$. The ratio $r/t$ has an extended limit by considering $r/(r+t)$. The target $V$ at the live state is $A$ if $r=o(t)$ and $B$ otherwise. Absorbing targets are the permanent prizes. All limits precede the requested accuracy.

## 2. The two extreme ratios

We give the changes to the [public discount clock proof](uniform-subgame-perfection-discount-clock.md). At balance $m\ge K$ take $t=m^{-p}$ and play $x(t)$ independently. With score $u$ set $m'=\max(K,m-u)$ on survival, computing the same update on exit and freezing thereafter for the prize accounting. Use the individual decreasing potential
$$
\phi_i(m)=\frac{c_i m^{1-pq_i}}{pq_i-1},\qquad \phi_i'(m)=-f_i(t).
$$
For a fixed own action put $\Delta=g_{i,a}-V_i$ and $F=R_{i,a}-r_{i,a}V_i$. In either extreme ratio $(w_i-V_i)_+=o(1)$ uniformly on the tail. Indeed if $r=o(t)$, then $w_i\le G_i$ when $R_i\le rG_i$, and otherwise $z_i=t$ implies $w_i-G_i\le2Mr/t$. If $r/t\to\infty$, then $|w_i-P_i|\le2Mt/r$.

* For $r=o(t)$ take $p=2$ and $u=-\delta+\sum_j(g_{j,a_j}-G_j)$ for $0<\delta\le1$. The increments are bounded and the conditional mean is $\Delta-\delta+o(1)$.
* For $r/t\to\infty$ the power estimate for $t/(t+r)$ gives $r\ge c' t^\alpha$ with $0\le\alpha<1$. Choose $p>1$ with $p\alpha<1$ and use the first score in (2) of the public discount clock proof, with target $B$. Its estimates (3) hold with $J=1/r$, $d=r_{i,a}/r$, so $J/m\to0$ and $f_i J\to0$.

In the first bullet set $J=1,d=0$. In both cases (1), (2) and Taylor's inequality give
$$
\begin{aligned}
F+\mathbb E[\phi_i(m')-\phi_i(m)]
&\le -z_i\Delta+(z_i+r_{i,a})(w_i-V_i)
  + f_i\mathbb E u + C(f_i/m)\mathbb E u^2\\
&\le -\delta f_i+o(1)(f_i+r_{i,a}).
\end{aligned}
$$
Here $f_i d\le f_i J r_{i,a}$, and the Taylor remainder is at most $C f_i(J/m)(1+d)$. The flow proof uses the same increasing potential as before. In the region $K\le m<2K$ with $\Delta>2\delta$, (1) gives $r_{i,a}\ge\delta z_i/(2M)\ge\delta(2K)^{-2p}/(2M)$ for large $K$. This supplies the finite charge at the reflecting boundary. For the low target the honest drift is $-\delta$, so the separate potential $1/m$ gives expected total live $t$ at most $2/(\delta K)$. Since $r\le t$ eventually, the honest exit probability tends to zero. For the high target the honest drift is zero and $m r\to\infty$, giving the finite honest duration bound of the public discount clock proof. On exit the conditional mean $P_i$ tends to $B_i$. These are exactly the prefix, flow and honest comparisons used in steps 3–6 of that proof.

## 3. Scores at a comparable ratio

Assume now $r/t\to c\in(0,\infty)$ and that no player satisfies both properties 2 and 3 of the theorem. Here $\Delta=g_{i,a}-B_i$ and $F=R_{i,a}-r_{i,a}B_i$ for each fixed own row. Divide the players into $E=\{i:B_i>A_i\}$, $L=\{i:B_i<A_i\}$ and $T=\{i:B_i=A_i\}$. For small $t$, $z_i=t$ on $E$ and $z_i=t^2$ on $L$. For $i\in E$ let $\widehat r_{i,a}=r_{i,a}$ if $\lim r_{i,a}=0$ and zero otherwise. By hypothesis
$$
\sum_a x_i(a)(r_{i,a}-\widehat r_{i,a})/t\to0 .
$$
All these limits use the true selected products. Define a row score $U_{i,a}$ and its centered version $s_{i,a}$ by
$$
\begin{aligned}
U_{i,a}&=
\begin{cases}
g_{i,a}-w_i+(P_i-w_i)\widehat r_{i,a}/t,&i\in E,\\
g_{i,a}-P_i-(G_i-P_i)r_{i,a}/r,&i\in L,\\
g_{i,a}-G_i,&i\in T,
\end{cases}\\
s_{i,a}&=U_{i,a}-\sum_d x_i(d)U_{i,d}.
\end{aligned} \tag{3}
$$
The subtracted means vanish on $L,T$. On $E$, the identity $t(G_i-w_i)+r(P_i-w_i)=0$ makes the mean equal to $-(P_i-w_i)\sum_a x_i(a)(r_{i,a}-\widehat r_{i,a})/t$, tending to zero. Take $0<\beta\le1/2$ small enough that this mean, every retained $\widehat r_{i,a}$, and all differences from the limits of $G_i,P_i$ are $O(t^\beta)$. Include (2) in this choice.

The two row comparisons we need are
$$
\begin{aligned}
F+f_i s_{i,a}&\le C t^\beta(f_i+r_{i,a}),\\
\Delta&\le s_{i,a}+ C t^\beta+C\mathbf1_{\{i\in L\}}\,r_{i,a}/t .
\end{aligned} \tag{4}
$$
For $i\in E$ use (1) and $P_i\ge w_i$. Adding $tU_{i,a}$ to $F$ gives at most
$$
(P_i-B_i)r_{i,a}-(P_i-w_i)(r_{i,a}-\widehat r_{i,a}).
$$
Also $U_{i,a}\ge g_{i,a}-P_i$. The centering costs $O(t^\beta)$ in the score. For $i\in L$, $0\le w_i-P_i\le 2Mt^2/r=O(t)$. Adding $t^2 U_{i,a}$ to $F$ gives at most $(t^2+r_{i,a})(w_i-P_i)+(P_i-B_i)r_{i,a}$ by discarding the nonpositive correction. That correction in the flow comparison costs at most $2M r_{i,a}/r$. For $i\in T$, $w_i$ lies between $G_i$ and $P_i$, both within $O(t^\beta)$ of $B_i$. Apply (1) and then (2) to the bounded score $g_{i,a}-G_i$. This proves (4).

## 4. Give each player a weight in the same public score

Set
$$
e=\beta/20,\quad p=1/(1-e),\quad b=4e,\quad k=5e,\qquad
\ell_i=
\begin{cases}
t^b,&i\in L,\\
1,&i\in E\cup T .
\end{cases}
$$
At every live history use the balance rule of step 2 with
$$
t=m^{-p},\qquad u=-t^k+\sum_j\ell_j s_{j,a_j}. \tag{5}
$$
In particular $m=t^{e-1}$. Each player observes the actions and can compute this same update, including after a zero-probability action. The score uses the prescribed marginal averages in (3) even when the realized actions differ from the prescription.

For a fixed own row set $D=1+\widehat r_{i,a}/t$ on $E$, $D=1+r_{i,a}/t$ on $L$, and $D=1$ on $T$. We have $|s_{i,a}|\le C D$. Under the prescribed marginal the mean of $D$ is bounded by $1+r/t=O(1)$. Its maximum is $O(t^{\beta-1})$ on $E$, $O(t^{-1})$ on $L$, and one on $T$. Thus the largest weighted score is $O(t^{b-1})=o(m)$, and every player's prescribed second moment of the weighted score is at most $C t^{2b-1}$ by bounding $D^2$ by its maximum factor times $D$. Against an arbitrary fixed own action the other players' score laws are unchanged. Consequently
$$
\mathbb E u=\ell_i s_{i,a}-t^k,\qquad
\mathbb E u^2\le C(t^{2b-1}+\ell_i^2 D^2),\qquad
\frac{\mathbb E u^2}{m}\le C t^{7e}(1+r_{i,a}/t). \tag{6}
$$
For the last inequality use $\ell_i^2 D\le C t^{2b-1}$ in every row and $2b-e=7e$. Honestly the mean is $-t^k$ and $\mathbb E u^2\le C t^{2b-1}$. Increase $K$ so $|u|\le m/4$ everywhere.

## 5. Prize and flow potentials for the comparable ratio

For the exit prize use
$$
\phi_i(m)=\int_m^\infty f_i(y^{-p})/\ell_i(y^{-p})\,dy .
$$
Here $\ell_i(t)$ denotes the weight in (5). The integrand is a positive constant times $y^{-p q_i}$ on $E,T$ and $y^{-p(2-b)}$ on $L$, with all exponents greater than one. Its absolute derivative on $[3m/4,5m/4]$ is at most $C f_i/(m\ell_i)$. Reflection reduces $\phi_i$. By (4) and (6),
$$
\begin{aligned}
F+\mathbb E[\phi_i(m')-\phi_i(m)]
&\le F+ f_i s_{i,a}-(f_i/\ell_i)t^k
    + C(f_i/\ell_i)t^{7e}(1+r_{i,a}/t)\\
&\le -\tfrac12(f_i/\ell_i)t^k+\eta r_{i,a}
\end{aligned} \tag{7}
$$
for any $\eta>0$ after increasing $K$. Indeed $7e>k$, $\beta>k$ and $f_i/(\ell_i t)$ is bounded in all three groups. The potential freezes at the post-action balance on exit.

For the flow put $\theta(m)=\min(1,\max(0,(m-K)/K))$ and take $b_i=0$ below $K$ with $b_i'(m)=\theta(m)/\ell_i(m^{-p})$ above $K$. Write $S$ for survival on the current date. On $[3m/4,5m/4]$ the derivative is Lipschitz with constant at most $C/(m\ell_i)$, since $1/\ell_i(y^{-p})$ is either one or $y^{pb}$ and the ramp has slope $1/K$ only below $2K$. For $m\ge4K$ we have $b_i(m')\ge c_0 m/\ell_i$ for some $c_0>0$, by integrating at least over $[m/2,3m/4]$. As $b_i(m')=b_i(m-u)$, the killed potential satisfies
$$
\begin{aligned}
b_i(m)-\mathbb E[S b_i(m')]
\ge{}&\theta(m)s_{i,a}-t^k/\ell_i
 -C\mathbb E u^2/(m\ell_i)\\
&+\mathbf1_{\{m\ge4K\}}c_0 m r_{i,a}/\ell_i .
\end{aligned} \tag{8}
$$

For $K\le m<4K$, the variance cost in (8) is at most $C t^{7e-b}+C_K r_{i,a}$ by (6). The extra term $C r_{i,a}/t$ on $L$ in (4) also costs at most $C_K r_{i,a}$ there. For $m\ge4K$ and $i\in E,T$, the potential is linear throughout the update, so the Taylor cost in (8) is zero. For $m\ge4K$ and $i\in L$ the variance cost is at most $C t^{7e-b}(1+r_{i,a}/t)$. Its hazard term and the one in (4) are covered by the exit term of (8), since $m t/\ell_i=t^{e-b}\to\infty$. As $t^k/\ell_i\le t^{k-b}\to0$, this proves
$$
\theta(m)\Delta\le b_i(m)-\mathbb E[S b_i(m')]+o_K(1)+C_K r_{i,a}.
$$
Here $o_K(1)$ is uniform over all $m\ge K$ and all own actions as $K\to\infty$. To remove $\theta$, fix $\delta>0$. If $\Delta\le2\delta$ the cost is at most $2\delta$. Otherwise $w_i\le B_i+\delta$ on a tail in all three groups, so (1) gives $r_{i,a}\ge\delta z_i/(2M)$. Where $\theta<1$ we have $z_i\ge (2K)^{-2p}$, allowing a larger finite $C_K$ to cover the difference. Thus
$$
\Delta\le b_i(m)-\mathbb E[S b_i(m')]+3\delta+C_K r_{i,a}. \tag{9}
$$

## 6. Honest duration and the all-history comparison

Honestly, for $m\ge4K$ there is no reflection. Since $m'\ge3m/4$, (6) gives
$$
m^2-\mathbb E[S(m')^2]
\ge (9/16)m^2 r-2m t^k-Ct^{2b-1}.
$$
Now $m^2 r\asymp t^{2e-1}\to\infty$, while the two costs divided by that quantity are $O(t^{k-e})$ and $O(t^{2b-2e})$. Hence the drop is at least one for large $K$. Below $4K$, $m'\le5K$ and $r\ge(c/2)(4K)^{-p}$. Adding $D_K r$ for a finite $D_K$ gives a lower bound of one everywhere. Telescoping and counting the disjoint exits bounds the expected number of live dates from history $h$ by $m(h)^2+D_K$. The honest conditional prize at every live history is $P_i=B_i+o_K(1)$, so the honest average error is at most $o_K(1)+2M(m(h)^2+D_K)/N$.

For a deviation use (7) on each prefix and (9) through the horizon. The expected sum of the live conditional hazards is at most one. The first potential freezes on exit and the second is set to zero there. Thus through every prefix the expected cumulative prize excess is at most $\phi_i(K)+\eta$, and the expected total live excess through $N$ is at most $3\delta N+b_i(m(h))+C_K$. Averaging the prefix estimates over lengths $0,\ldots,N-1$ accounts for the $N-l$ prize dates after exit at $l$. This bounds the deviating average minus $B_i$ by
$$
3\delta+\phi_i(K)+\eta+\frac{b_i(m(h))+C_K}{N}.
$$
The argument conditions at every history on the current own action and permits any behavioral continuation chosen separately for each $N$. Choose $\delta,\eta$ small, then $K$ large, then the threshold at each history to make both errors less than half the tolerance. The original starts use a common threshold since absorbing starts always earn their prizes. This proves the theorem. $\square$

## 7. A necessary configuration in the game

Suppose a branch has all three exceptional properties. Put $x^*=\lim x(t)$, which has zero exit probability. For the player $i$ in properties 2 and 3 we have $z_i=t$ and
$$
A_i<\lim w_i=\frac{A_i+cB_i}{1+c}<B_i .
$$
Every positive-hazard unilateral action at the limiting product pays at most $\lim w_i$ conditionally by (1). The one carrying positive limiting exit share is supported for all small $t$, so it attains equality in (1) and pays exactly $\lim w_i$ in the limit. Thus $U=\lim w_i$.

Write $D$ for the actions outside $\operatorname{supp}x_i^*$. Equality on supported rows, with zero weight on unused rows, gives
$$
\left|\sum_{a\in D}x_i(a)(R_{i,a}-r_{i,a}w_i)\right|
\le 2Mt\sum_{a\in D}x_i(a)=o(r).
$$
The same sum over all actions is $r(P_i-w_i)$, whose ratio to $r$ tends to $B_i-U>0$. Consequently the part with $i$ in its limiting support has strictly positive excess even after replacing $w_i$ by $U$, since this replacement costs at most $r|w_i-U|=o(r)$. Expanding the product probabilities gives at least one pure tuple in this part with positive exit probability and conditional prize above $U$. This proves the stated condition. $\square$
