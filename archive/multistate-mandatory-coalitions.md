# A degree test for large coalition receipts across several live states

Use the strategic-waiting, multiple-mark model of [the cofactor equations](multistate-strategic-waiting.md). A player can choose any of finitely many waiting actions and any of its finitely many marked attempts available at its current state. Every nonwaiting state/action pair is included as a mark. All-wait play stays in the live states, every stationary product of waiting choices induces an irreducible kernel, and every solo attempt has positive absorption probability against every pure waiting tuple. Live rewards, failed-attempt transitions, and the permanent absorbing rewards use the physical game. There are at least two players, each with at least one mark.

For player $i$, $\alpha_{ig}$ is a probability weight on its finite set of marks $g=(s,a)$. At state $s$ the unconditional probability of using an eligible mark $g$ is $p_i\alpha_{ig}$. The remaining probability uses a waiting mixture $\beta_i(s)$. Write $\theta=(\alpha,\beta)$, ranging over the product of all these simplexes $T$. All solo conditional means and all transitions are fixed. Center each coordinate at the $\alpha_i$-weighted *unconditional* own solo contribution divided by the $\alpha_i$-weighted solo hazard. The weighting uses the current rivals' waiting mixtures. This is a common additive normalization in every comparison made at any one parameter.

Let $A(\theta)$ be the averaged singleton matrix in the cofactor expansion. More explicitly, let $\nu$ be the stationary all-wait distribution, let $c=\operatorname{tr}\operatorname{adj}(I-K)>0$, and write $\eta_{jg}$ and $R_i(j,g)$ for the hazard and the centered conditional absorbing receipt of a solo $j$-mark $g$ against the prescribed waiting baseline. Put $\bar\eta_i=\sum_g\alpha_{ig}\eta_{ig}$ and

$$
 A_{ii}=0,\qquad
 A_{ij}=c\bar\eta_i\sum_g\alpha_{jg}\nu(s(g))\eta_{jg}R_i(j,g)
 \quad(i\ne j).
$$

Assume $A(\theta)$ is $R_0$ throughout $T$. This means that $u\ge0$, $Au\ge0$, and $u_i(Au)_i=0$ for every $i$ force $u=0$. Assume at one parameter the Brouwer degree of $z\mapsto A z^+-z^-$ at zero is nonzero, where $z^+,z^-$ are the nonnegative positive and negative parts. The degree then has the same nonzero value for all $\theta$, by homotopy along segments and uniform isolation on the unit sphere. These assumptions do not require invertibility of $A$ or positive inverse columns.

A coalition tuple chooses same-state marks $g_j$ for the members $j$ of a set $C$ with $|C|\ge2$. Everyone else waits. Write its *unconditional* absorbing contribution to recipient $i$ as a uniformly bounded term plus an increment $d_e$, where $e=(i,(g_j)_{j\in C})$. The increment is independent of the other players' waiting labels. Permit all $d_e\ge0$ for participants and all $d_e\le0$ for outsiders, at arbitrary magnitudes. Bounded opposite-signed contributions are included in the bounded terms. Select a finite list $\mathcal E$ of increments required to be large. For $u$ in the population simplex define their weights by

$$
 k_e(\alpha,u)=
 \begin{cases}
 \alpha_{ig_i}\displaystyle\prod_{j\in C\setminus\{i\}}u_j\alpha_{jg_j},&i\in C,\\
 \displaystyle\prod_{j\in C}u_j\alpha_{jg_j},&i\notin C.
 \end{cases}
$$

**Theorem.** Suppose that for every $\theta\in T$ and every simplex vector $u$ with $A(\theta)u\ge0$, some $e\in\mathcal E$ has $k_e(\alpha,u)>0$. There is a constant $L_0$ depending only on the fixed data, bounds and list such that whenever $|d_e|^{1/(|C|-1)}\ge L_0$ for every listed increment, the physical game has a stationary uniform Nash payoff. At least two players use positive attempt probabilities. Neither the state space, the waiting controls, nor the attempted exits have been replaced by external random signals.

## Continuous comparisons at zero hazard

Given $i$ and the prescribed rivals, let $P_i^0,J_i^0$ be the live kernel and centered unconditional absorbing contribution for always using $\beta_i$ to wait. Put $B_i=I-P_i^0$, $U_i=\operatorname{adj}(B_i)J_i^0$, and $\delta_i=\det B_i$. For each pure action at its state write $P_i^b,J_i^b$ for the corresponding live row and absorbing contribution. Define

$$
 \phi_{ig}=U_i(s(g))-P_i^g U_i-\delta_i J_i^g,\qquad
 F_i=\sum_g\alpha_{ig}\phi_{ig},\qquad
 \psi_{isw}=\delta_i J_i^w+P_i^w U_i-U_i(s)
 $$

for marks $g$ and waiting actions $w$ at $s$. These expressions are continuous even when $\delta_i=0$. The $\beta_i(s)$-mean of $\psi_{isw}$ is zero identically by $B_i\operatorname{adj}(B_i)=\delta_i I$. Define a continuous self-map $S(p,\theta)$ of the parameter simplexes as follows. At each wait simplex add $[\psi_{isw}]_+$ to each coordinate and normalize the resulting vector by its sum. At each mark simplex do the same with $[F_i-\phi_{ig}]_+$. At any fixed point every waiting score is nonpositive and all positively weighted waiting actions have score zero. Also $\phi_{ig}\ge F_i$ for every mark, with equality on its positive weights. Indeed each update uses scores of weighted mean zero. If the sum of the positive parts were positive, normalization at a fixed point would force every supported score to be strictly positive, contradicting its mean.

Write $r=\sum p_i<1/2$. Uniformly in $\theta$ and simplex direction $u=p/r$, the expansion in the cofactor proof gives

$$
               F(p,\theta)=r A(\theta)u - D(p,\theta)+O(r^2).
$$

The bounded error is independent of all exceptional increments. A participant's term in $D_i$ is $\delta_i\alpha_{ig_i}d_e$ times the exact probability of the other scheduled rival marks in its tuple and of no additional rival mark. An outsider contributes $-T_i(s)d_e$ times the exact rival-tuple probability, with $T_i=\sum_g\alpha_{ig}(e_{s(g)}^\top-P_i^g)\operatorname{adj}(B_i)=c\bar\eta_i\nu^\top+O(r)$. Thus all contributions to $D$ are nonnegative for small $r$, even on the boundary of the direction simplex: $T_i(s)>0$ uniformly and $\delta_i\ge0$ for every substochastic $P_i^0$ (pair its nonreal eigenvalues; every real eigenvalue is at most one). For each *fixed* physical table there is also $F=A p+O_{\rm table}(r^2)$ uniformly over $T$, since $\delta_i=O(r)$ and each coalition has at least two members.

## Boundary estimates and degree

The compact set of pairs $(\theta,u)$ with $A(\theta)u\ge0$ contains no population simplex vertex. Otherwise $A e_j\ge0$ and $A_{jj}=0$ would contradict $R_0$. Nonzero degree makes each such direction set nonempty: a preimage of a strictly positive target under the homogeneous map supplies a nonzero positive part with nonnegative matrix image. By compactness and the finite cover, there are $a,\epsilon>0$ such that whenever $A(\theta)u\ge-\epsilon\mathbf1$, one has $\sum_{j\ne i}u_j\ge a$ for every $i$ and $k_e(\alpha,u)\ge a$ for some listed $e$. Choose a fixed sufficiently small $\rho>0$. At any $r\le\rho$ with $F\ge0$, the one-sided expansion implies the above approximate cone inequalities and excludes every simplex vertex. Furthermore

$$
 \delta_i=c r\sum_{j\ne i}u_j\sum_g\alpha_{jg}\nu(s(g))\eta_{jg}+O(r^2)
 $$

is bounded below by a positive fixed multiple of $r$ in the approximate cone. On the radius $\rho$, the selected $e$ therefore supplies a contribution to $D_i$ of at least $c_1 |d_e|\rho^{|C|}$, since every additional rival's wait probability is at least $1-r$. The same estimate applies to an outsider by $T_i(s)\ge c_2>0$. At sufficiently large $L_0$ this exceeds $\rho\sup_{\theta,u}\|A(\theta)u\|_\infty+C\rho^2$, uniformly over listed entries. Thus **no** vector on this radius has $F\ge0$ for any parameter.

On a sufficiently small positive inner radius and throughout its punctured interior there are no zeros of the normal complementarity system $F\ge0$, $p_iF_i=0$. The radius can depend on the fixed table. Otherwise extract $r\to0$, $u\to u_*$ and $\theta\to\theta_*$. The fixed-table expansion divided by $r$ would give a complementary $u_*$ for $A(\theta_*)$, contradicting $R_0$. Choose such a radius $0<t<\rho$.

Embed $T$ in its affine hull and project onto it by $\pi$. For small-hazard normal coordinates $z$ set $p=z^+$ and consider

$$
 N_b(z,y)=
 \big(F(p,\pi y)-b\mathbf1+z-p,\quad y-S(p,\pi y)\big).
$$

Use the bounded open domain $\{z_i>-M,\ \sum_i z_i^+<\rho,\ \mathrm{dist}(y,T)<1\}$. Here $M>1+\sup_{r\le\rho,\theta}\|F\|_\infty$ for the fixed table. A zero has $y\in T$, $F_i\ge b$ with equality if $p_i>0$, and $z_i\ge-M+1$ for $b\ge0$. Thus none can reach any boundary along the homotopy from $b=0$ to $b>\sup F_i$. The last map has no zeros. The outer degree of $N_0$ is zero.

On the inner domain with $\sum_i z_i^+<t$, hold $b=0$ and homotope $S$ to a constant $\theta_0\in T$ by convex interpolation. No zero can occur on its boundary by the inner isolation just proved. Then freeze $\pi y$ at $\theta_0$ in $F$ by convex interpolation; throughout this second homotopy every zero must already have $y=\theta_0$. The product property gives inner degree equal to the degree of $F(z^+,\theta_0)+z-z^+$ at zero. Its first-order part $A(\theta_0)z^+-z^-$ has uniformly positive norm on the Euclidean unit sphere by $R_0$. The $O_{\rm table}(\|z\|^2)$ remainder therefore preserves its degree. The inner degree is nonzero. Excision yields a zero with $t<r<\rho$ for the original unshifted map and original simplex updates.

## Implementation at all histories

At the resulting zero at least two players have positive rates by the approximate cone exclusion. For each player $i$ a rival has a positive supported mark. Thus $P_i^0$ is transient: the irreducible all-wait kernel remains available with at least factor $1-r$, and the rival has positive solo success at its mark. Consequently $\delta_i>0$ and $U_i/\delta_i=V_i$ is the true terminal return from always waiting against the stationary rivals. The fixed-point scores give the Bellman inequalities for every pure waiting action. For all marked attempts, $\phi_{ig}\ge F_i\ge0$ gives the same upper comparison. If its assigned hazard is positive then $p_i>0$, $F_i=0$, and $\alpha_{ig}>0$, so its comparison is equality. This proves all required one-step comparisons in the original game.

The [controlled hitting proof](multistate-strategic-waiting.md) applies against every unilateral behavioral deviation. From any live start, adaptive waiting cannot uniformly avoid the state of a prescribed positive rival mark, because a stationary waiting policy trapping play outside it would contradict irreducibility. Any nonwait move has positive probability of immediate solo absorption if every rival waits. The finite-horizon hitting recursion therefore bounds the chance of absorption within a fixed number of stages below by a positive constant, uniformly over histories and deviations in this game. The stopped Bellman comparisons yield exact terminal Nash, and finite expected absorption time bounds average-payoff errors uniformly by $O(1/N)$ for this fixed profile. Honest equality and every unilateral upper bound hold from every state with one profile and one threshold for each tolerance. No universal existence claim follows from this degree test.

**Rate and duration.** At the constructed root define $L_* = \max_e (|d_e|k_e(\alpha,u))^{1/(|C_e|-1)}$ over all exceptional entries. After choosing the outer radius sufficiently small, $rL_*$ is between fixed positive constants. Indeed $F_i\ge0$ and bounded $A$ imply $\|D\|_\infty/r\le C$. There is also a fixed positive lower bound, since a sequence with $r\to0$, $D/r\to0$ and normalized complementary hazards would by compactness give a nonzero homogeneous complementary vector for a limiting $A(\theta)$. Equivalently the continuous complementarity residual of $Au$ has positive minimum over $T$ times the population simplex by $R_0$, and the $O(r)$ error can be made less than half that margin. In the approximate cone $\delta_i/r$ and every $T_i(s)$ are bounded above and below by uniform positive constants. Every favorable term of $D/r$ is consequently comparable in magnitude to $|d_e|r^{|C_e|-1} k_e(\alpha,u)$, including when its weight is zero. The terms have common nonnegative sign, giving $rL_*\asymp1$ by finiteness. The approximate cone gives each player a rival with $p_j\ge ar/(n-1)$, whose largest-weight mark has probability at least $p_j/|\mathcal G_j|$ at its state. The hitting argument therefore gives a common mean duration bound $C/r$ under all unilateral deviations. In particular $C'\max_e |d_e|^{1/(|C_e|-1)}$ bounds that mean duration across the family.

**A five-player example.** Take two live states. Give every player two waiting actions and an attempted exit at each state. The all-wait probability of the first successor may be $1/4+k/16$, with $k$ the number who use their first waiting action. All waiting kernels are irreducible and each waiting action changes the transition. Give each solo attempt at either state hazard $1/2$ and the same five-player singleton table $G$ constructed in the [one-state example](mandatory-coalition-receipt.md). Its upper left four-by-four block gives 4 to the quitter's partner and $-1$ to each nonpartner, the fifth solo gives every original player $-1$, and the new player's row against the four original solos is $(-1,4,4,4)$. The diagonal is zero. As proved there, $G$ is $R_0$ of degree one, all four original shares must be positive whenever $Gv\ge0$ for simplex $v$, and the fifth coordinate of $Gv$ is strictly positive there. The inverse columns for original recipients each have a negative fifth entry.

Here $A(\theta)$ is $G$ multiplied by positive diagonal matrices on the left and right. They preserve complementarity (rescale nonnegative inputs by the right matrix); continuous positive diagonal scaling preserves the degree. Every choice of a positive-weight mark for each of the first four players has some pair in the same state. Let each such possible exact pair absorb with probability one and pay a large positive prize to one of its members. These large entries cover the entire required parameter-direction graph, even though the four players can choose their exit states and waiting controls. Give all other multiple attempts uniformly bounded contributions and fixed transitions. At the constructed root each of the first four players has positive total hazard, by its uniform coordinate lower bound on the compact cone graph and then on a sufficiently small approximate cone. The fifth player's centered cofactor $F_5/r=(A(\theta)u)_5+O(r)$ is strictly positive there, since there is no exceptional prize in its own row. Consequently $p_5=0$ exactly. Its waiting actions are themselves optimized and all its unilateral attempted exits satisfy strict Bellman inequalities. The example shows how the degree test can select a genuine inactive actor in a controlled multistate game.

The proof extends the [one-state degree argument](mandatory-coalition-receipt.md). The new parameter normal coordinates and use of cofactor scores through singular price systems matter when waiting controls and chosen attempt states form parts of the equilibrium itself. This is a paper result; no computations or proof jobs were run.
