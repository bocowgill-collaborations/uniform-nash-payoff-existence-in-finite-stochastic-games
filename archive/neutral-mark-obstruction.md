# Three donor marks and one freely usable mark

Consider a mark catalogue for three strategic donors with required continuation floors $G=(0,0,0)$. A fourth, indifferent player controls a free mark. Its own payoff is constant. In the [three-interest phase construction](three-terminal-teams.md) each continuation is a conditional average of physical exits and must dominate the floor vector. A donor using a genuine singleton quit requires equality at its own coordinate at the phase boundary. An indifferent player's mark has no such equality constraint. Adding one free mark to three strategic interests does not preserve this geometric conclusion, even when the marks come from a genuine stationary discounted equilibrium.

## Sharp phase tolerance

Use the following four physical vectors, shown in order of the three donors.

| Mark | Payoff vector | Probability |
|---|---|---|
| Donor 1 | $(0,-1,1)$ | $1/20$ |
| Donor 2 | $(-1,0,1)$ | $1/20$ |
| Donor 3 | $(1,-1,0)$ | $1/2$ |
| Free | $(-1,2,1)$ | $2/5$ |

The mean is $(1/20,1/4,1/2)$, strictly above every floor, and each donor's own mark pays that donor zero.

Suppose continuation payoffs are conditional convex combinations of the marks. Allow error $\eta$ in both comparisons: every coordinate must be at least $-\eta$, and any donor using its own mark must have continuation at most $\eta$ at the required boundary. If $h$ is the conditional probability of donor 3's mark in any such continuation $w$, then
$$
                  w_2\le 2(1-h)-h,\qquad w_3=1-h.
$$
Consequently $w_3\ge(1-\eta)/3$. At $\eta<1/4$ donor 3 cannot participate at any phase. Once that mark is absent, $w_1$ equals minus the total mass of donor 2's mark and the free mark. This mass is at most $\eta$, which forces $w_2\le-1+3\eta<-\eta$. No admissible continuation remains. The argument uses the actual payoff of each mark and also applies to time-varying calendars and arbitrary mixtures at the phase boundaries.

At $\eta=1/4$, use donor 3's mark with probability $3/4$ and the free mark with probability $1/4$. Their average is $(1/2,-1/4,1/4)$. All coordinates satisfy the relaxed floor, and the sole active donor satisfies its relaxed equality. Thus the exact infimum of the common tolerance in the displayed payoff units is $1/4$. This is a tolerance for the phase constraints, distinct from Nash regret in the full game.

## A physical discounted branch realizing the catalogue

For a convenient common live flow of $-1$, multiply the three donor coordinates in the table by $20,4,2$, respectively. The new mean is $(1,1,1)$. This positive rescaling leaves the zero-tolerance geometric impossibility intact. The numerical threshold $1/4$ above refers to the unscaled units.

There is one live state. The three donors and one guardian each choose Continue or Quit simultaneously. A second constant-payoff guardian with a single action can be included. If all continue, each donor receives $-1$ and play returns to the live state. The first nonempty set of quitters ends the game. A single quitter gives the indicated scaled vector, and any two or more quitters give all donors zero. The absorbing reward applies starting on the quitting date and is repeated forever. Each guardian receives $1/2$ at every stage and after every outcome. Each donor has full-game uniform upper minmax zero: quitting immediately guarantees zero, and two fixed rivals quitting immediately cap the donor at zero from the live state at every horizon.

Let the current discount weight be $\delta\in(0,1)$, with stage weights $\delta(1-\delta)^{t-1}$. Write $\pi_j$ for the four positive probabilities above, including the guardian's probability. Use independent stationary quit hazards $p_j$ with odds
$$
                       \frac{p_j}{1-p_j}=\delta\pi_j .
$$
At the proposed donor continuation value zero, quitting gives zero whether it is alone or part of a collision. For donor $i$ let $r_i^j$ denote its scaled receipt when $j$ alone quits. Continuing gives the normalized discounted payoff
$$
 \prod_{j\ne i}(1-p_j)
   \left(-\delta+\sum_{j\ne i}\frac{p_j}{1-p_j}\,r_i^j\right)=0 .
$$
The all-continue branch gives current flow $-1$ and continuation zero. On a singleton rival quit the permanent prize begins immediately; every collision gives zero. The equality follows from $\sum_j\pi_j r_i^j=1$ and $r_i^i=0$. Discounted dynamic programming therefore verifies the bound against all behavioral deviations, including history-dependent changes at every live date. The guardians are indifferent. This is an exact stationary discounted Nash equilibrium for every $\delta$.

The physical one-stage absorption probability is $e_\delta=1-\prod_j(1+\delta\pi_j)^{-1}=\delta+O(\delta^2)$. The conditional singleton frequencies converge to the four $\pi_j$, with collision probability conditional on absorption tending to zero. In the geometric disintegration each retained primitive singleton is its own mark. Thus the obstruction occurs on actual independent play with actual conditional payoff laws and physical minmax floors.

**Full-game comparison.** Let all four active players quit at the first date. Any single deviation leaves at least three quitters, so every donor still earns zero from that date and every guardian still receives $1/2$. This is an exact Nash equilibrium for every finite horizon and hence a uniform Nash payoff. The example isolates the failure of the three-donor-plus-free-mark extension to singleton phase geometry. The simultaneous outcomes settle this particular physical game.
