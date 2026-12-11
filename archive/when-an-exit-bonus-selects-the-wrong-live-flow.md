# What a common exit bonus misses at a surviving state

Consider a one-live-state, three-player quitting game with live-stage reward zero, binary Wait and Quit, and permanent rewards at the first nonempty quitting coalition. Use the integer [finite-pricing example](exact-finite-pricing-can-block-productive-continuations.md), changing the triple exit to \((1,1,1)\). In order \(1,2,3,12,23,13,123\) the vectors are
\[
 (1,3,0),\ (0,1,3),\ (3,0,1),\
 (1,2,3),\ (3,1,2),\ (2,3,1),\ (1,1,1).
\]
Every physical upper minmax is one. A player quitting immediately guarantees at least one. Its successor in cyclic order quitting immediately while the other rival waits caps its best response at one. The physical minmax vector is itself a genuine terminal prize.

In the finite auxiliary game, pay the *true* minmax vector on live timeout and add a nonnegative bonus to all coordinates on genuine exit. No pre-exit stage flow counts. The earlier example used a fill near zero. Here the actual minmax fill is essential.

**The obstruction.** With common positive bonus \(\delta\) all exact finite subgame-perfect equilibria, at every horizon, honestly wait on every date except the last. The limiting maximal-timeout component has a constant unbonused price strictly above one in each coordinate. Its only live safe product gives a flow of zero, strictly below every physical minmax. No martingale stabilization of its prices can turn this specific surviving component into a feasible live-flow payoff. The same failure holds for fixed player-specific exit bonuses. With a common date-dependent bonus of maximum size \(B\to0\), the honest total exit probability itself tends to zero uniformly in the finite horizon.

**The one-stage comparison.** Let \(x,y,z\) be quit probabilities. Write \(Q_i,W_i\) for payoffs from quitting and waiting against the rivals, and \(v\) for continuation if all wait. Subtract a bonus specific to a player from *all* branches of its current comparison, including the wait continuation, whenever this bonus is independent of the absorbing outcome. Without current bonuses the exact player-1 formulas are
\[
 Q_1=1+z-yz,\qquad
 W_1-Q_1=(v_1-1)(1-y)(1-z)-y+z+2yz .
\]
Other formulas follow by cyclic permutation. A certain quitter is impossible at equilibrium for any \(v\): for instance \(z=1\) gives \(W_1-Q_1=1+y>0\), hence \(x=0\); this yields \(W_2-Q_2=-1\), hence \(y=1\); now \(W_3-Q_3=1>0\), contradicting \(z=1\). With finite odds \(X=x/(1-x),Y=y/(1-y),Z=z/(1-z)\), the wait advantage divided by \((1-y)(1-z)\) equals
\[
                        (v_1-1)-Y+Z+2YZ.                        \tag{1}
\]
It is zero for any positive own quit rate, nonnegative for zero own rate.

On the last date with common \(\delta\), use the shifted continuation \(1-\delta\) in each coordinate. If \(z=0\), player 1 strictly quits by (1), contradiction. Thus all mix, with \(Z=(\delta+Y)/(1+2Y)\) and its two rotated equations. For \(0<\delta<1/2\) the map is increasing; a cyclic orbit of an increasing map on a line must be constant. All three odds are \(\sqrt{\delta/2}\), hence all three hazards equal \(p=\sqrt{\delta/2}/(1+\sqrt{\delta/2})\). The next shifted live value is \(1+s\) in each coordinate, \(s=p(1-p)>0\). When every \(v_i>1\), a positive own rate requires \(Y>Z\) in (1), forcing positive rates in cyclic order and a strict cyclic descent. Thus only all-wait remains. Its shifted continuation stays \(1+s\) on every earlier date. The honest timeout is \(Q=(1-p)^3\) at every starting horizon; the unbonused honest value is \(1+s+\delta Q\). All positive limiting safe products are the pure wait tuple. The game has an actual uniform Nash payoff: repeat \(1,2,3\) as designated solo volunteers with hazard \(1/2\) each. Its physical calculation in the linked proof uses at most one rival volunteer and never encounters the modified triple under honesty or a unilateral deviation.

If the bonus \(\beta_i>0\) is fixed across dates and outcomes but can depend arbitrarily on the player, the same last-date no-zero argument applies. Each player who mixes has shifted cash value \(1+z(1-y)>1\), regardless of the values of the other bonuses. The remaining dates therefore all wait. A state-dependent vector bonus on the sole live state is included.

**Moving all players' common bonus together does not repair the recursion.** Suppose the common bonus on a particular date is \(\beta\in[0,B]\) and the unshifted continuation has the symmetric form \(1+s\), beginning at \(s=0\). If \(\beta<s\) only all-wait is possible; at equality it is also unique. For the equality case, all-positive hazards contradict (1) by summation, and \(z=0\) requires \(y=0\) to avoid \(x=1\), then \(x=0\) to keep \(z=0\) a best response. If \(\beta>s\), the preceding last-date calculation gives the unique symmetric hazard \(p\) with odds \(\sqrt{(\beta-s)/2}\), for \(B<1/2\). The new unshifted surplus is \(s'=\beta+p(1-p)\). At every active date \(s'-s\ge p(1-p)\), and the surplus changes nowhere else. Throughout the recursion \(s\le B+\sqrt{B/2}\); since \(p\le1/2\) for small \(B\), the sum of *all* such hazards over the calendar is at most \(2(B+\sqrt{B/2})\). Thus the probability of any honest quit is at most three times this bound for every horizon, even with arbitrary date variation and with arbitrary ratios between successive common bonuses.

**Comparable but otherwise unrestricted bonuses.** Allow every player, date and absorbing outcome its own bonus in \([c\delta,C\delta]\), where \(c,C>0\) are independent of \(\delta\). For sufficiently small \(\delta\), at every horizon all exact equilibria still wait before the final date. At that last date, let \(e_i\) be the difference in expected current bonuses between waiting and quitting. At \(v=(1,1,1)\),
\[
 -C\delta\le e_1\le -c\delta+C\delta(y+z).
\]
The strict signs excluding certain quitters persist for small \(\delta\). If \(z=0\), the wait advantage for player 1 is at most \(-y-c\delta+C\delta y<0\), so \(x=1\), impossible. Every player therefore mixes. Summing the three wait equalities proves
\[
 3c\delta-2C\delta(x+y+z)\le 2(xy+yz+zx)\le3C\delta .
\]
The hazards converge uniformly to zero by compactness and the uniqueness of all-wait in the unperturbed game at \(v=(1,1,1)\). Their maximum \(d\) is at least a constant times \(\sqrt\delta\); each pair differs by at most \(2d^2+C\delta\) by its own equality. Hence their minimum is at least \(d/2\) for small \(\delta\), and \(d=O(\sqrt\delta)\) by the upper sum bound. The final-stage priced cash value of every player is therefore at least \(1+c'\sqrt\delta\).

At any earlier date with this continuation \(v\), all-wait is an equilibrium. A positive \(x\) would require positive \(y\), since at \(y=0\) the unperturbed advantage is \((v_1-1)(1-z)+z\ge\min(v_1-1,1)>C\delta\). Cyclic permutation forces all three rates positive; all are below one by the same strict certain-quit signs. Sum the three advantages. With \(d_0=\min_i(v_i-1)\in[c'\sqrt\delta,1]\), their sum is at least
\[
 d_0\sum_{\rm pairs}(1-p_j)(1-p_k)+2\sum_{\rm pairs}p_jp_k-3C\delta
 \ \ge d_0-3C\delta>0 .
\]
The last inequality counts agreeing unordered pairs in three binary draws: every realization has at least one agreeing pair. This contradicts indifference of all three. Induction proves the assertion with constants uniform in the horizon.

## A single player-specific date of larger tilt is sufficient in this game

There is an explicit way to obtain an equilibrium with vanishing honest timeout from that same genuine minmax fill. Choose a common background exit bonus \(\delta>0\), then at *one* date give just player 1 a larger bonus. The largest total change in payoffs is \(O(\sqrt\delta)\), tending to zero. Begin backward induction with the symmetric last date above, giving shifted live surpluses \((s,s,s)\), \(s=p(1-p)\). In all earlier calculations subtract the common background bonus from every payoff so the ordinary table applies. On the penultimate date give player 1 the added bonus \(s\) on every genuine exit, leaving its all-wait continuation unchanged. Prescribe only player 1 to quit, with \(t=s/(1+s)\). Its own solo \(1+s\) ties its continuation \(1+s\). Player 2 prefers waiting: its wait surplus is \((1-t)s+2t\) whereas quitting gives surplus \(t\). Player 3 also waits, since its wait surplus \((1-t)s-t\) and its immediate quit surplus both equal zero. The resulting shifted surplus vector is
\[
                       (s,\,3s/(1+s),\,0).
\]
On the preceding date use no further player-specific tilt, designate player 3, and set its hazard to \(u/(1+u)\) with \(u=3s/(1+s)\). Player 3's zero surplus gives its indifference; player 2's surplus becomes zero upon waiting and it has no profitable quit; player 1's wait surplus becomes \((s+2u)/(1+u)>0\), exceeding its quit surplus \(u/(1+u)\). Hence the next surplus vector has exactly one positive coordinate. Repeating the same construction cyclically consumes that coordinate \(e\), moves a surplus \(2e/(1+e)\) to the next player, and has hazard \(e/(1+e)\). This is the [earlier cyclic surplus recursion](finite-deadline-solo-price-threshold.md). Its iterates tend to one, so the hazards tend to \(1/2\) and all but boundedly many backward dates have a uniformly positive chance of exit. Honest timeout tends to zero as the horizon increases at fixed \(\delta\); every player also encounters positive rival hazard in each sufficiently long series of cycles. The one-time tilt therefore repairs the terminal construction for this game, preserving the physical minmax seed and using only vanishing nonnegative subsidies in the auxiliary game.

The obstruction is specific to the selection of terminal incentives and the use of the induced live component as a physical flow. The physical game is solved and the successful asymmetric construction does not establish a comparable perturbation or absorbing path for arbitrary terminal tables. All results here are paper calculations.
