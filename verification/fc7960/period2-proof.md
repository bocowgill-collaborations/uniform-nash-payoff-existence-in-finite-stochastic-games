# Two-phase exclusion for the repaired quitting table

The [repaired four-player table](../../archive/four-player-test.md#the-repaired-table-is-also-positive) with live vector $(-1,-1,-1,1)$ has a strictly positive infimum of terminal continuation regret among independent profiles of period at most two. The period may include a phase with no quitting. The table still has arbitrarily accurate all-history equilibria by the [quitting-chain construction](../../docs/uniform-subgame-perfection-quitting-chains.md#signed-binary-quitting-with-a-rival-who-can-supply-the-low-price-alone).

## Table and necessary equations

Label the players $A,B,C,D$ in the directed order $1,3,2,4$. Partners are opposite in the cycle. A solo quitter receives zero. A waiting player receives $4$ when its partner is the only quitter, $-1$ when a nonpartner is the only quitter, and $K=3600$ when at least two rivals quit. When a player joins a nonempty coalition, its payoff is its waiting payoff against that coalition plus $10$ for its predecessor in the coalition and $-30$ for each other rival in the coalition. Throughout write $k=K-3=3597$ and $l=K+2=3602$.

For a phase product $p$, write $P_i(p)=\prod_{j\ne i}(1-p_j)$ for rival survival, $B_i(p)$ for the expected waiting prize with zero counted when all rivals wait, and
$$
S_i(p)=10p_{\operatorname{pred}(i)}
       -30\!\!\sum_{j\notin\{i,\operatorname{pred}(i)\}}\!\!p_j.
$$
Immediate quitting has value $Q_i(p)=B_i(p)+S_i(p)$. If the two phase products are $p$ and $q$, write the honest terminal values as $U_i^X,U_i^Y$. At every phase every player can always wait and receive at least $-1$, including on perpetual play, so each $U_i^t\ge -1$.

The support cases below rotate the labels in the absorbing table and use only the common live bound $c_i\ge-1$, except for the all-Wait test, which uses the existence of an impatient player.

No one can quit surely at any phase. If $j$ quits surely, every player other than $j$ and its successor has zero rival survival and joining gain at most $10-30=-20$, so must wait. The successor then strictly prefers to quit, after which $j$ strictly prefers waiting, a contradiction. These comparisons hold regardless of the next phase values.

Consequently Wait always belongs to the support of each player. The one-stage comparisons give
$$
U_i^X=B_i(p)+P_i(p)U_i^Y,\qquad
U_i^Y=B_i(q)+P_i(q)U_i^X.
\tag{1}
$$
When $p_i>0$, both actions attain the same value, giving
$$
U_i^X=Q_i(p),\qquad U_i^Y=J_i(p):=\frac{S_i(p)}{P_i(p)}.
\tag{2}
$$
The reverse equations hold when $q_i>0$. For a phase at which the player always waits, its inequality is $U_i^{\mathrm{next}}\ge J_i(p)$. If a player has at least one positive rival hazard in the two phases, (1) gives
$$
U_i^X=\frac{B_i(p)+P_i(p)B_i(q)}{1-P_i(p)P_i(q)}.
\tag{3}
$$
The analog for $Y$ exchanges $p$ and $q$. We call the numerator in (3) its waiting numerator from $X$.

Every phase with at least three active players has all hazards at most $1/21$. Indeed, if $p_j=M>1/21$ is a largest hazard and $i$ is neither $j$ nor its successor, then $S_i(p)\le-20M$ and $P_i(p)\le1-M$. Such an $i$ cannot be active, since its next value would be $J_i(p)<-1$. In a phase supported on a consecutive pair $A,B$, with $A$ the predecessor of $B$, equation (2) for $A$ also gives $p_B\le1/31$.

For later use, at any phase the raw waiting contribution satisfies
$$
B_i(p)\ge 4p_{\operatorname{partner}(i)}
-p_{\operatorname{pred}(i)}-p_{\operatorname{succ}(i)}.
\tag{4}
$$
When the partner quits, the waiting player receives at least $4$. Otherwise the negative receipt is at worst $-1$ on a singleton nonpartner exit. If all rival survival probabilities in both phases are at least $r$, (3) and (4) bound either waiting numerator below by $4r$ times the partner's total hazard across the phases minus the two nonpartners' total hazards.

## Empty and singleton phases

If both phases have zero hazard, an impatient player profits by quitting. One zero phase forces $U^X=U^Y$ in (1), and the other phase would be a stationary equilibrium. Here is the stationary exclusion, also used at the end of the proof.

- A sole active player has a nonpartner successor who receives $-1$ by waiting, but can quit for at least zero. With two active partners, their stationary waiting payoff is $4$ and immediate quitting gives at most zero. With two active nonpartners, the player who gains $10$ from joining can quit for a positive payoff instead of waiting for $-1$.
- With four active players, take an actor of largest hazard and its active partner. The partner has $S_i\le-20M<0$. Its waiting payoff is positive because the solo partner contribution to $B_i/P_i$ is four times that partner's odds, and each of the two negative singleton contributions has odds at most as large. All collision contributions are nonnegative. This contradicts (2).
- With three active players, write their directed order as $D,A,B$, with $D,B$ partners, and write their odds as $d,a,b$. For $D$ the stationary waiting value is negative by (2), so $-a+4b+Kab<0$, giving $b<1/K$. For $A$, equating its waiting value and $J_A$ gives
  $$
  \frac{-d-b+K db}{d+b+db}=10d-30b-20db.
  $$
  The numerator on the left is less than $-b$, since $Kb<1$. The right side must be negative, giving $d<3b/(1-2b)<4b$. The left side is then less than $-1/6$ and the right side is greater than $-30b>-1/120$, a contradiction.

If both phases are singleton phases with different actors, (2) forces both values of the actor in phase $X$ to be zero. Equation (1) at $Y$ then requires zero raw waiting payoff at $Y$, although that player's receipt against the rival singleton is either $-1$ or $4$. If both singleton phases use the same actor, its successor again gains by quitting at a phase with positive hazard.

Suppose now that phase $X$ has only $A$ active with probability $a>0$, and phase $Y$ has at least two active players with hazards $(x,y,z,w)$ in order $A,B,C,D$. Equations (1) and (2) give $U_A^X=U_A^Y=0$ and $B_A(q)=0$. Player $B$'s waiting incentive in $X$ gives $U_B^Y\ge 10a/(1-a)$ and hence $U_B^X=-a+(1-a)U_B^Y\ge9a>0$. If $B$ is active in $Y$, its positive quote $U_B^X=J_B(q)$ requires $x>3(z+w)$.

If $A$ is absent in $Y$, so is $B$ by this inequality. Then the only support is $C,D$. The active $D$'s value at $X$ would be $10z/(1-z)$ by (2), but its actual value is $-a+(1-a)9z<9z$ by (1), a contradiction.

If $A$ is present in $Y$, its indifference gives $w=3(y+z)$. If $B$ is absent, the raw waiting payoff to $A$ in $Y$ is $z+(3K-9)z^2>0$, since $w=3z$ and there are at least two actors. If $B$ and $C$ are both present, the condition $x>3(z+w)$ implies $B_C(q)\ge4x-y-w>0$, using $w=3(y+z)$. Also $B_C(p)=4a>0$. Yet $S_C(q)=10y-30(x+w)<0$. Equations (2) and (3) contradict each other.

This leaves $Y$ with support $A,B,D$. The equations $B_A(q)=0$ and $w=3y$ give $y=4/(3l)$ and $w=4/l$. The raw waiting payoff to $D$ at $Y$ is
$$
B_D(q)=-x+4y+kxy>0,
$$
because $ky=4(K-3)/(3(K+2))>1$. Its raw waiting payoff at $X$ is $-a$, so (3) gives $U_D^X>-1$ as the denominator is at least $a$. The active $D$ has $U_D^X=-30(x+y)/[(1-x)(1-y)]$, forcing $x<1/30$. Player $B$ has
$$
q_B^*=U_B^Y=[9+kw]x-26w,\qquad
J_B(q)=\frac{10x-30w}{(1-x)(1-w)}.
$$
Here $q_B^*>0$ by the incentive at $X$. The conditions $q_B^*\ge10a/(1-a)$ and $J_B(q)=-a+(1-a)q_B^*$ give $J_B(q)\ge 9q_B^*/(10+q_B^*)$. As $q_B^*<13/30$, this exceeds $(17/20)q_B^*$. But $(1-x)(1-w)>24/25$, $w<1/900$, and $9+kw>129/10$, so
$$
J_B(q)<\frac{25}{24}(10x-30w)<\frac{17}{20}q_B^*.
$$
For the second inequality, $(17/20)(129/10)>250/24$ and $(17/20)26<750/24$. This completes the singleton exclusions.

## Two actors in each phase

For overlapping supports choose a common actor $i$, with its sole rival $j$ in $X$ having hazard $s$, and its sole rival $k$ in $Y$ having hazard $t$. The rival may be the same in both phases. Write $d_{ij}$ for the joining adjustment from rival $j$ and $g_{ij}$ for the immediate join receipt when $j$ quits. The common actor has two mixing equalities
$$
g_{ik}t=d_{ij}\frac{s}{1-s},\qquad
g_{ij}s=d_{ik}\frac{t}{1-t}.
$$
Every $g_{ij}$ has the sign of $d_{ij}$. Thus the two rival types have the same sign and $(g_{ij}/d_{ij})(g_{ik}/d_{ik})(1-s)(1-t)=1$. The ratios for predecessor, partner and successor are respectively $9/10$, $26/30$ and $31/30$. Two distinct types with the same sign are partner and successor, whose ratios have product below one. If the supports are identical, one can choose the actor who sees its rival as predecessor or partner, again making the product below one.

For disjoint supports there are two partitions up to rotating labels.

**Partner pairs.** Let the phases be $A,C$ and $B,D$. The latter gives $A,C$ the same $B_i$ and $P_i$. The former gives either actor a current value $-26u/(1+u)$ and next value $-30u$, where $u$ is the other actor's odds. By (1) the two values of $-30u+26P_i u/(1+u)$ are equal, and this expression is strictly decreasing for $u\ge0$. So the odds in the first pair are equal, say $s$. Likewise the odds in the second pair are equal, say $t$. Equation (1) for the first pair becomes
$$
2t=Kt^2+s[30(1+t)^2-26/(1+s)]>4s.
$$
The exchanged equation gives $2s>4t$, a contradiction.

**Consecutive pairs.** Let the phases be $A,B$ and $C,D$, with respective odds $a,b$ and $c,d$. For $C$, the waiting equality at the first pair reads
$$
4a-b+Kab-31d/(1+d)=-30d(1+a)(1+b).
$$
The analog for $A$ exchanges $(a,b)$ and $(c,d)$. It follows that
$$
b+d\ge4a+Kab+\frac{31d^2}{1+d},\qquad
b+d\ge4c+Kcd+\frac{31b^2}{1+b}.
$$
Consequently $b+d\ge2(a+c)$ and, with $M=\max(b,d)$, one has $4M\ge31M^2/(1+M)$, so all four odds are at most $4/27$. For $D$ the first phase gives the waiting equation $-a+4b+Kab+9c/(1+c)=10c(1+a)(1+b)$. The analog for $B$ exchanges the phases. Adding gives
$$
4(b+d)+K(ab+cd)=a+c+10c(1+a)(1+b)-\frac{9c}{1+c}
+10a(1+c)(1+d)-\frac{9a}{1+a}.
$$
The right side is less than $8(a+c)$, using $1+10(31/27)^2-9(27/31)<8$. The left side is at least $8(a+c)$.

## A partner pair against a larger support

Let $X$ have support $A,C$ with hazards $a,c$. Its active actors' current values are $-26c,-26a$, and their next quotes are $-30c/(1-c),-30a/(1-a)$. Thus
$$
B_A(q)<-4c,\qquad B_C(q)<-4a.
\tag{5}
$$
If $Y$ contains both $A,C$, summing their $Y$ mixing conditions gives $26(a+c)\ge20(q_B+q_D)$, since $-S_A(q)-S_C(q)=20(q_B+q_D)+30(q_A+q_C)$. But (4) and (5) give $q_B+q_D>2(a+c)$, a contradiction.

Otherwise $Y$ is a triple sharing just one actor with $X$, which we may label $A$. Write $x,y,w$ for its hazards of $A,B,D$. By (4) and (5), $a+x<(y+w)/4$ and $c<(y+w)/4$. Take the player in $B,D$ whose partner has the larger hazard $m=\max(y,w)$. Its $Y$ raw waiting payoff is at least $4m-x$, whereas its $X$ raw payoff is at least $-(a+c)$ and its survival at $X$ exceeds $20/21$ because $a+c<(y+w)/2\le1/21$. Its waiting numerator from $X$ is positive. Its active $Y$ quote at $X$ is negative because $S_i(q)\le10x-30m<0$, a contradiction.

## A consecutive pair against a larger support

Let $X$ have support $A,B$ with hazards $a,b$, and $Y$ have hazards $(x,y,z,w)$. At $X$, the active values are $U_A^X=-31b$ and $U_B^X=9a$, with next quotes
$$
U_A^Y=-30b/(1-b),\qquad U_B^Y=10a/(1-a).
\tag{6}
$$
In particular $b\le1/31$.

If $Y$ omits $A$, it contains $B,C,D$, and $S_B(q)<0$ contradicts $U_B^X=9a$. If it omits $B$, it contains $A,C,D$. Then $A$'s mixing gives $30z-10w=31bP_A(q)$ while $Q_A(q)=9w-26z+kzw$. Equation (6) implies
$$
30b/(1-b)=26z-9w-kzw\le (26/30)31b<30b,
$$
a contradiction.

Now suppose $Y$ contains $A,B$. The $Y$ mixing equation for $B$ gives
$$
x>3(z+w),\qquad a=\frac{10x-30(z+w)}{9P_B(q)}<\frac{6}{5} x.
\tag{7}
$$
The second bound follows from $P_B(q)\ge(1-x)(1-z-w)\ge(20/21)(62/63)$. Thus $a<2/35$. All $X$ and $Y$ rival survival probabilities are greater than $.83$. Where a stronger $.9$ bound is used below, the corresponding product has just the two given factors.

**Player $D$ absent.** Here $z>0$, $w=0$, and $A$'s mixing gives $30(y+z)=31b(1-y)(1-z)$, so $y+z>.93b$. The raw waiting payoff to $B$ at $Y$ is positive by (1) and (6), since it equals $10a/(1-a)-9aP_B(q)$. That payoff is $-x-z+l xz$, so $lx>1+x/z>4$.

Let $P=(1-a)(1-b)>.9$ and $Q=(1-x)(1-y)>.9$. For $C$, its waiting numerator from $X$ is
$$
4a-b+kab+P(4x-y+kxy)=(1-PQ)(10y-30x)/Q .
\tag{8}
$$
If $10y-30x\le0$, (8) gives $x\le(b+y)/3.6$ and $P kxy\le b+y$. Since $z<x/3$ and $y+z>.93b$, we have $y>.76b$. Thus $kx<(1+1/.76)/.9<2.58$. If $10y-30x>0$, then $y>3x>9z$, giving $b/y<1.20$. The right side of (8) is less than $(8/15)(a+b+x+y)$, since $y\le1/21$. On subtracting the positive linear terms of the left side, $P kxy<(23/15)(b+y)$, and $kx<(23/15)(2.20)/.9<3.75$. Both cases contradict $lx>4$, since $l/k=3602/3597$.

**Player $C$ absent.** Here $z=0$ and $w>0$. Set $P=(1-a)(1-b)>.9$ and $Q=(1-x)(1-y)$. Eliminating $A$'s two phase values using (2) and (6) gives
$$
y=\frac{w}{3}+\frac{31}{30}b(1-y)(1-w),\qquad
l y=\frac{4}{3}+H\frac{b}{w},\qquad
H=\frac{961}{30}(1-y)(1-w)-\frac{30}{1-b}.
\tag{9}
$$
For the second equation, substitute the first into
$9w-31y+l yw=-30b/(1-b)$.

Player $D$ has an active $Y$ quote $U_D^X=-30(x+y)/Q<0$. Its waiting numerator from $X$ is
$$
(4+ka)b-a+P[(4+kx)y-x].
$$
Negativity and (7) imply $ky<1+(6/5)/.9=7/3$. In particular $y<1/1500$ and $w<3y<1/500$. Equation (9) then gives $b<y$ and $H>19/10$, by direct substitution of these bounds. Thus $ly>4/3$, giving $ky>1$. The raw contribution at $Y$ to $D$ is positive, so its raw contribution at $X$ must be negative. This forces $kb<1$ and
$$
-\frac{a}{a+x-ax}\le-\frac{a}{1-PQ}<U_D^X<-30x.
$$
Using $a<(6/5)x$ and $x\le1/21$ gives $x<1/50$ and $a<3/125$. To see this, $30x<a/(a+x-ax)<(6/5)/(1+(6/5)(20/21))<3/5$. The immediate quit equality for $B$, using its relation in (7), gives
$$
kw=E-9+(26-3E)w/x,\qquad E=\frac{100}{9(1-a)(1-x)(1-w)}.
$$
The bounds just established give $11<E<35/3$ and $kw<8/3$. Put $\beta=kb\in(0,1)$, $\eta=ky$, and $\omega=kw\in(0,8/3)$. Equations (9) give simultaneously
$$
\eta=\frac{k}{l}(4/3+H\beta/\omega)>13/10+(7/10)\beta,\qquad
\eta\le\omega/3+(31/30)\beta<8/9+(31/30)\beta.
$$
The first lower bound exceeds the second upper bound for $\beta<1$.

**All four actors present.** Set $r=.83$, $P_{\mathrm{tot}}=a+x+z$ and $Q_{\mathrm{tot}}=b+y+w$, the total hazards of the two partner pairs. By (7), $S_D(q)<0$. The waiting numerator for $D$ from $X$ is nonpositive, so (4) gives $4r(b+y)\le a+x+z<(6/5+1+1/3)x$. Thus $y<x$ and $S_C(q)<0$. Both $A,C$ have nonpositive active quotes at $Y$, so their waiting numerators from $X$ sum to a nonpositive number. Applying (4) gives $4rP_{\mathrm{tot}}\le 2Q_{\mathrm{tot}}$. The sum of the waiting numerators of $B,D$ from $X$ is then at least $(4r-1/r)Q_{\mathrm{tot}}$. Yet $D$ has a negative such numerator, and $B$ has quote $U_B^X=9a<.558$. Its numerator is at most $.558(P_{\mathrm{tot}}+Q_{\mathrm{tot}})$, using $1-P_B(p)P_B(q)\le P_{\mathrm{tot}}+Q_{\mathrm{tot}}$. The inequality $.558(1+1/(2r))<4r-1/r$ gives a contradiction.

## Both phases have at least three actors

Let $M$ be a largest hazard across both phases. All hazards are at most $1/21$. Suppose $j$ achieves $M$ in $X$, and $i$ is its partner. Player $i$'s waiting value is strictly positive from either phase. For a start at $X$, let $m=M/(1-M)$. Then $B_i(p)/P_i(p)\ge2m$ from the partner singleton and the two singleton nonpartners, while $B_i(q)\ge-2M$. For a start at $Y$, use $B_i(p)\ge4M-2M(1-M)=(2+2M)M$. In $Y$ the odds of each of the two nonpartners are bounded by $m$, so
$$
\frac{B_i(q)}{P_i(q)}\ge\min\{-m,-2m+Km^2\}.
$$
Indeed, the minimum of the bilinear polynomial $-u-v+Kuv$ on $[0,m]^2$ is attained at a corner, and all omitted partner terms are nonnegative. Since $(2+2M)M=2m(1-M^2)$ and $0<M\le1/21$, both negative magnitudes are strictly less than this bound. This proves the two positive waiting values by (3).

The partner $i$ cannot be active at $X$, because then it would have $U_i^Y=J_i(p)<0$ as $S_i(p)\le-20M$. Label the global maximum $A$ and its phase $X$ accordingly. Thus $p=(a,b,0,d)$ is a triple, with $a=M$, and $C$ has positive value from either phase. Write $q=(x,y,z,w)$. Set $r=(20/21)^3$ so all the survival factors in (4) are at least $r$.

**Distinct support with $C,D$ both active in $Y$.** Positivity of $U_C^X$ gives $y>3(x+w)$, so $B$ is also active in $Y$. For $D$, which mixes in both phases, (1) and (2) give
$$
B_D(q)=J_D(p)-S_D(q)
\le-30(a+b)+30(x+y)-10z.
$$
On the other hand $B_D(q)\ge4y-x-z$. Hence
$$
30(a-y)+30b+9z+4y\le31x<31y/3 .
$$
Since $a\ge y$, this gives $a<(1+19/90)y$ and $z<(19/27)y$. Thus $B_D(q)>2.9y$ and $B_D(p)\ge-a$. The waiting numerator for $D$ from $X$ is positive, yet its $Y$ mixing gives $U_D^X=J_D(q)<0$, a contradiction. This also excludes any $Y$ with four active players.

**Distinct support with $C$ present and $D$ absent in $Y$.** Here $Y$ is $A,B,C$. The active quotes for $A$ in $Y$ and $D$ in $X$ are negative, since their respective predecessors are absent. Player $C$'s active quote in $Y$ is positive. Let $P_{\mathrm{tot}}=a+x+z$ and $Q_{\mathrm{tot}}=b+d+y$. If $B$ has a nonpositive active quote at either phase, the numerators corresponding to that quote and to $D$'s active quote have sum at most zero. Equation (4) gives $4rQ_{\mathrm{tot}}\le2P_{\mathrm{tot}}$. The numerators corresponding to the chosen $A,C$ active quotes have sum at least $(4r-1/r)P_{\mathrm{tot}}$, with $A$'s numerator nonpositive. The positive numerator for $C$ is at most $10(P_{\mathrm{tot}}+Q_{\mathrm{tot}})/(21r)$, since $J_C(q)\le10y/r\le10/(21r)$. This contradicts
$$
(1+1/(2r))\frac{10}{21r}<4r-\frac{1}{r}.
$$

If $B$ has positive active quotes in both phases, then $d<a/3$ and $z<x/3$. The nonpositive numerator for $D$ gives $4r(b+y)\le a+x+z$. The positive numerator for $C$ from $X$ is at least the following quantity:
$$
4(a+rx)-(b+d+y)>(4-1/3-1/(4r))a>3a.
$$
Here the first lower bound uses (4) phase by phase, and the coefficient of $x$ after applying the bounds is nonnegative. Yet $J_C(q)\le 10y/r$ and $C$ faces at most $5a$ total rival hazard across the phases, so that numerator is at most $50a^2/r\le50a/(21r)<3a$, again impossible.

These cases exhaust distinct supports, because a triple missing $C$ has support $A,B,D$.

**Identical triple supports.** Relabel by rotation so the triple is the directed chain $D,A,B$, with $D,B$ partners and $C$ absent. In this paragraph $a,b,d$ denote the phase-specific hazards. A prime marks the other phase and $A_\Sigma,B_\Sigma,D_\Sigma$ denote the sums of each hazard over the two phases. For the active players the equations from (2) are
$$
\begin{array}{c|cc}
i & S_i & Q_i\\ \hline
D & -30(a+b) & -31a-26b+kab\\
B & 10a-30d & 9a-26d+kad\\
A & 10d-30b & 9d-31b+lbd
\end{array}
\qquad Q_i=J_i'.
\tag{10}
$$
We first bound their probabilities.

Write $s=a+b$, with $s'=a'+b'$ at the other phase. The $D$ equation gives $30s'\le31s$ in both directions. Thus
$$
\frac{30}{61}(A_\Sigma+B_\Sigma)\le s\le
\frac{31}{61}(A_\Sigma+B_\Sigma).
\tag{11}
$$
Summing $Q_D-S_D=J_D'-S_D$ across phases gives
$$
4B_\Sigma+k\sum ab
  =A_\Sigma-30\sum s(1/P_D-1)
  \le A_\Sigma(1-15A_\Sigma).
\tag{12}
$$
Indeed $1/P_D-1\ge s$ and $\sum s^2\ge A_\Sigma^2/2$. Thus $B_\Sigma\le A_\Sigma/4$ and (11) implies
$$
a_{\min}\ge (30A_\Sigma-31B_\Sigma)/61\ge 89A_\Sigma/244 .
$$
Since $\sum ab\ge a_{\min}B_\Sigma$, putting $\theta=B_\Sigma/A_\Sigma$ in (12) gives
$$
k B_\Sigma\le \frac{61(1-15A_\Sigma-4\theta)}{30-31\theta}
\le (61/30)(1-15A_\Sigma).
\tag{13}
$$
The second inequality follows by cross multiplication, using $4\ge (31/30)(1-15A_\Sigma)$. In particular $B_\Sigma<1/1700$.

Summing $Q_B-S_B=J_B'-S_B$ across phases gives
$$
(4+ka_{\min})D_\Sigma
\le A_\Sigma +10\sum a(1/P_B-1).
$$
Both $a,d\le1/21$, so $kD_\Sigma\le(81/40)(244/89)$, using $1/P_B\le(21/20)^2$. Hence $D_\Sigma<1/640$. The lower bound $J_D\ge-1$ in (10) gives $a\le1/30$. Reinserting $a\le1/30$ and $d<1/640$ gives
$$
kD_\Sigma\le \left[1+10\left(\frac{30}{29}\frac{640}{639}-1\right)\right]\frac{244}{89}
<\frac{15}{4}.
$$
Consequently $D_\Sigma<1/950$ and $lD_\Sigma<19/5$.

Now sum $Q_A-S_A=J_A'-S_A$ across phases:
$$
-(B_\Sigma+D_\Sigma)+l\sum bd
=\sum(10d-30b)(1/P_A-1)>-B_\Sigma/20 ,
$$
where the last inequality uses $30[(1700/1699)(950/949)-1]<1/20$. Since $\sum bd\le B_\Sigma D_\Sigma$, it follows that
$$
l B_\Sigma D_\Sigma>19B_\Sigma/20+D_\Sigma.
$$
Using $lD_\Sigma<19/5$ in this strict inequality gives $lB_\Sigma>4/3$. However (13) gives $lB_\Sigma<(41/20)(1-15A_\Sigma)$, so $A_\Sigma<43/1845$. Substituting in (11) and using $B_\Sigma<1/1700$ shows $a<1/80$ in each phase.

Finally let $H_i=Q_i+J_i$. Equations (10) give the same $H_i$ value in both phases. On the rectangle $0\le a\le1/80$, $0\le b\le1/1700$, $0\le d\le1/950$, the following monotonicities hold:
$$
H_D(a,b)\text{ decreases in both arguments},\quad
H_B(a,d)\text{ increases in }a\text{ and decreases in }d,\quad
H_A(b,d)\text{ decreases in }b\text{ and increases in }d.
$$
In fact, $J_D=-30(a+b)/[(1-a)(1-b)]$ has both partial derivatives at most $-30$. In $Q_D$ the positive derivative contributions are $kb<31$ and $ka<56$, so adding the derivatives gives the claimed signs. For $J_B=(10a-30d)/[(1-a)(1-d)]$, the $a$ derivative is positive on the rectangle and the $d$ derivative is at most $-30$. In $Q_B$ the $a$ derivative is positive and the $d$ derivative is $-26+ka$, giving the second assertion. For $J_A=(10d-30b)/[(1-b)(1-d)]$, the $d$ derivative is positive and the $b$ derivative is at most $-30$. In $Q_A$ the $d$ derivative is positive and the $b$ derivative is $-31+ld$, giving the third assertion.

If $b$ were larger in one phase, equality of $H_A$ would force $d$ to be larger in that phase. Equality of $H_D$ would force $a$ to be smaller. Both changes would make $H_B$ strictly smaller, a contradiction. Thus $b$ is equal in both phases, and the $H_A$ and $H_D$ equalities make $d$ and $a$ equal as well. This reduces to the stationary triple, which was excluded above.

All possible supports are excluded.

## A positive regret gap

Suppose a sequence of profiles of period at most two had terminal continuation regret tending to zero. Take a subsequence of the two products converging coordinatewise. If two distinct players have positive cumulative hazards in the limit, every player faces a rival whose quit probability at some phase stays bounded below. The uniform geometric bound on survival across full cycles holds for honest play and every unilateral deviation. A fixed finite truncation is continuous in the two products, and its error in terminal value vanishes uniformly with the truncation length. The limiting profile would therefore be an exact terminal equilibrium at both phases.

If exactly one actor $j$ has positive cumulative hazard in the limit, honest exit occurs through that player with probability tending to one, by the same geometric bound on honest survival. Its successor's honest value tends to $-1$, while deviating to immediate Quit in a phase with positive $j$ hazard gives a limiting value of at least zero.

It remains to consider vanishing hazards. Discard the profiles with all hazards zero, which have an impatient player with a unit gain. Let $T=\sum_i(p_i+q_i)>0$, and take a subsequence along which the ratios $(p_i+q_i)/T$ converge to $x_i$. From either starting phase, the probability of an exit within the first two dates is $T+O(T^2)$. The probability that this first-cycle exit has singleton $i$ is $p_i+q_i+O(T^2)$. The eventual exiting coalition has the distribution of the first-cycle exiting coalition conditional on exit, since the cycle restarts after unanimous waiting. Thus the honest limit is the same in both phases and equals
$$
v_i=5x_{\operatorname{partner}(i)}+x_i-1.
$$
Immediate Quit tends to the solo payoff zero, so $v_i\ge0$. If some $x_i=0$, its partner's inequality forces all unit mass onto the partner, leaving the other pair's payoffs at $-1$. Hence all four $x_i$ are positive. Against player $i$ waiting forever the same two-date calculation, dropping its own hazards, gives limiting value $v_i/(1-x_i)$, since its own singleton contribution to $v_i$ is zero. Vanishing regret forces $v_i\ge v_i/(1-x_i)$, hence $v_i=0$ for each $i$. This contradicts $\sum_i v_i=2$.

Finally, for any fixed phase and any fixed behavioral deviation, the expected Cesàro average converges to its terminal payoff by bounded convergence. The all-history Cesàro inequalities at any given tolerance therefore imply the terminal inequalities at the same tolerance. The positive gap excludes witnesses of period at most two at arbitrarily small tolerances. It also excludes a finite prefix followed by a tail of period at most two, since every unanimous-Wait history at either tail phase is feasible even if the profile assigns it probability zero.

## Arithmetic replay

The support proof is analytic. The numerical inequalities in its bounds can be checked with integer cross multiplication or replayed with the Python standard library:

```bash
python3 - <<'PY'
from fractions import Fraction as F

k, l = 3597, 3602
r = F(20, 21)**3
checks = {
    "singleton positive waiting": F(4*k, 3*l) > 1,
    "singleton survival": F(29, 30)*(1-F(1, 900)) > F(24, 25),
    "singleton B lower ratio": 9/(10+F(13, 30)) > F(17, 20),
    "singleton B coefficient x": (
        F(17, 20)*F(129, 10) > F(250, 24) and 9+4*F(k, l) > F(129, 10)
    ),
    "singleton B coefficient w": F(17, 20)*26 < F(750, 24),
    "disjoint consecutive pair": 1+10*F(31, 27)**2-9*F(27, 31) < 8,
    "consecutive mixed hazard": F(10, 9)/(F(20, 21)*F(62, 63)) < F(6, 5),
    "consecutive survival": F(33, 35)*F(30, 31) > F(9, 10),
    "absent D, y lower bound": (F(93, 100)-F(5, 54))/(1+F(5, 54)) > F(76, 100),
    "absent D, kx with nonpositive quote": (1+1/F(76, 100))/F(9, 10) < F(258, 100),
    "absent D, b upper bound": F(10, 9)/F(93, 100) < F(120, 100),
    "absent D, positive quote gain": F(10, 21)/F(9, 10) < F(8, 15),
    "absent D, kx with positive quote": (
        F(23, 15)*F(220, 100)/F(9, 10) < F(375, 100) and F(375, 100)*F(l, k) < 4
    ),
    "absent C, small y and w": F(7, 3*k) < F(1, 1500) and F(7, k) < F(1, 500),
    "absent C, H": F(961, 30)*F(1499, 1500)*F(499, 500)-30*F(1500, 1499) > F(19, 10),
    "absent C, a/x": F(6, 5)/(1+F(6, 5)*F(20, 21)) < F(3, 5),
    "absent C, E": F(100, 9)/(F(122, 125)*F(49, 50)*F(499, 500)) < F(35, 3),
    "absent C, bounds on eta": (
        F(k, l)*F(4, 3) > F(13, 10)
        and F(k, l)*F(19, 10)*F(3, 8) > F(7, 10)
        and F(13, 10)-F(8, 9)+F(7, 10)-F(31, 30) > 0
    ),
    "all four, sign for C": (F(6, 5)+1+F(1, 3))/(4*F(83, 100)) < 1,
    "all four, opposite pairs": F(558, 1000)*(1+1/(2*F(83, 100))) < 4*F(83, 100)-1/F(83, 100),
    "distinct, C and D present": r*F(29, 10) > 1+F(19, 90),
    "distinct, B nonpositive once": (1+1/(2*r))*10/(21*r) < 4*r-1/r,
    "distinct, B positive twice": 4-F(1, 3)-1/(4*r) > 3 and 4*r-F(4, 3)/(4*r) > 0 and 50/(21*r) < 3,
    "identical, first B and D bounds": F(61, 30*k) < F(1, 1700) and F(81, 40)*F(244, 89*k) < F(1, 640),
    "identical, improved D bound": (
        (1+10*(F(30, 29)*F(640, 639)-1))*F(244, 89) < F(15, 4)
        and F(15, 4*k) < F(1, 950) and F(15*l, 4*k) < F(19, 5)
    ),
    "identical, A bound": (
        30*(F(1700, 1699)*F(950, 949)-1) < F(1, 20)
        and F(l, k)*F(61, 30) < F(41, 20)
        and F(31, 61)*(F(43, 1845)+F(1, 1700)) < F(1, 80)
    ),
}
for name, passed in checks.items():
    assert passed, name
print(f"{len(checks)} rational comparisons passed")
PY
```
