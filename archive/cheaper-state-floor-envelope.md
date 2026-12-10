# Stopping-rule minmax floors at the cheaper-state line

Work with the [reduced interior minimum](proof-tree.md) and the [cheaper-state stopping line](history-payoff-prices.md#a-stopping-line-with-actually-available-cheap-successors). At the first state with smaller genuine timeout, or at the old cutoff, the selected actual children give a fixed nominal timeout saving. Their payoff comparisons and minmax floors still need to be enforced. The earlier finite dual used a supremum over floor deficits at individual histories. Its price could place fixed mass on a vanishing-probability history. This note replaces that constraint with a stopping value under the proposed honest parent law.

## Repairing the floors with a Snell envelope

Fix an independent finite behavioral parent $\nu$ and public stopping line $\mathcal L$, with reached history $Z$. At each live line history choose an actual menu contract with payoff $v(Z)$ and timeout $r(Z)$, and retain true rewards at absorbers. Actual children can approximate their menus uniformly on each of these finite trees. Write $u_j(h)=\mathbb E_\nu[v_j(Z)\mid h]$. At a supported preline history put
$$
 b_j(h)=\max\left\{m_j(y(h)),\ \max_{a_j}\mathbb E_{\nu_{-j}}[m_j(y(H'))\mid h,a_j]\right\}.
$$
At an absorbing successor $m_j$ in this expression means its true reward. The maximum includes unused own actions. Their conditional next state can be evaluated using the primitive kernel and the supported opponents' prescriptions, even though the next history may be off the honest support.

Let $D_j(h)=(b_j(h)-u_j(h))_+$ before the line, with $D_j(Z)=0$. Define its Snell envelope $W_j$ backwards on the honest support:
$$
 W_j(Z)=0,\qquad W_j(h)=\max\{D_j(h),\mathbb E_\nu[W_j(H')\mid h]\}.
$$
Set $d_j=W_j(\mathrm{root})$ and $X_j=u_j+W_j$. Then $X_j\ge b_j$ on the preline support and $X_j(Z)=v_j(Z)$. All its variables are uniformly bounded by the game payoff range. The envelope is an accounting reference. Any actual alarm pays at its actual state.

**Floor-envelope monitor.** Suppose along a sequence the nominal timeout is at most $q_*-\gamma+o(1)$ for fixed $\gamma>0$, the honest own-action projection norms $\|\Pi_j v_j\|_2$ tend to zero, and the scalar premiums $d_j$ tend to zero. Here $\Pi_j$ is the supported-action orthogonal projection of the [history price note](history-payoff-prices.md#regular-comparison-prices). Then actual profiles from the same root have vanishing regret and honest timeout at most $q_*-\gamma+o(1)$.

For the proof, write $\ell_j(h)=W_j(h)-\mathbb E_\nu[W_j(H')\mid h]\ge0$. Its honest expected sum is $d_j$. The square identity and $W_j(Z)=0$ give
$$
       \mathbb E_\nu\sum_{h<\mathcal L}(\Delta W_j)^2
                =-d_j^2+2\mathbb E_\nu\sum_{h<\mathcal L}W_j(h)\ell_j(h)
                \le 2\|W_j\|_\infty d_j.
$$
Consequently the squared norm of the own-action projection of $X_j$'s conditional fluctuations tends to zero. At each supported history score player $j$'s action by
$$
       s_j(h,a_j)=\mathbb E_\nu[X_j(H')\mid h,a_j]
                                -\mathbb E_\nu[X_j(H')\mid h].
$$
Along honest play the score sums are martingales of vanishing total variance. Stop after the first positive crossing of a threshold tending sufficiently slowly to zero, or after the first unsupported move. Pay actual successor minmax, or true reward at an absorber. Honest alarm probability tends to zero. No honest unsupported move occurs.

Under a unilateral deviation of $j$, condition on the history and chosen own action. If it crosses its own score threshold or is unsupported, its expected actual cutoff payoff is at most $b_j(h)\le X_j(h)$. Charge zero for that move. If a different player alarms and $j$ used a supported action, the successor is in the honest support, where $X_j(H')$ dominates the minmax payout. At a line history the true absorber reward or selected actual child also dominates the relevant floor. On all other steps the drift of $X_j$ after conditioning on $j$'s action is at most $s_j(h,a_j)$, since $X_j$ is an honest supermartingale. The total charged score is at most the threshold, including when $j$'s final score step was erased. Iterated conditional expectation bounds every behavioral deviation by $X_j(\mathrm{root})+o(1)$. Coupling up to an alarm gives honest payoff $u_j(\mathrm{root})+o(1)$ and preserves the nominal timeout up to $o(1)$. The gap $X_j(\mathrm{root})-u_j(\mathrm{root})$ equals $d_j$. This proves the criterion without a uniform pointwise floor test or any bound on the size of the final score step.

The premium has the exact representation
$$
 d_j=\max_{\tau\le\mathcal L}
   \mathbb E_\nu[\mathbf1_{\{\tau<\mathcal L\}}(b_j(\tau)-u_j(\tau))].
$$
One may choose to wait until the line where the charge is zero. Thus replacing the integrand by its positive part gives the same value. In particular $d_j\to0$ is equivalent, for uniformly bounded game payoffs, to $\sup_{h<\mathcal L}D_j(h)\to0$ in honest path probability. The upper bound follows from the expected path maximum; the converse follows by stopping at its first threshold crossing. This can ignore a uniformly large defect on an honest-rare set of paths. A deviation may deliberately reach such a set, and is still covered by the monitor.

## Applying the floor test to actual cheaper successors

Return to the old near-minimizing parent and the cheaper-state stopping line. For an untilted parent let $B_j,U_j$ denote its old exact best-response ceiling and honest conditional payoff. They refer to the original full suffix even when the new parent stops early. The old $B_j(h)$ dominates both floor terms. At every supported preline history,
$$
 B_j(h)-u_j(h)
   \le \mathbb E_{\rm old}\!\left[
         (B_j(Z)-v_j(Z))_+
                   +\sum_{h\preceq g<\mathcal L} L_j(g,A_j)
               \,\middle|\,h\right],
$$
by Bellman telescoping, where $L_j$ is the original one-action loss. The conditional expected full nonnegative right-side variable is a martingale majorant for the floor deficit. Optional sampling, the old stopping-line regret bound for $B_j(Z)-U_j(Z)$, and the old expected total losses show
$$
                  d_j\le \mathbb E_{\rm old}[(U_j(Z)-v_j(Z))_+]+o(1).
$$
The preline own-action projection of $U_j(Z)$ is $o(1)$, by the vanishing old payoff projection in the history-price note and stopping that martingale at the new line. Consequently one can use actual cheaper child payoffs satisfying vanishing honest *expected* payoff shortfall and vanishing own-action projections of their upgrades. Uniform comparison with the old ceilings at all reached histories is unnecessary.

For a bounded-density diffuse tilt $\nu$, let $C_j,\bar C_j$ denote the old conditional payoff comparisons' change and its tilted own-action mean. Since $b_j\le B_j+\sup |C_j|$, the same argument gives
$$
 d_j\ \le\ \mathbb E_\nu[(B_j(Z)-v_j(Z))_+]
       +\mathbb E_\nu\sum_{h<\mathcal L}(\bar C_j(h))_-
       +\mathbb E_\nu\sum_{h<\mathcal L}L_j(h,A_j)+\sup|C_j|.
$$
Here $(x)_-=\max(-x,0)$. Use the exact tilted drift $\bar C_j-\bar L_j$ of $B_j$ and a martingale majorant by all nonnegative costs from the root. In particular a tilt with vanishing negative common drift needs only honest expected payoff shortfall and the old regret and comparison bounds. A positive floor premium after a tilt can reflect either lower actual child payoffs or a real loss in the tilted conditional continuation. It cannot be discarded merely because the tilt increments are small.

For the direct lower-timeout selector $v_j=w_j(y(Z))$, finite statehood and reduced interiority give a fixed nominal timeout saving, as in the [previous construction](history-payoff-prices.md#a-stopping-line-with-actually-available-cheap-successors). Thus at a genuine minimum, for the untilted selector,
$$
 \liminf_n \sum_j \left(
      \|\Pi_j[w_j(y(Z))-U_j(Z)]\|_2
                   +\mathbb E[(U_j(Z)-w_j(y(Z)))_+]\right)>0.
$$
If the limit inferior were zero a subsequence would satisfy the floor-envelope theorem with the fixed saving. This is a constraint involving actual successor menus and honest probabilities. It excludes a fixed pointwise defect on honest-negligible paths as the sole obstruction.

## Floor prices as stopping laws

Fix a proposed timeout saving $\gamma>0$. Genuine minimality gives a finite $K(\gamma)$ such that eventually every actual child tuple satisfies
$$
       \mathbb E_\nu r(Z)
          +K\left[\left(\sum_j\|\Pi_j v_j\|_2^2\right)^{1/2}
                             +\sum_j d_j\right]\ \ge q_*-\gamma .
$$
Otherwise a diagonal subsequence with penalties tending to infinity would give both monitor errors tending to zero at a fixed timeout gain. This argument needs no menu convexity.

For compact convex actual menus, finite minimax yields price martingales $M_j\in\mathcal H_j$ with $\sum_j\|M_j\|_2^2\le K^2$, and for each player a nonnegative mixture of public stopping rules of total mass at most $K$. Include the rule that always waits until the line. The floor functional for a rule $\tau$ equals
$$
     \mathbb E_\nu[\mathbf1_{\{\tau<\mathcal L\}} b_j(\tau)]
                    -\mathbb E_\nu[\mathbf1_{\{\tau<\mathcal L\}} v_j(Z)]
$$
by conditioning on the public stopping event in the nominal parent. Therefore the floor mixture contributes $c_j-\mathbb E_\nu[\omega_j(Z)v_j(Z)]$, where $c_j$ is its analogous floor-payoff constant and
$$
                  0\le\omega_j(Z)\le K
$$
on every honest path. Each deterministic rule contributes at most once. The bounded payoff support then also bounds $c_j$. The new cost-normalized certificate is
$$
     \min_{\rm actual\ tuples}\left\{\mathbb E_\nu[
                 r(Z)+\textstyle\sum_j(M_j(Z)-\omega_j(Z))\,v_j(Z)]
                         +\textstyle\sum_j c_j\right\}
                             \ge q_*-\gamma .
$$
The supremum over the indicated martingale and stopping-rule balls gives exactly the two penalties pointwise. Unlike a multiplier on the worst history, the floor charge has bounded terminal density. In particular its mass on an honest event of probability $p$ is at most $Kp$. The comparison contribution on such an event is bounded by the price $L^2$ norm times $\sqrt p$ for bounded payoffs. Concentration on ever rarer honest events cannot account for a fixed gap at a fixed $\gamma$. Neither $K(\gamma)$ nor the mixture's timing is controlled uniformly as $\gamma\downarrow0$.

**An actual reference tuple at the early stopping line.** Use the untilted minimizing sequence. For every supported $z$ choose a nearest actual menu pair $(v^0(z),r^0(z))$ to its old $(U(z),R(z))$, using the actual state. The mean squared error tends to zero. Indeed the expected old suffix regret at the public line tends to zero, and compactness of bounded summaries for finitely many states makes the distance to their actual zero-regret menus tend to zero in probability. True absorbers are already exact. This reference tuple has timeout $q_*+o(1)$, vanishing projected norm, and vanishing floor premium by the preceding one-sided estimate. For a bounded price certificate, the value at this reference is at most $q_*+o(1)$. Taking the pointwise difference from the minimizing actual child in the last display gives an integrated bound at the early line:
$$
 \mathbb E_\nu\!\left[
 r^0(Z)+(M-\omega)\cdot v^0(Z)
       -\min_{(v,r)\in\mathcal M_{y(Z)}}\{r+(M-\omega)\cdot v\}
                \right]\le \gamma+o(1).
$$
In particular the positive part of the price-adjusted advantage of the actual cheaper child $(w(y),q_y)$, measured against this reference, satisfies the same bound. No arbitrary old suffix is declared to be a zero-regret actual contract. The approximation by actual menus is needed for this test.

**Floor charges must approach old binding actions.** Write the price mixture weights as $\Gamma_j(\tau)$. Evaluate the certificate at the actual reference tuple. Its floor term is at least $-\gamma-o(1)$, because its timeout is $q_*+o(1)$ and its regular price pairing tends to zero. The bounded floor density allows replacing $v^0(Z)$ by $U(Z)$ in this term. By conditioning on each stop, its positive part contributions are bounded by
$$
        \sum_{j,\tau}\Gamma_j(\tau)
            \mathbb E[\mathbf1_{\{\tau<\mathcal L\}}(B_j(\tau)-U_j(\tau))]
                           =o(1),
$$
using the old optional regret bound. Therefore
$$
 \sum_{j,\tau}\Gamma_j(\tau)
     \mathbb E[\mathbf1_{\{\tau<\mathcal L\}}(U_j(\tau)-b_j(\tau))_+]
                             \le\gamma+o(1).
$$
In particular a fixed old slack $\eta>0$ can carry at most $(\gamma+o(1))/\eta$ stopping-rule mass.

On this untilted parent the current-state floor is itself at most the largest expected successor-minmax floor for any fixed rival product. To prove the inequality, let the opponents use that product for one stage and then their uniform upper minmax strategies from the actual successor. Finiteness of the states gives a common large-horizon error bound. The upper minmax at the current state is at most the resulting bound $\max_{a_j}\mathbb E[m_j(Y')\mid h,a_j]$. Thus one can take a maximizing action $a_j^*(h)$ for $b_j(h)$, including an unsupported maximizer. At any charged history its old successor ceiling surplus obeys
$$
  0\le \mathbb E[B_j(H')-m_j(y(H'))\mid h,a_j^*(h)]
                  \le B_j(h)-b_j(h).
$$
Averaging with the stopping mixtures bounds this conditional surplus by $\gamma+o(1)$, since $B_j-U_j$ is small at all old honest stopping lines. Consequently surviving floor prices are charged near old actions that deliver minmax in the priced coordinate. Controlling the other players' actual successor payoffs on those action slices is still required.

## Reduced localization before appreciable departure

There is a genuinely reduced localization for both errors in the untilted case. For the selected $(w^*,q_*)$ choose the old endpoints' joint law with the physical state at the cheaper-state stopping line. This augmented law is common to $D$: closed monitored routing to a new source inside $D$ never encounters a cheaper state, and preserves the two endpoint labels up to a vanishing honest routing miss. Select a law of maximal squared norm from the common compact actual fiber, as in the [endpoint rigidity argument](diffuse-payoff-tilt.md#before-appreciable-probability-of-leaving-the-closed-component).

Take any stopping line no later than the cheaper-state line whose states lie inside $D$ with probability tending to one. The conditional suffix has not yet seen a cheaper state on paths under consideration. Its limiting timeout and payoff in $D$ are $q_*,w^*$ by genuine and lexicographic minimality, coupled with the conditional regret bound and the root means. Thus the limiting conditional augmented law belongs to the same common fiber. Its expectation is the selected law, so maximal squared norm makes it constant. In particular the conditional mean of the proposed cheaper-state payoff $w(y(Z))$ converges in $L^2$ to its root mean at every such line. The own-action comparison energy accrued before the line tends to zero by the martingale-square identity.

If this proposed root mean dominates $w^*$, the floor premiums contributed by stopping rules before a negligible-departure cap also vanish. Otherwise select a sequence of early stopping rules attaining a fixed charge. Their stopped state lies in $D$ with probability tending to one, their proposed payoff mean tends to the root mean just described, and the old ceiling tends to $w^*$. Because each floor is at most that old ceiling, their payoff shortfall tends to zero in expectation, a contradiction. The positive floor deficits and stopping charges before appreciable departure exposure therefore vanish under this root payoff condition. This does not yet give the corresponding comparison after departure.

## Exact tests of the floor repair

**A rare floor can be repaired even with a deterministic profitable route to it.** Use a live state $s$ with a sign player and an indifferent dispatcher. The dispatcher can use $W$ to stay, $A$ to absorb at zero, or $T$ to enter $x$ on a plus sign and otherwise absorb at zero. At $x$ the sign player alone chooses absorption at payoff 0 or 1. Payoffs to the dispatcher are always zero. The sign player's minmax is zero at $s$ and 1 at $x$. Prescribe fair signs under $W$ for $N-1$ dates, follow the first minus by $A$, and on the all-plus history use $T$ against one more fair sign. At $x$ prescribe absorbing at zero and stop only after that action. All actual line payoffs are zero, so the payoff projection is identically zero and honest nominal timeout is zero. A unilateral all-plus strategy followed by the payoff-1 choice gains 1 without a monitor.

A uniform floor estimate fails by 1, but the only histories of positive floor deficit occur after the first $N-1$ signs were all plus. Their honest path probability is at most $2^{-(N-1)}$. The Snell premium is bounded by the same number. Choosing a vanishing threshold slower than its square root gives monitored profiles with vanishing regret and timeout. Their actual alarms at $s$ use minmax zero. The construction's bound covers the deviator who would reach $x$ surely. Immediate $A$ solves this game; the example tests the benefit of the envelope rather than the conjectural reduced minimum.

**An action floor can bind even with vanishing supported projection and a valid state floor.** Use two players at $s$, with row $W,Q$ and column $A,B$. The profile $WA$ enters live $y$. The profile $QA$ enters frozen live $x$ with probability $1/3$ and otherwise absorbs at $(1/4,1)$. At $x$ the constant payoff is $(1,1)$. Both $B$ profiles absorb at $(1/4,0)$. At $y$ the column player chooses between $x$ and a true absorber paying $(1/4,1)$. Take live flows at $s,y$ to be $(1/4,1)$. The minmaxs at $s,y$ are $(1/4,1)$: row can guarantee its lower bound by waiting, column can cap it there, and column can guarantee 1.

Every finite test taking a stage at $s$ has column regret exactly its root probability $p_B$ of choosing $B$. Against that column, row $Q$ ensures $1/2-p_B/4$. Every honest terminal payoff to row is at most $1/4+(3/4)\mathbf1_{\rm live}$, so vanishing regret forces limiting timeout at least $1/3$. Immediate cutoff at $s$ has timeout one. The minimum $1/3$ is attained with column $A$, arbitrary row probabilities, and at $y$ entry to $x$ with probability $1/3$, cutting at $x$. Both own row choices give $1/2$ and have timeout $1/3$; the selected payoff at the minimum is uniquely $(1/2,1)$.

At the first state with lower timeout than $q_s$, the actual selected child at $y$ absorbs at $(1/4,1)$. Under this replacement and supported probability $t\downarrow0$ of $Q$ at $s$, nominal timeout is $t/3$, and the row comparison energy is $t(1-t)/16$. The current-state floor at $s$ holds, yet row $Q$ has expected successor minmax $1/2$. The gain from choosing it is $(1-t)/4$. This is exactly the row's root floor premium, up to the already zero later deficits. The same failure occurs with $t=0$, where $Q$ is unsupported. A minmax alarm after $Q$ cannot lower its payoff. For every actual child at $y$, $v_1=1/4+(3/4)r$, so modifying that child with this parent cannot repair the tie and preserve vanishing regret at a lower limiting timeout. The frozen state $x$ has minimum timeout one and is collapsed in the full reduction.

**The state floor can also bind with full support.** In a variant let row $C$ stay at $s$ and row $W$ enter $y$, with the column player dummy at $s$. The live reward at $s$ is $(1/2,1)$; use the same continuation game at $y$ and $x$. The row minmax at $s$ is $1/2$: staying guarantees it, while column can cap any entry to $y$ at $1/4$. The endpoint bound $v_1\le1/4+(3/4)q$ and the best-response ceiling at least $1/2$ again imply $q_s\ge1/3$. Play fair $C,W$ for $N$ trials or until entering $y$, use the old $1/3$-chance of $x$ there, and cut at the ordinary deadline. Payoff and best-response ceiling are exactly $1/2$ for row, and timeout is $1/3+(2/3)2^{-N}$. Thus the genuine source minimum is $1/3$.

At $y$ use the actual cheaper payoff $1/4$ with zero timeout, keeping the ordinary cutoff at $s$. Nominal timeout is $2^{-N}$. The terminal row payoff varies only on that ordinary cutoff, so its variance is $2^{-N}(1-2^{-N})/16$; this bounds the entire own-action comparison energy. Honest root payoff is $1/4+2^{-N}/4$. The uniform state floor $1/2$ fails by $(1-2^{-N})/4$, and staying through the cutoff realizes exactly that gain. Both preline row actions have honest probability $1/2$. The unresolved branch still needs proper reduction, which again removes the frozen state. This example rules out using bounded-below support probabilities and small total action projections to infer the state floor.

**Root payoff coverage alone cannot fix a later floor.** Add an action-free root with a fair physical split to the action-floor fixture's source $s$ or a separate live state with a dispatcher choice of immediate payoff $1/2$ or $3/4$ to row and 1 to column. Its genuine root minimum is $1/6$. Each forced branch's conditional regret must vanish, and the two branch minima are $1/3$ and zero. The selected root row payoff is $1/2$, attained by the old pure $WA$ parent on the first branch and the payoff-$1/2$ absorption on the second. At the first state with timeout below the new source minimum $1/6$, give the first branch's $y$ its actual zero-timeout payoff $1/4$ and the second branch its actual immediate payoff $3/4$. Both children are real; the root mean remains $1/2$ and the supported comparison projection is zero. But at $s$ the expected successor-minmax floor is still $1/2$. Row can choose $Q$ there and gain $1/8$ at the new root. The permanent state $x$ again makes this an unreduced benchmark. It illustrates the need to track conditional floor charges after departure.

## Remaining obligation

The floor test now needs only a vanishing honest stopping premium, and its dual can no longer concentrate on honest-negligible events. The actual cheaper-state assignment always supplies a fixed nominal saving. The open step is to find actual successors whose own-action projections and payoff shortfalls, or more precisely their stopping premiums, vanish together after appreciable departure exposure. The reduced localization removes both before such exposure when the proposed root payoff covers the old one. The integrated price constraint after departure remains compatible with history-dependent positive stopping premiums and binding comparison prices. The examples distinguish those obstacles from artifacts of using a uniform floor or ignoring history.

## Verification and replay

Two independent reviewers reconstructed the Snell monitor, the action-floor overshoot argument, bounded stopping densities, actual reference tuple and reduced localization. The exact witnesses use only the listed physical transitions and actual child menus. The [Lean file](CheaperStateFloorEnvelope.lean) checks the one-step envelope square budget, the stopping-density bound, the genuine source lower bound, the rare-action projection variance, and the scalar complementarity inequality for slack floors. The stochastic proofs and menu selection arguments are on paper. All five Lean declarations depend transitively on propext, Classical.choice, and Quot.sound. [Replay record](cheaper_state_floor_envelope_replay.jsonl)

Run the following command from this directory. It uses Lean 4.33.1, prebuilt mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474, one worker, and limits of 55 CPU seconds, 75 wall seconds and 2,200 MB Lean memory.

```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source CheaperStateFloorEnvelope.lean --log cheaper_state_floor_envelope_replay.jsonl
```

The [actual forced-action follow-up](binding-minmax-slices.md) separates the support-sensitive extraction problem, the actor-face cost, and the rival comparisons at nearly binding floors.
