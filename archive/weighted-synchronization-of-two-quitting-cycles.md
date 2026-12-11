# Weighted synchronization preserves the eight-player polyhedral certificate

Replace the equal clock rates in the [eight-player example](finite-bounded-path-certificates.md#3-two-cycles-on-the-same-time-scale) by equality of arbitrary positive weighted rates. The resulting physical rates depend on both active phases. Nevertheless the set of all bounded-path starting points is a union of nine polytopes. For the original gains 2 and 3 this set is the unique nonempty compact viable set. No choice of the positive weights yields a counterexample to semialgebraic viability in this family.

## Matrix and certificate

A bounded path is a bounded, nonnegative, locally absolutely continuous stock vector $w$ with $w'=w-Dq$, where the measurable rate $q$ lies in the rate simplex and $w_iq_i=0$ almost everywhere. A set is viable if every point starts a path staying in the set for all future time.

There are two triplets $U,V$ and two auxiliary actors $a,b$. For gains $g,h>1$ and weights $\alpha,\beta\in(0,\infty)^3$, define

$$
(Dq)_U=C_gq_U,\qquad (Dq)_V=C_hq_V,\qquad
(Dq)_a=\alpha^\top q_U-\beta^\top q_V-q_b,\qquad
(Dq)_b=\beta^\top q_V-\alpha^\top q_U-q_a.
$$

Here column $i$ of $C_g$ pays $g$ to $i+1$, $-1$ to $i-1$, and zero to $i$, with indices modulo 3. Write $(u,v,0,0)$ for a candidate stock. Let $K$ consist of all such points satisfying

$$
u,v\ge0,\quad \min_i u_i=\min_j v_j=0,\quad
\frac{\mathbf1^\top u}{g-1}+\frac{\mathbf1^\top v}{h-1}=1,\quad
\alpha^\top C_g^{-1}u=\beta^\top C_h^{-1}v. \tag{1}
$$

Selecting one zero coordinate in each factor gives nine compact convex polytopes, all rational when the data are rational. The inverse exists and is strictly positive. Indeed, with $P$ the cyclic permutation sending $e_i$ to $e_{i+1}$, $C_g=P(gI-P)$ and $(gI-P)^{-1}=(g^2I+gP+P^2)/(g^3-1)$.

**Theorem.** The initial stocks of all bounded paths are exactly $K$. The flow on $K$ is conjugate in physical time to unit translation of both circles with respective circumferences $3\log g$ and $3\log h$. In particular if $\log g/\log h$ is irrational, $K$ is the unique nonempty compact viable set.

## Necessity

The sum of the auxiliary stocks solves $(w_a+w_b)'=w_a+w_b+q_a+q_b$. Boundedness and nonnegativity force $w_a=w_b=0$ everywhere and $q_a=q_b=0$ almost everywhere. The auxiliary equations imply $\alpha^\top q_U=\beta^\top q_V$. Consequently the two triplet totals $Q=\mathbf1^\top q_U$ and $1-Q=\mathbf1^\top q_V$ are both bounded away from zero, by constants depending only on the positive weights.

Integrating the bounded differential equation forward with the factor $e^{-t}$ gives $u(t)=\int_0^\infty e^{-s}C_g q_U(t+s)\,ds$ and the corresponding identity for $v$. This gives the last equality of (1). Since the column sums are $g-1$ and $h-1$, the two normalized coordinate sums in (1) are $m(t)=\int_0^\infty e^{-s}Q(t+s)\,ds$ and $1-m(t)$. Both are bounded away from zero. Each triplet has positive rate on a zero stock almost everywhere. Continuity therefore gives both minima in (1) at every time.

Write $x=u/m$ and $y=v/(1-m)$. The identities $m'=m-Q$ and $(1-m)'=(1-m)-(1-Q)$ give

$$
x'=\frac Qm\left(x-C_g\frac{q_U}{Q}\right),\qquad
y'=\frac{1-Q}{1-m}\left(y-C_h\frac{q_V}{1-Q}\right). \tag{2}
$$

Both positive speed factors are bounded above and below. In their respective time coordinates the normalized stocks follow the standard triplet clocks. To recall the clock, write $B_g=\{x\ge0:\mathbf1^\top x=g-1,\ \min_i x_i=0\}$. On its edge $x_i=0$ only actor $i$ is used in the relative interior. Starting at the vertex whose positive coordinate is $x_{i+1}=g-1$, the outgoing edge has $x_i=0$, $x_{i+1}=g-e^s$, $x_{i-1}=e^s-1$ for $0\le s\le\log g$. The outgoing direction is forced even at a vertex. While $x_{i+1}>0$, an open component of $x_i>0$ starting from zero would force rate $e_{i-1}$ there and give $x_i'=x_i-g$, contradicting positivity. Thus $x_i$ stays zero locally and its equation forces rate $e_i$. These formulas give a unique clock $X_g(\theta)$ parametrizing $B_g$ modulo $3\log g$. The same proof gives $X_h(\phi)$.

## Every point of the certificate is viable

For normalized phases $x=X_g(\theta)$ and $y=X_h(\phi)$ put

$$
f(\theta)=\alpha^\top C_g^{-1}x,\qquad
b(\phi)=\beta^\top C_h^{-1}y,\qquad m=\frac{b}{f+b}.
$$

$C_g^{-1}x$ is a probability vector by its positivity and its coordinate sum, and the same holds in the second triplet. Thus $m$ and $1-m$ have uniform positive lower bounds. Conversely any point of (1) gives these normalized phases and this exact $m$. Indeed if either triplet had zero mass, the last equality of (1) and positivity of the inverses would force the other mass to vanish as well.

On outgoing edges with active labels $i,j$, choose $Q=\beta_j/(\alpha_i+\beta_j)$ and rates $q_U=Qe_i,\ q_V=(1-Q)e_j$. Advance $\theta,\phi$ at speeds $Q/m,(1-Q)/(1-m)$ respectively. On each pair of edges these are smooth positive functions of the phases. At a vertex take the forward edge in each arriving factor. Bounded speeds give only finitely many switches in finite time, including when both factors switch together. Along the edges the single-clock equations give $f_\theta=f-\alpha_i$ and $b_\phi=b-\beta_j$. Differentiate $mf=(1-m)b$ in physical time. Since $Q\alpha_i=(1-Q)\beta_j$, one obtains

$$
(f+b)m'=(1-Q)(b-\beta_j)-Q(f-\alpha_i)=b-Q(f+b).
$$

Thus $m'=m-Q$. Equations (2) now yield $(mx)'=mx-C_gq_U$ and $((1-m)y)'=(1-m)y-C_hq_V$. The auxiliary equations and all complementarity conditions hold. The constructed physical stocks stay in $K$ forever. Conversely every bounded path has these edge equations and these uniquely specified outgoing rates by necessity.

## Physical time and passive observer rows

On lifted phase coordinates put $P=\theta+\log m$ and $T=\phi+\log(1-m)$. The preceding differential equations give $P'=T'=1$. This phase change is a homeomorphism of the torus. Indeed, given any lifts $P,T$, recover $m\in(0,1)$ as the unique solution of

$$
m f(P-\log m)=(1-m)b(T-\log(1-m)).
$$

The derivative of the left side in $m$ is $\alpha_i>0$ on each phase interval, and that of the right is $-\beta_j<0$. The functions are continuous across switches and the switch intervals are locally finite on $(0,1)$. Their limits at the endpoints have opposite strict order by the positive lower and finite upper bounds for $f,b$. The unique root depends continuously on $P,T$, by continuity and strict monotonicity, and is unchanged by a period in either coordinate. Subtract the two log masses to recover the original phases. This proves the conjugacy. For an irrational ratio every forward translation orbit is dense on the torus, so a nonempty compact viable subset contains all of $K$. The original ratio $\log 2/\log 3$ is irrational since positive powers of 2 and 3 cannot agree.

Suppose a passive observer receives the scalar row $\ell^\top q_U+k^\top q_V$ and has zero rate. Its unique bounded stock is the linear function $\ell^\top C_g^{-1}u+k^\top C_h^{-1}v$, by the same discounted integral. Whenever this function is nonnegative on $K$, its graph is a viable union of nine polytopes for the extended matrix. For example, nonnegative row coefficients suffice. This statement concerns paths keeping the observer passive. A row depending jointly on the two active phase labels need not have this marginal form. The [ten-player nonsemialgebraic counterexample](semialgebraic-continuation-counterexample.md) uses such a joint receipt.

This is a paper proof about bounded continuation paths. It does not resolve uniform Nash existence for general finite stochastic games.
