# Stochastic safe transitions and the curvature of continuation costs

Consider the [nonnegative recursive model and continuation-cost theorem](uniform-subgame-perfection-positive-cost.md). Live rewards are zero and permanent prizes lie in $[0,B]^I$. A safe tuple at a live state has zero absorption probability. Its transition is deterministic if its successor is almost surely one fixed live state.

**Theorem (paper proof).** In a counterexample with the fewest live states there is a nonempty group $L$ of live states, with a nonempty collection of safe pure tuples at every state of $L$, such that

* their transitions stay in $L$ and their union graph is strongly connected,
* each of these transitions is deterministic,
* at each state the connected components of the collection under single-coordinate changes are rectangles of actions, each with at most one nonsingleton factor.

In particular the [unrestricted target](uniform-subgame-perfection.md#exact-target) holds if the directed graph of **all deterministic safe transitions** is acyclic. It suffices that the game has no nonempty subset on which one can choose a deterministic safe transition staying inside at every state. The proof also gives a local Hessian test at critical prices that need not minimize the costs.

## 1. The cost inequality

For clarity, fix any smooth coercive functions $F_s:\mathbb R^I\to[\mu,\infty)$ satisfying the [continuation-cost inequality](uniform-subgame-perfection-positive-cost.md) with $\eta,\mu,c,b>0$. At state $s$ assign any vector to each feasible live record $e=(a,t)$, including those of prescribed probability zero. At a permanent successor use the true prize. Write $W$ for the resulting random vector under the current independent product $x$, $Y=\mathbb E W$, and
$$
Z_i(a_i)=\mathbb E_{a_i,x_{-i}}W_i-Y_i,\qquad
V=\sum_i\mathbb E_{x_i} Z_i^2 .
$$
The same assigned prices enter every override. Let $p_e$ be the honest mass of a live record, $H$ the absorption probability and $M$ the maximum of $F_t(w_e)$ over **all** feasible live records. There is a feasible live record at each state in the minimal counterexample. The inequality, whenever $Z_i\le\eta$ on every action and $|Z_i|\le\eta$ on the prescribed support, is
$$
F_s(Y)\le M+bV-\min\left\{\frac{\mu}{8},
\frac{\mu H}{2}+\sum_{e=(a,t)\ {\rm live}}p_e(M-F_t(w_e))
     +c\,\mathbb E\|W-Y\|^2\right\}. \tag{1}
$$

## 2. Local structure at a common critical price

Let $D$ be a nonempty set of pending states. Give every live successor in $D$ price $w$ and every other live successor $t$ a fixed price $x_t$. Suppose
$$
F_s(w)=a,\qquad DF_s(w)=0\quad(s\in D),\qquad
F_t(x_t)\le a\quad(t\notin D).
$$
For every outside state require either strict inequality or $x_t\ne w$. Thus in particular the argument applies when all outside costs are strictly lower. A relative departure means absorption or a transition outside $D$. Let $q$ be its probability. A product with $q=0$ is relatively safe. At a pending state consider Nash products for the one-stage game with these prices.

**Local lemma.** Every relatively safe Nash product lies in a rectangle of relatively safe pure tuples whose entire product face consists of Nash products. On that face all actions outside the corresponding factor are strictly suboptimal with a uniform positive gap, and have positive relative departure probability. The faces so obtained at a state are identical or disjoint.

To prove the lemma, let $K\ge1$ bound the distances of the prizes and outside prices from $w$. Write $q_i(d_i)$ for the relative departure probability under an override. Then
$$
\|Y-w\|\le Kq,\qquad
|Z_i(d_i)|\le K(q_i(d_i)+q),\qquad
\mathbb E_{x_i}|Z_i|\le2Kq .
$$
For $q<1$ we have $M=a$ because an honest successor is pending. For small enough $q$, the second term in the minimum in (1) is at least $\lambda q$ for some $\lambda>0$ uniform across the pending states and products. Indeed true absorption contributes $\mu H/2$. A successor of strictly lower cost contributes its cost difference times its mass. An outside successor at equal cost contributes at least $c\|x_t-w\|^2/4$ times its mass via the variance, since $Y\to w$ as $q\to0$. There are only finitely many outside states. Decrease the upper bound on $q$ so that $\lambda q\le\mu/8$.

Choose $0<\gamma<\eta$ with $2b|I|K\gamma<\lambda/2$. Whenever all row gains are at most $\gamma$ and supported absolute gains at most $\gamma$, we have $bV\le2b|I|K\gamma q$. On the other hand $F_s(Y)=a+o(q)$ by criticality and the bound on $\|Y-w\|$. Thus **no sufficiently small positive $q$ is possible** under these score bounds.

At a relatively safe Nash product $x$ put $D_i^x=\{d_i:q_i(d_i)=0\}$, using the fixed rivals $x_{-i}$. If a tuple in $\prod_i D_i^x$ could depart, mix each of its actions into the corresponding prescription with a common small probability. The relative hazard would be positive and tend to zero. All row gains are at most $o(1)$ and all supported absolute gains are $o(1)$, since the added actions and the old support are tied at $x$. This contradicts the preceding exclusion. Hence the whole rectangle is relatively safe.

At **any** relatively safe Nash product, an action of positive relative hazard must have $Z_i<-\gamma/2$. Otherwise mixing that single action in with small positive probability would again violate the exclusion. In the product face on the $D_i^x$, the set where all outside actions have gains at most $-\gamma/2$ is nonempty and closed. At each such point every in-factor action yields the common price, so it is a Nash product. Every outside action there has positive relative hazard, since zero hazard would give zero gain. The strict gap just proved makes this set relatively open. Connectedness gives the whole face. Its factors can therefore be recovered at every point as precisely the actions of zero relative hazard, proving the disjointness claim. Two relatively safe pure Nash tuples differing in one coordinate belong to the same face by this recovery, and each rectangle is connected under single-coordinate changes.

## 3. A second derivative test

Write $A_s(z)=z^\top D^2F_s(w)z$. At a relatively safe Nash product in the local lemma, give each supported record $e=(a,t)$ a vector $z_e$ and perturb its price to $w+\theta z_e$. Keep the other prices fixed. Let $Z$ denote the vector equal to $z_e$ at that record, and put $\bar z=\mathbb E Z$. Here $Z$ is a price perturbation, distinct from the action scores $Z_i(a_i)$ of Section 1. Then
$$
\begin{aligned}
A_s(\bar z)\le{}&
 \sum_{e=(a,t)}p_e A_t(z_e)-2c\,\mathbb E\|Z-\bar z\|^2\\
&+2b\sum_i \mathbb E_{x_i}
        \big(\mathbb E[Z_i\mid a_i]-\bar z_i\big)^2 .
\end{aligned}\tag{2}
$$
Indeed the row bounds hold for all sufficiently small $|\theta|$ by continuity and the Nash inequalities at zero. All supported successor costs tend to $a$, and $M\to a$, so the cap $\mu/8$ is inactive. Since $H=0$, the maximum cancels exactly against the sum of gaps in (1). The supported action scores are $\theta(\mathbb E[Z_i\mid a_i]-\bar z_i)$. Taylor expansion at the common critical price, division by $\theta^2/2$ and passage to the limit give (2).

Form the graph of transitions of all the relatively safe pure Nash tuples on $D$. Let $L\subset D$ be a strongly connected set closed under these transitions, with at least one such tuple at each of its states. For fixed $z$, put every $z_e=z$ in (2). Then $A_s(z)\le\sum_{e=(a,t)}p_e A_t(z)$. At a maximizing state of $L$ equality of values propagates to all successors under every such tuple, hence to all of $L$. Thus the Hessians coincide there.

If any of these pure tuples has two different successors of positive probability, take $z_e=\xi_e z$ with a nonconstant centered real variable $\xi_e$ on its successor records. The supported action scores vanish. The same choice with vanishing supported action scores is possible if any face at a state of $L$ has two nonsingleton factors. Mix fairly between two actions in each of those two factors and use pure choices elsewhere. Let $\xi_e$ be the product of the two independent fair signs encoded by the action choices. It has zero conditional mean given any player's action, and all supported successors stay in $L$. In either case (2) gives
$$
                D^2F_s(w)\ \succeq\ 2c\,{\rm Id}\qquad(s\in L). \tag{3}
$$
In particular such a closed group at a common critical price cannot have a negative or zero direction of the common Hessian.

## 4. Finding a closed group at global minima

Assume now a minimal counterexample and take the functions supplied by the cost theorem. Put $a_s=\min F_s$ and $a=\max_s a_s$. For each $s$ let $x_s$ be the lexicographically greatest vector among the minimizers of $F_s$, using a fixed coordinate order. The minimizer set is nonempty and compact by coercivity, so successive coordinate maximizations give this vector. Among states with $a_s=a$, take $w$ to be the lexicographically **least** of these $x_s$, and let $D$ consist of the states attaining both $a$ and $w$.

Give live successors their prices $x_t$. At $s\in D$ take any Nash product for these prices. Its cost inequality has $V=0$, $M\le a$ and $F_s(Y)\ge a$. Thus $M=a$, $H=0$, and every supported successor has price $Y$ and cost $a$ by the variance and cost gap terms. Also $Y$ minimizes $F_s$. For every supported successor $t$ we therefore have, in lexicographic order,
$$
                 w=x_s\ \ge Y=x_t\ \ge w .
$$
Here $a_t=a$ because $x_t$ minimizes $F_t$. This proves that all these products stay in $D$. The local lemma applies since any outside state with cost $a$ has a different $x_t$. The finite one-stage games have Nash products, so the graph in Section 3 has an outgoing edge at every state of $D$. Choose a sink strongly connected component $L$ of this graph. The pure tuples from the local lemma at states of $L$ are the collections in the theorem.

From now on vary the common price $v$ only in $L$. Keep every other live price at the fixed $x_t$, including $x_t=w$ on $D\setminus L$. At $s\in L$ let $d$ be any of the chosen pure tuples. Call a unilateral change a departure if it has positive probability $q$ of absorption or of leaving $L$. Every such change has strictly negative gain at $w$. Indeed an in-factor action would give another chosen pure tuple, whose transitions stay inside $L$. All other actions have the strict gap from the local lemma. Conversely a unilateral change with zero departure probability is tied at $w$.

At least one departure exists among the chosen tuples. Otherwise choosing one of them at every state of $L$ would keep every unilateral alternative inside $L$. Such a protected set is [excluded by minimality](uniform-subgame-perfection-positive-residual.md#7-scope-and-remaining-implication), since one can play these tuples forever and freeze the set at zero in the smaller game. After an off-path joint move out of the set one can restart the smaller game at the actual successor.

## 5. Convexity on the whole price region

For each departure let $R$ denote the conditional mean vector on absorption or leaving $L$, using the fixed outside prices and true prizes. A departure by $i$ has gain $q(R_i-v_i)$ at the varied prices. For each $i$ with a departure let $\ell_i$ be the maximum $R_i$ over its departures at all chosen tuples and states of $L$. Define
$$
             P=\{v\in\mathbb R^I:v_i\ge\ell_i
                  \text{ for each }i\text{ with a departure}\}.
$$
The strict gap gives $w\in{\rm int}\,P$, and $P$ has nonempty boundary. All chosen tuples are Nash products throughout $P$.

For each $v\in P$, the numbers $F_s(v)$ on $L$ have a common value $F(v)$. To see this, choose a state in $L$ maximizing the value. Since all these costs are at least $a$ and outside costs are at most $a$, the maximum $M$ in (1) at this state is at most that maximizing value. Every chosen tuple there gives $Y=v$, $V=0$, $H=0$. Thus every supported successor must attain the same cost. Propagation along the strongly connected graph proves the claim. Use any one $F_s$ on $L$ as a smooth extension of $F$. All their derivatives agree on $P$ by continuity from the interior.

Suppose one chosen tuple has a stochastic transition, or one of the chosen faces has two nonsingleton factors. The perturbation with $\xi_e z$ in Section 3 works at **every interior price** $v$ of $P$. All supported costs equal $F(v)$ at $\theta=0$, the outside costs are at most $a\le F(v)$, and the cap in (1) is again inactive for small $|\theta|$. Although $v$ may be noncritical, the linear terms cancel because the derivatives of the costs agree throughout $L$ and $\mathbb E\xi_e=0$. Thus $D^2F(v)\succeq2c\,{\rm Id}$ throughout the interior and by continuity on $P$. In particular $F$ is strongly convex on this convex region, with unique minimum at $w$.

For any $v\in\partial P$ and any binding coordinate $i$, take an attaining departure at a state $s$ and pure tuple $d$. Let $i$ use that departure with probability $\theta>0$, otherwise playing $d_i$, with all rivals playing $d_{-i}$. The output is $Y=v+\theta q(R-v)$. Player $i$ is indifferent on its support. The rivals are pure, so $V=0$. All row upper bounds hold for small $\theta$ by continuity from the Nash tuple. We have $M=F(v)$, and $F(v)>a$ since $v\ne w$. Each unit of mass that leaves $L$ thus costs at least $\min(\mu/2,F(v)-a)>0$ in the expression inside the minimum in (1), counting absorption separately. Dividing by $\theta q$ and taking the limit yields
$$
                   DF(v)(R-v)<0,\qquad R_i=v_i. \tag{4}
$$
This uses the smooth extension $F_s$ even if $Y$ leaves $P$.

By coercivity choose a minimum $v$ of $F$ on $\partial P$. With exactly one binding coordinate, the direction in (4) is tangent to that face, contradicting minimality. With at least two binding coordinates every free partial derivative is zero and each inward partial derivative is nonnegative, since one can increase a single binding coordinate and stay on the boundary. Thus $DF(v)(w-v)\ge0$. Convexity instead gives $DF(v)(w-v)\le F(w)-F(v)<0$. The contradiction proves both exclusions in the theorem.

Finally, the absence of deterministic safe cycles is inherited when one freezes a set of live states at permanent prizes. Indeed a deterministic safe transition in the smaller game already had that same live successor in the original game. To apply the cost theorem within the acyclic class, take a counterexample with the fewest live states **in that class**. The only minimality steps are freezing a nonempty set at its solved root prices in the [cost construction](uniform-subgame-perfection-positive-cost.md#3-the-consequence-of-minimality) and freezing a protected set at zero, both of which preserve acyclicity. The deterministic transitions in the resulting finite nonempty $L$ have a directed cycle, a contradiction. $\square$
