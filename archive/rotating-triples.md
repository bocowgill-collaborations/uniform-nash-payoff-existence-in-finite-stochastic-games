# A rotating equilibrium for a four-player family with large joining gains

Use players $0,1,2,3$ modulo 4, with opposite players partners, and the singleton matrix of [the required-atom theorem](required-atom.md). The live payoff is $-1$. A nonquitter facing two or more quitters earns zero. A player joining a sole rival earns half the payoff it would get by staying out: $2$ against its partner and $-1/2$ against a nonpartner. A player joining opposite rivals earns $-1/10$. When outsiders join the adjacent rivals $\{j,j+1\}$, the payoff is $\alpha$ for $j+2$ and $-L$ for $j+3$, where this definition applies to the joining action against *exactly* those two rivals. All four receive $-L$ when all four quit. This specifies all outcomes, coordinate by coordinate.

**Theorem.** For every $\alpha\ge2$ and $L\ge10\alpha$ there is an exact terminal Nash equilibrium with period four and three active players per phase. That one profile witnesses the corresponding FC payoff at all precisions by changing the horizon threshold.

Write the first phase's quitting odds as $(a,b,c,0)$ and rotate them to $(b,c,0,a)$ at the next phase. If the current four values are $(Q_0,Q_1,Q_2,V_3)$, the next values required by rotation are $(Q_1,Q_2,V_3,Q_0)$. A player of odds $x$ stops with probability $x/(1+x)$. Against rivals, the probability of a particular quit set $T$ equals the product of their odds in $T$ divided by the product of one plus each rival's odds. Computing the active players' payoffs from certain quitting gives
$$
 Q_0=\frac{-b/2+2c-Lbc}{(1+b)(1+c)},\quad
 Q_1=-h=-\frac{(a+c)/2+ac/10}{(1+a)(1+c)},\quad
 Q_2=\frac{2a-b/2+\alpha ab}{(1+a)(1+b)} .
$$
The passive player's continuing payoff is
$$
 V_3=\frac{4b-a-c+Q_0}{D},\qquad D=(1+a)(1+b)(1+c).
$$
Comparing quitting to continuing for the three active players and multiplying by the reciprocal probability that all their rivals continue gives the required next values, respectively
$$
 Q_1=b/2-2c-Lbc,\qquad Q_2=(a+c)/2-ac/10,\qquad
 V_3=-2a+b/2+\alpha ab.
$$

Put $d=\alpha b\in[1,4]$, $s=b/(1+b)$ and restrict $2\le a\le12$. The first equation uniquely defines $c=(b/2+h)/(2+Lb)$ in $(0,1/8)$. The right side is positive and less than $1/8$ there since $b\le2,\ h<1/2,\ Lb\ge10$, and it decreases in $c$ since $h_c=(1/2-2a/5)/[(1+a)(1+c)^2]<0$. Implicit differentiation yields $0<c_a\le1/[4(1+a)^2]$. The second equation reduces to
$$
 K(a,d)=3-a+2(\alpha-2)s-s/a-k(a)c=0,\qquad
 k(a)=1/a+4/5-a/5 .
$$
At $a=2$ this is positive since $s\le2/3$ and $k(2)=9/10$. At $a=12$ it is negative since $2(\alpha-2)s<8$ and $|k|\le2$ throughout. Its partial derivative in $a$ is at most $-1+1/6+(9/20)/8+2/36<0$. The unique roots $a(d),c(d)$ are continuous. By the first equation the numerator of $Q_0$ is $-b+4c-h$, giving $Q_0>-1$; its defining expectation also gives $Q_0\le4$. Hence $-1\le V_3\le4$ by its continuation formula. The third equation asks for $V_3=(d-2)a+b/2$. At $d=1$ its right side is below $-1$; at $d=4$ it exceeds 4. The intermediate value theorem supplies a single triple of odds satisfying all three active equations.

For the passive player the threshold above which it prefers to wait is
$$
 f_3=(a+c)/2-2b+\alpha bc-Lab-ac/10-Labc .
$$
Using $d\le4,\ Lb\ge10$ and $c<1/8$ gives $f_3\le a/2+9/16-10a<-1<Q_0$. Thus its prescribed action is strictly optimal. These one-step equations give a bounded value supermartingale against any unilateral strategy, equalities on the prescribed actions. Every deviator faces a rival with the $a$-odds in three out of each four successive phases. The chance of surviving such a block is at most $(1+a)^{-3}\le1/27$, uniformly over the deviation, even one changing with the horizon. Optional sampling or geometric iteration gives terminal optimality and a uniform finite bound on expected time to absorption. With bounded rewards the difference between expected terminal and $N$-stage mean rewards is $O(1/N)$ uniformly. This gives the claim from the live state; the absorbing states have their fixed payoffs. ∎

**Why this family was tested.** On a phase where just $i,j$ mix, with $i$ facing rival $j$, its value is $p_j A_{ij}/2$ and its required continuation is $-A_{ij}p_j/[2(1-p_j)]$. Comparing this continuation to the payoff of the next two-player atom shows that overlapping successive pairs must switch between partner and nonpartner edges. Large $\alpha,L$ can also prevent a cyclic calendar of disjoint nonpartner pairs. These restrictions on two-player phases leave the three-player phases in the theorem available. The family, including $(2,20)$ and $(8,10000)$, is retired as a candidate counterexample.

**A separate failed selection principle.** In the simpler two-player table with singleton columns $(0,1),(1,0)$ and joint payoff $(-1,-1)$, vary the one-shot continuation along $w=(t,-1-t)$, $-2\le t\le1$. At the left endpoint the unique Nash payoff is $(0,1)$, at the right it is $(1,0)$. For $t\le-1/2$, if player 2 has zero quitting probability, player 1 strictly prefers to quit, giving player 2 payoff 1. Otherwise player 2's Nash payoff is the payoff from quitting, hence at most 0. On $t\ge-1/2$ the symmetric gap holds for player 1's payoff. At the midpoint no equilibrium can give both players more than $1/2$: if both mix with positive quitting probabilities their payoffs are nonpositive, while a sole positive quitter earns zero. Compactness of the one-stage Nash graph makes the gaps persist, with slack, for all sufficiently small ordinary Nash regrets. Thus choosing a continuous approximate-payoff branch throughout the segment fails even in a game that has uniform equilibria. Simon's published sufficient topological question for all-normal games does not assert such a continuous selection. [Simon (2012)](https://doi.org/10.1287/moor.1110.0524)
