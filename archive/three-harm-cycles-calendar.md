# Rotating three cycles of arbitrary length

There are three groups of $m\ge2$ players, each with a directed cyclic order. All players choose Quit or Continue at every live date. Center payoffs at each player's own singleton. A singleton hurts its cyclic successor by $L>0$, gives $a>0$ to each member of the next group, and gives zero to all others. Assume $ma>L$. Allow arbitrary bounded perpetual waiting rewards. On coalitions contained in a single group, suppose the following:

* Participants receive nonnegative payoffs, and, at multiple quits, nonparticipants of that same group receive nonpositive payoffs.
* The table on these coalitions is invariant under rotation of the three groups and cyclic relabeling within each group. In particular the expected outsider receipt under identical independent hazards is common to members of each outside group. Receipts to the two waiting outside groups can have either sign.
* A player who joins a nonempty quitting coalition wholly in another group receives at most zero. Receipts at other off-path coalitions can be arbitrary.

The last condition concerns the joining player only. It also suffices that its expected joining payoff at the constructed phase is at most its prescribed continuation value. These restrictions still allow strictly positive bonuses for quitting with members of one's own group.

**Theorem.** An ordinary three-phase calendar is an exact terminal Nash equilibrium and satisfies the FC uniform payoff inequalities with $O(1/N)$ regret. The singleton matrix is $R_0$. Consequently, whenever the live reward makes some player impatient and its true floors cover the players' solo receipts (for example if all cross-group quitters receive zero), the [simultaneous-quit theorem](necessary-simultaneous-quits.md) shows that substantial simultaneous absorption is necessary, and the calendar supplies such an equilibrium.

In a phase, every member of one group independently quits with the same probability $t$ and everyone else waits. Let $j(t)$ be a member's expected reward if it quits against its $m-1$ active colleagues, and $b(t)$ its contribution from exits if it waits, excluding the all-wait continuation. Let $G(t),H(t)$ be the expected exit contributions to the next and previous groups, and $u=(1-t)^m$. These are polynomials. Contact between quitting and waiting requires that a member's value following unanimous waiting be

$$ E(t)=(j(t)-b(t))/(1-t)^{m-1}. $$

Then both of its actions earn $j(t)$. The expected negative contribution if exactly its harmful predecessor quits is $-Lt(1-t)^{m-2}$, and every other possible exit while waiting has nonpositive contribution. Thus $E(t)\ge Lt/(1-t)>0$. At zero, $E(0)=j(0)=G(0)=H(0)=0$, $E'(0)=j'(0)+L$, $G'(0)=ma$ and $H'(0)=0$.

Choose $t\in(0,1)$ solving

$$ E=u^2j+u\max(G,H)+\min(G,H). $$

The derivative of the right side minus the left at zero is $ma-L>0$; near one the right side is bounded and $E$ diverges. Continuity gives a root. There $F=uj+\max(G,H)$ must be nonnegative: if it were negative, both $G$ and $H$ would be negative and $E=uF+\min(G,H)<0$. If $G\ge H$, process the groups backward in order $p,p-1,p-2$. Acting on future values $(E,j,F)$ in coordinates $(p,p+1,p-1)$ gives $(j,F,E)$. If $H\ge G$, process in order $p,p+1,p+2$; the update is $(E,F,j)\mapsto(j,E,F)$. Read the resulting cycle forward in actual physical time. Outsiders obtain a nonnegative value by waiting and cannot get more than zero by quitting; active players are indifferent. These value equations are Bellman comparisons for every own action. Under any unilateral deviation at least one rival attempts with hazard $t$ each date, so expected time to absorption is at most $1/t$. This yields the exact terminal claim and the horizon-uniform bound, including all initial absorbing states.

For $R_0$, a complementary $z\ge0$ with a positive coordinate in one group requires positive total $T$ in its previous group to offset the harm at the volunteer's successor. Hence all three group totals are positive. At every active row in each group, its own predecessor must be active to offset the strictly positive outside contribution. The whole directed cycle is therefore active and every row pays zero. Summing these equations in group $p$ gives $LT_p=maT_{p-1}$, impossible for positive totals. This verifies $R_0$ on paper for every group size. The six-player $L=1,a=3/4$ matrix has a separate [Lean proof](CyclicPairCollisionMatrix.lean).

The [two-member construction](three-pair-collision-premia.md) gives an open set of asymmetric tables by a regularity argument. The [asymmetric exclusion](pair-rotation-outsider-payoffs.md) shows why simply fixing two active partners at every date cannot cover the full model. No assumptions of symmetry or permitted message moves occur in FC #7957 itself.

**Time direction.** The orders above describe prepending phases to a future price. Chronologically the next group to act after a given group's own phase delivers the smaller of its two outside contributions to that group, and the last phase before its next turn delivers the larger one. In particular if $G\ge H$, the physical order of the groups goes $p,p+1,p+2$. This is a deterministic schedule.

The [harmful-singleton protection extension](necessary-simultaneous-quits.md#a-weaker-protection-condition-at-a-harmful-singleton) removes the extra floor assumption from the necessity implication above. A player joining its own harmful predecessor receives a nonnegative within-group participation payoff under the hypotheses of this construction. Thus one impatient player suffices for necessity here, including when cross-group joining costs are negative.
