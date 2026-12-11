# Restricting the quitting-mode minimum to payoffs at or below a solo price

December 11, 2026. Use an ordinary finite quitting game with absorbing prizes $r(C)$, perpetual continuation reward $c$, solo prices $s_i=r_i(\{i\})$, and independent-opponent upper minmax values $m_i$. Write $K=\operatorname{conv}\{r(C):C\ne\varnothing\}$ and $P=K\cap\{v\ge m\}$. In $G(w)$ all continuing pays $w$ and all nonempty coalitions receive their actual prizes. This note applies the [physical mode criterion](hybrid-quitting-flux.md) and the [separator minimum](projected-discount-trap-for-physical-quitting-flux.md). It identifies both an obstruction to minimizing on the entire hull and a sufficient condition for minimizing on its smaller closed subset

$$
 S=\{w\in P:\text{some } w_i\le s_i\}.
$$

**A three-player obstruction to using every global minimum.** Number players cyclically. A singleton pays its owner zero, its successor two and its predecessor minus one. A pair pays both quitters zero and gives two to the other player. The full coalition pays zero, and the live reward is minus one to each player. Own quitting always earns exactly zero, and against always-continuing rivals an actor cannot do better than zero. Thus $m_i=s_i=0$. The uniform singleton lottery gives $(1/3,1/3,1/3)\in P$.

In $G(w)$, for every $w_i>0$ for all $i$, all continuing is the only Nash product. If all probabilities $p_i<1$, set $z_i=p_i/(1-p_i)$. For player $i$ let $j$ be the rival whose singleton harms it, and $k$ the rival whose singleton benefits it. Its quit-minus-wait advantage, multiplied by $(1+z_j)(1+z_k)$, equals

$$
 -w_i+z_j-2z_k-2z_jz_k.
$$

A positive quit probability would force $z_j>0$, so cycling through harmed players makes all three active. Summing their required nonnegative advantages after the displayed positive rescaling gives a strictly negative result. If someone $j$ quits certainly, its beneficiary uniquely prefers waiting, since it obtains two whether or not the third player also quits. The player harmed by $j$ then strictly joins and $j$ strictly prefers waiting for that join. This excludes all certain-exit Nash products, in fact for every $w$. The physical all-continue branch also fails.

At every positive-mode *before* value a player with positive quit probability receives exactly zero, by own indifference or pure exercise. At every positive-mode continuation $w\in P$ some $w_i=0$ by the preceding paragraph. Every diffuse-mode vertex also has at least one zero. It follows that the nonconstant polynomial

$$
 \psi(v)=-\prod_{i=1}^3 v_i^2
$$

has identically zero physical generator: it vanishes at both endpoints of every positive edge and its derivative vanishes at every diffuse vertex. All minimizers of $\psi$ on $P$ have three strictly positive coordinates. Thus the generator cannot distinguish this potential from zero, though their minima can have different locations. This is a failure of a proof inference. This game has a physical uniform equilibrium, in particular by the published three-player absorbing-game theorem; $\psi$ is not a strict separator. [Solan (1999)](https://doi.org/10.1287/moor.24.3.669)

**A sufficient condition on the individually rational shell.** Suppose every $w\in S$ with a positive-hazard Nash product in $G(w)$ has at least one such product whose before value belongs to $S$. Then the ordinary uniform equilibrium payoff exists. The hypothesis is automatic if every nonzero independent quit product $p$ has some active player whose immediate quitting receipt $Q_i(p_{-i})$ is at most $s_i$. A readily verified sufficient condition for this test is that some strictly positive weights $u_i$ satisfy

$$
 \sum_{i\in C}u_i\bigl(r_i(C)-s_i\bigr)\le0
 \quad\text{for every nonempty coalition }C.
$$

Indeed the expectation of the left side equals $\sum_i u_i p_i(Q_i(p_{-i})-s_i)$. One may instead find weights separately on each potential active support, positive there and checking all its subcoalitions. The shell condition itself also allows a nonquitter's coordinate to produce the return.

**Proof.** Exclude the all-continue branch by selecting $j$ with $c_j<s_j$, hence $m_j\le s_j$. The [minmax formula and hull argument](hybrid-quitting-flux.md#a-geometric-sufficient-condition) give nonemptiness of $P$ and preservation of $P$ by every static Nash before value from a continuation in $P$. For $i$ with $m_i>s_i$, each rival singleton pays $r_i(\{j'\})\ge m_i$ when $j'\ne i$. To see this, use rivals who have just $j'$ quit with stationary probability tending to zero. Player $i$'s best payoff is the maximum of its immediate quit receipt and the constant payoff from waiting for $j'$. The first tends to $s_i$.

The shell is nonempty. From any $v\in P$ strictly above every solo price, follow the line segment to $r(\{j\})$ until first contact with a solo price; contact exists at the latest at $j$'s coordinate of the endpoint. Players with $m_i>s_i$ retain their floors throughout the segment by the preceding bound. All remaining floors hold until contact since $m_i\le s_i$. Convexity keeps the segment in $K$.

Suppose there is no uniform Nash payoff. The mode criterion supplies a polynomial $\phi$ with strictly positive generator on all positive and diffuse modes. Choose a minimizer $v$ of $\phi$ on compact $S$. If $G(v)$ had any positive-hazard Nash, the return hypothesis would give one with before value $y\in S$. Then $\phi(v)>\phi(y)$, a contradiction. Thus $G(v)$ has only the all-continue Nash product, in particular $v\ge s$. Since $v\in S$, its tied set $I=\{j:v_j=s_j\}$ is nonempty. For every $j\in I$ the pure diffuse test says $D\phi(v)[r(\{j\})-v]<0$. This strict inequality holds for every lottery $R$ on those columns.

Let $B=\{i:v_i=m_i\}$. If any lottery on $I$ had $R_i\ge v_i$ on $B$, there would be such a lottery with $R_j\le s_j$ for at least one $j\in I$. If this is not already true, move its lottery weights continuously toward a point mass at one $j_0\in I$ until the first tied coordinate reaches equality. Every tied coordinate starts strictly above its solo and the designated one ends at equality, so contact occurs. Throughout this interpolation the coordinates in $B\setminus I$ are at least their floors, since $m_i>s_i$ there and every tied rival singleton covers them. The coordinates in $I$ stay above their solo prices up to contact. At that contact the line $v+t(R-v)$, $t>0$ small, truly belongs to $S$: tight floors hold, nontight floors have slack, at least one solo remains binding or is undercut, and $K$ is convex. This contradicts both minimality and the strict negative derivative on that line.

Consequently the centered columns restricted to $B$ have convex hull disjoint from the nonnegative orthant. Strict separation yields nonnegative weights strictly losing on every tied singleton column. Drop coordinates $B\setminus I$ since their terms were nonnegative for all these columns. What remains is a nonzero weight supported on $J=B\cap I$, strictly losing on every column in $I$.

For completeness a local Nash perturbation now excludes the putative minimum. For $i\in J$ and $j\in I$, $j\ne i$, set $A_{ij}=r_i(\{j\})-s_i$ and $D_{ij}=r_i(\{i,j\})-r_i(\{j\})$, setting own entries to zero. For a probability direction $z$ on $I$, some $i\in J$ has $(Az)_i<0$. Against independent rivals with quit probabilities $tz_j$, the conditional mean when $i$ waits and a rival exits tends to $s_i+(Az)_i/\sum_{j\ne i}z_j<s_i=m_i$. The denominator is positive because $(Az)_i<0$. The minmax formula forces the immediate quit receipt against these rivals to be at least $s_i$ for every sufficiently small $t$. Comparing its linear coefficient gives $\sum_{j\ne i} z_j(r_i(\{i,j\})-s_i)\ge0$. Hence $(Dz)_i\ge -(Az)_i>0$. By compactness $\min_z\max_{i\in J}(Dz)_i>0$.

Constrain each tied player to quit with probability at least $\delta>0$, leaving the other players unconstrained; the finite product game has a mixed Nash in these intervals. If along $\delta\downarrow0$ all these equilibria converged to the all-continue profile, all untied players would be exactly waiting eventually by strictness of their original comparison at zero. Set $t=\sum_{j\in I}p_j>0$ and $z=p/t$ on $I$. For the $i\in J$ witnessing the preceding uniform positive bound, its one-stage quit-minus-wait payoff is $t(Dz)_i+O(t^2)>0$, with uniform remainder by multilinearity and finiteness. It must quit with probability one, a contradiction. A subsequential equilibrium limit thus has positive hazard in the unconstrained $G(v)$, as deviations in the shrinking constrained sets approximate every pure action. This contradicts the defining minimum. The mode criterion now returns a uniform Nash payoff with all original quantifiers.

**What a strict separator would force without a shell return assumption.** At any minimizer $v$ of $\phi$ on $S$, at least one positive Nash step exists. If $v$ undercuts some solo price this follows immediately. Otherwise $v\ge s$ and a tie exists; the tangent, strict separation and local perturbation above apply. Every positive Nash before value $y$ from $v$ has $\phi(y)<\min_S\phi$. Consider further the compact sublevel $L=\{u\in P:\phi(u)\le\phi(y)\}$, which is disjoint from $S$. Choose $\rho>0$ such that $u_i\ge s_i+\rho$ on $L$ for all $i$. Every further positive Nash step started in $L$ ends in $L$ by the strict generator inequality. An active player receives exactly its immediate quit receipt $Q_i$, which differs from $s_i$ by at most $2Mh$ when absolute rewards are bounded by $M$ and the overall absorption probability is $h$. Indeed the probability of any rival quit is at most $h$. Thus $h\ge\rho/(2M)$. The continuous strictly positive generator has a positive minimum $\kappa$ on compact mode space, so every such step drops the potential by at least $\kappa\rho/(2M)$. Any trajectory that keeps choosing positive Nash steps must therefore end in a finite number of steps at an interior continuation whose sole Nash product is all continuing. The bound is uniform after the first $y$ is fixed. Consequently a known sequence returning to $S$ after several positive steps, or an infinite positive-step path avoiding such dead ends from each relevant $v$, would likewise contradict strict separation.

**The local weighted-loss equilibrium can itself lead only to a dead end.** Modify the three-player example. A singleton pays zero to its owner, one to its successor and $-11/10$ to its predecessor. Each pair pays $1/10$ to each quitter and one to the remaining player. The full coalition pays zero, and the live payoff remains $-1$ each. As before, the physical floors and solo prices are all zero, since immediate quit pays a nonnegative receipt while waiting rivals can cap it at zero. The fully tied point $w=0$ belongs to $P$ via the full coalition. Equal weights strictly lose $1/10$ in total on each singleton. Positive-hazard Nash products exist at $w$ as predicted by the local perturbation.

No one can quit certainly in a Nash product for any continuation: the beneficiary of a certain quitter $j$ strictly prefers waiting (one versus at most $1/10$), the harmed rival then strictly prefers joining, and $j$ prefers waiting against that rival. When all probabilities are below one, the scaled quit advantage of $i$, with $j$ the harmful and $k$ the beneficial rival, equals

$$
  -w_i+\tfrac65 z_j-\tfrac9{10}z_k-z_jz_k .
$$

At $w=0$ a single active actor makes its harmed rival strictly prefer quitting. With two active actors, an active actor sees only a beneficial rival and its quit advantage is strictly negative. Thus any positive Nash product must mix all three players. Indifference gives $z_j=9z_k/(12-10z_k)$, with a positive denominator. This is a strictly increasing function on the permissible interval, so a finite cycle of its iterates must be constant. The unique positive solution has odds $3/10$ for each player. Its before value is $y_i=6/169$: own quitting meets exactly one rival with probability $2(3/13)(10/13)$ and receives $1/10$ only then.

At $G(y)$, any active player must see a positive chance of a harmful rival, so all would mix. Take the equation whose harmful rival has the smallest odds. Its benefit-rival odds are at least as large, so its advantage numerator is at most

$$
 -6/169+(3/10)z_j-z_j^2\ \le\ -6/169+9/400<0.
$$

There is no positive Nash step. Hence *every* positive Nash choice at the fully tied, strictly losing point leads in exactly one step to an interior dead end. There is a different exact stationary terminal equilibrium in the physical game. At common odds $z$, quitting now pays $(z/5)/(1+z)^2$, while waiting for a rival pays $(z-1/10)/(2+z)$. At $z=1/10$ the former is larger and at $z=3/10$ the latter is larger; continuity gives equality at an intervening positive $z$. Every attempted quit date against constant opponents gives a convex combination of these same two values. Rival absorption has a geometric tail, giving uniform vanishing horizon error. This example retires the inference that the static exit guaranteed by strict singleton loss must return to the shell. It does not show that the dead end is reachable from a minimum of a globally strict physical separator, which does not exist for this game.

**Prior work and scope.** Solan and Vieille's Theorem 1.2 already proves a cyclic subgame-perfect approximate equilibrium when each player prefers solo quitting to perpetual continuation and no quitter gains by being joined. Their Proposition 2.2 uses a broader static condition on an entire box restricted by at least one solo-price inequality. The present paper argument uses the physical minmax hull, allows arbitrary perpetual rewards, and needs only ordinary Nash. The linear aggregate test allows positive join bonuses for individual members. No general priority claim is made. [Solan and Vieille (2001), Theorem 1.2 and Proposition 2.2](https://www.math.tau.ac.il/~eilons/quitting19.pdf#page=7)

The remaining gap is physical return to $S$ when the positive-Nash products in $G(w)$ from some $w\in S$ all pay more than every solo price. A static product with positive join bonuses does not on its own exclude a different equilibrium, a diffuse path, or a later return. These are paper arguments. No computation or formal verification was run.
