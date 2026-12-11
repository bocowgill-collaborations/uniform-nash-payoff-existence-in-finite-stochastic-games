# A slow discounted consent equilibrium can have an unattainable uniform limit

There is a four-player, one-live-state game with a stationary \(\delta\)-discounted Nash equilibrium for every \(0<\delta<1\). Its payoff is zero, but zero is separated by a positive gap from all ordinary uniform Nash witnesses. The game has an exact uniform Nash equilibrium at a different payoff.

## Game and floors

Two gate players choose Wait or Mark. Their payoffs are zero at every stage and at every absorber. Two other players, \(X\) and \(Y\), choose Wait or Quit. The following table gives their payoffs. A quit takes priority over the gates' actions.

| Joint action | Outcome | Payoffs to \((X,Y)\) |
| --- | --- | --- |
| Neither quits and at least one gate waits | Live | \(g=(-1,1)\) |
| Neither quits and both gates mark | Absorbing | \(r=(1,-1)\) |
| \(X\) quits alone | Absorbing | \((0,2)\) |
| \(Y\) quits alone | Absorbing | \((2,0)\) |
| Both quit | Absorbing | \((0,0)\) |

The three all-wait-or-single-mark gate cells are safe. Either gate's unilateral mark from the all-wait profile stays live. States and actions are public, and contemporaneous action draws are independent conditional on the public history. An absorbing prize is paid from the absorption date onward.

Each outsider can guarantee zero by quitting immediately. The opponents can cap \(X\) at zero by waiting forever. To cap \(Y\) at zero, have both gates mark immediately and \(X\) wait. Then \(Y\) receives \(-1\) if it waits and zero if it quits. Thus the physical uniform upper minmax vector is zero. The live vector \(g\) and the consent prize \(r\) each fall strictly below that floor in one coordinate.

## Exact discounted equilibrium

Use current-stage discount weight \(\delta\), so stage \(t\) has weight \(\delta(1-\delta)^{t-1}\). Let both outsiders wait and both gates independently mark with probability
\[
p_\delta=\sqrt{\frac{\delta}{1+\delta}}.
\]
The true per-date absorption hazard is \(h=p_\delta^2=\delta/(1+\delta)\). The outsider payoff vector \(V\) under this profile satisfies
\[
V=hr+(1-h)\bigl[\delta g+(1-\delta)V\bigr],
\qquad
V=\frac{hr+\delta(1-h)g}{h+\delta(1-h)}.
\]
Since \(h=\delta(1-h)\) and \(r=-g\), the payoff is zero. Against the prescribed rivals, either outsider can quit for zero or wait for the same one-step return with continuation zero. These equalities are the discounted Bellman equations. Iterating them against any deviating strategy leaves a bounded remainder times \((1-\delta)^n\) after \(n\) dates, which tends to zero. The gates are indifferent. The profile is therefore exact discounted Nash against unrestricted unilateral deviations.

If the absorption date instead pays \(g\) and the permanent prize starts on the next date, the same hazards give
\[
V=\frac{\delta g+(1-\delta)hr}{\delta+(1-\delta)h}=\delta g.
\]
The outsider's immediate quit now pays \(\delta g_i\), so the same Bellman argument gives exact discounted Nash with the same limiting target. Changing only the bounded payoff on the absorption date changes the expected \(N\)-stage average by \(O(1/N)\), uniformly over all profiles and deviations.

## Excluding the zero uniform target

Fix an arbitrary ordinary behavioral profile. Let \(T\) be its absorption date, with \(T=\infty\) on perpetual play. Write \(s,d,a,b\) for the honest probabilities of a solo ordinary quit, a joint ordinary quit, gate consent with neither outsider quitting, and perpetual play, respectively. Let \(F_X,F_Y\) be the expected terminal payoffs, assigning \(g\) to perpetual play. Write \(e\) for the maximal unilateral gain under this terminal evaluation. The table gives
\[
F_X+F_Y=2s.
\]

First, \(e\ge 2d\). Player \(X\) can sample its prescribed action on each live date. At the first date it would quit, it waits instead, then quits at the next date if still live. Before that switch it follows the honest profile. On an original joint quit, it turns \(Y\)'s action into a solo quit and earns two instead of zero. On any other switched path the original terminal receipt was zero. The switch either gives \(X\) one from gate consent or leaves it live with the option to quit next date for zero. The decision to switch uses only \(X\)'s own draw and the public history. The other players' current draws are left unchanged in the comparison. The private flag recording the switch can equivalently be implemented by taking \(X\)'s conditional action distribution at each public history, since the rivals' current behavioral draws are independent given that history.

At a finite horizon \(N\), this deviation gains at least
\[
2\,\mathbb E\!\left[
  \mathbf 1_{\{\text{joint ordinary quit},\,T\le N\}}
  \frac{N-T+1}{N}\right]-\frac1N.
\]
The subtraction pays for the single live date between the suppressed quit and the new one.

Second, \(e\ge b\). For a fixed date \(K\), let \(X\) follow honesty until \(K\), then quit if still live. On perpetual honest paths this replaces payoff \(-1\) by zero. Play agrees before \(K\), and on paths with \(K\le T<\infty\) the loss is at most two. For \(N\ge K\) the expected average gain is at least
\[
b\frac{N-K+1}{N}-2\,\Pr(K\le T<\infty).
\]
At a fixed profile, first send \(N\) to infinity for this fixed deviation. Then send \(K\) to infinity. The finite-absorption tail tends to zero.

Finally, \(Y\) can quit immediately for zero, so \(F_Y\ge-e\). Its receipt is \(-1\) at gate consent and at most two at a solo ordinary quit. Therefore
\[
F_Y\le -a+b+2s=-1+2b+d+3s.
\]
Combining these bounds yields the quantitative exclusion
\[
\frac72 e+\frac32(F_X+F_Y)\ \ge\ 1.
\]

For any fixed profile and any fixed unilateral deviation, the expected \(N\)-stage average converges to the corresponding terminal expectation by bounded convergence. If a profile has Nash regret at most \(\varepsilon\) at every sufficiently large horizon, pass to the limit for each fixed deviation. Then take the supremum to get terminal regret \(e\le\varepsilon\). The same convergence applies to the honest payoff. If the honest averages are also within \(\varepsilon\) of zero in sup norm, the displayed exclusion gives \((13/2)\varepsilon\ge1\). This excludes zero as a uniform Nash payoff.

## A different exact uniform payoff

Have \(X\) quit at the first date, with \(Y\) waiting and both gates always waiting. The honest payoff to \((X,Y)\) is \((0,2)\). If \(X\) deviates, it can wait at payoff \(-1\) until it quits for zero. If \(Y\) deviates at the first date, quitting gives zero instead of two. The gates receive zero under every deviation. This is an exact Nash profile at every finite horizon under the absorption-date convention above, and it gives the stated uniform payoff.

The obstruction concerns selection at the specified discounted limit. The [two-veto implementation](two-veto-absorbing-payoffs.md) requires an individually rational absorbing target and vetoes against the relevant exits. Here the ordinary quit actions bypass the two gates. The [L-shaped selection argument](l-shaped-timeout-selection.md) also requires actual child programs. The signed live and consent endpoints in this example cannot serve as individually rational children, and the quantitative exclusion applies even to selection protocols with arbitrary public branching.
