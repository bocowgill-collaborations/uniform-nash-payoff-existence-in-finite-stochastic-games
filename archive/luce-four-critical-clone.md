# A four-player counterexample to an exact structural dichotomy

Give four players the labels $1,2,3,1$, respectively. On a nonempty quitting coalition, choose the winning player uniformly among its members and pay everyone the singleton vector of the winner's label. Player $i$ values a label-$j$ winner according to the skew-symmetric three-label matrix

$$A=\begin{pmatrix}0&a&-c\\-a&0&b\\c&-b&0\end{pmatrix},\qquad a=1,\quad b=3/2,\quad c=7/8.$$

The live payoff is $-1$ for everyone. The matrix on four players repeats the first row and column and remains skew-symmetric. Its harm graph is strongly connected. The two players sharing label 1 have reciprocal entries zero. All random choices by the players are independent. The Luce selection is simply an absorbing-payoff lottery and can equivalently be replaced by the coalition's arithmetic mean payoff.

**Theorem.** This game has neither an exact stationary Nash equilibrium with a certain quitter nor an exact finite-period Nash calendar with at most one prescribed quitter per date. It has an ordinary uniform equilibrium payoff and admits single-quitter calendars whose regret tends to zero. Thus the distinctions between exact and approximate calendars, and between stationary prescriptions and first-date prescriptions backed by punishment, affect the proposed dichotomy.

## The equilibrium equations on the certain-quitter boundary

Write $p_i$ for independent stationary quit hazards. Let $Q_i$ be the expected receipt from quitting at the present date and $C_i$ the unconditioned receipt from letting rivals quit at that date, assigning zero on an empty rival group. For the one-stage game with zero timeout the cost of quitting, $C_i-Q_i$, is

$$M_i=\sum_{j\ne i}p_j A_{ij}\theta_{ij},\qquad
\theta_{ij}=\int_0^1 t\prod_{k\ne i,j}(1-tp_k)\,dt.$$

Here and below $A_{ij}$ uses players' labels. Indeed, conditional on $j$ quitting and $k$ other rivals doing so, its coefficient in the cost is $1/(1+k)-1/(2+k)=\int_0^1 t(1-t)^k\,dt$. The coefficient in $Q_i$ instead uses

$$\psi_{ij}=\int_0^1(1-t)\prod_{k\ne i,j}(1-tp_k)\,dt.$$

The pair coefficients $\theta_{ij}=\theta_{ji}>0$ make $\sum_i p_i M_i=0$. If there are at least two sure quitters, every player faces a sure rival. Each active player of a stationary Nash profile must therefore have $M_i\le0$, and the displayed identity forces $M_i=0$ for all of them. With exactly one sure quitter, every other active player mixes strictly while facing certain absorption, hence has $M_i=0$. The same identity forces the sure player's $M_i$ to vanish in this case too. The sure player in this last case must pass an additional test. Write $h_i=1-\prod_{j\ne i}(1-p_j)$ for the rivals' one-stage exit chance. If $0<h_i<1$ the payoff from perpetual waiting is $C_i/h_i$. In particular $M_i=0$ and $Q_i>0$ exclude a stationary equilibrium. This argument permits any behavioral deviation, including suppressing all prescribed quits indefinitely.

Any boundary equilibrium must use all three labels. If only one label is active, a player harmed by it earns a negative receipt from waiting and can improve by quitting immediately since there is a sure member of that label and dilution is strict. If exactly two labels are active, the active row of either label has a single nonzero sign among its positive-hazard contributors, so $M_i\ne0$.

We use the following strict comparison. For a fixed player $i$, if $p_j<p_k$ then $\psi_{ij}/\theta_{ij}>\psi_{ik}/\theta_{ik}$. Indeed, in the $j$ integral the other hazards include the larger $p_k$, whereas in the $k$ integral they include the smaller $p_j$. Their positive densities are proportional to $t(1-p_k t)B(t)$ and $t(1-p_j t)B(t)$ for the same factor $B$. The first density divided by the second is strictly decreasing on $(0,1)$. Its normalized law therefore gives a strictly larger mean to the strictly decreasing function $(1-t)/t$, by symmetrizing the covariance double integral. That mean is exactly $\psi/\theta$. In particular if $M_i=0$ and every positively valued active contributor has a lower hazard than every negatively valued one, then $Q_i>0$.

### One active clone

Delete the inactive clone from the formulas. For three effective players, $\theta_{ij}=1/2-p_k/3$ where $k$ is the remaining player. If player $i$ is sure, the zero equations of the other two players show that the absolute magnitude of the edge between them must be at least that of both edges incident to $i$. For example, with player 1 sure the two equations yield $p_2=3c/(b+2c)$ and $p_3=3a/(b+2a)$, each at most one precisely when its incident magnitude is at most $b$. The same computation applies under cyclic relabeling. Since $b>a>c$, only player 1 can be sure. Both rival hazards are strictly below one and $p_2<p_3$. Player 1 likes contributor 2 and dislikes contributor 3. Its $Q_1=C_1$ is strictly positive by the preceding comparison, so it profits from waiting forever.

### Both clones active

Write $x=p_2,y=p_3$. For two remaining hazards $s,t$ the coefficient is

$$\Theta(s,t)=1/2-(s+t)/3+st/4.$$

The two clone equations say that $\Theta(y,p_4)/\Theta(x,p_4)=\Theta(y,p_1)/\Theta(x,p_1)$. One cannot have $x=y>0$ since the clone equation would imply $a=c$. For fixed distinct $x,y$ this ratio is strictly monotone in its second argument: the determinant of the bilinear coefficient matrix of $\Theta$ is $1/8-1/9=1/72\ne0$. Thus the clones have the same hazard $u>0$. Put $\alpha=1/2-u/3$ and $\beta=1/3-u/4$, so $\Theta(u,u)=\alpha-u\beta>0$. The zero equations of players 2 and 3 give

$$y=\frac{2a u\alpha}{b\Theta(u,u)+2a u\beta},\qquad
x=\frac{2c u\alpha}{b\Theta(u,u)+2c u\beta}.$$

Since $a>c$ we have $y>x$. Since $2c>b$, the identity $\alpha-u\beta=\Theta(u,u)>0$ gives $x>u$. Therefore a boundary profile must have $y=1$, with all other hazards strictly below one. Player 3 likes the two clone contributors of hazard $u$ and dislikes player 2 of hazard $x>u$. Its $Q_3=C_3$ is strictly positive. Waiting forever is a profitable deviation.

## Exact single-quitter calendars

A reachable sure solo attempt is impossible. Some rival strictly dislikes its winner and can profit at that reached date by joining for half the loss. Consider a finite-period single-quitter calendar with all positive hazards below one and at least one scheduled attempt in its period. It absorbs almost surely and each live date is reached with positive probability. Let $z_t$ be the conditional law of the winning label from date $t$ onwards. At a date with active label $i$ and hazard $p_t$, its owner mixes and hence is indifferent between quitting for zero and continuing. Both $z_t$ and $z_{t+1}$ belong to the zero line $(Az)_i=0$ in the label probability simplex, and $z_t=p_t e_i+(1-p_t)z_{t+1}$. Idle dates leave $z$ unchanged. This statement also applies across consecutive dates occupied by different clones of the same label.

Any two zero lines meet at the unique common point $u_*=(b,c,a)/(a+b+c)$, since the cross-product null vector of the skew three-cycle has strictly positive coordinates. Each switch of active label therefore occurs at $u_*$. If at least two different labels appear in the period, two consecutive switches bracket a nonempty finite run of a single active label $i$. It would carry $u_*$ back to $u_*$ under the affine map $z\mapsto q e_i+(1-q)z$ with $q>0$, which is impossible. If just one label appears, its harmed rival receives its negative singleton payoff at absorption and improves by quitting on date 1, receiving either zero or a strictly diluted loss. All-wait gives $-1$ and is defeated by quitting for zero.

## Approximation and unmediated implementation

A simple vanishing-regret calendar visits players 1, 2 and 3 cyclically and lets the scheduled actor of label $i$ quit with probability $\delta(u_*)_i$. Player 4 always waits. Each honest continuing three-date cycle has probability $\Theta(\delta)$ of exit and expected unconditioned receipt $O(\delta^2)$ for each player, because the first-order term is $\delta(Au_*)_i=0$. Hence honest terminal values are $O(\delta)$. Against any player $i$'s deviation, delete that player's hazard at its own slot if it has one. The first-order expected receipt over a complete cycle is still zero since the deleted own singleton receipt is zero. Rivals still have exit probability bounded below by a fixed positive multiple of $\delta$ each cycle. Any pure planned quit date collects an expected $O(\delta)$ from the sum of complete prior cycles, $O(\delta)$ from its at most two preceding dates in the final cycle, and $O(\delta)$ if it ties a quitting rival on that date. The date infinity satisfies the same bound by summing the geometric tail. Thus every independent behavioral deviation has terminal receipt at most $O(\delta)$. For each fixed calendar the expected time until the rivals quit is $O(1/\delta)$ against every deviation, so the difference between terminal and expected average payoff is $O(1/(N\delta))$ uniformly across all deviations. Sending the horizon threshold to infinity after fixing $\delta$ gives the uniform equilibrium payoff zero at the live state.

## A general equilibrium with certain first-date absorption

For any finite number of players with equal winner-selection weights, suppose $d_iA_{ij}=-d_jA_{ji}$ for some $d_i>0$, and each row has a strictly negative entry. Then there is an ordinary exact terminal equilibrium absorbing certainly at the first date. The construction can require different play after an omitted quit.

For $x$ in the probability simplex set $p=x/\max_i x_i$, and let $M_{ij}(p)=d_i A_{ij}\theta_{ij}(p)$, with zero diagonal. The coefficient formula above applies to all numbers of players, so $M(p)$ is skew-symmetric. The correspondence

$$\Phi(x)=\{y\in\Delta:M(p)y\ge0\}$$

has nonempty values by the finite zero-sum minimax theorem applied to the skew matrix (whose value is zero). Its values are closed and convex and its graph is closed, by continuity. Kakutani gives $x\in\Phi(x)$. Then $M(p)p\ge0$, and skew-symmetry gives $p_i(M(p)p)_i=0$ for every $i$. These are sufficient conditions for a stage equilibrium with zero timeout: every inactive player prefers waiting, and every active player is indifferent. At least one $p_i$ equals one.

When there are two certain quitters, every unilateral action absorbs immediately. When just one player $i$ is sure and everyone waits at the first date, assign a hostile rival of $i$ to quit surely at the next date. Whichever action $i$ then chooses, its receipt is negative, so its continuation is bounded by the zero timeout used in the stage equilibrium. Other players' first-date deviations are absorbed by $i$'s certain quit. All unilateral deviations absorb by date two. This establishes ordinary terminal Nash and gives uniform finite-average comparisons with an $O(1/N)$ error for arbitrary bounded live rewards.

The structural obstruction concerns exact stationary or single-quitter schedules. An independent reviewer reconstructed the four-player boundary and cyclic arguments as well as the approximating calendars. The model, pure upper minmaxs, and the distinction between first-date absorption and off-path continuation are recorded in the [proportional-winner reduction](luce-coalition-reduction.md). A general terminal-to-uniform implication under this public quitting model also follows from [Solan and Vieille, Proposition 2.13](https://www.math.tau.ac.il/~eilons/quitting19.pdf).
