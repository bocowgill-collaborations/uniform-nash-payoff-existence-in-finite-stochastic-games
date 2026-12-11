# Finitely many approximate protective safe products

In a finite stopping game, a player's protective safe policy maximizes the least of its long-run live payoff and its receipts when a rival exercises alone. Varying a safe action can change travel and hence the long-run live payoff. The construction below gives continuous approximate maximizers against every stationary rival product. They can be chosen to have finitely many simultaneous fixed points, including when some live states are transient. [Protection with controlled travel](uniform-equilibrium-with-controlled-communicating-safe-states.md#an-occupation-measure-bound-for-punishment) · [Reachability of exercise sites](core-sites-suffice-for-controlled-safe-travel.md#occupations-and-the-auxiliary-kernel)

## Statement

Let \(S\) be the finite set of live states. All players have nonempty finite sets of safe actions at each state. An all-safe joint action determines a live transition and a bounded flow. Each nonempty exercise coalition absorbs. Assume the set of exercise sites is nonempty and every such site is reachable from every live start in uniformly bounded mean time under every safe joint policy. Write \(X_i\) for player \(i\)'s product of safe-action simplices over **all** live states, and \(X=\prod_i X_i\).

Fix \(i\), let \(y\in X_{-i}\) be the rivals' product, and let \(x\in X_i\). Write \(P_{x,y}\) for the safe transition and \(g_i(s,x,y)\) for the mean live flow. Every closed recurrent class of \(P_{x,y}\) contains every exercise site. Thus its invariant law \(\mu_{x,y}\) is unique and its long-run mean flow \(G_i(x,y)=\mu_{x,y}g_i(\cdot,x,y)\) is the same from every start. For each competing singleton row \(r=(s,j,c)\), let \(L_{ir}(x,y)\) be the conditional mean receipt to \(i\) when rival \(j\) alone exercises with label \(c\) at \(s\). This row is affine in \(x(s)\) at fixed \(y\). Put
\[
 \Phi_i(x,y)=\min\bigl(\{G_i(x,y)\}\cup\{L_{ir}(x,y):r\text{ a competing singleton}\}\bigr),
 \qquad b_i(y)=\max_{x\in X_i}\Phi_i(x,y).
\]
The minimum includes the live row if the singleton list is empty. Both \(\Phi_i\) and \(b_i\) are continuous. Indeed, along convergent policies every subsequential limit of their invariant laws is invariant for the limiting matrix, and uniqueness identifies it. Continuity of the maximum follows by compactness of \(X_i\).

**Proposition.** For every \(\varepsilon>0\) there are polynomial maps \(F_i:X_{-i}\to\operatorname{relint}X_i\), in affine simplex coordinates, such that
\[
 \Phi_i(F_i(y),y)\ \ge\ b_i(y)-\varepsilon\qquad(i,\ y\in X_{-i}).
\]
The simultaneous equations \(w_i=F_i(w_{-i})\) have a nonempty finite set of solutions in \(X\), all regular in its affine hull. For any sequence of these constructions with \(\varepsilon\downarrow0\), each limit of solutions is a product of exact protective responses.

## Mixing invariant occupations at the current rival policy

Fix a full-support law \(q\) on \(S\). For \(0<\alpha<1\) use the auxiliary safe kernel \(P^\alpha=(1-\alpha)P+\alpha\mathbf1 q\), with the same flows and singleton rows. For every product its invariant mass \(\mu^\alpha(s)\) is at least \(\alpha q(s)\). Write \(G_i^\alpha,\Phi_i^\alpha,b_i^\alpha\) for the quantities computed with this kernel.

The change in \(G_i\) tends uniformly to zero over the whole policy product. One proof passes to limits of the invariance equations using compactness and uniqueness at \(\alpha=0\). A bound also follows from hitting a common exercise site \(o\). For a fixed product define \(h(s)\) by the expected sum of \(g_i-G_i\) up to first hitting \(o\), excluding its visit. With \(|g_i|\le M\) and mean hitting bound \(K\), \(|h(s)|\le2MK\). First-step conditioning gives \((I-P)h=g_i-G_i\) off \(o\), and invariance and \(\mu(o)>0\) give the equation at \(o\). Hence
\[
 |G_i^\alpha-G_i|
 =|\mu^\alpha(P^\alpha-P)h|
 \le\alpha\,\operatorname{osc}(h)\le4MK\alpha .
\]
Let \(e_\alpha=\sup_{i,x,y}|G_i^\alpha-G_i|\). The changes in \(\Phi_i\) and \(b_i\) are also bounded by \(e_\alpha\) because every singleton row is unchanged.

Fix \(\alpha\) and a slack \(t>0\). For each rival policy choose one maximizing safe policy for its auxiliary objective. Continuity gives a neighborhood on which this **same** policy attains at least \(b_i^\alpha(y)-t\). Take a finite cover, with policies \(x_1,\ldots,x_m\) and a continuous partition of unity \(\lambda_1,\ldots,\lambda_m\) subordinate to their neighborhoods. At each input \(y\) compute the occupation of every \(x_l\) against that current \(y\). Define
\[
 \nu_l(y)(s,a)=\mu^\alpha_{x_l,y}(s)x_l(a\mid s),\qquad
 \nu(y)=\sum_l\lambda_l(y)\nu_l(y),\qquad
 z_i(a\mid s,y)=\frac{\nu(y)(s,a)}{\sum_d\nu(y)(s,d)} .
\]
All the occupations in this sum satisfy the same linear flow equations at \(y\), so their mixture does also. Its row masses form the invariant law of the normalized policy \(z_i\) against \(y\) under \(P^\alpha\). Every denominator is at least \(\alpha q(s)\), including at physically transient states. Thus \(z_i\) is continuous on the entire rival policy space.

The auxiliary mean live flow at \(z_i\) is the weighted average of the contributing live flows with weights \(\lambda_l(y)\). A singleton row at \(s\) is their corresponding row average with weights proportional to \(\lambda_l(y)\mu^\alpha_{x_l,y}(s)\). Every positive-weight policy satisfies every row bound, so both averages are at least \(b_i^\alpha(y)-t\). Evaluating the resulting policy under the physical kernel gives
\[
 \Phi_i(z_i(y),y)\ge b_i(y)-t-2e_\alpha .
\]
The reset kernel serves to construct the policy at zero-occupation states. The bound applies to the original transitions and conditional prizes there.

## Isolating the simultaneous fixed points

Choose \(\alpha,t\) so \(t+2e_\alpha<\varepsilon/2\). By uniform continuity of the finitely many physical objectives, a sufficiently small uniform change to the maps \(z_i\) costs less than \(\varepsilon/2\). First mix each output with a small positive weight on the product of the simplex barycenters, coordinatewise. The images now have positive distance from each relative boundary. Approximate each coordinate uniformly on \(X_{-i}\) by a polynomial, using affine coordinates and recovering the last action probability in each simplex as one minus the sum of the others. Choose the approximation error within the interior margin. This gives maps \(B_i\) depending only on rivals. Reserve enough of the error and interior margins for a small constant translation.

In affine coordinates let \(d=\dim X\), \(B(w)=(B_i(w_{-i}))_i\), and \(H(w)=w-B(w)\). If \(d>0\), Sard's theorem gives an arbitrarily small regular value \(a\in\mathbb R^d\) for \(H\) on \(\operatorname{relint}X\). Choose it within both remaining margins. The block translations \(F_i=B_i+a_i\) preserve the dependence on rivals and send the entire product into its relative interior. Brouwer gives a fixed point. Each fixed point solves \(H(w)=a\), lies in the relative interior, and is isolated by the inverse function theorem. The fixed set is closed in the compact domain, so it is finite. If \(d=0\) the domain itself is the single fixed point. This proves the proposition. The assertion about limits follows by passing to the physical inequalities using continuity of \(\Phi_i\) and \(b_i\).

At a fixed accuracy one may assign a bounded vector separately at each of these finitely many points and extend the choices continuously to \(X\). For instance, use disjoint neighborhoods with continuous cutoffs equal to one at the respective points and zero outside. Each accuracy has its own neighborhoods. This construction requires no uniform lower bound on root separation or on the smallest singular value of the fixed-point Jacobians as the accuracy decreases.

## Selecting complementarity offsets

Let \(A(w)\) be a continuous square matrix on \(X\), and write \(E\) for the set of exact protective products. Suppose each \(w\in E\) has both of the following properties.

1. The only solution of \(0\le A(w)x\perp x\ge0\) is zero.
2. Some offset \(f_w\) makes \(0\le f_w+A(w)x\perp x\ge0\) insoluble.

For this fixed \(f_w\), insolubility persists in a neighborhood of \(w\). Otherwise consider nearby solutions. A bounded subsequence gives a solution at \(w\) by closedness. An unbounded subsequence, divided by its norm, gives a nonzero solution of the homogeneous system there. The two alternatives contradict the hypotheses.

The exact set \(E\) is compact. Take finitely many such neighborhoods covering it and retain their offsets. For all sufficiently small accuracies, every regularized fixed point belongs to their union, by the limit assertion in the proposition. At each fixed point choose an offset from a covering neighborhood and extend these finitely many values as above. This yields a continuous field, uniformly bounded by the largest of the retained offset norms, which excludes the finite complementarity system at every fixed point for that accuracy. The matrix in this statement must be determined by \(w\), as it is for designated singleton columns with fixed exercise labels.

If an application requires a physical floor \(m_i\le b_i(y)\), the constructed policy guarantees at least \(m_i-\varepsilon\) on each competing singleton row and in the stationary mean live flow. In a calendar that invokes a punishment capped at \(m_i\) only at its first alarm, this protection slack adds at most \(\varepsilon\) to that replacement. An application can first fix the regularized maps and their offset field for its discount and monitoring estimates, then send the protection slack to zero.
