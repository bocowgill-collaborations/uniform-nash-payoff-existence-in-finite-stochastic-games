# Amplified flow penalties at a unique terminal price

Consider a finite one-live-state stochastic game. Let $g_i(x)$ be its expected stage payoff on a date starting live, $e(x)$ its absorption probability, and $D_i(x)$ the expected absorbing prize multiplied by the absorption indicator. Let $H$ be the convex hull of the true conditional absorbing means at positive-hazard pure profiles, and let $m$ be the original asymptotic upper minmax vector. Suppose $H\cap\{u:u\ge m\}=\{v\}$. At rival product $y$ define
$$
K_i(y)=m_i+\max_{a_i}\{D_i(a_i,y)-e(a_i,y)m_i\}.
$$
The physical upper-minmax Bellman inequality gives $K_i(y)\ge m_i$. Fix $t\ge1$ and set $d_i(x)=(K_i(x_{-i})-g_i(x))_+$. Consider the auxiliary live-date reward $f_i^t(x)=m_i-t d_i(x)$. This reward is continuous in the product and concave in the actor's own mixture. It is used only in a stationary discounted fixed point.

## Payoff comparison

Write $\alpha=\delta/(1-\delta)$ for discount odds. Against fixed stationary rival mixtures a one-step deviation at continuation price $w$ has surplus $D_i-e w+\alpha(f_i^t-w)$. The own-action maximizers of this expression, with $w$ set to the stationary profile value $(D_i(x)+\alpha f_i^t(x))/(e(x)+\alpha)$, define a Kakutani correspondence on product simplexes. At a fixed point the largest surplus at its own price is zero. At any lower test price the stationary optimal value exceeds that price if some action has strictly positive surplus. Weak inequalities follow by continuity.

At each fixed $t$, all such stationary equilibria have limiting coordinate payoffs at least $m_i$ as $\alpha\downarrow0$. Fix a rival product and put $k=K_i-m_i$. When $k>\sqrt\alpha$, the action maximizing the physical transition surplus at $m_i$ attains $k$, and its bounded flow cost is $O_t(\alpha)$. Otherwise changing $K_i$ to $m_i$ in the clip changes every auxiliary current reward by at most $t\sqrt\alpha$. It suffices to check the resulting baseline clip. Write $\kappa$ for the maximal error of the true discounted minmax from $m_i$ at positive discount odds at most $\alpha t$, using the supremum if necessary. Physical minmax convergence gives $\kappa\to0$. Set $w=m_i-t\kappa$.

For each $\theta\in(0,1]$, use the original discounted upper-minmax Bellman inequality against this rival product at odds $\alpha t\theta$. Some pure action satisfies
$$
 D_i-e m_i+\alpha t\theta(g_i-m_i)\ \ge\ -\kappa(e+\alpha t\theta).
$$
Consequently its surplus $D_i-ew+\alpha(m_i-w+t\theta(g_i-m_i))$ is at least $(t-1)\kappa e+\alpha t(1-\theta)\kappa\ge0$. At $\theta=0$, use $k\ge0$. Minimax between the own mixed action and the scalar $\theta\in[0,1]$ provides one mixture with nonnegative surplus for all $\theta$. Minimizing over $\theta$ gives exactly the baseline clip. Restoring $K_i$ costs at most $t\sqrt\alpha$ in discounted value, uniformly in the rivals. This proves the lower bound. The fixed-point and baseline-clip arguments specialize the earlier [equal-floor calculation](equal-floor-terminal-teams.md).

Pass to a convergent sequence at fixed $t$. Let $q=\lim\alpha/(\alpha+e(x))$ and suppose $0<q<1$. The limiting conditional absorbing mean $U\in H$ satisfies $q(m_i-td_i)+(1-q)U_i\ge m_i$, where $d_i$ is evaluated at the limiting safe product. Thus $U=v$, every binding player has $d_i=0$, and $qt d_i\le(1-q)(v_i-m_i)$ for every player. If $q=1$, all $d_i=0$ at a safe product. In particular, if every safe product violates some live-flow cap, compactness gives $\eta=\min_{e(x)=0}\max_i d_i(x)>0$. Writing $A=\max_i(v_i-m_i)$, all limiting live weights then satisfy
$$
q\le \frac{A}{t\eta+A}.
$$
A strictly positive $\eta$ excludes a single stationary affordable product. The stronger absence of affordable safe occupations also excludes every such product. If the safe set is empty, compactness bounds the physical hazard away from zero.

## Sharpness and physical implementation

There are three players. The row player has actions $B,T,O$, the column player $L,R,O$, and the third player $C,Q$. If either of the first two plays $O$, absorb at $u=0$. Otherwise $T$ absorbs at $u=1,-1$ against $L,R$, respectively. At $B,C$ play stays live for either column. At $B,Q$ play absorbs at $u=-1,0$ against $L,R$, respectively. The absorbing vector is $(u,-u,1+u)$. On each date starting live the row and third payoffs are zero, and the column receives $2,-2,-4$ at $L,R,O$.

Each guard can force its limiting zero payoff by $O$, and faces an opponent with the same option. The third player's payoffs are nonnegative and the other two players can cap it at zero by repeating $B,L$. Thus $m=(0,0,0)$, and $H\cap IR=\{v\}$ with $v=(0,0,1)$. A safe product has $B,C$ with probability one and some probability $z$ of $L$. On it the row cap is $(2z-1)_+$, and the third cap is $1-z$. Both players receive zero actual flow at every such product. Any affordable safe occupation would therefore have to use only products with both caps zero. There is no such $z$.

Fix $t>1$. At each sufficiently small $\alpha$, put $p=2\alpha t$, let the row mix $T$ with probability $p$ and $B$ otherwise, let the column mix $L,R$ equally, and let the third choose $C$. This product has hazard $p$, conditional terminal mean $v$, and cap vector $(0,p,(1+p)/2)$. The auxiliary payoff coordinates are
$$
 V_1=0,\qquad V_2=-\frac{\alpha t p}{\alpha+p},\qquad
 V_3=\frac{p-\alpha t(1+p)/2}{\alpha+p}.
$$
The row actions all have centered score zero. At the chosen column mix the affine branch $-t(K_2-g_2)$ of its clip binds. This branch upper bounds the clipped reward for every column deviation. Under the affine branch the scores of $L,R$ have difference $-2p+4\alpha t=0$; the score difference between $O$ and the chosen mixture is $-(1-p)V_2-4\alpha t<0$. Therefore every column deviation satisfies the fixed-point inequality. The third player's score increment from $Q$ is $(1-p)(1/2-V_3)\le0$ when $t(1-p)\ge1$. Its auxiliary current reward is independent of its own action. These inequalities verify the stationary auxiliary equilibrium against every mixed action.

Here $q=1/(1+2t)$, so $tq\to1/2$. Along $\alpha\downarrow0$ and then $t\to\infty$, the third player's auxiliary value tends to $3/4$ while $v_3=1$. Thus the order $O(1/t)$ can be attained and a strictly slack coordinate can remain a fixed distance below its physical terminal price. A cutoff proof that uniformly bounds the accumulated cost by $O(\alpha t T)$ would require $eT\to\infty$ and $\alpha tT\to0$; these are incompatible on this branch because $e=2\alpha t$. The physical game itself has a uniform Nash equilibrium obtained by both guards choosing $O$. The calculation tests selection and error bounds for this route. It neither refutes the main conjecture nor excludes implementation of this example by a sharper comparison.

Paper calculation. No Lean proof or numerical search.
