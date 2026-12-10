# Common success payoffs on a three-player binary cycle

Give the players two actions each. At 000 and 111 everyone gets zero. At each of the other six cells everyone receives a bounty $K>0$. Give one further unit to the player whose change of action leads into that cell on the cycle
$$
100\to110\to010\to011\to001\to101\to100.
$$

**Exact stage result.** The unique Nash equilibrium for every $K>0$ uses three independent fair bits. Its success probability is $3/4$. Writing $x,y,z$ for the probabilities of choosing one, the gains from a pure change from zero to one are
$$
\begin{aligned}
\Delta_A&=K(1-y-z)+z-y,\\
\Delta_B&=K(1-x-z)+x-z,\\
\Delta_C&=K(1-x-y)+y-x.
\end{aligned}
$$
If $y=0$, A strictly prefers one for all $z$, since the gain is an affine interpolation of $K$ and $1$. If $y=1$, A strictly prefers zero. Cyclically, any pure coordinate forces a cycle of three opposite choices and hence a contradiction. At interior equilibrium put $X=x-1/2,Y=y-1/2,Z=z-1/2$. Indifference gives $(K+1)Y=-(K-1)Z$ and its cyclic permutations. Since $|K-1|<K+1$, all three centered coordinates vanish. Conversely this product makes all three gains zero.

**Repeated attempts after a miss.** Suppose success absorbs at its stated award. Both misses return to the same continuation, and a miss at a finite deadline gives a common history-independent fallback vector. At each remaining date let the players use fresh independent fair bits. Against the two fair rivals, either own action gives the bonus and bounty with probability $1/4$, just the bounty with probability $1/2$, and a miss with probability $1/4$. Backward induction therefore gives exact Nash incentives against arbitrary behavioral deviations from every public history. The probability of success by $H$ trials is $1-4^{-H}$. With indefinite retries, zero flow before success, and the absorbing prize beginning on its successful date, the same strategy works for every horizon $N$. The honest payoff and the payoff of every unilateral deviation are
$$
(K+1/3)\left(1-\frac{1-4^{-N}}{3N}\right).
$$
This follows by summing the expected awards through date $k$ for $1\le k\le N$.

The same continuation after either miss matters. With unequal continuation values $v_i^0,v_i^1$ after 000 and 111, the tested player's choice determines which miss is possible and the gain from choosing one at the fair rival product is $(v_i^1-v_i^0)/4$. The one-shot example rules out success probability approaching one even with an arbitrarily large common bounty. It gives no persistent loss in a genuine retry game with matching continuations. Two reviewers independently reconstructed the stage and retry arguments. No numerical or Lean calculation was used.
