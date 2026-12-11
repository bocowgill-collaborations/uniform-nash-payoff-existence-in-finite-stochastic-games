# A single polynomial certifies absence of a bounded continuation path

Let \(A\) be a real zero-diagonal \(n\times n\) matrix, \(a_j=Ae_j\), and \(M=\max(1,\max_{i,j}|A_{ij}|)\). A path has bounded, nonnegative, locally absolutely continuous stocks \(v\) and measurable simplex rates \(q\) with
\[
 v'=v-Aq,\qquad v_jq_j=0\quad\text{almost everywhere on }[0,\infty).
\]
The initial stock is free. Integration toward infinity gives \(v(t)=\int_0^\infty e^{-s}Aq(t+s)\,ds\), so all its stocks lie in \(B=[0,M]^n\). Write \(D_j=B\cap\{x_j=0\}\), \(D=\bigcup_jD_j\), and \(L_jh(x)=\nabla h(x)\cdot(x-a_j)\).

**Theorem.** No bounded path exists if and only if there is a polynomial \(h\) with rational coefficients such that
\[
                   L_jh(x)\ge1\qquad (j=1,\ldots,n,\ x\in D_j).                 \tag{1}
\]
For rational \(A\), enumeration of rational linear programs finds such a certificate on every rejecting input. For example, with two actors and both off-diagonal entries equal to \(-1\), \(h=x_1+x_2\) gives \(L_jh=1+x_1+x_2\).

Along a path, the chain rule gives \((h\circ v)'=\sum_j q_j L_jh(v)\ge1\) almost everywhere. Boundedness makes this impossible. The same argument bounds the duration of any admissible segment **contained in \(B\)** by \(\max_B h-\min_B h\).

## Stationary face measures

A collection of nonnegative measures \(\mu_j\) supported on \(D_j\), with total mass one, is stationary here if
\[
                        \sum_j\int L_jp\,d\mu_j=0
                  \qquad\text{for every polynomial }p.                       \tag{2}
\]
Each bounded path gives such measures by taking a common weak limit of its time-averaged face measures \(T^{-1}\int_0^T q_j(t)\delta_{v(t)}\,dt\). The integral in (2) before taking the limit is \([p(v(T))-p(v(0))]/T\).

Conversely, suppose (1) has no solution. For any finite list of monomials \(p_1,\ldots,p_k\), take the convex hull of all vectors \((L_jp_1(x),\ldots,L_jp_k(x))\) over the compact disjoint union of the labeled faces. This hull is compact. If it missed zero, strict separation would give a polynomial with strictly positive drift on every face. Scaling it to have minimum drift greater than two and approximating its coefficients by rationals gives (1), since all faces and velocities are bounded. Thus the hull contains zero. A finite convex combination yields probability measures satisfying this finite list of moment identities. Compactness of probabilities on the disjoint union and exhaustion by monomials give a common solution of (2).

## From stationary flux to an exact path

Define a probability \(\mu=\sum_j\mu_j\) and a vector measure \(J=\sum_j(y-a_j)\mu_j(dy)\). Equation (2) gives \(\operatorname{div}J=0\) in distributions. Indeed polynomials approximate each smooth test function with its first derivatives on \(B\), for instance by multivariate Bernstein approximation. The flux is finite and supported on \(B\). The following smoothing argument treats singular measures, including measures carried by lower-dimensional faces.

Let \(\gamma_\sigma\) be the centered Gaussian density of covariance \(\sigma^2 I\) on \(\mathbb R^n\), and set
\[
 \rho_\sigma=\mu*\gamma_\sigma,\qquad
 b_\sigma=(J*\gamma_\sigma)/\rho_\sigma,\qquad
 q_{\sigma j}=(\mu_j*\gamma_\sigma)/\rho_\sigma.
\]
The density is positive everywhere. The rates form a simplex vector, and \(b_\sigma\) is smooth and bounded in supremum norm by \(2M\) since it averages the vectors \(y-a_j\). Its smooth flow exists at all times and preserves \(\rho_\sigma\,dx\). In fact \(\operatorname{div}(\rho_\sigma b_\sigma)=0\), so along the flow \(\Phi_t\) the derivative of \(\rho_\sigma(\Phi_t(x))\det D\Phi_t(x)\) vanishes.

Draw a face label \(j\) and a point \(Y\) with joint law \(\mu_j(dy)\), then put \(X=Y+Z\) for independent \(Z\sim\gamma_\sigma\). Conditional on \(X=x\), the mean of \(Y-a_j\) is \(b_\sigma(x)\), and the label probabilities are \(q_{\sigma j}(x)\). Since \(Y\in D_j\), conditional averaging gives
\[
 \int\left[
  \operatorname{dist}_\infty(x,D)
  +\sum_j q_{\sigma j}(x)|x_j|
  +\|b_\sigma(x)-x+Aq_\sigma(x)\|_\infty
 \right]\rho_\sigma(x)\,dx\le3\,\mathbb E\|Z\|_\infty .                  \tag{3}
\]
For the last term the conditional mean in question is \(Y-X\). For the middle term \(Y_j=0\) at the sampled label.

Start the flow with this invariant density. The expected integral of the three defects in (3) up to time \(k\), plus the initial distance to \(D\), is \(O_n((k+1)\sigma)\). Take \(\sigma=k^{-3}\) and choose one starting point with combined error at most twice this bound. The resulting curves have uniformly bounded speed and bounded starting points. On each compact time interval extract simultaneous uniform limits of the stocks and the cumulative rates \(\int_0^t q_\sigma(\Phi_s)\,ds\), using a diagonal subsequence. The latter limit is Lipschitz and has simplex-valued derivative \(q\) almost everywhere. The integrated drift error tends to zero, so the limiting stocks satisfy \(v'=v-Aq\). The integrated distance to \(D\) vanishes, hence continuity puts \(v(t)\) in \(D\) at every time. On any compact interval where \(v_j>0\), the approximating stock coordinate stays bounded away from zero, so the middle defect forces the limiting cumulative rate of \(j\) to be constant there. This proves complementarity and supplies a bounded exact path. In particular (2) is an equivalent, generally infinite, acceptance condition.

The flux argument is an instance of the superposition principle for the continuity equation. Occupation-measure linear programs and moment hierarchies are established methods for controlled invariance and invariant measures. Here the free-start question allows a stationary probability of arbitrary support, and the simplex rates reduce the dual drift test to one inequality on each coordinate face. [Stepanov and Trevisan, *Three superposition principles*](https://arxiv.org/abs/1512.05109) · [Korda, Henrion and Jones, *Convex computation of the maximum controlled invariant set*](https://arxiv.org/abs/1303.6469) · [Korda, Henrion and Mezić, *Convex computation of extremal invariant measures*](https://arxiv.org/abs/1807.08956)

## Rational verification and degree

For rational \(A\), fixed \(h\) can be checked directly by real quantifier elimination. There is also a rational linear search. Fix a degree bound on \(h\), map each face to \([0,1]^{n-1}\), and expand its \(L_jh\) in a tensor Bernstein basis of common coordinate degree \(m\) at least the degree bound. Require every coefficient to be at least one. These are linear inequalities with rational data in the unknown coefficients of \(h\). The Bernstein basis is nonnegative and sums to one, so feasibility proves (1).

Enumerating both degrees is complete. Scale a certificate to make its minimum drift at least two. For a fixed polynomial the elevated tensor Bernstein coefficients converge uniformly to its values on the corresponding grid. In one coordinate the coefficient of \(x^k\) at index \(r\) is \((r)_k/(m)_k\), with falling factorials, and differs uniformly from \((r/m)^k\) by \(O_k(1/m)\). Products and finite sums give the claimed convergence on each face. Thus all coefficients exceed one at some finite \(m\). A feasible rational linear system has a rational solution.

The sign certificate also gives a tolerance for approximate paths. On \(E=[-1,M+1]^n\), let
\[
 C=\max_{j,x\in E}\|\nabla L_jh(x)\|_1+\max_{x\in E}\|\nabla h(x)\|_1 .
\]
Suppose \(0<e<1\), each stock lies in \([-e,M+e]\), its drift error has supremum norm at most \(e\), and \(q_j>0\) is allowed only at \(|v_j|\le e\). At an active index clamp the other coordinates to \([0,M]\) and set coordinate \(j\) to zero. The resulting point is on \(D_j\) within distance \(e\). Hence \((h\circ v)'\ge1-Ce\). For \(Ce<1\) the duration is bounded by \(\operatorname{osc}_E h/(1-Ce)\). This bound applies to relaxed trajectories as well as exact ones.

The reduced four-coordinate system for the earlier ten-actor ring has an explicit quadratic certificate with drift at least \(15/4\). The ten-actor integer example with a bounded path and no compact semialgebraic viable set has stationary face measures and rules out every strict drift polynomial. The earlier mesh and approximate-polygon tests already semidecide rejection. The present certificate uses a single global polynomial and tests its infinitesimal drift on the original faces. [Quadratic certificate for the reduced ring](ring-quadratic-drift-certificate.md) · [Rejecting mesh for the ring](bounded-path-tests-after-block-failure.md#5-an-explicit-rejecting-mesh-for-the-ring) · [Integer acceptance example](semialgebraic-continuation-counterexample.md) · [Rational approximate polygons](approximate-viable-polygons.md)

There is **no uniform degree bound** even along a bounded rational affine line of nine-actor matrices. On that line, \(0<t<1\), a bounded path exists exactly at \(t=2^{-k}\), \(k\ge1\). Fix any degree \(d\). The set \(S_d\) of parameters admitting a real polynomial of degree at most \(d\) satisfying (1) is semialgebraic over the rationals, by quantifying the coefficients and the face points. Allowing real coefficients gives the same set as allowing rational ones, by scaling and approximation at the given matrix. The set \(S_d\) misses every \(2^{-k}\). A semialgebraic subset of \((0,1)\) with points arbitrarily close to zero must contain some interval \((0,t_0)\). Thus \(S_d\) is bounded away from zero. Quantifier elimination gives a rational \(t_d>0\) below which no degree-\(d\) witness exists. Along **every** sequence of rejecting parameters tending to zero, the minimum certificate degree tends to infinity, including on rational inputs with uniformly bounded entries. The earlier twelve-actor parameter-locus obstruction also precludes a uniform degree bound on its rational family. [Nine-actor resonance test](nine-actor-resonance-test.md) · [Twelve-actor parameter locus](parameter-locus-bounded-path.md#rational-inputs-and-what-finite-tests-remain-possible)

The piecewise-polynomial certificate for the full stochastic game has different variables and certifies failure of a physical uniform Nash payoff. Here rejection concerns only the bounded continuation inclusion. The measure criterion supplies no general finite representation of an accepting measure, and the polynomial search supplies neither a decision procedure for both answers nor an undecidability result. [Full-game certificate theorem](piecewise-full-game-certificates.md)
