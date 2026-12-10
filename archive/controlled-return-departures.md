# A departure criterion with several live action profiles

Let $B$ be a finite set of public live states. At every state, every pure joint action has a physical probability distribution on the disjoint union of $B$ and a finite set of public departure labels $e$. A label records the actual successor $y_e$ and may also record the joint action. On a departure, use a fixed attainable limiting child summary with honest payoff and best-response ceiling $W_e$ and honest timeout $r_e$. Assume $W_e\ge m(y_e)$, where $m$ is the statewise independent-opponent upper minmax of the full game. A true absorber supplies its physical reward vector and timeout zero. All actions, including those used only by a deviator, have specified transition laws and children. Stage rewards while in $B$ can be arbitrary bounded vectors. They are omitted in the finite terminal test.

Call a stationary product $c$ *all-live* if its prescribed joint action at each state stays in $B$ with probability one. It may mix independently within an action rectangle. Assume the following three conditions.

1. At every state there is an all-live row, and **every** stationary product made from all-live rows induces an irreducible Markov chain on $B$.
2. A compact convex set $K$ contains every $W_e$ and some specified vectors $b(s)\ge m(s)$ for all $s\in B$. Only their finite convex hull is needed. The vectors $b(s)$ serve as mathematical deadline payoffs.
3. For every stationary all-live product $c$ and every single vector $u\in K$, there exist a state $z$, a player $i$, and a pure action $d_i$ such that against $c_{-i}(z)$ the action has strictly positive physical departure probability. Its conditional mean $W_{e,i}$, given departure, is at least $u_i$. The action, player, and launch state can all depend on $c,u$. No lower bound on this positive probability is assumed.

**Theorem.** For every sufficiently small $h>0$, there is a finite physical prefix with a deterministic deadline $k$ bounded by a game-dependent polynomial in $1/h$. For all initial states its honest probability of remaining in $B$ at the deadline is $O(h^3)$, and its Nash regret in the terminal test with child payoffs $W_e$ and actual minmax cutoff $m$ is $O(h)$. One prescription works for all initial states and against all unilateral behavioral deviations.

If all departure children have $r_e\le q_*-\Delta$ for a fixed $\Delta>0$, composing their finite witnesses gives honest timeout at most $q_*-\Delta+O(h^3)+o(1)$ and vanishing regret. Thus the conditions exclude a genuine minimum $q_*$ at a starting state in $B$. With true absorbing departures the resulting vanishing-regret, vanishing-timeout prefixes give an ordinary uniform equilibrium payoff in the physical game. The polynomial is a length bound for the parent. A polynomial bound for the composed tree would also require rates for approximating the children. [Finite-prefix implementation](minmax-timeout.md#extension-of-the-sufficient-direction-to-several-live-states)

## The auxiliary deadline

Before each stage let an independent mathematical clock ring with probability $\lambda\in(0,1)$, paying $b(s)-h\mathbf1$. Otherwise take the full physical simultaneous move. On departure pay $W_e$. For a stationary product $x$, let $Q_x$ be its substochastic live kernel, and let $D_xW_i$ denote the unconditioned one-stage expected contribution of $W_{e,i}$ on departure. Write $p$ for the probability of the clock ringing before physical departure, $U$ for the unpenalized expected terminal payoff and $V=U-hp\mathbf1$. In particular $U(s)\in K$. The honest recursions are
$$
 p=\lambda\mathbf1+(1-\lambda)Q_xp,\qquad
 V_i=\lambda(b_i-h)+(1-\lambda)(Q_xV_i+D_xW_i).
$$
For each $x$, contraction gives continuous uniquely determined values. The correspondence selecting mixtures of one-step maximizing actions against the rival rows and these values has closed graph and nonempty compact convex values on the finite product of simplexes. A Kakutani fixed point gives stationary products optimal at every state. Iterating the Bellman inequalities for finitely many stages, with the geometric remaining mass bounding the error, proves optimality against all behavioral deviations in the auxiliary game.

At every such equilibrium $V_i(s)\ge m_i(s)-h$. Against the prescribed rivals at any live history there is a pure action with expected physical successor $m_i$ at least the current $m_i(s)$, by the limiting Bellman inequality for the full upper minmax. Following that rule makes the bounded expected floor nondecreasing until the almost surely finite clock or departure. The clock pays at least the current floor less $h$, and a departure pays at least its actual successor's floor. Hence this behavior earns at least $m_i(s)-h$, and equilibrium earns at least as much. [Upper minmax and limiting Bellman equations](https://ratio.huji.ac.il/files/dp295.pdf) · [Auxiliary deadline construction](stationary-timeout-penalty.md)

Fix $h>0$. Suppose that along some $\lambda\downarrow0$ and equilibrium selections the maximum of $p$ stays bounded away from zero. Extract a joint limit $x,p,U,V$, and write $p_*>0$ for the limiting maximum. The equation $p=Q_xp$ forces every maximizing row to stay in the set of maximizers with probability one. Extend those rows by arbitrary all-live rows at the other states. Irreducibility forces the maximizing set to be all of $B$. Thus $p\equiv p_*$, $x$ is all-live, and the limiting recursion $U=Q_xU$ makes $U\equiv u\in K$. Apply condition 3 to $x,u$. If the resulting pure action has exit probability $d>0$ and conditional mean $R_i$, its limiting Bellman inequality is
$$
 u_i-hp_*\ \ge\ (1-d)(u_i-hp_*)+dR_i .
$$
Consequently $R_i\le u_i-hp_*<u_i$, contradicting condition 3. This proves that the maximum deadline probability tends to zero **at every stationary auxiliary equilibrium**, for fixed $h$.

## An elementary power bound

All constants below may depend on the fixed game and assigned payoffs. Take $0<h,\lambda\le1/2$, so all values under consideration have a common bound. Let $a(s)=1-\sum_yQ_x(s,y)$ and $a=\max_s a(s)$. There is a constant $C$ such that
$$
 \operatorname{osc}_B(V_i)\le C(\lambda+a)\quad\text{for small }a,\qquad
 p(s)\le C\lambda/a\quad\text{whenever }a>0 .
$$
To prove the first assertion, redirect the departure mass at every state to a fixed state of $B$, giving a stochastic matrix $\widehat P_x$. For all sufficiently small $a$, there are constants $L,\beta>0$ such that this chain hits any specified state within $L$ steps with probability at least $\beta$, uniformly over starts and $x$. Indeed at $a=0$ each matrix is irreducible. With $L=|B|$, each such finite-step hitting probability is positive and continuous in the rows. Compactness and the finite number of state pairs give a common positive lower bound, which persists on a neighborhood of $a=0$. Mean hitting times are then bounded by $L/\beta$. The Bellman recursion gives $\|V_i-\widehat P_xV_i\|_\infty\le C_0(\lambda+a)$, since redirection replaces at most $a$ mass of bounded payoff. Telescope this difference up to the first hit of a chosen state to obtain the oscillation bound.

For small $a>0$, aim the redirected chain at a state attaining $a$. Couple it to physical play until the first departure. On the event it hits the target within $L$ steps, either physical play has already departed or it arrives there before departure. The next move in the latter case departs with probability $a$. Thus a block of $L+1$ steps departs with probability at least $\beta a$, uniformly in its initial state. The physical time $T$ to departure has mean $O(1/a)$. For $a$ bounded away from zero, every $Q_x$ has spectral radius below one. Otherwise there would be a closed live communicating class. Its rows could be extended by all-live rows elsewhere, forcing that class to be all of $B$ and $a=0$. The fundamental matrix $(I-Q_x)^{-1}$ is continuous on the compact set where $a$ is bounded away from zero. Hence its row sums, the mean times to departure, are uniformly bounded there as well. Finally $p(s)=\mathbb E_s[1-(1-\lambda)^T]\le\lambda\mathbb E_sT$ for $a>0$.

It remains to bound incentives when $a$ is very small, since the exit probability in condition 3 may itself be arbitrarily small. Let $n$ be the number of players, $D=\sum_{s,i}|A_i(s)|$ and $\alpha>0$ the least positive exit probability of a pure joint profile at any state. Condition 3 and existence of all-live rows guarantee such a profile. Set
$$
 t=h^6,\qquad \delta_0=t,\qquad
 \delta_{j+1}=t\delta_j^n\ (0\le j\le D),\qquad
 A_h=\tfrac12\alpha\delta_D^n,\qquad \lambda=h^6 A_h.
$$
These quantities are fixed powers of $h$ times fixed positive constants. If $a>A_h$, the preceding bound gives $\max p\le Ch^6$. Suppose $a\le A_h$. Among the $D+1$ disjoint intervals $[\delta_{j+1},\delta_j)$ one contains none of the $D$ coordinate probabilities of $x$. Drop all probabilities below its upper endpoint $\delta_j$ and renormalize each row, obtaining $c$. Each coordinate mixed action retains at least one action when $h$ is sufficiently small, uniformly in $x$. The total deleted mass across all coordinate simplexes is at most $D\delta_{j+1}$. An exiting retained pure tuple would already have had mass at least $\delta_j^n$ under $x$, giving $a\ge\alpha\delta_j^n>A_h$. Thus $c$ is all-live.

Choose $s_0$ maximizing $p$, put $u=U(s_0)$, and apply condition 3 to $c,u$. The exposing action's exit probability against $c_{-i}$ is at least $\alpha\delta_j^{n-1}$, because at least one retained rival tuple gives positive departure probability. Switching the rival product to $x_{-i}$ changes its exit probability and unconditioned exit-reward numerator by at most $C_1\delta_{j+1}$, by coupling the retained and original coordinate distributions. Since $\delta_{j+1}=t\delta_j^n$, the resulting exit probability $d$ satisfies $d\ge\alpha\delta_j^{n-1}/2$, and its conditional mean satisfies $R_i\ge u_i-C_2t$, for all sufficiently small $h$.

The honest value at $s_0$ is $v_i=u_i-hp(s_0)$. All live values differ from $v_i$ by $O(\lambda+a)$. Apply the auxiliary Bellman inequality for the exposing action at its own launch state. Its continuation part is at least $dR_i+(1-d)v_i-O(\lambda+a)$, and the clock changes this bounded expression by $O(\lambda)$. Comparing with the launch state's value gives
$$
 d\big(hp(s_0)-C_2t\big)\le C_3(\lambda+a).
$$
Here $(\lambda+a)/d\le C_4\delta_D^n/\delta_j^{n-1}\le C_4\delta_j\le C_4t$. It follows that $\max p\le C_5t/h=C_5h^5$. Combining both cases gives $\max p\le h^4$ for sufficiently small $h$, for every stationary equilibrium at the prescribed power choice of $\lambda$.

## Return to physical play

Use the equilibrium products for $k=\lfloor h/\lambda\rfloor$ physical moves or until the first actual departure. The players need only the public date and states. Since $\lambda=o(h)$, for small $h$ we have $\lambda k\le h$ and $1-(1-\lambda)^k\ge h/4$. Coupling to the independent mathematical clock yields
$$
 \Pr_s(T>k)\le p(s)/[1-(1-\lambda)^k]\le4h^3 .
$$
Let the ideal parent pay $W_e$ at departure and $m(y)$ on surviving to the cutoff at state $y$. Its honest payoff differs from $V(s)$ by $O(\lambda k+\Pr_s(T>k))$. Indeed the coupled outcomes coincide on an early physical departure with no clock, and the other events have bounded costs. For any physical parent deviation, copy its behavior in the auxiliary game through $k$ on surviving histories. At each surviving cutoff history continue with an auxiliary best response, worth at least $m_i(y)-h$ conditional on that history. A clock in the first $k$ moves has probability at most $\lambda k$ under the deviation. Thus its ideal physical payoff is at most $V_i(s)+h+O(\lambda k)$, however likely this particular deviation makes survival. These estimates give the stated $O(h)$ terminal regret.

Replace each departure label by a finite witness whose honest payoff, best-response ceiling and timeout differ from its summary by at most $\xi$. The finite label set permits a common $\xi$. At any departure history the child resets at its actual successor. Its ceiling therefore bounds every continuation chosen conditional on that history, including histories reached only under a deviation. The honest payoff and each deviation ceiling change by at most $\xi$, so terminal regret increases by at most $2\xi$. Honest timeout is at most $q_*-\Delta+4h^3+\xi$ under the stated child bound. Taking $\xi\to0$ along with $h$ proves the claim.

## A two-state game with controlled live transitions and partial exits

Players 1 and 2 choose continue or quit. Player 3 chooses $L$ or $R$. If both potential quitters continue, the physical transition on the two live states is the corresponding row of
$$
 P_L=\begin{pmatrix}3/4&1/4\\1/3&2/3\end{pmatrix},\qquad
 P_R=\begin{pmatrix}1/4&3/4\\2/3&1/3\end{pmatrix}.
$$
If at least one quits, depart with probability $1/2$; otherwise stay at the launch state. Each departure is absorption at an actual reward vector in the unit simplex of $\mathbb R^3$. A solo quit by player 1 pays $e_1$ on $L$ and $e_3$ on $R$. A solo quit by player 2 pays $e_2$ on $R$ and $e_3$ on $L$. A double quit pays $e_3$. Here $e_i$ is the $i$-th unit vector. Any live-stage flow in the same simplex is allowed, including $e_3$ at every live profile.

All-live products prescribe both potential quitters to continue, while player 3 may choose any state-dependent mixture. Every resulting live kernel has positive entries and is irreducible. For any such product, fix either launch state and let $p_L$ be player 3's probability of $L$ there. Conditional on departure, the two own solo payoffs are $p_L$ and $1-p_L$, since the departure probability $1/2$ is independent of the signal. For $u$ in the simplex, $u_1+u_2\le1$. Therefore $p_L\ge u_1$ or $1-p_L\ge u_2$. The exposing player may change with the product. The example genuinely allows different live profiles and transitions, and the action used for exposure has a positive chance of returning live.

The seed condition follows in this game without knowing its uniform equilibrium. Take full physical finite-horizon Nash equilibria by backward induction from all states simultaneously. Each expected average payoff belongs to the simplex because every stage reward does. From each state and for each player it dominates the corresponding finite-horizon upper minmax, by the best-response property against the fixed rivals. Those finite-horizon minmaxs converge to $m_i(s)$. Along a common subsequence the equilibrium payoff vectors converge to $b(s)$ in the simplex with $b(s)\ge m(s)$. We can therefore take $K$ to be that simplex, and the theorem gives an ordinary uniform equilibrium payoff from each initial state. It supplies a sufficient class of games; existence of these return and payoff comparisons in an arbitrary reduced layer remains open.

## Why a single communicating product does not suffice

Consider two live states $A,B$, two players, and zero physical rewards everywhere. At $A$ both players choose stay or move. Two moves together take play to $B$; every other profile stays at $A$. At $B$ player 1 can return to $A$ or quit into a zero absorber, and player 2 has a dummy move. Take $K=\{(0,0)\}$ and $b=0$. The all-live product prescribing two moves at $A$ and return at $B$ alternates the states. Every all-live product also satisfies the departure comparison, since player 1 can quit at $B$.

Nevertheless, for every $h,\lambda>0$ with $\lambda<1$, the auxiliary game has a stationary equilibrium in which both stay at $A$ and player 1 quits at $B$. At $A$ a unilateral move has exactly the same transition and reward as staying, and the clock eventually pays $-h$ to each player. At $B$ quitting upon an opportunity pays zero, while returning leads to $-h$ for player 1. The deadline probability from $A$ equals one. The exposure at $B$ thus supplies no comparison inside the closed maximizing class $\{A\}$. The physical game itself has the zero uniform payoff.
