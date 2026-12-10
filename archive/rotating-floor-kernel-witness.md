# A fixed mixture of elementary exits can fail despite strict feasibility

The singleton matrix and cyclic half-hazard calendar are classical. The use here is the true-floor test with three positive physical labels, arbitrary public lottery transitions at multiple quits, and an explicit separation from the proposed static exit criterion. [Flesch, Thuijsman and Vrieze (1997)](https://doi.org/10.1007/BF01263273) · [Ashkenazi-Golan et al., Example 5.6](https://link.springer.com/article/10.1007/s10107-022-01807-6) · [Ashkenazi-Golan et al. (2026), Example 2.3](https://link.springer.com/article/10.1007/s00182-026-00982-6)

There is one live state and three players, each choosing Wait or Quit. Everyone gets zero on a live date, including on the exit date. All Wait returns to the live state. Every nonempty quitting set leads to a true permanent prize; the expected average tends to that prize. Specify its utilities first in centered units. The three singleton prize columns are
$$
 R^1=(0,2,-1),\qquad R^2=(-1,0,2),\qquad R^3=(2,-1,0).
$$
When two quit, the expected centered prize is $e_i$ for the sole nonquitter $i$. With three quitters it is $(1/3,1/3,1/3)$. These means require only the three actual singleton prize labels: $e_1=(2R^1+R^2+4R^3)/7$, rotate for the other two, and mix equally for the triple. Use the physical utility $(2+R_i)/7$ at each permanent label. The true game is positive recursive with strictly positive terminal utilities summing to one.

Every upper minmax is $b_i=2/7$. Immediate Quit guarantees this in expectation from the following date, while all-Wait rivals cap the payoff at this level. All-Wait is a pure live base with unilateral successor floor equal to $b_i$ for each override. Its only honest occupation pays zero. Each elementary exit from this base is a single player's Quit.

The equal singleton mixture gives everyone $1/3$ in centered units, strictly above the floor. Nevertheless, no singleton mixture $\lambda$ covers all floors and makes every positive-weight volunteer indifferent. For a nonnegative centered mean, $2\lambda_{i-1}\ge\lambda_{i+1}$ cyclically. Any nonzero weight thus forces all weights positive. Their owners would then all need centered mean zero. Every singleton column sums to one. The full convex hull of available terminal prizes therefore contains strictly feasible points, but none satisfies the volunteer indifferences. There is also no pure absorbing Nash profile in the one-shot evaluation paying the floor on return. The harmed spectator joins a singleton, one quitter can improve by waiting in each pair, and a quitter in the triple can improve by becoming the sole nonquitter.

**A rotating solution.** Schedule players $1,2,3$ cyclically. Each scheduled player quits with probability $1/2$, and the others wait. The centered continuation vectors just before the three phases are
$$
 V^1=(0,1,0),\qquad V^2=(0,0,1),\qquad V^3=(1,0,0).
$$
Directly, $V^j=(R^j+V^{j+1})/2$. The volunteer's two actions both pay zero in centered units. Any other player who quits earns zero, either alone or as a member of a pair, and its honest continuation is nonnegative. Geometric absorption verifies these comparisons even under unrestricted behavioral deviations: in each three dates at least two nondeviating scheduled players independently quit with probability $1/2$ if reached. Thus the expected number of live dates is uniformly bounded under every unilateral deviation. All expected finite-horizon averages differ from their terminal evaluations by $O(1/N)$, including under deviations. Starting from phase one gives the physical uniform payoff $(2/7,3/7,2/7)$.

**Heterogeneous odd-cycle formula.** For odd $n\ge3$ let singleton $j$ give $A_j>0$ to $j+1$, $-B_j<0$ to $j-1$, and zero to everyone else including its owner, all in units centered at own solo payoffs. Suppose $\prod A_j>\prod B_j$. Nonnegative mixture means imply $A_{i-1}\lambda_{i-1}\ge B_{i+1}\lambda_{i+1}$, forcing full support by oddness. Indifference everywhere would force equality of the products. For a cycle of varying continuation prices, put
$$
 Q=\left(\prod_j B_j/\prod_j A_j\right)^{1/(n-2)},\qquad
 \pi_{j+n}=Q\pi_j,\qquad \pi_{j+2}=Q A_j\pi_j/B_{j+2}.
$$
Positive weights exist: write $\pi_j=Q^{j/n}c_j$ with $c_j$ periodic. The resulting recurrence for $c$ visits all residues in steps of two and its multipliers have product one. Scale $\sum_{j=1}^n\pi_j=1-Q$. The hazard at slot $j$ in the first cycle is $\pi_j/(1-\sum_{k<j}\pi_k)$; repeat the hazards periodically. After player $i$'s slot, its loss at $i+1$ and its subsequent gain at $i+n-1$ have exactly offsetting weighted values. All suffixes up to its next slot have nonnegative means. Each volunteer is indifferent there. With arbitrary bounded coalition payoffs, subdivide each slot into sufficiently small attempts as in the companion note to make simultaneous-quit gains vanish.

The odd-cycle existence result is a specialization of the earlier [one favorable singleton per player](favorite-cycle-quitting.md). Its role here is the closed formula and the separation between static mixtures and attainable rotating prices. The three-player payoffs above give the separation even with only three physical prize labels and positive recursive rewards. The [heterogeneous contract and support tests](hostile-successor-rotation.md) treat multiple favorable receipts and public continuation contracts. No computation or Lean build was used.
