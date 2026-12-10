# Using the probability of exit during a return excursion

In a minimal counterexample with the fewest live states, let $F$ be the true or collapsed absorbing states, $s$ a remaining live state and $m$ the physical upper minmax. There are no solved live states. Write $K_s$ for the convex hull of $m(s)$ and the true absorbing rewards reachable from $s$. For a bounded return price $v$ just above or within a fixed small distance below the floor $m(s)$, freezing $s$ at $v$ is a smaller game. Its uniform witnesses have honest probability of indefinitely avoiding $F\cup\{s\}$ tending to zero. Otherwise the [surviving-path theorem](survival-occupation-bridges.md) supplies a physical live state with error below its strictly positive unsolvability gap. The frozen upper minmax $m^v_i(z)$ satisfies $m^v_i(z)\ge m_i(z)-\|(m(s)-v)_+\|_\infty$. In fact the coordinatewise bound with $(m_i(s)-v_i)_+$ holds. The [anchor proof](anchor-forced-exit.md) establishes the excursion truncation and minmax comparison.

A proper excursion at price $v$ means a limit of these finite public prefixes, with every limiting honest endpoint a return to $s$ or a true absorption. At an emergency live deadline in a finite approximation, terminate the whole construction, paying $\min(m,m^v)$ at its physical state. This preserves the vanishing-regret upper comparison at $v$: decreasing the deadline payout can only decrease a deviator's payoff, and the honest chance of an emergency vanishes. Take a common convergent subsequence of honest endpoint laws at the finitely many successors. This definition uses no common bound on physical excursion lengths.

**Test.** Fix parameters $h>0,\rho>0,\xi\ge0$ and an integer $L$. At each needed anchor continuation price
$$
 w\in K_s,\qquad w\ge m(s)-(h+L\xi)\mathbf1
$$
suppose there are proper excursions at the raised return price $w+h\mathbf1$, and one anchor product $x$. For successor $z$, let $e(z)$ be the excursion's honest probability of true absorption and let $Y(z)$ be its honest expected payoff when an actual return pays $w$. Direct anchor returns have $e(s)=0,Y(s)=w$. Genuine absorbers have $e=1,Y=r$. Let $P_y$ average their values over the physical successor distribution under anchor action law $y$. Assume
$$
 P_x e\ge\rho,\qquad
 P_{d_i,x_{-i}}Y_i-P_xY_i
      \le hP_{d_i,x_{-i}}e+\xi
 \quad\hbox{for every player and every pure }d_i.                    \tag{1}
$$
Only prices encountered in the backwards construction need the test. The upper menu at the different successor states must be simultaneously selected for all comparisons at that price. The assumption is checkable with a proposed family of actual excursions; it does not follow from a list of feasible payoff vectors alone.

**Proposition.** If such parameters and menus exist along a sequence with
$$
 h\longrightarrow0,\qquad L\xi\longrightarrow0,\qquad L\rho\longrightarrow\infty,
$$
the supposed minimal counterexample is impossible.

**Return-price comparison.** Fix a successor and condition on the preceding public history and the anchor action. In a finite excursion let $\bar e$ be the prescribed probability of nonreturn and $e_\tau$ the corresponding probability under an arbitrary continuation deviation. Both events include the emergency deadline. Call the terminal evaluations $J_\tau(v)$ when a return pays $v$. The identity
$$
 J_\tau(w)-J_{\rm pres}(w)=
       J_\tau(w+h\mathbf1)-J_{\rm pres}(w+h\mathbf1)
                   +h(e_\tau-\bar e)
$$
holds for each player's scalar comparison. The first difference is bounded by the excursion's vanishing approximation error. A direct absorber or direct return also satisfies the inequality, since its prescribed and deviating probabilities coincide and nothing new is done before the next anchor. Thus when a player chooses $d_i$ at the anchor, their gain through this entire excursion at the actual continuation price is bounded, up to approximation error, by
$$
 hP_{d_i,x_{-i}}e+\xi+
       h\bigl(\Pr_\tau(\text{nonreturn this excursion})
                        -P_{d_i,x_{-i}}e\bigr)
 = h\Pr_\tau(\text{nonreturn this excursion})+\xi .                 \tag{2}
$$
Probabilities here are conditional on reaching that visit and on the player's chosen action, with the honest rivals sampled independently. The deviating continuation can condition on all realized public actions and the successor. The honest nonreturn used for cancellation is computed at the same successor as that deviation. The trial's root honest exit $P_xe$ would give a different bound. Finite versions of (1) and (2) have arbitrarily small additional errors under convergence of the honest kernel. No limit of deviating laws is required.

**Floor across visit counts.** Start with $w_0=m(s)$. At level $l=1,\ldots,L$, use (1) at $w_{l-1}$, and take $w_l=P_xY$. An honest return to $s$ continues into level $l-1$; a return from level one pays the final anchor deadline $m(s)$. All $w_l\in K_s$ by induction. For fixed $l$, these limiting prices are approximated by finite trees: choose each of finitely many excursions to within an arbitrarily small error in terminal regret and honest law, and graft the chosen lower levels at returns. The finite total visit count bounds the sum of these errors. In the accounting one can retain the exact $w_{r-1}$ as the ledger value of a return; the ledger increments then telescope, including under arbitrary deviations.

Put $D_0=0$ and $D_l=h+l\xi$ for $l\ge1$. Suppose $w_a\ge m(s)-D_a\mathbf1$ for $a<l$. At an emergency during level $r$, its label may be below the original minmax only by $(D_{r-1}-h)_+\le(r-1)\xi$, since the frozen price for that excursion is $w_{r-1}+h\mathbf1$. There have then been exactly $l-r+1$ visits in the tree started at level $l$. At any other ending there are at most $l$ visits and no floor reduction. For any deviation, summation of (2) gives upper gain at most $h\Pr_\tau(\text{one nonreturn})+\xi\mathbb E_\tau[\#\text{visits}]$ plus vanishing finite-approximation error. True absorption and emergency end the tree and qualify as nonreturn at most once. A final anchor deadline follows a return and incurs no $h$ charge. Restore the original $m$ at an emergency. For each terminal path, its added floor payment plus $\xi$ times the visited count is at most $l\xi$. Consequently, relative to the honest limiting value $w_l$, every unrestricted deviator's expected restored terminal payout is at most $w_l(i)+h+l\xi+o(1)$. This estimate is applied to the physical Bellman floor response, which chooses at each reached history a pure action maximizing expected successor $m_i$. The expected current $m_i$ is then nondecreasing, and bounded stopping in the finite physical tree guarantees at least $m_i(s)$ when every actual terminal label is the appropriate minmax or true absorbing reward. Let the finite approximation error go to zero for this fixed $l$. It follows that $w_l\ge m(s)-D_l\mathbf1$, closing the recursion. Paying the full prefix error anew to obtain each next floor would introduce a spurious quadratic factor in $L$.

At the root the honest probability of using all $L$ visits and returning once more is at most $(1-\rho)^L$; the probability of any honest emergency is arbitrarily small for fixed parameters. Restoring the true minmax at such emergencies changes honest expected payoffs by a vanishing approximation error. Formula (2) and the preceding floor correction give vanishing regret for these minmax-cutoff prefixes under the limit in the proposition. The [finite-prefix implementation](minmax-timeout.md#extension-of-the-sufficient-direction-to-several-live-states) with public identification on the rare union of deadlines yields an original uniform payoff. The horizon threshold comes after the complete finite choice of visits and excursion lengths. This proves the proposition.

**A forced-action application.** At each price choose a player $k$ and action law $b$, and solve the anchor game with payoff $P_yY$ under the constraint that $k$ use $b$ with share $t$. Suppose that $P_{b,x_{-k}}e\ge\beta$, and for every own action $d$ one has
$$
             P_{d,x_{-k}}Y_k-P_{b,x_{-k}}Y_k
                \le C P_{d,x_{-k}}e+\kappa .
$$
The other players optimize freely. The feasible comparison $(1-t)d+tb$ gives (1) with $h\ge Ct,\rho=t\beta,\xi=t\kappa$. Only the selected constrained equilibrium's rival product is needed in these bounds. Positive $\beta$ and finite $C$ may be replaced by sequence-dependent values if $h\to0,\ Lt\kappa\to0,\ Lt\beta\to\infty$. The prescribed exit can occur after an arbitrarily long interval away from the anchor. The comparison permits players to suppress it completely.

For instance, at $s$, player 1 can return directly to $s$ or move to $z$; at $z$ there is no strategic choice and chance returns to $s$ or enters an absorber with probabilities $1/2,1/2$. Take live rewards zero and absorbing vector $(1,2)$, with player 2 passive. The upper minmax vector is $(1,0)$ at $s$ (at $z$ the second player's minmax equals 1). Every $w\in K_s$ has first coordinate 1. Moving to $z$ preserves that coordinate and has a virtual departure probability $1/2$, although no move at $s$ reaches a true absorber directly. This example separates the tests at that specified anchor.

**Remaining obstruction.** For each admissible schedule of parameters, some near-floor continuation price in a minimal counterexample must lack the corresponding positive-hazard anchor product and raised-price excursion choice. Different schedules may give different failure prices. The criterion does not prove that suitable products exist for arbitrary games. In particular a nonreturn probability that is merely positive at each queried price can decay too rapidly along the recursion, and honesty at the *unraised* price provides no suppression credit. The calendar can be specified only after assessing the available hazard and error scales. The proof and example were checked by independent paper reconstruction. No local solver or build was used.
