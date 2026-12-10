# An invariant-measure criterion for ordinary quitting games

Research draft, November 29, 2026. This is a proposed characterization of one subclass of FC #7957. Universal feasibility of the criterion is open. The marked-arc construction and the block estimates below are paper arguments awaiting independent reconstruction. No Lean claim is made here.

## Game, payoff, and minmax

There is one live state. Player $i$ may continue or quit. At the first nonempty set $C$ of quitters the absorbing reward vector is $r(C)$. The forever reward is the live-stage vector $c$. Write $s_i=r_i(\{i\})$ and bound all coordinates by $M\ge1$. All mixed moves are independent. A strategy in the live state specifies a quitting probability at each date, since there is exactly one surviving public history of each length. A unilateral behavioral deviation against a fixed calendar has a distribution over first attempted quitting dates $n\in\mathbb N\cup\{\infty\}$. The randomization that selects this date is independent of the opponents' draws.

Against a fixed opponent calendar let $b(n)$ be the terminal-or-forever payoff from attempt date $n$, and $g(k)$ the expected stage-$k$ payoff from always continuing. Bounded convergence gives $g(k)\to b(\infty)$. If the absorbing reward starts on the quitting stage, the expected stage-$k$ payoff for deviation $n$ is $b(n)$ when $k\ge n$ and $g(k)$ when $k<n$. Hence the supremum of the $N$-average deviation payoff is bounded by
$$
 \sup_n b(n)+N^{-1}\sum_{k=1}^N(g(k)-b(\infty))_+ .
$$
If the quitting stage itself pays a different bounded stage reward, the average error is at most $2M/N$. The honest averages converge for every fixed calendar. Thus terminal $\eta$-equilibria at arbitrarily small $\eta$ imply the single-profile, all-sufficiently-large-horizons equilibrium payoff assertion, using a convergent subsequence of honest payoff vectors. The converse follows by fixing each deviation and letting $N\to\infty$. Absorbing initial states have their fixed rewards.

For fixed independent rival probabilities $u$, let $h_-(u)$ be the chance of a rival quit, $Q_i(u)$ the payoff from quitting now, and $B_i(u)$ the payoff conditional on a rival quit if $i$ continues, defined for $h_->0$. The terminal minmax $m_i=\inf_{x_{-i}}\sup_{x_i}\gamma_i(x_i,x_{-i})$ satisfies
$$
m_i=\min\left\{\max(c_i,s_i),\
  \inf_{u:h_-(u)>0}\max(Q_i(u),B_i(u))\right\}.                 \tag{1}
$$
Use $+\infty$ for an empty infimum. Constant rival calendars give the upper bound, since for positive hazard every attempt-date payoff interpolates between $Q_i$ and $B_i$ and waiting forever gives $B_i$. For the lower bound denote the right side by $m$. Against any rival calendar attempt quitting the first time $Q_i\ge m-\eta$. At each previous positive-hazard stage the rival absorption reward conditional on stopping is at least $m$. If the selected date is infinite and survival has positive limiting probability, then rival probabilities tend to zero, so $s_i=\lim Q_i\le m-\eta$. Since $m\le\max(c_i,s_i)$ the forever reward is at least $m$. These cases give at least $m-\eta$ for every $\eta>0$. Thus a fixed stationary rival calendar can punish any designated player at $m_i+\eta$. Formula (1) specifies the real constants by first-order real formulas for rational game data.

## The criterion

Write $P=\operatorname{conv}\{r(C):C\ne\varnothing\}\cap\{v:v_i\ge m_i\ \forall i\}$. For product move $p$ let $\pi_C(p)$ be its probability of the exact coalition $C$ and $h=1-\pi_\varnothing(p)$. Write $G(w)$ for the one-shot game paying $w$ when all continue and $r(C)$ otherwise. Consider three possibilities.

1. $c_i\ge s_i$ for every player.
2. There is a product Nash equilibrium $p$ of $G(m)$ with $h=1$, where $m=(m_i)_i$. No joint attainability of this artificial continuation is needed.
3. There is a probability measure on the following compact mode space annihilating every generator below.

A positive mode is $(v,p,w,b)$ with $v,w\in P$, $h>0$, $b_C=\pi_C(p)/h$ for $C\ne\varnothing$, $R(b)=\sum_C b_C r(C)$, $v=(1-h)w+hR(b)$, and $p$ Nash in $G(w)$. A zero mode has $p=0$, $w=v\in P$, $b$ supported on singleton coalitions, weights $z_i=b_{\{i\}}$, and
$$
 v_i\ge s_i,\qquad z_i>0\ \Longrightarrow\ v_i=s_i .
$$
These two sets together form a compact space $E$. For a sequence of positive modes with $h\downarrow0$, all $p_i\le h$, conditional mass on simultaneous quits is $O(h)$, and positive limiting $z_i$ implies $p_i>0$ eventually. In a Nash stage, quitting now gives at most $v_i$ and gives exactly $v_i$ for $p_i>0$. Passing to the limit yields the zero-mode conditions. All estimates use constants depending only on the game.

For each polynomial $\phi$ on payoff space set
$$
 G_\phi(e)=
 \begin{cases}
 (\phi(w)-\phi(v))/h,&h>0,\\
 \nabla\phi(v)\cdot(v-R(b)),&h=0 .
 \end{cases}                                                    \tag{2}
$$
Since $(w-v)/h=w-R(b)$, the generator extends continuously across $h=0$. The measure condition is $\int_E G_\phi\,d\mu=0$ for all polynomials. Equivalently there is no polynomial with $G_\phi>0$ throughout $E$. Indeed weak-* compactness reduces infeasibility to finitely many polynomial moments; separation of zero from their compact convex moment range supplies a linear combination strictly positive on $E$. If $E$ is empty the obstruction is vacuously satisfied. Uniform $C^1$ polynomial approximation on a bounding box permits all compactly supported smooth payoff tests. It follows, for instance, from the multivariate Bernstein approximants and the finite-difference formula for their first partial derivatives.

**Proposition.** The ordinary quitting game admits the uniform equilibrium payoff in FC #7957 if and only if at least one of 1–3 holds.

## Necessity from arbitrary approximate Nash profiles

Take true terminal $\varepsilon$-Nash profiles with $\varepsilon\downarrow0$. If 1 fails fix $j$ with $d=s_j-c_j>0$. Write $H_n=\prod_{k\le n}(1-h_k)$, $H_0=1$, and $v_n$ for the true honest continuation before stage $n$. Let $W_{in}$ be the supremum of the terminal payoff against the prescribed rivals from stage $n$ onward. At each date with positive honest reach,
$$
 H_{n-1}(W_{in}-v_{ni})\le\varepsilon.                           \tag{4}
$$
The deviation follows the honest calendar to stage $n$ then switches to any suffix best response up to arbitrary precision. Always $W_{in}\ge m_i$. Also $W_{in}\ge Q_{in}$ and $W_{in}\ge C_{in}(W_{i,n+1})$, where $C_{in}(u)$ is the payoff from pure continuing with continuation $u$ if all rivals continue. These follow simply by choosing that action and then approaching the supremum. The honest recursion is exact.

If $H_\infty=\lim H_n>0$, the probabilities of any subsequent opponent quit tend to zero on the surviving tail, $v_n\to c$ and $Q_{jn}\to s_j$. Applying (4) to immediate quitting and taking limits gives $H_\infty d\le\varepsilon$. For small $\varepsilon$ there is therefore a first stage $K$ with $H_K\le\sqrt{\varepsilon}$. Through stage $K$, (4) gives $W_{in}-v_{ni}\le\sqrt{\varepsilon}$, so
$$
 v_{ni}\ge \max\{Q_{in},C_{in}(m_i),C_{in}(v_{n+1,i})\}-\sqrt{\varepsilon}.
                                                                    \tag{5}
$$
If a sequence of stages through these cutoffs has $h\to1$, pass to a convergent subsequence of product moves. The honest recursion and boundedness give $v\to\sum_{C\ne\varnothing}\pi_C(p)r(C)$ at the limit. Inequality (5) gives both pure Nash comparisons in $G(m)$ and hence 2. Otherwise for all sufficiently small errors these selected stages satisfy $h\le1-\kappa$ for some $\kappa>0$. Consequently $H_K\ge\kappa\sqrt{\varepsilon}$. All selected promise endpoints, including the last, lie above $m$ up to $\sqrt{\varepsilon}/\kappa$ by (4). Their distance from the absorbing hull tends to zero since the conditional chance of no eventual quit is at most $H_\infty/H_K\le\sqrt{\varepsilon}/(d\kappa)$. Finally $A_\varepsilon=\sum_{n\le K}h_n\to\infty$, since $-\log H_K\to\infty$ and $-\log(1-h)\le h/\kappa$ in this range.

One further estimate controls tiny probabilities for actions that are strictly suboptimal. Applying the honest recursion and the two Bellman inequalities for $W$ gives
$$
 W_{in}-v_{ni}\ \ge\
 p_{in}(W_{in}-Q_{in})+(1-h_n)(W_{i,n+1}-v_{n+1,i}).
$$
Multiply by $H_{n-1}$ and sum to get
$$
 \sum_{n\le K} H_{n-1}p_{in}(W_{in}-Q_{in})\le\varepsilon.          \tag{6}
$$
The controlled residual is nonnegative at every stage.

Give positive stages through $K$ mass $h_n/A_\varepsilon$ at $(v_n,p_n,v_{n+1},b_n)$ and take a weak limit in a common compact ambient space. Its positive-hazard modes satisfy the one-shot pure deviation constraints by (5), and its diffuse modes have only singleton mass, $v=w$, and $v_i\ge s_i$ by the immediate-quit constraint. All endpoints belong to $P$ in the limit by the two bounds following (5). To obtain diffuse support indifference one needs (6), since the calendar need not be sequentially perfect. In fact $h_n b_{n,\{i\}}\le p_{in}$, $W_{in}\ge v_{ni},Q_{in}$ and $H_{n-1}>\sqrt{\varepsilon}$. Hence the empirical integral of the continuous nonnegative function
$$
  b_{\{i\}}\big(v_i-Q_i(p_{-i})\big)_+
$$
is at most $\sqrt{\varepsilon}/A_\varepsilon$. Its integral in the limit is zero, so $z_i>0$ entails $v_i=s_i$ on almost every zero mode. Thus the limit is supported on $E$. Formula (2) extends continuously to the ambient promise-consistent graph also before imposing the floor and incentive restrictions. Its empirical integral telescopes to $(\phi(v_{K+1})-\phi(v_1))/A_\varepsilon$. Zero-hazard stages have identical before and after promises and can be omitted. The limiting probability satisfies 3.

**Literature boundary.** The published absorption-path theorem characterizes equilibria through sequentially perfect absorption paths outside its elementary branches. Its discrete and continuous move conditions motivate the two parts of $E$. Equations (4)–(6) above use arbitrary approximate Nash calendars directly and do not invoke a conversion of approximate one-stage perfection into control of forever deviations. This distinction matters when a player can have a higher forever payoff than her solo reward. For example, with one player, $c=1$, $s=0$, and quit probability $1/2$ on each date, every one-shot deviation with the honest continuation has gain zero while always continuing earns one. [Ashkenazi-Golan, Krasikov, Rainer and Solan, §§3–4](https://link.springer.com/article/10.1007/s10107-022-01807-6)

## Sufficiency and reconstruction of moves

Possibility 1 is implemented by always continuing. In 2 play the specified first move. If a sole certain quitter suppresses her quit and all rivals continue, her opponents use the stationary $\eta$-punishment from (1) thereafter. Only this player could unilaterally reach that live history. With two or more certain quitters no unilateral deviation can reach it. This gives terminal regret at most $\eta$.

Assume 3 and that 2 fails. Then every positive mode has $h<1$ by the same lowering-to-$m$ argument. Compactness even gives a uniform gap from one. It is crucial to reconstruct a single sequence of product moves: averaging the coordinates of two different positive modes at a vertex can give a product whose absorption law matches neither.

Embed $e=(v,p,w,b)$ as its vector of real coordinates. For $h>0$ put an arc of duration $h$ into finite-dimensional Euclidean space at
$$
 X(e,u)=((1-u)v+uw,\ y,\ ye,\ yu),\qquad y=h u(1-u),\quad 0\le u\le1 .
$$
At $y>0$ the last coordinates recover $e,u$ through division by $y$. Thus distinct arc interiors cannot intersect. All speeds $h^{-1}\partial_uX$ are bounded, by (2) and compactness of the mode labels. Put measure $\mu(de)du$ on arc interiors and the zero-mode mass on the vertex plane at $v$. On interiors set the velocity to the prescribed speed. On the plane disintegrate the zero-mode part over $v$ and give the vertex the velocity $(v-R(\bar z(v)),0,0,0)$, where $\bar z$ is the conditional mean of the singleton weights. At any such $v$ the set of permitted $z$ is convex. Extend this bounded Borel field arbitrarily by zero on unassigned points. For every smooth compactly supported test $\Psi$ in the ambient space, integration along each arc and the chain rule at vertices yield
$$
 \int \nabla\Psi\cdot B\,d\widetilde\mu=\int G_\phi\,d\mu=0,\qquad
 \phi(v)=\Psi(v,0,0,0).
$$
The constant time marginals $\widetilde\mu$ solve the continuity equation. The Euclidean superposition theorem gives a probability law on absolutely continuous solutions of the prescribed Borel ODE over $[0,1]$ with these marginals. Disintegrate by the initial point and concatenate this kernel on successive unit intervals. The equal endpoint laws preserve the marginals. The resulting typical trajectory stays in the compact marked graph (check rational times and continuity) and solves the ODE almost everywhere. [Ambrosio and Trevisan, Theorem 7.4](https://www.numdam.org/article/AFST_2017_6_26_4_729_0.pdf)

On each open excursion $y>0$, the recovered ratios are locally absolutely continuous, and their derivatives give $\dot e=0$, $\dot u=1/h$. Hence each complete excursion is an actual edge with its own product prescription and its full duration $h$. Drop any initial partial excursion. Vertex times form a closed set. At almost every such time the payoff coordinate $x$ satisfies $\dot x=x-R(z)$ for an admissible measurable $z$ there, by the time marginals and Fubini. On edge interiors the linear payoff interpolation has velocity $w-R(b)$. Thus $x$ is uniformly Lipschitz. All encountered vertices lie in $P$ by compactness. There are arbitrarily late vertex times because an excursion lasts at most one. Choose a segment of length $T$ from a vertex to a late vertex.

### Discretizing the finite segment

Fix $0<\delta<1/8$. Retain all edges of length $h>\delta$ as their exact product moves. There are finitely many. On the intervening pieces partition into blocks with vertex endpoints and length $L\le2\delta$: from the left endpoint take the first vertex at distance at least $\delta$, or finish at the right endpoint if closer. Each intervening excursion has length at most $\delta$, so this procedure works and produces a finite partition.

Write $A z=\sum_i z_i r(\{i\})$. On small-edge interiors use the constant probability weights $\zeta_i=p_i/\sum_jp_j$. On diffuse times use $\zeta=z$. For a whole small edge, $\|R(b)-A\zeta\|\le C h$: the probability of two or more quitters is $O(h^2)$, and the total marginal quit probability differs from $h$ by $O(h^2)$. At almost every block time $t$ we consequently have
$$
 \dot x(t)=x(t)-A\zeta(t)+O(\delta).
$$
Here $\|w-x(t)\|\le C h$ on each small edge. For the block $[a,d]$ play one independent mixed move with probabilities $\lambda_i=\int_a^d\zeta_i(t)\,dt$. They sum to $L$. Product expansion, the displayed derivative and the Lipschitz bound give
$$
 \left\|\mathbb E_{\lambda} G(x(d))-x(a)\right\|\le C\delta L.       \tag{3}
$$
Indeed the expected stage payoff equals $x(d)+\sum_i\lambda_i(r(\{i\})-x(d))+O(L^2)$, and integration gives $x(d)-x(a)=Lx(d)-\sum_i\lambda_i r(\{i\})+O(\delta L)$. Here the notation in (3) means expected payoff in the one-shot game with continuation $x(d)$.

There is a point in every positive-length block at which the one-stage solo lower bound holds to $C\delta$ simultaneously for all players. On diffuse times it holds exactly almost everywhere; on a small edge it holds at the initial vertex since $Q_i(p_{-i})=s_i+O(\delta)$. Uniform Lipschitz continuity transfers this bound to $x(a)$. Moreover if $\lambda_i>0$ there is a diffuse time or an active small edge in this block where $|x_i-s_i|\le C\delta$. On the edge use the equality $Q_i=v_i$ for a used quitting action. Thus $\lambda_i>0$ implies $|x_i(a)-s_i|\le C\delta$. The immediate quitting payoff under $\lambda_{-i}$ differs from $s_i$ by at most $C\delta$.

Let $C_i^*$ and $Q_i^*$ be the payoffs of pure continuing and pure quitting in this implemented block with continuation coordinate $x_i(d)$. Then $Q_i^*-x_i(a)\le C\delta$. In addition $C_i^*-x_i(a)\le C\delta L$. To see the second bound, (3) controls $(1-\lambda_i)C_i^*+\lambda_i Q_i^*-x_i(a)$. If $\lambda_i>0$ we have $|Q_i^*-x_i(a)|\le C\delta$, and $\lambda_i\le L<1/2$; the case $\lambda_i=0$ follows from (3) directly. On retained large moves both pure gains are nonpositive and the honest residual is exactly zero.

### The terminal continuation and uniform regret

Let $H$ be honest survival of the implemented prefix. On blocks $\prod_i(1-\lambda_i)\le e^{-L}$ and on large edges $1-h\le e^{-h}$, so $H\le e^{-T}$. Write $S_i$ for the product of $i$'s individual nonquit probabilities in this prefix, and $D_i=\prod_{\ell\ne i}S_\ell$ for survival under $i$ always continuing. If $i\ne j$ then $D_iD_j=H\prod_{\ell\notin\{i,j\}}S_\ell\le H$. Pick $j$ maximizing $D_j$. After a surviving prefix, $j$'s opponents employ the fixed stationary punishment from (1), and $j$ can be prescribed any move. Against $j$ this gives at most $m_j+\eta\le x_j(T)+\eta$. Every other player's probability of reaching this continuation under unilateral deviation is at most $\sqrt H$. The same reasoning covers a one-player game with no other players to bound.

With the reference endpoint $x(T)$ the honest error is at most $C\delta T$ by conditioning and summing (3). Replacing that endpoint by the actual continuation costs at most $2MH$. For a pure deviating date, sum the upper bounds for pure continuing along the prefix and charge the $C\delta$ immediate quitting error at most once. Weighting by rival survival can only decrease these upper error bounds. At timeout the extra error is at most $\eta+2M\sqrt H$. Consequently terminal regret from the actual honest payoff is at most
$$
 2C\delta T+C\delta+\eta+2M(e^{-T}+e^{-T/2}).
$$
This bounds every behavioral deviation via its first attempted quitting date. Choose arbitrarily large endpoint times $T$, then small $\delta,\eta$. The fixed-calendar bridge supplies horizon uniformity. This completes the proposed characterization.

## A geometric sufficient condition

If the always-continue branch fails and the absorbing reward hull has no point dominating $\max(m,s)$ coordinatewise, the game admits a uniform equilibrium payoff. The test is a finite linear feasibility problem once (1) supplies $m$.

First, $P$ is nonempty. For $\eta>0$ fix $w=m-\eta\mathbf1$ and choose a Nash equilibrium of the finite game $G(w)$. Some player $j$ with $s_j>c_j$ satisfies $m_j\le s_j$ by (1), so all-continue cannot be this equilibrium. For any player $i$, if $Q_i\ge w_i$ her best reply gives at least $w_i$. Otherwise $Q_i<m_i$, so either rival hazard is zero and continuing gives $w_i$, or $B_i\ge m_i$ by (1) and continuing again gives at least $w_i$. Hence the honest value $v\ge w$ and $v=w+h(R-w)$ with $h>0$. The conditional reward $R$ belongs to the absorbing hull and satisfies $R\ge m-\eta\mathbf1$. Compactness as $\eta\downarrow0$ gives a point of $P$.

Next, if $w\in P$, any Nash move in $G(w)$ gives $v\in P$. To check the floor, if $Q_i<m_i$ either no rival quits and continuing gives $w_i\ge m_i$, or $B_i\ge m_i$ and continuing gives a convex combination of $B_i,w_i$. If $Q_i\ge m_i$ the claim is immediate. The absorbing hull is convex, hence contains $v$. Under the stated assumption there is no $w\in P$ with $w\ge s$. Compactness of the graph of static Nash moves over $P$ thus supplies a uniform positive lower bound on $h$, since all-continue is Nash only at $w\ge s$. Starting at any $w_0\in P$, recursively take a Nash move with continuation $w_k$ whose honest value is $w_{k+1}$. Weight the resulting reverse-chronological edges by $h$ through the first $k$ steps, normalizing their sum to one. The denominator diverges and the generators telescope. A weak limit gives a measure in condition 3, proving the corollary. The argument does not establish a priority claim for this sufficient condition.

## Remaining problem

An invariant probability may be sought via its polynomial moments. A strictly positive dual polynomial plus failure of 1 and 2 would give a counterexample for the unrestricted strategy class. The argument provides neither such a game and polynomial nor a general existence theorem for the measure. In a game with several live states a continuing player can encounter many different public histories. The quit-date reduction and the inequality $D_iD_j\le H$ in this proof use the single-live-history structure.

Reproduction requires only equations (1)–(3) and the two linked papers. No search, build, or numerical certificate accompanies this note. Next action: independently check the suspension and discretization; then test analytic sign obstructions on the full semialgebraic mode set of a particular nonplanar game, retaining all positive product edges and the two elementary branches.
