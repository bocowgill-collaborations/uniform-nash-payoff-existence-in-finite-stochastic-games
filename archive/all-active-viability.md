# Regular activity by every player does not give a semialgebraic viable set

December 10, 2026. An extension of the [ten-player observer counterexample](semialgebraic-continuation-counterexample.md).

**Theorem.** There is a rational zero-diagonal matrix on 27 players with bounded continuation paths and with no nonempty compact semialgebraic viable set. There are constants $L,c>0$ such that on **every** bounded path, every player is the sole active player almost everywhere on an interval of length $c$ within each time window of length $L$. Multiplying all receipts by 128 gives an integer example.

A bounded continuation path satisfies $v'=v-Aq$ with $v\ge0$ bounded and locally absolutely continuous, $q$ measurable in the probability simplex, and $q_i v_i=0$ almost everywhere. A viable set must contain a whole forward path starting from each of its points. The construction encodes the observer's payoff in the sum of three coordinates of an additional quitting cycle. Each individual coordinate regularly returns to zero.

## 1. The rational matrix

Use three indices modulo three. For $g>0$, let $C_g$ have diagonal zero. Column $i$ pays $g$ to row $i+1$ and $-1$ to row $i-1$. Write

$$
r_{ij}=\frac{1+\mathbf1_{\{(i,j)=(0,0)\}}}{128},\qquad
A_{(k,l,m),(i,j,h)}=(C_2)_{ki}+(C_3)_{lj}+(C_{1+r_{ij}})_{mh}.
$$

The diagonal vanishes. Scaling the matrix multiplies each path's stocks by the same factor while keeping its rates unchanged. The resulting invertible linear map preserves compact semialgebraic viability.

## 2. Every bounded path has three marginal factors

For a bounded path, integration after multiplying its equation by $e^{-t}$ gives

$$
v(t)=\int_0^\infty e^{-s}Aq(t+s)\,ds .
$$

Write $p_i=\sum_{jh}q_{ijh}$ and $d_j=\sum_{ih}q_{ijh}$. Define $x$, $y$, $z$ as the discounted integrals of $C_2p$, $C_3d$, and $u_m=\sum_{ijh}(C_{1+r_{ij}})_{mh}q_{ijh}$, respectively. Then $v_{klm}=x_k+y_l+z_m$. The factor derivatives are $x'=x-C_2p$, $y'=y-C_3d$, $z'=z-u$. Their sums are

$$
\sum_k x_k=1,\qquad \sum_l y_l=2,\qquad
\sum_m z_m=H,\qquad
H(t)=\int_0^\infty e^{-s}\sum_{ijh}r_{ij}q_{ijh}(t+s)\,ds .
$$

In particular $1/128\le H\le 2/128$ throughout. These identities use only linearity. They impose no independence on the three components of a volunteer label.

The minimum joint stock is always zero. It is nonnegative by hypothesis and zero almost everywhere because some positive rate must be carried by a zero stock. Continuity then gives the assertion at every time. Hence $\min x+\min y+\min z=0$ and the positive rates occur only at triples minimizing all three factors.

For any one factor let $b$ denote its smallest coordinate. It is locally absolutely continuous. Where $b<0$, the positive sum of the coordinates excludes a three-way tie. At a two-way tie the two derivatives agree almost everywhere on the tie set, by absolute continuity. Label the minimizers $h,h+1$ and let $s$ be the mass whose corresponding factor component is $h$. At almost every such time the only other component with mass is $h+1$. The receipt of $h$ is $-(1-s)$, and that of $h+1$ is at least $g_*s$ for a strictly positive bound $g_*$ on successor gains. They cannot coincide for $0\le s\le1$. Consequently the negative minimum is unique almost everywhere where it is negative. Its coordinate receives zero at such times, so $b'=b$ there. On any connected interval of negativity the function $e^{-t}b(t)$ is consequently a negative constant. A finite right endpoint contradicts continuity and an infinite one contradicts boundedness. This excludes negativity in every factor. Their three minima sum to zero, so all three minima are zero at every time.

The two first factors now satisfy exactly the three-coordinate rotation equations in [§2 of the observer proof](semialgebraic-continuation-counterexample.md#2-a-three-player-factor-is-a-rotation-with-a-prescribed-speed). Each has a forced boundary rotation, with phase lengths $a=\log 2$, $b=\log 3$, respectively. The corresponding first and second components of the joint label are pure almost everywhere. Denote their labels by $I(t),J(t)$. Thus $H(t)$ is the discounted premium for the actual pair of phases,

$$
H(t)=\int_0^\infty e^{-s}r_{I(t+s),J(t+s)}\,ds,\qquad H'=H-r_{I,J}\text{ a.e.}
$$

## 3. The third factor exists, and every bounded path rotates

Fix any two starting phases of the first factors and use their function $H$. Start the third factor on a vertex with $z_h=0$, $z_{h+1}=H(t)$, $z_{h-1}=0$ at time $t$. Use label $h$. At elapsed time $s$ put

$$
z_h=0,\qquad z_{h-1}=e^s-1,\qquad z_{h+1}=H(t+s)+1-e^s .
$$

The derivatives on this leg are those of a zero-diagonal cycle with loss $-1$ and gain $1+r_{I,J}$. The leg ends when $e^{-s}(1+H(t+s))=1$. The left side begins above one, tends to zero, and has almost everywhere derivative $-e^{-s}(1+r_{I(t+s),J(t+s)})<0$. The equality therefore has exactly one solution. The three stocks are nonnegative up to that time. At its end $h+1$ becomes the next actor, and every full leg has duration in

$$
[d_-,d_+]=[\log(1+1/128),\log(1+2/128)].
$$

Since $d_->0$, successive legs cover the whole future. Set $q$ equal to the unit mass at $(I,J,h)$ during each leg. Together with $v_{klm}=x_k+y_l+z_m$ this supplies a bounded solution.

Conversely, the recovered third factor of any bounded path has nonnegative coordinates summing to $H>0$ and has minimum zero. On an open edge only the coordinate at zero can receive rate. Starting at an interior point, its harmed neighbor grows as $e^s(1+z_{h-1}(t))-1$, while its beneficiary has value $1+H(t+s)-e^s(1+z_{h-1}(t))$. The same strictly decreasing test shows that this partial leg ends within $d_+$. At a vertex the actor $h$ specified above is forced. Indeed $z_{h+1}$ stays positive on a right neighborhood. On any open component there on which $z_h>0$, only $h-1$ could act, giving $z_h'=z_h-(1+r_{I,J})$. Integrating from its left endpoint of value zero would give a negative stock. Thus $z_h=0$ on that neighborhood. Its zero derivative then excludes any rate of $h-1$, since that rate would give $h$ a strictly positive receipt. Applying the open-edge solution after that vertex recovers the prescribed full leg. This establishes the rotation rule for arbitrary measurable rates, including initial vertices.

## 4. Every triple has a uniformly positive interval of activity

Set $\delta=(\log 2)/3$. Then $4d_+<4(2/128)=1/16<\delta$. In each pair of first and second phases, take the open subrectangle of elapsed phases $(a/8,a/4)\times(b/8,b/4)$. Entering it ensures those two labels remain unchanged for the next $\delta$ time units. The linear flow on the torus of circumferences $3a,3b$ is minimal, since $a/b$ is irrational. For each of the nine open rectangles $U$, its translates by negative times cover the torus. Compactness gives a finite subcover and hence an upper bound on the next entry time, uniform in initial phases. Take the maximum $T$ of those nine bounds.

During any interval of length $\delta$ an initial partial third leg and the next three entire third legs fit within time $4d_+$. Those three full legs contain each third label for at least $d_-$ time. Thus every triple is sole active almost everywhere on an interval of length $c=d_-$ in each window of length $L=T+\delta$. This is also a uniform lower bound $c$ on its cumulative rate in each such window.

## 5. Affine projection forces the entire graph with infinitely many corners

Write $V=\sum_{klm}v_{klm}$. The full stocks determine all the marginal stocks and all their sums by the following affine identities.

$$
H=V/9-3,\qquad
x_k=\frac19\sum_{lm}v_{klm}-\frac{2+H}{3},\qquad
y_l=\frac19\sum_{km}v_{klm}-\frac{1+H}{3},\qquad
z_m=\frac19\sum_{kl}v_{klm}-1.
$$

Let $P(v)=(x,y,H)$. By §2 the projection of every bounded path stays in the graph $\Gamma$ of the discounted table $r$ over the product of the two triangle boundaries. Every projected orbit is dense in that graph by irrationality and continuity of its discounted integral, as proved in [§3 of the ten-player argument](semialgebraic-continuation-counterexample.md#3-every-bounded-path-is-dense-in-the-same-graph).

For any nonempty compact viable $K$, each point starts a bounded path, so $P(K)\subseteq\Gamma$. Taking any one path from $K$, its image is dense in $\Gamma$ and $P(K)$ is closed, hence $P(K)=\Gamma$. The mixed difference of $r$ at $(0,0)$ is $1/128$. At the infinitely many retained indices $n=\lceil m\log2/\log3\rceil$ with $1<s_m=3^{3n}/2^{3m}<3$, an affine section of $\Gamma$ in variable $s$ has derivative jump $-3^{-3n}/128$. This follows by linear scaling from [§4 of the ten-player proof](semialgebraic-continuation-counterexample.md#4-a-section-with-infinitely-many-corners). Therefore $\Gamma$ is not semialgebraic. The affine image of a semialgebraic set is semialgebraic by the Tarski–Seidenberg theorem. This proves the claimed exclusion for $K$. $\square$

The same projection rules out compact viable sets definable in any o-minimal expansion of the ordered real field, even with parameters. The affine section of the premium is Lipschitz: in the dyadic-occupancy series from the linked proof each summand has a Lipschitz bound proportional to the corresponding triadic endpoint, and the sum of those bounds is finite. Its nondifferentiability set has Lebesgue measure zero by one-dimensional Lipschitz differentiation, and is infinite by the displayed corners. If the graph were definable, the ordinary epsilon-delta formula for differentiability would define that set. An infinite definable subset of the line must contain an interval in an o-minimal structure. This gives the contradiction.

## 6. Physical quitting games and the limit of the obstruction

Realize $A$ as the singleton receipts of a quitting game, with arbitrary bounded live and simultaneous-quitting receipts. Every actor has independent-opponent upper minmax at most zero. To see this, choose the opponent whose three indices are the successors of the actor's indices. That opponent's singleton pays the actor $-3$. Have it quit at constant hazard $\eta>0$ while the other opponents always wait. An arbitrary deviation then gets a nonpositive singleton payoff except in the event it meets that opponent. The meeting probability is at most $\eta$, since the deviator's intended first quitting time on the all-wait history is independent of the opponent's geometric time. Absorption by the opponent bounds the expected preabsorption time by $1/\eta$, uniformly in the deviation. With absolute rewards bounded by $M$, the large-horizon expected average is at most $M\eta+2M/(\eta N)$. Sending $\eta$ to zero gives the asserted minmax bound.

The [gradual-absorption implementation](diffuse-quitting-specified-payoffs.md#implementation-with-one-volunteer-per-date) therefore gives an ordinary uniform Nash payoff from every bounded path's initial stocks. All 27 actors have infinite cumulative exposure, so every player faces an unbounded cumulative rate of rival quits. Exact semialgebraic viability can fail even on the full set of actors whose incentives bind repeatedly. A finite certificate in different coordinates or a certificate for uniform equilibrium alone remains possible. The general FC #7957 existence question remains open.

For a statement directly about the unrestricted equilibrium payoff set of the ten-player game, see [the exposed payoff section](nonsemialgebraic-equilibrium-payoff-set.md). There an upper bound on the sum of nine players' payoffs forces the clock graph on an affine section of the full set of ordinary uniform Nash payoffs.

**Verification scope.** This extension is a paper argument. It uses the established three-player rotation, density, and infinitely many corners of the ten-player example. No additional numerical computation or Lean theorem has been used for the 27-player extension.
