# Three values equal to one in Simon's game

The [periodic equilibrium proof](simon-periodic-proof.md) settles this example. The analysis below records the restrictions that led to its construction.

Number players cyclically from 0 to 3. A player who continues earns 100 when the opposite player quits and 0 otherwise. A quitter earns −1 if the successor quits, 99 if the successor continues and another player quits, and 1 if quitting alone. Never quitting earns 0. [Simon](https://doi.org/10.1287/moor.1110.0524)

**Conditional theorem.** Suppose an equilibrium absorption path has no four-player atoms. Suppose that at every three-player atom with support $T_j=\{j,j+1,j+2\}$ the pre-atom values satisfy
$$
V_j\le 2,\quad V_{j+1}<18,\quad V_{j+2}>V_j,\quad V_{j+3}>31.8.
$$
Then no physical cut before total absorption has values $(1,1,1,H)$ for $H>1$, up to cyclic rotation. The three-player atoms are locally finite on $[0,1)$. The argument also works on a suffix if the hypotheses hold throughout its future.

## Equations on physical cuts

Write $x$ for cumulative unconditional absorption mass and $E$ for the closed set of physical cuts. Each complementary gap $(x,y)$ describes a single atom with independent hazards $p_i$. Its pre- and post-values are $V=V(x)$ and $V'=V(y)$. At every physical cut $x<1$, all $V_i$ lie in $[0,100]$. Each hazard is strictly less than one, so each player continues with positive probability. Consequently
$$
 V_i=100p_{i+2}+\prod_{k\ne i}(1-p_k)V'_i,\qquad
 V_i\ge Q_i=1-2p_{i+1}
 +98(1-p_{i+1})\bigl[1-(1-p_{i-1})(1-p_{i+2})\bigr],
$$
with equality in the second relation when $p_i>0$. A value below 1 forces an outgoing atom at that cut. At cuts without an outgoing atom the values are at least 1. On the nonatomic part use the time $t=-\log(1-x)$. Almost everywhere there are singleton rates $z_i\ge0$ with $\sum z_i=1$, $z_i(V_i-1)=0$, and
$$
 \dot V_i=(1-z_i)V_i-100z_{i+2}.
$$
The tail $(1-x)V_i(x)$ has a locally Lipschitz interpolation across gaps, obtained by distributing each atom uniformly on its gap. Hence differences between physical cut values are obtained by integrating derivatives on $E$ and summing the actual gap increments. On a compact interval before absorption, the hazards at any sequence of distinct atoms tend to zero as their lengths tend to zero. These properties and the absence of sure stoppers are the absorption-path inputs. [Limit-path details](simon-limit.md)

**Opposite deficits.** It is impossible that $V_i,V_{i+2}\le1$ with at least one strict inequality. An outgoing atom would be necessary. Put $u_k=p_k/(1-p_k)$. Applying $Q_i,Q_{i+2}\le1$ gives $u_{i+1}\ge49p_{i-1}$ and $u_{i-1}\ge49p_{i+1}$, one strictly. Both probabilities are positive. Applying the inequality for the smaller probability shows it is at least $48/49$. Thus two active opposite players have odds greater than one. For an active player the two atom equations give
$$
 V'_j=1+99u_{j-1}-(1+u_{j-1})
       (u_{j+1}+u_{j+2}+101u_{j+1}u_{j+2}).
$$
If $a,c>1$ are opposite active odds and $b,d\ge0$ are the other cyclic odds, the two opposite post-values sum to at most
$$
 2-a-c+d(99-c-101a)+b(99-a-101c)<0,
$$
contradicting nonnegativity. In particular there are no atoms supported on just an opposite pair. Their two active post-values would be $1-u_{i+2}$ and $1-u_i$, both strictly below 1. At an adjacent-pair atom the leading quitter has pre-value $1-2p_{j+1}<1$. At a triple atom the last quitter has $Q_{j+2}=1+98(p_j+p_{j+1}-p_jp_{j+1})>1$.

## The right side of a cut with values $(1,1,1,H)$

Suppose those values are reached at $x_*<1$. There is no outgoing atom there. At a singleton $j$, the successor and the opposite player both require a pre-value at least $1+98p_j>1$. An adjacent pair needs a value below 1. Opposite pairs have been excluded. A triple missing a low player violates the inactive bound, and the triple missing player 3 violates $V_2>1$. Thus there are physical cuts arbitrarily close on the right. In a right neighborhood, player 3 has no hazard or nonatomic rate. Indeed $V_3$ stays bounded away from 1, and $Q_3\to1$ uniformly over sufficiently nearby atoms, all of which are small. The nonatomic support condition gives the same conclusion on $E$.

We prove that a right interval of positive mass consists entirely of singleton quits by player 1. Suppose instead that every such interval contains quits by 0 or 2 of positive mass. Write $M(x)$ for the unconditional mass since $x_*$ of coalitions containing 0 or 2. At an atom write $(a,b,c)=(p_0,p_1,p_2)$, and put $U=V_1-1$, $W=V_2-1$. Since $V_1^-=(1-a)(1-c)V_1^+$ and $\dot V_1=(1-z_1)V_1\ge0$ on $E$, $V_1$ is nondecreasing on physical cuts and $V_1\ge1$. Across an atom starting at $\ell$, its increase is $(a+c-ac)V_1^+\ge(1-\ell)(a+c-ac)$, the increment of $M$. On $E$, $dV_1/dx=V_1(z_0+z_2)/(1-x)\ge dM/dx$. It follows that $U(x)\ge M(x)>0$ at all subsequent nearby cuts, and $z_1=0$ almost everywhere to the right. Also $W\ge0$ on every such cut, since $Q_2=1+98(a+b-ab)$ at atoms.

The tail rewards of 0 and 2 were equal at $x_*$. The only events contributing to their difference up to $x$ are counted by $M(x)$, since a singleton quit by 1 pays both players 0. Hence
$$
 |V_2(x)-V_0(x)|\le\frac{101M(x)}{1-x}.
$$
In particular at cuts where $V_0<1$, $0\le W/U\le K$, with $K=101/(1-\bar x)$ on a fixed local interval ending at $\bar x<1$.

Atoms with $b>0$ must occur arbitrarily close to $x_*$. Otherwise on an initial interval with physical endpoints, only players 0 and 2 contribute mass. Across its atoms $V_2^-=100a+(1-a)V_2^+\ge V_2^+$, and on $E$ one has $\dot V_2=z_0(V_2-100)\le0$. Since $V_2(x_*)=1$ and $V_2\ge1$, it is identically 1, forcing $a=z_0=0$. Now only player 2 can quit. The same monotonicity gives $V_0\le1$, while $V_0\ge Q_0\ge1$ at atoms and $V_0\ge1$ at nonatomic cuts. Thus $V_0=1$ throughout and $c=z_2=0$, contrary to positive interval mass.

At any atom with $b>0$, active player 1 gives $U=-2c+98(1-c)a>0$, so $a>0$. Active player 0 then gives
$$
 V_0^+-1=-\frac{b+c+99bc}{(1-b)(1-c)}<0.
$$
Its post-cut must start another atom. Since $V_0\ge1-2b$, this next atom also has $b>0$ and hence $a>0$. For every fixed $m$, there are chains of $m$ such consecutive atoms wholly inside any given right neighborhood. Indeed take starting atoms tending to $x_*$. Their post-cuts also tend to $x_*$, because distinct gaps have lengths tending to zero and no gap starts at $x_*$. Iterating this observation any fixed number of times proves the claim. Dropping the first atom ensures $V_0<1$ at every start.

Set $\lambda=99/98$, $d=(1-a)(1-b)$. For the successive pre- and post-cut values on a chain, $a\ge U/98$ and $U'\ge U+a\ge\lambda U$. The quitting inequality for player 2 gives $W\ge98(a+b-ab)$. The continuation equation gives
$$
 dW'=W-99a+b-ab\le\lambda W-100a
       \le\lambda W-(100/98)U.
$$
Since $W'\ge0$, division yields
$$
 \frac{W'}{U'}\le\frac{W/U-100/99}{d}.
$$
Shrink the neighborhood until $K(1-d)<1/4$ at all its atoms. For any initial ratio in $[0,K]$, the next ratio is smaller by at least $1/2$. The bounded, nonnegative ratio cannot obey this inequality for arbitrarily many steps. This contradiction proves the asserted initial interval of pure player-1 absorption.

## Extending the pure interval

On any such prefix set $s=(1-x)/(1-x_*)$. The reward-tail formula gives at every physical cut
$$
 V=(A,1,A,B),\qquad A=1/s,\qquad B=100+(H-100)/s.
$$
When $A>1,\ B>1$, the only possible outgoing atom is singleton 1. Adjacent pairs require a strict deficit, and opposite pairs and full atoms are excluded. Triples $T_0,T_2$ contradict the strict last-versus-lead bound. Triple $T_1$ would require $A>31.8$ for inactive player 0 and $A<18$ for middle player 2. Triple $T_3$ would need $V_1>1$ for its last quitter. A singleton requires its own pre-value to equal 1. If there is no outgoing atom, $V_0,V_2,V_3$ stay strictly above 1 locally. Small atoms and the nonatomic support condition therefore permit only player 1 to quit immediately to the right.

A jump to $B<1$ is impossible by the opposite deficit result applied to $V_1=1,V_3=B$. This check applies at the post-cut itself, including when a large singleton jump crosses $B=1$ inside its gap. Nor can a viable path reach $A>1,B=1$. The same exclusions of pairs and triples apply. Neither singleton 1 nor singleton 3 can start there, since the opposite player would require a value strictly above 1. Thus there would be physical cuts arbitrarily near on the right and only players 1 and 3 could be active locally. At every nearby atom $V_1\ge1+98p_3,\ V_3\ge1+98p_1$. Yet $V_1^-=100p_3+(1-p_3)V_1^+\ge V_1^+$, and $\dot V_1=z_3(V_1-100)\le0$ on $E$, with identical conclusions upon exchanging 1 and 3. Both values must be identically 1. This forces $p_1=p_3=0$ at atoms and $z_1=z_3=0$ almost everywhere on $E$, contradicting positive interval mass.

Take the supremum of physical cuts up to which all absorption since $x_*$ is by singleton 1. The initial-interval result makes it strictly greater than $x_*$. Since $A\le100$, relative survival is at least $1/100$ at every such cut, so the supremum is below 1. Closedness of $E$ and continuity of cumulative reward tails on cuts show that the supremum is itself a pure-prefix endpoint. There $A>1$. The preceding exclusions require $B>1$, in which case a singleton jump or a positive interval with only player 1 extends the prefix. This contradiction excludes the proposed cut.

## Accumulation of triple atoms

If infinitely many triple starts accumulate at $x<1$, pass to a subsequence with common support. Their hazards tend to zero, so all three active pre-values converge to 1. The inactive value at the limit is at least 31.8. The limit is a physical cut, since $E$ is closed, and the reward tails are continuous there. A cyclic rotation gives the excluded configuration. This includes accumulation from the left at a cut with an outgoing atom. The proof leaves open accumulation at total absorption and permits accumulating singleton atoms. It gives local finiteness only for the triple atoms.

## Independent check for consecutive atoms with one triple support

There also exist an integer $m$ and a radius $\delta>0$ such that a string of $m$ consecutive $T_0$ atoms cannot have all hazards at most $\delta$, without the global triple inequalities. To see this, equate the post-value vector of the three active players in one atom to their pre-value vector at the next. For their successive hazard vectors $h,h'$, the linearization is $Bh'=Dh+O(\|h\|^2+\|h'\|^2)$, where
$$
B=\begin{pmatrix}0&-2&98\\98&0&-2\\98&98&0\end{pmatrix},\qquad
D=\begin{pmatrix}0&-1&-1\\99&0&-1\\-1&99&0\end{pmatrix}.
$$
Both matrices are invertible. For sufficiently small hazards this gives comparability of consecutive norms, first absorbing the quadratic error on each side. If arbitrarily long strings existed with maximum hazard tending to zero, divide each by the norm of its midpoint hazard. On each fixed window the normalized vectors are bounded by comparability. A diagonal subsequence gives a nonnegative orbit of $L=B^{-1}D$ with nonzero midpoint. The cone $\bigcap_{k\ge0}L^{-k}\mathbb R^3_+$ therefore has a nonempty compact convex slice of vectors with coordinate sum 1. The map $v\mapsto Lv/\sum_i(Lv)_i$ takes the slice into itself, since $L$ is invertible. Brouwer yields a nonnegative eigenvector $(a,b,c)\ne0$ of eigenvalue $\lambda>0$.

Its equations are
$$
 (2\lambda-1)b=(98\lambda+1)c,\quad
 (98\lambda-99)a=(2\lambda-1)c,\quad
 (98\lambda+1)a+(98\lambda-99)b=0 .
$$
If $c>0$, the first two force $\lambda>99/98$, contradicting the third. If $c=0$ and $b>0$, the first forces $\lambda=1/2$; the second then gives $a=0$, contradicting the third. Finally $b=c=0$ forces $a=0$ by the third. This proves the consecutive-string bound. The local-finiteness argument above allows arbitrary intervening supports.
