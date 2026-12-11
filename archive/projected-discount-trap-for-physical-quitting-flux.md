# Projected discount at a minimum of a physical quitting-mode separator

Use the ordinary quitting game and physical mode space of the [quitting-flux criterion](hybrid-quitting-flux.md). Let $r^j=r(\{j\})$ denote a singleton prize vector, $s_i=r_i^i$ the solo price, $c$ the perpetual waiting reward, and $m$ the physical independent-opponent upper minmax. Write $K$ for the convex hull of all nonempty coalition prizes and $P=K\cap\{v:v\ge m\}$. In the static game $G(w)$ all waiting pays $w$. Suppose at least one player has $c_i<s_i$, and a continuously differentiable $\phi$ has strictly positive generator on every physical mode. Thus

$$
 \phi(w)>\phi(v)\quad\text{at each positive-hazard edge }(v,p,w),
 \qquad D\phi(v)[v-r^j]>0\quad\text{when }v\in P,\ v\ge s,\ v_j=s_j .
$$

**Claim.** Every minimizer $v$ of $\phi$ over $P$ has $v\ge s$, and all waiting is the only Nash product in $G(v)$. For any step size $a>0$, the floor-preserving projected descent $T(x)=\Pi_P(x-a\nabla\phi(x))$ fixes each such $v$. Consequently the gradient-adapted discount auxiliary game has the spurious all-wait fixed point $(0,v)$ for every discount weight. If some coordinate ties at $v$, there is a nonzero nonnegative weight supported on the doubly binding set

$$
 J(v)=\{i:v_i=m_i=s_i\}
$$

that strictly loses on **every** singleton whose owner ties its solo price at $v$. In particular the graph $j\to i$ for $r_i^j<s_i$ has a directed cycle on $J(v)$.

## The physical floor and the projected fixed point

Against a fixed independent rival product $p_{-i}$ with positive exit probability, the best stationary-opponent response value equals $\max(Q_i(p_{-i}),B_i(p_{-i}))$, where $Q_i$ is the immediate quit payoff and $B_i$ the conditional rival exit payoff when $i$ waits. A planned quit date earns a convex combination of these two numbers. Immediate quit and perpetual waiting attain the endpoints. All deviations face the same geometric rival exit bound, so this is also the long-horizon upper bound against those stationary rivals. In particular the maximum is at least $m_i$. With no rival hazard, always-wait rivals give $m_i\le\max(c_i,s_i)$.

If $w\in P$, any Nash product of $G(w)$ gives a before-date value in $P$. An immediate quit with $Q_i\ge m_i$ proves the floor. If $Q_i<m_i$, waiting yields a convex combination of $w_i$ and $B_i\ge m_i$ when the rival hazard is positive, and yields $w_i$ when it is zero. The before-date value also belongs to $K$ by convexity. The same argument at $w=m-\eta\mathbf1$ gives equilibrium values at least $w$. There is positive hazard there because some $s_i>c_i$ and hence $s_i\ge m_i>w_i$. The conditional exit prize of such an equilibrium therefore dominates $m-\eta\mathbf1$. Compactness of $K$ as $\eta\downarrow0$ proves that $P$ is nonempty.

Fix a global minimizer $v$ on $P$. Were a Nash product in $G(v)$ to have positive hazard, its before-date value $y\in P$ would satisfy $\phi(y)<\phi(v)$. Thus every static Nash product is all waiting, which entails $v\ge s$. For each $y\in P$, the segment from $v$ to $y$ is feasible and $D\phi(v)[y-v]\ge0$. This is exactly the Euclidean projection condition $\Pi_P(v-a\nabla\phi(v))=v$ for every $a>0$.

In the artificial game with continuation $(1-\delta)x+\delta T(x)$, the mark equation at hazard $h>0$ has the form

$$
 h(x-R) = \delta(1-h)(T(x)-x),
$$

where $R$ is the conditional exit prize. Choosing the gradient step downhill aims to conflict with the strict generator at a vanishing-hazard mode. At $(p,x)=(0,v)$ the mark equation holds exactly at every $\delta$, and all waiting is Nash in $G(v)$. The construction therefore cannot exclude all artificial all-wait roots. This obstruction uses strict monotonicity on the actual finite modes, in addition to the derivative on diffuse ones. At a minimizer with $v_i=s_i$ for some $i$, any floor-preserving tilt with nonpositive first-order drift must fix $v$ if the minimum is first-order strict, in the sense that $D\phi(v)[y-v]>0$ for every $y\in P\setminus\{v\}$. The [related potential and degree calculation](hybrid-potential-barrier.md) treats artificial marks in the full prize hull and a sign condition on diffuse modes.

A seed satisfying $T_i(x)\ge m_i-\eta$ keeps every artificial fixed point above $m_i-\eta$. Otherwise an immediate quit is below $m_i$ and waiting strictly improves on $x_i$, since its continuation $(1-\delta)x_i+\delta T_i(x)$ exceeds $x_i$ and any conditional rival exit pays at least $m_i$. A seed in $K$ alone can lose this property. With two players take singleton prizes $(0,0)$ and $(1,0)$, pair prize $(0,0)$, and $c=(1,-1)$. Player one always earns one by waiting, so $m_1=1$. The constant seed $(0,0)\in K$ gives an artificial all-wait fixed point at $(0,0)$, below the physical floor.

## Separation on the doubly binding coordinates

Let $I(v)=\{j:v_j=s_j\}$ be nonempty and $B(v)=\{i:v_i=m_i\}$. For any probability $z$ on $I(v)$, put $R=\sum_j z_jr^j$. The zero-mode condition gives $D\phi(v)[R-v]<0$. If $R_i\ge v_i$ on every $i\in B(v)$, then $(1-t)v+tR$ belongs to $K$ by convexity and stays above all floors for sufficiently small $t>0$. Floors outside $B(v)$ have positive slack. The negative directional derivative would contradict minimality. In particular $B(v)$ cannot be empty. The compact convex hull of the vectors $(r_i^j-v_i)_{i\in B(v)}$, for $j\in I(v)$, is disjoint from the nonnegative orthant. Strict separation gives weights $u_i\ge0$, supported on $B(v)$, with

$$
 \sum_i u_i(r_i^j-v_i)<0\quad (j\in I(v)).
$$

For $i\in B(v)\setminus I(v)$ we have $m_i=v_i>s_i$. In the original game against a single rival $j$ quitting with stationary probability $\theta>0$, that player's best response is worth $\max(Q_i(\theta),r_i^j)$. Sending $\theta\downarrow0$ gives $m_i\le\max(s_i,r_i^j)$ and therefore $r_i^j\ge m_i$ for every $j\ne i$. Every summand on $B(v)\setminus I(v)$ is nonnegative because $j\in I(v)$. Removing these summands leaves strict negative inequalities and a nonzero weight supported on $J(v)$. For any $j$ in its support, the own singleton contribution is zero. Some other $i$ in its support must satisfy $r_i^j<s_i$. This defines a directed cycle in the finite support. The same separation shows that no probability on $J(v)$ gives nonnegative centered rewards on $J(v)$. Indeed every such mixture has strictly negative $u$-weighted reward. This is the local homogeneous obstruction in the [diffuse-or-atom dichotomy](semimonotone-or-feasible-atom.md).

More precisely, let $A$ be the centered singleton matrix restricted to $J(v)$. The separator gives $u^TAz<0$ for every probability $z$ on $J(v)$, so $\min_i(Az)_i<0$ throughout this simplex. Kakutani's theorem applied to the simplex on the minimizing rows gives a probability $z$ with $(Az)_i<0$ on its entire positive support. The doubly binding block therefore fails semimonotonicity.

**Special case.** Suppose $P$ has no vector strictly above every $s_i$ and the harmful-singleton graph on $\{i:m_i=s_i\}$ is acyclic. There is no strict separator, so the invariant-measure alternative of the quitting-flux criterion gives a uniform payoff. The argument also works if $|J(v)|\le1$ at every $v\in P$ weakly dominating $s$. A forest of undirected harm edges suffices when every edge has just one harmful direction. A reciprocally harmful pair is already a directed cycle. The conclusion in this special case overlaps the known non-$Q$ normal-matrix existence branch. If the normal singleton matrix were $Q$, the offset $-\mathbf1$ would give a singleton lottery strictly above all normal players' solo prizes. Every abnormal coordinate also strictly improves, since all rival singleton prizes there cover $m_i>s_i$. Hence the lottery would belong to $P$ and strictly dominate the solo vector.

**Example with neither elementary branch.** For any $n\ge3$, index owners cyclically. Singleton $j$ pays zero to $j$, $-(n-1)$ to $j-1$, and one to everyone else. On a pair, each quitter gets $-1$ if the other quitter's singleton would harm it and $-n$ otherwise. Nonquitters get one. On coalitions of size three through $n-1$, quitters get $-n$ and nonquitters one. The full coalition pays the zero vector. Give perpetual waiting reward $-n$ in each coordinate. Every $m_i\le-1$ by having the rival whose singleton harms $i$ quit certainly while all others wait. Every nonempty proper coalition has strictly negative total prize, so the only point in $P$ weakly above the solo vector is zero. At a product with certain exit some $j$ quits certainly. All actors other than $j$ and $j-1$ then strictly prefer to wait, earning one instead of a nonpositive amount. Player $j-1$ then strictly prefers to join $j$, earning $-1$ instead of $-(n-1)$. Given that join, $j$ strictly prefers to wait and earn one. Thus no certain-exit product is Nash for any continuation, and physical perpetual waiting also fails. This example has no homogeneous singleton balance since every singleton has total $-1$.
