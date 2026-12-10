# Large coalition rewards at the boundary of a small hazard region

Consider an ordinary finite quitting game with at least two players. Normalize each player's own solo reward to zero. Denote by $A_{ij}=r_i(\{j\})$ the singleton matrix and by $r_i(S)$ the absorbing reward when exactly the nonempty set $S$ quits. The live-stage rewards are arbitrary. For $x\in\mathbb R^n$ set $x^+=\max(x,0)$ and $x^-=\max(-x,0)$ coordinatewise. Assume the homogeneous map $x\mapsto Ax^+-x^-$ has only zero as a zero and has nonzero Brouwer degree $d(A)$ there. The first assumption is the $R_0$ property. Put

$$
D_A=\{u\in\mathbb R^n:u\ge0,\ \textstyle\sum_j u_j=1,\ Au\ge0\}.
$$

This set is nonempty, since nonzero degree and homogeneity give a preimage of the all-ones vector, and the positive part of such a preimage can be normalized into $D_A$. No simplex vertex belongs to it. Indeed $Ae_j\ge0$ and $A_{jj}=0$ would give a nonzero homogeneous complementarity solution.

**Theorem.** Fix a finite list $\mathcal L$ of entries $(i,S)$ with $|S|\ge2$. For every $u\in D_A$, require that some entry on the list satisfies

$$
u_j>0\quad\hbox{for every }j\in S\setminus\{i\}.
$$

If $i\notin S$ this tests every member of $S$. Fix an upper bound $M$ on positive multi-quitter rewards to outsiders and on the magnitudes of negative multi-quitter rewards to participants. There is a number $L$, depending only on $A,M$ and the list, with the following consequence. If every listed participant receives at least $L$ and every listed outsider at most $-L$, the game admits a stationary uniform Nash payoff. At least two players have positive hazards. Every other positive participant reward and negative outsider reward can be arbitrary. This yields the uniform initial-state and deviation requirements in FC #7957 for this subclass.

The covering hypothesis reduces to finitely many linear programs. Enumerate candidate supports of a nonzero $u\ge0$ satisfying $Au\ge0$. For each support realized in $D_A$, some listed rivals must be a subset of that support. Strict support can be tested by maximizing a common lower bound on its entries.

## Exact one-stage comparisons

At a product $p$ of stationary quitting probabilities, let $h_i$ be the probability of at least one rival quit. For a precise rival coalition $T$ write $\pi_i(T)$ for its current probability. Write $C_i=\sum_{T\ne\varnothing}\pi_i(T)r_i(T)$ for the unconditional contribution of rival stops if $i$ waits, and $Q_i=\sum_T\pi_i(T)r_i(T\cup\{i\})$ for its immediate quit reward. The polynomial

$$
F_i(p)=C_i(p)-h_i(p)Q_i(p)
$$

compares continuing against stationary rivals with quitting now. When $h_i>0$ the sign of $F_i$ is the sign of $C_i/h_i-Q_i$. The upper-bound estimates to follow use only the signs of coalition rewards that can increase $F_i$.

Let $r=\sum p_i<1$ and $u=p/r$ if $r>0$. Ignoring the negative outsider and positive participant contributions gives, for a finite constant $K=K(A,M,n)$,

$$
F_i(p)\le r(Au)_i+K r^2 .
\tag{1}
$$

In fact the total absolute discrepancy between $\sum_{j\ne i}\pi_i(\{j\})r_i(\{j\})$ and $(Ap)_i$ is at most $\max_{ij}|A_{ij}|r^2$. The probability of multiple rival quits is at most $r^2/2$ by the expected pair count. Negative participant rewards have absolute expected contribution at most $M h_i^2\le M r^2$ to $-h_iQ_i$, since the player's solo reward is zero. These estimates also show that, for every *one* listed entry, its full signed contribution may be retained in the right-hand side of (1) if that contribution is nonpositive.

By compactness choose $\kappa>0$ and $\delta>0$ such that for any simplex point with $Au\ge-\delta\mathbf 1$, some listed pair has $u_j\ge\kappa$ for every $j\in S\setminus\{i\}$, and no such point is a simplex vertex. Otherwise a sequence with tolerances decreasing to zero converges into $D_A$ violating its finite open cover or its vertex exclusion. Fix $0<\rho<1/2$ so small that $K\rho<\delta$. On $\sum p_i=\rho$, any $F(p)\ge0$ would imply $Au\ge-\delta\mathbf 1$. Choose its covered entry. If $i\notin S$, the favorable negative outsider reward contributes at most

$$
-L\,\pi_i(S)\ \le\ -L (\kappa\rho)^{|S|}(1-\rho)^n .
$$

If $i\in S$, the favorable positive participant reward contributes at most

$$
-L h_i\pi_i(S\setminus\{i\})\ \le\ -L(\kappa\rho)^{|S|}(1-\rho)^n .
$$

For the last factor use any member of the nonempty set $S\setminus\{i\}$ to bound $h_i\ge\kappa\rho$. These estimates use exact rival coalition probabilities, multiplied by $h_i$ in the participant case. Choose $L$ so large that, for each listed size, the magnitude displayed exceeds $\rho\max|A_{ij}|+K\rho^2$. The retained term in (1) now gives $F_i(p)<0$. Thus there is no $p$ on this entire boundary with $F(p)\ge0$.

## Degree on the bounded region

Use coordinatewise projection $\Pi$ to the cube $[0,1]^n$. For $s\ge0$ set

$$
N_s(z)=F(\Pi z)-s\mathbf 1+z-\Pi z .
$$

At a zero with $r=\sum_j(\Pi z)_j\le\rho$, all physical coordinates are strictly below one. They therefore satisfy $F_i(\Pi z)\ge s$, with equality wherever $(\Pi z)_i>0$. Conversely these conditions specify a zero by taking $z_i=(\Pi z)_i-[F_i(\Pi z)-s]$. At no homotopy parameter can there be a zero on $r=\rho$, by the boundary calculation. Choose $s_*>\max_{p,i}|F_i(p)|$ on the cube. There are no zeros with $r\le\rho$ at $s=s_*$. Throughout $s\in[0,s_*]$ all potential zeros in $r\le\rho$ have $|z_i|<D$ for any $D>2+2s_*$. Thus on the bounded open set $\{z:\sum (\Pi z)_i<\rho,\ |z_i|<D\ (\forall i)\}$ the degree of $N_0$ is zero.

For the particular finite table under consideration, $F(p)=Ap+O_{\rm table}(\|p\|^2)$ near zero. Both signs and all sizes are allowed in this Taylor estimate because *this* table is now fixed. Hence $N_0(z)=Az^+-z^-+O_{\rm table}(\|z\|^2)$ near zero. On the unit sphere the homogeneous part is bounded away from zero by $R_0$. It follows by a straight-line homotopy on a sufficiently small sphere that the origin is an isolated zero of local degree $d(A)\ne0$. Excision and the zero degree of the full region force another zero there. It has $r>0$, since $\Pi z=0$ and $N_0(z)=0$ imply $z=0$. Inequality (1) at this zero implies $Au\ge-K\rho\mathbf1$. The vertex exclusion proves that there are at least two active players.

Every deviator therefore faces a fixed strictly positive rival hazard. A pure planned date of quitting against stationary rivals has expected terminal value interpolating between $Q_i$ and $C_i/h_i$. A behavioral deviation induces a distribution on these planned dates, with permanent waiting allowed. An active player's two choices are indifferent, and an inactive player's waiting value is at least its quitting value, by $N_0=0$. This proves exact terminal Nash. Alternatively one can iterate the same one-stage comparisons. The rival absorption time has bounded expectation uniformly in the strategy of each deviator. Since the table and live rewards are bounded in this fixed game, the expected $N$-stage averages differ from the terminal comparisons by $O(1/N)$ uniformly in all deviations. Absorbing initial states give their fixed rewards. This proves the theorem including the horizon requirement.

## Signed rewards growing at different rates

Consider a sequence of games with the same singleton matrix. For each $|S|\ge2$ put $D_{iS}=r_i(S)$ for an outsider $i\notin S$ and $D_{iS}=-r_i(S)$ for a participant $i\in S$. Let a superscript $+$ or $-$ indicate the nonnegative positive or negative part. The conclusion for all sufficiently large indices continues to hold if there are radii $\rho\downarrow0$ such that

$$
\max_{i,S} (D_{iS})^+\rho^{|S|-1}\to0,
\qquad
\min_{(i,S)\in\mathcal L}(D_{iS})^-\rho^{|S|-1}\to\infty .
$$

Indeed at $r\le\rho$ the one-sided error divided by $r$ is bounded by $\max|A_{ij}|\rho$ plus the sum of the positive entries in the first display, weighted by fixed finite coefficients. For outsiders use $\pi_i(S)\le r^{|S|}$. For participants use $h_i\pi_i(S\setminus\{i\})\le r^{|S|}$. Thus $F(p)\ge0$ still forces $Au\ge-o(1)\mathbf1$ uniformly throughout $0<r\le\rho$. At $r=\rho$ the negative entry identified by the cover decreases $F_i/r$ by a quantity tending to infinity. All steps of the degree proof still apply separately to each table. No limiting strategy or exchange of horizon limits is involved.

## A five-player example outside positive-inverse matrices

Take the four-player singleton matrix $A_0$ giving zero to the quitter, four to its partner (pairs $12,34$), and minus one to the two outsiders. Its inverse $C$ has entries $1/24$ on the diagonal, $7/24$ for partners and $1/12$ for outsiders. The eigenvalues of $A_0$ are $2,6,-4,-4$, so $\det A_0>0$. Define

$$
A=\begin{pmatrix}A_0&-\mathbf1\\ w^\top&0\end{pmatrix},
\qquad w=(-1,4,4,4)^\top .
$$

All entries of $w^\top C$ are strictly positive by the displayed values of $C$. Write $(x,t)$ for the nonnegative old and new hazard shares. Feasibility $A(x,t)\ge0$ gives $y=A_0 x\ge t\mathbf1\ge0$. If these shares sum to one then $y\ne0$ and $x=Cy>0$ in all four original coordinates. Also $w^\top x>0$. Complementarity would force $t=0$ and each of the four top slacks zero, contrary to $y\ne0$. This proves $R_0$ and that every original player is mandatory throughout $D_A$.

For a target with first four coordinates one and last coordinate zero, the normal-map preimage satisfies $A_0x\ge(1+t)\mathbf1$. Thus $x>0$, $w^\top x>0$, and complementarity forces $t=0$ and $A_0 x=\mathbf1$. The preimage is unique, with four strictly positive normal coordinates and the fifth strictly negative. The determinant on this orthant is $\det A_0>0$, so $d(A)=1$. Nevertheless the final row of $A^{-1}$ has strictly negative entries in all four original columns: solving $A_0 x-t\mathbf1=b$, $w^\top x=d$ gives $t=(d-w^\top C b)/(w^\top C\mathbf1)$. In particular even the column for recipient 1 fails inverse positivity. Nor can the new player be deleted as strictly happy with every other solo, since player 1's solo gives it $-1$.

For instance prescribe an arbitrarily large positive reward to player 1 when precisely players 1 and 2 quit. With harmful signs bounded as above, the theorem gives stationary equilibrium for every sufficiently large value. It also works for a large negative reward to player 5 on that same coalition, since both 1 and 2 are mandatory. All four original actors mix: every coordinate strictly positive throughout $D_A$ stays positive on $\{u\in\Delta:Au\ge-\delta\mathbf1\}$ for small enough $\delta$, by compactness. The same observation gives full mixing for strictly inverse-positive matrices. The theorem allows arbitrary other favorable receipts and arbitrary live rewards. An independent reader reconstructed the degree homotopy, signed multiscale test, example and horizon transfer. No numerical experiment or Lean verification was used. A bounded table for which the small-hazard sphere still admits a point with all $F_i\ge0$ is left unresolved by this argument.

## Local branches for a single growing reward

Fix one entry $(i,S)$ with $|S|=k+1\ge2$. Give it value $L$ if $i\in S$ and $-L$ otherwise, for $L\to\infty$. Keep the singleton matrix fixed. All other coalition rewards stay in a fixed bounded interval. Put $\delta=L^{-1/k}$ and define the nonnegative homogeneous polynomial of degree $k+1$

$$
b(z)=
\begin{cases}
 (\sum_{j\ne i}z_j)\prod_{j\in S\setminus\{i\}}z_j,&i\in S,\\
 \prod_{j\in S}z_j,&i\notin S .
\end{cases}
$$

Suppose $y\ge0$ solves the linear complementarity problem

$$
Ay-e_i\ge0,\qquad y_j(Ay-e_i)_j=0\quad(1\le j\le n).
$$

Write $I=\{j:y_j>0\}$. Assume $b(y)>0$, $A_{II}$ is nonsingular, and the slack is strictly positive at all $j\notin I$. These conditions at one solution suffice. For all large $L$ there is a stationary uniform Nash equilibrium with exactly this support and hazards

$$
p=L^{-1/k}\big[b(y)^{-1/k}y+o(1)\big].
$$

For fixed other rewards the resulting branch is real analytic in $\delta$ near zero after removing the factor $L^{-1/k}$. This assertion requires no $R_0$ or global degree condition. To prove the formula, expand the exact rival products, uniformly in $C^1$ on bounded sets of $z$, to obtain

$$
F(\delta z)/\delta=Az-e_i b(z)+O(\delta).
$$

For an outsider the exceptional factor is the probability of that exact rival coalition. For a participant it is the probability of the exact rival coalition $S\setminus\{i\}$ multiplied by the total rival hazard. These polynomials give the displayed leading term and derivative control. All other coefficients are bounded. With them fixed the expression extends as a polynomial in $\delta,z$ to $\delta=0$.

Since $A_{II}y_I=(e_i)_I$ and $y_I\ne0$, one has $i\in I$. Since $A_{ii}=0$ one also has $|I|\ge2$. Set $c=b(y)^{-1/k}$ and $z^*=cy$. Then $b(z^*)=c$. The limiting system vanishes on the active coordinates and has strictly positive slack on all others. Hold the latter hazards zero. The derivative determinant on active coordinates at $z^*$ is

$$
\det[A_{II}-(e_i)_I D_I b(z^*)]
=\det A_{II}[1-D_I b(z^*)y_I]
=-k\det A_{II}.
$$

Euler's identity gives $D_I b(cy)y_I=(k+1)b(cy)/c=k+1$, since all other coordinates of $y$ are zero. The implicit function theorem gives positive active coordinates and the strict inactive slacks persist. Bounded other rewards can vary with $L$: their vectors belong to a compact box and can be included as independent parameters. At $\delta=0$ the limiting point and derivative are independent of these parameters. A finite cover of the box by implicit-function neighborhoods yields uniform continuation and local uniqueness near $z^*$. Every deviator faces a positive rival hazard at each fixed $L$, so the horizon argument above applies even when its threshold grows with $L$.

**Converse for nondegenerate solutions.** Suppose $A$ is $R_0$ and every solution to the displayed linear complementarity problem has strictly positive inactive slacks and nonsingular active submatrix. They can then be listed by finitely many supports, each giving at most one solution. Every sequence of nonzero stationary complementarity roots with $L\to\infty$ and $p\to0$ passes, along a subsequence, through one of the preceding local branches. Thus the existence of such a sequence is equivalent to existence of a listed solution with $b(y)>0$. The criterion concerns nonzero hazards. The all-wait profile can be tested directly against the physical live rewards.

Indeed let $r=\sum_jp_j$, $\theta=p/r$ and $\lambda=Lw(p)/r$, where $w(p)=\pi_i(S)$ for the outsider and $w(p)=h_i\pi_i(S\setminus\{i\})$ for the participant. Thus $\lambda\ge0$ and exactly

$$
F(p)/r=A\theta-\lambda e_i+O(r).
$$

The bounded constant in the remainder is independent of the exceptional receipt. Since eventually no hazard equals one, nonnegativity of $F_i(p)$ bounds $\lambda$ above. Extract limits $\theta\to\theta_*$ and $\lambda\to\lambda_*$. Complementarity gives $A\theta_*-\lambda_* e_i\ge0$ and zero products with $\theta_*$. The case $\lambda_*=0$ violates $R_0$ since $\theta_*$ is a simplex point. Hence $y=\theta_*/\lambda_*$ is a listed solution. Strict slack at every coordinate outside its support forces $p_j=0$ exactly there for all sufficiently large indices of the subsequence. Within the support the limiting normalized hazards are positive. A missing rival in $S\setminus\{i\}$ would give $w(p)=0$, contradicting $\lambda_*>0$. Hence $b(\theta_*)>0$, and $w(p)/r^{k+1}\to b(\theta_*)$. It follows that $Lr^k\to\lambda_*/b(\theta_*)$ and $p/\delta\to b(y)^{-1/k}y$. Local uniqueness on this support identifies the branch.

**A degree-zero example.** Use the four-player $A_0$ above, append two players, and take the singleton matrix

$$
\widetilde A=
\begin{pmatrix}
 A_0&0_{4\times2}\\
 \mathbf1_{2\times4}&D
\end{pmatrix},
\qquad
D=\begin{pmatrix}0&-1\\-1&0\end{pmatrix}.
$$

Both diagonal blocks are $R_0$. For $A_0$ this follows from its strictly positive inverse: if $A_0x\ge0$ for $x\ge0$, a nonzero $x$ has all coordinates positive and cannot be complementary unless $A_0x=0$. For $D$, no nonzero nonnegative $x$ satisfies $Dx\ge0$. Scaling the lower left block to zero preserves $R_0$: homogeneous complementarity in the first four variables forces them to vanish and leaves the last two subject to $D$. The normal map of $D$ has degree zero because its image misses the positive orthant. The product property and homotopy invariance give $d(\widetilde A)=0$. Yet $y=(A_0^{-1}e_1,0,0)$ is a strictly complementary regular solution to the target $e_1$, since its first four entries are positive and both extra slacks equal their positive sum. A large positive reward to player 1 on precisely $\{1,2\}$ satisfies $b(y)>0$. The local criterion supplies a four-active-player physical branch with hazards of order $1/L$ despite zero global degree.
