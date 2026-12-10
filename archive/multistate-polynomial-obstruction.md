# Global polynomial Bellman certificates can miss an exact unit gap

November 29, 2026. Two finite two-player games locate an obstruction in the finite minmax-timeout program. The first rules out an arbitrary-accuracy approximation step. The second rules out a strictly positive global polynomial certificate for a true gap at a designated root. An explicit piecewise-affine certificate proves the exact gap.

## Finite-tree problem

At a live state $s$, a node carries a ceiling $w\ge m(s)$, where $m_i(s)$ is player $i$'s individual minmax. A product action $x$ and one ceiling $w'(a,s')\ge m(s')$ per possible action and successor must satisfy $\mathbb E_{d_i,x_{-i}}w'_i\le w_i$ for every player and every pure deviation $d_i$. Mixing the inequalities gives $\mathbb E_x w'_i\le w_i$. The running cost is $\sum_i(w_i-\mathbb E_x w'_i)$. An absorbing success pays $r(f)$ and costs $\sum_i(w_i-r_i(f))$. A live timeout pays $m(s)$ and costs $1+\sum_i(w_i-m_i(s))$. For finite trees with all leaves of one of these two types, the objective telescopes to
$$
 \Pr(\mathrm{timeout})+\sum_i(w_i-\mathbb E[\text{endpoint payoff}_i]).
$$
All running and endpoint costs are nonnegative. Let $F_s(w)$ denote the infimum. A Bellman lower certificate assigns a function $P_s(w)$ to each state with $P_s$ bounded above by the relevant endpoint cost and
$$
 P_s(w)\le\sum_i(w_i-\mathbb E_x w'_i)+\mathbb E_x P_{s'}(w')
 \tag{1}
$$
at every admissible one-step move. Iteration gives $P_s\le F_s$. Payoffs in both games are in $[0,2]$ and the polynomial obstruction uses only ceilings in the physical square $[0,2]^2$.

## Two common transition rules

The live states are $A,B,D$. At $A$ the available actions are Stop, Join and Wait. If either player stops, the game enters $f_0$ with absorbing payoff $(0,0)$. If both join, play goes to $D$. Otherwise it remains at $A$. At $B$ the available actions are Join and Wait. If both join, play goes to $D$. Otherwise it stays at $B$. All live-stage rewards at $A$ and $B$ are zero.

At $D$ each player can choose Route A, Route B, Demand or High. If both route, the successor is determined by player 1's route. If somebody chooses Demand or High, the outcome is specified separately below. These rules specify every product profile, including simultaneous deviations.

### First game: failure of polynomial approximation

At $D$, any demand leads to an absorbing $f_1$ of reward $(1,1)$, except that two High demands instead lead to $f_2$ of reward $(2,2)$. Take the live-stage reward at $D$ to be zero, with absorbing rewards beginning the next stage. Both terminal and long-average minmax vectors at $A,B$ are $(0,0)$: a rival can stop immediately at $A$ or wait forever at $B$. At $D$ either player can take the one-unit payment, while a rival can force exactly that payment by using ordinary Demand. Hence $m(D)=(1,1)$.

For $w=(u,u)$, $0<u<1/3$, both players can stop at $A$ in the first stage with child ceiling $(0,0)$, including against every unilateral change of action. This gives $F_A(w)\le2u$. From $B$ every successful branch visits $D$. Each coordinate of the honest ceiling process is a nonnegative supermartingale and is at least one on first visiting $D$. Optional sampling on the finite tree, at the first such visit or at a terminal leaf, gives $\Pr(\mathrm{hit}\ D)\le u$. Thus $F_B(w)\ge1-u$.

Fix any $w\in(1,2)^2$. In each of the pure profiles implementing $A\to D$, $B\to D$, $D\to A$, $D\to B$, assign the identical ceiling $w$ to every successor reachable by honest play or a unilateral deviation. From $A$ a deviator can produce $A$ or $f_0$. From $B$ a deviator can produce $B$. From $D$ a deviator can produce a routed state or $f_1$. All have floors dominated by $w$. The corner $(\mathrm{High},\mathrm{High})$ at $D$ cannot follow any of these unilateral deviations from two routing actions; assign it ceiling $(2,2)$. All remaining unused cells can be assigned their state floors. Thus every unilateral expected ceiling equals $w_i$ for the prescribed move and the honest running cost is zero on all four arrows. Equation (1) gives
$$
 P_A(w)=P_D(w)=P_B(w)\quad\text{throughout }(1,2)^2.             \tag{2}
$$
The same equalities hold for $F$ by concatenating these deterministic zero-cost prefixes with near-optimal finite trees. If the $P_s$ are global polynomials in the two coordinates, (2) is a polynomial identity on all of $\mathbb R^2$. Therefore the uniform error of a polynomial Bellman lower approximation to both functions at $(u,u)$ is at least $1-3u$; even a two-sided approximation by functions satisfying (2) as a global identity has maximum error at least $(1-3u)/2$.

### Second game: failure of a polynomial certificate for an entire root

Retain $A,B$ and the routing actions at $D$. Every demand now keeps the game at $D$ for the next stage. The live-stage payoff at $D$ is $(1,1)$ under all action profiles except two High demands, which pay $(2,2)$ in that stage. The sole successful absorbing state is $f_0$. In the underlying long-average game either player can guarantee one at $D$ by repeatedly choosing ordinary Demand. A rival who uses ordinary Demand forever caps the player's payoff at one, for every horizon. Thus again $m(D)=(1,1)$ and $m(A)=m(B)=(0,0)$.

The four zero-cost arrows still work on $(1,2)^2$. Even a unilateral High changes a routed outcome to $D$, where ceiling $w$ dominates the floor. Assign $w$ at every $D$ cell; the simultaneous High corner causes no feasibility issue either. The current stage reward affects physical minmax but does not enter the finite prefix cost in (1). Thus (2) again forces every global polynomial certificate to satisfy $P_B(0)=P_A(0)\le F_A(0)=0$.

Yet $\inf_{w\ge0}F_B(w)=1$. In any finite certified tree from $B$ let $q$ be the success probability and $t$ the probability of timeout at $D$. These disjoint events both require a visit to $D$. Stopping the nonnegative ceiling supermartingale at its first $D$ or at the leaf gives $w_i\ge\Pr(\mathrm{hit}\ D)\ge q+t$ for each player. The expected endpoint payoff of each player is exactly $t$. Hence the objective is at least
$$
 1-q+\sum_{i=1}^2(w_i-t)\ \ge\ 1+q\ \ge\ 1.
$$
Immediate timeout at $B$ with ceiling $(0,0)$ attains one. It follows that a global polynomial dual with the exact Bellman inequalities (1) can fail to detect even a unit gap uniformly over the root ceilings. A common convolution or a small quadratic correction does not remove identity (2) as long as the final functions are global polynomials satisfying (1).

## Exact piecewise-affine certificate for the second game

Set $S(w)=w_1+w_2$ and $L(w)=\min(w_1,1)+\min(w_2,1)$. Write $P_s=S+U_s$ and take
$$
 U_A(w)=-\tfrac12L(w),\qquad U_B(w)=1-L(w),\qquad
 U_D(w)=-1,\qquad U_{f_0}(w)=0 .
$$
These give the required endpoint bounds: $U_A,U_B\le1$ for timeout at $A,B$, $U_D=1-\sum m_i(D)=-1$ for timeout at $D$, and $U_{f_0}=-\sum r_i(f_0)=0$. Subtracting $S$ turns (1) into $U_s(w)\le\mathbb E_x U_{s'}(w')$.

The functions $U_A,U_B$ are convex and coordinatewise nonincreasing. Thus $U_s(w)\le U_s(\mathbb E_x w')\le\mathbb E_x U_s(w')$ for either starting state. From $A$ the successor is $A,D$ or $f_0$. On the domain of $D$, $L=2$ so $U_A=U_D$; at $f_0$, $U_A\le0$. From $B$ the successor is $B$ or $D$, and $U_B=U_D=-1$ on the domain of $D$. Hence replacing $U_s$ in the last expectation by the actual successor function only increases it. From $D$ all successor functions are bounded below by $-1$. This verifies (1) for every product move and every admissible family of child ceilings, including nonconstant and randomized ones. At $B$ the certificate is $P_B(w)=1+\sum_i(w_i-1)_+\ge1$. Its root bound is sharp.

## Scope and next action

The second game's original uniform Nash problem is easy. Play Join at $A,B$ and ordinary Demand at $D$. From $A$ or $B$ the honest average is $(N-1)/N$ for each player; at $D$ it is one. A unilateral deviation can delay entry to $D$, obtain zero by stopping at $A$, or remain at $D$ at a reward of one. Thus the same strategy profile has zero deviation gain at every horizon. Crediting the recurrent equilibrium at $D$ as a good endpoint eliminates the finite minmax-timeout obstruction at $B$.

The counterexamples concern the restricted finite-tree program and the choice of global polynomials for its dual. They leave open the adequacy of piecewise polynomials in general. The operative split here is at $w_i=m_i(D)=1$, where a costless state switch first becomes feasible. The next proof obligation is to handle transitions between pieces when several live states permit such switches. The proofs above are algebraic and require no search or numerical computation.
