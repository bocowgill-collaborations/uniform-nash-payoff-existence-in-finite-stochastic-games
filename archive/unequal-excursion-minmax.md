# Upper-minmax comparison for unequal excursion lengths

The public anchor actions select a joint cell $a$. The ensuing simultaneous-play excursion ends in a return to the anchor or an actual absorbing prize. Assume the joint law of the endpoint label for each cell is independent of all internal strategies. Write $e_a$ for the absorption probability, $b_{ia}$ for the unnormalized expected payoff from the actual absorbers, and $L\ge1$ for the duration including the anchor stage. Assume uniformly integrable durations over all cell strategies. This holds, for example, when all joint controls in a fixed finite excursion arena terminate almost surely. In that case the cooperative decision process has a common finite-block escape probability, by finite-state iteration of its maximal survival Bellman equation. The resulting geometric bound is uniform over history-dependent controls. No requirement equates lengths or flows across continuing cells.

Let $m_i$ be the physical upper minmax at the anchor. In each safe cell $e_a=0$, denote the scalar upper minmax for the undiscounted cumulative reward $\mathbb E\sum_{t<L}(g_{it}-m_i)$ by $h_i(a)$. Select any vectors $X(a)$ with $X_i(a)\ge h_i(a)$. In particular, a Nash profile in an excursion for the vector of cumulative surpluses has this property. For any fixed $\kappa>0$, form a unit-clock, one-live-state macro game with actual endpoint laws on every cell. Safe cells have stage flow $m_i+\kappa X_i(a)$. The current stage pay on risky cells can be any bounded number. The macro upper minmax satisfies $\widehat m_i\ge m_i$ for every player. Restrictions on $\kappa$ used to compare honest physical rates on surviving play are unnecessary for this floor alone.

**Proof.** Fix $i$, let $v_\lambda$ be the discounted physical upper minmax at the anchor, with discount rate $\lambda$, and write $v=v_\lambda$. It converges to $m_i$. Define $U^\lambda_a(v)$ by taking the independent-opponent upper minmax within the cell of the normalized discounted cumulative flow plus the discounted actual absorbing prize or return value $v$. With $\beta=1-\lambda$, the payoff evaluated in the cell is
$$
 \lambda\sum_{t=0}^{L-1}\beta^t g_{it}
 +\beta^L\big[{\bf1}_{\rm exit}r_i+{\bf1}_{\rm return}v\big].
$$
The post-anchor branch is public. Conditional on any prescribed rival anchor product, opponents may specify their strategies separately in each cell, including cells that require an off-path anchor deviation. The responder may likewise optimize in each observed cell. Consequently the physical scalar Shapley equality at the anchor is
$$
 v=\min_{x_{-i}}\max_{d_i}\mathbb E_{d_i,x_{-i}}U^\lambda_a(v).
$$
Equivalently derive it by substituting the original in-excursion scalar Bellman equations up to first return. This statement concerns the scalar upper minmax, so it assumes neither the existence of a zero-sum value against a correlated coalition nor any auxiliary external device.

If $e_a=0$, subtracting $v$ and dividing by $\lambda$ leaves $\sum_{t<L}\beta^t(g_{it}-v)$. Its expected value converges uniformly over cell strategy profiles to the expected cumulative surplus at $m_i$. Truncate $L$ first using uniform integrability, then send $\lambda\to0$ on the bounded prefix, using $v\to m_i$. Upper minmax is 1-Lipschitz for uniform changes in expected payoffs. Thus $U^\lambda_a(v)=v+\lambda h_i(a)+o(\lambda)$. For each risky cell, $1-\beta^L\le\lambda L$ and the mean duration is uniformly bounded, giving $U^\lambda_a(v)=b_{ia}+(1-e_a)v+O(\lambda)$. The independence of the *full* endpoint law is used here.

Take macro discount $\delta=\lambda/\kappa<1$ and let $G_a(u)=\delta g'_i(a)+(1-\delta)(b_{ia}+(1-e_a)u)$ be the one-step evaluation with return value $u$. On a safe cell $G_a(v)=v+\lambda X_i(a)+o(\lambda)$. Combining the comparisons, there are $t_\lambda\downarrow0$ (or a nonnegative upper envelope tending to zero) and $C<\infty$ such that
$$
 G_a(v)\ge U^\lambda_a(v)-\lambda t_\lambda-C\lambda e_a
$$
for every cell. This uses finiteness of the pure anchor joint actions, hence a positive minimum among the positive $e_a$. With no risky cells use $C=0$. Set $D=\max(\lambda t_\lambda/\delta,C\lambda/(1-\delta))$. Lowering the comparison benchmark has exactly the following effect:
$$
 G_a(v-D)-(v-D)=G_a(v)-v+D[\delta+(1-\delta)e_a].
$$
The right side is at least $U^\lambda_a(v)-v$. Minimizing over rival products and maximizing over the responder's actions shows that $v-D$ is a subsolution of the monotone scalar macro Bellman contraction. Its unique discounted fixed point is at least $v-D$. Since $D\to0$, taking the vanishing-discount limit proves $\widehat m_i\ge m_i$. The calculation is coordinatewise and uses the same macro game for all players. $\square$

This floor applies when the durations and cumulative flows are strategically chosen during the excursion, including after the pure anchor actions have been publicly observed. It does not make a game with strategically variable exit probabilities or terminal label laws into an endpoint-invariant game. No computation or Lean build was used for this lemma.
