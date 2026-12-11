# Moving a support cutoff can disconnect the set of protective selector actions

The one-phase proposal chooses a safe support by removing low-probability actions until its largest omitted probability is much smaller than the cube of its smallest retained probability. At that support, assign the true unary exits to their owners and split each true pair exit equally between its two participants. The following finite game prevents a continuous choice of protective actions across valid cuts. Its hazard has **no triple minimal exit at any safe product**. The obstruction concerns the proposed fixed-point map; the game has an equilibrium.

## A game and a family at one discount

Three controllers have labels $0,1,2$. Controller 1 has a further cash label. Cash absorbs surely; otherwise a permutation of $(0,1,2)$ absorbs surely and all other tuples keep play live. Every controller's payoff is zero. A selector has two signs for each of the six permutations. Conditional on a permutation $\omega$, the two actions associated to $\omega_0$ pay $\pm(\mathbf1_{\{\omega=\omega_0\}}-\beta_{\omega_0})$ permanently; cash pays one. Every live-stage payoff to the selector is one. The target distribution $\beta$ is specified below. Public states, public actions and independent behavioral choices have their usual meaning.

Cash is always unary at a safe product. If a target permutation $a$ could be a minimal triple, take a supported pure baseline tuple $b$. It must be safe, and $b_i\ne a_i$ for every $i$ since all three target literals are outside baseline. Write $b_i=a_{f(i)}$ for a map of the three positions with no fixed point. If $f$ has a 2-cycle, replacing only the remaining coordinate of $b$ by that of $a$ gives a permutation, hence a positive unary hazard against the whole baseline product. If there is no 2-cycle, $f$ is a 3-cycle, making $b$ itself a permutation. Both cases contradict minimality. Thus there is no triple minimal exit.

Fix $c=1/4$, take $\lambda=t>0$ arbitrarily small, and vary $p$ continuously from $\sqrt t$ to $c$. At each controller use odds $1,p,t/p$ for labels $0,1,2$, respectively. Controller 1 gives cash odds $\kappa t$ for a fixed $\kappa>0$. All six permutations have exactly the same unnormalized probability $t$. The cash event has unnormalized probability $\kappa t(1+p+t/p)^2$. Thus total hazard is comparable to $\lambda$ throughout the path, and cash retains positive limiting weight. All these controller moves are exact best replies since their payoffs are zero.

## The two supports give different owner columns

Write $A_i$ for the uniform law on the two permutations where controller $i$ uses label 2, and $D_i$ for the same law using label 1. At the coarser support $\{0,1\}$ for each actor, a label 2 gives an actual unary exit: the two remaining actors use 0 and 1 in the two orders with equal probabilities. Its conditional law is $A_i$. At the finer support $\{0\}$, each permutation is a pair exit with one actor using 1 and another using 2. Splitting each pair mass equally between its two participants gives the normalized column $B_i=(A_i+D_i)/2$. These conditional laws are exact for every $p$ in the path.

For either support, controller 1's noncash assigned column has unnormalized mass $2t$, like each other owner's column. Assigning the cash event to its owner adds mass at most $4\kappa t$ for all sufficiently small $t$. Since rewards have absolute value at most one, the resulting change in its normalized expected reward has absolute value at most $4\kappa$. One may also keep the cash test separate.

For a sufficiently small fixed $\varepsilon>0$, call a support cut admissible if its retained product has zero hazard and
$$
 \max\{x_i(a):a\text{ omitted}\}\le
       \varepsilon\min\{x_i(a):a\text{ retained}\}^3.
 \tag{1}
$$
Each actor must retain label 0 since its probability exceeds $1/2$. No cash label can be retained. Splitting the copies of any one numerical label between retained and omitted is impossible: their probabilities at distinct actors differ by a factor less than two, whereas (1) would require the omitted probability to be at most $\varepsilon$ times the retained one. Retaining label 2 therefore requires also retaining label 1 since $p\ge t/p$, and retaining all three violates safety. Thus the only possible cuts are the two just described. At $p=c$ the fine cut fails (1) for small $\varepsilon$; at $p=\sqrt t$ the coarser cut fails because it retains and omits labels with equal marginal odds. Each endpoint has its other cut for sufficiently small $t$.

There is no missing-support issue along the interior for $t$ small enough relative to $\varepsilon$. The fine cut passes when $p\le\varepsilon/16$, since its minimum retained probability exceeds $1/2$ and its maximum omitted probability is at most $\max(p,\kappa t)$. The coarser cut passes when $t/p+\kappa t\le\varepsilon(p/2)^3$, because its minimum retained mass is at least $p/2$. For fixed $\varepsilon$ this inequality holds on $p\ge\varepsilon/16$ once $t$ is sufficiently small.

## A strict physical floor separates the choices

Let $a=(1,2,4)$ and $v=a/7$. Set
$$
 \beta=\sum_i v_i(A_i+B_i)/2 .
$$
At a permutation whose label-2 holder is $i$ and whose label-1 holder is $j$, the probability is $(3a_i+a_j)/56$. The products of these numbers on the two orientations of the three-cycle have numerators $5\cdot10\cdot13=650$ and $7\cdot14\cdot7=686$, both with denominator $56^3$. In contrast, for three independent controller marginals the conditional permutation law $P$, whenever defined, has identical alternating products. Each product contains each controller-label marginal exactly once and the same normalization. Telescoping the products on $[0,1]^3$ therefore gives
$$
 \|P-\beta\|_\infty \ge d=\frac{36}{6\cdot56^3}>0.
$$
At every observed history, against any given independent behavioral rival profile, the selector can take the sign and coordinate attaining that discrepancy conditional on a permutation. Live and cash pay one. The resulting expected payoff is at least $d$ at all horizons by conditioning stagewise on the absorption date; this also holds if the permanent receipt begins only on the following date. Thus its actual physical upper minmax $m$ is at least $d$. The separation does not rely on the rivals being stationary.

Each system of noncash columns separately admits a protective action at the true floor. An arbitrary interior mixture of the $A_i$ can be realized as the conditional permutation law by multiplying each actor's label-2 probability by its chosen positive weight and normalizing, with zero cash probability. An interior mixture of the $B_i$ with weights $w_i$ is constant on each fixed pair of participants, proportional there to $w_i+w_j$. It is realized by multiplying the label-0 probability of the missing actor by this pair's factor, leaving 1 and 2 unmodified. These are stationary independent products with positive hazard. Their selector best replies earn at least $m$ in the patient limit, by discounted physical upper-minmax convergence. Taking boundary limits and using finite minimax yields actions securing every column in each system separately. [Neyman, Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

For a mixed selector action $z$ write $U_z(P)$ for its expected absorbing receipt on permutation law $P$. By design $U_z(\beta)=0$ for every $z$. Hence the compact convex sets
$$
 {\cal A}=\{z:U_z(A_i)\ge d/2\text{ for every }i\},\qquad
 {\cal B}=\{z:U_z(B_i)\ge d/2\text{ for every }i\}
$$
are disjoint: their intersection would give $U_z(\beta)\ge d/2$. Choose $0<\kappa<d/32$. A policy protecting the actual owner columns at physical floor $m$ with error at most $d/4$ belongs to $\mathcal A$ at a coarse cut or $\mathcal B$ at a fine cut, even after crediting all cash receipts to their owner. Continuity across the parameter interval is impossible because the endpoints force different sets. More generally there is no upper hemicontinuous nonempty compact **connected**-valued response correspondence all of whose outputs give this protection at some admissible cut. Each fiber would lie entirely in one of the disjoint compact sets, and upper hemicontinuity would make the two resulting nonempty sets of parameters relatively open, disconnecting the interval. This applies to convex-valued maps in particular.

A smooth direct blend of the owner columns also fails: at coefficient $1/2$ their $v$-weighted average is exactly $\beta$, so no selector action can fund all three blended noncash columns to a positive tolerance below $d$. The same small cash adjustment preserves the strict gap. A finite open cover by good support cuts therefore does not by itself give a continuous or convex-valued one-phase protection map. The example leaves open discontinuous fixed-point methods using additional structure, and schemes using publicly different selector policies in different phases. Immediate cash is a physical equilibrium here since all controllers are indifferent.
