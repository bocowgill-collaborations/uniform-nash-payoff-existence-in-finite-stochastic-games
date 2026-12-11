# A unilateral quit or a pair of simultaneous marks

**Paper theorem, December 11, 2026.** There is one public live state and finitely many permanent absorbing states. Three distinct players \(A,B,C\) have two actions each. Absorption occurs precisely when \(A\) quits or when \(B,C\) both mark. Other players have arbitrary finite action sets. Their actions, jointly with the three controllers' actions, can affect all absorbing rewards and all live stage payoffs. The game has a uniform Nash payoff in the full sense of Formal Conjectures #7957. The construction uses independent behavioral randomization and works against arbitrary behavioral deviations simultaneously at every sufficiently large horizon. A state that starts absorbed pays its specified vector.

This proof uses Solan's clipped one-stage payoff and independent-opponent upper minmax theorem. It extends the special three-player argument to prize selectors that can affect both their own and all controllers' terminal receipts. The result concerns this particular absorption rule. The general finite stochastic game question remains open in this work.

**Verification and literature.** Two independent readers reconstructed the endpoint selection at the safe edge and the fast-absorption incentive estimates. No Lean theorem is claimed. The positive-recursive specialization also follows from Solan and Vieille’s nonrectangular-component theorem. Their assumptions include zero live rewards and positive absorbing rewards. The case with only three players follows from Solan’s 1999 theorem. Priority for the signed case with arbitrary selectors has not been established. [Solan and Vieille, Theorem 2.8](https://arxiv.org/abs/2512.04306) · [Solan, 1999](https://doi.org/10.1287/moor.24.3.669)

## Data and two facts about punishments

Let \(a,b,c\) be the probabilities of \(A\) quitting, \(B\) marking and \(C\) marking. Write \(w\) for the product of the remaining players' marginals. The absorption probability is \(e=a+(1-a)bc\). Write \(Q(b,c,w)\) for the mean permanent receipt conditional on an \(A\)-quit (including simultaneous donor marks), and \(D(w)\) for the receipt from a double mark when \(A\) waits. Put \(B=aQ+(1-a)bcD\), the unconditional absorbing contribution. Let \(h\) be the multilinear expected stage reward at the live state. Absolute rewards are bounded by \(M\). The game pays \(h\) at the stage of transition and the permanent reward from the next date. Switching this convention costs at most \(2M/N\). Let \(m_i\) be the true uniform upper minmax against independent behavioral opponents from the live state.

We use two results. First, with current stage discount weight \(\lambda\), the physical discounted upper minmax converges to \(m_i\). Solan's auxiliary clipped objective for stationary products is
\[
 V_i(p)=\frac{\lambda\min(h_i(p),m_i)+(1-\lambda)B_i(p)}
                   {\lambda+(1-\lambda)e(p)} .
\]
Against **every** product \(p_{-i}\), \(\max_{p_i} V_i(p_i,p_{-i})\ge m_i-o(1)\), with the error uniform in the product. This is precisely Solan's Theorem 4.5 proof, Step 2 in §§7–8 applied to the full physical game. No fictitious frozen-selector game supplies these floors. [Solan, pp. 684–688](https://www.math.tau.ac.il/~eilons/three.pdf#page=16) · [Neyman, §3 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

Second, a finite profile stopped on absorption or a public live alarm/deadline can be evaluated provisionally at \(m_i\) on a live stop, separately for each player. If honest live stops have probability \(o(1)\), bounded provisional regret \(o(1)\) for every unilateral deviation suffices for uniform Nash. Give the rare public stop event a deterministic identifying function. Under a unilateral deviation the chance of stopping with the wrong identity tends to zero, by the finite public-history identification inequality. On the actual live stop use the identified player's uniform upper-minmax punishment. For each fixed finite profile choose \(N\) sufficiently large compared with all stopping dates and punishment thresholds. This converts the provisional comparisons to both uniform average inequalities with one strategy profile for all such \(N\). Select one convergent subsequence of bounded honest root vectors. [Physical timeout and identification](minmax-timeout.md)

## Selector security and the calibrated fixed point

At a safe product write \(s=(b_0,c_0)\) with \(b_0c_0=0\). For any one selector \(k\) and fixed independent marginals \(w_{-k}\), there exists one own mixed action guaranteeing \(m_k\) simultaneously in the three rows
\[
 h(0,s,w),\qquad Q(s,w),\qquad D(w).
\tag{1}
\]
To see this, prescribe arbitrary nonnegative weights \(\beta_L,\beta_Q,\beta_D\) summing to one, first with \(\beta_L>0\). Set \(a_\lambda=\lambda\beta_Q/\beta_L\) for small \(\lambda\). Choose \((b_\lambda,c_\lambda)\to s\) with product exactly \(\lambda\beta_D/\beta_L\). At a positive coordinate keep it fixed and adjust the other. At the origin take the two equal square roots. When the desired product is zero use \(s\). Repeat independently these physical controller marginals and \(w_{-k}\). The date's absorption probability and the probability of survival are independent of \(k\)'s action, and rivals ignore the past. Its best discounted payoff is the maximum over its pure actions of the stationary ratio with unclipped \(h\). The three coefficients of \(h,Q,D\) converge to the chosen weights. Hence the maximum of this weighted row against \(w_{-k}\) is at least \(m_k\). Continuity handles \(\beta_L=0\). Finite matrix minimax now supplies (1). The feasible correspondence in \(k\)'s action is nonempty, compact and convex, with closed graph in \((s,w_{-k})\).

For a general pair \(b,c\), put \(s=((b-c)^+,(c-b)^+)\). This is a continuous retraction onto the safe pairs. Let \(t=t_\lambda(e)\) be continuous with values in \([0,1]\), equal to one for \(e\le\sqrt\lambda\), zero for \(e\ge2\sqrt\lambda\). Find a product as follows.

* Each of \(A,B,C\) best responds to its *actual* rivals for the clipped objective \(V_i\).
* Each selector \(k\) chooses \(z_k\) feasible in (1) at \((s,w_{-k})\) and \(y_k\) maximizing its actual, unclipped discounted objective against the current physical rivals. Its updated physical marginal is \(w_k=t z_k+(1-t)y_k\).

The owner's denominator is positive and affine in its action, and the numerator is concave there. Its maximizers form a convex, compact correspondence with closed graph. Each proposal maximizes an affine objective since \(e\) is independent of that selector. The security response requires only the closed graph, and the marginal update is a separate continuous response. Kakutani on the finite product of all simplexes and intervals yields a fixed point for each \(\lambda\). Physical draws across players are independent. All functions of a selector's own action below are evaluated against the same actual product of its opponents.

At such a point write \(P_i=V_i\) for a controller. Thus \(P_i\ge m_i-o(1)\). For a pure own action \(d\), write \(B_i(d),e(d)\) for the conditional physical test against prescribed opponents. Uniformly over these products,
\[
 B_i(d)-e(d)P_i\le O(\lambda).
\tag{2}
\]
This follows directly from the optimality of \(P_i\) against the pure probe. For every supported own action the left side is also at least \(-O(\lambda)\), even when its probability tends to zero. In fact, after the optimal ratio is subtracted, the function maximized over a controller's unit interval \(p_i\) is
\[
 (1-\lambda)[B_i(p_i)-e(p_i)P_i]
 +\lambda[\min(h_i(p_i),m_i)-P_i].
\]
The first term is affine. The second has Lipschitz constant at most \(2M\lambda\). At an interior maximizer the absolute slope of the first is at most \(2M\lambda\), and its value there is \(O(\lambda)\). This controls both endpoints. At a boundary maximizer the sole supported action has its equality directly. This argument avoids treating a clipped-payoff maximizer as an ordinary mixed Nash best response on every support action.

Take a subsequence on which all products, payoffs and relevant ratios converge, allowing an infinite limit for \(e/\lambda\). Let \(G_i=\lim P_i\).

## Fast absorption

Suppose \(e/\lambda\to\infty\), and let \(U=B/e\). Then \(P_i-U_i=o(1)\) for each controller. Every selector also has \(U_k\ge m_k-o(1)\). When the limiting hazard is positive, eventually \(t=0\); optimality of \(y_k=w_k\) in the physical discounted objective and convergence of minmax prove the claim. When \(e\to0\), the rivals' donor product approaches its safe projection, and the terminal reward vector conditional on absorption is exactly \((a/e)Q+(1-a/e)D\). Security of \(z_k\) at the projection gives its conditional terminal receipt at least \(m_k-o(1)\); optimality of \(y_k\) in the physical discounted objective gives at least this same lower bound up to \(O(\lambda/e)\). Linearity in \(w_k\) proves the assertion.

Choose deterministic lengths \(T\) with \(Te\to\infty,\ T\lambda\to0\), and in the case \(e\to0\) also \(Te^2\to0\); for example take \(T=\lceil L/e\rceil\) with \(L\to\infty\) slowly. Repeat the fixed product until absorption or deadline. Controller \(i\)'s Bellman excess (2) telescopes to at most \(O(T\lambda)\) at the constant price \(P_i\). A terminal live fallback \(m_i\) costs \(o(1)\) once.

If \(e\) has positive limit, the selectors use actual discounted best responses, so their unclipped discounted prices also satisfy (2) and differ from \(U_k\) by \(o(1)\). The same constant-price argument applies. If \(e\to0\), monitor each selector's cumulative score
\[
 S_k(d)=B_k(d)-e U_k.
\]
Its prescribed mean is zero and its absolute size is at most \(2Me\). Stop after the first upper crossing on a live observation, or at the deadline. For an honest selector the stopped sum is a martingale with maximal crossing probability \(O(Te^2/\xi^2)\) for threshold \(\xi\). Choose \(\xi\downarrow0\) slowly. Against a deviating selector, through and including the first stop or absorption, the sum of its own chosen scores is at most \(\xi+2Me\) pathwise. Conditional on that player's action, the expected increment in provisional terminal value, at constant price \(U_k\) for a continued test, equals the score. Telescoping therefore bounds its gain under any behavioral deviation; replacing the terminal live price by \(m_k\) costs at most \(o(1)\). Other players' alarms simply truncate the same comparisons. Honest live stops occur with probability at most \((1-e)^T\) plus the honest crossing bound. The finite-prefix argument applies.

## Slow absorption and endpoint selection

Now suppose \(e/\lambda\to k<\infty\). The selected marginals have \(t=1\) eventually, and every selector's three rows (1) at the limiting safe product cover its floor. Let \(x=(0,b_0,c_0,w^*)\) be that product. Inequality (2) gives for each controller's pure probe with positive hazard at \(x\) a conditional absorbing payoff at most \(G_i\). All probes consequently satisfy
\[
 B_i(x_{-i},d)+(1-e(x_{-i},d))m_i\le G_i.
\tag{3}
\]
For selectors all unilateral hazards at \(x\) vanish.

When \(k=0\), the clipped formula gives \(G_i=\min(h_i(x),m_i)=m_i\). Thus every player receives at least its floor from the safe flow, and every pure unilateral probe's genuine absorbing reward plus surviving minmax is at most that player's flow. Repeating the safe product with the empirical action tests and minmax punishments of Solan's Lemma 5.1 gives a uniform equilibrium. The lemma applies to all actual players. [Solan, pp. 677–678](https://www.math.tau.ac.il/~eilons/three.pdf#page=9)

When \(0<k<\infty\), take a limit \(\theta=\lim a/e\), and set \(q=Q(b_0,c_0,w^*)\), \(d=D(w^*)\), \(u=\theta q+(1-\theta)d\). The clipped formula gives
\[
 G_i=\frac{\min(h_i(x),m_i)+k u_i}{1+k},
 \qquad u_i\ge G_i\ge m_i
\tag{4}
\]
for all controllers. If \(\theta=1\) choose \(r=q\); if \(\theta=0\) choose \(r=d\). In either case (4) gives \(r_i\ge G_i\).

For \(0<\theta<1\), both types occur with positive probability eventually. The supported \(A\)-quit has hazard one and limiting receipt \(q\), so equality up to \(O(\lambda)\) in (2) gives \(q_A=G_A\), and (4) gives \(d_A\ge G_A\). If \(b_0=0\), the donor \(B\)'s mark is supported eventually and its conditional hazard is \(a+(1-a)c\). Since \(bc/\lambda\to k(1-\theta)>0\) and \(b\to0\), we have \(c/\lambda\to\infty\), and \(a/c\to0\). Divide the supported (2) estimate by the conditional hazard. Its terminal receipt tends to \(d\), so \(d_B=G_B\) and (4) gives \(q_B\ge G_B\). The same argument applies to \(C\) when \(c_0=0\). At the corner this covers every controller with either endpoint. On either open or closed outer edge, only the controller with positive limiting marking probability remains. By (4), at least one endpoint covers that remaining coordinate. Select it. Every selector is covered by either endpoint because of (1).

We have a single genuine minimal exit \(r\) at \(x\) whose vector covers the three \(G_i\) and all selector floors. When \(r=q\), it is \(A\)'s unary quit. When \(r=d\) and the donor pair is zero, it is a composite double mark. When \(r=d\) and one donor has positive baseline probability, it is the other donor's unary mark, with positive success probability. The vector covers all the genuine probe values (3), including rival unilateral exits that could end the game immediately.

For completeness, use \(x\) and repeat this one chosen exit at fine mesh. For \(q\), let only \(A\) quit with probability \(p\), with limiting donors and selectors as in \(x\). For \(d\) at the corner, take the two independent marking probabilities \(p,p\); on an edge keep the positive donor at its baseline and let the missing donor mark with probability \(p\). Keep \(A\) waiting in the \(d\)-case. The honest conditional terminal mean is **exactly** \(r\) in each construction, and one-date hazard \(h_p\) is respectively \(p,p^2\), or \(p\) times the positive donor probability. Use \(T=\lceil L/h_p\rceil\) with \(L\to\infty\) slowly. On any off-support action, stop if still live, charging its actual terminal-or-floor comparison. All actual rival products are within \(O(p)\) of the baseline, giving cost at most \(r_i+O(p)\) by (3) and selector security.

For supported actions let \(S_i(j)=B_i(j)-e(j)r_i\) under this physical product. In the \(q\)-test, the active quitter has zero score on both actions; all other players' scores are \(O(p)\) because their action cannot trigger another exit on support. In a \(d\)-test both donors and the waiting controller have zero supported scores, since every absorption pays \(d\) after averaging the fresh selectors. A selector's score is \(O(h_p)\). Thus all supported scores have prescribed mean zero, and are bounded by a constant times \(h_p\) in every construction. Stop on a live first upper crossing at threshold \(\xi\). With \(Th_p^2/\xi^2\to0\), the honest alarm probability tends to zero; the honest timeout probability is at most \((1-h_p)^T\). For a deviator the sum of charged supported scores up to the first absorption, crossing, deadline or off-support detection is bounded by \(\xi+O(h_p)\). At a supported stop the replacement of \(r_i\) by \(m_i\) on survival cannot raise the payoff. At its first off-support action the terminal-or-floor cost is charged instead of that date's score, just once. Telescoping and physical timeout identification finish the proof, including suppression of every voluntary mark. With finitely many punishments and a fixed finite prefix for each required accuracy, the horizon threshold is common to every unilateral deviation.

**Why a fixed outsider product without security is insufficient.** At a forced quit rate \(a>0\), give donors \(+I,-I\) at a quit, with \(I\) the indicator of unequal marks, and both zero at a double mark. Give \(A\) zero on a quit and one on a double mark. In the proper terminal best-response subgame the unique donor equilibrium has \(b=c=\sqrt a/(1+\sqrt a)\): equating the wait receipt \(c\) and the mark receipt \(a(1-c)/(a+(1-a)c)\) gives this root, and the two donors have opposite strict preferences on each side. The double-mark share is \((1-\sqrt a)/2\). Suppressing every quit gives \(A\) one and a gain of at least \(1/2\) at every \(a\). This rules out this forced-rate selection on its own. It is compatible with the free equilibrium theorem proved above.

## What changes with a longer conjunction

Suppose absorption occurs if \(A\) quits or all of \(n\ge2\) donors mark. The geometry above proves the same slow-branch endpoint conclusion whenever at most one donor has positive limiting marking probability (and all outside selectors' three rows have been secured). Indeed, on a positive-mass \(D\) branch, the product of all donor marginals is asymptotic to a positive multiple of \(\lambda\). For each donor with marginal \(b_i\to0\), its conditional mark hazard from other donors is then asymptotic to a positive multiple of \(\lambda/b_i\). This dominates \(\lambda\) and the quit hazard, giving \(d_i=G_i\). With two already-positive donors the previous convex-average argument does not select one endpoint that covers both.

There is a separate donor security calculation that may address this conflict. Fix all other selectors, and a safe product for the other donors at which at least one other donor has zero marking probability. Vary only donor \(i\)'s own marking probability \(p\). There exists one \(p\) such that
\[
 h_i(p)\ge m_i,\quad Q_i(p)\ge m_i,\quad p(D_i-m_i)\ge0 .
\]
Here \(h_i(p)\) and \(Q_i(p)\) use precisely the fixed safe opponents' donor marginals and selector product; \(h\) uses \(A\) waiting, and \(D_i\) averages the fixed selectors. To prove it, take arbitrary weights \(\beta_L,\beta_Q,\beta_D\) with \(\beta_L>0\). For small \(\lambda\) set \(a=\lambda\beta_Q/\beta_L\) and prescribe the product of all *other* donor probabilities to be \(\lambda\beta_D/\beta_L\), while approaching their fixed safe marginals. Hold each positive coordinate fixed and set all zero coordinates equal to the requisite root (or leave them at zero if the desired product is zero). In the resulting stationary game the payoff of \(i\) against its stationary opponents is the unclipped discounted ratio. Its maximum is at least the physical discounted upper minmax. Subtract \(m_i\), multiply by the positive denominator and by \(\beta_L/\lambda\). The rescaled denominator is bounded uniformly in own \(p\), the minmax error tends to zero, and the resulting limit inequality is
\[
 \max_{p\in[0,1]} \big\{\beta_L(h_i(p)-m_i)+
 \beta_Q(Q_i(p)-m_i)+\beta_D p(D_i-m_i)\big\}\ge0 .
\]
Continuity permits \(\beta_L=0\); finite matrix minimax gives the simultaneous inequalities. In particular, if \(D_i<m_i\), this same result requires \(p=0\) and certifies both \(h_i(0)\) and \(Q_i(0)\). A calibration simultaneously preserving all donors' necessary physical best-response comparisons is still required for a theorem with arbitrary \(n\).
