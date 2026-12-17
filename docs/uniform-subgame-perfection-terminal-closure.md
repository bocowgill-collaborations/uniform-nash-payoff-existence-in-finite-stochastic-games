# What the physical menu iteration preserves

**Theorem (paper proof).** Each nonempty family $X^m$ in the [physical prefix iteration](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator) is closed, in the limiting sense below, under approximate equilibrium of arbitrary finite games paying only terminal labels. Its next iterate can be tested using a **single infinite public tree at each accuracy**. Before that test one may replace $X^m$ by its largest subset admitting exact Nash decompositions at all depths. This subset is nonempty in every state and has the same next physical iterate. Survival of all iterates is equivalent to a separate [normal tree and one targeted tree per player](#a-normal-tree-and-one-targeted-tree-per-player). The two-state example computes an infinite strictly descending sequence of such menus.

Thus a first empty menu could occur only at the physical comparison, even after all purely terminal restrictions are imposed. These claims apply to the full finite-state model, with arbitrary public successor laws, independent mixed actions, and no additional public randomization.

## Closure under finite terminal trees

Let $B\ge1$ bound the absolute stage rewards and let $X=(X_s)_s$ be nonempty compact menus in $[-B,B]^I$. A finite public tree from $s$ prescribes independent products at internal histories, including those of zero prescribed probability. Its leaves carry labels $z_h\in X_{s_h}$ at the actual last state. Terminal payoff is the label alone. Write $y(h)$ for the expected label under compliance starting at $h$. A terminal tree is $d$-credible if at **each** internal history every unilateral continuation through the leaves yields the deviator at most its coordinate of $y(h)$ plus $d$. Leaf dates may vary with the history and are bounded by a finite constant for each tree. Include the tree with just a root leaf.

Use sup norm and define
$$
 \omega_X(d)=\sup\{\operatorname{dist}(y(s),X_s):\ s\text{ a state, tree }d\text{-credible with leaves in }X\}.
$$
Call the family closed under approximate terminal trees if $\omega_X(d)\to0$ as $d\downarrow0$. The supremum runs over **all** tree sizes. Every subtree satisfies the same bound. This property implies $\mathcal N(X)\subseteq X$, where $\mathcal N$ takes all one-stage Nash payoff vectors using labels in the actual successor menus for every action and successor.

For the physical comparisons write $U_i(h,n)$ and $D_i(h,n)$ for honest and optimal unilateral expected totals of the next $n$ stage rewards. At a root of a tree, comparing to $x$ with error $d$ means
$$
 n(x_i-d)\le U_i(s,n)\le D_i(s,n)\le n(x_i+d). \tag{1}
$$
The [operator $\mathcal F$](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator) uses arbitrarily large common leaf dates $T$, terminal credibility at all histories, and (1) for all $K\le n\le T$ relative to the honest terminal price, with a common cutoff $K$ at each accuracy.

**Truncation.** For a family closed under approximate terminal trees, the arbitrarily large dates in this definition may be replaced by **every** date $T\ge K$. Given a longer witness at accuracy $d$, cut it at the desired date $T$. Paying $y(h)$ there preserves the honest terminal prices and all the earlier deviation tests, by extending a deviation through $T$ by compliance thereafter. Each $y(h)$ lies within $\omega_X(d)$ of $X_{s_h}$. Replacing it by a nearest member changes every terminal expectation by at most $\omega_X(d)$, independently of the length of the tree. The new terminal regret bound is $d+2\omega_X(d)$, the root price distance from the specified point is at most $d+\omega_X(d)$, and the physical comparison to the new honest terminal price costs at most $d+\omega_X(d)$. These bounds tend to zero.

**Inheritance.** If $X$ has the closure property and $Z=\mathcal F(X)$ is nonempty everywhere, then $Z$ has the same property. Take a $d$-credible finite tree with leaves in $Z$, honest root price $y$, and maximum depth $l$. At each leaf of depth $t$ append an $X$-leaf witness for its assigned price with accuracy $e>0$ and length $T-t$. By truncation this works for all sufficiently large common final dates $T$. Let $K$ be the maximum of the finitely many suffix cutoffs at accuracy $e$. The new honest terminal price $y'$ differs from $y$ by at most $e$. In the original tree, each deviating terminal expectation grows by at most $2e$ by conditioning at its leaves. Hence the combined terminal regret is at most $d+3e$ at every original node and at most $e$ in each appended tree.

For $l+K\le n\le T$, condition on the leaf reached under the policy being tested. Its remaining physical average is bounded above for a unilateral deviation by the original leaf price plus $2e$, and below for compliance by that price minus $2e$. The original $t$ stages, including the adjustment from the weight $(n-t)/n$ to one on the leaf price, cost at most $2Bl/n$. The original terminal comparison now gives (1) relative to $y'$ with error at most $d+3e+2Bl/n$. This works for arbitrary policies that change the original leaf, its date, and the suffix play.

If closure of $Z$ fails, take such original trees with $d\to0$ whose root prices stay a positive distance from $Z$. Pass to a fixed initial state and a convergent subsequence with limit $x$. For any requested accuracy choose one of these trees with sufficiently small $d$ and root price close to $x$, then choose $e$ small and increase the physical cutoff to absorb $2Bl/n$. The maximum depth $l$ of this one tree is fixed while $T$ grows arbitrarily large. Thus $x\in\mathcal F(X)=Z$, a contradiction. The full box has $\omega_{X^0}(d)=0$, proving the induction.

## One infinite tree for each accuracy

For any family $X$ closed under approximate terminal trees, membership $x\in\mathcal F(X)_s$ is equivalent to the following property. For every $d>0$ there exist a cutoff $K$ and one infinite tree from $s$, carrying a product prescription and a vector $y(h)\in[-B,B]^I$ at every feasible history, with

1. $\|y(s)-x\|_\infty\le d$ and $\operatorname{dist}(y(h),X_{s_h})\le d$ everywhere.
2. The labels satisfy $y(h)=\mathbb E[y(h')\mid h]$ under compliance, and at every history $h$, every player $i$, every finite length $l$, and every unilateral continuation,
   $$
   \mathbb E_{\tau_i,\sigma_{-i}}[y_i(h_l)\mid h]\le y_i(h)+d. \tag{2}
   $$
   Here $h_l$ extends $h$ by $l$ dates.
3. The physical tests (1) hold relative to $y(s)$ for all $n\ge K$ on that same tree.

For necessity take arbitrarily long witnesses at accuracy $e$ with $e,\omega_X(e)\le d$. Give every node its honest terminal expectation. By closure those labels have the required distances. Compliance gives the equalities by conditioning, and every finite prefix deviation can resume compliance through the original terminal date. Extract a pointwise converging subsequence on the countably many feasible histories. The finite-horizon expectations and inequalities are continuous in the finitely many products and labels involved. All three assertions pass to the limit with the same cutoff.

For sufficiency cut the infinite tree at any $T\ge K$ and replace its labels at that date by nearest menu members. The terminal regret is at most $3d$, the root price distance from $x$ at most $2d$, and the physical comparison relative to the new root price has error at most $2d$. This gives the original test since $d$ is arbitrary.

There is also an exact one-step form of (2) with separate upper prices. Set $D_i^l(h)$ equal to the best expected label after $l$ dates of unilateral play, starting with $D_i^0(h)=y_i(h)$. These values increase in $l$ since compliance preserves $y$. They are at most $y_i(h)+d$ by (2). Thus $p_i(h)=\lim_l D_i^l(h)$ satisfies
$$
 y_i(h)\le p_i(h)\le y_i(h)+d,\qquad
 p_i(h)=\max_{a_i}\mathbb E_{a_i,\sigma_{-i}}[p_i(h')\mid h]. \tag{3}
$$
The equation follows by passing through a finite maximum and finite sums. Conversely the upper inequality for each row in (3) and the displayed price bounds imply (2) by iteration. They also imply the comparison at any bounded public stopping time by stopping the same supermartingale. This avoids charging $d$ once per date. Neither label in (3) alone controls physical play on infinite paths.

## Removing terminal labels with no exact continuation

Set $Z^0=X$ and $Z^{k+1}=\mathcal N(Z^k)$. The one-stage Nash correspondence has closed graph in the products and the successor scores. The set of potential label arrays and the product of the action simplexes are compact, so each image is compact. Every image is nonempty at every state by finite-game Nash existence. Monotonicity and $\mathcal N(X)\subseteq X$ imply that the families decrease. Define
$$
 C(X)_s=\bigcap_{k\ge0} Z_s^k.
$$
This is nonempty everywhere and $\mathcal N(C(X))=C(X)$. For the reverse inclusion from the intersection into its image, take witnesses for the same payoff in $\mathcal N(Z^k)_s$ along $k\to\infty$ and extract a simultaneous limit of the product and the finitely many child labels. The other inclusion follows by monotonicity. Any subfamily of $X$ admitting exact Nash decompositions into its own labels is contained in $C(X)$ by induction.

**Closure of $C(X)$.** Consider any sequence of $d$-credible terminal trees with leaves in $C(X)$, $d\to0$, and convergent root prices from a fixed state. For each fixed $k$, append $k$ levels of exact Nash decompositions at every leaf by $\mathcal N(C(X))=C(X)$. Honest prices at old nodes are preserved, and an arbitrary deviator gains nothing in the appended parts. Every node in the first $k$ levels has its honest terminal price within $\omega_X(d)$ of the corresponding $X$ menu by the subtree bound. Extract a limit of the first $k$ levels of products and prices. Each row comparison against its next honest prices becomes exact, since one-stage changes followed by compliance were permitted at every node. The limiting root therefore belongs to $Z^k$ for every $k$, hence to $C(X)$. Sequential compactness proves closure.

**No change to the physical test.** One has
$$
 \mathcal F(C(X))=\mathcal F(X).
$$
Monotonicity gives one inclusion. For the other take the infinite trees for $x\in\mathcal F(X)_s$ at accuracies $d\downarrow0$. The distances of all their labels to the corresponding $C(X)$ menus tend to zero **uniformly over histories**. Otherwise take offending histories, pass to a fixed last state and a convergent subsequence of their prices. For every fixed $k$, extract a limit of the first $k$ levels from these histories. As above this yields an exact Nash decomposition down to labels in $X$ and puts the limiting price in $Z^k$. Membership in the intersection contradicts the positive distance. The infinite-tree test for $C(X)$ now applies, with its error enlarged to the maximum of $d$ and those distances.

In particular the normalized family has a well-defined minimum $b_i(s)=\min_{v\in C(X)_s}v_i$ for every player. Any exact decomposition at a minimizing label gives
$$
 b_i(s)\ \ge\ \min_{q_{-i}\text{ independent}}\max_{a_i}
       \sum_t P(t\mid s,a_i,q_{-i})b_i(t).
$$
For a unilateral unsupported action, the label minimizing the identified player's payoff may always be used in an exact decomposition. It weakens only that player's corresponding comparison and has no effect on the honest expectation. Distinct public records ending at the same state need not use the same minimizing label. The displayed inequality can be strict, for instance with $X=X^1$ when a rival selects between common permanent prizes zero and one, since the rival's own incentive forces the high prize.

## A two-state game where every finite iteration removes prices

For the [two-state pause example](uniform-subgame-perfection-freeze.md#several-owners-and-two-limits-on-preservation) the exact iterates are
$$
 X^m_s=[1-1/m,1]\times\{1\},\qquad X^m_t=\{(1,1)\},
 \qquad C(X^m)=X^m \quad(m\ge1). \tag{4}
$$
Thus the family can be strictly reduced at **every** finite stage while always satisfying the exact one-stage Nash fixed-point condition. The limiting menu is a singleton in both states. The example refutes stabilization after any finite number of iterations, even with two states, two players and two actions each.

At $s$ the first player chooses Ordinary or Freeze, denoted by $O,F$, and the second chooses $C,A$. Every tuple keeps the game at $s$ except $(O,A)$, which enters $t$. At $s$ the first player receives one only on $(F,C)$ and zero otherwise. The second always receives one. At $t$ the state never changes and the second player chooses a common reward of zero or one at each date. The first player's action at $t$ has no effect.

The second player can guarantee one, and both players always receive equal rewards at $t$. Thus the first physical menus have the stated upper inclusions. From $s$ any $x\in[0,1]$ can be achieved for the first player in ordinary uniform equilibrium. Prescribe $C$ and a deterministic calendar with exactly $\lfloor nx\rfloor$ Freeze dates in the first $n$ dates. After a first unscheduled action of the first player, prescribe $A$ forever at $s$ and zero forever at $t$. The first player can gain at most one additional unit in totals, since the unscheduled date is followed only by zeros. The second player already earns one. At an original start at $t$ prescribe reward one. This proves (4) at $m=1$ for the physical menus.

Fix $0\le b<1$ and denote by $Z$ the family with $Z_s=[b,1]\times\{1\}$ and $Z_t=\{(1,1)\}$. It satisfies $\mathcal N(Z)=Z$: every proposed price at $s$ decomposes using $O,C$ and the same price at every surviving child, with $(1,1)$ at $t$. The second player is indifferent and the first player cannot force exit against $C$. Conversely every expected terminal price lies in the stated menus, with the only transition from $t$ remaining there. We prove
$$
 \mathcal F(Z)_s=[1/(2-b),1]\times\{1\}. \tag{5}
$$

**Lower bound.** In a passing tree of length $T$ and error $d$, let $y$ be the first player's honest root terminal price. Deviate by using $O$ independently with probability $\alpha>0$ on each visit to $s$, and use any actions at $t$. Write $p$ for the probability of being in $t$ at the leaf under this deviation. Terminal credibility implies
$$
 b+(1-b)p\le y+d.
$$
The expected number of dates at $s$ with an $A$ is $p/\alpha$, by conditional independence and the single possible transition to $t$. The expected number at $s$ with an $O$ is at most $\alpha T$. At $t$ the reward is nonnegative, and the number of dates spent there has expectation at most $pT$. Thus the physical upper bound at horizon $T$ gives
$$
 y+d\ge 1-p-\alpha-1/(\alpha T)
 \ge 1-\frac{y+d-b}{1-b}-\alpha-1/(\alpha T).
$$
Let $T$ grow arbitrarily at each accuracy, then $d\downarrow0$ and $\alpha\downarrow0$. The first coordinate of any passing root is at least $1/(2-b)$.

**Attainment.** Given $1/(2-b)\le x\le1$, set $r=(2x-1)/x\in[b,1]$. At $s$ use three public modes. At every history let the second player's label be one. Use the following first-player labels and prescriptions.

* Normal play has label $x$. Prescribe $C$ and the deterministic calendar of Freeze frequency $x$ above. After a surviving date enter the delay mode if the first player departed from its calendar, otherwise continue normally.
* The delay has label $x$. Prescribe $F$ and let the second player choose $A$ independently with probability $1-x$ on each date. On $F$ stay in the delay. On $(O,C)$ enter the last mode.
* The last mode has label $r$. Prescribe $O,C$ and stay in that mode on survival.

At $t$ always give terminal label $(1,1)$. Following entry from the delay, prescribe physical reward zero forever. At other entries and original starts at $t$ prescribe one forever.

The labels obey the honest martingale equalities and every pure row comparison exactly at every history. In the delay an ordinary move gives the first player terminal expectation $(1-x)+xr=x$, whereas Freeze retains $x$. In the other two live modes the prescribed $C$ precludes a unilateral transition by the first player. The second player has constant terminal label. Hence truncation at any depth gives exact terminal credibility, by backward induction, with leaves in $Z$.

For the physical comparison, in a delay with $n$ remaining dates the first player's best total is at most $xn$. A Freeze has expectation $x$ for the current date and retains the delay. An ordinary action gives zero today, and permits at most $n-1$ more units with probability $x$ and zero otherwise. This proves the bound by induction, including horizon-dependent switching. From the normal start the first deviation from the calendar costs at most one extra unit that date. Its prior dates have total at most $x$ times their count and its suffix has the delay bound. The full best total is at most $xN+1$, while the honest total is $\lfloor Nx\rfloor$. The second player obtains one honestly and can never beat it. Thus every sufficiently long truncation passes all the physical tests from the same cutoff at a given accuracy. At an original start at $t$ both tests pass exactly. This proves (5).

Substitution of $b=1-1/m$ proves (4) inductively. At every finite stage the low prices still use a physical zero continuation at $t$ after an unsupported entry from the delay, even though the assigned terminal label there is one. Those continuations need physical incentives of their own in the unrestricted problem. The payoffs at the intersection are implemented by $F,C$ at $s$ and common reward one at $t$ after every recorded history.

## A normal tree and one targeted tree per player

**Separation theorem.** Let $X$ be nonempty compact menus. Suppose for every sufficiently small $d>0$ and every state $s$ and $x\in X_s$ there are the following trees from $s$. All products are independent conditional on the public history. Each tree carries labels $y(h)\in[-B,B]^I$ at every record with
$$
 \|y(s)-x\|_\infty\le d,\qquad \operatorname{dist}(y(h),X_{s_h})\le d .
$$
At every history, for every bounded public stopping time $S$ measured from there, require
$$
 \left|\mathbb E_{\sigma}[y_i(h_S)\mid h]-y_i(h)\right|\le d,
 \qquad
 \mathbb E_{\tau_i,\sigma_{-i}}[y_i(h_S)\mid h]\le y_i(h)+d. \tag{6}
$$
This applies to **all players in all trees**. Deterministic lengths in (6) suffice at cost $2d$ in place of $d$, by extending a deviation at $S$ by compliance to a deterministic bound and using the honest comparison at the intervening histories.

* For the **normal tree**, there is a finite $A\ge0$ such that under compliance, with probability at least $1-d$, simultaneously for every $i$ and $n\ge1$,
  $$
  \left|\sum_{l=1}^n\big(g_i(s_{l-1},a_l)-y_i(h_{l-1})\big)\right|\le A+dn . \tag{7}
  $$
  Here $h_l$ is the record after $l$ dates and $s_l$ its last state.
* For each player $i$ there is a separate **targeted tree** satisfying a physical upper bound only for $i$ at its root. For some finite cutoff and every larger $n$,
  $$
  D_i(s,n)\le n(x_i+d). \tag{8}
  $$
  Its products and labels may depend on $i$. No physical test at the internal histories of this tree is required.

Then $X\subseteq\mathcal F(X)$ and the [assembly argument](uniform-subgame-perfection-physical-prefix.md#assembling-one-profile-on-all-branches) gives the unrestricted target. The tests separate a requirement on honest physical paths from a collection of individual caps, with all terminal promises still credible. In fact, if all the physical iterates survive, their intersection admits these trees, as proved below.

### Identifying a deviation at a rare event

We use a finite public attribution estimate, giving its argument here. Let $E$ be a set of leaves in a finite tree of public histories of probability at most $d$ under compliance. With $r=|I|\ge1$ there is a deterministic choice of player at each leaf of $E$ for which the probability of reaching $E$ and choosing someone other than $i$ is at most $r\sqrt d$ under **every** unilateral deviation by $i$. A leaf may be a first alarm, so the choice uses only the prefix through that alarm. This is the type of test used for [public attribution in the original Nash comparison](../archive/subsequence-equilibrium-transfer.md#a-fixed-prefix-and-actual-implementation).

First take a fully supported prescription. Against a randomized classifier on leaves, the adversary of the classification problem chooses one player and one pure plan for that player. For any mixture of adversary choices, write $\alpha_i$ for the weight on player $i$ and $L_i$ for the likelihood ratio of the resulting conditional mixture of $i$-deviations against the prescribed law. For $\alpha_i=0$ use $L_i=1$. For distinct $i,j$, $\mathbb E[L_iL_j]=1$. Indeed for fixed pure plans the product is the likelihood ratio of replacing both players, by conditional independence and the identical successor rows after any realized actions. Averaging over independent choices of the two pure plans proves the identity for mixtures.

At each leaf choose a largest $\alpha_iL_i$. The resulting error probability averaged over the adversary choices is at most
$$
 \sum_{i<j}\mathbb E[\mathbf1_E\min(\alpha_iL_i,\alpha_jL_j)]
 \le \sqrt d\sum_{i<j}\sqrt{\alpha_i\alpha_j}
 \le (r-1)\sqrt d/2 .
$$
The first inequality on the right uses Cauchy–Schwarz and the cross identity. Finite minimax gives one randomized classifier with this error bound against every pure choice. Deterministically choosing its most probable player makes a mistake on $i$ only where its randomized error on $i$ was at least $1/2$. This proves the stated bound, also for behavioral policies by mixing pure plans. For a prescription with zeros take fully supported approximations on the same feasible tree, apply the argument with the actual approximating probabilities of $E$, and pass to a subsequence with constant deterministic classifier. All relevant finite path probabilities are continuous. No public randomization is needed for classification.

### One switch in a physical prefix

For each state take a finite $d$-net of $X_s$ consisting of its members. For each net point and player select a targeted tree. Let $K$ be the largest of their finitely many cutoffs in (8). At a normal tree node one can select a net point within $2d$ of its current label. Its targeted tree starts within $3d$ of that label.

Fix an arbitrary terminal date $T$. Stop the normal tree at the first violation $\tau$ of (7) through that date, using $\tau=\infty$ if there is none. Apply the preceding classification to the tree ending at the first alarm or at $T$, with $E$ the alarm event. At an alarm use the tree targeting the indicated player from the actual state and the selected nearby net point, starting next date. Make no further switches through $T$. At time $T$ pay a nearest $X$ label to the current tree's label.

At an internal history in the targeted tree each honest terminal expectation is within $2d$ of its current label, and the upper bound on each deviating expectation has the same error, by (6) and the final rounding. At a normal history stop at the alarm or deadline. Conditional on that prefix the suffix comparison, including a possible price change of $3d$, costs at most $5d$ against the old label. The normal test (6) adds $d$. This gives terminal regret at most $12d$ at every history and a root honest terminal price $y'$ within $6d$ of the normal root label and $7d$ of $x$. These bounds hold even at a history from which the classifier is very inaccurate.

For the physical horizon $n\le T$, put $S_n=\min(\tau,n)$. The realized normal-prefix reward differs from its sum of pre-action labels by at most $A+dn+2B$ for every player, on **every** path, since the first crossing can overshoot by at most one bounded increment. If a deviator $i$ was classified correctly, (8) bounds its remaining total above by
$$
 (n-S_n)\big(y_i(h_{S_n})+3d\big)+2BK .
$$
Here the label is in the normal tree. The last term covers any short remainder, including when the date and state of entry depend on the deviation. An incorrect classification costs at most $2Bn$ on that event. The expectation of the sum of prefix labels plus $(n-S_n)y_i(h_{S_n})$ is at most $n(y_i(s)+d)$ by (6) applied at the times $\min(\tau,l)$, $0\le l<n$. The honest lower bound is $n(y_i(s)-d)$ by the same tests. For honesty the worst-case suffix loss from an alarm is at most $2Bnd$ in expectation. Thus (1) relative to $y'$ holds with error at most
$$
 11d+2Br\sqrt d+\frac{A+2B+2BK}{n},
$$
taking $d\le1$. All bounds are uniform over unilateral policies, including policies depending on the deadline or the physical horizon. The classifier may depend on $T$, while $A,K$ and the physical cutoff are independent of $T$. This proves $X\subseteq\mathcal F(X)$ as $d\downarrow0$.

### Why surviving menus supply both kinds of trees

Suppose the iterates survive and take $X=X^\infty$. This family is closed under approximate terminal trees: any limiting price from trees with leaves in the intersection and errors tending to zero belongs to every finite iterate by its own closure property. Also $\mathcal N(X)=X$ by the [one-stage recursion](uniform-subgame-perfection-physical-prefix.md#a-necessary-one-stage-recursion). Write $b_i(s)=\min_{x\in X_s} x_i$.

Fix $0<d<1$ and choose $0<\alpha<d/20$. For each state $s$ and $x\in X_s$ take a [prefix assembly](uniform-subgame-perfection-physical-prefix.md#assembling-one-profile-on-all-branches) with summable errors small enough for all honest and best-reply averages to satisfy (1) at every history with error $\alpha$ relative to some price within $\alpha$ of the current menu, using $x$ at the root. Indeed the internal prices in that proof are honest terminal expectations on subtrees with leaves in $X$. Closure gives the claimed distance by choosing all the prefix errors sufficiently small.

In fact these assembled profiles can be taken to have **convergent honest and optimal unilateral expected averages at every history**. Fix a history and any later generation $j$. The time to that generation's first entry is bounded on the fixed tree: there are finitely many histories at each completed generation and each intervening prefix has finite length. For sufficiently large remaining horizons, all generation-$j$ starts have both averages within $e_j$ of their assigned prices, with $e_j\to0$ in the assembly. For the honest average from the fixed history take the expectation of the generation-$j$ price, incurring at most $e_j+o(1)$ as the horizon grows. For the best reply take the maximum expected generation-$j$ price over the finite intervening tree, with the same error. The upper comparison follows by conditioning at entry, and the lower comparison by maximizing up to entry and complying thereafter. The bounded initial part and the difference between residual and full weights cost at most $2B$ times the entry time bound divided by the horizon. The oscillation of each expected average is thus at most $2e_j$ for every sufficiently late $j$.

Write $w(h),p(h)$ for these limits of $U(h,n)/n,D(h,n)/n$ respectively. They obey
$$
 w(h)=\mathbb E_\sigma[w(h')\mid h],\qquad
 p_i(h)=\max_{a_i}\mathbb E_{a_i,\sigma_{-i}}[p_i(h')\mid h],\qquad
 w_i(h)\le p_i(h)\le w_i(h)+2\alpha .
$$
This follows from the finite Bellman recursions by taking limits. Every $w(h)$ is within $2\alpha$ of $X_{s_h}$ and $w(s)$ is within $\alpha$ of $x$. Thus (6) holds for $w$ with error $2\alpha$, and (8) holds by the physical bound at the root. This supplies the targeted trees.

For the normal tree we need a pathwise estimate in addition to the expected averages. We detail an occupation argument adapted from [conditional occupation on a recurrent set](../archive/subsequence-equilibrium-transfer.md#conditional-occupation-on-a-recurrent-set) and [the bridge construction](../archive/survival-occupation-bridges.md). Its price comparisons here use $b$, which can exceed the ordinary upper minmax.

**Recurrent cells.** Under the assembled prescription $w(h_l)$ is a bounded martingale with almost sure limit $W$. Partition paths, up to a null set, into finitely many positive-probability cells $E$ by the set $C$ of states visited infinitely often and a box of sup diameter at most $\alpha$ containing $W$. In each such cell put $a=\mathbb E[W\mid E]$. For every $s'\in C$, $a$ is within $3\alpha$ of $X_{s'}$, by taking a path in $E$ and a subsequence of visits to $s'$.

For $s'$ and a product $v$ there, write
$$
 c_i(s',v)=\max_{a_i}\sum_t P(t\mid s',a_i,v_{-i}) b_i(t).
$$
At a history of the assembled profile the prescribed product $v$ satisfies $c_i(s',v)\le p_i(h)+2\alpha\le w_i(h)+4\alpha$. On almost every path in $E$ the sum of the conditional probabilities of next moving outside $C$ is finite by the conditional Borel–Cantelli lemma, since the state eventually stays in $C$. This applies simultaneously to all the finitely many candidate sets $C$. Thus every limit of prescribed state-product pairs on the path has state in $C$, transition supported in $C$, and $c_i\le a_i+5\alpha$ for all players.

There is a balanced probability measure on these admissible state-product pairs giving mean stage reward $a$. To see this, take the conditional expectation given $E$ of the empirical measure of the first $n$ state-product pairs, and extract a weak limit on the compact finite union of product simplexes. The support claim follows from the preceding pathwise limit restrictions, by averaging distances to the closed admissible set. The state marginal equals the aggregate successor law, since realized successor indicators minus their conditional means are bounded martingale differences and their averages vanish almost surely. The stage rewards can likewise be replaced by their conditional means. To identify the mean, for any fixed cylinder event $H$ the unconditional integral over $H$ of the realized average converges to $\mathbb E[\mathbf1_H W]$: condition at its finite date, use the convergent expected averages there and the identity $w(h_l)=\mathbb E[W\mid h_l]$. Approximate $\mathbf1_E$ in $L^1$ by finite-history functions and use boundedness to get the same conclusion on $E$. This uses convergence of conditional expectations and makes no assertion of pathwise convergence of the old physical averages.

**Connections between states.** For each nonempty proper subset $J\subset C$ there is an admissible product at a state of $J$ crossing into $C\setminus J$ with positive probability, allowing $6\alpha$ in the cap bound. Choose a path in $E$ satisfying the preceding almost sure assertions and conditional Borel–Cantelli for every cut. It crosses this cut infinitely often. Along dates in $J$ the sum of predicted crossing probabilities diverges, whereas predicted leakages from $C$ have finite sum. Extract dates with positive crossing probability and ratio of leakage to crossing probability tending to zero. Pass to a common state, convergent products and a fixed joint action $u$ contributing a fixed positive fraction of the crossing probability. Such an action exists by finiteness. Enlarge the limiting product's support by mixing in each coordinate of $u$ with a small positive weight. Any tuple in the enlarged rectangle had probability on the subsequence bounded below by a fixed positive multiple of the probability of $u$: all coordinates taken from the limiting support stay bounded away from zero and the other coordinates equal those of $u$. Thus no such tuple can have positive leakage, by the ratio bound. The enlarged product crosses the cut, and continuity gives the claimed cap allowance when the mixing weight is small.

**Public implementation.** Use finite convex representation of the balanced measure's state masses, successor masses and rewards by Carathéodory's theorem on the compact admissible set. For $|C|>1$, at each state also consider a mixture over the finitely many crossing products chosen there. Its transition matrix is irreducible because its graph crosses every cut. Mix a small positive multiple of the resulting invariant state-product flow into the first flow, changing the reward mean by at most $\alpha$. The new state masses are positive and the conditional mode weights give an irreducible transition matrix. For a singleton $C$ the original flow already has these properties. Approximate each state's mode weights by rational ones with the same support. Irreducibility persists and the invariant reward changes by at most another $\alpha$ for sufficiently accurate approximation, by continuity of the unique invariant probability.

At successive visits to each state cycle through its finite list of products in those rational proportions, advancing a public counter. This uses no common random draw. Under compliance the realized mean reward tends almost surely to within $2\alpha$ of $a$. Indeed on every converging subsequence of empirical frequencies the proportions for a state with positive limiting mass are forced by its counter. The balance and reward identities hold almost surely by the bounded martingale difference argument, hence the state marginal must be the unique invariant probability of the rationalized matrix. Every limit therefore has the stated mean.

Assign the constant label $a$ throughout this controller while all realized actions are supported. On a unilateral unsupported action of player $i$ switch at the actual successor $t$ to an exact terminal tree for a minimizing member of $X_t$ in coordinate $i$, available by $\mathcal N(X)=X$. For multiple unsupported actions choose any such terminal tree from the actual state. The prescribed support stays in $C$. A unilateral continuation has an unchanged label until its first unsupported action. Conditional on the history and that action, the expected new label for its owner is at most $a_i+6\alpha$ by the product cap. In the exact tree the label thereafter is a supermartingale for that deviator. Stopping before this switch gives $a_i$. Conditioning at the switch therefore proves (6) with error $6\alpha$ for every bounded stopping time. Honest labels are constant in the controller and martingales in the exact trees.

**A finite initial segment.** Follow the original assembled profile, using labels $w$, to a fixed date $T$. At each positive-probability history there, test whether the current state lies in some cell's recurrent set and the conditional probability of that cell is at least $1-\alpha/(2B)$. The probability of success tends to one as $T\to\infty$, by martingale convergence for the finitely many cell indicators and eventual membership in the true recurrent set. Choose $T$ giving failure probability at most $\alpha$. On success install that cell's controller. The label changes from $w(h_T)$ to $a$ by at most $2\alpha$, using the box diameter and the posterior bound. At all other histories, including zero-probability ones, install an exact terminal tree for a nearest member of $X_{s_T}$, moving the label by at most $2\alpha$. Take $T\ge1$ so the initial price is preserved. Conditioning at the earlier of the stopping time and $T$ shows that the combined error in (6) is at most $2\alpha+2\alpha+6\alpha$. All labels lie within $3\alpha$ of the corresponding menus.

On the successful honest paths the finite initial segment is negligible and the limsup of the left side of (7) divided by $n$ is at most $2\alpha$. Since $2\alpha<d$, a sufficiently large finite $A$ makes the exceptional probability in (7) at most $d$, including the possible $\alpha$ probability of a failed cell test. This supplies the normal tree. Together with the sufficient direction this gives an equivalence between survival of the physical iterates and existence of some nonempty compact menus passing the two kinds of tests.

## One physical test per block

**Block criterion.** The following is sufficient for the unrestricted target. For arbitrarily small $\eta>0$ take nonempty sets $A_s$ of pairs of vectors $(w,p)$ in the payoff box, satisfying
$$
 w_i\le p_i\le w_i+\eta \qquad(i\in I).
$$
From every state and pair, allow a normal block and one block targeting each player. A block is a finite public tree of positive length $L$, fixed at entry, with a pair in the correct $A_{s_h}$ throughout, including at the final date. Its root has the specified pair. Every internal history has a prescribed product satisfying
$$
 w(h)=\mathbb E_\sigma[w(h')\mid h],\qquad
 \mathbb E_{a_j,\sigma_{-j}}[p_j(h')\mid h]\le p_j(h)
 \quad\text{for every player }j\text{ and pure row }a_j.            \tag{9}
$$
The only physical tests are at the single horizon $L$ from the entry. In a normal block require $|U_j(s,L)/L-w_j|\le\eta$ for every $j$. In a block targeting $i$ require just $D_i(s,L)/L\le p_i+\eta$. The lengths, products and continuations of the different blocks may differ.

If block lengths are bounded at each accuracy, these conditions suffice. In particular finite sets of pairs suffice, since one block of each kind can be selected for each pair. For fixed finite cardinalities, lengths and assignments of child labels, this is a finite real-algebraic test. The probabilities, pairs and finite payoff recursions are its variables, and the maxima in the best-reply recursions run over finite pure action sets. No bound on the cardinalities or lengths as $\eta\to0$ is asserted.

**Controlled growth and rounding.** More generally, for each starting pair and each kind of tree, it is enough to be able to concatenate blocks of that kind indefinitely under these rules.

* At entry one may replace the inherited pair by another at the same physical state. Use the selected pair in (9) and in the physical test. The total sup norm of all replacements of the pair, including any initial replacement, is at most $\eta$ along **every** feasible path.
* For the block containing date $n$ let $R(n)$ be its length. Require $\sup R(n)/n\to0$, the supremum over all feasible paths from the given start. Equivalently one can impose this on blocks starting after an elapsed time $t$ using $L/(1+t)\to0$ uniformly. Block selection and length are determined by the entry record.

This version needs blocks only at the selected representatives. It includes exact concatenation with bounded lengths. It also permits a different concatenation from each initial pair.

### Proof of the block criterion

Take $\eta\downarrow0$ along a sequence. Pass to a subsequence on which the closures of the projections of the $A_s$ onto $w$ converge in Hausdorff distance to nonempty compact sets $X_s$, using compactness of the hyperspace of a compact box. All $p$ projections have the same limits. The first steps of the normal trees show $X\subseteq\mathcal N(X)$. Indeed, approximate any $x\in X_s$ by starting pairs, take a converging subsequence of the first products and all child pairs **before** any further replacement, and pass to the limit in (9). Since $p-w\to0$, the honest expectation equals the limiting price and every unilateral row is bounded by it. Recursion therefore supplies exact terminal trees from every member of $X$, including minimizers at the actual successor.

In each concatenated tree use the inherited $w$ as label at a boundary, before replacement. Insert the replacement as a separate public step before the next action. By (9) and the total replacement bound, from every history and through every bounded stopping time the honest expected label differs from its initial value by at most $\eta$, while the unilateral expected label of player $j$ is at most its initial $p_j+\eta\le w_j+2\eta$. Indeed $p_j$ minus the running sum of replacement costs is a supermartingale for this deviation and both signs of $w_j$ have the corresponding upper bound honestly. This uses at most one inserted step per physical date, including on paths of zero prescribed probability.

For date $t\ge1$ denote by $(W_t,P_t)$ the pair **after** replacement at the entry of the block containing that date. This entry is a bounded stopping time on the enlarged grid, since the length is known when the block starts. Thus
$$
 |\mathbb E_\sigma W_{t,j}-w_j|\le\eta,\qquad
 \mathbb E_{\tau_j,\sigma_{-j}} P_{t,j}\le p_j+\eta              \tag{10}
$$
from a starting pair $(w,p)$. Whether an entire block fits before or at $n$ is known at entry. Summing the conditional physical tests for the complete blocks and charging $2B$ per date of the final incomplete block gives
$$
\begin{aligned}
 \left|U_j(s,n)/n-w_j\right|&\le2\eta+2B\sup R(n)/n
             &&\text{in the normal tree},\\
 D_i(s,n)/n&\le p_i+2\eta+2B\sup R(n)/n
             &&\text{in the tree targeting }i .
\end{aligned}                                                    \tag{11}
$$
For instance the expected comparison total on the upper side uses $\sum_{t=1}^n\mathbb E P_{t,i}$ in (10). No independence between the block lengths and earlier deviations is needed. From any fixed internal history the remaining piece of the current block has bounded length. For the normal tree, condition on the next entry and use the same calculation. More explicitly, (10) from that history applies directly to every later block entry covering a specified date. The inherited piece costs at most $2B$ per date, and its fixed length and the uniform sublinear remainder have vanishing weight. Thus the first line of (11) has limiting upper error at most $2\eta$ from **every** history.

For a desired $x\in X_s$ choose starting pairs with $w\to x$. The targeted trees satisfy (6) and (8) at arbitrarily small tolerances by (10)–(11) and Hausdorff convergence. The honest bound in (11) suffices to construct the normal tree as follows.

### Only a common subsequence is needed on the honest side

More generally suppose the menus $X_s$ are nonempty and compact, $X\subseteq\mathcal N(X)$, and at errors $e\downarrow0$ the proposed normal trees have labels $y$ with root distance from $x$ and all menu distances at most $e$, and satisfy (6) with error $e$. Suppose a single sequence $n_k\to\infty$ for each tree gives
$$
 \limsup_{k\to\infty}\|U(h,n_k)/n_k-y(h)\|_\infty\le e
 \quad\text{at every feasible }h.                              \tag{12}
$$
Then these trees can be replaced by normal trees satisfying (7) at arbitrarily small tolerances. This applies to (11) by enlarging $e$ to cover the menu and starting distances.

Indeed extract simultaneous limits $w^*(h)$ along a subsequence at all histories. The difference between expected totals through $n_k$ and $n_k-1$ at a fixed history is bounded by $B$ per coordinate. Hence the limits are honest martingales by the one-step recursion. They lie within $e$ of $y$, within $2e$ of the menus, and have unilateral stopping error at most $3e$ by (6). Use the [recurrent-cell construction above](#why-surviving-menus-supply-both-kinds-of-trees) with $w^*$ in place of $w$ and $\alpha=2e$. Its one-step cap follows directly from the unilateral test against $w^*$ and $b_i(t)\le w_i^*(h')+2e$ at each successor $t$, giving $c_i\le w_i^*+5e$. Take empirical measures and cylinder-event integrals along the chosen subsequence. The same identification of the conditional reward mean holds by (12) and the extracted limits, while the martingale difference laws and cut crossings still concern the entire paths. Exact trees from minimizing labels are available by $X\subseteq\mathcal N(X)$. All errors in the construction tend to zero with $e$, which gives (7) and finishes the proof by separation.

### A quantitative transfer from subsequential best replies

Suppose at arbitrarily small $\eta>0$ a single profile from all states admits a common sequence $n_k\to\infty$ on which the limiting upper regret is at most $\eta$ at every history. By diagonal extraction let $w(h),p(h)$ be the simultaneous limits of $U(h,n_k)/n_k,D(h,n_k)/n_k$. The finite Bellman recursions imply (9), with equality for a maximizing row, and $w\le p\le w+\eta$. For the best totals the bound on changing the length by one is again $B$ per coordinate, by truncating or extending a plan. Use all occurring pairs at each state as $A_s$.

If there are only finitely many distinct pairs at each accuracy, a single representative history for each pair and a sufficiently large common date supply all the blocks. More generally choose positive radii $\theta_j$ and increasing test lengths $L_j$ from the sequence. At level $j$ take a finite $\theta_j$-net of occurring pairs in each state, with a representative history for each net point. Require the physical block tests at accuracy $\eta$ at horizon $L_j$ from all those representatives. Such lengths exist individually by finiteness. The following additional rate condition suffices:
$$
 \sum_{j\ge1}\theta_j\,\frac{L_{j+1}}{L_j}<\infty .             \tag{13}
$$
For example bounded successive length ratios and summable radii suffice. The test dates, representatives and radii may all depend on the accuracy.

Choose numbers $c_j\ge1$ tending to infinity so slowly that the series in (13) still converges after multiplying its terms by $c_j$. One can use value $k$ between successive tail indices where the original tail is at most $2^{-k}$. Repeat level $j$ for $\lceil c_j L_{j+1}/L_j\rceil$ blocks, reselecting the nearest representative at **each** entry using the actual state and pair. The block copies the original prescription from the selected history, with the original pairs throughout. The total cost is bounded by the sum of $\theta_j(1+c_jL_{j+1}/L_j)$, which is at most $\eta$ if we start sufficiently far out in the sequence. Before level $j+1$ begins, at least $c_jL_{j+1}$ dates have elapsed, proving uniform sublinear overshoot. The block criterion now proves the unrestricted target. If the given subsequential root vectors converge to a specified $v$ as $\eta\to0$, then $v(s)\in X_s$ for all $s$, so the construction retains this $v$.

The extra condition in (13) concerns the **joint** availability of accurate representatives and test dates. Individual subsequential convergence gives no estimate here on the next necessary date. The proof spends a mesh error at every restart, even when that restart is followed by a long block. With a fixed positive mesh and unboundedly many restarts this bound provides no control of terminal promises.

## Adding passive payoff observers

**Projection theorem.** Add finitely many players with just one available action at every state and arbitrary bounded stage rewards on the existing state-action pairs. Keep the original rewards and transitions. If the original physical iterates survive, so do the enlarged iterates, and the projections of the enlarged limiting menus onto the original coordinates are **exactly** the original limiting menus. The reverse implication follows by deletion. In particular the finite or controlled-growth tests above can be applied using only the original players' paired prices, regardless of the number or range of the extra prices.

The easy inclusion follows at each finite iteration by projecting the terminal labels and all physical and terminal comparisons. The extra recorded actions have unique values, so this projection identifies the same public trees. Take the same box bound $B$ in both games, enlarging it to cover all rewards. The original first iterate, and hence every later one, is independent of any such enlargement by the description of $X^1$ as the ordinary uniform Nash payoff menu.

For the other inclusion, fix one original limiting price per state. Take the [assembled profiles with convergent original averages](#why-surviving-menus-supply-both-kinds-of-trees) at errors tending to zero and with these root targets. In each profile take one common subsequence of lengths along which the expected honest averages of the observers converge at **every** feasible history, by diagonal extraction. Give each history a full label $y$ consisting of the original honest limits and these additional subsequential limits. All coordinates are honest martingales by the bounded change under shortening a horizon by one. The original best-reply limits give the unilateral stopping tests with vanishing uniform error. For each observer its only deviation coincides with compliance.

Pass to a subsequence of profiles along which the closures of the sets of these full labels at each state converge in Hausdorff distance to nonempty compact menus $X_s$. Along the same subsequence arrange convergence of the full root labels. The one-stage limits give $X\subseteq\mathcal N(X)$ as in the proof of the block criterion. For any $x\in X_s$, reroot the selected profiles at histories ending in $s$ whose full labels approach $x$. They give (12) on all coordinates, with the common sequence for the corresponding profile, and give (8) for each original player by convergence of its optimal expected averages. The physical cutoffs for these rerooted profiles can depend on the chosen histories.

The [separation theorem](#a-normal-tree-and-one-targeted-tree-per-player) needs targeted trees only for players who have a choice. Use only the original players in the alarm classifier. An observer's terminal regret is zero, and its physical honest lower **and upper** estimates follow by the honest calculation in that proof, since the exceptional event has honest probability at most $d$ and its absolute cost is at most $2Bnd$ in expectation. Thus $X\subseteq\mathcal F(X)$ in the enlarged game. If there are no original players with choices, the unique chain has convergent expected averages from every state and no deviations. This also handles that case directly.

By monotonicity the enlarged limiting menus contain $X$, which contains the limiting full root vectors with the initially specified original projections. Since those original prices were arbitrary, this proves equality of the projections. In fact the argument preserves any simultaneous subsequential observer root limits selected in the proof. Taking one observer for each state-action indicator gives a version with approximately stable **expected occupation frequencies** at every history. In the [oscillating clock example](uniform-subgame-perfection-exact-labels.md), the infinitely many distinct phase and mark prices belong to passive observers, while the active subsequential pairs take only finitely many values.

### Additional players who can affect each other's rewards

**Extension.** Add a finite group $J$ of strategic players. Their stage rewards may depend arbitrarily on the state and **all** current actions. Suppose their actions affect neither the transition probabilities nor the original players' rewards. If the original physical iterates survive, the enlarged iterates survive and every original limiting price has an extension in the enlarged limiting menu. The added players can have zero regret at every horizon after every history. The equality of projections above used the uniqueness of the added actions. Here the construction proves the inclusion from the original menu into the projection.

All prescribed updates will use the history with the actions of $J$ erased. At each such record, given the prescribed original product $q$ at state $s$, choose a product $\beta$ that is a mixed Nash equilibrium of the one-stage game of $J$ against $q$. More explicitly the payoff at an added action tuple $c$ is the expectation under $q$ of $g_j(s,a,c)$. This equilibrium set is nonempty by finite Nash existence. At each state the allowed pairs $(q,\beta)$ form a compact set by the closed pure-row comparisons. Write $r_j(s,q,\beta)$ for the expected stage reward under the joint product, a continuous function on that set. If the original players have no choices, fix one such $\beta$ per state and use convergence of expected averages for the resulting finite chain.

First work on the tree of original observations. In the observer proof above take arbitrary such pairs at the histories of the original assembled profiles and use $r_j$ as the extra rewards in the common subsequence extraction. For the one-stage limit argument all label comparisons use only original transitions. The added coordinates are honest martingales, and the limits of the products remain allowed pairs. Thus exact terminal trees on the original records with these full labels are available as before. At any new record needing an action choice for $J$ one can choose an allowed $\beta$.

For the normal-tree construction take empirical measures of $(s,q,\beta)$ and use $r_j$ as the added reward coordinates. The limiting support lies in the compact set of allowed pairs. The conditional integral argument uses the honest averages of these $r_j$ directly. The cap and transition constraints involve $q$ alone. Keep the pairs together in the finite convex representation and in the visit counters. When a new bridge product $q$ is introduced, choose **any** allowed $\beta$ there. Its invariant flow contribution can be made arbitrarily small, with the reward change bounded by $2B$ times the total flow weight mixed in. This handles discontinuities of equilibrium selection. The alarm uses the publicly computable $r_j$ for the additional coordinates. The targeted trees are the original rerooted profiles with their selected $\beta$ at each node. They need physical caps only for original players. These changes give the same normal and targeted estimates, including both sides of the honest averages for every $r_j$.

Finally lift each resulting finite prefix to the full public game by using these products and ignoring the added actions in the label and strategy updates. For an original player, backward induction through any finite physical or terminal test gives precisely the same best totals as on the original tree. At histories with a common erased record the current original product, payoffs, transition rows and all next values are identical, so the maximum is unchanged even for deviations using the added observations. For a member of $J$, every unilateral policy gives the same law of the erased records and hence of terminal labels. Its expected stage payoff conditional on the full past is at most $r_j$ by the stage Nash comparison, with equality honestly. This proves all the terminal and physical prefix tests for the enlarged game. The common cutoffs and fixed extended root vector now follow by assembly, still ignoring the added actions at every boundary. The same one-stage comparison and unchanged law give zero regret for $J$ from every recorded history at every horizon.

## The remaining selection question

All terminal decompositions above are compatible across branches at every finite depth. What is still needed is a choice for which the physical comparison (1) holds for all sufficiently long horizons at a root in each state. The [strict five-player singleton menu](uniform-subgame-perfection-physical-prefix.md#a-limitation-of-the-recursion) illustrates why exact one-stage decompositions alone can preserve a fictitious price. The next test is whether the normalized families **generated from the full box** possess enough physical continuation choices to rule out a first empty iterate.
