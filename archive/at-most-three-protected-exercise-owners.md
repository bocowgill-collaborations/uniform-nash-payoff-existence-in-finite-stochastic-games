# Uniform equilibrium with at most three protected exercise owners

Consider a finite public stopping game with at least two exercise owners and any number of strategic players with only safe actions. Everyone has a safe action at every live state. A joint safe action controls the next live state and the current payoff. Any exercise absorbs and pays a permanent prize depending on the state and the full action tuple. For each owner select one exercise label at a designated home that pays its exerciser zero against every safe rival tuple. Every other solo exercise pays its exerciser at most zero. Homes can coincide. Under every safe joint policy, including history-dependent policies, the mean time to reach each site allowing exercise is uniformly bounded from every live start. Rewards are bounded.

At a site where a rival can exercise, fix the rivals' conditional safe and exercise labels and a lottery over the possible rival solo exercisers. An owner is *protected* if some such test gives it expected receipt at most zero for every one of its safe labels. The test includes undesignated exercise labels and sites.

**Theorem.** If at most three owners are protected, the game has a uniform Nash payoff. The number of owners who fail the protection test is unrestricted. One physical behavioral profile for each accuracy works from all initial states, at all sufficiently long horizons, against all unilateral behavioral deviations.

## Punishments and reference labels

Write \(P\) for the protected owners. Their rivals can enforce a uniform upper bound of zero with arbitrarily small slack. At the site in the test, rival \(j\) independently attempts with probability \(\xi q_j\), where \(q\) is the testing lottery. The owner's rivals act safely everywhere else. Conditional on the owner acting safely at that site, the expected contribution from exits is at most \(O(\xi^2)\) per visit. On its own first exercise the chance of a collision is at most \(\xi\), and a solo pays at most zero. The uniform hitting bound gives \(O(1/\xi)\) expected time to absorption under any deviation. The resulting upper error is \(O(\xi+1/(N\xi))\) for the \(N\)-stage average. [Protection test and travel estimate](no-strict-singleton-lottery-in-communicating-stopping-games.md#1-which-owners-can-be-punished)

For an owner outside \(P\), let \(c_i\) be the minimum, over the rival tests, of the best pure safe reply's expected receipt. It is strictly positive by compactness. For a safe-only player define \(c_i\) by the same minimum restricted to designated home singleton rows, allowing either sign. The minimizing test implements an upper bound \(c_i\) by the preceding rare-attempt construction. A safe-only player cannot preempt. For an owner outside \(P\), the solo cap zero is below \(c_i\).

At each exercise site and fixed rivals' safe product, every player outside \(P\) has a mixed safe label that earns at least \(c_i\) on every row in its test there. The test uses all rival singletons for an owner and the designated singleton rows for a safe-only player. Indeed a lottery on rival identities and exercise labels is realized by choosing the identity lottery and each rival's conditional exercise distribution. Every such lottery permits a best safe reply worth at least \(c_i\). Finite matrix minimax gives one mixed safe reply covering all rows. At sites with no rival rows the constraint is vacuous. The resulting sets of reference labels are nonempty, convex and have closed graph. Owners in \(P\) can use arbitrary safe reference labels. Call a safe product \(w\) *admitted* when its marginals belong to these sets against the other marginals at every exercise site. Kakutani gives such a product.

## When the protection test finds no owner

Suppose \(P=\varnothing\). Restrict every player to safe actions. Take stationary equilibria of the normalized discounted safe games along discounts \(\delta\downarrow0\). Their values \(V_i^\delta\) satisfy \(\|V_i^\delta-P^\delta V_i^\delta\|_\infty=O(\delta)\) for the honest safe transition \(P^\delta\), by the discounted payoff identity and bounded flows. Stopping the telescoping sum at a common reachable home bounds all state differences by \(O(\delta)\). Along a subsequence the policies converge to \(w^0\), all values converge to a state-independent \(v_i\), and the differences from the value at that home, divided by \(\delta\), converge to a bounded bias \(d_i\). The discounted one-step inequalities give, for every pure safe action \(a\),
\[
 v_i+d_i(s)\ \ge\ g_i(s,a,w^0_{-i})+P_s(a,w^0_{-i})d_i .
\]
Here \(g_i\) is the live flow. Equality holds on the support of \(w_i^0(s)\).

Against these safe rivals, sum the inequalities over the safe stages before the player's first exercise or the horizon. The bias contributes at most its oscillation. Any remaining stages after exercise pay at most zero. Thus an owner can earn at most \(\max(v_i,0)+O(1/N)\) from any state, while the honest safe profile earns \(v_i+O(1/N)\). The analogous bound for a safe-only player is \(v_i+O(1/N)\). If every owner's \(v_i\) is nonnegative, this already supplies the claimed profile. Otherwise choose an owner with \(v_i<0\). Its rivals' stationary safe strategies enforce a physical upper bound of zero against every deviation. Put this owner alone in \(P\) for the rest of the proof. The pinning and calendar arguments below use only its attainable home solo and this physical upper bound. The other owners retain their positive caps and reference labels.

## The three-owner alternative

We now have \(1\le |P|\le3\). For an admitted \(w\), let \(R_i^j(w)\) be the physical receipt to player \(i\) when \(j\) takes its designated exercise and everyone else uses \(w\) at that site. Form the zero-diagonal matrix \(A=(R_i^j(w))_{i,j\in P}\).

Suppose some admitted product has a probability vector \(\theta\) on \(P\) with \(A\theta\ge0\). The three-owner classification gives a bounded nonnegative, locally absolutely continuous path \(v\) and measurable \(q(t)\in\Delta(P)\) satisfying
\[
 v'=v-Aq,\qquad q_i v_i=0\quad\text{almost everywhere}.
\]
The classification includes weak inequalities, zero columns, and lotteries with smaller support. In the sole case requiring a nonconstant path, the three columns form a signed cycle with product of gains greater than product of losses. [Three-owner classification and construction](three-owners-with-a-strategic-prize-selector.md#a-finite-alternative-on-the-singleton-columns)

Give each player \(i\in P\) price \(W_i(t)=v_i(t)\). For everyone else set
\[
 W_i(t)=\int_0^\infty e^{-a}\sum_{j\in P}q_j(t+a)R_i^j(w)\,da .
\]
These outside prices are at least \(c_i\) since each used row is protected by \(w_i\). Each price satisfies \(W_i'=W_i-\sum_jq_jR_i^j(w)\). All owners' prices cover their solo cap and every player's price covers its physical punishment. A scheduled owner has price zero almost everywhere on its positive rate.

The monitored calendar partitions a finite operational interval into small cells, splits each cell's discounted singleton masses into successive trials, and visits each designated home before making its offer. Uniform safe hitting makes this travel possible under unilateral changes of safe actions. The conditional score for a safe action at a rival's trial is the trial probability times the change in its singleton receipt. Honest scores are centered, and summing deviations' scores up to the first alarm bounds their gain. An identified player can be punished from the observed state at the physical upper bound above. If a single owner supplies the only infinite total rate, the final offer is its sure home solo, and its refusal can be punished at zero. With at least two infinite rates, rival offers alone make the endpoint unlikely under every unilateral deviation. The finite calendar's mean physical duration bounds its contribution of live flows uniformly in the deviation. The calendar theorem therefore implements \(W(0)\) from each live start. [Physical embedding and uniform horizon bounds](uniform-equilibrium-with-controlled-communicating-safe-states.md#visiting-actual-sites-and-checking-all-deviations)

It remains to treat the case where no admitted product has the indicated lottery. Use the constant auxiliary offsets \(f_i=-1\) on \(P\). If the uniform Nash conclusion failed, the honest-centered pinning theorem would give an admitted product and a finite vector \(x\ge0\) on \(P\) with \(Ax+f_P\ge0\) and \(x_i(Ax+f_P)_i=0\). In particular \(Ax\ge\mathbf1\). Its mass is positive, so normalizing \(x\) gives the excluded lottery at that very product. This proves the theorem. [Pinning of owners' safe labels and the finite complementarity test](pinning-the-safe-actions-of-exercise-owners.md)

## A fixed semimonotone block

The same proof permits a larger nonempty \(P\) when it has a fixed partition \(P=D\cup C\) with \(|C|\le3\). Assume that at every admitted product \(A_{DC}\ge0\) and \(A_{DD}\) is semimonotone. This means that for every nonzero \(x\ge0\) on \(D\), some \(i\) with \(x_i>0\) has \((A_{DD}x)_i\ge0\). Either part may be empty.

If \(C\) is empty, the semimonotone path theorem gives a bounded complementary path on \(P\). If \(C\) is nonempty and \(A_{CC}\) admits a feasible lottery at any admitted product, take the three-owner path there. Extend it to each \(i\in D\) by setting \(q_i=0\) and using the discounted tail of its receipts from \(C\). The cross-block inequality makes these added prices nonnegative. The same physical calendar applies. [Semimonotone path lemma and block extension](three-owners-and-a-semimonotone-block.md)

Otherwise fix \(f_D=+\mathbf1\) and \(f_C=-\mathbf1\). In any finite complementarity solution, \(x_D\ne0\) would give an active \(i\in D\) with \((A_{DD}x_D)_i\ge0\). Its slack is at least one because \(A_{DC}x_C\ge0\), contradicting complementarity. Thus \(x_D=0\) and \(A_{CC}x_C\ge\mathbf1\), which would give the excluded lottery. These offsets work at every admitted product because the partition is fixed.
