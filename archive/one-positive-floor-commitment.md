# One positive minmax and the cost of forcing absorption

**Scope.** One live state, zero live flows, nonnegative terminal prizes, publicly observed actions and states, and independently randomized behavioral strategies. Exactly one player has positive physical upper minmax. The example below proves that even within this class a stationary volunteer forced to supply an arbitrarily small absorption hazard can have limiting regret $2/5$. In fact no stationary approximate equilibrium sequence exists in this example. Its unrestricted uniform Nash payoff exists.

## Positive minmax guarantees a proper move, with a possible incentive cost

Write $b_i(a)$ for the unconditional one-stage contribution to player $i$'s expected absorbing prize, and $p(a)$ for the absorption probability. In any such finite game $m_i>0$ implies that each pure rival tuple $a_{-i}$ admits an action $d$ with $b_i(d,a_{-i})>0$. Otherwise repeating that tuple gives zero payoff against every response, using nonnegativity. Conversely this finite covering condition implies that uniform randomization over $i$'s actions guarantees a strictly positive unconditional expected terminal contribution on the first stage against every rival profile. That yields a positive uniform minmax lower bound, since future prizes are nonnegative and the first-stage contribution, if realized, persists. The same uniform mixture has hazard bounded below against all rival moves, hence forces absorption in bounded mean time even against adaptive rivals. These statements hold also for correlated rivals. They do not assert the existence of one distribution attaining the full independent-opponent upper minmax.

Consequently a natural attempt is to force a small positive amount of this proper play by the privileged player while leaving all others unrestricted. With such a fixed properness requirement, a stationary fractional Nash equilibrium exists. Its rivals' terminal best responses apply against arbitrary behavioral deviations, as can be seen by summing their nonpositive one-step prize-minus-hazard-times-value scores up to absorption. The following game computes the privileged player's lost incentive exactly under the simpler constraint that one of its sure-absorption actions has probability at least $t$.

## Physical game and security values

Use the three-player table of Flesch, Thuijsman and Vrieze. Each player may Continue or Quit. All Continue repeats with zero flow. Every nonempty quitting set pays its prize permanently.

| Quitters | Prize |
|---|---|
| $1$ | $(1,3,0)$ |
| $2$ | $(0,1,3)$ |
| $3$ | $(3,0,1)$ |
| $1,2$ | $(1,0,1)$ |
| $2,3$ | $(1,1,0)$ |
| $1,3$ | $(0,1,1)$ |
| $1,2,3$ | $(0,0,0)$ |

Add a third action Veto to player 1. Its use absorbs immediately at $(0,0,0)$ regardless of all other actions. Players 2 and 3 thus have zero upper minmax. Fair independent Continue/Quit by 1 gives unconditional own expected terminal contribution at least $1/2$ on the first stage for every pure rival tuple. Conversely let 2 quit surely and 3 quit with probability $1/2$ at the initial date. Both ordinary actions of 1 yield expected payoff $1/2$ and Veto yields zero. Thus the true floor vector is exactly $(1/2,0,0)$. Transition-date conventions cost at most $3/N$ in these root comparisons. [Flesch, Thuijsman and Vrieze, original table, Theorems 3.2–3.3](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf).

## No stationary approximate equilibrium sequence

Suppose a stationary product has terminal regret at most $\varepsilon<1/2$. Let $k$ be the veto probability, $p_j$ each ordinary quit probability, and $h=1-(1-p_1-k)(1-p_2)(1-p_3)$. The case $h=0$ contradicts the security bound. Prior to the first would-be veto follow the original player-1 strategy and on that draw use a fair ordinary action instead. The chance of a veto before any earlier absorption is $k/h$. The improved terminal contribution on that event is at least $1/2$ regardless of the simultaneous rivals, and remains nonnegative later. Hence $k/h\le 2\varepsilon$. This deviation can be realized using private behavioral randomization: at each stage replace a would-be Veto draw by fair Continue/Quit. Coupling to the original profile stops at its first veto, after which the replacement play has nonnegative rewards.

For each $j$, let $d_j$ be the one-stage probability of an ordinary quit by at least one other player. Let $i$ be the rival paid zero when $j$ quits alone. The table gives $i$ payoff one by quitting immediately against either action of $j$ when everyone outside $\{i,j\}$ continues and player 1 does not veto. At an honest terminal draw conditional on absorption, the probability of any outcome except a solo $j$ exit is at most $(d_j+k)/h$. Thus $i$ earns at most $3(d_j+k)/h$ honestly and can earn at least $1-d_j-k$ by quitting immediately. Because $h\le1$, its regret yields
$$
    \frac{d_j}{h}\ \ge\ \frac{1-\varepsilon}{4}-\frac{k}{h}
      \ \ge\ \frac{1-9\varepsilon}{4}.
$$
In particular every actor faces rival quit hazard $\ge h/8$ if $\varepsilon\le1/18$.

Remove Veto by renormalizing player 1's two ordinary probabilities. This is possible since $k/h<1$. Couple the two products by copying the ordinary draw until a would-be veto and replacing it by a resampled ordinary action. An honest discrepancy has probability at most $k/h$. For a deviation by $i\ne1$ use the same behavioral rule at all matching ordinary histories. Before the first discrepancy, at each live date the probability of either veto or an ordinary rival quit is at least $d_i\ge h/8$, independently of the deviator's choice. A first discrepancy hence has probability at most $8k/h$, by summing the conditional hazard bound. A player-1 deviation using its original actions faces the same rivals in both games. As all rewards are in $[0,3]$, the original game would have a stationary $55\varepsilon$-equilibrium. This contradicts the published Theorem 3.2 along any sequence $\varepsilon\downarrow0$. Any stationary witness satisfying the FC inequalities would also pass the terminal inequalities by bounded convergence for each fixed deviation. [Original impossibility theorem](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf).

## The exact scalar-commitment calculation

Fix $0<t<1/2$ and restrict player 1 to use ordinary Quit with probability at least $t$ on every live date. In the one-state stationary fractional game, positive total hazard is automatic. No constrained equilibrium uses Veto, since replacing any such share by a fair ordinary draw preserves the constraint and improves terminal payoff on the first would-be veto. All players now have binary rates $(p_1,p_2,p_3)$. If $p_1>t$, its first-order fractional best-response comparison already holds on the full simplex by linearity of the centered score and slackness. Even a deviation eliminating all true absorption cannot beat a nonnegative terminal value. Such a profile would give an unconstrained stationary equilibrium of the original game, ruled out by the cited paper. Thus $p_1=t$.

For 1, comparing always Continue with quitting immediately gives the signed numerator
$$
  (3-2p_2)p_3 -(p_2+p_3-p_2p_3)(1-p_3)
   =2p_3+p_3^2-p_2(1+p_3^2).
$$
Rotate the labels for 2 and 3. Let $\phi(z)=(2z+z^2)/(1+z^2)$, strictly increasing on $[0,1]$ and greater than $z$ on $(0,1]$. Player 2 prefers Continue when $p_3<\phi(t)$, and player 3 prefers Continue when $t<\phi(p_2)$. If $p_2=0$, then 3 quits surely and 2 must quit surely because $\phi(t)<1$. If $p_2=1$, then 3 continues surely and 2 must continue surely. Thus $p_2$ is interior and $p_3=\phi(t)\in(0,1)$. The latter indifference gives $p_2=\phi^{-1}(t)$. Conversely at this pair 1 strictly prefers reducing its quit rate, since $\phi(p_3)>p_2$, hence uses the binding minimum $t$. These probabilities supply the unique constrained stationary equilibrium.

As $t\downarrow0$, the rates are asymptotic to $(t,t/2,2t)$. Simultaneous exits have vanishing conditional probability, so the solo probabilities tend to $(2,1,4)/7$. The honest terminal vector tends to $(2,1,1)$. If player 1 drops its mandated quitting and always continues, its terminal payoff tends to $3\cdot4/(1+4)=12/5$. This is its optimal payoff for each $t$ in the sense that always continuing is the optimal deviation: against the two stationary rivals, immediate quitting has strictly lower payoff; dynamic programming or centered-score iteration up to the geometric rival exit bounds every adaptive alternative. The resulting regret therefore tends to $2/5$. This positive loss arises entirely in the only positive-floor player's own comparison. Nonnegative prizes and the two other players' zero floors leave it intact.

The three-period Markov equilibrium of the original game survives in the modified game. To compare any player-1 deviation using Veto, replace its first would-be veto by any ordinary play. Its subsequent physical reward is nonnegative and the veto would have paid zero. The other players face their old opponents whenever 1 follows the original strategy. Terminal Nash transfers to the FC horizon order since every deviating finite-average payoff is bounded by the deviator's own eventual nonnegative terminal payoff, and the fixed honest average converges. Thus the example isolates the failure of stationary selection and scalar commitment. It supplies neither a counterexample to #7957 nor a theorem for arbitrary history-dependent profiles in the one-positive-floor class.

An independent reader reconstructed the physical minmax values, the $55\varepsilon$ transfer for arbitrary deviations, and the survival of the unrestricted equilibrium. The scalar calculation is a paper derivation from the displayed table. The [prior commitment analysis](proper-commitment-menus.md) identifies a similar scalar-multiplier obstruction with signed utilities and different geometry. The [one exceptional successor-floor theorem](one-exceptional-successor-floor.md) requires own-action invariance of the expected successor floor. Zero live floors for 2 and 3 do not imply that condition: their actual absorbing rewards depend on their own actions. No solver or Lean build was run.
