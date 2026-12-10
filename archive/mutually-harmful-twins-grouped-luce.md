# A simultaneous phase for two mutually harmful players


More generally, fix the triangle $T$, all Luce weights, the outsider's own row $\lambda$, and a strictly positive vector $b^0=(f_0,g_0,h_0)$. Replace $\beta$ by $\varepsilon b^0$. If $ruk>1$, then for all sufficiently small positive $\varepsilon$ the outsider can quit for certain in an absorbing equilibrium. Against that commitment write $F_i$ for each triangle player's expected wait-minus-join gain. If its nonempty rival coalition $J$ includes $b$, the gain is $w_i(\sum_{j\in J}w_jA_{ij})/[W_J(W_J+w_i)]$. Near the all-wait triangle hazards $p=0$ this gives
$$
 F_i(p,\varepsilon)=-\varepsilon\frac{w_i b_i^0}{w_b+w_i}+\sum_{j\ne i}D_{ij}p_j+O(\varepsilon\|p\|+\|p\|^2),\qquad D_{ij}=\frac{w_i w_j T_{ij}}{(w_b+w_j)(w_b+w_i+w_j)},\quad D_{ii}=0.
$$
The ratio between the positive and negative permutation products in $\det D$ is $ruk$: all symmetric pair denominators appear in both products, and every column contributes its corresponding factor $1/(w_b+w_j)$ once to each. The determinant is positive. The adjugate is entrywise positive because the off-diagonal signed cyclic triangle has one positive and one negative entry in each row in the same pattern as $T$. Hence $D^{-1}$ is entrywise positive. The implicit function theorem, applied to these polynomials at $(0,0)$, yields a zero with $p=\varepsilon D^{-1}(w_i b^0_i/(w_b+w_i))_i+O(\varepsilon^2)$, interior in the physical cube for small $\varepsilon>0$. Thus all three free players mix optimally. If $b$ omits its quit, with probability $1-O(\varepsilon)$ no one else quits and it faces a sure solo attempt next date by its harmful rival $a$. Both of $b$'s possible responses then yield at most a fixed strictly negative amount. The other events have probability $O(\varepsilon)$ and bounded prizes. Its honest payoff approaches its centered solo receipt zero. Quitting therefore strictly beats an omission for all sufficiently small $\varepsilon$. This mixed-anchor result bounds a genuine region of the residual parameters, without requiring equal Luce weights.
## Scope

This is the shared-successor sign pattern with both twin-to-twin receipts negative. In the normalized coordinates of the [favorable-twin calculation](shared-successor-fork-quitting.md) the rows on solo masses $(x,y,z,t)$ are
$$
 -z+rt-\ell y,\quad -z+Rt-Lx,\quad ux+vy-t,\quad z-Ux-Vy ,
$$
with all parameters strictly positive. Players are $a,b,c,d$ in this order. Simultaneous receipts obey the Luce rule with arbitrary positive weights except that
$$
 w_a^2\ge w_b w_d,\qquad w_b^2\ge w_a w_d .
$$
In particular equal weights satisfy the theorem. All other singleton magnitudes and all live rewards are arbitrary. A uniform Nash equilibrium payoff exists.

## Matching the two degrees

At a positive offset for the four-dimensional local complementarity degree, provided $h_d$ is sufficiently small, every nonempty support contains $c,d$ and at least one twin as before. The sign change in the mutual twin receipts requires a check. If $z=0$, the last slack imposes $Ux+Vy\le h_d$. Both twin slacks are then strictly positive for sufficiently small fixed $h_d$ relative to $h_a,h_b$ because their own $t$ terms are nonnegative. Consequently $x=y=0$, and the last slack $h_d>0$ forces $t=0$. Conversely $z>0$ entails $t=h_c+ux+vy>0$, and $t>0,z>0$ require some twin mass by the last equality. Hence every nonempty branch again reduces to the normal-map problem for
$$
 M=\begin{pmatrix}ru-U&rv-V-\ell\\Ru-U-L&Rv-V\end{pmatrix}.
$$
Every nonempty generic reduced solution lifts, by retaining a fixed positive reduced offset as $h_d,h_c$ are made small. The $c,d$ pivot has determinant one and the other sign counts are unchanged. For homogeneous systems the same support argument uses $h=0$: if $z=0$ then $x=y=0$ by the last slack, and the third slack forces $t=0$. Thus either the physical matrix fails $R_0$, giving the physical rare stationary solution, or both matrices are $R_0$ and their degrees agree. If that degree differs from one, the physical degree proof already gives a uniform Nash payoff. [Physical degree and horizon estimates](cyclic-interval-quitting.md)

Assume henceforth $d(M)=1$ and $M$ is $R_0$. Prescribe three recurring phases. Players $a,b$ independently attempt together at the first phase, $c$ may quit only at the second, and $d$ only at the third. These are prescriptions; unilateral deviations can quit at any phase. Write $x,y$ for the nonnegative finite quitting odds at the first phase, $\theta_a=w_a/(w_a+w_b)$ and $\theta_b=1-\theta_a$. Put
$$
 Z=(1+x)(1+y),\quad
 H=ux+vy+(\theta_a u+\theta_b v)xy,\quad
 P=Ux+Vy+(\theta_a U+\theta_bV)xy .
$$
At $0<P<1$ prescribe odds $t=H/Z$ for $d$, $z=P/(1-P)$ for $c$. These numbers are positive. They make $c,d$ indifferent at their own phases. Indeed the value to $c$ just before the twin phase is $H/Z$ if its own next phase pays zero. Its preceding $d$ attempt then gives $(-t+H/Z)/(1+t)=0$. The value to $d$ at the $c$ phase is $z/(1+z)=P$ if its own phase pays zero. Its preceding twin phase gives $(-P+P)/Z=0$. This verifies their complete Bellman recursions, whose solutions are unique by strict absorption in a full period.

Define the twin comparison scores
$$
 \begin{aligned}
 K_a&=rt-(1+t)z-\ell y[(1+t)(1+z)\theta_a+\theta_b/(1+y)],\\
 K_b&=Rt-(1+t)z-L x[(1+t)(1+z)\theta_b+\theta_a/(1+x)] .
 \end{aligned}
$$
The domain $P\le1$ is compact in the positive quadrant. Set $\widetilde K=(1-P)K$ in its interior, extending by continuity to $P=1$. At $P=1$ each coordinate is strictly negative, since its term $-(1+t)P$ is strictly negative and all terms then remaining are nonpositive. Extend the scores outside this domain continuously with both coordinates negative, for instance evaluating the boundary values at the unique radial projection onto $P=1$. The extension is bounded. Its zero-order value at the origin is zero and its derivative there is $M$, by the displayed formulas. The normal map $z'\mapsto\widetilde K((z')^+)-(z')^-$ thus has local degree $d(M)=1$ at zero.

On a sufficiently large ball its degree at zero is zero. To see this directly, let $b$ exceed the absolute magnitude of every extended score. For a nonnegative-part vector outside $P<1$ both normal-map coordinates are negative. If instead its nonnegative part is in $P\le1$, it stays bounded. On a sufficiently large sphere this forces at least one negative-part coordinate to exceed $2b+1$, again giving a negative output coordinate. Hence the image of that sphere misses the nonnegative orthant. Move the target along the nonnegative ray to $(2b+1,2b+1)$, which has no preimage at all. Homotopy invariance gives degree zero on that ball. The degree difference supplies a nonzero complementary root $(x,y)\ge0$ with $\widetilde K\ge0$, $x\widetilde K_a=y\widetilde K_b=0$. It lies in $0<P<1$ and therefore satisfies the same conditions for $K$.

## Actual deviations at all three dates

For twin $a$ write $V$ for its honest value before the twin phase and $W$ for its value after that phase on survival. Its pure quit-now value at the twin phase is $Q=-\theta_b\ell y/(1+y)$. Waiting there earns $(-\ell y+W)/(1+y)$. Thus indifference is precisely $W=W_0=\theta_a\ell y$. The recursions across $c,d$ yield
$$
 (1+z)(1+t)W=rt-(1+t)z+V.
$$
If $K_a=0$, taking $V=Q$ and $W=W_0$ satisfies every comparison and the honest recursion regardless of $a$'s mixture. If $x=0$, honesty requires $V=(-\ell y+W)/(1+y)$. Subtracting the threshold equality gives
$$
 \left[(1+z)(1+t)-1/(1+y)\right](W-W_0)=K_a .
$$
Its coefficient is positive. Thus $W\ge W_0$, $V\ge Q$, and waiting is optimal. The symmetric identities apply to $b$ including $y=0$.

A twin has no gain at the $c$ phase: its honest value is $W\ge0$ and its own quit has nonpositive return since $c$ is harmful. At the $d$ phase the honest value is $(rt+V)/(1+t)$ and its immediate quit pays $\frac{t}{1+t}\frac{w_d}{w_a+w_d}r$. Waiting is therefore optimal if $w_a rt/(w_a+w_d)\ge -V$. This is immediate when $V\ge0$. Otherwise use
$$
 rt\ge (1+t)(1+z)\theta_a\ell y+|V|,\qquad
 |V|\le\theta_b\ell y/(1+y).
$$
The sufficient comparison is $(1+t)(1+z)(1+y)w_a^2\ge w_bw_d$, which holds by assumption. For $b$ the sufficient comparison is $(1+t)(1+z)(1+x)w_b^2\ge w_aw_d$.

At the twin phase player $c$ receives nonnegative rewards from every nonempty twin coalition and its next-phase value after no twin quit is zero. Joining any realized nonempty coalition only dilutes its reward. It cannot gain. Player $d$ has honest value zero at that phase and joining any nonempty twin coalition gives a negative receipt. At the $d$ phase player $c$ has honest value zero and an immediate quit earns a nonpositive receipt. At the $c$ phase player $d$ has honest value $P$ and an immediate quit dilutes its positive reward upon a $c$ quit, earning zero otherwise. The scheduled $c,d$ moves tie by construction. Thus every unilateral behavioral deviation satisfies the Bellman upper bound at every phase. All such deviations face a positive rival hazard each period, since $c,d$ both participate. The period profile is an exact terminal equilibrium and its expected absorption time bound is uniform over every unilateral deviation. For each tolerance, all sufficiently large average horizons therefore satisfy the FC inequalities.

## Sharpness of the weight condition for this calendar

Fix any weights. Write $\alpha=w_a/(w_a+w_b)$ and $\beta=1-\alpha$. Set $u=v=\ell=L=1$, $U=V=e>0$ and $r=R=1/2+2e$. The local matrix $M$ is symmetric with diagonal $1/2+e$ and off-diagonal $-1/2+e$. Its eigenvalues are $1,2e$. The straight homotopy to the identity through positive definite matrices is $R_0$ throughout, so $d(M)=1$ and the preceding crossing produces a nonzero root.

Every nonzero root has both twin odds strictly positive. If only the $a$ odds were positive, its score equality would give $rt-(1+t)z=0$. Then $b$'s required slack would be strictly negative; the converse is symmetric. The equalities imply $x\le r/\beta$ and $y\le r/\alpha$, since $t\le1$ and both positive terms on the right-hand sides must be affordable. Along any sequence $e\downarrow0$ the odds have subsequential finite limits and $z\to0$. At such a limit put $p=x/(1+x),q=y/(1+y)$. Then $t=p+q-pq$. Each score equality implies $p\le t/2$ and $q\le t/2$: for example $x[\beta(1+t)+\alpha/(1+x)]\ge p$. Thus $p+q\le t=p+q-pq$, so $pq=0$. The two upper bounds now force $p=q=0$. This applies to every subsequential limit.

In particular $x,y\to0$. The two score equalities give $x/y\to1$ since the common numerator $rt-(1+t)z$ equals both $x(1+o(1))$ and $y(1+o(1))$. Therefore $t/y\to2$, and the twin's pregroup price is $V_a=-\beta y/(1+y)$. It follows that $rt/(-V_a)\to1/\beta=1+w_a/w_b$, uniformly in the sequential sense over all selected nonzero roots. The physical $d$-phase incentive requires this ratio to be at least $1+w_d/w_a$. If $w_a^2<w_b w_d$, every such root fails for all sufficiently small $e$. Interchanging $a,b$ proves the corresponding result for the other inequality. Thus the two weight conditions describe exactly the weight-only region in which this three-phase finite-odds complementary construction succeeds for every magnitude table. A different calendar could succeed outside the region.

An independent paper reviewer reconstructed the degree, all action comparisons and this sharpness family. No build or strategy search was used.

## Another orientation with a mutual harm edge

There is also a different four-player orientation in which the five unreciprocated edges alone fail strong connectivity. Suppose $a,c,d$ form a directed harm triangle $a\to c\to d\to a$, and each is harmed by $b$, while $b$ is harmed only by $a$. Here an arrow points from the harmed player to its harmful rival. In coordinates $(a,c,d,b)$ the normalized singleton rows are $-c+r d-f b$, $u a-d-g b$, $-a+k c-h b$, $-a+t c+v d$ with all coefficients positive. Put $T=\left(\begin{smallmatrix}0&-1&r\\u&0&-1\\-1&k&0\end{smallmatrix}\right)$, $\beta=(f,g,h)^\top$, and $\lambda=(-1,t,v)$. If $ruk\le1$, there is no positive payoff in every row from nonnegative masses: the first three strict inequalities would imply $a<k c<krd<krua$. If the four-row matrix is $R_0$, its normal map then avoids positive targets and has degree zero; otherwise the rare stationary case applies.

If $ruk>1$, the triangle calendar $a,c,d$ has relative one-period masses $1,1/k,1/(rk)$ and period survival $1/(ruk)$. The outsider $b$ has only one loss, at the start of this list, and is protected when $t+v/r\ge k$. In the remaining range $t+v/r<k$, put $s=\lambda T^{-1}\beta$. The inverse is entrywise positive, as follows by solving the three cyclic inequalities or from its adjugate and $\det T=ruk-1>0$. A homogeneous full solution exists if $s=0$, by taking positive $b$ mass and triangle masses $T^{-1}\beta$ times that mass. If $s\ne0$, the system is $R_0$: at zero $b$ mass the triangle has only the zero homogeneous solution, and positive $b$ mass would force all three triangle masses positive and $s=0$. Its degree equals $0$ for $s<0$ and $1$ for $s>0$. Indeed, evaluate the normal degree at payoff offset $(0,0,0,1)$. When $b$ mass vanishes, there is only the triangle origin, with local degree $+1$. This last degree follows by using a positive triangle offset: every nonempty triangular support would have to be full, yet $T^{-1}$ is positive and a positive offset would require a negative full solution. When $b$ mass $w>0$, the triangle constraints force $Tz\ge\beta w\gg0$; the single positive entry in each triangle row forces all entries of $z$ to be positive. Thus $z=T^{-1}\beta w$ and $1+s w=0$. For $s<0$ this additional full root has sign $\operatorname{sign}(s\det T)=-1$, and for $s>0$ there is no such root. The origin preimage has strictly positive inactive $b$ slack, so its local degree is the triangular one. This proves the degree claims.

The unresolved inequalities can hold simultaneously. For $(r,u,k,f,g,h,t,v)=(1,10,1,1,1/100,10,1/4,1/2)$ the triangle gives $t+v/r=3/4<k$. Solving gives $T^{-1}\beta=(367/300,3367/300,3667/300)^\top$, hence $s>0$. With equal weights this particular table admits the pure first-date coalition $\{a,b,d\}$: $a$ is indifferent, $b,d$ prefer to join, and $c$ prefers to wait. It demonstrates failure of the two displayed tests, while leaving open the general case where the tests fail.

The intersection can also defeat every pure absorbing coalition for equal weights. Set $r=u=k=10$, $f=g=h=1/100$ and $t=v=1$. Then $t+v/r=11/10<10$, $T^{-1}\beta=(1/900)\mathbf1$ and $s=1/900>0$. A stable two-player coalition must have mutual harm, so the only candidate is $\{a,b\}$; $d$ strictly prefers to join it. In triples $\{a,b,c\}$, $\{a,b,d\}$, $\{a,c,d\}$ and $\{b,c,d\}$, respectively, players $c,a,a,b$ strictly prefer to wait, and in the grand coalition $a$ strictly prefers to wait. Every singleton harms a bystander who strictly prefers to join under the Luce rule. This witness leaves mixed anchored coalitions and other dynamic schedules available.

This last table does have an exact mixed absorbing equilibrium. Fix $b$ at a certain quit. The other three players are now cyclically symmetric. Against common quit probability $p$ of the two other triangle players, the sign of a triangle player's incentive to wait is the sign of
$$
 -(1-p)^2/(200)+(9-2/100)p(1-p)/6+(9-1/100)p^2/12 .
$$
Indeed the Luce participation difference uses the weighted sum of rival receipts divided by $m(m+1)$ when there are $m$ rival quitters including $b$. The polynomial is negative at zero and positive at $p=1/100$. A root strictly between those endpoints makes the three equal mixing probabilities best responses to one another. If $b$ omits its quit and nobody else stops, prescribe a certain solo attempt by $a$ on the next date, limiting $b$ to $-1/2$ or less. When one or more rivals already quit, the immediate difference, joining less waiting, is at least $-1/2$ since all $b$'s rival receipts lie in $[-1,1]$. Thus $b$'s expected incentive to join is at least $(1-p)^3/2-[1-(1-p)^3]/2>0$. All deviations absorb in at most two dates. The example isolates exactly which simpler tests fail.
