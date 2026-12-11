# Two continuation prices sustain a joint exercise that one price cannot

Consider a quitting game with one live state, two owners, and a third player who chooses a label \(L\) or \(R\). Each owner independently chooses whether to wait or quit. They move simultaneously with the selector. All actions are publicly observed. The live reward is zero for each player. Any quit pays the indicated permanent reward starting on the exercise date. In the table the selector is the last coordinate. Fix \(0<k<1\).

| Owners who quit | \(L\) | \(R\) |
|---|---|---|
| Neither | Stay live | Stay live |
| Owner 1 | \((1,1,0)\) | \((2,0,0)\) |
| Owner 2 | \((0,2,1)\) | \((1,1,1)\) |
| Both | \((0,0,0)\) | \((0,0,k)\) |

**Proposition.** Every \((1,1,w)\), \(0\le w\le1\), is an actual uniform Nash continuation from the live state. Consider an initial simultaneous trial that, after both owners wait, installs one of these continuations conditional on the public label. In the associated one-step terminal-payoff game the equilibrium payoffs giving *both* owners strictly less than one are exactly
\[
 \left(1-\tfrac y2,\ \tfrac{1+y}{2},\ w\right),
 \qquad 0<y<1,\qquad (1+k)/4\le w\le1/2 .
\]
Every displayed point is a uniform Nash payoff in the physical game. Every such trial has immediate joint exercise probability \(1/4\). If the same continuation payoff must follow both labels, no one-step equilibrium trial from this menu gives both owners strictly less than one.

## Implementing the entire menu

For the low endpoint \((1,1,0)\), prescribe a solo quit by owner 1 at \(L\). If both owners wait, repeat this prescription. Owner 1 earns at most one by any pattern of refusing and later quitting, since owner 2 always waits and the label remains \(L\). Owner 2 earns zero by joining the quit instead of one by waiting. The selector receives zero under either label. Interchanging owners and labels gives the high endpoint \((1,1,1)\), with owner 2 quitting at \(R\). These endpoints are exact Nash equilibria for every finite horizon.

For \(0\le w\le1/2\), prescribe \(L\), let owner 1 quit with probability \(p=1-w\), and have owner 2 wait. After both wait, use the high endpoint regardless of the observed label. Owner 1 earns one by quitting or waiting, counting the true continuation after survival. If owner 2 quits it receives \(2(1-p)\le1\). Waiting gives it one. The selector receives zero upon current exercise and one upon survival, under either current label. Its expected receipt is \(w\).

For \(1/2\le w\le1\), prescribe \(R\), let owner 2 quit with probability \(p=w\), and have owner 1 wait. After both wait, use the low endpoint regardless of the label. Owner 2 earns one either way, and owner 1's deviation to quitting pays \(2(1-p)\le1\). The selector receives one upon current exercise and zero upon survival. Thus the selector again receives \(w\). Both constructions include the meeting point \(w=1/2\). The selector's physical stage rewards lie in \([0,1]\), so this interval exhausts the possible selector coordinate at the common owner payoff \((1,1)\).

## A simultaneous trial and its converse

Let \(p_i\) be owner \(i\)'s current quit probability, \(y\) the probability of \(L\), and \(w_L,w_R\in[0,1]\) the selector's actual continuation payoffs after unanimous waiting at the corresponding label. Both children pay the owners \((1,1)\). Owner 1 compares \((1-p_2)(2-y)\) for quitting with \(p_2(1-y)+(1-p_2)\) for waiting. Owner 2 compares \((1-p_1)(1+y)\) with \(p_1 y+(1-p_1)\). The differences, quitting minus waiting, are
\[
 (1-y)(1-2p_2),\qquad y(1-2p_1).
\]

If both owners receive strictly less than one, both quit probabilities must be positive. Otherwise an owner facing a certainly waiting rival receives at least one under either action. Both labels must also be used. Against pure \(R\), owner 1 can wait for a sure one, and against pure \(L\), owner 2 can do the same. Neither quit probability can equal one, since then its rival would strictly prefer waiting with both labels in use. The two displayed comparisons therefore force \(p_1=p_2=1/2\). The owners' returns are \(1-y/2\) and \((1+y)/2\).

At these hazards the selector earns \((1+w_L)/4\) from \(L\) and \((1+k+w_R)/4\) from \(R\). In either case the singleton quit by owner 2 contributes \(1/4\). Both labels are best replies precisely when
\[
 w_L=w_R+k.
\]
Choosing \(w_R\) anywhere in \([0,1-k]\) gives the full closed interval claimed for the selector, and all these children were physically constructed above. In particular the lower endpoint uses children \(k,0\) and the upper endpoint uses \(1,1-k\). With a common child the right label has strictly greater return by \(k/4\). This proves the impossibility for every constant-child trial in the indicated menu, including trials in which the owners' probabilities and selector's mixture are allowed to vary. At \(y=0\) and \(y=1\) the same construction still gives uniform payoffs, with one owner receiving one. The characterization only asserts necessity on the strict sector.

## Unrestricted deviations and the horizon

For infinite play give each player its permanent receipt on exercise and zero if everyone always waits. The endpoint strategies cap every unilateral terminal-payoff deviation as shown above, even if the designated quitter delays forever. At the preceding trial condition on the deviator's current action and the public outcome. Its continuation reward is bounded by the corresponding child's promised coordinate under every future behavioral deviation. The other players make fresh independent draws at the trial. The displayed one-stage comparisons therefore bound the deviator's total expected terminal reward. Applying this argument twice bounds all behavioral deviations from the initial trial for the stipulated child strategies.

All per-date rewards are nonnegative and every live-stage receipt is zero until a quit. Hence every finite-horizon deviating average is bounded pathwise by the eventual terminal receipt of the same play. Extend any finite-horizon deviation beyond its horizon to apply the preceding bound. The honest path exercises by the third date. With rewards bounded by two, its expected \(N\)-stage average differs from its prescribed vector by at most \(4/N\) in each coordinate. Thus both the payoff error and every unilateral regret are at most \(4/N\). The same physical strategy works for all horizons and ordinary absorbing initial states require no additional construction. No public randomization device or off-path equilibrium requirement enters the argument.

This example identifies where the selector's current gain at a joint exercise can be paid from a real surviving child. It complements the [failure of a frozen prize selector](selector-joint-prize-elimination.md) and the [general stopping comparison](lifting-joint-exercise-with-a-strategic-selector.md). The converse classifies one-trial Nash extensions of the specified child menu. It leaves open other physical implementations of the same payoffs and free existence in arbitrary finite stochastic games. The calculation is a paper proof.
