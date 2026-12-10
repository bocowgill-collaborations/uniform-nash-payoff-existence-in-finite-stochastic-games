# Atom transitions in Simon’s four-player game

The [periodic equilibrium proof](simon-periodic-proof.md) settles this example. The analysis below records the restrictions that led to its construction.

On a fully absorbing equilibrium limit path with at most three active players per atom, the inactive player at a triple has value above 20. This excludes forward rotations of triples both directly and across a single singleton atom. A positive-survival run of singleton atoms entered from a triple cannot exit into an atom that drops the singleton quitter. These are necessary conditions for a path. They leave open whether such a path exists.

Players are indexed modulo four. Write $T_i=\{i,i+1,i+2\}$, ordered from lead to middle to last. Consecutive atoms here have a shared endpoint in the absorption clock. The game and the compactness facts concerning limits of root approximate Nash profiles are set out in [Simon’s game](https://doi.org/10.1287/moor.1110.0524) and the local notes [simon-limit.md](simon-limit.md) and [simon-absorption.md](simon-absorption.md).

## Payoffs at a decision node

Let $p_i$ be the conditional quit probabilities at an atom and $u_i=p_i/(1-p_i)$. Write $v_i,w_i$ for the pre- and post-values. There are no sure quitters. Immediate quitting gives

$$
 Q_i=1-2p_{i+1}
    +98(1-p_{i+1})[1-(1-p_{i-1})(1-p_{i+2})].
 \tag{1}
$$

Every player has $v_i\ge Q_i$, with equality when $p_i>0$. Continuing is always in the support, so

$$
 v_i=100p_{i+2}
       +\left(\prod_{j\ne i}(1-p_j)\right)w_i
       \ \ge\ 100p_{i+2}.
 \tag{2}
$$

At every physical node of positive survival, $\sum_i v_i\ge100$. In an approximating profile each player can continue forever. On the same sample of planned dates, this gives her 100 whenever her opposite partner belongs to the actual first stopping group, irrespective of her own planned date. Summing the four guarantees gives at least 100 times the conditional probability of absorption. Along the approximate profiles the conditional regret tends to zero at nodes of survival bounded away from zero, as does the conditional probability of perpetual continuation.

Rotate a given triple to $T_0$, with odds $a,b,c>0$ in that order. Write $D=b+c+101bc$. Its three active post-values are

$$
 w_0=1-D,\qquad
 w_1=1+(99-c)a-c,\qquad
 w_2=1+99b-(1+b)a.
 \tag{3}
$$

In particular $D\le1,\ c\le1$, and $w_1\le100$ gives $a\le(99+c)/(99-c)\le50/49$. At the next node $w_0<1$, so an atom starts immediately and (1) forces player 1 to be active. We also use the exclusion of opposite-pair-only atoms proved in [simon-absorption.md](simon-absorption.md).

## A bound involving the last quitter of a triple

Let $p$ denote the hazards at the next atom after $T_0$. Equations (1) and (3) give

$$
 2p_1\ge D,\qquad
 w_2\ge1+98p_1-100p_3.
$$

The second inequality follows by retaining the predecessor term in (1) and using $2+98p_1\le100$. Thus

$$
 100p_3\ \ge\ 49c(1+101b)-50b+(1+b)a.
 \tag{4}
$$

If player 3 is absent at the next atom, then

$$
 c\le \frac{50b}{49(1+101b)}<\frac{50}{4949}.
 \tag{5}
$$

This covers either possible adjacent pair, the singleton 1, and another $T_0$. If the next pair is $\{0,1\}$, player 1 receives $1+98p_0>1$, forcing $a>c/(99-c)$. For the pair $\{1,2\}$ her payoff is $1-2p_2<1$, reversing that strict inequality.

## The inactive player at a triple has value at least one

Suppose the inactive player 3 at $T_0$ has pre-value below one. Let $x,y,z$ be the lead, middle and last hazards. Equation (2) gives $y<1/100$. We have $z\le1/2$ by $c\le1$. The three active quit payoffs, in lead-to-last order, are bounded above by

$$
 1+98z,\quad 1+98x,\quad 1+98(x+y).
$$

Since the four pre-values sum to at least 100,

$$
 100<4+49+196x+98/100,\qquad x>23/100.
 \tag{6}
$$

At this $T_0$, the middle odds satisfy $b<1/99$, and the lead odds satisfy $a\ge x>23/100$. Formula (3) gives $w_2<2$, $w_1>22$, and $w_0<1$. The next atom must contain player 1.

If it omits player 3, then $w_1=Q_1\le1+98p_0$ while $w_2\ge Q_2\ge1+98p_0$, a contradiction. It must therefore contain both 1 and 3. By the partial-support hypothesis and the opposite-pair exclusion, it is either $T_1$ or $T_3$.

* At $T_1$, let $x',y',z'$ be the lead, middle and last hazards. Its inactive player 0 has pre-value $w_0<1$, so $x'>23/100$ by (6). Its middle player 2 obtains $w_2=1-2z'+98(1-z')x'$. As $z'\le1/2$ and $w_2<2$, this gives $x'<2/49$.
* At $T_3=\{3,0,1\}$, the middle player 0 has $Q_0=w_0<1$, so (1) gives $49p_3<u_1$. The last odds $u_1\le1$, and hence $p_3<1/49$. Player 2 must fund her partner’s quit probability, so $100p_0\le w_2<2$. The active last player 1 obtains $w_1=1+98(p_3+p_0-p_3p_0)<5$.

Both continuations yield a contradiction. Thus a triple includes every player whose pre-value is below one.

After $T_i$, player $i$ has post-value below one. The next atom must contain $i+1$, and a triple must retain $i$. Consequently the entire list of possible supports is $T_i,T_{i-1},\{i,i+1\},\{i+1,i+2\},\{i+1\}$. In particular consecutive triples cannot rotate forward. After the adjacent pair $\{i,i+1\}$ the same argument applies, and the post-value $1+99u_i>1$ for player $i+1$ excludes the pair $\{i+1,i+2\}$ and the singleton $i+1$. An adjacent pair can go only to itself or to one of its two containing triples.

## The inactive player's value exceeds 20

Consider any $T_0$. If its next atom omits player 3, the preceding comparison gives $w_1\le w_2$. Otherwise it is $T_3$, where $p_3<1/49$ and $100p_0\le w_2$ give $w_1\le3+98w_2/100$. Since $w_2\le100$, the latter upper bound covers both cases. Consequently

$$
 98a\le w_1\le3+\tfrac{98}{100}(1+99b),\qquad
 a<b+\tfrac1{24},\qquad x<y+\tfrac1{24}.
$$

The last inequality uses $x=a/(1+a)$ and $y=b/(1+b)$. Put $h=v_3$. By (2) $100y\le h$, and the welfare and active-payoff bounds give

$$
 100\le h+3+98z+98y+196x .
$$

If $b\le1/14$, then $y\le1/15,\ x<19/187,\ z\le1/2$, so $3+98z+98y+196x<80$. If $b\ge1/14$, then $D\le1$ gives $c\le13/115$ and $z\le13/128$. Thus

$$
 100<\tfrac{394}{100}h+3+98\tfrac{13}{128}+\tfrac{196}{24}.
$$

The right side at $h=20$ is strictly below 100. Both cases give $h>20$. In particular a backward transition requires that the preceding middle odds exceed $19/99$, since its last post-value becomes the next inactive pre-value and is at most $1+99b$.

## Three consecutive backward rotations are impossible

At a backward arrival $T_{i+1}\to T_i$, the new middle player's pre-value is the old lead's post-value, strictly below one. Writing $a,b,c$ for the new odds and $x,y,z$ for the corresponding hazards, (1) yields

$$
 c>49x,\qquad a<\frac{c}{49-c},\qquad x<\frac1{49}.
$$

Suppose this triple rotates backward again. At the next triple the last player's pre-value is the preceding middle player's post-value. If $x',y'$ are the incoming lead and middle hazards, this gives

$$
 98(x'+y'-x'y')=(99-c)a-c
 <\frac{50c}{49-c},\qquad y'<\frac{25}{2352}<\frac{11}{1000}.
$$

If a third consecutive backward rotation follows, its inactive player's pre-value equals the previous last player's post-value. This is at most $1+99y'/(1-y')<2.11$. The preceding bounds also apply at this third arrival. Its middle pre-value is below one, its lead hazard is below $1/49$, its middle hazard is below $11/1000$, and its last hazard is at most one half. The lead player's quit payoff is at most 50. The last player's is at most $1+98(1/49+11/1000)<4.1$. The four values sum to less than 58, contradicting the payoff floor of 100.

## Singleton runs entered from a triple

If the first atom after $T_0$ is a singleton, its quitter is player 1. At that atom $w_1=1$, hence $a=c/(99-c)$ by (3). The singleton hazard $p$ satisfies

$$
 \frac{D}{2}\le p\le\frac{99b-(1+b)a}{98},
$$

by (1) for players 0 and 2. In particular (5) bounds $c$, and $a<0.000104$. Set $U=1-D$, $V=1+99b-(1+b)a$. We have $V>1$ since $a=c/(99-c)\le(50/49)b/98$ and $b\le1$. Thus $V>U$.

Consider a consecutive run of player-1 singleton atoms, starting with this one. If its survival factor is $R>0$, iteration of (2) gives the values at its end,

$$
 v_1=1,\qquad v_0=U/R,\qquad v_2=V/R,\qquad
 v_3=[w_3-100(1-R)]/R.
 \tag{7}
$$

The formulas also hold at a positive-survival accumulation endpoint by continuity. Suppose a nonsingleton atom starts there. If it omits 1, then $Q_1\le v_1=1$ requires

$$
 u_2\ge49[1-(1-p_0)(1-p_3)].
 \tag{8}
$$

Player 2 must be active, since otherwise (8) forces the atom to be empty. Her payoff $v_2>1$ with her predecessor 1 absent requires $p_0>0$. The opposite pair $\{0,2\}$ alone is excluded, so the atom is $T_2=\{2,3,0\}$. Now $v_0=Q_0\ge1+98p_2$, whereas $v_2=Q_2\le1+98p_0$. Equation (7) gives $v_2>v_0$, hence $p_0>p_2$. Equation (8) implies $49p_2<u_2$, or $p_2>48/49$. The lead odds bound $u_2\le50/49$ at $T_2$ gives $p_2\le50/99$, a contradiction. The same reasoning excludes a singleton exit by a different player, since omission of 1 forces both 0 and 2 to be active.

A nonsingleton exit retaining 1 cannot be an adjacent pair, since $\{0,1\}$ would give active player 1 more than one and $\{1,2\}$ would give her less than one. A triple must contain successor 2 to balance a positive predecessor or partner hazard in (1). The possible exits are therefore $T_0$, with $u_2=49p_0$, or $T_1$, with $u_2=49p_3$. A singleton run between two triples changes the endpoint values, so the direct forward-rotation exclusion requires consecutive triple atoms.

At an exit into $T_1$, player 0 is inactive, so $U/R>20$. As $V/R\le100$, this gives $R<U/20\le1/20$ and $V<5U\le5$. The earlier bounds $a\le (50/49)b/98$ and $b\le1$ imply $V>1+98b$. Hence $b<2/49$, and the first singleton's hazard satisfies $p\le99b/98<1/20$. One singleton cannot reduce survival from one to below $1/20$. A forward transition across a single singleton is therefore impossible.

The exit analysis requires an atom at the endpoint of the run. Departures through nonatomic absorption or through an accumulation of other supports remain open here.

## Repeated mixing by one player while her partner waits

Consider consecutive partial atoms at which player 1 is active and player 3 waits. Their supports may vary among $T_0,\{0,1\},\{1,2\},\{1\}$. Put $x=p_0,\ z=p_2,\ a=u_0,\ c=u_2$ at the first atom and use primes for hazards at the second. The post-value of player 1 at the first equals her quit payoff at the second. Hence

$$
 98(1-z')x'-2z'=99a-(1+a)c.
$$

For $B=x-z/49$, substituting $x=a/(1+a)$, $z=c/(1+c)$ gives the exact difference

$$
 98(B'-B)=a(1-c)+98ax+\frac{c(1-c)}{1+c}+98x'z'.
$$

Here $c\le1$ by (3) at a triple and by nonnegativity of player 1's post-value at the pair $\{1,2\}$. In the other two cases $c=0$. Thus $B$ is nondecreasing and increases strictly if $x>0$. At $T_0$ directly after a singleton-1 run, $u_2=49p_0$ gives $B=xz>0$. Another singleton-1 atom has $B=0$. It cannot be reached through a finite chain that keeps 1 active and 3 absent throughout.
