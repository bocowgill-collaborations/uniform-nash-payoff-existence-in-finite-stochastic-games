# A single designated claimant at each public history

Let there be at least two players. Add the zero-fee Claim in [the outside-option game](costly-floor-claims.md). The first Claim pays the original vector of upper minmax values $m(s)$ at the current ordinary state. On paths without a Claim use any fixed bounded Borel payoff $F$ on ordinary histories, including one common selector of empirical occupation. Fix a root and an $\eta$-Nash profile for this Borel evaluation. There is a profile with at most one publicly designated player assigning positive probability to Claim at each history, with regret tending to zero as $\eta\to0$. Its honest expected payoff vector and probability of any lifetime Claim differ from the input by quantities tending to zero. Which player claims can change. All original moves remain available to every deviator.

At an ordinary history let $p_i$ be the original Claim probabilities, $H=\prod(1-p_i)$ and $h_{-i}=\prod_{j\ne i}(1-p_j)$. When $H>0$, let $x$ be the original product conditional on ordinary actions. Write $D_i$ for the old supremum over unrestricted conditional best replies. Immediate Claim gives $D_i\ge m_i(s)$. Finite branching and pasting arbitrarily accurate child best replies give
$$
 A_i=\max_{a_i}E_{a_i,x_{-i}}D_i(h'),\qquad
 D_i=m_i(s)+h_{-i}(A_i-m_i(s)).
$$
Indeed $A_i\ge m_i(s)$ by the limiting physical Bellman equality $\min_{x_{-i}}\max_{a_i}P_{a_i,x_{-i}}m_i=m_i(s)$. The maximization in $A_i$ is over ordinary actions. Treat the process as frozen at $m_i$ after a Claim. Its one-step decrease in honest conditional expectation is
$$
 p_i h_{-i}(A_i-m_i(s))+H(A_i-E_xD_i(h')).
$$
Both summands are nonnegative. At the remaining histories the definition of the best-reply supremum still gives nonnegative decrease. The honest expected sum over all dates of either nonnegative summand at $H>0$ is at most $\eta$. At every date the honest conditional terminal payoff is bounded above by $D_i$, so finite telescoping suffices.

Before a public cutoff, choose $j$ with largest $p_j$, breaking ties by player index. Give $j$ Claim probability $1-H$ and all other players zero. Conditional ordinary actions are still $x$. This preserves the honest law on ordinary prefixes and on first-Claim dates and states, up to cutoff. For any deviating $i\ne j$ the new rival survival is $H\le h_{-i}$, so the old $D_i$ still bounds its best one-step continuation evaluated at the old $D_i$ in the children. For $j$ the possible upward error is $c=(1-h_{-j})(A_j-m_j)$. On $H\ge l>0$,
$$
 c\le(n-1)p_j h_{-j}(A_j-m_j)/l,
$$
because $1-h_{-j}\le(n-1)p_j$ and $h_{-j}\ge H\ge l$.

Before playing each date stop if $H<l$, or if including the proposed date among the retained dates would give cumulative $c>e$ or cumulative $1-H>K$. Test the low-$H$ condition first. At a stop replace play by a sure sole Claim. For this designated player choose a minimizing ordinary rival product in the limiting Bellman equality. If the claimant refuses, a different player claims surely at the next date. Under any unilateral deviation the conditional expected terminal payoff is then at most the original $m_i(s)$, including for a deviating original volunteer. This punishment uses no exogenous draw. Histories requiring more than one deviation can prescribe an arbitrary sole claimant.

The honest probability of the cost cutoff is at most $n(n-1)\eta/(le)$ by the drift estimate, counting the proposed cost as well. For the hazard cutoff the previous hazard sum exceeds $K-1$, so the conditional product of honest survivals along any ordinary-action path to that stop is at most $\exp(1-K)$. Integrate over the normalized ordinary-action path law. At the first low-$H$ stop the old profile already claims with probability greater than $1-l$ and pays exactly the same vector when it does. Thus the discrepancy in each bounded honest payoff is at most $2B\Delta$ and the discrepancy in lifetime Claim probability is at most $\Delta$, where
$$
 \Delta=l+n(n-1)\eta/(le)+\exp(1-K)
$$
and $B$ bounds absolute payoffs. This estimate does not require the probability of reaching a low-$H$ history to be small.

For an arbitrary behavioral deviation, subtract the accumulated allowed errors $c$ from the old $D_i$ along the new path. Freeze the process at any Claim or cutoff, using the conditional expected payoff of the stopped continuation at a cutoff. The resulting bounded process is a supermartingale. To verify the terminal comparison on perpetual ordinary paths, compare against the **old rivals with the same deviation** on ordinary histories. On each retained date their probability of making no rival Claim is at least $H$. Conditional ordinary rival actions agree. The new finite-prefix likelihood of surviving without cutoff is bounded relative to the old by $\prod H^{-1}\le\exp(K/l)$, since $-\log H\le(1-H)/l$ on retained dates. Restriction to surviving prefixes, then the decreasing survival event and a monotone-class argument on cylinders, gives absolute continuity on perpetual surviving paths. Under the old law $D_i$ dominates every finite-history conditional expectation of the terminal payoff of this deviation. Martingale convergence gives $\liminf D_i\ge F_i$ there almost surely, hence also on the new surviving paths. The new best reply is thus at most the old $D_i$ at the root plus $e$. Regret is at most $\eta+e+2B\Delta$. Take $e=l=\eta^{1/3}$ and $K\to\infty$ (or use any positive upper bound on an exact equilibrium's regret).

This reduces the number of potential honest callers at a given history to one. It does not force the lifetime probability of calling to vanish. The root fee derivative in the companion note still measures that missing property. The drift bound, cutoff and infinite-survival likelihood argument were independently reconstructed on paper. No Lean verification of this theorem.
