# A single simultaneous date in four-player quitting, using the real payoffs

**Theorem.** Let four players face one live state in an ordinary quitting game. The payoff to a sole quitter is zero and the reward for perpetual continuation is nonpositive for each player. The receipts of the spectators to a singleton may be arbitrary. For a player $i$ and a nonempty rival quitting set $S$, denote the gain from joining by $d_i(S)=r_i(S\cup\{i\})-r_i(S)$. Fix positive $\alpha,u,v,\gamma$. Suppose

* against every singleton rival, the joining gain is $\alpha$,
* each pair $S$ designates one of its two outsiders $f(S)$, who gains $u$ from joining, while the other loses $v$,
* joining all three rivals costs $\gamma$.

All nonparticipant payoffs at simultaneous coalitions are free subject only to these joining-gain differences. The game has an ordinary uniform equilibrium that absorbs on the first date, under any of the 64 ways to designate the outsiders. No public randomization or externally added reward is needed.

**A vertex with a stable set of rival hazards.** Think of the four players as vertices and of each pair as an edge marked towards the triangle that contains it and its designated outsider. Write $h_T$ for the number of edges of the triangle $T$ marked towards $T$. If $h_T=3$, all members of $T$ quit at the first date and the remaining player waits. The three members strictly prefer joining their two quitting rivals and the remaining player strictly prefers staying out.

If all counts are at most 2, their sum of six forces the multiset $2,2,2,0$ or $2,2,1,1$. At a vertex $j$, each of the three others $x$ has a directed edge to $f(\{j,x\})$, which is different from $x$. This directed graph is a three-cycle unless it has a two-cycle. A two-cycle occurs precisely when $j$ is the common vertex of both inward-marked edges in a triangle of count two. Call such a vertex bad. Also $g_j=3-h_{I\setminus\{j\}}$ counts the nonincident pairs that designate $j$.

There exists a vertex $j$ that is not bad and has $g_j\ge2$. For counts $2,2,2,0$, take the vertex opposite the zero triangle. The edge opposite $j$ in each count-two triangle already points inwards, so $j$ cannot be the common vertex of both marked edges there. Its value of $g_j$ is three. For counts $2,2,1,1$, both endpoints of the edge common to the two count-two triangles are opposite count-one triangles. If both were bad, each of the count-two triangles would have to center its two marked edges on one of these endpoints, since any such triangle has only one center. Both triangles would therefore require their common edge to point inwards to them. This is impossible. Either suitable endpoint has $g_j=2$.

**A physical continuation after a suppressed quit.** At the first date instruct $j$ to quit certainly and each of its three outsiders to quit independently with odds $t>0$ solving
$$
              \alpha+(u-v)t-\gamma t^2=0 .
$$
If everyone continued, let all four wait forever. This is a legitimate off-path continuation. Only $j$ can cause this event by a unilateral deviation. Against these waiting opponents $j$ can earn at most zero through any choice of its own subsequent quit time.

With $j$ sure, an outsider compares quitting and waiting based only on its two remaining rivals. When neither quits its gain is $\alpha$; when exactly one quits, one of the choices gives $u$ and the other $-v$ because the directed graph is a three-cycle; when both quit it loses $\gamma$. Thus its expected gain vanishes by the defining equation. For $j$, on every nonempty rival quit set compare the actual two outcomes through $d_j$, and on an empty rival set compare its solo receipt to the continuation cap zero. The resulting quitting advantage is at least
$$
 \frac{3\alpha t+[g_j u-(3-g_j)v]t^2-\gamma t^3}{(1+t)^3}
  =\frac{t\{2\alpha+[(g_j-1)u+(g_j-2)v]t\}}{(1+t)^3}>0 .
$$
There is no profitable unilateral deviation. The actual expected first-stage terminal outcome specifies a single honest target. When the terminal rewards begin on the quit date, the same profile is exactly Nash and attains that target at every finite horizon: after an empty first date the lone deviator's realized per-stage rewards on the remaining no-rival path are all nonpositive. If the physical convention starts the terminal reward one stage later, all comparisons change by at most a common bounded constant divided by the horizon, including on that off-path continuation. The profile gives the stated full uniform inequalities at all larger horizons.

**Arbitrary magnitudes with the same signs.** With arbitrary strictly positive magnitudes in all the specified places, a nonbad seed still has an exact interior equilibrium of its three outsiders. At each outsider the equation for indifference is
$$
 t_{\rm blocker}=\frac{\alpha_i+u_i t_{\rm favorable}}{v_i+\gamma_i t_{\rm favorable}},
$$
where the four coefficients here are the gains in its four cases with this seed present. Composing the three relations gives a fractional-linear map with a strictly positive two-by-two coefficient matrix, hence one positive fixed point. Indeed its fixed-point quadratic has positive leading coefficient and negative constant coefficient, giving exactly one positive root. The three positive odds depend continuously on the payoffs. Computing the seed's expected joining gain, including its true fallback on an empty coalition, gives an exact finite test for that seed. In particular the theorem persists under sufficiently small arbitrary perturbations of all the displayed joining gains, with the zero solo and nonpositive waiting normalization. The strict uniform-magnitude seed comparison supplies the positive margin. This does not show that one of these seeds works for all choices of unrelated magnitudes.

**The original zero-bonus test case.** In [the exact bounded table](near-certain-pair.md) the outsider designations for $12,13,14,23,24,34$ are $3,4,2,4,1,2$. All four gain magnitudes equal one. There is no viable pure coalition and no exact reached date at which two players surely quit. Here even player 1, with $g_1=1$, can anchor the game. It quits certainly and the other three quit independently with probability one half. Their continuing payoffs give the second through fourth honest coordinates $1,-1/4,-1/4$. Player 1 earns $3/8$: its solo receipt is zero; the three receipts from one rival sum to five, from two rivals sum to minus one, and from all three give minus one. The resulting payoff is
$$
                    (3/8,\ 1,\ -1/4,\ -1/4).
$$
Its gain over foregoing the quit and taking the fallback after everyone waits is at least $1/8$. One may even repeat the same stationary hazards at every surviving date in this particular zero-bonus game, since its payoff from waiting until a rival quit is $2/7<3/8$. On the honest path simultaneous quitting occurs with probability $7/8$. Arbitrary changes to nonparticipant multiple-quitting rewards may destroy that stationary comparison but do not affect the off-path proof with the same joining gains.

The original and repaired [backward-induction trap tables](four-player-test.md) have different sign patterns, with positive single-rival gains in one direction and negative gains in two others. They are not instances of this theorem. A second reviewer reconstructed the edge-count lemma, the mixed comparisons and the all-horizon fallback. No solver or build was launched.
