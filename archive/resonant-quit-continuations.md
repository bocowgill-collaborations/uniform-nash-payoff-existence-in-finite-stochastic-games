# Stationary promises can disappear while nearby behavioral promises persist

Three owners choose wait or quit. If anyone quits, a quitter gets $-1,0,1$ according as zero, one or two rivals quit. A waiting player gets $-9/10$ when one rival quits and $9/5$ when both do. Only unanimous waiting continues; take zero live flow. With all three quitting independently with probability $1/2$, every player's exact terminal payoff is zero and both actions are best replies. Every unilateral deviation faces a rival exercise probability of at least $3/4$.

Write the two rival probability offsets from $1/2$ as $x,y$, $S=x+y$, $K=xy$, and $b=(1/2-x)(1/2-y)$. Cash gives $S$. Waiting gives $9S/10+18K/5+bw_i$ for a common live continuation field $w$. At zero offsets the indifference Jacobian in the three probabilities is $1/10$ times the off-diagonal-ones matrix, which is invertible. The stage Nash payoff map $R$ has $DR(0)=(5/2)I$ since differentiating the three ties gives $(1/10)dS_i=(1/4)dw_i$ and the price output is $S_i$. Thus the inverse contracts locally in every coordinate.

## A two-state obstruction to stationary continuation

Take two copies, $A$ and $B$. On unanimous waiting, $B$ stays put, while $A$ returns to itself with probability $2/5$ and goes to $B$ otherwise. Increase every coordinate of every exercise prize at $A$ by $t$ with $t<0$. The reference at $B$ is the unique locally stationary solution: the fixed-point equation has derivative $DR(0)-I=(3/2)I$. Near the reference both actions have strictly positive probability; properness against every unilateral deviation makes the indifference equations necessary even when only Nash at the public initial states is required.

With this continuation at $B$, at $A$ stationary mixing would give player $i$ the payoff $t+S$. Its wait price on survival is $(2/5)(t+S)$. Substituting into the wait indifference yields $F_t(x,y)=0$ for each of the three pairs of rival offsets, where

$$
F_t(x,y)=-\tfrac15(x^2+y^2)+\tfrac{16}{5}xy+
          \tfrac25(x+y)xy-\tfrac35t(1/4-(x+y)/2+xy).
$$

Put $s=x+y+z$. Subtracting the equations for $(x,y)$ and $(x,z)$ gives

$$
(y-z)\big[(17/5+2s/5-3t/5)x-s/5+3t/10\big]=0.
$$

For interior probabilities the coefficient of $x$ in the bracket is positive. If the three offsets were distinct, each would solve the same nonconstant linear equation. If two equal $a$, then $F_t(a,a)=a^2(14/5+4a/5)-(3t/5)(1/2-a)^2>0$. Thus no fully mixed stationary solution at $A$ can use the centered continuation at $B$ for **any** $t<0$. No nearby stationary solution persists in the two states as $t$ increases to zero from below. The factor $2/5$ in the physical self-loop cancels the eigenvalue $5/2$ in the stationary linearization.

## An actual history-dependent repair

At $A$ use all three probabilities $1/2$ and target the symmetric payoff $t$. On transition to $B$ initialize its symmetric promise at $w=t$. Given a promise $w$ at $B$, use equal quitting probabilities $(1+w)/2$. Cash then pays $w$. If all wait, pass the promise

$$
f(w)=\frac{w/10-9w^2/10}{(1-w)^2/4}.
$$

The waiting action also pays exactly $w$ when the next live promise is $f(w)$. For $|w|\le1/20$, $|f(w)|\le(2/3)|w|$, so every later promise is admissible and the products converge to the reference product on prolonged survival. On a safe return to $A$ keep $t$. Its safe continuation is then $t$ whichever actual state is reached, giving both current actions the promised $t$. From a public initial $B$ one may use the zero or the $t$ initial promise. Rival exercise probabilities are uniformly bounded below. Iterating the indifference equalities therefore verifies the true conditional terminal payoffs and Nash comparisons against every behavioral deviation, with $O(1/N)$ physical error. All probabilities on this path are within $O(|t|)$ of the reference. The full game also permits other payoffs and policies; this is a stationary local obstruction.

More generally, in each player's waiting reward replace $9/10$ by $d_i$ and $9/5$ by $2d_i$, retaining a minus sign on the one-rival receipt. At the reference $DR(0)$ is diagonal with entries $1/[4(1-d_i)]$ when each $d_i\ne1$. For $(d_1,d_2,d_3)=(1/2,9/10,9/10)$ the stable eigenvalue is $1/2$ and the other two are $5/2$. The [general continuation construction](hyperbolic-continuations-in-quitting-games.md) achieves freely chosen nearby values of the two unstable coordinates even with extra players and arbitrarily controlled live transitions.

[Lean](resonant-quit-continuation-verification.md) proves the factorization, diagonal positivity, impossibility of three simultaneous zero residuals throughout the open probability cube for $t<0$, the inverse Bellman identity and the explicit contraction bound. Only the exact algebra is formalized. The link to game histories, the local uniqueness at $B$, and the uniform Nash implementation were reconstructed on paper.
