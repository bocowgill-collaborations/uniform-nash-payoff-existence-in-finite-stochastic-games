# Public threats and the value of imitating a deadline type

Fix a finite public stochastic game, a root, and a finite prior $\theta$ with positive masses $\theta_a$ on horizons $n_a$. Suppose players privately and independently sample types from $\theta$ and implement the corresponding type-contingent plans. Their unconditional public play is reproducible by an ordinary behavioral profile $x$. In fact, conditional on a specified public history the likelihood of a type tuple factors into one factor for each player's own observed actions and one common transition factor. Thus against a unilateral imitation of one type, other players' marginalized behavioral rules remain valid. This also follows from behavioral realization equivalence under perfect recall. The [informed-horizon criterion](informed-horizon-regret-priors.md) evaluates $x$ at a common $n_a$ and allows deviations informed of $a$.

## A public alarm cannot distinguish a measure-preserving imitation

Fix player $i$. Let $P$ be the honest public-path law and $P_b$ its conditional law given that $i$ drew type $b$. Let $Y_a$ be $i$'s realized $n_a$-stage average payoff as a function of the public path. Conditional on being tested at $n_a$, the deviator can imitate type $b$ with any chosen conditional probability $\pi_{ab}/\theta_a$. Whenever the nonnegative matrix $\pi$ has both marginals $\theta$, its public-path law averaged over the tested horizon is $\sum_{a,b}\pi_{ab}P_b=P$. The payoff gain is

$$
 \sum_{a,b}(\pi_{ab}-\theta_a\theta_b)\,E_{P_b}Y_a.
$$

In particular the diagonal coupling $b=a$ preserves *all* public observations averaged over the tested horizon. For exact private Nash at the actual Cesàro evaluations, imitation of the informed type is a best reply and this diagonal gain is exactly $i$'s contribution to average informed regret. If its private type instead optimizes a smoothed evaluation within total variation $d_a$ of the uniform date law, the true average informed regret lies between that diagonal gain and the gain plus $2B_i\sum_a\theta_a d_a$, where $B_i$ bounds the stage-payoff range.

Modify any such profile by switching to arbitrary continuation strategies at a public stopping alarm that fires with honest probability at most $\delta$. The modified honest payoff differs from its old value, on average over the tested horizon, by at most $B_i\delta$. A deviator can carry out the same type imitation up to the alarm and choose any subsequent play. Since the averaged pre-alarm law is also the old honest law, its modified payoff loses at most $B_i\delta$ relative to its old payoff. Hence the original imitation gain minus $2B_i\delta$ remains a lower bound on the modified average informed regret. The stopping time can depend on all public actions and states and have any deadline. Even a correctly targeted independent upper-minmax punishment cannot bypass this probability comparison. A sanction occurring with appreciable honest probability can instead change which honest continuations are supplied.

## A quadratic-variation identity at the same physical profile

Let $T=\max_a n_a$ and let $\mathcal F_t$ be the public filtration after stage $t$. Write $p_t^a=P(i\text{ has type }a\mid\mathcal F_t)$ and $M_t^a=E_P[Y_a\mid\mathcal F_t]$. Both are martingales and $p_0^a=\theta_a$. The exact diagonal gain $G_i$ equals

$$
 \sum_a E[(p_T^a-\theta_a)Y_a]
  =\sum_{a,t}E[\Delta p_t^a\,\Delta M_t^a]
  =\sum_{a,t}E[\Delta p_t^a(\Delta M_t^a-\xi_t)] .
$$

The first equality conditions on $\mathcal F_T$, the second follows from orthogonality of martingale differences at different dates, and the last uses $\sum_a\Delta p_t^a=0$ pointwise. Each $\xi_t$ can be any bounded public random variable at date $t$ common to the types. With $I_t$ the indicator that some posterior component changes, Cauchy–Schwarz gives

$$
 |G_i|^2\le
 \left(1-\sum_a\theta_a^2\right)
 \sum_{a,t} E[I_t(\Delta M_t^a-\xi_t)^2] .
$$

Here $\sum_{a,t}E[(\Delta p_t^a)^2]=\sum_a(E[(p_T^a)^2]-\theta_a^2)\le1-\sum_a\theta_a^2$. An alternative uses the type weights. Write $\mathsf H(\theta)=-\sum_a\theta_a\log\theta_a$. Then

$$
 |G_i|^2\le 2\mathsf H(\theta)
   \sum_{a,t}E[I_t(p_t^a+p_{t-1}^a)(\Delta M_t^a-\xi_t)^2].
$$

Indeed $\sum_a (x_a-y_a)^2/(x_a+y_a)\le2D_{\rm KL}(x\Vert y)$, with $0/0=0$. Each summand on the left is at most twice its squared square-root difference. Jensen gives $D_{\rm KL}(x\Vert y)\ge-2\log\sum_a\sqrt{x_ay_a}\ge\sum_a(\sqrt{x_a}-\sqrt{y_a})^2$. Apply weighted Cauchy–Schwarz and sum the expected relative entropies of successive posteriors, which telescope to initial entropy minus expected final entropy.

These estimates give a sufficient condition at a *selected* private equilibrium. Common-horizon continuations need only have approximately the same public payoff innovations on histories where someone's type is being learned. The payoffs themselves may vary across horizons. It remains to select physical continuations with that property. In particular small stage weights on dates where private information is revealed do not bound the corresponding changes in continuation payoff.

## Fixed game with strict incentives to follow a calendar

Three players choose simultaneous, publicly observed actions. At the first date a controller chooses one of two irreversible branches, labeled zero and one. At that date and all later dates the other two players each choose a bit. On matching bits, the controller receives $1/2$ if the common bit equals the locked branch and zero otherwise. Split the remaining unit equally between the two bit players. On a mismatch give the controller the whole unit. The only state transition after the initial choice retains the branch. All stage rewards are nonnegative and sum to one on every path.

Choose once and for all public epoch endpoints $n_j$ with $n_{j-1}/n_j\to0$, for example $4\cdot 2^{2^j}$, and give epoch $j$ the bit $j\bmod2$. Prescribe that both bit players always use the public epoch bit at every history. Every prescribed bit strictly maximizes current payoff and no alternative changes future payoffs. This is true at any reached history or branch. The rivals' calendar is fixed independently of all future selections of horizons and priors.

Use a prior supported on any collection of sufficiently late epochs giving equal total mass to the two parities. The collection may have arbitrarily many points and arbitrarily small largest atom. At deadline $n_j$, choosing its epoch bit pays the controller at least $(1-n_{j-1}/n_j)/2$ while the other branch pays at most $n_{j-1}/(2n_j)$. The first is strictly better. The same strict ranking holds for the smoothed deadlines once their total variation errors tend uniformly to zero. Have each private controller select its type's epoch bit. With the two prescribed calendars this is an exact private-horizon Nash equilibrium, separately at each of the selected priors. Projecting to ordinary behavior locks either branch with probability $1/2$. Every common horizon therefore gives the controller honest payoff exactly $1/4$. Its common-horizon regret is at least $1/4-n_{j-1}/(2n_j)$. The two other players have zero regret at every common horizon. The informed deviation gains almost $1/4$ while preserving the averaged public law exactly.

The entire posterior update concerning branch parity takes place at date one. Later observations reveal no more about the controller's type. Thus the early learning of one bit can produce a fixed gain across arbitrarily late separated deadlines, even with no subsequent posterior drift, a fixed selection of opponent plans, and constant total welfare. The physical game has a uniform equilibrium obtained by always prescribing bit zero and selecting branch zero. The example tests arbitrary private equilibria, including strict best responses by the two players maintaining the clock. It does not preclude selecting a different equilibrium.

There is a deterministic one-unit-prize-per-date version on endpoints divisible by four. Replace each bit decision by a four-date block. At its first date both bits are public and the joint choice determines a stored four-prize pattern, with later moves forced. For matched branch and bit use two controller prizes and one prize for each other player. For a match opposite the branch give two prizes to each bit player. For a mismatch give all four to the controller. At the first block the controller also chooses its irreversible branch. The state stores only the branch, finite prize pattern, and position in the block. At block endpoints all ratios and payoff comparisons are unchanged. A deviating bit player receives zero on the entire mismatched block, so matching is optimal even at intermediate dates, and strictly improves its expected weighted payoff for positive remaining weights on the whole block. The same vanishing-total-variation perturbation preserves the controller's strict best reply.

The [hierarchical information calculation](hierarchical-horizon-rents.md) treats changes in rivals when the evaluation is refined. The present identity uses the same physical rivals on both sides and isolates the public information correlated with the tested deadline. This note is a paper argument. No solver or Lean build was run.
