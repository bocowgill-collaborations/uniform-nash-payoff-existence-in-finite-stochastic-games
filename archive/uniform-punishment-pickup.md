# A finite-stage proof route for the nominal uniform punishment

This is a paper derivation and a next Lean task. The current formalization proves convergence of the actual independent-opponent discounted upper minmax $v_\lambda$ to $m$ and eventual monotonicity of its continuous coordinates near zero via unary elimination. It also proves the weighted Bellman formula over independent opponent products. The missing implication is an upper guarantee for all sufficiently large horizons by one profile of rivals. The finite-horizon upper minmax recursion does not certify this implication by itself. The construction below specializes Neyman's adaptive discount argument to finite state space and unit-length steps. [Neyman, Lemma 1 and Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf)

## Reparametrization using only monotonicity near zero

Fix the deviator and normalize absolute rewards by $\max(1,\mathrm{rewardBound})$. Write $r$ for the negative normalized reward, $u_\lambda$ for the negative normalized discounted upper minmax, and $u$ for its limit. Thus $r,u_\lambda,u$ are bounded by one. Pick $0<\eta<1/4$ and $\kappa=\eta/100$. Choose $\lambda_*>0$ so small that each coordinate of $u_\lambda$ is monotone on $(0,\lambda_*]$, the difference from its limit is uniformly at most $\eta$, and
$$
A(0+) = \lambda_* + \sum_s |u_{\lambda_*}(s)-u(s)| \le \kappa\eta/2.
$$
Here $A(\lambda)=\lambda_*-\lambda+\sum_s |u_{\lambda_*}(s)-u_\lambda(s)|$. The function $A$ is continuous and strictly increasing as $\lambda$ decreases. Its difference over any band controls both the discount difference and each coordinate's value difference. For $b_j=\lambda_*2^{-j}$, let
$$
D_j=\frac{A(b_{j+1})-A(b_j)}{\kappa b_{j+1}},\qquad
B_0=0,\quad B_{j+1}=B_j+D_j.
$$
On $[b_{j+1},b_j]$ set $z=B_j+(A(b)-A(b_j))/(\kappa b_{j+1})$ for discount $b$. The formulas agree at each joining endpoint. Each $D_j\ge1/\kappa$, so the inverse discount function $\lambda(z)$ is defined for every $z\ge0$, continuous, and strictly decreasing. On each band the changes of $\lambda$ and each coordinate of $u_\lambda$ are at most $\kappa b_{j+1}|\Delta z|$. Crossing finitely many bands and adding gives, for $a<b$,
$$
|\lambda(b)-\lambda(a)|,\ \|u_{\lambda(b)}-u_{\lambda(a)}\|_\infty
\ \le\ \kappa\int_a^b \lambda(z)\,dz .
$$
The total integral is at most $\sum b_jD_j=2A(0+)/\kappa\le\eta$. For $|b-a|\le 3$, the largest discount on the segment is at most $\lambda(a)/(1-3\kappa)$. For a forward segment this is immediate from monotonicity. For a backward segment use $\lambda(b)-\lambda(a)\le 3\kappa\lambda(b)$. In particular the value difference is at most $6\kappa\lambda(a)$, and the difference between the oriented integral and $\lambda(a)(b-a)$ is at most $18\kappa\lambda(a)$. This construction requires a finite family of continuous monotone coordinate functions and their limit. No fractional power expansion is needed.

## Finite-horizon accounting with an adaptive buffer

Initialize $z_0=0$ at the actual starting history. At each current public history use the current $\lambda=\lambda(z_t)$ and choose an independent opponent product from the weighted Bellman upper minimax, with error at most $\eta\lambda$. In negative-reward units this gives
$$
E[u_\lambda(s_{t+1})-u_\lambda(s_t)+\lambda(r_t-u_\lambda(s_{t+1}))\mid h_t]\ge-\eta\lambda
$$
for every pure own action of the deviator and hence every behavioral mixed action at that history. After the public joint action and next state set
$$
z_{t+1}=\max\{0,z_t+r_t-u_{\lambda(z_t)}(s_{t+1})+2\eta\}.
$$
All prescriptions depend on the observed history. The increment of $z$ has absolute value at most three. The process
$$
Y_t=u_{\lambda(z_t)}(s_t)-\int_{z_t}^\infty\lambda(x)\,dx
$$
satisfies $E[Y_{t+1}-Y_t\mid h_t]\ge (\eta/2)\lambda(z_t)$. Indeed the weighted Bellman inequality and $z_{t+1}-z_t\ge r_t-u_{\lambda(z_t)}(s_{t+1})+2\eta$ give drift at least $\eta\lambda(z_t)$ using the old discount and the linear buffer change. Changing the value to the new discount loses at most $6\kappa\lambda(z_t)$, and replacing the linear buffer term by the integral loses at most $18\kappa\lambda(z_t)$. These sum to less than $(\eta/2)\lambda(z_t)$.

For every $N$, summing the inequalities through time $N+1$ yields
$$
E\sum_{t=0}^{N}\lambda(z_t)\le 2(2+\eta)/\eta.
$$
This follows from the bounded range $[-1-\eta,1]$ of $Y$. Reflection at zero contributes a correction
$$
d_t=z_{t+1}-z_t-(r_t-u_{\lambda(z_t)}(s_{t+1})+2\eta)
\quad\text{with}\quad 0\le d_t\le3\,\mathbf1_{\{z_{t+1}=0\}}.
$$
Hence $E\sum_{t<N}d_t\le6(2+\eta)/(\eta\lambda(0))$. Further, $u_{\lambda(z_t)}(s_{t+1})\ge Y_{t+1}-6\kappa\lambda(z_t)$, so its expectation is at least $Y_0-6\kappa$, which is at least $u(s_0)-3\eta$. Sum the reflected-buffer identity through $N$ and discard the nonnegative final buffer:
$$
E\frac1N\sum_{t<N}r_t\ge
u(s_0)-5\eta-\frac{6(2+\eta)}{\eta\lambda(0)N}.
$$
Undo the sign and scale. This gives a uniform upper punishment from the true nominal limit, with one profile chosen before the horizon and the deviator's strategy. The same constants work at each starting history, with the buffer initialized there. All expectations are finite stage expectations. In Lean they can be written as finite sums over PublicTree laws, so the proof need not formalize the infinite pathwise convergence conclusion of Neyman's lemma.

The first Lean subproblem is to construct the inverse band schedule and establish its two integral bounds from the already verified discount-curve monotonicity. After that the reflected-buffer drift is pointwise algebra followed by finite conditional expectations. Uniform regional implementation still needs the closed occupation controller, deviation monitor, and the actual-state punishments. The subsequent robust transport needs the finite local ranks and Taylor estimates.
