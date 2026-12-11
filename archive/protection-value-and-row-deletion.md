# Protection values and deletion of nonnegative singleton rows

Consider the [one-live-state quitting game and its guardian index criterion](protected-game-index-product.md). Every player has safe actions, owners may have several exercise actions, and every exercise leads to a permanent outcome. Use a physical payoff array with finitely many guardian Nash profiles and unique best solo labels at them, or apply the stated payoff-approximation clause. Both regularizations can be made arbitrarily small. All calculations below use the final perturbed table.

For player $i$ let $M_{i\ell}(a_i,w_{-i})$ be its payoff from acting safely in the live row or in a rival's pure-label singleton row $\ell$. Write
$$
 b_i(w_{-i})=\max_{v_i\in\Delta(\mathrm{safe}_i)}
       \min_\ell M_{i\ell}(v_i,w_{-i}).
$$
This finite matrix value is continuous in rival safe marginals. For each owner let $s_i(w_{-i})$ be its best solo exercise receipt. At a guardian profile with protective safe product $z$, define
$$
 U=\{i:\ i\text{ owns an exercise action},\quad s_i(z_{-i})\ge b_i(z_{-i})\}.
$$
On $U$ take $A_{ij}=R_i^j(z)-s_i(z_{-i})$, where $j$ uses its unique best solo label. This version of the index test and the row-deletion criterion below require no numerical physical minmax input. Physical uniform minmax punishments are still used in implementing the strategies.

## Replacing the cutoff

Let $m_i$ be the physical uniform upper minmax. The [protection lemma](generic-protection-with-three-nonflat-owners.md#protection-against-each-pure-exercise-label) gives $m_i\le\max(s_i,b_i)$ for owners, and $m_i\le b_i$ for nonowners. In particular every $i\in U$ has $m_i\le s_i$. Replace the artificial-flow cutoff $m_i$ in the calibrated fixed point by $b_i(w_{-i})$: the weight on the artificial flow is $\max(0,\min(1,1+(s_i-b_i)/\eta))$. Keep the safe proposal as a best response for the original physical safe payoff, and keep the protective proposal as a maximizer of the least row.

Against the current independent rivals in a vanishing-hazard sequence, the protective action $z_i$ earns at least $b_i(w_{-i})-O(e)$ when always waiting with the physical live flow. Indeed the normalized discounted weights give a convex combination of live and rival-singleton rows, up to a probability $O(e)$ for rival multiple exercise: even conditional on rival exercise alone, the chance of two or more rival exercises is $O(e)$, with no multiple exercise if the rival hazard is zero. Each retained pure-label row pays at least $b_i$. The best physical safe proposal does at least as well, and its mixture with $z_i$ preserves that lower bound by affinity in its own safe marginal. At a strict limiting inequality $s_i<b_i$, eventually the artificial flow is physical; the safe lower bound strictly dominates cash now at $s_i+O(e)$, so this owner's hazard is exactly zero. A nonowner always has the same physical lower bound. At a guardian product their individual protected rows pay at least $b_i$, covering their floors and, for omitted owners, their own solo alternatives.

Nothing else in the bounded-ratio expansion changes. The cutoff is exact on $U$ at the fixed guardian profile, including $s_i=b_i$. In the unbounded-ratio case the live term vanishes, the supported cash alternatives yield terminal complementarity, and the safe bounds above cover omitted players. At a positive limiting hazard with a sole volunteer, the only problematic case would be $s_i<m_i$. The protection lemma then gives $b_i\ge m_i>s_i$ in the limit, so the tilted flow is eventually physical and the true discounted best-response comparison excludes it. If $U$ is empty at any guardian profile, all prescribed live rewards there cover the corresponding physical floors and every owner's solo cash; the monitored all-safe equilibrium follows. Thus the [index-product theorem and its physical transfers](protected-game-index-product.md) hold with this $U$ and $A$.

## Deleting rows

Starting from $U$, repeatedly delete an owner $i$ whose row is componentwise nonnegative on the current columns, removing its column too. Fix any such order and let $C$ be the resulting set. For each removed owner, all entries on the final columns are nonnegative.

Suppose $C$ is nonempty and its principal submatrix $A_C$ has a bounded nonnegative complementary path, with locally absolutely continuous stocks $v'=v-A_Cq$, measurable rates $q(t)\in\Delta(C)$ and $q_iv_i=0$ almost everywhere. Give every deleted owner zero rate and centered stock
$$
 v_i(t)=\int_0^\infty e^{-u}\sum_{j\in C}q_j(t+u)A_{ij}\,du .
$$
This is bounded and nonnegative. Writing it as $e^t\int_t^\infty e^{-a}\sum_jq_j(a)A_{ij}\,da$ verifies the stock equation almost everywhere. Outside $U$, the analogous uncentered tail averages cover the appropriate floors by protection. The resulting physical complementary calendar implements a uniform Nash payoff. If all of a nonempty $U$ is deleted, the last deleted owner's original column is nonnegative: each earlier deleted row was nonnegative on that column and its own entry is zero. Its constant unit rate gives a path. This treats the empty remainder without assigning a lottery to an empty set.

For the standard LCP use $x\ge0$, $w=q+Ax\ge0$, $x_iw_i=0$. A nonzero homogeneous solution for $A_C$ extends by zero rates to one for $A$. Consequently $A_C$ is $R_0$ if $A$ is. In that case the normal-map degree used in the index formula is unchanged by deletion. Put $q_i=1$ on the removed coordinates. At every solution the first removed owner has $w_i\ge1$ and hence $x_i=0$. In deletion order the same reasoning forces every removed rate to zero, because the previously removed rates have already vanished. Conversely every LCP solution for $(A_C,q_C)$ extends uniquely in rates, with $w_i\ge1$ for every removed owner. This argument works for any $q_C$.

For the degree proof choose $q_C$ outside the images of the boundaries of the finitely many linearity orthants of $\Phi_{A_C}(v)=v^+-A_Cv^-$ and of all its singular linear pieces. These exceptional sets have Lebesgue measure zero. A preimage on the remaining coordinates is nonsingular and avoids the coordinate hyperplanes. On all removed coordinates its unique extension has $v_i=w_i-x_i\ge1$. Near this point the normal map has derivative block triangular after simultaneously reordering the domain and range coordinates: the removed-coordinate block is the identity and the retained-coordinate block is the reduced derivative. Thus each preimage contributes the same orientation sign as the reduced one. Both maps are proper by homogeneity and $R_0$ (their norms on the unit sphere have positive lower bounds). Their global degrees may therefore be counted at this target, giving $d(A)=d(A_C)$. The formula includes the case of no preimages, when both degrees are zero.

## A test using at most three remaining owners

**Corollary.** If at every guardian equilibrium the deletion process leaves at most three owners, then the physical game has a uniform Nash equilibrium payoff. No bounds are imposed on the initial number of owners, total players, or number of safe and exercise labels.

If there is any direct path, or an empty $U$, the constructions above finish. Otherwise all remainders are nonempty. On a remainder with at most three owners, the [three-owner matrix lemma](three-owners-with-a-strategic-prize-selector.md#a-finite-alternative-on-the-singleton-columns) constructs a path whenever some $\theta\in\Delta(C)$ satisfies $A_C\theta\ge0$. Therefore $\operatorname{LCP}(A_C,-\mathbf1)$ has no solution: a solution would have $A_Cx\ge\mathbf1$, so $x\ne0$ and normalization would furnish such a lottery. The preceding positive-offset argument makes $q=(\mathbf1_{U\setminus C},-\mathbf1_C)$ an excluded driving vector for the full $A$.

Equivalently, in this branch each $A$ is $R_0$ (a nonzero homogeneous complementary rate already gives a constant path), and has degree zero: its proper normal map omits the excluded target. The guardian index sum is zero, which is different from one, so the modified index theorem applies.

One can also avoid computing any index. At the finitely many distinct guardian products choose their excluded vectors, extended by zero to other players. Interpolate continuously and boundedly between these prescribed values on the whole safe-product space using disjoint neighborhoods of the finitely many points. Use $s_i+q_i(w)$ as the eligible artificial live flow. For $e=O(\lambda)$ the calibration is exactly protective, and on a subsequence the product is one fixed guardian product. All strictly excluded owners have zero hazard. Dividing the wait-versus-cash comparison by $\lambda$ gives a solution of that point's excluded LCP, including the zero-hazard case. This contradicts the choice of offset. The positive-hazard and $e/\lambda\to\infty$ branches above give the actual uniform payoff. [Bounded-scale calculation](non-q-singleton-matrices-with-a-prize-selector.md#a-bounded-ratio-would-solve-the-excluded-lcp)

The corollary concerns the finite guardian products of the regularized physical game; applying it to a limiting game requires arbitrarily close qualifying payoff arrays as in the index theorem. The eligibility calculation, row deletion, and driving offsets use only finite payoff matrices. No decision procedure for general stochastic games or general bounded-path existence is asserted. This is a paper proof; there was no Lean build for this result.
