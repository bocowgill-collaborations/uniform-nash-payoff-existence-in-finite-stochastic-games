# Freezing a selector can lose every equilibrium payoff of the frozen game

There is one live state. Two owners independently choose quit or wait and a third player, the selector, simultaneously chooses $L$ or $R$. Actions are public. If neither owner quits, each earns $-1$ and play returns to the live state. A sole quitter earns zero and the waiting owner earns $-1$. If both quit, each earns one. The first exit fixes the permanent receipts starting on that date. The selector earns zero at $L$. At $R$ it earns one on a double quit and $-1/1000$ on every other tuple, as the current flow if play stays live and the permanent receipt otherwise. Owners' receipts and the transition on a given tuple are independent of the selector's label.

**Claim.** At every horizon $N\ge1$, if each owner's regret is at most $\varepsilon\le1/24$, the selector has a behavioral response that earns at least $157/43200$. Every uniform Nash equilibrium payoff of the three-player game gives the selector at least $821/180000$. In the game with its action frozen to $L$, the selector always receives zero; for instance, both owners quitting on date one yields the exact uniform equilibrium payoff $(1,1,0)$. Thus even changing the entire strategy profile cannot preserve a frozen equilibrium payoff in the enlarged game.

**A random evaluation date.** Fix any horizon and any behavioral profile with the stated owner regrets. For accounting purposes take a random date $U$ uniform on $\{1,\ldots,N\}$ and independent of the entire play. Write $d,a,l$ for the probabilities that there has been a double quit by $U$, a single quit by $U$, or no quit by $U$. They sum to one. The sum of owner payoffs averaged through $N$ is exactly their expected sum at $U$, namely $2d-a-2l=3d-1-l$. Each owner can guarantee a nonnegative payoff by quitting immediately, whatever its rival does. It follows that
$$
 d\ge(1-2\varepsilon)/3.
$$

At a live pre-action history let $p,q$ be the owners' prescribed quit probabilities and $e=p+q-pq$ the current exit chance. Let $H$ be the first still-live date at which both hazards are at least $1/6$, with $H=\infty$ if no such date is reached by $N$. Set $W=\Pr(H\le U)$ for the honest law. Before $H$, independence gives $pq\le\min(p,q)e\le e/6$. Sum this inequality over histories reached before $H$ on each date $t$, multiplying each reached mass by $\Pr(U\ge t)=(N-t+1)/N$. The double-quit mass before $H$ and by $U$ is therefore at most one sixth the mass of all exits before $H$ and by $U$. The latter event is disjoint from $H\le U$. All remaining double mass by $U$ is at most $W$. Consequently
$$
 d\le (1-W)/6+W,\qquad W\ge 1/5-4\varepsilon/5 .
$$
On the stopping line $p_Hq_H\ge1/36$. Therefore the probability of an immediate double quit on that line at or before $U$ is at least
$$
 \frac W{36}\ge \frac1{180}-\frac{\varepsilon}{45}
 \ \ge\ \frac1{216}\qquad(\varepsilon\le1/24).
$$
This is an unconditional mass at a public stopping line. The dates making up the line can differ across histories.

**The selector's deviation.** Follow its prescribed behavioral strategy up to $H$, then choose $R$ on that date. Afterwards it may choose $L$. This uses public history and the known prescribed owner probabilities, and does not observe $U$ or the owners' current random draws. Prior to $H$ the law agrees with honest play. On the date of intervention the owners still act independently with probabilities $p_H,q_H$, even if their subsequent play would punish a label change. On the immediate double-quit event counted above, the selector's payoff at $U$ is one. Every other realized payoff is at least $-1/1000$. Its expected horizon average under the deviation is therefore at least
$$
 (1+1/1000)\left(\frac1{180}-\frac{\varepsilon}{45}\right)-1/1000.
$$
The $1/216$ estimate gives $157/43200$ at all the stated accuracies. If the profile is itself $\varepsilon$-Nash, its honest selector payoff is at least the display minus $\varepsilon$. Apply this to any proposed uniform payoff and its fixed strategy at each accuracy, at any horizon above its threshold. Sending the accuracy to zero gives $821/180000$.

The selector's true uniform upper minmax is zero: always choosing $L$ secures zero, and the two owners always waiting cap every response at zero. Its frozen label hence protects its floor on live play and all singleton exits. The obstruction is the positive mass of occasions when a label change can capture a simultaneous-exit premium before an owner can respond. The enlarged game itself has an exact uniform equilibrium: both owners quit and the selector plays $R$ immediately, giving $(1,1,1)$. The example concerns preservation of a payoff under addition of a strategic selector. It supplies no counterexample to uniform equilibrium existence.
