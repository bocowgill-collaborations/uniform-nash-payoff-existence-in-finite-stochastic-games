# Interpolating from one protective product can lose the payoff floors

A fixed protective safe product with a non-Q singleton matrix need not protect players during interpolation toward their current safe best replies. The example below gives actual fixed points of that anchored calibration. Their exit rate vanishes, their discount weight is negligible compared with their exit rate, and their limiting singleton lottery pays two strategic players strictly below their physical floors. The example allows arbitrarily many owners who are affordable at the protective product.

## The game and its protective product

There is one live state, any number \(n\ge1\) of binary exercise owners, and two safe-only selectors. Each owner can wait or exercise. Both selectors choose A or B. Any exercise absorbs and its permanent prize starts on the exercise date. Otherwise the state remains live. Actions are simultaneous and public.

Each selector receives the same matrix payoff on a live date or on any exit, with its own choice indexing rows and the other selector's choice indexing columns.

$$
\begin{pmatrix}
0 & -2\\
-1 & 1
\end{pmatrix}.
$$

Every owner receives zero on a live date. Write \(I\) for the indicator that selector 1 chooses A. Upon any exit, an exercising owner receives \(I-3/5\), and a waiting owner receives \((2/5)I\).

Every owner's physical upper minmax is zero. Waiting guarantees a nonnegative receipt. Opponents can all wait and have selector 1 choose B, which makes exercise pay \(-3/5\). Each selector's physical upper minmax is \(-1/2\). Its fair A/B mixture gives this payoff against either opposing label. The fresh draw is independent of whether the owners exercise on the current date, so this guarantees \(-1/2\) in expected average payoff. Conversely the opponents can keep play live and have the other selector assign probability \(3/4\) to A, against which either selector action pays \(-1/2\).

Take the protective product \(w^\dagger=(\mathrm A,\mathrm A)\) for the selectors and waiting for the owners. For either selector, A is a best reply to the other selector's A on every live or singleton row and pays zero. Owners have only one safe action, and the live and rival-singleton rows cover their zero floors. All owners are affordable at this product. Their own solo prices and their receipts from every rival singleton both equal \(2/5\), so the entire centered singleton matrix \(A\) is zero.

In the standard linear complementarity convention, \(A\) is non-Q. For \(q=(-1,0,\ldots,0)\), the system \(x\ge0,\ q+Ax\ge0,\ x_i(q+Ax)_i=0\) has no solution. This convention fixes the coefficient of \(q\) at one. A compactified test allowing that coefficient to be zero can still have homogeneous solutions.

## Fixed points of the anchored interpolation

Keep \(w^\dagger\) fixed as the protective term of the interpolation. The other term for each selector is its true conditional safe best reply against the current rivals. For a positive discount weight \(\lambda\), use the calibration \(t_\lambda(e)=1\) up to total exit probability \(\sqrt{\lambda}\), \(t_\lambda(e)=0\) at and above \(2\sqrt{\lambda}\), and linear interpolation between.

Use the non-Q offset \(q\) above in the auxiliary owners' live flow. At an actual selector product, let \(s\) denote an owner's mean solo price. The owners' physical live flow and physical floors are all zero. Thus owner \(i\)'s artificial live flow is

$$
b_i=d(s+q_i),
\qquad d=\max(0,\min(1,1+s/\eta)).
$$

For small \(\eta>0\), define

$$
s_\eta=\frac{1-\sqrt{1+4\eta}}2,
\qquad
t=\frac35+s_\eta.
$$

Then \(-\eta<s_\eta<0\), \(s_\eta(s_\eta-1)=\eta\), and \(0<t<3/5\). Set each selector's actual A probability to \(t\). Against a rival with A probability \(t\), its pure A payoff is \(2t-2\) and its pure B payoff is \(1-2t\). The same numbers apply to its always-safe discounted comparison since the conditional live and exit payoffs coincide and its choice cannot affect exit probability. B is therefore its unique safe best reply. The proposed product is exactly the independent interpolation of the fixed A labels and these B replies at weight \(t\).

All owners now have solo price \(s=s_\eta\). Owner 1's artificial live flow equals its immediate cash payoff.

$$
b_1=(1+s_\eta/\eta)(s_\eta-1)=s_\eta.
$$

With every other owner waiting, it is indifferent between waiting forever and exercising immediately. For each other owner \(i\), its immediate cash payoff is \(s_\eta\) even if owner 1 also exercises. Its always-wait value is strictly larger. Its artificial live flow \(b_i=d s_\eta\) exceeds \(s_\eta\), and its receipt when owner 1 exercises is \((2/5)t>0\). Hence every other owner waits.

Set \(p_1=(2-t)\sqrt{\lambda}\) and \(p_i=0\) for \(i\ne1\). For sufficiently small \(\lambda\), this is a valid probability, and owner 1's indifference permits it. Total exit probability is \(e=p_1\), so the calibration returns exactly \(t_\lambda(e)=t\). The owner comparisons, selector proposals, and actual marginals therefore satisfy every fixed-point condition of this anchored interpolation.

Along \(\lambda,\eta\downarrow0\), we have \(e\to0\), \(\lambda/e\to0\), and \(t\to3/5\). Every exit is by owner 1. The mean receipt of each selector on that singleton tends to

$$
\frac35\left(-\frac45\right)+\frac25\left(-\frac15\right)
=-\frac{14}{25}<-\frac12.
$$

The fixed A label protects a selector against the old A label of its rival. It does not protect against the actual interpolated rival. Maximizing with respect to one's own safe marginal while holding the actual rivals fixed does not repair the loss incurred by mixing in that old label.

This example excludes an automatic floor-preservation claim for the anchored interpolation. It does not exclude another choice of auxiliary fixed point or a uniform equilibrium. In fact, both selectors choosing B and all owners waiting is an exact Nash profile at every horizon. Each selector then plays a stage best reply, and any owner's sole exercise would replace zero by \(-3/5\).

The distinction is with [calibration using protectors chosen against the actual rivals](uniform-equilibrium-with-three-players-able-to-end-play.md), where each player's protective marginal is recomputed at the candidate product. A single specified selector can also be frozen on its own protective term when protection depends only on its own marginal, as in the [single-selector non-Q proof](non-q-singleton-matrices-with-a-prize-selector.md).
