# A positive-index spurious equilibrium when no safe square is available

The [eight-player example](positive-index-composite-exit-obstruction.md) has an isolated positive-index bad equilibrium for the [robust ratio selector](robust-ratio-hazard-alternative.md), with a positive share of genuine composite absorption. Its two distinct pairs of marking players also permit a safe public XOR lottery, by choosing one player from each pair. The present example removes this feature with only two marking players. One has a complementarity between the marks, the other a substitution effect, both induced by the physical receipts at actual original-player exits.

## Physical table

Use the [four-original, two-donor game](robust-exit-rate-scale-obstruction.md). The matrix $A$ has zero diagonal, 4 on the two partner pairs and $-1$ elsewhere. If originals $S\ne\varnothing$ quit, each receives zero upon quitting and $\sum_{j\in S}A_{ij}$ upon waiting. On that same event, donor $X$ receives $-a\mathbf1_{X\text{ marks}}$, and donor $Y$ receives $k\mathbf1_{X\text{ marks}}+b\mathbf1_{Y\text{ marks}}$, with fixed $k,b>0$ and small $a\in(0,1)$. If all originals wait and both donors mark, all originals receive $-1$, both donors receive zero, and absorption is certain. If all originals wait and at most one donor marks, play stays live. A donor's current flow is always $-1$. An original's current flow is $-1$ on safe cells and zero otherwise.

The physical minmax values are zero for originals (quit for the lower bound, face all-wait for the upper bound) and $-1$ for both donors (all rewards are at least $-1$, and all waiting rivals preclude their absorption). The only safe actions form the three-cell L with all originals waiting and donor tuple $00,10,01$. It contains **no safe square**, at any baseline. The four original single quits and the double mark are minimal exits. A pure uniform equilibrium exists: nonpartners 1 and 3 quit and the other originals wait, $X$ waits and $Y$ marks. This last choice earns $Y$ its strictly best receipt $b$ and $X$ its best receipt zero. Original payoffs are those of the original table and both original quitters face another certain quitter.

## Exact robust equilibria and the physical error

Let $t=\lambda^2$, $\alpha=\beta=\lambda^3$. Let $p_i=\lambda^2u_i$ be original quit probabilities, $s_X=\lambda v$, $s_Y=\lambda w$ the marking probabilities, $H=1-\prod_i(1-p_i)$, $q=s_Xs_Y$, and $K=H/\lambda^2$. Extend $K$ polynomially to $\lambda=0$, giving $K=\sum_i u_i$. Put $P_i=\prod_{j\ne i}(1-p_j)$ and $P_{ij}=\prod_{l\notin\{i,j\}}(1-p_l)$, with original indices exclusively. As in the preceding examples the original residuals, scaled by $1/\lambda^2$, are

$$ F_i=(Au)_i-vwP_i-\max_{j\text{ nonpartner of }i}(1-p_j)(1-qP_{ij}). $$

Their zeros give exact robust price zero to originals, when all $p_i=O(\lambda^2)$ and both marks are $O(\lambda)$. The stated nonpartner tests bind; partner wait tests can cost only $O(t\lambda^2)$, mark tests cost $O(t\lambda)$ and the true-flow decrement costs at most $\alpha=o(t)$. Comparison of a quit row (all zero scores) with a wait row gives the local orientation: positive $F_i$ favors reducing $p_i$.

For a donor, assume first that the true-flow column uniquely binds on its own prescribed mixture. Against waiting, the pure-wait ratio in that column is $W_X=-2\alpha/(H+2\alpha)$ for $X$, and $W_Y=(kHs_X-2\alpha)/(H+2\alpha)$ for $Y$. Pure marking raises the hazard by $(1-H)$ times the mate's mark probability. Its own physical numerator changes by $-aH$ for $X$ and by $bH$ for $Y$. Thus exact indifference at that column, oriented positively for a preference to reduce one's own marking probability, reads

$$
 F_X=\frac{aK(K+2\lambda)}{2(1-H)}-w=0,\qquad
 F_Y=(1-H)v(kKv-2)-bK(K+2\lambda)=0 .
$$

On the symmetric subspace $u_i=u$, the limits of the three equations are

$$ 2u=1+vw,\qquad w=a(4u)^2/2,\qquad k(4u)v^2-2v-b(4u)^2=0. $$

At $a=\lambda=0$ there is a solution $u=1/2,w=0$ and

$$ v_0=\frac{1+\sqrt{1+8kb}}{2k}>0. $$

The derivative of the last left-minus-right expression in $v$ equals $4kv_0-2>0$. Together with the second equation for $w$ and the first for $u$, this gives an invertible symmetric Jacobian. The symmetric equations are smooth through $\lambda=0$ since the two nonpartner tests agree identically there. The implicit function theorem supplies a continuous smooth branch. For small fixed $a>0$ first, then $\lambda\downarrow0$, all six probabilities are strictly inside their simplexes; the limit of $w$ is strictly positive by its equation.

At this root $W_X/\lambda$ and $W_Y/\lambda$ are bounded. For either donor, the base score less the added true flow changes by the amount $\alpha(1+W_d)$, which is asymptotic to $\alpha$; that is, adding the true flow lowers the centered base score by this amount. For an original override, holding donor probabilities fixed, the coefficient of the physical $\Delta H$ in the base score on the actual donor mixture is

$$ -a s_X-W_X(1-q)\quad\text{for }X,\qquad
       k s_X+b s_Y-W_Y(1-q)\quad\text{for }Y. $$

After dividing by $\lambda$, the first approaches $2/K-av>0$ for small fixed $a$ and the second approaches $2/K+bw>0$, with $K,u,v,w$ evaluated at the limiting branch. Original quit overrides therefore only improve these scores; wait overrides decrease $H$ by at most $t\max_i p_i$, and cost $O(\lambda^5)$. A rival donor override changes its mark probability by at most $t$. Per unit change, the physical hazard term contributes $O(|W_d|\max(s_X,s_Y))=O(\lambda^2)$ and the physical numerator term at most $kH=O(\lambda^2)$. Thus the worst possible donor-override loss is $O(\lambda^4)=o(\alpha)$. These inequalities prove that on each donor's prescribed mixture the flow column is strictly worst. Both own rows attain its ratio price by indifference, proving that no mixed response improves the minimum. The physical equilibrium table and all these exact auxiliary equilibria coexist in a single finite game once $a$ is fixed.

Honest total absorption hazard $h=H+(1-H)q$ satisfies $h/\lambda^2\to K+vw>0$. Both double marks and each original singleton therefore retain positive limiting honest shares. For an original, the actual pure-wait terminal contribution $F_i^{\rm wait}=t\max_j(1-p_j)(1-qP_{ij})$ is asymptotic to $t$. Suppressing one's own quit forever against these stationary profiles gains $F_i^{\rm wait}p_i/(h h_{-i})$, bounded away from zero since $p_i/\lambda^2\to u>0$ and $h_{-i}$, the hazard when $i$ waits, is at most $h$. For fixed $\lambda$ both profiles absorb in bounded mean time, so this terminal difference equals the limit of the finite-horizon Cesàro differences.

## Local index with six independent coordinates

At $a=\lambda=0$ the full scaled residual is

$$ (Au-(1+vw)\mathbf1,\;-w,\;kKv^2-2v-bK^2),\qquad K=\sum_i u_i. $$

Order variables $(u_1,\ldots,u_4,v,w)$ and rows $(F_1,\ldots,F_4,F_X,F_Y)$. Expand the Jacobian determinant at $(u,v,w)=(\tfrac12\mathbf1,v_0,0)$ in the $F_X$ row, whose only entry is $-1$ in column 6. Its cofactor has sign $(-1)^{5+6}=-1$. The remaining determinant is $\det(A)(4kv_0-2)>0$. Indeed $A$ has eigenvalues $2,6,-4,-4$. The full Jacobian is invertible with positive determinant.

For small $a,\lambda$, the smooth parts converge in $C^1$ locally and the only nonsmooth terms, maxima of the nonpartner tests, differ from constant 1 by $O(\lambda^2)$ in Lipschitz seminorm on compact neighborhoods. Thus locally the actual residual is its limiting invertible linearization plus an error of Lipschitz constant less than the reciprocal norm of the inverse. This ensures local injectivity. The homotopy onto the linearization about the actual root has no boundary zero on a small interior ball and yields local degree $+1$.

This degree is the robust best-response fixed-point index by [the local construction](positive-index-composite-exit-obstruction.md). Strict preference of the true-flow column on the tested donor mixture persists in an open neighborhood when evaluated at that column's ratio on the actual mixture. There a linear-fractional derivative has sign opposite the corresponding donor residual. The incumbent is optimal at zero residual by the tying column and strict improvement in the indicated direction at nonzero residual. The concavity of the centered response objective puts the entire optimal set on that side. A continuous penalized-response realization of the correspondence gives the same local index by coordinatewise sign homotopy.

A positive-index requirement and the absence of any safe endogenous public-bit square can therefore both hold on this bad branch. The physical game admits the listed equilibrium at another profile. An independent reader reconstructed the coefficient signs, determinant, and absence of a safe square. No computer search or Lean build was used.
