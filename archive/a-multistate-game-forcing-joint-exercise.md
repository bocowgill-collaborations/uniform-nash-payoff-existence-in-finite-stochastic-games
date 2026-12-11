# A joint-exercise bound with strategic selectors and no immediate settlement

Two owners can wait or exercise. A third actor chooses A, B or C, and there may be any number of additional strategic actors and publicly observed states. Any exercise absorbs, while the extras and selector can influence the safe transition. Write $(a,b,c)$ for the selector's current marginals. The reference payoffs for the first three actors are

| Event | Conditional payoff |
| --- | --- |
| Both wait, current flow | $(0,0,-c)$ |
| Only 1 cashes | $(3a-1,2c,(b-a)/2-2c)$ |
| Only 2 cashes | $(2c,3b-1,(a-b)/2-2c)$ |
| Joint cash | $(1,1,c)$ |

These expected receipts specify pure rows by evaluation at the three pure labels. Let $P$ be the expected fraction of a finite horizon receiving a joint prize and $r$ the maximum unilateral regret. If, on every physical tuple, the first three live rewards and conditional expected permanent receipts are within $\eta$ of the displayed pure rows, then

$$
333P+370r\ge 2-740\eta.
$$

In particular, for $\eta<1/370$, arbitrarily small regret requires positive joint prize weight, uniformly in the horizon. The other actors' own payoffs and the number and meaning of their actions are unrestricted. The calculation keeps the physical public signals and state transitions fixed.

**Proof.** Use the [earlier Bellman accounts](two-owners-must-sometimes-exercise-together.md) in the reference payoff functional on the full physical history tree. Write $U=V_1+V_2+3V_3$ for the conditional expected aggregate and $D=d_1+d_2+3d_3$ for the weighted sum of the three individual best-response gains. Waiting assures each owner a nonnegative value, and fair A/B assures the selector zero. The two immediate-cash guarantees, clipped to $[0,1]$ using the wait options, have sum at least $1-3c$. Hence $U\ge-D$ and $U\ge1-3c-D$. The safe and solo aggregates are $-3c$ and $1/2-11c/2$; the joint aggregate is at most five. Thus $U\le1/2+9P/2$.

We claim $U+1/4\le(333/8)P+(33/4)D$. Where $(9/2)P+D\ge1/11$, the right side equals $(9/2)P+(33/4)((9/2)P+D)\ge(9/2)P+3/4$. Otherwise $1-3c\le1/2+(9/2)P+D\le 1/2+1/11$ gives $c\ge3/22$. Both the safe and solo aggregate are then at most $-1/4$. In the backward induction the joint reward plus $1/4$ is at most $21/4\le333/8$; all other current contributions are nonpositive after the $1/4$ adjustment. The residual-mass and conditional-regret accounts telescope over the safe children as in the linked proof. Using $U\ge-D$ at the root yields $2\le333P+74D\le333P+370r_{\rm ref}$. Changing those three payoff functionals by at most $\eta$ changes their regrets by at most $2\eta$, even against deviations using arbitrary past signals. The claimed physical inequality follows.

If all joint safe policies have uniformly bounded mean hitting times to every live target, the [individual-horizon criterion](when-joint-exercise-forces-stationary-existence.md) yields a genuine stationary uniform Nash equilibrium. This is a multistate consequence with arbitrary extra players. Three-player single-live-state free existence already follows from [Solan's theorem](https://www.math.tau.ac.il/~eilons/threeA.htm).

**Why a certain first-date settlement does not prove this result.** In the exact table, suppose owner 1 cashes with certainty and the second uses hazard $q$. If $q=0$, the selector wants B, where owner 1 receives minus one and can instead guarantee zero. If $q=1$, the selector wants C, and a waiting owner gets two in place of one. If $0<q<1$, indifference of the second owner requires $c=1/2$. The selector strictly prefers B to A conditional on solo 1, so $a=0$. Owner 1 then gets $q-(1-q)$ by cashing, while waiting and subsequently guaranteeing zero earns at least $2cq=q$. This is a strict gain. The other owner case is symmetric. These comparisons even allow arbitrary punishments after survival. In the one-state reference a genuinely mixed stationary terminal equilibrium has both owners cashing with probability $4/5$ and selector probabilities $(7/23,7/23,9/23)$. Either owner gets $18/23$ from cash or wait; the selector's terminal value is zero at every pure label. Its possible live flow costs $O(1/N)$.

The existence argument for this particular neighborhood can also dispense with uniform safe hitting and allow arbitrary bounded live rewards. For clarity this stronger conclusion concerns existence, whereas the displayed finite-horizon lower bound above uses the stipulated live payoffs. Near the mixed reference, price each surviving pure selector label $z$ by its actual core continuation vector $w^z$. In owner odds $t_i=q_i/(1-q_i)$, multiplying the selector's three rows by $(1+t_1)(1+t_2)$ gives $(t_2-t_1)/2+w_3^A,\ (t_1-t_2)/2+w_3^B,\ t_1t_2-2(t_1+t_2)+w_3^C$. Their indifferences have nonsingular Jacobian with rows $(-1,1),(-2,-2)$ at $(4,4)$. With $\bar w_i=\sum_z x_z w_i^z$ the owner equations are $3a-1=\bar w_1+t_2(2c-1)$ and $3b-1=\bar w_2+t_1(2c-1)$. Eliminating $c=1-a-b$ yields the nonsingular matrix with diagonal 11 and off-diagonal 8 at the reference prices.

For the local equilibrium payoff map, write $W_i=\sum_z x_z\,dw_i^z$ using the reference probabilities. The selector value derivative is $(dw_3^A+dw_3^B)/50$. The owner 1 derivative is

$$
\frac{11W_1-8W_2}{95}
+\frac2{437}(dw_3^A+dw_3^B-2dw_3^C);
$$

for owner 2 exchange the two owner indices. These follow by differentiating the four displayed indifferences and the owner wait value $2q_{-i}c+(1-q_{-i})\bar w_i$. Absolute row sums are bounded by $1/5+8/437<1$. Therefore the local price map sends a sufficiently small common sup-norm box into itself under sufficiently small core terminal perturbations, even with different continuations on each selector label: averages over next states at that label are nonexpansive. This assertion gives an unspecified positive neighborhood, not a promise of the full $1/370$ radius without a derivative bound on that whole ball.

For any extra stationary marginals and any core successor prices in that box, select the unique nearby core stage equilibrium. Its continuous payoff output stays in the box. Add variables for the extras' bounded state-indexed terminal values and their stationary marginals. Update each extra payoff by its maximum one-step return at the given future labels against the fixed core and rival marginals, and update its mixed action by the simplex of maximizing actions. Kakutani gives a fixed point. Near-reference owner hazards are bounded away from zero at every state, so every unilateral deviation faces geometric absorption. The terminal Bellman comparisons give the uniform claim from all states. This last proof uses the **label-specific** derivatives; substituting an arbitrary state kernel into a contraction estimate for a common price alone can fail. [Exact obstruction](when-several-actions-can-continue.md)
