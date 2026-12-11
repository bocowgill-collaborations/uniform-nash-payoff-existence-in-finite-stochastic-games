# The stationary regret gap on an odd ring of paired exercise owners

There are \(n\ge3\) roles, indexed modulo \(n\), each held by two players. At the single live state every player independently chooses whether to quit. A nonempty quitting coalition \(J\) ends the game. A quitter earns zero. A waiting player \(i\) in role \(j\) receives the permanent payoff
\[
 -{\bf1}_{\{\text{its sibling quits}\}}
 + |J\cap\{\text{players in role } j+1\}|
 -c\,{\bf1}_{\{\text{both players in role }j-1\text{ quit}\}},
 \qquad 0<c<1 .
\]
The live flow is \(-1\) to everyone unless specified otherwise. The exercise-stage reward can follow either of the usual conventions since changing one bounded date has vanishing average cost. For a stationary product \(p\) let \(r(p)\) be the upper limit as \(N\to\infty\) of the maximum, over players and unilateral behavioral deviations, of the gain in expected \(N\)-stage average payoff.

**Theorem.** If \(n\) is odd, then
\[
 \frac{\min(c,1-c)^2}{16384\,2^n}
 \ \le\ \inf_{p\ {\rm stationary}} r(p)\
 \le\ \min\left\{\frac{1}{4\cdot2^n-6},\frac{1}{2n(2n-1)}\right\}.
 \tag{1}
\]
In particular the sharp exponential order is \(2^{-n}\) for fixed \(c\), allowing different stationary probabilities for the two members of any role. For even \(n\), making both players in every other role quit certainly and all remaining players wait is an exact terminal equilibrium. If the live flows are arbitrary constants \(\ell_i\), the lower bound in (1) must be truncated at the all-wait regret \(\max_i(-\ell_i)_+\). All other estimates persist. The result bounds stationary implementation of the equilibrium, rather than the existence of a history-dependent equilibrium.

## Deviations against stationary rivals

Let \(x_j,y_j\) be the two probabilities at role \(j\), \(s_j=x_j+y_j\), and \(H=1-\prod_i(1-p_i)\). For player \(i\) write \(h_i=1-\prod_{k\ne i}(1-p_k)\). If \(i\) is the \(x_j\)-player, define
\[
 F_i=s_{j+1}-y_j-c x_{j-1}y_{j-1}.
\]
Use \(x_j\) instead of \(y_j\) in this expression for the other player. This is the unconditional one-date contribution to \(i\)'s terminal receipt when it waits. When \(H>0\), its honest limiting average is \((1-p_i)F_i/H\). Against rivals of positive hazard, waiting forever pays \(F_i/h_i\); quitting now pays zero. The difference between the former payoff and the honest payoff is \(p_i F_i/(Hh_i)\) because \(H=p_i+(1-p_i)h_i\). A fixed planned quitting date interpolates between these two pure deviation payoffs. A behavioral deviation is a lottery of planned quitting dates against these rivals: before first exercise the only public action history consists of unanimous waiting. Since the rivals' hazard is positive, uniformly over every deviation the expected time before absorption is bounded by \(1/h_i\). Therefore the maximum limiting finite-horizon regret for this player is exactly
\[
 \max\left\{\frac{(1-p_i)(-F_i)_+}{H},\
             \frac{p_i(F_i)_+}{Hh_i}\right\}.
 \tag{2}
\]
The uniform bound permits the deviation to depend on the evaluation horizon. If \(H>0\) and \(h_i=0\), player \(i\) is the sole volunteer and \(F_i=0\). Below, inequalities obtained by multiplying (2) by its denominators hold also for that player since their left sides are zero. If \(H=0\), handle the all-wait profile directly using its stated regret.

Write \(r=r(p)\), and assume \(H>0\). Two consequences of (2) are
\[
 (1-p_i)(-F_i)_+\le rH,\qquad p_i(F_i)_+\le rHh_i.
 \tag{3}
\]

## Products with all hazards bounded away from one

Put \(M=\max_i p_i\), assume \(M\le1-\delta\) with \(0<\delta<1\), and define
\[
 a_j=s_j/H,\qquad K=\sum_j a_j\ge1,\qquad f_i=F_i/H .
\]
The lower bound on \(K\) is the union bound for the probability of any quit. The first inequality in (3) gives \(f_i\ge-r/\delta\). Adding these two inequalities within role \(j\), and using \(cx_{j-1}y_{j-1}\ge0\), gives \(2a_{j+1}-a_j\ge-2r/\delta\).

Set \(b_j=a_j+2r/\delta\), \(B=\sum_j b_j\), and \(d_j=2b_{j+1}-b_j\). Then \(d_j\ge0\) and \(\sum_jd_j=B\). The cyclic inverse recursion is
\[
 b_j=\frac{1}{2^n-1}\sum_{k=1}^{n}2^{n-k}d_{j-k}.
\]
Consequently \(b_j\ge B/(2^n-1)\). For fixed \(B\), the vector \(b\) is a convex combination of the images of the \(n\) points \(d=B e_j\). Each such image has coordinates \(B2^k/(2^n-1)\), \(0\le k<n\), in some order. Convexity of \(b\mapsto\sum_j1/b_j\) yields
\[
 \sum_j\frac1{b_j}\le \frac{2^n-1}{B}\sum_{k=0}^{n-1}2^{-k}
 =\frac{(2^n-1)(2-2^{1-n})}{B}.
 \tag{4}
\]
If \(r\ge\delta K/[4(2^n-1)]\), retain this lower bound. Otherwise \(2r/\delta\le b_j/2\) and \(a_j\ge b_j/2>0\) everywhere.

The player of larger hazard in each role also has the larger \(f_i\), since its sibling's hazard is the subtracted quantity. Either player can be selected at a tie. Its own hazard is at least \(Ha_j/2\), and \(h_i\le H\), so (3) bounds both signed \(f_i\) in that role above by \(2r/a_j\). Also \(2x_j y_j\le x_j+y_j\), which gives
\[
 (1-c)K
 \ \le\ \sum_i f_i
 = K-\frac{2c}{H}\sum_j x_jy_j
 \ \le\ 4r\sum_j\frac1{a_j}
 \ \le\ \frac{16r(2^n-1)}{K}.
\]
The last inequality uses (4) and \(B\ge K\). In either case,
\[
 r\ge\frac{\min\{\delta/4,(1-c)/16\}}{2^n-1}.
 \tag{5}
\]
This estimate allows all role and sibling asymmetries.

## Products with a nearly certain quit

Set \(\kappa=\min(c,1-c)/64\). Suppose \(M>1-\kappa\) and
\(r<\kappa^2/(4\cdot2^n)\). Call a role high if both its hazards are at least \(1-2\kappa\), and low with bound \(b\) if both are at most \(b\). At a role with \(x\le y\) the corresponding comparisons satisfy \(F_y-F_x=y-x\). If \(x<y\), (3) gives
\[
 y-x\le (F_y)_++(-F_x)_+
 \le r/y+r/(1-x)\le 2r/(y-x).
\]
Thus \(|x-y|\le\sqrt{2r}<\kappa\), including actual ties, and some role is high.

Proceed backwards around the ring. Each high role \(j\) has a low predecessor with bound \(b_0=2r/(1-c)\): either predecessor's \(F_i\) is at least \(2(1-2\kappa)-1-c\ge(1-c)/2\). Use (3) and \(Hh_i\le1\). Whenever \(j\) is low with bound \(b\le\kappa\), inspect its predecessor. If one probability there is at most \(1/2\), its \(F_i\ge-2r\) gives the sibling's probability at most \(2b+2r<1/2\). Applying the same argument to that sibling proves the predecessor is low with bound \(2b+2r\). If both probabilities exceed \(1/2\), both \(F_i\le2b-1/2<-1/3\). Then (3) forces both probabilities to exceed \(1-3r\), and the predecessor is high.

Throughout a complete circuit every low bound is at most \(2^n(b_0+2r)<\kappa\). This follows from the recurrence \(b\mapsto2b+2r\) starting again at \(b_0\) after each high role and \(1-c\ge64\kappa\), \(\kappa\le1/128\). Two consecutive low roles \(j,j+1\) preclude a high predecessor at \(j-1\). Indeed (3) gives \(F_i\ge-2r\) for \(i\) in the low role \(j\), whence \(c\,x_{j-1}y_{j-1}\le2\kappa+2r\). A high predecessor would give at least \(c(1-2\kappa)^2>2\kappa+2r\), since \(c\ge64\kappa\). The circuit from the first high role must therefore alternate high and low, or after two consecutive lows it can never return high. Neither case permits return to the original role on an odd ring. This contradiction proves \(r\ge\kappa^2/(4\cdot2^n)\). For \(M\le1-\kappa\), (5) with \(\delta=\kappa\) gives the same lower bound, completing (1).

## Upper bounds, even rings, and scope

For \(j=0,\ldots,n-1\) assign both siblings the probability \(p_j=t2^{-j}\), \(0<t<1\). For \(j<n-1\), \(F_i=-c p_{j-1}^2=O(t^2)\). For the last role put \(z=2^{-n}\); then \(p_{n-1}=2tz\) and \(F_i=2t(1-z)+O(t^2)\). The total hazard is \(H=4t(1-z)+O(t^2)\), and the rival hazard for this last role is \(h_i=t(4-6z)+O(t^2)\). The numerator \(p_i F_i=4t^2 z(1-z)+O(t^3)\). Formula (2) now gives, in the limit \(t\downarrow0\), precisely \(z/(4-6z)=1/(4\cdot2^n-6)\) for the last role and zero for all others. For the second bound let everyone quit with probability \(t\). Then \(F_i=t-ct^2\), \(H=2nt+O(t^2)\), and \(h_i=(2n-1)t+O(t^2)\). These two constructions bound the infimum; they do not assert attainment or the exact constant at fixed \(n\). Each fixed \(t>0\) has genuinely positive rival hazards. One fixes \(t\) before taking the large-horizon limit in (2).

On an even ring the alternating pure product has \(F_i=-1\) for the certain quitters and \(F_i=2-c>0\) for the waiters. Every potential deviator has a certain rival quit, so these comparisons even hold at each individual horizon if the permanent prize starts on the exercise date. On odd rings (1) instead requires some nonstationarity to meet arbitrarily small regret. Earlier [three-role rotating calendars](three-harm-cycles-calendar.md) and [asymmetric three-pair examples](pair-rotation-outsider-payoffs.md) concern the existence and structure of such schedules. The bound here concerns all stationary products on this specific additive ring. It does not supply a counterexample to uniform Nash payoff existence. This is a paper proof without a numerical search.
