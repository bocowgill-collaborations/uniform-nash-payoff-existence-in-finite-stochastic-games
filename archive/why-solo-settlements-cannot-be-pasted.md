# Two failures when several players can exercise at one state

The following are obstructions to proposed reductions for FC #7957. The genuine games below both possess uniform Nash payoffs.

## Freezing the solo selector changes the attainable payoff set

There is one live state with zero live rewards. Players 1 and 2 choose wait or cash, player 3 simultaneously chooses L or R, and player 4 records a payoff with no choice. At least one cash gives the permanent prize in this table.

| Owners exercising | L | R |
| --- | --- | --- |
| 1 only | $(0,0,2,1)$ | $(2,0,0,0)$ |
| 2 only | $(0,2,0,0)$ | $(0,0,2,0)$ |
| Both | $(0,2,0,0)$ | $(2,0,0,0)$ |

In the terminal games restricted to solo exercises, the selector strictly prefers L for player 1 and R for player 2. Consider the compressed game replacing each solo prize by that corresponding outcome, with any fixed bounded collision prize. It has the uniform Nash payoff $v=(0,0,2,1/2)$. Give each owner independent cash hazard $h$ on each date. Each solo has terminal probability $(1-h)/(2-h)$ and the collision has probability $h/(2-h)$. Under any unilateral owner deviation the probability of colliding is at most $h$, by conditioning on its first attempted cash before absorption. Its solo and all-safe owner receipts are zero. Thus owner regret is $O(h)$. The selector and recorder cannot change the compressed prizes. For fixed $h$, under any unilateral deviation mean time to absorption is at most $1/h$ from the live state. This gives one profile for all large horizons; the absorbing states have their stipulated prizes.

The physical game excludes $v$ even against unrestricted behavioral strategies. For any profile let $F$ be its expected eventual terminal prize, zero on never exiting. Every fixed profile's expected Cesàro payoffs converge to $F$ by bounded convergence, with the same fact for a fixed deviation. The probability of solo 2 together with R is $F_3/2-F_4$. Let $T$ be the first reached live pre-action history at which the selector's conditional probability of R is at least $1/4$. The mass of solo-2/R exits strictly before $T$ is at most $1/4$. Indeed at each such history its conditional probability is the product of the solo-2 probability and the selector's current R probability; summing the unconditional masses of all first solo-2 exits gives at most one. Consequently

$$
\Pr(T<\infty)\ \ge\ (F_3/2-F_4-1/4)_+.
$$

Player 1 can follow the profile until $T$, then cash. The probability of reaching $T$ is unchanged. It receives two under R regardless of player 2's action, and its receipts elsewhere are nonnegative. Its terminal regret is at least

$$
\tfrac12(F_3/2-F_4-1/4)_+-F_1.
$$

This bound tends to $1/8$ as $F\to v$. For any hypothetical uniform witnesses at vanishing errors, first take $N\to\infty$ separately for each fixed profile and its indicated deviation. Their terminal regrets must tend to zero, a contradiction. This accounts for the arbitrary branching of publicly observed selector actions during live play. Both owners cashing immediately with selector L is an exact physical equilibrium. Thus a reduction that preserves every specified uniform payoff fails here.

## A truly absorbing stationary contact can also fail

Use just two owners and one strategic selector B/H. Safe flow is $(1,1,0)$ under B and $(1,1,1)$ under H. Absorption is certain on any exercised tuple.

| Owners exercising | B | H |
| --- | --- | --- |
| 1 only | $(0,3/2,0)$ | $(2,3/2,1)$ |
| 2 only | $(3,0,1)$ | $(3,2,0)$ |
| Both | $(0,0,0)$ | $(0,2,0)$ |

The two owners' upper minmax values are one: waiting guarantees at least one, while waiting opponents with selector B cap own exercise at zero. The selector's floor is zero. At H both solo caps are two and the solo-1/H outcome is a strict selector best reply in the restricted solo game, covering everyone's floor. B is a common strict below-floor baseline.

No stationary product with positive absorption is a uniform Nash equilibrium from the live state. If both owners exercise with positive probability, player 1's conditional receipt when it cashes is at most two. It can wait until the rival exercises and get three. Its honest payoff is strictly below three since it has positive probability of cashing in stage one and no possible prize exceeds three for that player. If only player 1 exercises, the selector must play H to best respond. Player 2 gets $3/2$ and can get two by exercising regardless of whether player 1 joins. If only player 2 exercises, the selector must play B; player 2 then earns zero and can earn one by never exercising. All-safe stationary profiles also fail: the selector wants H whenever there is positive weight on B, while either owner gains by exercising against pure H. An ordinary history-dependent equilibrium payoff still exists. Wait using B, and have both owners cash the date after any observed H. An owner exercising alone gets zero, and a deviating selector can collect at most one extra unit of transient flow before the joint cash gives it zero. Thus this profile has regret at most $1/N$ at horizon $N$.

In fact the candidate solo-1/H payoff $(2,3/2,1)$ is unattainable even by history-dependent uniform equilibria. The sum of coordinates 2 and 3 equals $5/2$ only at that terminal and is at most two on every other terminal and every live date. In any putative approximating sequence the probability $\gamma$ of reaching that terminal must tend to one, by the honest long-horizon payoff bounds (the fraction of dates enjoying its prize is bounded by its hitting indicator). Let $T$ be the first reached live pre-action history at which $\Pr(H)\ge7/8$, and $q=\Pr(T<\infty)$. Good solo-1 exits before $T$ have mass at most $(7/8)(1-q)$: all solo-1 exits before $T$ preclude ever reaching $T$, and their good subevents have conditional selector probability below $7/8$. Other good exits have mass at most $q$. Hence $q\ge 1-8(1-\gamma)$. By cashing at $T$ player 2 gets at least $(7/4)q$ in the large-horizon limit, since it earns two under H regardless of player 1's action and all other rewards are nonnegative. This tends to $7/4$, a strict gain over $3/2$. The bound uses conditional independent draws at every branching public history.

These examples have algebraic paper proofs. An independent reader reconstructed the stopped-history lower bound including arbitrary behavioral deviations and the stationary-contact case split. Their purpose is to identify the need for an alternative between all-safe implementation and overlapping exercises; they do not disprove free existence.
