# A terminal price threshold for exact backward induction

Use the [guarded cyclic game](guarded-cyclic-common-clock.md). At its sole live state there are three contestants, a guard, and a passive residual recipient. For the contestants use units of one eighth of the actual unit prize. A solo quit under Allow pays the quitter one. In this auxiliary finite game all receipts occur at the first departure or at a deterministic deadline; there is no live flow. First departure on the last move gets its actual receipt. Under physical play a forced reward cycle implements each departure mean. The contestant entries of the terminal price at the deadline are \(v_1,v_2,v_3\). Fix any nonnegative bounded terminal price for the guard and any bounded price for the passive recipient.

**Theorem.** For every terminal contestant vector in \([0,1]^3\), every exact subgame-perfect Nash equilibrium in this finite auxiliary game reaches the deadline without departing with probability at least \(1/8\), uniformly in its length. At the terminal point \((1,1,1)\) this probability is one. Yet from the price \((1+e,1,1)\), for every fixed \(e>0\), there are exact finite auxiliary equilibria with timeout probability tending to zero as the horizon grows. Both conclusions allow all unilateral behavioral deviations. The first concerns the backward-induction construction; the original physical game has a uniform Nash equilibrium.

## All backward selections in the cube

Suppose the next live continuation has contestant values \(v\in[0,1]^3\) and nonnegative guard value. At a stage where all contestants wait, let \(a\) be the probability of Allow. An immediate sole quit by contestant \(i\) gives \(a\) plus eight times the probability of a Punish mode other than \(i\), whereas waiting pays \(a v_i\). Thus unanimous waiting requires \(a=1\) and \(v=(1,1,1)\). If some contestant quits with positive probability, the guard strictly prefers Allow since this gives a positive probability of receiving half, whereas every Punish pays the guard zero.

Write \(x,y,z\) for the quit probabilities of contestants 1, 2, 3. Under Allow, contestant 1's wait payoff less its quit payoff is
\[
 F_1=v_1(1-y)(1-z)+4z-2yz-1.
\]
The other two equations are cyclic copies. When \(z=1\), \(F_1=3-2y>0\), so \(x=0\). The equations for the other two then give \(y=1\) (the relevant sign is \(F_2=-1\)), and finally \(z=0\), a contradiction. Thus no hazard equals one. Consequently each player sometimes waits and every \(F_i\ge0\). If \(z=0\), this forces \(v_1=1\) and \(y=0\), and cycling gives all hazards zero and all \(v_i=1\). Every other equilibrium is interior.

For an interior solution \(F_1=0\) is equivalent to
\[
 z=k_{v_1}(y)=\frac{1-v_1(1-y)}{4-2y-v_1(1-y)}.
\]
The map increases in \(y\) and decreases weakly in \(v_1\). Its derivative in \(y\) is \((2+v_1)/(4-2y-v_1(1-y))^2\le3/4\). The three cyclic equations therefore have at most one solution. Let \(d=\max_i(1-v_i)\). The largest hazard \(t\) satisfies \(t\le k_{1-d}(t)\), and the fixed point of this increasing contraction is \(1-(1+d)^{-1/2}\). The previous-stage contestant values are the three immediate quit values \(1-z,1-x,1-y\), since all three mix. Their largest deficit is therefore at most
\[
 1-\frac1{\sqrt{1+d}}\ \le\ d/2.
\]
The same inequality rules out an interior solution at \((1,1,1)\). At that point all wait forever under repeated backward induction. Existence of a mixed Nash at each residual stage and the preceding bounds show inductively that contestant continuation values are unique at every public live history of a given residual length. In an interior stage the unique hazards and guard action also determine its value from the next one. The same holds at all-wait. This justifies the comparison even for history-dependent finite subgame-perfect profiles.

Starting with any \(d_0\le1\), the maximum hazard \(d_1\) on the last stage is at most \(1-1/\sqrt2\). At successively earlier stages it is bounded by \(d_1/2,d_1/4,\ldots\). For each contestant the product of the probabilities of waiting is at least
\((1-d_1)(1-\sum_{k\ge1}d_1/2^k)=(1-d_1)^2\ge1/2\).
Taking the product for the three independently acting contestants gives the stated \(1/8\). On a diagonal terminal value \(v_0\in[0,1)\) the exact recursion is \(v_{k+1}=1/\sqrt{2-v_k}\), and timeout at length \(T\) equals \(\prod_{k=1}^T v_k^3\). This positive survival estimate does not restrict arbitrary Nash profiles of the physical game.

## An arbitrarily small unilateral price increase

At the terminal vector \((1+e,1,1)\), prepend a stage at which only contestant 2 quits, with probability \(t=e/(1+e)\). The guard Allows. Contestant 2 gets one from quitting and from waiting. Contestant 1's wait gives \((1-t)(1+e)=1\); an immediate quit also gives one, including when contestant 2 quits. Contestant 3's wait gives \(1+2t\), whereas an immediate quit gives at most one. The guard strictly prefers Allow. The earlier price is therefore \((1,1,1+2t)\). Relabeling rotates the coordinate with surplus. With \(e_k\) the surplus before the next backward step,
\[
 e_{k+1}=\frac{2e_k}{1+e_k},\qquad
 \frac1{e_k}=1+2^{-k}(1/e_0-1).
\]
For every \(e_0>0\), the attempts \(t_k=e_k/(1+e_k)\) tend to \(1/2\), and \(\prod_{k<T}(1-t_k)\to0\). This specifies an exact subgame-perfect profile from the chosen boundary at every finite \(T\). It uses no outside randomization. For small \(e_0\) the physical prices are precisely \(1/8\) in two coordinates and \((1+e_0)/8\) in the third. The example therefore distinguishes a floor-covering price from a useful choice of floor-covering price, even under unrestricted backward selection. The [finite-prefix implementation](minmax-timeout.md) transfers vanishing timeout to the physical model, fixing a single prefix before choosing the horizon threshold. Its periodic physical equilibrium also follows directly from the [cyclic comparison](guarded-cyclic-common-clock.md).

The uniform lower bound on the cube was independently reconstructed. This is a paper proof. Its scope is one guarded game, and it leaves open the construction of a successful terminal price in an arbitrary game.
