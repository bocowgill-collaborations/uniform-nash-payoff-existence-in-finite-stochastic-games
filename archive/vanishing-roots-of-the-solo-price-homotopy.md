# Why positive static equilibria can disappear in the continuation homotopy

Use the [ordinary quitting model](hybrid-quitting-flux.md), with true upper minmaxs $m$, solo prices $s$, and centered singleton matrix $A_{ij}=r_i(\{j\})-s_i$. Fix $v\ge\max(m,s)$, let $I=\{i:v_i=s_i\}$, and suppose there is a nonzero nonnegative weight on $J=\{i:v_i=m_i=s_i\}$ strictly losing on every column in $I$. At parameter $0\le\alpha<1$, write $\delta=1-\alpha$. Seek a product $p$ Nash in $G(x)$, with before payoff $y$ and

$$
 x=\delta v+\alpha y,\qquad
 y=(1-h)x+hR,\qquad
 x=\frac{\delta v+\alpha hR}{\delta+\alpha h}.
$$

Here $h$ is the chance of any quit and $R$ is the actual conditional prize; the undivided formula applies at $h=0$. The seed can lie in the physically feasible, individually rational hull $P$. It need not be a known equilibrium payoff. The [minimal-hostility radial theorem](minimal-hostility-radial-audit.md) finds small atoms at prescribed child prices and gives an aggregate budget for attempts *confined* to the hostile support. The present homotopy fixes a seed in a convex combination with the endogenous before value and permits other actors to join.

**Positive solutions for each fixed parameter.** The all-continue solution always exists, but is not the only solution. Constrain tied actors' quit probabilities to $[\varepsilon,1]$ and the others to $[0,1]$. Given a product calculate $x$ by the displayed continuous formula and choose each actor's stage best replies in its interval, holding the proposed $x$ and opponents fixed. Kakutani gives a constrained fixed point. If these approached zero as $\varepsilon\downarrow0$ at fixed $\delta>0$, the players outside $I$ would wait surely by strictness at $v$. Set $t=\sum_{j\in I}p_j$ and $z_j=p_j/t$. With zero diagonal, let $D_{ij}=r_i(\{i,j\})-r_i(\{j\})$ for $i\ne j$. For $i\in J$ the exact stage quit-minus-wait difference expands as

$$
 t[(Dz)_i-(\alpha/\delta)(Az)_i]+O_\delta(t^2).
$$

Indeed the expansion with fixed $v$ has coefficient $D_i z$, while $x_i-v_i=(\alpha/\delta)t(Az)_i+O_\delta(t^2)$ and the no-rival probability tends uniformly to one. By the strictly losing weight, for each $z$ some $i\in J$ has $(Az)_i\le-c$ for a uniform $c>0$. Against rare rival attempts in direction $z$, conditional waiting on a rival quit pays strictly below $m_i=s_i$. The minmax formula forces immediate quitting to pay at least $s_i$ for sufficiently small odds in that fixed direction, so its linear coefficient $\sum_{j\ne i}z_j(r_i(\{i,j\})-s_i)$ is nonnegative. Hence $(Dz)_i\ge-(Az)_i\ge c$. The positive stage advantage forces this actor to quit certainly, contradicting $t\to0$. Compactness as $\varepsilon\to0$ supplies a positive root of the unrestricted problem. This is a fixed-parameter statement.

**Possible vanishing limits.** Every unrestricted root satisfies $x\ge m$. If $x_i<m_i$, then $y_i\ge x_i$ because an immediate quit pays at least $m_i$ or else waiting receives at least $x_i$: with positive rival hazard the conditional waiting prize is at least $m_i$, and with zero rival hazard waiting pays exactly $x_i$. The identity $x_i=\delta v_i+\alpha y_i$ then contradicts $v_i\ge m_i>x_i$.

Let $\delta\downarrow0$, $h>0$, and $h\to0$. Take subsequences for all limits. The scale $h/\delta\to0$ is impossible. It would give $x\to v$, so all actors outside $I$ eventually strictly wait. The conditional prize becomes a mixture of singleton columns of $I$ up to $o(1)$. Its weighted excess above $v_J=s_J$ is strictly negative, uniformly over the possible mixtures. The formula for $x$ then contradicts $x_J\ge m_J=v_J$.

If $h/\delta\to\infty$, the limiting $R$ equals the common limit of $x,y$. Write $\theta_j=\lim p_j/h$, so $\sum\theta_j=1$ and $R=s+A\theta$ (where $A\theta$ is the centered singleton lottery). The static comparisons give $R\ge s,m$, with $R_i=s_i$ whenever $\theta_i>0$. This is a homogeneous complementary lottery. It is also physically implementable by the [monitored terminal comparison](variance-test-for-rare-absorption-at-nonrectangular-components.md): supporting quit actions have zero limiting score, the comparable wait actions have hazard $O(h)$, and the weighted score variance divided by $h$ tends to zero. Caps at the all-wait baseline are $\max(s_i,m_i)$.

In the remaining case, take $z_i=\lim p_i/\delta$ and $d=v-s$. Then $0<\sum z_i<\infty$ and

$$
 z\ge0,\quad d+Az\ge0,\quad z_i(d+Az)_i=0,\qquad
 \bar x_i=s_i+\frac{d_i+(Az)_i}{1+\sum_j z_j}\ge m_i .
$$

This follows from the scalar formula for $x$, the immediate quit comparison giving $\bar x\ge s$, and equality $\bar x_i=s_i$ for each actor with positive limiting scaled rate. The support must include an actor outside $I$, since otherwise the strictly losing weight contradicts $d+Az\ge0$ on $J$. This is a necessary finite-rate obstruction for each individually rational seed with the stated losing tied block.

**Why the seed's offsets cannot always remove the obstruction.** Center solos to zero and assume $m=s$. If $A$ is $R_0$ with nonzero complementarity degree, every offset $d$ as above has a *nonzero* complementary solution. Indeed $A_{II}$ is $R_0$: no nonzero vector supported on $I$ can give $A_{II}z\ge0$, by the losing weight. The degree of the homogeneous map $t\mapsto A_{II}t^+-t^-$ is zero, since the strictly positive target $\mathbf1$ has no inverse image by the same separation and the map is proper. For the full offset equation $At^+-t^-=-d$ the trivial preimage $t=-d$ has this same local degree zero. In a small neighborhood all coordinates outside $I$ are negative. Their negative-coordinate columns are identity columns and can be eliminated by translation conditional on the $I$ coordinates, leaving the $I$ map with its degree unchanged. The full $R_0$ map is proper and has the same nonzero total degree at every target. Hence there must be another preimage. Its positive part is a nonzero complementarity solution. In the degree-one branch this supplies an exact reason that nonnegative outside seed prices cannot exclude every finite-rate solution by incompatibility of the limiting equations.

The finite-rate equations can describe genuine roots. If a nonzero solution has positive support $T$, strict slack on its complement, and invertible $A_{TT}$, introduce odds $\delta z_i$ on $T$ and zero outside. For a mixing player let $Q_i$ be its actual immediate quit payoff against these rivals. Indifference with the proposed seed is equivalent to

$$
 0=v_i-Q_i+\sum_{\varnothing\ne C\subseteq T\setminus\{i\}}
       \delta^{|C|-1}z_C\,[r_i(C)-Q_i],\qquad z_C=\prod_{j\in C}z_j.
$$

To see this, wait one step with continuation $x_i=\delta v_i+(1-\delta)Q_i$, divide by the probability all rivals wait, and clear $\delta$. At $\delta=0$ the system equals $d_i+(Az)_i$ and the active Jacobian is $A_{TT}$. The implicit function theorem gives a positive solution near $z_T$ at small $\delta$. For an inactive actor forced to wait forever in the homotopy its best-reply condition is exactly that the same expression be nonnegative: compare its pure quit payoff to the value of waiting against its fixed rivals and clear the positive denominator. Its limiting strict slack ensures the condition. This verifies an actual static discounted root, without a claim of connection to a particular root at $\alpha=0$.

**An explicit branch for the entire homotopy.** Use the [four-player quitting game requiring time dependence](generic-partner-pair-cycle.md). Players $0,1,2,3$ are cyclically indexed, with opposite players partners. Singleton receipts are zero to the quitter, four to its partner, and minus one to the other two. Adjacent pairs give $c=1/10$ to their quitters and one to outsiders, and opposite pairs give $c$ to all. In a consecutive triple the receipts to the three quitters, in cyclic order from its first member after the missing player, are $c,c,H$ with $H=11/10$, and the outsider gets one. All four quitting pays $c$ to all. The continuing flow is minus one. All physical floors are zero: quitting guarantees nonnegative receipts, while all-wait opponents cap each player at its solo price.

Choose the affordable seed $v=(1,1,0,0)$. It equals the singleton lottery of probabilities $(1/8,1/8,3/8,3/8)$. The two tied actors $2,3$ strictly lose one in total on either of their own columns, and constitute a minimal hostile pair. For every $0<\delta\le1$, prescribe that only actors $0,1$ mix, both at probability $p$ given by

$$
 \delta=(1+\delta+c\delta)p+(1-\delta)cp^2.
$$

There is a unique solution in $(0,1/2)$, continuous in $\delta$, and $p/\delta\to1$. An active player earns $cp$ by quitting, and waiting pays $-p+(1-p)[\delta+(1-\delta)cp]$, giving exactly the displayed equation. Each inactive player's expected wait payoff is

$$
 y_i=\frac{3p(1-p)+p^2}{1-(1-\delta)(1-p)^2}>0 .
$$

Its immediate quit payoff is at most $2cp(1-p)+Hp^2$, strictly below the wait payoff since already the wait numerator strictly exceeds this quantity for $p<1/2$. Thus the proposal is an exact positive root at every parameter, including $\alpha=0$. It involves zero quitting by the entire strict-loss block and positive quitting by both untied actors.

At $\alpha\uparrow1$ the hazard-to-$\delta$ ratio tends to two. The limiting odds vector divided by $\delta$ is $(1,1,0,0)$, with inactive slacks three and three. The marked prices $x,y$ both tend to $(0,0,1,1)$, the reflected affordable seed. Rotation by two places gives a second branch returning to the original seed in the discount limit. Yet the actual stationary terminal receipt of each active actor on the original branch equals $[-p(1-p)+cp^2]/(2p-p^2)\to-1/2$, while an immediate quit earns $cp\to0$. Thus the two artificial seed limits form a cycle that cannot be directly interpreted as a physical vanishing-hazard equilibrium. The [required-atom theorem](required-atom.md) independently excludes such an implementation against unrestricted behavioral deviations for this singleton matrix.

In fact all positive roots at this seed must have hazard of order $\delta$ as $\delta\to0$. At positive limiting hazard the limiting static Nash game prices survival at the actual terminal mean. Two or more positive volunteers would then give an exact stationary physical terminal equilibrium: every deviator faces geometric absorption, and the limiting one-step comparisons iterate. The source example excludes all stationary approximations. A sole positive volunteer gives a harmed rival honest terminal payoff minus one while its immediate quit has nonnegative receipt, also impossible. The centered partner matrix has no homogeneous nonzero complementary solution. For a normalized candidate $\theta$, $(A\theta)_i=\theta_i+5\theta_{i'}-1$ with $i'$ the partner. If $\theta_i=0$, the partner must be positive and its equality forces $\theta_{i'}=1$, violating the other pair's inequalities. If all are positive, the four equalities force each to be $1/6$, inconsistent with normalization. The infinite scale and the vanishing scale are therefore both impossible by the preceding lemmas. Compact subselection bounds every positive root's hazard-to-$\delta$ ratio between positive finite constants at small $\delta$. The physical game has an independently constructed two-date uniform payoff. This example concerns the homotopy, not nonexistence.

The campaign's earlier [periodic discounted perturbation theorem](periodic-discount.md) already proves existence of a small discounted branch for every bounded schedule of period $k=o(1/\delta)$ in the partner matrix, including a general lift at a regular complementarity solution. Here the loss at the tied seed excludes the still-smaller scale, the local degree forces the relative outsiders to carry the nonzero solution, and the exact formula follows one branch for the whole parameter interval from an economically affordable seed. The no-stationarity result excludes selection of an alternative branch with positive limiting hazard in this particular completion. These are paper proofs. No build or numerical search was run.
