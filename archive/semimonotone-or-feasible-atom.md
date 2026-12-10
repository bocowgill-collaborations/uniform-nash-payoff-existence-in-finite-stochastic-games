# A dichotomy between diffuse quitting and the incentive equations at a simultaneous atom

Consider ordinary quitting with finite players, two actions per player, independent randomization and public action histories. Subtract each player's solo quit prize from all its rewards, so $r_i(\{i\})=0$. Write $A_{ij}=r_i(\{j\})$, $D_{ii}=0$, and $D_{ij}=r_i(\{i,j\})-A_{ij}$ for $j\ne i$. Assume every physical uniform upper minmax satisfies $m_i\ge0$. The sum of the payoffs and the rewards from continuing forever are unrestricted.

**Dichotomy.** If $A$ is semimonotone, the singleton table admits a continuous sequentially 0-perfect absorption path. If $A$ fails semimonotonicity, there is a set $S$ of at least two players and a vector $t$ strictly positive on $S$, zero elsewhere, with the following property. For every sufficiently small *fixed* $\kappa>0$, the physical independent quitting odds $\kappa t_j$ can all be made optimal at one date against a single vector of continuation rewards $w$. For all players both that vector and the resulting before-date vector are individually rational at their actual $m_i$, and both approach $m$ at rate $O(\kappa)$. Every mixing actor has $m_i=0$ and a strictly positive continuation reward after joint waiting. These are algebraic one-date continuation rewards; whether a physical continuation actually delivers them requires a separate proof.

## The semimonotone branch

Here semimonotonicity means that for each nonzero $t\ge0$ some $i$ with $t_i>0$ has $(At)_i\ge0$. This property passes to each principal submatrix $B$ by zero extension. For any such $B$ write $F(x)=Bx^+-x^-$ with componentwise positive and negative parts. If $F$ has a nonzero zero, its complementary variables $z=x^+$, $w=x^-$ obey $w=Bz$, $z\perp w$, with $z\ne0$. Divide by the sum of $z$ and set $z_0=0$. This solves the normalized problem of Ashkenazi-Golan, Krasikov, Rainer and Solan at every offset $q$.

Otherwise $F$ is positively homogeneous with $\|F(x)\|\ge c_B\|x\|$ for some $c_B>0$. At strictly positive offset $h$, any solution $w=h+Bz\ge0,\ z\ge0,\ z\perp w$ with $z\ne0$ would have $(Bz)_i=-h_i<0$ on its entire positive support, contradicting semimonotonicity. Thus $F^{-1}(-h)=\{-h\}$; on a neighborhood of that point $F(x)=x$. Its Brouwer degree at $-h$ on a sufficiently large ball is $+1$. The norm bound makes the degree the same at any target $-q$, by enlarging the ball to contain the target segment inside the coercive boundary. Hence the unnormalized complementarity problem has a solution at every offset. Normalize by $1+\sum z_i$, assigning its reciprocal to $z_0$, to solve the paper's problem. This verifies its normalized-Q condition for the complete matrix and each principal matrix, including singletons and the non-$R_0$ cases.

There is also a direct finite-game proof with no degree calculation. On the simplex indexed by $\{0\}\cup J$, give action zero cost zero and ordinary action $i$ cost $z_0q_i+(Bz_J)_i$ against $z$. Take a symmetric mixed equilibrium of this one-stage cost game by Kakutani's theorem on the minimizing face. Its common minimum is at most zero. If $z_0>0$ it equals zero because action zero is in the support. If $z_0=0$, semimonotonicity supplies an active ordinary action of nonnegative cost, again forcing the minimum to be zero. The costs of all ordinary actions now form the required nonnegative complementary vector.

The cited Theorem 5.2 applies to exactly the singleton matrix $A$, with its given sign, after the zero own-solo normalization. Its conclusion is a continuous sequentially 0-perfect absorption path. The normalized problem is equation (14) with $w=z_0q+\sum z_i A_i$, where $A_i$ denotes column $i$. [Ashkenazi-Golan, Krasikov, Rainer and Solan, Definition 5.1 and Theorem 5.2](https://arxiv.org/pdf/2012.04369#page=19) · [Theorem 5.4 in the published article](https://doi.org/10.1007/s10107-022-01807-6)

## What the true minmax forces in the other branch

Suppose $t\ge0$ has $(At)_i<0$ for every $i\in S=\operatorname{supp}(t)$, and fix such an $i$. At least one other actor is in $S$, since $A_{ii}=0$. Give the rivals stationary independent odds $\kappa t_j$. Let $R_i$ be the probability that no rival attempts in one period and $H_i=1-R_i>0$. Write $Q_i$ for the payoff of quitting now and $V_i$ for the expected rival-exit reward when never quitting. For these particular rivals, the best possible expected terminal reward is $\max(Q_i,V_i)$. Indeed, waiting one date when the subsequent bound is $b$ pays $H_iV_i+R_i b$. Taking $b=\max(Q_i,V_i)$ bounds every stopping policy by finite iteration and the geometric tail. Choosing quit now or perpetual waiting attains the respective values. The same number bounds the limit of the finite-horizon best rewards: the expected duration before even the *rivals* attempt is $1/H_i$, so the normalized difference between terminal and physical rewards tends to zero uniformly over behavioral deviations, for this fixed $\kappa$. The physical upper minmax is therefore at most $\max(Q_i,V_i)$.

As $\kappa\downarrow0$, the conditional chance that the rival exit involves multiple actors vanishes and
$$
 V_i\longrightarrow (At)_i\bigg/\sum_{j\ne i}t_j<0.
$$
Thus $Q_i\ge m_i\ge0$ for every sufficiently small $\kappa$. Because $Q_i\to0$, these active players all have $m_i=0$. Expanding the physical immediate-quit payoff gives $Q_i=\kappa\sum_{j\ne i}t_jr_i(\{i,j\})+O(\kappa^2)$. Consequently $\sum_{j\ne i}t_jr_i(\{i,j\})\ge0$ and
$$
 (Dt)_i\ge -(At)_i>0\quad(i\in S).
$$
This strengthens the pure-pair implication $A_{ij}<0\Rightarrow r_i(\{i,j\})\ge0$, which follows on taking $j$ to quit certainly. The stationary comparison holds separately for each player's true minmax and requires no shared randomness among rivals.

## Exact one-date incentives, including outsiders

For a nonempty $T\subseteq I\setminus\{i\}$ put $d_i(T)=r_i(T\cup\{i\})-r_i(T)$, and set $x_j=\kappa t_j,\ x_T=\prod_{j\in T}x_j$. The probability that the rival quit set equals $T$ is $R_i x_T$, including $x_\varnothing=1$. With post-wait vector $w$, the payoff advantage of quitting over waiting is precisely
$$
 R_i\left[\sum_{\varnothing\ne T\subseteq S\setminus\{i\}}x_Td_i(T)-w_i\right].
$$
For every active actor set $w_i$ equal to the sum. Then $w_i=\kappa (Dt)_i+O(\kappa^2)>0$ and the before payoff $Q_i$ is at least $m_i$ as proved above. For each inactive actor set $w_i=m_i+K\kappa$. Since the displayed sum is $O(\kappa)$, choosing $K$ large makes waiting a best response. Its expected before payoff is $R_i w_i+\sum_{T\ne\varnothing}R_i x_T r_i(T)$, which is also at least $m_i$ for a sufficiently large common $K$, because $1-R_i=O(\kappa)$ and the prizes and minmaxs are bounded. All estimates are simultaneous by finiteness. No sign or degree condition on higher-coalition receipts is needed. In particular an exclusion argument demanding some negative mixing continuation at *every* support and every positive finite odds vector necessarily leaves a singleton table admitting the diffuse path of the first branch.

## Exact affordability obstruction

Four players have singleton columns
$$
 A_1=A_4=(0,1,-1,0),\qquad A_2=A_3=(1,0,0,-1).
$$
Every multiple-quit coalition pays the zero vector. Take the continuing stage reward $(1,0,-1,0)$. The physical stage sum is always zero and every upper minmax is zero: immediate quit guarantees zero to the quitter, and two opponents quitting immediately impose zero forever on the target player. These assertions concern uniform values; a bounded single-stage timing convention does not affect them.

Every feasible individually rational long-run payoff vector must therefore be zero. Let $H(v)=v_1+v_2$. Every singleton has $H=1$, every multiple-quit coalition has $H=0$, and $H(0)=0$. A continuous absorption path absorbs only at singleton outcomes; its initial expected payoff must satisfy $H=1$ and cannot be individually rational. At any date with independent finite odds, some positive, the probability of exactly one quitter is strictly positive. With an affordable individually rational continuation (necessarily zero) the before-date payoff therefore has $H>0$, whereas any affordable individually rational before-date payoff is again zero. This excludes **all** finite-odds atoms with some absorption and simultaneous affordability of both vectors, not just a specified support. In particular no choice of the inactive coordinates or of a different support solves the affordability constraint. Nonetheless the second branch of the theorem applies on $S=\{3,4\}$, since their singletons harm one another and both pair increments are one. The game itself has a uniform Nash equilibrium, for example all four players quitting certainly. Any unilateral deviation still faces several certain quitters. This boundary distinguishes exclusion of all formally nonnegative continuations from exclusion of actually attainable ones.


An independent reader reconstructed the normalized-Q argument, the stationary minmax bound, both incentive comparisons, and the affordability witness. The radial extension on a minimal offending support is in [the companion proof](minimal-hostility-radial-audit.md).
