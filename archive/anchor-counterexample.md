# Four-player positive-surplus quitting game without a certain first-date quitter

The equal-magnitude [anchor theorem](anchored-coalitions.md) can fail for unrelated magnitudes. In the following ordinary quitting game, each player strictly gains from joining any singleton rival. Against every two rivals one outsider strictly gains and the other strictly loses. Each player strictly loses from joining all three rivals. Nevertheless, for every proposed certain quitter and every equilibrium of the conditional game of its outsiders, the proposed quitter strictly prefers to continue. The conclusion allows arbitrary behavioral continuations after everyone waits. It rules out a kind of equilibrium construction for FC #7957.

## Exact gains and physical rewards

Label players by $\mathbb Z/4\mathbb Z$, and put $\epsilon=1/200,\ e=\epsilon^2,\ L=2/e$. Specify joining gains first in units of $L$. Against a singleton $j$, player $i$'s gain is
$$
      a_{i,i+1}=1,\qquad a_{i,i-1}=a_{i,i+2}=e.
$$
Against the pair complementary to $\{i,\ell\}$, its gain is $B_{i\ell}$. Use
$$
 B_{i,i+1}=1,\qquad B_{i,i-1}=-10,\qquad
 B_{02}=B_{13}=\epsilon,\quad B_{20}=B_{31}=-\epsilon .
$$
The last two edges can in fact be oriented either way, since the proof uses only $B_{i,i+2}=-B_{i+2,i}\in\{-\epsilon,\epsilon\}$. The gain against three rivals is $-1$.

For actual payoffs pair the players $01,23$. Continuing forever pays each player $-1$. A singleton quit pays its owner 0, its partner 4 and the other two players $-1$. Thus the equal-weight singleton lottery pays every player $1/2$. An outsider to a coalition of at least two quitters receives $11L$. For each nonempty rival coalition $S$, assign the participating player's receipt $r_i(S\cup\{i\})=r_i(S)+L d_i(S)$, with $d_i$ the gains above. This assigns every outcome coordinate uniquely. A quitter always receives a nonnegative payoff: against one rival even the lowest receipt is $-1+Le=1$; against two or three rivals the worst joining loss is $10L$. Immediate quitting therefore guarantees at least zero, while opponents who always wait cap any reply at zero. Each live-state upper minmax is exactly zero.

Take the permanent reward to apply starting on the quitting date. In the comparison for a certain quitter, the case of no rival quit gives its solo payoff zero; suppressing its quit then permits an immediate guaranteed zero from the next date. In a finite horizon this costs at most one live-flow stage before the guarantee. On all nonempty rival coalitions the comparison is the actual joining gain. Consequently a negative expected joining gain with zero assigned to the empty comparison defeats any real continuation at all sufficiently long horizons.

## All possible action supports

Every triple, with $\ell$ the missing player, has a member $\ell+1$ whose gain against the other two is $-10$. This member also loses from joining all three rivals, so three certain quitters cannot be an equilibrium, irrespective of the fourth hazard. Four certain quitters fail directly. If exactly two players quit certainly, one of the two remaining players loses both against this pair and against three rivals and must wait. The other remaining player now strictly prefers to join the pair, forcing a third certain quitter.

Suppose exactly one player $j$ quits certainly. No conditional equilibrium can have at most one mixing outsider and the others all waiting: a sole mixer against $j$ would strictly prefer to quit certainly, and when all wait, each faces the same profitable alternative.

If exactly two outsiders $i,k$ mix and the fourth player $\ell$ waits, both $B_{i\ell}$ and $B_{k\ell}$ must be negative. Each mixer has a positive gain against $j$ alone, so its gain against $j$ and the other mixer must be negative to offset it. Among the three entries $B_{\cdot,\ell}$ the positive entry $B_{\ell-1,\ell}$ thus belongs to $j=\ell-1$; the mixers are $i=\ell+1,\ k=\ell+2$, with $B_{i\ell}=-10,\ B_{k\ell}=-\epsilon$. Write $x_t=(1-p_t)/p_t$ for inverse quit odds of a mixer. Indifference of $i$ gives $a_{ij}x_k+B_{i\ell}=0$, so $x_k=10/e$. The gain from $\ell$ joining, divided by the positive factor $L p_i p_k$, is
$$
 a_{\ell j}x_i x_k+B_{\ell i}x_i+B_{\ell k}x_k-1
 \ \ge\ \epsilon x_k-1>0.
$$
Indeed $B_{\ell i}=1$ and $B_{\ell k}=\epsilon$. The supposedly waiting player strictly prefers to quit.

## All three outsiders mix

Rotate the labels so the certain quitter is 0. The oriented opposite-edge entries after rotation are $b=B_{13}$ and $c=B_{02}$, each of absolute value $\epsilon$. Let $x,y,z>0$ be the inverse quit odds of players 1, 2, 3. Divide each outsider's gain by the positive product of its other mixing rivals' quit probabilities and by $L$. Indifference for players $1,3,2$, respectively, yields
$$
       y(1+ez)+bz=1,\qquad (x-10)y-bx=1,\qquad (1+ex)z=1+10x .
$$
These three equations suffice to bound *all* interior solutions. The middle equation forces $x>10$, since for $x\le10$ its equivalent right side $1+bx$ is positive but $(x-10)y\le0$. For $b=-\epsilon$, positivity of $(x-10)y=1-\epsilon x$ gives $x<200$. For $b=\epsilon$, the first equation gives $z<200$, whereas the increasing map $x\mapsto(1+10x)/(1+ex)$ already exceeds 200 at $x=200$. Again $x<200$. It follows that $ex<1/200$ and $z>9x$. If $x\ge11$, the middle equation gives $y=(1+bx)/(x-10)\le2$. If $10<x<11$, then $z<111$ and the first equation gives $y\le1+111/200<2$.

The seed's gain with empty comparison zero, after dividing by $L p_1p_2p_3$, is
$$
 yz+exz+exy+x+cy-10z-1
    = yz+exy+11(x-z)+cy .
$$
The equality substitutes the third outsider equation. Using $y\le2$ and $z>9x$, the right side is at most $-9z+(11+2e)x+2\epsilon<0$. The seed strictly prefers to suppress its prescribed quit. This completes all boundary and interior cases.

**Uniformity.** The exclusion also covers a sequence of stationary first-date products with some certain quitter and vanishing regret. In the one-shot comparison assign every player zero on unanimous continuation and its actual permanent payoff on each quitting coalition. The computed gain signs rule out all one-shot Nash products on the compact set $\max_i p_i=1$. Maximum one-stage best-response gain is continuous and therefore has a strictly positive minimum on this set. For a physical first-date deviation a player can secure zero from stage two if the first date ends without absorption, losing at most $1/N$ in the first $N$-stage average relative to that one-shot comparison. Honest play absorbs on the first date. Hence the positive lower bound persists across all sufficiently large horizons, independently of the choice of subsequent punishments. This conclusion alone says nothing about profiles with no certain first-date quitter.

The equations, explicit bounds and cases were independently reconstructed on paper. No solver, numerical search, or Lean build was used for this witness.
