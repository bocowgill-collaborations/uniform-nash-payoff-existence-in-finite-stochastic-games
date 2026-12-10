# An isolated positive-index price error with genuine composite exits

This strengthens the [six-player construction](robust-exit-rate-scale-obstruction.md) for the common rate $t$. The selector is the independent robust ratio game [defined here](robust-ratio-hazard-alternative.md). In the new example its bad interior equilibrium is isolated, has positive local degree, and has no payoff-indifferent donor whose marginal can be moved freely. The parameters of the auxiliary tests are fixed independently of the product.

## Game

Use the four original binary players and partner matrix $A$ of the six-player example, with the same true rewards whenever an original quits. Add four binary marking players in two disjoint pairs. If all originals wait and one or both pairs have both members marking, absorb with receipt $-1$ for every original and zero for all marking players. Otherwise such a cell is live. When at least one original quits, a marking player receives $-a$ if it marked and zero if it waited, where the physical parameter $a>0$ will be small. Its current flow is $-1$ on every cell. Original players' current flows are $-1$ on safe cells and zero on absorbing cells. The true minmax values are zero for originals as before, and $-1$ for marking players. Indeed all payoffs to a marking player are at least $-1$ when $a\le1$, while perpetual waiting by all its rivals holds it to $-1$ regardless of its actions.

Put $t=\lambda^2$, $\alpha=\beta=\lambda^3$ and write $p_i$ for original quit probabilities and $s_d$ for mark probabilities. Write $H=1-\prod_i(1-p_i)$ and $q=1-\prod_{\{d,e\}}(1-s_ds_e)$ over the two mark pairs. For an original, set $P_i=\prod_{k\ne i}(1-p_k)$ and $P_{ij}=\prod_{k\notin\{i,j\}}(1-p_k)$, where here and below product subscripts refer to original players only. The equation

$$ (Ap)_i-qP_i=tD_i,\qquad D_i=\max_{j\text{ nonpartner of }i}(1-p_j)(1-qP_{ij}) $$

ensures an optimal response with price zero as in the six-player calculation: a nonpartner quitting test makes both centered rows zero. Nearby $p=O(\lambda^2)$, $s=O(\lambda)$, so all positive-partner quit tests improve, partner wait tests can cost only $O(t\lambda^2)$, donor tests cost $O(t\lambda)$, and the true current-flow inclusion costs at most $\alpha=o(t)$.

For marking player $d$ write $e$ for its partner and $\rho=s_fs_g$ for the other pair's marking probability. Its pure waiting hazard is $L=H+(1-H)\rho$. Its pure marking hazard exceeds this by $\Delta h=(1-H)(1-\rho)s_e$. If the base column with the additional true flow binds, its waiting ratio is

$$W_d=\frac{-2\alpha}{L+2\alpha}.$$

The pure marking row then ties the waiting row exactly when

$$s_e=\frac{aH(L+2\alpha)}{2\alpha(1-H)(1-\rho)}.$$

Indeed the marking row's unconditional true terminal numerator decreases by $aH$ and its extra centered hazard contribution is $-W_d\Delta h$.

## A solution of the exact equations

On the symmetric subspace set all $p_i=\lambda^2u$ and all $s_d=\lambda z$. Set $\widehat H=H/\lambda^2$ and $\widehat q=q/\lambda^2$, polynomial functions of $(u,z,\lambda)$ with limits $4u$ and $2z^2$. After division the original equation reads

$$ 2u-\widehat q(1-\lambda^2u)^3=(1-\lambda^2u)(1-q(1-\lambda^2u)^2). $$

The donor equation after division by $\lambda$ is

$$ z=\frac{a\widehat H(\widehat H+(1-H)z^2+2\lambda)}{2(1-H)(1-\lambda^2z^2)}. $$

The limits at $\lambda=0$ are $2u=1+2z^2$ and $z=a(4u)(4u+z^2)/2$. At $\lambda=a=0$ the solution is $(1/2,0)$, and the derivative in $(u,z)$ of the left-minus-right equations is invertible. The implicit function theorem gives a unique nearby smooth branch with $u\to1/2$ and $z/a\to2$ as $(a,\lambda)\to(0,0)$ with $a>0$. The second equation itself gives strict positivity. From now on first fix a sufficiently small $a>0$, then take $\lambda\downarrow0$. In particular $z$ tends to a positive constant and the payoffs constitute a single fixed physical game.

It remains to verify that the true-flow column binds for each donor. This check needs to hold on its prescribed mixture. At price $W_d<0$, $|W_d|/\lambda$ is bounded above and below by positive constants for small $a,\lambda$. Changing one original's quit probability affects the base physical score by

$$ [\,-a s_d-W_d(1-q)\,] \,\Delta H. $$

The coefficient is strictly positive for small $a,\lambda$, since $a s_d/\lambda=O(a^2)$ and $1-q\to1$. A forced quit only improves it. A forced wait perturbation decreases $H$ by at most $t\max_i p_i=O(\lambda^4)$, for a score loss $O(\lambda^5)$. Changing a rival donor affects only the composite hazard; a reduction can cost at most $|W_d|t\max_{\{f,g\}}s_fs_g=O(\lambda^5)$. The true-flow column decreases the base score by $\alpha(1+W_d)$, of order $\lambda^3$. Hence it is the unique worst column at the prescribed mixture. Since both rows obtain zero centered score at that column, no own mixture raises the minimum. This proves the simultaneous robust equilibrium claim. The honest hazard satisfies $h=H+(1-H)q=\Theta(\lambda^2)$, and each of the two distinct minimal composite exits has a limiting positive share in honest absorption. For each original the honest waiting score is exactly $tD_i$, its price is zero, and the physical gain of never quitting is $tD_i p_i/(h h_{-i})$, bounded away from zero. Here $h_{-i}$ is the hazard conditional on that original waiting. Original nonpartners 1 and 3 quitting immediately and everyone else waiting is nevertheless a pure uniform equilibrium.

## Local degree

Use eight physical coordinates $p_i=\lambda^2 u_i$, $s_d=\lambda z_d$. In an interior neighborhood of the symmetric solution, local equilibrium is equivalent to a square system. Its original residuals are the least centered wait numerators divided by $\lambda^2$, as above. This orientation is positive when the player would decrease its quit probability: each column's ratio at own mixing probability $p_i$ is its pure-wait numerator times $(1-p_i)$ divided by a positive affine denominator with strictly positive pure-quit denominator. Columns with positive numerator strictly decrease as $p_i$ increases, and those with negative numerator strictly increase. The minimum follows the same comparison in a neighborhood with fixed sign.

For donors, the true-flow column remains uniquely worst on the prescribed mixture in an open neighborhood by strictness. At other prices use its actual ratio at that mixture; continuity preserves strictness. As a function of one's mixing probability, this linear-fractional column has derivative with sign that of $-aH-W_d\Delta h$ computed using the pure-wait ratio $W_d$, independently of one's own mixing probability. Negative derivative favors decreasing the mark probability. Hence the oriented donor residual can be taken as the right-hand side of its displayed mixed equation minus $s_e$, then divided by $\lambda$. It has the sign of a local incentive to reduce marking. In particular these are physical simplex coordinates with the usual fixed-point residual orientation. Projection of the coordinates minus a small positive multiple of these continuous residuals gives a local continuous fixed-point map, pointing in the improving direction in each nonzero coordinate.

At $(a,\lambda)=(0,0)$ the scaled residual on a neighborhood of $(u,z)=(\tfrac12\mathbf1,0)$ becomes

$$ \left(Au-\big[1+z_1z_2+z_3z_4\big]\mathbf1,\quad -\Pi z\right), $$

where $\Pi$ interchanges partners. Its derivative $J=\operatorname{diag}(A,-\Pi)$ is invertible and has positive determinant: $A$ has eigenvalues $2,6,-4,-4$, and two transpositions give $\det(-\Pi)=1$. This nonsingular derivative controls the actual residual even though the two nonpartner indicators tie. Indeed every $D_i$ is the maximum of two smooth functions whose derivatives in the scaled coordinates are $O(\lambda^2)$ on a fixed bounded neighborhood. All other formulae, including $H/\lambda^2$ and $q/\lambda^2$, extend smoothly to $\lambda=0$ there. For any sufficiently small fixed neighborhood, and small $(a,\lambda)$, the Lipschitz constant of the residual minus $J$ times the coordinates can therefore be made less than $1/\|J^{-1}\|$. This proves local injectivity. On an interior ball around the exact solution, straight-line interpolation of its residual to $J$ times displacement has no boundary zero by the same bound. Its local degree is consequently $+1$.

This sign also gives the local index of the ordinary continuous projected-improvement map. For example one may improve a coordinate by taking the unique maximizer in that coordinate of the concave centered maximin payoff at the product's optimal ratio, minus a positive quadratic distance penalty from the coordinate's current value. This map is continuous by strict concavity and uniqueness. Its displacement has the sign of the above improvement whenever the residual is nonzero: the centered payoff is concave with precisely the maximizing set of the robust ratios, each of which is entirely to the increasing side or entirely to the decreasing side by the local strict comparison and quasiconcavity. If the residual is zero the current coordinate is already optimal. Straight-line interpolation of these two continuous fixed-point residuals cannot introduce a zero away from the equilibrium, since coordinatewise their signs agree. The regularization is used only to identify the index. Thus selecting all isolated equilibria of positive index does not ensure physical validity of every candidate. An alternative positive-index component may still yield a physical equilibrium.

This is a paper argument about a selector, not a counterexample to uniform Nash existence. No Lean, search or solver build was run.
