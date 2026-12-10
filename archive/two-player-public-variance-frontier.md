# The exact public variation needed for a prescribed payoff

In the [two-player role game](public-role-frontier.md) only a sole first quit pays, giving the other player one. The quitter receives zero. A tie and indefinite waiting pay zero to both. Both original minmax payoffs are zero. The only closed product at the live state is joint waiting, which provides the genuine good continuation \((0,0)\). The absorbing payoffs are \((0,0),(1,0),(0,1)\). More formally a communicating regional menu containing an absorbing state has only that state, because the singleton absorber has no outward transition. Further moves or public splits at an absorber therefore have the same canonical ceilings there. We can treat true absorption as an immediate good leaf.

For a finite canonical program with free public draws, write \(e\) for its ordinary comparison costs and \(V\) for the sum, weighted by honest reach probabilities, of the conditional squared changes of both ceilings at the public draws. For any feasible target \(x,y\ge0\), \(x+y\le1\), the infimum limiting \(V\) along such programs with \(e\to0\) and root ceilings tending to \((x,y)\) is exactly \(2xy\).

**Calculation.** At a physical date let \(a,b\) be the two quit probabilities and let \(c_1,c_2\ge0\) be the next ceilings after both wait. Quitting gives zero, so the canonical inequalities are equalities for the option to wait:
\[
 D_1=b+(1-b)c_1,\qquad D_2=a+(1-a)c_2 .
\]
Writing \(d_i=D_i-E D'_i\), the honest drifts at this date are \(d_1=aD_1,\ d_2=bD_2\). Direct multiplication gives
\[
 D_1D_2-E[D'_1D'_2]=d_1+d_2-ab .
\]
At a free public draw the corresponding difference is \(-\operatorname{Cov}(D'_1,D'_2)\le(\operatorname{Var}D'_1+\operatorname{Var}D'_2)/2\). Every leaf has zero product. Telescoping yields \(D_1(\mathrm{root})D_2(\mathrm{root})\le e+V/2\), and thus the required lower bound.

For the upper bound set \(c=x+y>0\). Reveal a public draw selecting \((c,0)\) with probability \(x/c\) and \((0,c)\) otherwise. In the first branch player 2 quits with probability \(c\) on the next physical date and player 1 waits; in the second branch exchange the players. On joint waiting use the genuine continuation \((0,0)\). Every physical comparison has zero regret. The root ceilings are \((x,y)\); the two public variances sum to \(2xy\). At \(c=0\) perpetual joint waiting suffices. This establishes a sharp cost of implementing a particular payoff. The free minimum over all target payoffs is zero. [General variance criterion](removing-public-ceiling-variation.md)

**Test of a proposed full counterexample.** Consider instead a deterministic two-player game with one live state, actions Wait, 0 and 1, and a permanent unit after either player chooses a bit. A sole bit wins for its sender. With two bits, player 1 wins on agreement and player 2 on disagreement. Joint waiting returns to the live state and can pay any live unit. Each player secures at least one half by an immediate fair bit and can be held to one half by a fair rival bit. These statements about limiting average payoffs allow the one transition-date correction. Thus both live upper minmax payoffs are \(1/2\). Joint waiting, the sole safe tuple, has unilateral floor caps \((1,1)\) and gives no diagonal good live payoff. Yet independent fair bits give a one-date Nash equilibrium at \((1/2,1/2)\), with zero honest drift and zero public variation. The physical transition alone dissipates the full product \(1/4\). Positive floors together with axis terminal payoffs do not extend the product lower bound to a free-payoff counterexample. The missing inequality would have to control the covariance of receipts at all feasible physical products. Both calculations were independently reconstructed on paper.
