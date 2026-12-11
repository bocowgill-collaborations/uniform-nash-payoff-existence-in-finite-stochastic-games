# Residual cooperative ceilings after adjusting for protected payoffs

Fix a nonempty set \(P\) of players in a finite stochastic game with public states and simultaneous public actions. Write \(m_i(s)\) for the independent uniform upper minmax. At every state \(s\) assume there are strictly positive weights on \(P\) for which the cooperative optimal weighted mean is exactly their weighted sum of \(m_i(s)\). The weights may depend on the state. The other players form \(R\). In this note \(Q(s)\) is the convex hull of the expected limiting payoff vectors under deterministic stationary joint-control policies from \(s\).

**Adjusted-ceiling theorem.** For each \(r\in R\) suppose there are signed constants \(L_{ri}\) such that the adjusted stage payoff \(h_r=g_r-\sum_{i\in P}L_{ri}g_i\) has independent upper minmax equal to its cooperative mean ceiling \(C_{h_r}\) at every state. Then there is a uniform Nash payoff, with the original independent behavioral strategies and a common threshold for all horizons and initial states. Its coordinates are
\[
 v_i(s)=m_i(s)\quad(i\in P),\qquad
 v_r(s)=C_{h_r}(s)+L_r\cdot m_P(s)\quad(r\in R).
\]
The physical upper minmax of a residual player can lie strictly below its indicated payoff. The individually rational set can have positive dimension.

Here is a more general criterion, followed by the verification of the ceiling theorem as its special case. For each state set
\[
 u_r(s)=\max\{q_r:q\in Q(s),\ q_P=m_P(s)\},\qquad
 \ell_r(s)=\sup_{L\in\mathbb R^{P}}
       [m_r^{\,g_r-L\cdot g_P}(s)+L\cdot m_P(s)] .
\]
Only the payoff used to compute \(r\)'s own upper minmax changes in the superscript. The other players can choose all their original policies. The criterion is \(\ell_r(s)=u_r(s)\) for all residual players and states. Its conclusion is the uniform Nash payoff \((m_P,u_R)\). Different residuals' cooperative optimizations defining \(u_r\) need not specify the same maximizing plan. Their joint implementation follows from the proof.

## Cooperative and minmax estimates

For every \(L\), abbreviate \(h=g_r-L\cdot g_P\). Then
\[
 m_r^h(s)+L\cdot m_P(s)\ \le\ u_r(s)\
 \le\ C_h(s)+L\cdot m_P(s).
 \tag{1}
\]
For the lower bound choose finite-horizon equilibria with \(r\)'s payoff replaced by \(h\). Each protector still earns at least its physical finite-horizon upper minmax. Its group's cooperative bound is tight in the limit with positive weights. All protectors' expected average rewards therefore approach \(m_P(s)\). Physical expected reward vectors have accumulation points in \(Q(s)\), and \(r\)'s adjusted equilibrium rewards have lower limit at least \(m_r^h(s)\). This proves the first inequality and nonemptiness of the slice. The upper bound follows from the cooperative optimum. Taking \(L=0\) proves \(m_r(s)\le u_r(s)\). Equality of the two outer quantities for one \(L\) proves the adjusted-ceiling hypotheses imply the general criterion. It also suffices for such an \(L\) to exist separately at each state.

The projection \(q\mapsto(q_P,q_r)\) sends \(Q(s)\) to a finite polytope. Linear-program duality at the feasible section \(q_P=m_P(s)\) gives a finite row \(K=K_{r,s}\) such that
\[
 q_r\le u_r(s)+K\cdot(q_P-m_P(s))\quad(q\in Q(s)).
 \tag{2}
\]
Under any joint policy, any scalar direction \(c\) has expected block-average payoff at most its cooperative mean \(C_c(s)+O_c(1/n)\), by the finite-MDP bias bound. Also \(C_c(S_t)\) is a bounded supermartingale under every policy. These facts give two consequences of (2). First, for any block from \(s\) with \(\mathbb E\bar g_P=m_P(s)+O(e)\),
\[
 \mathbb E\bar g_r\le u_r(s)+O(e+1/n).
\]
Use the finite-horizon scalar bound with \(c\cdot g=g_r-K\cdot g_P\). Second, if \(\mathbb E m_P(S_{n+1})=m_P(s)+O(e)\), then
\[
 \mathbb E u_r(S_{n+1})\le u_r(s)+O(e).
 \tag{3}
\]
Indeed each endpoint \(x\) admits a \(q(x)\in Q(x)\) with \(q_P(x)=m_P(x)\), \(q_r(x)=u_r(x)\). For the same scalar \(c\), \(c\cdot q(x)\le C_c(x)\). Superharmonicity bounds its expectation by \(C_c(s)\), which is at most \(u_r(s)-K\cdot m_P(s)\) by (2). There are finitely many \(K_{r,s}\).

## Joint selection on one block

From each current state fix for \(r\) a row \(L\) within \(\zeta\) of the supremum \(\ell_r(s)\). Give \(r\) the true finite-trajectory score
\[
 \frac12\bar h+\frac12\,m_r^h(S_{n+1}).
\]
All players can observe the trajectory needed to evaluate this supplied table. Use the [bilateral protected-block theorem](bilateral-protected-blocks.md) to obtain one independent block prescription. It gives \(\mathbb E\bar g_P=m_P(s)+O(e_n)\) and \(\mathbb E m_P(S_{n+1})=m_P(s)+O(e_n)\) on honesty, with \(e_n=O(n^{-b})\). It retains the two-sided endpoint estimate on all \(P\) coordinates against each residual deviation. It caps the deviator's own expected endpoint \(m_i\) for \(i\in P\).

The exact residual best response to its finite score earns at least \(m_r^h(s)-d_n(h)\), where \(d_n(h)\) is its two-criteria upper-minmax approximation error. This follows by the \(t=1/2\) bound in the block theorem applied to the changed reward. Write \(A=\mathbb E\bar g_r\), \(B=\mathbb E u_r(S_{n+1})\). Under honesty, (1) at each endpoint and the two protected estimates imply
\[
 (A+B)/2\ \ge\ m_r^h(s)+L\cdot m_P(s)
       -d_n(h)-O(\|L\|e_n)
 \ \ge\ u_r(s)-\zeta-d_n(h)-O(\|L\|e_n).
\]
Both \(A\) and \(B\) have the separate upper bound \(u_r(s)+O(e_n+1/n)\) from the preceding paragraph. Consequently both match \(u_r(s)\) up to \(O(\zeta+d_n(h)+(1+\|L\|)e_n+1/n)\). Under a unilateral deviation by \(r\), (3) alone caps its endpoint price by \(u_r(s)+O(e_n)\) because the protected endpoint estimates are bilateral. The honest stage and price conclusions hold simultaneously for all players. The tested endpoint inequalities hold against each player's own arbitrary block deviation.

For fixed adjusted-ceiling coefficients, \(L\) is fixed and \(\zeta=0\). All errors then vanish at polynomial rates by the finite upper-minmax estimate. For a supremum approached only at unbounded prices, the following uniform rate suffices. For a fixed transition kernel the independent discounted upper minmax \(v_\lambda(h)\) is semialgebraic in \(\lambda>0\) and the stage table \(h\), by its finite Bellman fixed-point equation and real quantifier elimination. Its limit \(m^h\) is semialgebraic by the definition of a limit. On the compact set of reward tables with \(\|h\|_\infty\le1\), both maps are 1-Lipschitz in \(h\), uniformly in the discount. A finite net then gives uniform convergence as \(\lambda\downarrow0\). Its supremum error is a vanishing one-variable semialgebraic function, hence \(O(\lambda^\alpha)\) for some \(\alpha>0\). Semialgebraic cell decomposition gives a uniform finite bound on the number of monotonicity intervals in \(\lambda\) of each coordinate for all these \(h\). The total variation on \([0,1/k]\) is therefore \(O(k^{-\alpha})\), uniformly. If \(m^n\) denotes the \(n\)-stage minmax, the contraction telescoping estimate is
\[
 \|m^n-v_{1/n}\|\le O(1/n)+n^{-1}\sum_{k=2}^n(k-1)
          \|v_{1/k}-v_{1/(k-1)}\|.
\]
Split the sum at \(\sqrt n\). The first part after normalization is \(O(n^{-1/2})\) by the uniform total variation bound and the second is \(O(n^{-\alpha/2})\) by the tail variation bound. Applying this at \(n\) and \(2n\) and rescaling \(h\) bounds the \(t=1/2\) block error \(d_n(h)\) by \(C\|h\|_\infty n^{-a}\) for a fixed \(a>0\). A choice of \(\zeta\)-optimal \(L(\zeta)\) for each of the finitely many states and players can be made semialgebraically by (1), quantifier elimination and definable choice. Such choices satisfy \(1+\|L(\zeta)\|=O(\zeta^{-c})\) for a finite \(c\). Thus with \(\zeta_j=(j+J)^{-2}\) and \(n_j=(j+J)^k\) for sufficiently large integer \(k\), all block errors are \(O((j+J)^{-2})\) uniformly in the history. The total error can be made arbitrarily small by taking \(J\) large, while \(n_j/\sum_{l\le j}n_l\to0\).

## From block prices to all horizons

Use \(v=(m_P,u_R)\). At every block start the honest expected mean and expected endpoint price each differ from the starting price by at most a summable amount \(\delta_j\). Every player's own deviation has expected endpoint price at most the starting price plus \(\delta_j\), uniformly in all prefix histories. Honest expected averages through any sufficiently long horizon are consequently within \(O(\sum\delta_j)+o(1)\) of the root price. Past block-price errors accumulate only once by conditional iteration; an unfinished last block contributes \(o(1)\).

At completed blocks monitor the realized cumulative excess over the predictable prices at each block start. Under honesty the weighted centered block errors divided by elapsed time tend almost surely to zero. Indeed bounded differences have variance \(O(n_j^2)\), and \(\sum_j n_j^2/(\sum_{l\le j}n_l)^2<\infty\). Martingale convergence and Kronecker's lemma give the assertion. Errors in the conditional means tend to zero as well. Start monitoring sufficiently late that the probability \(q\) of any player's normalized excess exceeding a chosen small tolerance is arbitrarily small. Use the finite-history deviator attribution theorem on this first alarm, by diagonal extension over finite deadlines as in the [stopping proof](good-root-localization.md). Under every unilateral deviation the probability of a first alarm labeled by the wrong player is \(O(\sqrt q)\). At the first alarm, punish its label at the actual physical state by independent opponents using uniform upper minmax strategies.

Up to a first alarm, every player's cumulative realized reward is bounded above by the sum of its block-start prices plus tolerance times elapsed time and an error of at most a bounded multiple of the longest completed or unfinished block through the horizon. Include the initial fixed unmonitored prefix in this error. At the crossing block one uses its bounded length, since the preceding monitored prefix still passed. The length error divided by the horizon tends uniformly to zero. On a correctly attributed alarm the tail earns at most the label's endpoint price plus punishment tolerance, since \(v_i(x)\ge m_i(x)\). Short residual horizons cost \(O(H/N)\) for the common punishment threshold \(H\). Under any one deviator the process of its block-start prices stopped at the first alarm has expected price at each block at most its root price plus \(\sum\delta_j\), by the one-block deviation cap, conditional iteration and freezing the endpoint after the alarm. A deterministic horizon-weighted sum of these expectations has the same bound after normalization. This accounts for the prealarm prices and the frozen post-alarm price without conditioning a price inequality on the alarm event. The incorrectly attributed cases contribute \(O(\sqrt q)\); honest alarms change the honest average by \(O(q)\). Choosing tolerances, \(J\), the first monitored index and then the common horizon threshold proves the two required inequalities. The profile at each tolerance uses only public history and independent behavioral draws. Publicly paste the constructions across initial states.

## A game with strict physical residual slack and many individually rational payoffs

At a live state the first two players choose bits simultaneously. Players 3 and 4 each choose Earn or Wait. If either earns, matching bits send play to a permanent positive state and mismatching bits to a permanent negative state. Otherwise play stays live. The protectors' live-stage rewards are zero. Their permanent rewards are \((1,-1)\) in the positive state and \((-1,1)\) in the negative state. In each permanent state there are still choices for the two residual players. At every date let \(h_3,h_4\) be their respective Earn indicators and put \(g_3=h_3+g_1,\ g_4=h_4+g_2\).

The protected sum is identically zero. Either protector using a fresh fair bit on every live date makes the conditional expected sign on any transition out of live zero, even against arbitrary public-history responses. This follows because a protector's fresh bit is independent of the residual actors' simultaneous earn decisions and the other bit. Both physical upper floors at live are therefore zero. They are opposite permanent signs thereafter. Both adjusted residual ceilings and upper floors equal one at every state by always earning. Each **physical** residual upper floor at live is zero. Always earning yields a nonnegative physical stage reward, while the other residual can force exit at date one and the protectors can choose the unfavorable sign and hence cap the remaining stages at zero. The theorem gives \((0,0,1,1)\) at live. There is also a direct equilibrium here using fair bits and always earning.

The cooperative polytope contains every \((0,0,a,b)\) with \(0\le a,b\le1\). Mix equally between deterministic joint policies choosing the two different absorbing signs, with constant post-exit residual choices. Mixing the four deterministic post-exit choice pairs gives the whole rectangle. These vectors all meet the physical floors. Thus the [singleton individually rational theorem](singleton-ir-blocks.md) does not imply the adjusted-ceiling criterion in general. All four physical individual cooperative ceilings strictly exceed their physical floors at live. The example illustrates the hypotheses; its direct solution also follows from simpler game-specific arguments. The [earlier projection criterion](residual-game-on-efficient-transitions.md) asks for individual cooperative ceilings of the protected players and equality of primitive residual rewards on efficient tuples with the prescribed reduced model. The adjusted theorem only assumes tightness for a weighted protected sum and allows residual transfers varying with the protected players' payoffs. It covers no general game when the tilted floors are strictly below the attainable residual ceilings. All results in this note are paper proofs.
