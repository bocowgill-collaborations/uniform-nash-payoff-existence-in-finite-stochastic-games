# The exponential cost of efficient play near a quitting-game resonance

Consider the [thirteen-player quitting game](detuning-the-three-clock-welfare-maximum.md) with gains \(g=(g_1,g_2,g_3)\) approaching the reference \(g^0=(2,3,\exp(\log2\,\log3/(\log2+\log3)))\). Put \(a=1/8,\ \omega_j=(3\log g_j)^{-1}\), and \(D=\omega_1+\omega_2-\omega_3\). For any independent behavioral profile let \(R\) be its largest terminal regret over all unilateral behavioral deviations, and \(W\) its expected terminal welfare. The live payoff counts on perpetual waiting. Welfare at a triplet solo is one, every other outcome has welfare at most zero, and a quitter's own payoff is zero on every exit in which it participates. Define
\[
 G(g)=\inf_\sigma\max\{R(\sigma),1-W(\sigma)\},
 \qquad L_0=1-\omega^0_3\log\frac{1+a}{1-a/g^0_3}.
\]

**Theorem.** \(G=0\) on the local resonance surface \(D=0\), \(G>0\) at neighboring detuned gains, and, as \(g\to g^0\) with \(D\ne0\),
\[
                         |D|\log G(g)\longrightarrow-L_0.
\]
The same limit holds if one takes the infimum only over profiles with terminal welfare exactly one. It also holds for the infimum, over fixed profiles, of the limsup as the horizon tends to infinity of the larger of maximum finite-horizon regret and honest finite-horizon welfare loss. All logarithms are natural. This estimates the accuracy needed to separate efficient play from equilibrium at a fixed detuned game. It does not identify the highest welfare among its exact uniform Nash payoffs.

## The interval of phase differences that can hide a welfare loss

Use the normalized phase difference \(\xi=\phi_1+\phi_2-\phi_3\bmod1\) and the off-peak guard \(H=\sum_j\ell_j-a\) as in the [local classification](detuning-the-three-clock-welfare-maximum.md). Measure signed phases from the designated peak with increasing time positive. Near that peak a positive phase requires off-peak stock \(z=\exp(\phi_j/\omega_j)-1\); a negative phase gives \(z=g_j(1-\exp(\phi_j/\omega_j))\). Since \(a<\min_j(\sqrt{g_j}-1)\) locally, \(H<0\) puts all phases on these two adjacent half-legs with individual costs \(0\le z<a\). Positive displacement costs buy \(\omega_j\log(1+z)\) in phase, negative displacement costs buy magnitude \(-\omega_j\log(1-z/g_j)\).

The projection of \(\{H<0\}\) onto \(\xi\) is exactly the open arc
\[
 I_g=\bigl(-\omega_3\log(1+a),\ -\omega_3\log(1-a/g_3)\bigr)\pmod1 .
\]
Indeed to maximize positive \(\xi\) one can discard wrongly signed displacements and invest all the cost in a negative clock-3 phase: its marginal benefit is at least \(\omega_3/g_3>\max(\omega_1,\omega_2)\), an upper bound on both alternatives. To maximize the negative magnitude, an outgoing clock-3 phase has marginal benefit at least \(\omega_3/(1+a)>\max_{j=1,2}\omega_j/(g_j-a)\), bounding the incoming alternatives. At the reference the first strict inequality follows from \(\log2/\log3>3/5\), hence \(g_3^0<2^{5/8}<8/5<1+\log2/\log3=\omega_3^0/\omega_1^0\); the second follows from this ratio and \(g_1^0-a,g_2^0-a>1\). They persist locally. Each interior value is attained with \(\phi_1=\phi_2=0\), \(\phi_3=-\xi\), and strictly negative guard. The complementary arc has length \(L(g)\to L_0>0\).

Given \(D\ne0\), one can start \(\xi\) at the appropriate endpoint of \(I_g\) and traverse the complementary closed arc without a negative guard for time \(L(g)/|D|\). Conversely, for every sufficiently small fixed \(\delta>0\), every phase triple near the reference enters a region where \(H\) is bounded above by a fixed negative number by time
\[
                       U=\frac{L_0+3\delta}{|D|}+B_\delta .
                       \tag{1}
\]
To see this, shrink the reference bad arc by \(\delta\) at each end. Every \(\xi\) reaches this closed subarc within \((L_0+2\delta)/|D|\). Around that subarc, setting both first phases to zero yields a definitely negative guard uniformly for nearby gains. The reference first two frequencies have irrational ratio, so their orbit forms an arbitrarily fine net in a fixed time \(B_\delta\); this holds from every start by translation and persists nearby on the finite window. During such a window \(\xi\) moves at most \(|D|B_\delta\), smaller than the remaining margin for small detuning. Some time therefore gives a strictly negative guard with a margin depending only on \(\delta\). The harmless extra \(\delta/|D|\) in (1) accommodates shrinking the gain neighborhood.

## The upper bound

Starting on the safe arc, run the actual detuned clock calendar *forever*, split at every switch and subdivided into intervals of length \(s\le h\le1\), taking the minimal equal subdivision on each switch interval. Allow one solo trial for each of the three active actors at successive physical dates, each with unconditional mass \((1-e^{-s})/3\) given arrival at the interval. Honest conditional payoffs at interval boundaries are exactly the corresponding discounted stocks, even later when the guard becomes negative; the payoff integral does not depend on its sign. At intermediate dates deletion of previously offered mass \(O(h)\) perturbs conditional payoffs by at most \(Ch\). The only potentially negative boundary stock is the passive guard. Active triplet players are exactly indifferent at their own trials: own stock and all three active singleton receipts to them are zero. All other gains from quitting in place of waiting are bounded by \(Ch\) and charged once, except that the guard may have a further bounded gain from quitting after \(L(g)/|D|\). Until it actually quits, that player faces the entire original hazard because it never has a prescribed trial. The probability of reaching its first potentially adverse interval is at most \(\exp[-L(g)/|D|+h]\), uniformly in its deviations. Thus
\[
                 W=1,\qquad R\le Ch+C\exp[-L(g)/|D|].
\]
There is no error from eventual refusal: every deviator faces two rival trials in each interval with hazard at least \((1-e^{-s})/3\). Survival to operational time \(t\) is at most \(C e^{-ct}\), uniformly over deviators. The number of physical dates through \(t\) is \(O(1+t+t/h)\) since each clock has bounded switch frequency. Hence the terminal comparison differs from every sufficiently long finite-horizon comparison by \(O_h(1/N)\), also when the deviation depends on \(N\). Sending \(h\downarrow0\) gives the required logarithmic upper bounds.

## Extracting approximate clocks from arbitrary behavior

Take any profile, let \(\beta\) be its probability of a bad outcome (anything except a triplet solo), and put \(\varepsilon=R+\beta\). Then \(\beta\le1-W\). Let \(M\) bound every physical payoff locally. Stretch each physical date over its unconditional absorption mass in the unit interval, spread each of its exit types uniformly over that date's interval, and assign the residual terminal interval to perpetual waiting. Write \(x=1-e^{-t}\), \(t\) being operational time. True normalized tail stocks equal the remaining receipt numerator divided by \(1-x\). A pure quit at the beginning of any date earns zero, so every physical date boundary numerator is at least \(-R\). Linear interpolation gives the same inequality throughout, including the perpetual tail. Consequently the true stocks \(V_i(t)\) are at least \(-R e^T\) on \(0\le t\le T\).

Let \(q_i(t)\) be the density of a good solo by actor \(i\) in the stretched \(x\) coordinate, evaluated at \(x=1-e^{-t}\). These good densities need not sum to one. We need the sharp finite-window estimate
\[
                 \int_0^T q_i(t)\,(V_i(t))_+\,dt
                 \le e^T(R+M\beta).                              \tag{2}
\]
At a physical date let \(S\) be prior survival, \(h_0\) the probability of an exit, \(k_i\) the probability of \(i\)'s solo, \(p_i\) its own quit hazard, \(u_{-i}\) the probability of any rival quit, \(U_i\) the conditional honest value and \(c_i\) the expected receipt contributed by current exits (all probabilities here except \(S\) conditional on arrival). Then \(|c_i|\le Mu_{-i}\). In a fraction \(\theta\) of the stretched date, \(V_i=(U_i-\theta c_i)/(1-\theta h_0)\), \(q_i=k_i/h_0\), and \(dt=h_0\,d\theta/(1-\theta h_0)\). Ignore zero-mass dates. Integrating through the portion \(\theta_*\) ending no later than \(T\) costs at most
\[
  k_i[(U_i)_++Mu_{-i}]\,\frac{\theta_*}{1-\theta_*h_0}
  \le e^T S p_i[(U_i)_++Mu_{-i}].
\]
The exact antiderivative here avoids a second factor \(e^T\). The sum of \(S p_i u_{-i}\) is at most \(\beta\) by independence. Also \(\sum S p_i(U_i)_+\le R\): on the event that the player's privately drawn honest intended date arrives and \(U_i>0\), discard its intended quit and redraw its honest continuation from that date. These disjoint switches each gain \(U_i\) relative to quitting, without changing the future rival laws. Perfect recall realizes this as a behavioral deviation. The perpetual cell has zero solo density. This proves (2), including sequences with large single-date quit hazards. [Earlier cumulative-mass inequalities](nonsemialgebraic-equilibrium-payoff-set.md#every-equilibrium-on-the-section-gives-a-bounded-path)

For group \(k\) let \(w_k(t)\) be its remaining good mass divided by \(1-x\); let \(Y_k(t)\) be the normalized remaining expected triplet-coordinate receipt counting only good solos, with other groups' good solos paying it zero. Write \(Q_k=\sum_{i\in k} q_i\). Then \(w'_k=w_k-Q_k,\ Y'_k=Y_k-C_{g_k}q^{(k)}\) almost everywhere. Each coordinate of \(Y_k\) differs from its physical \(V_i\) by at most \(M\beta e^t\). Similarly each normalized auxiliary stock differs from \(w_j-w_{j+1}\) by at most \(M\beta e^t\), and \(\sum w_k=1+O(\beta e^t)\). The cyclic lower bounds on those stocks yield
\[
       |w_k-1/3|\le C\varepsilon e^T .
\]
Assume for now \(C\varepsilon e^T\) small, so \(w_k\) stays bounded away from zero. Put \(z_k=Y_k/w_k\). The normalized good part of the guard receipt is exactly \(3\sum_k \ell_k(Y_k)-a\sum_k w_k\). Comparing to the true guard lower bound thus yields \(\sum\ell_k(z_k)-a\ge-C\varepsilon e^T\). Here all \(z_k\) are bounded, being conditional means of bounded singleton columns.

Use the group time
\[
 \tau_k(t)=\int_0^t Q_k(u)/w_k(u)\,du
          =t+\log(w_k(0)/w_k(t)).
\]
It differs from \(t\) by at most \(C\varepsilon e^T\). On its increasing part, \(r_i=q_i/Q_k\) is a simplex rate and the group equation becomes \(dz_k/d\tau=z_k-C_{g_k}r\). Rigorously \(z_k\) is constant on each flat interval and is Lipschitz in \(\tau\) by the chain rule and boundedness of its velocities; define \(r\) by the monotone change of variable almost everywhere in group time. Moreover \(\sum_{i\in k}z_i=g_k-1\) exactly by the column sums. Set \(E=C\varepsilon e^T\), increasing \(C\) if necessary. Throughout the window,
\[
                z_i\ge-E,\qquad \int r_i(z_i)_+\,d\tau\le E .
                \tag{3}
\]
For the integral use (2), \(d\tau=Q_k\,dt/w_k\), \(z_i=Y_{k,i}/w_k\), and \(|Y_{k,i}-V_i|\le M\beta e^t\). The extra integral is bounded by \(C\beta\int_0^T e^t\,dt\le C\beta e^T\).

## Tracking a triangular clock through its switches

Fix one group, drop its subscript, and work in its stock plane \(\sum z_i=g-1\). On the part of the group window with one unit of future time left, its distance from the boundary of the nonnegative triangle is \(O(\sqrt E)\). Indeed the speed of \(z\) is bounded uniformly. If all its coordinates at a time exceed \(b>0\), they stay at least \(b/2\) on a following interval of length \(\min(1,b/(2B))\), with \(B\) a common speed bound. The rates sum to one, so summing (3) bounds \(b\min(1,b/(2B))/2\) by \(3E\). Combined with coordinate lower bounds and the exact sum, this gives the distance assertion by projection. More generally the distance to the particular edge \(F_i=\{z_i=0,\ z\ge0,\ \sum z=g-1\}\) is at most \(C[(z_i)_++E]\); set that coordinate to zero and clip and renormalize the remaining coordinates on their line segment. For example one can clamp one other coordinate to \([0,g-1]\) and set the last by the sum, with the stated error.

There is a smooth circle-valued function \(\Phi\) on a fixed relative neighborhood of the triangle boundary that agrees with its true normalized log-time phase on every edge. Here and below its derivative means the scalar differential in the local lift to \(\mathbb R\). To construct it, on each edge interior extend the smooth phase locally in the normal direction. At a vertex use affine coordinates along the two independent incident rays; if the smooth one-sided local lifts on those axes are \(f_1(s),f_2(t)\), chosen with common initial value \(\phi_0\), extend by \(f_1(s)+f_2(t)-\phi_0\). Their explicit logarithms extend smoothly across the endpoint on a small interval. Glue the circle embeddings of these local extensions by a smooth partition of unity, then normalize their sum to unit length; on the boundary they all equal the same unit vector, so nearby the denominator is bounded away from zero. Normalizing triangle stocks by \(g-1\) first shows the neighborhood and first two derivative bounds can be taken uniformly for the gains in question, by the explicit smooth log formulas and compactness. No real-valued single lift around the whole boundary is needed.

On the entire edge \(F_i\), including both vertices, \(D\Phi(z)[z-C_ge_i]=\omega\), by the edge formula and continuity. The \(C^2\) bound therefore gives
\[
  |D\Phi(z)[z-C_ge_i]-\omega|\le C[(z_i)_++E]
\]
throughout the approximate path. For points close to that edge use the preceding distance estimate and a bounded derivative in the neighborhood; if the distance is bounded away from zero the estimate follows from boundedness. Multiply by \(r_i\), sum, and integrate (3). Up to physical operational time \(U\) when \(T=U+3\), the lifted phase differs from its initial phase plus \(\omega t\) by at most \(C(1+T)E\), including the difference of group time \(\tau\) from physical time \(t\). From each \(z\), choose a nearest boundary point. The bounded derivative of \(\Phi\) and the Lipschitz boundary parametrization show that the stock at its measured phase is \(O(\sqrt E)\) from \(z\). Thus the three true stock vectors in (3) stay within \(C[\sqrt E+(1+T)E]\) of the three boundary trajectories whose starting phases are \(\Phi(z_k(0))\) and whose constant speeds are \(\omega_k\).

Choose \(U\) from (1). If \(E(1+T)\) is smaller than a sufficiently small constant depending on \(\delta\), the three trajectories reach a negative guard with a fixed margin by \(U\); their nearby stocks would then contradict the physical inequality \(\sum\ell_k(z_k)-a\ge-C\varepsilon e^T\). Smallness of \(E\) also ensures the group-time lookahead required in the distance bound. Consequently
\[
 R+(1-W)\ \ge\ \varepsilon\ \ge\ \frac{c_\delta e^{-T}}{1+T}.
\]
If the smallness assumptions used in deriving (3) fail, this weaker inequality holds immediately after decreasing \(c_\delta\). The max gap differs from the sum by at most a factor two. Taking logarithms, multiplying by \(|D|\), and then sending \(\delta\downarrow0\) gives the matching lower logarithmic limit. For the limsup-horizon formulation the terminal gap is a lower bound for the fixed-profile limsup gap: fix each deviation first, take the limit of its bounded expected averages, then take the supremum. The calendar upper bound was uniform in the deviation, giving the same exponent without interchanging a horizon limit and that supremum.

The quantitative extraction assumes no stationarity, finite memory, vanishing per-date hazards, or restriction on simultaneous quitting under the prescribed profile. The physical deviations tested are unilateral as required. Independent readers reconstructed the guard geometry, the extension of phase through vertices, the finite-window stock estimates and the resulting exponential bounds. These are paper proofs; the prior Lean checks concern the original guard game and do not encode this rate.
