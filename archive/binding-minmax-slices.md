# Actual continuation menus on nearly binding minmax actions

The [stopping-floor dual](cheaper-state-floor-envelope.md#floor-prices-as-stopping-laws) charges actions nearly attaining a player's old payoff by expected successor minmax. Use an untilted minimizing parent and the line at the first smaller-timeout state or ordinary cutoff. We test whether the actions underlying the binding floors can be forced at a charged history with actual children that preserve every player's payoff and incentives.

## What can be extracted on a forced action

Let $B_j(h),U_j(h)$ be the old suffix ceiling and honest payoff, with $G_j=B_j-U_j\ge0$. For a charged player $i$ let $\alpha$ be its finite measure on charged histories from the floor stopping mixtures. Its mass is at most $K$ at fixed target $q_*-\gamma$. Write $b_i(h)=\max_a\mathbb E[m_i(y(H'))\mid h,a]$ and $d_i=B_i-b_i\ge0$. The preceding complementarity estimate gives $\int d_i\,d\alpha\le\gamma+o(1)$. For every maximizing action $a^*$, both the expected successor surplus $B_i(H')-m_i(y(H'))$ and the old Bellman loss of $i$ conditional on $a^*$ are at most $d_i(h)$, by $B_i(h)\ge \mathbb E[B_i(H')\mid h,a^*]\ge b_i(h)$.

Let $I_\eta(h)$ contain the actions whose expected successor minmax is at least $b_i(h)-\eta$, and let $\pi_\eta(h)$ be their total old probability. Where positive, probe by conditioning the old own action on this set, leaving rivals and nature at their old laws. This is proof sampling. For old maximal regret $\epsilon$, any player $j$, and any $\kappa>0$,
$$
 \int_{\{\pi_\eta\ge\kappa\}}
   \mathbb E_{\rm probe}[G_j(H')\mid h]\,d\alpha(h)\le K\epsilon/\kappa .
$$
Before division by $\pi_\eta$, the numerator is a nonnegative part of the honest successor expectation. For each stopping rule in the floor mixture advance one step at charged stops and keep the old line at the other histories. At that public line the expected suffix regret is at most root regret, by following the old profile until the line and then best responding. Integrate the rules and divide on the specified event. The actor's integrated surplus and old Bellman loss are each bounded by $\gamma+K\eta+o(1)$ on any subset of these probed histories, by the same conditional inequality with $d_i+\eta$.

Thus with $\epsilon/\kappa\to0$ at fixed $K$, the probed data on the retained slices approach actual all-player menu pairs in probability under the weighted successor law. This follows by compactness, boundedness and vanishing $G_j$ for every $j$. There is no such extraction where every near-maximizing action has zero or regret-scale support. The aggregate near-maximizing set avoids choosing an unused exact maximizer when another nearly maximizing action has enough support.

For the actor define the actual payoff face
$$
        F_i(y)=\{(v,r)\in\mathcal M_y:v_i=m_i(y)\},\qquad
        q^{\,i}(y)=\min_{F_i(y)} r.
$$
Immediate minmax makes the face nonempty, and absorbers have their true singleton. Given any $\delta>0$, finite-state compactness gives $\xi>0$ such that a finite suffix with timeout $\le q^{\,i}(y)-\delta$ cannot simultaneously have $B_i-m_i\le\xi$ and all $G_j\le\xi$. Otherwise a convergent subsequence gives a cheaper actual pair in the face. Consequently the weighted probed successor mass of such apparently cheaper suffixes on the retained slices is at most
$$
      \frac{\gamma+K\eta+o(1)}{\xi}+\frac{|I|K\epsilon}{\kappa\xi}.
$$
Here $|I|$ is the number of players. The estimate separates the actor-face price from the rivals' conditional regret. In particular $q_y<1$ need not imply $q^{\,i}(y)<1$.

If the direct cheaper-state selector has nominal saving $\delta>0$ and vanishing own-action projection, its dual certificate with convex actual menus has total signed floor contribution at least $\delta-\gamma-o(1)$. Indeed bounded regular prices pair negligibly with this selector. Stops with $d_i>\eta_0$ contribute at most a fixed payoff-range bound times $(\gamma+o(1))/\eta_0$, summed over the finitely many players. Choose $\gamma>0$ small relative to a fixed $\eta_0>0$. Some charged stops with $d_i\le\eta_0$ then have positive aggregate shortfall contribution and positive honest hit probability by the bound $K(\gamma)$. This supplies a region for the actual forced-slice test. The same reasoning cannot keep the hitting probability fixed as $\gamma\downarrow0$ unless one controls $K(\gamma)$.

## An actual forced-action test

At a limiting old predecessor let $u=B=U$, let $r^0$ be its conditional timeout, and let $x$ be its old product. Equality of the ceilings and honest payoffs holds almost everywhere under limiting bounded floor stopping mixtures, by the old optional regret bound. Fix a maximizing $a^*$ for the actor $i$. Prescribe it purely, keeping the rival product $x_{-i}$. At each positive-probability forced label $z=(a_{-i},y)$ choose an actual pair $(v(z),r(z))\in\mathcal M_y$, where $y$ is the observed successor. Flag actions outside the new product support publicly and use immediate successor minmax. In particular an actor deviation from $a^*$ flags, and its expected payoff is at most the old $b_i\le u_i$.

With forced branch probabilities $p_z$ and old rival supports $S_j$, the exact test for preserving $u$ and all unilateral comparisons is
$$
\begin{split}
  \sum_zp_z(v_i(z)-m_i(y(z)))&=u_i-b_i,\\
  \mathbb E[v_j(Z)\mid A_j=a]&=u_j &&(j\ne i,\ a\in S_j),\\
  \mathbb E[m_j(Y')\mid a^*,a_j,x_{-(i,j)}]&\le u_j
                                   &&(j\ne i,\ a_j\notin S_j).
\end{split}
$$
The first row is the actor's nonnegative surplus budget. At exact binding $u_i=b_i$, each positive-probability branch must lie in $F_i(y)$. Near binding one has only the budget shown. The second row consists of conditional payoffs, even if the unconditional forced payoff vector already equals $u$. The third row is a check at the **new** forced product.

These requirements give an actual pair $(u,\sum_zp_zr(z))$ at the predecessor. Pasting uniform finite approximations controls every unilateral behavioral deviation: supported actions match the promised coordinate, unsupported actions flag at the physical successor, and each child has vanishing regret even conditional on the full past. The actor's own alternative moves use the old rival distribution, so their flags remain capped. No payoff bound on a rival's unused move against the old move of $i$ is transferred to the forced slice.

For a genuine minimizing parent, the old conditional timeout on a positive charged mass of predecessors is already minimal at its own payoff. For fixed $a>0$, the triples permitting an actual same-payoff improvement of at least $a$ form a compact set. If a limiting charged predecessor law gave that set positive mass, finitely many small neighborhoods with chosen actual matching children give a positively reached honest first-hit line, by the bounded total charge at this fixed target. Uniform payoff matching and the old ceilings bound every root deviation after grafting; on the honest hit event timeout saves at least $a-o(1)$. Diagonalize over the neighborhood radii to contradict the genuine root minimum. In particular, a strict feasible forced-slice improvement on positive charged mass is enough. One may use a complete limiting forced protocol in the cover, because it belongs to the actual menu of the observed predecessor state.

For convex compact branch menus the exact-binding test has a finite price form, conditional on passing the unused-action caps. Its minimum forced timeout under the supported rival equalities is
$$
 \sup_{\lambda}\ \sum_zp_z\min_{(v,r)\in F_i(y(z))}
             \left\{r+\sum_{j\ne i}\lambda_j(a_j(z))(v_j-u_j)\right\}.
$$
The real multipliers are free on the rival support rows. Their normalization absorbs each positive support probability. For the proof first constrain them to a ball. Finite minimax gives the timeout objective plus the radius times the norm of the supported violations. Send the radius to infinity and use compactness. This includes the value $+\infty$ when those equalities are infeasible. For positive actor slack use the full actual menu and one additional free multiplier for the surplus budget. This formula does not implement a convexification of nonconvex actual menus.

With one rival and exact binding the supported equalities decouple by the rival's own action. In each row use its physical successor probabilities to choose actual face contracts with that row's expected payoff exactly $u_j$; minimize its conditional timeout on the compact actual product. If every supported row is feasible and the unused-action caps pass, the weighted sum of the per-row optima gives the exact forced timeout. With several rivals, choosing each row separately generally relaxes the shared vector feasibility at a successor.

A sufficient special case is that $a^*$ makes the next-state distribution independent of all rival actions. If one actual contract per successor reproduces $u$ on average and strictly reduces timeout, prescribing these same children after every rival action makes the rivals exactly indifferent and preserves the actor caps. Positive honest hit probability then gives the fixed improvement above.

Several distinct maximizing actions can also be used together. Fix one actual child assignment for each publicly distinct $a^*$ and require its actor expectation to equal $u_i$. Mix independently among these actions. Replace the rival conditional equalities and unsupported-action inequalities by their averages with the chosen mixture weights. The actor's remaining actions can use the old minmax flags. The resulting feasibility test in the weights is linear, and its timeout is the corresponding weighted sum. One needs distinct public actions, or another actual way to select the assignment. Selecting multiple contracts at the same action and successor by an extra lottery is a separate implementation problem.

## Exact tests of the two obstructions

**History-specific actual children can fix a rival's action comparison.** At $s$ row chooses $W,Q$, column chooses $A,B$, and a third player is an indifferent dispatcher with a dummy current action. Row and dispatcher always earn zero. $W$ enters $z$ regardless of column, with the dispatcher able to choose either immediate absorption paying column $1/2$, or a frozen live state with constant column payoff $1/2$. Against $Q$, $A$ enters $y_A$ and $B$ enters $y_B$. The dispatcher at $y_A$ can choose absorbing column payoffs $0,1/2$, and at $y_B$ can choose $1/2,1$. The other players are dummy at these successor states.

The old finite parent plays $W$ and fair $A,B$, with a half chance of frozen-state cutoff at $z$. Its payoff is $(0,1/2,0)$, timeout $1/2$, and regret zero: column's rivals use $W$, and row and dispatcher are indifferent. $Q$ binds at row's minmax of zero. If forced $Q$ uses actual column payoffs 0 at $y_A$ and 1 at $y_B$, the honest average vector is unchanged and timeout is zero, but column gains $1/2$ by choosing $B$. Instead use the actual payoff-$1/2$ contract at each of the two successors. Both supported actions then tie at the old payoff and zero timeout is achieved with exact regret zero. The old positive timeout here is nonminimal. The example shows how the conditional constraints may matter even when the overall payoff vector matches.

**Two distinct binding actions can cancel the rival comparisons.** Let row always earn zero. Its old move $W$ against either column action enters a zero-payoff live state where an indifferent player can terminate at zero or keep the state live. The old parent uses a half timeout there and column is fair over $A,B$. Add two row moves $Q_+,Q_-$, both absorbing. The column reward vector across $A,B$ is $(1,-1)$ under $Q_+$, and $(-1,1)$ under $Q_-$. Both moves bind at row's floor of zero. Each forced pure action against fair column matches the honest old payoff zero and allows a fixed column gain. A fair independent mixture of $Q_+,Q_-$ makes both column actions pay zero and gives immediate absorption and zero regret. This uses only the two true available payoff vectors at each mixture support. The old positive timeout is nonminimal.

**A genuine source minimum with one unused maximizing action.** Take two players with the following root table:
$$
\begin{array}{c|cc}
 & A & B\\ \hline
 W & y & z\\
 Q & t & \text{absorbs at }(0,2).
\end{array}
$$
States $x,z$ are frozen with constant payoffs $(1,1),(1/4,1)$ respectively. At $y$ column chooses either true absorption at $(1/4,1)$ or entry to $x$. At $t$ column chooses immediate true absorption at $(1/2,0)$ or $(1/2,1)$. Row is dummy after the root. Take live flows at $s,y$ to be $(1/4,1)$ and at $t$ to be $(1/2,1)$. Minmaxs at $s,y$ are $(1/4,1)$, since column can cap row there and row's $W$ guarantees $1/4$, while $B$ guarantees column 1 and row $W$ caps it at 1. At $t$ the minmax is $(1/2,1)$. Every real actual contract at $t$ pays $(1/2,1)$, even though an arbitrary old off-path policy there may pay column zero and give her conditional regret 1. The actual minimum timeout at $t$ is zero.

Here the genuine root minimum is $1/3$ over all finite behavioral parents at vanishing regret. Write $p=\Pr(Q)$, $\beta=\Pr(B)$. Column's regret is at least $p(1-\beta)$, because choosing $B$ yields 2 rather than at most 1 against $Q$, and both column actions yield 1 against $W$. If $p$ stays positive along a vanishing-regret subsequence then $\beta\to1$, while row's $W$ gives at least $1/4$ and $Q$ gives at most $(1-\beta)/2$. A deviation to $W$ would then have a fixed gain. Hence $p\to0$. For the $y$-child with timeout $r_y$ its honest row payoff is at most $1/4+3r_y/4$, including when it cuts immediately at $y$. Row's $Q$ ensures $(1-\beta)/2$ against the current column. Taking any limiting $\beta,r_y$ in a vanishing-regret sequence gives
$$
       (1-\beta)r_y\ge 1/3-2\beta/3,\qquad
       q=(1-\beta)r_y+\beta\ge1/3+\beta/3 .
$$
An immediate root cutoff has timeout one. Play $WA$ and at $y$ choose $x$ with probability $1/3$ before cutoff. This attains $1/3$ with exact regret zero, and the lower bound forces $p,\beta\to0$ and the selected root payoff $(1/2,1)$ at this minimum.

The sole maximizing row floor action against $A$ is $Q$, whose expected successor minmax is $1/2$; $W$'s is only $1/4$. It is unused in the old parent. Force $Q$ and pick the actual zero-timeout child $(1/2,1)$ at $t$. It matches the **entire** old honest payoff vector, but column deviates to $B$ for 2. Any positive fixed insertion probability for $Q$ has a fixed column incentive error. Moreover the old $WA$ parent may prescribe the low-payoff absorption off path at $t$, so the actor's old successor ceiling is exactly minmax there while the rival's old promise is unattainable. Prescribing that low continuation with rare positive $p$ gives old regret $2p$ and the same conditional gap 1 at $t$. This verifies the support limitation in the extraction inequality quantitatively. The frozen states have timeout minimum one and are solved by their constant payoffs, so the full reduction removes them. This genuine source minimum does not realize the conjectural reduced interior maximum.

**The actor face may be expensive even with a cheap unrestricted child.** At live $y$ let a dummy actor receive zero on the live state and 1 on the sole absorber. An indifferent dispatcher can stay or trigger absorption paying 1 to the actor and zero to itself. The actor's minmax is zero, and every finite child has $v_i=1-r$. Unrestricted actual minimum is zero, but the actor face has $q^{\,i}(y)=1$. A small surplus budget permits only a small saving. This example isolates the actor coordinate even before testing any rival's action preferences.

## Remaining obligation

The extraction bound can recover all-player successor contracts on regularly sampled floor slices, and the exact forced test gives fixed progress if those contracts keep all rival rows admissible at a fixed saving. Neither the actor's minmax binding condition nor full honest vector matching implies the new rival comparisons. Actions with negligible old support can additionally have arbitrary old rival continuation regret. At a genuinely reduced maximum the outstanding step is to show that the bounded stopping-floor prices cannot be sustained entirely by unaffordable actor faces or by these rival comparisons, or to find a different product of rival moves and compensating actual children. The exact fixtures above test these implications without settling the reduced conjecture.

## Verification and replay

Independent reviewers reconstructed the support-weighted successor estimate, the forced-slice conditional and price tests, and the genuine source minimum with its rare supported variant. The [Lean check](BindingMinmaxSlices.lean) verifies the zero-surplus face calculation, the finite support-threshold inequality, and both exact algebraic lower bounds in the genuine source witness. The stopping-line, game strategy, and finite separation arguments are on paper. All four declarations use propext, Classical.choice, and Quot.sound. [Replay record](binding_minmax_slices_replay.jsonl)

Run the following command from this directory. It uses Lean 4.33.1 and prebuilt mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474, with one worker, 55 CPU seconds, 75 wall seconds, and 2,200 MB Lean memory.

```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source BindingMinmaxSlices.lean --log binding_minmax_slices_replay.jsonl
```

The [negligible-support follow-up](negligible-support-probes.md) handles repeated payoff-matched probes by public scores and gives an exact incumbent-side repair price at sparse occurrences.
