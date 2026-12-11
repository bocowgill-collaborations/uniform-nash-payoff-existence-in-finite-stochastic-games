# Simultaneous protected payoffs and successor prices on a long finite block

Fix a finite public stochastic game, a nonempty set \(P\) of players, and weights \(w_i>0\) for \(i\in P\). For each player \(i\), let \(m_i(s)\) be the uniform upper minmax against independent behavioral opponents. Let \(W(s)\) be the cooperative optimal mean of \(\sum_{i\in P}w_i g_i\). At the initial state \(s\) assume
\[
W(s)=\sum_{i\in P}w_i m_i(s).
\]
Write \(R\) for the remaining players. On a block of \(n\) dates prescribe to each \(r\in R\) any real payoff table on its finite public trajectories. Alternatively, fix its behavioral policy. These choices can vary with \(n\) and the preceding history. For a given law on the block let
\[
A_i=\mathbb E\left[n^{-1}\sum_{t=1}^n g_i(S_t,a_t)\right],\qquad B_i=\mathbb E\,m_i(S_{n+1}).
\]

**Finite-block theorem.** There are constants \(C,b>0\) depending only on the physical game and the weights such that one independent behavioral profile on the block has all the following properties.

1. Under honesty each of \(A_i,B_i\) is within \(Cn^{-b}\) of \(m_i(s)\) for every \(i\in P\).
2. Under every unilateral residual deviation, \(|B_i-m_i(s)|\le Cn^{-b}\) for each \(i\in P\).
3. Under every unilateral deviation by \(i\in P\), \(B_i\le m_i(s)+Cn^{-b}\).
4. Every optimizing residual player is an exact best reply for its supplied trajectory score under the honest profile. Fixed residual policies can be retained. The estimates in 1–3 are uniform in these scores and policies.

The protecting profile may depend on the supplied objectives. For an increasing calendar applied from arbitrary subsequent states, the tight equality is needed at those starts or a separate stopping argument is needed.

## Bounds for arbitrary weights on the block's two payoffs

For \(0\le t\le1\) put \(F_i(t)=t A_i+(1-t)B_i\). Uniformly in \(t,s,i\), its \(n\)-date independent upper minmax differs from \(m_i(s)\) by \(O(n^{-a})\) for some \(0<a<1\). Indeed the physical \(k\)-stage upper minmax \(m_i^k\) satisfies \(\|m_i^k-m_i\|_\infty=O(k^{-a})\) by the independent discounted Bellman recursion, Puiseux expansion and contraction estimate in the [finite-block rate proof](mixed-baseline-root-protection.md). At \(t=n/(n+k)\), the \(n\)-date evaluation with \(m_i^k\) as terminal reward has exactly the \((n+k)\)-date upper minmax, by backward induction. The replacement by \(m_i\) costs at most \(O(k^{1-a}/(n+k))=O(n^{-a})\) for \(k\ge1\). The case \(k=0\) uses the physical \(n\)-stage bound directly. The successive grid weights are at distance at most \(1/n\), and \(F_i(t)\) is uniformly Lipschitz in \(t\), including at zero by continuity. Fix \(d=d_n=K n^{-a}>0\) bounding these errors and \(1/n\) after increasing \(K\). We work with \(n\) large enough that all parameters below lie in \((0,1/2)\); bounded payoffs cover the remaining \(n\) by increasing \(C\).

For every physical joint policy, the weighted sums of \(A_i\) and \(B_i\) are at most \(W(s)+O(1/n)\) and \(W(s)\), respectively. The first estimate is the cooperative finite-MDP bias inequality. The second follows from \(\sum_i w_i m_i(x)\le W(x)\) at every state by finite-horizon Nash and from \(P_a W(x)\le W(x)\) at every joint action by the cooperative Bellman inequality. See the [cooperative estimates](fast-exit.md). Both bounds also apply to lotteries over laws.

## Finite plan tests with a common evaluation

Represent each block policy by a mixed plan in its finite strategic form. A mixed plan samples a deterministic public-history contingent plan privately. Independent mixed plans have realization-equivalent behavioral strategies by perfect recall, including against every unilateral deviation. The realization equivalence holds simultaneously against all rival plans.

Fix \(0<\theta,\eta,\xi<1/2\) and write \(F_i=\theta A_i+(1-\theta)B_i\). Besides the honest actors introduce one tester for every \((r,i,\pm)\in R\times P\times\{+,-\}\). In the corresponding experiment replace only \(r\)'s entire honest plan by the tester's plan. The tester optimizes \(+F_i\) or \(-F_i\) for that experiment, with no restriction on its pure or mixed replacement plan. Let \(F_i^a\) denote the score in experiment \(a\), including the honest experiment \(0\). All scores from different experiments use the same \(\theta\). Each honest residual maximizes its supplied score in experiment \(0\), or is held fixed as specified. Give each \(i\in P\) the utility
\[
 U_i=(1-\xi)\min_a\big[(1-\eta)F_i^0+\eta F_i^a\big]
       +\xi\min(A_i^0,B_i^0).
\]
All probabilities here are internal to the calculation of payoffs. The minima apply to expectations. Utilities are continuous and concave in each agent's own mixed plan, as the experiments replacing residual policies never replace the action of a protected agent. The other agents' utilities are affine in their own plans. The best-reply product thus has a Kakutani fixed point.

Against any fixed choices of the other agents, a protected actor has a response giving
\[
 U_i\ \ge\ m_i(s)-O(d+\eta^2+\xi\eta).
\]
For proof, view both minima as the minimum of one objective over a pair consisting of an experiment index and a choice of \(A_i^0\) or \(B_i^0\). Apply finite minimax with the protector choosing its plan against a distribution on these pairs. Only its two marginals enter, since the second term is always evaluated under honesty. Let \(\rho_a\) give the probabilities of experiments and let \(u\in[0,1]\) be the induced mixing weight on \(A_i^0\). The first term before its factor \(1-\xi\) selects the honest opponent tuple with probability \(1-\eta\) and the experiments with total probability \(\eta\). It differs in total variation by \(O(\eta^2)\) from the following physical product of mixed rival plans. Each residual independently switches to its tester for \(a\) with probability \(\eta\rho_a\) at each nonhonest index replacing that residual, otherwise retaining its honest distribution. This specifies one lottery at the start of the entire block, not one lottery per stage. The error follows by comparing zero, singleton, and multiple switches. The estimate is independent of the number of pure plans, \(n\), or the reply. The product is itself \(O(\eta)\) from honesty. Moving the second term \(\xi[u A_i^0+(1-u)B_i^0]\) to this same product therefore costs \(O(\xi\eta)\). Now the joint table is \(F_i((1-\xi)\theta+\xi u)\) against one product, up to the claimed error. Its upper minmax lower bound supplies a pure best response at least \(m_i(s)-O(d+\eta^2+\xi\eta)\). Minimax gives the desired mixed response before the dual choice. Allowing the main metric \(\theta\) to depend on the experiment would invalidate this product comparison in general.

## Extracting the bounds

Let \(L=d+\eta^2+\xi\eta\). At the fixed point \(m_i(s)-O(L)\le U_i\le F_i^0\), since the honest experiment is included and \(\min(A_i^0,B_i^0)\le F_i^0\). The cooperative upper bound on \(\sum_i w_i F_i^0\) and the positive weights give \(F_i^0=m_i(s)+O(L)\) for each protected player. Moreover
\[
 \xi(F_i^0-\min(A_i^0,B_i^0))\le F_i^0-U_i=O(L).
\]
The left-hand difference inside parentheses dominates \(\min(\theta,1-\theta)|A_i^0-B_i^0|\). Thus both honest coordinates differ from \(m_i(s)\) by \(O(L+L/[\xi\min(\theta,1-\theta)])\).

For any single experiment \(a\), the lower bound on \(U_i\) and \(\min(A_i^0,B_i^0)\le F_i^0\le m_i(s)+O(L)\) give \((1-\eta)F_i^0+\eta F_i^a\ge m_i(s)-O(L)\). The cooperative weighted cap applies to that same experiment for all protectors. Positivity of the weights therefore gives the reverse bound \(m_i(s)+O(L)\) for each contaminated score. Subtracting the honest score gives \(F_i^a=m_i(s)+O(L/\eta)\). The two optimizing testers bound the minimum and maximum over every physical replacement policy for the tested residual. Since \(F_i\) differs uniformly from \(B_i\) by \(O(\theta)\), every such deviation has \(B_i=m_i(s)+O(\theta+L/\eta)\).

For a protector's own deviation, its auxiliary score differs from its honest-experiment \(F_i^0\) by \(O(\eta+\xi)\), uniformly over its own plan. Its auxiliary best-response inequality gives a physical upper bound \(m_i(s)+O(L+\eta+\xi)\) on the deviating \(F_i\). Again the endpoint bound costs only \(O(\theta)\). Residual optimization uses the honest law directly and hence is exact.

Take \(\theta=d^{1/10},\ \xi=d^{1/5},\ \eta=d^{3/10}\). Then \(L=O(d^{1/2})\), the honest dispersion bound is \(O(d^{1/5})\), and both sorts of endpoint bounds have error \(O(d^{1/10})\). This proves the theorem with \(b=a/10\). Interchanging the two metrics in this parameter choice gives, in particular, bilateral protection of actual finite-block payoffs against all unilateral residual deviations, when endpoint control against those deviations is unnecessary.

The two parameter choices can produce different profiles. The theorem makes no claim of simultaneous bilateral control of the stage average and the endpoint under one residual deviation. The tested rewards are finite-block expectations. A further argument is required to compare true payoffs across blocks and all large horizons. A singleton individually rational cooperative payoff at each state was already covered by the [singleton theorem](singleton-ir-blocks.md). The new result supplies the bilateral endpoint estimate even in games where multiple individually rational payoffs remain. The proof is on paper.
