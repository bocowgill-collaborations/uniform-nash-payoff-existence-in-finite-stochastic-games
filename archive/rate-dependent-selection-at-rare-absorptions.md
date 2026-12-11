# Choosing the impatient players from observed absorption rewards

December 11, 2026. Paper results for games with one live state. The selection depends on how products approach a safe point. The intended application is to obtain a physical uniform Nash payoff, with a common behavioral profile across all sufficiently large horizons for each accuracy. All randomizations are independent. The unrestricted existence statement of FC #7957 remains open.

## A sufficient test on the closure of the rare product graph

Use the notation of the [rectangular absorption argument](uniform-equilibrium-with-rectangular-absorption.md). At a product \(x\), let \(h\) be the one-step absorption probability, \(b_i\) the mean permanent prize multiplied by the absorption indicator, and \(g_i\) the expected current reward. Subscripts \(a\) denote a pure override by player \(i\). Write \(m_i\) for the physical uniform independent-opponents upper minmax and
\[
 c_i(x)=\max_a[b_{ia}+(1-h_a)m_i],\qquad d_i(x)=c_i(x)-g_i(x).
\]
For \(h>0\) set
\[
 r_i(x)=b_i/h,\qquad
 S_i(x)=h^{-1}\sum_a x_i(a)(b_{ia}-h_a r_i(x))^2 .
\]
A rare triple \((x,r,S)\) is a limit of points of this graph with \(h\to0\). Call it admissible if \(r_i\ge c_i(x)\) for every \(i\). All quantities are bounded because \(|b_{ia}|\le Kh_a\) when \(K\ge1\) bounds rewards.

**Theorem 1.** A uniform Nash payoff exists if some safe product has \(g\ge c\), or if every admissible rare triple has a player \(k\) for which
\[
 d_k(x)>0,\qquad S_k=0\quad\text{or}\quad r_k=c_k(x)
\]
where the positive deficit is required in either alternative. Different approaches to the same safe point may give different choices of \(k\).

**Proof.** The safe-product branch is the [public occupation and punishment result](patient-discounts-at-unilateral-absorbing-actions.md). Suppose it never applies. Fix positive numbers \(\xi_i,\delta\). For \(0<t<1\) replace the denominators \(h\) in the definitions of \(r\) and \(S\) by \(h+t^2\), including the occurrence of \(r\) inside the squared score, and denote these continuous approximations by tildes. They satisfy \(|\tilde r_i|\le K,\ 0\le\tilde S_i\le4K^2\). At a proposed product choose
\[
 u_i=\frac{\xi_i(d_i)_+}{\delta+\tilde S_i},\quad
 w_i=\frac{u_i}{t+\sum_j u_j},\quad
 \lambda_i=t^2+(t-t^2)w_i .
\]
Freeze these numbers while computing each Bellman best reply at the proposal. Continuity and compactness give a fixed point with each player's supported actions maximizing its Bellman score. Explicitly, use the product correspondence of mixed best replies using the values of perpetual play of the proposed product at the frozen discounts. These values are continuous, and a fixed point is a stationary Nash equilibrium at its selected discounts.

Write \(V_i\) for the equilibrium discounted payoff. With a common reward bound, stationary best replies and discounted upper-minmax convergence give \(V_i\ge m_i-o(1)\). The pure-action Bellman inequalities then give \(V_i\ge c_i(x)-o(1)\). The estimates are uniform over products as \(t\to0\). Bellman equality on support and its honest average give
\[
 |b_{ia}-h_aV_i|\le 2K\lambda_i/(1-\lambda_i),\qquad
 (1-\lambda_i)h(r_i-V_i)=\lambda_i(V_i-g_i)
\]
when \(h>0\); the undivided second identity also holds with \(hr_i=b_i\) when \(h=0\). In particular
\[
 \sqrt{S_i}\le 2K\lambda_i/[(1-\lambda_i)\sqrt h]+|r_i-V_i|
\]
because \(\sum_a x_i(a)h_a^2\le h\).

Take \(t\downarrow0\) at fixed \(\delta\). At a positive-hazard limiting product \(V=r\ge c,m\), and every supported pure score vanishes. This gives the physical conclusion by the [monitored terminal comparison](variance-test-for-rare-absorption-at-nonrectangular-components.md). Its proof applies directly at fixed positive hazard, where honest geometric survival tends to zero with the deadline and honest score alarms have probability zero. At a safe limit some deficit is strictly positive. Its player's \(w_i\) stays bounded below by a positive constant depending on \(\delta\), because all the smoothed variances are bounded and \(\delta\) is fixed. The averaged Bellman equality and \(V_i\ge c_i-o(1)\) give \(h\gtrsim_\delta t\) eventually. Consequently \(\tilde r-r,\tilde S-S\to0\). For the latter, the squared-score correction divided by \(h\) is bounded by a constant times \(\|\tilde r-r\|\), since \(\sum_a x_i(a)h_a^2\le h\).

Extract all limits, giving the superscript \(\delta\), and put \(H_\delta=\lim h/t\in(0,\infty]\). The weights now sum to one and use \(d_i^\delta,S_i^\delta\) without smoothing. With \(1/\infty=0\),
\[
 r_i^\delta-V_i^\delta=(w_i^\delta/H_\delta)(V_i^\delta-g_i^\delta),
 \qquad S_i^\delta\le (r_i^\delta-V_i^\delta)^2 .
\]
Each positive-weight player has \(V_i^\delta\ge c_i^\delta>g_i^\delta\); zero-weight players have \(r_i^\delta=V_i^\delta\). Hence \(r^\delta\ge V^\delta\ge c^\delta,m\).

Now send \(\delta\downarrow0\) along a convergent subsequence. The limit triple is admissible by closedness of the boundary graph. Fix its player \(k\) from the hypothesis. If \(r_k=c_k\), the squeeze \(c_k\le V_k\le r_k\) and the squared bound give \(S_k=0\). In either case \(S_k=0\) and \(d_k>0\). If any \(S_i>0\), the weight ratio satisfies
\[
 \frac{w_i^\delta}{w_k^\delta}
 =\frac{\xi_i(d_i^\delta)_+(\delta+S_k^\delta)}
        {\xi_kd_k^\delta(\delta+S_i^\delta)}\longrightarrow0.
\]
The averaged identity and \(d_k^\delta\ge d_k/2\) give \(w_k^\delta/H_\delta\le4K/d_k\). Thus \(w_i^\delta/H_\delta\to0\), forcing \(r_i=V_i\) and \(S_i=0\), a contradiction. A diagonal sequence of actual products now has hazards tending to zero, all \(S_i\to0\), and \(r\ge c(x),m\). The cited terminal comparison monitors the public scores, assigns a physical uniform punishment at a live alarm, and takes one finite prefix and one punishment tolerance per requested accuracy. It controls every unilateral behavioral deviation at every sufficiently large horizon. Absorbing initial states have their permanent rewards. This proves the theorem.

For specified upper minmax constants the rare-triple hypothesis is first-order over the ordered real field. For example, its negation asks for a point in the boundary graph with \(r\ge c\) and \(S_i>0,\ r_i>c_i\) for each strictly deficient player. The products approaching the point must be common to all coordinates and players. This test can reject games that actually have uniform payoffs.

## Binary quitting games and a necessary polynomial equation for failure

Subtract each player's solo quitting receipt from all its receipts, so its own singleton payoff is zero. Write \(A_{ij}\) for \(i\)'s centered receipt when \(j\) alone quits, \(g_i^0\) for its centered flow at all-wait, and \(D=\{i:m_i\le0\}\). All stage and multiple-quit receipts may be arbitrary. Centering does not change deviations or incentives.

**Theorem 2.** If this game lacks a uniform Nash payoff, \(D\ne\varnothing\) and for every \(\xi\in(0,\infty)^D\) there is \(z\in(0,\infty)^D\) with
\[
 Bz>0,\qquad z_i(Bz)_i^3=\xi_i\quad(i\in D),\qquad B=A_{DD}.
\]
Its normalization \(\theta=z/\sum_{i\in D}z_i\) also satisfies \(A_{iD}\theta\ge m_i\) for every \(i\notin D\).

**Proof.** If \(g_i^0\ge0\) for every player, all wait forever is an exact terminal equilibrium and has the stated uniform property up to the bounded one-stage transition error. Otherwise there is \(g_i^0<0\), and the all-wait rival calendar gives \(m_i\le\max(0,g_i^0)=0\). For \(i\in D\), change only its all-wait flow to \(-1\) inside the artificial discounted fixed point. Its upper minmax remains \(m_i\). Indeed the [binary minmax formula](hybrid-quitting-flux.md) is the minimum of \(\max(0,g_i^0)\) and a term depending only on absorbing receipts. Changing the first argument to zero leaves a nonpositive minimum unchanged. For direct verification of the lower bound used here, take any sequence of stationary rival tuples. At a positive limiting rival hazard, immediate quit or perpetual wait attains at least \(m_i-o(1)\) from the two corresponding receipt formulas. At zero limiting rival hazard, immediate quit yields \(0-o(1)\ge m_i-o(1)\). Other players' flows have stayed at their physical values. Thus everywhere \(V_i\ge m_i-o(1)\), and the one-step inequalities give the original caps.

For \(i\in D\) now use \(u_i=\xi_i/(\delta+\tilde S_i)\), \(w_i=u_i/\sum_{j\in D}u_j\); set \(w_i=0\) for outsiders. Choose discounts as above. The variance uses the physical permanent receipts. A positive-hazard limit again solves the physical game by the monitor. Otherwise the only safe product is all wait. Every \(D\)-player has \(c_i=\max(0,m_i)=0\), so \(V_i-g_i\ge1-o(1)\) nearby for the artificial flow. One such player has \(w_i\ge1/|D|\). Thus the lower bound for \(h/t\) can be taken uniformly in the iterated limits. Repeat the estimates of Theorem 1. Each \(D\)-player satisfies \(r_i\ge V_i\ge0\); each outsider has \(r_i=V_i\ge m_i\) and \(S_i=0\). If some \(D\)-player has \(S_i=0\) in the final limit, the weight-ratio argument gives \(S_j=0\) for everyone and the physical monitor proves existence. Hence under failure every \(D\)-player has \(S_i>0\).

Write \(p_j\) for the single-date quit probabilities. Along actual rare products the probability of two or more quits is \(O(h^2)\), since \(p_j\le h\). After subselection \(p_j/h\to\theta_j\), \(\sum_j\theta_j=1\), \(r=A\theta\), and
\[
 S_i=\theta_i r_i^2 .
\]
Indeed the quit hazard is one, with conditional receipt tending to zero, and the wait hazard is at most \(h\), so its contribution is \(O(h)\). The same formulas apply to an actual diagonal sequence realizing the iterated limits. If \(\theta_i>0\), quitting occurs on support along its tail, whence Bellman equality on quitting forces \(V_i\to0\). Since \(V_i\ge m_i>0\) for outsiders, \(\theta_i=0\) outside \(D\). Throughout \(D\), positivity of \(S_i\) implies \(\theta_i>0\), \(V_i=0\), and \(r_i>0\).

Pass to a subsequence on which \(H_\delta\to H\in(0,\infty]\). The limiting identity yields \(r_i=w_i/H\) on \(D\), because the artificial all-wait flow is \(-1\). Hence \(H<\infty\). Every \(w_i\) here is proportional to \(\xi_i/S_i\), with a common positive factor. We obtain \(\theta_i(B\theta)_i^3=C\xi_i\) for a common \(C>0\). Taking \(z=C^{-1/4}\theta\) proves the equations. Outsiders' floor inequalities follow from \(r=A\theta\) and \(r_i=V_i\ge m_i\). No auxiliary flow is used in the implementing profile.

## Where the cubic test stops

For any \(R_0\) matrix \(B\) of nonzero complementarity degree, the positive equation in Theorem 2 has a solution for every positive target. Here \(R_0\) means the only root of \(t\mapsto Bt^+-t^-\) is zero, with \(t^+,t^-\) the positive and negative parts. The degree is the Brouwer degree of that map around zero. To see the obstruction fix \(s\in[0,1]\). For each real \(t_i\) choose unique \(z_i,w_i\ge0\) with \(z_i-w_i=t_i,\ z_iw_i^3=s\xi_i\). For a fixed \(t_i\) the product is continuous and strictly increasing in the smaller coordinate on the positive half-line from zero to infinity. The pair varies continuously in \(t_i,s\) by this uniqueness and boundedness on bounded sets. The smaller coordinate is at most \((s\xi_i)^{1/4}\), bounding both displacements from \((t_i^+,t_i^-)\). Thus \(G_s(t)=Bz-w\) is a uniformly bounded perturbation of \(Bt^+-t^-\). The latter's norm is bounded below by a positive multiple of \(\|t\|\), by homogeneity and compactness of the unit sphere. On a sufficiently large ball the homotopy avoids zero at the boundary. Nonzero degree gives a root of \(G_1\), producing the positive solution. This argument concerns the equation within \(D\); it does not incorporate inequalities for outsiders.

The implication to investigate is whether selection among the discounted fixed points can escape the all-positive variance branch even where these degree equations are forced. Showing that they are feasible supplies no evidence of physical nonexistence. An independent paper reconstruction checked the two limiting scales, the physical monitoring hypotheses, the artificial flow and minmax formula, the cubic equation, and the degree homotopy. No Lean declaration or new computation accompanies these results.
