# Two absorbing payoff types with one common continuation price

**Theorem.** In a finite one-live-state stochastic game, divide the players into two nonempty sets $K,J$. Normalize payoffs by individual positive affine transformations. All players in $K$ have common terminal utility $\theta$, and all players in $J$ have common terminal utility $\psi$. The functions $\theta,\psi$ are arbitrary. Write $h_i(a)$ for the normalized live payoff of a pure joint move $a$, including the period in which absorption occurs, and $m_i$ for player $i$'s true uniform upper minmax in these units. Define
$$
     M=\max_{j\in J}m_j,\qquad \ell(a)=\min_{j\in J}h_j(a).
$$
Assume that some member $j_*\in J$ has uniform upper minmax $M$ when its own live payoff is replaced by $\ell$ and its terminal utility stays $\psi$. Then the original game has a uniform Nash equilibrium payoff. There is no condition on the live payoffs of $K$. In particular the hypothesis holds if $J$ has one member, if all members of $J$ have the same live payoff function, or if a member attaining $M$ receives the lowest live payoff among $J$ at every pure move. Extra players with constant terminal payoffs may enter $K$ by the vanishing perturbation at the end of [the one-player exception theorem](one-opposed-player.md).

## Proof

Extend $h_i$ and $\ell$ multilinearly, taking expectations over pure moves. Use the common clipped live payoff $f_J(x)=\min\{\ell(x),M\}$ for each $j\in J$ and $f_i(x)=\min\{h_i(x),m_i\}$ for each $i\in K$. These are bounded continuous functions, concave and uniformly Lipschitz in each own mixed action. Absorbing rewards and the transition kernel stay physical.

Write $w(x)$ for the absorption probability, $D_i(x)$ for the unconditional terminal contribution $\mathbb E[u_i\,1_{\rm absorption}]$, $\lambda$ for the normalized discount rate, and $\beta=1-\lambda$. Both $w$ and $D_i$ are multilinear in the players' independent mixed actions. Against a stationary product the discounted payoff from stationary play is
$$
       V_i(x)=\frac{\lambda f_i(x)+\beta D_i(x)}
                         {\lambda+\beta w(x)}.                    \tag{1}
$$
Here $f_j=f_J$. A fixed $\lambda>0$ admits a stationary profile at which every $x_i$ maximizes (1) against $x_{-i}$: the payoff is continuous and its own-action upper level sets are convex, so Kakutani applies. The limits of the stationary upper minmax values in the individually minmax-clipped game equal the physical upper minmax by Step 2 of Solan's proof of Theorem 4.5. This applies separately to each $i\in K$ in its original game and to $j_*$ in its lower-envelope game, where its physical minmax is $M$. Therefore any limit $g_i$ of these equilibrium payoffs satisfies $g_i\ge m_i$ for $i\in K$, and $g_{j_*}\ge M$. The normalized utilities of the $J$-players coincide throughout this auxiliary game, so all $g_j$ equal the same number $G\ge M$. In particular $f_i(x)\le g_i$ and $g_i\ge m_i$ for every player. [Solan (1999), §7, Steps 1–2, and §8](https://www.math.tau.ac.il/~eilons/three.pdf)

Take a sequence $\lambda_n\downarrow0$. By subsequence extraction the corresponding products $x^n$, discounted payoffs $V_i^n$, and weights $q_n=\lambda_n/(\lambda_n+\beta_n w(x^n))$ have limits $x,g_i,q$. For each player and pure unilateral action, if $w(x_{-i},a_i)>0$, the stationary pure response to $x_{-i}^n$ has discounted payoff tending to its conditional terminal payoff by (1). Optimality therefore bounds this terminal payoff by $g_i$. Together with $g_i\ge m_i$ this gives the physical one-action cap inequalities in Theorem 4.5(a).

If $w(x)>0$, then $g_i=D_i(x)/w(x)$. This is a weighted mean of the individual pure response terminal payoffs with positive absorption, over support actions of $x_i$, and each is at most $g_i$. Hence all positive-weight terms equal $g_i$. Solan's Lemma 5.2 supplies a uniform equilibrium payoff. If $q=1$, necessarily $w(x)=0$ and $g_i=f_i(x)\le h_i(x)$ for all players, since $\ell(x)\le h_j(x)$. In this case the one-action caps imply that $x$ is individually rational for its true live payoff $h(x)$, and Solan's Lemma 5.1 applies. [Solan (1999), pp. 677–678](https://www.math.tau.ac.il/~eilons/three.pdf)

It remains to treat $w(x)=0,\ q<1$. We give the local identities because changing the clipping threshold requires checking the data used in [the payoff selection proof](one-opposed-player.md). For each $n$ take the conditional distribution of the joint move and absorbing label at $x^n$, given absorption. Extract a convergent subsequence. At an absorbing joint move, mark the players whose actions lie outside the supports of their corresponding $x_i$. Every such move has a subset of marked changes forming a minimal absorbing neighbor $e=(S_e,a^e_{S_e})$ of $x$. If the marked set properly contains $S_e$, its probability is $o(w(x^n))$: the probability of its changes in $S_e$ is bounded above by a fixed multiple of $w(x^n)$ because completing them with suitable support actions gives absorption with probability bounded below, and the extra marked action has probability tending to zero. Finiteness then shows that the limiting conditional law assigns all mass to minimal marked sets. Denote its mass on each neighbor by $\mu_e$. For a positive-mass neighbor, the conditional mean terminal rewards equal its usual rewards $u_i(e)$ evaluated at the remaining product $x_{-S_e}$ and conditioned on absorption. This follows by convergence of the finitely many support-action probabilities and positivity of the denominator. Write $\bar u_i=\sum_e\mu_e u_i(e)$. Equation (1) gives $g_i=q f_i(x)+(1-q)\bar u_i$, so $\bar u_i\ge g_i$.

For the own-action conditional ties, fix a player and set
$$
 R^n_i(a)=\beta_n[D_i(a,x^n_{-i})-V_i^n w(a,x^n_{-i})].
$$
By (1), $x_i^n$ maximizes the function $y\mapsto\lambda_n f_i(y,x^n_{-i})+R_i^n(y)$, where $R_i^n$ is linear in $y$. Small transfers in each direction between two supported actions, and the uniform own-action Lipschitz bound, give $|R_i^n(a)-R_i^n(a')|\le C\lambda_n$ for every pair of supported actions. Their weighted average $R_i^n(x_i^n)=\lambda_n(V_i^n-f_i(x^n))$ is $O(\lambda_n)$. Hence $R_i^n(a)=O(\lambda_n)$ for every supported action, even one with vanishingly small weight. For a rare action $a$ specifying a positive-mass neighbor, $x_i^n(a)w(a,x^n_{-i})/w(x^n)$ has a positive limit, the total mass of neighbors specifying this action. Since $q<1$, $w(x^n)/\lambda_n$ stays bounded below away from zero, while $x_i^n(a)\to0$. Thus $w(a,x^n_{-i})/\lambda_n\to\infty$. Dividing the bound on $R_i^n(a)$ by this hazard yields
$$
             \mathbb E_\mu[u_i(e)\mid i\in S_e,\ a_i^e=a]=g_i.
$$

Finally, if some $\bar u_i>g_i$, the convex combination with $f_i(x)\le g_i$ forces $0<q<1$ and $w(x^n)$ is asymptotic to a positive constant times $\lambda_n$. For every neighbor of positive mass the product $\prod_{i\in S_e}x_i^n(a_i^e)$ is also asymptotic to a positive constant times $\lambda_n$, since the other coordinates' conditional absorption probability tends to the neighbor's positive absorption probability. Pass to a common subsequence on which $\log x_i^n(a)/\log\lambda_n$ converges for every action in these finitely many positive-mass neighbors. The ratios are eventually bounded in $[0,1+o(1)]$ by the product bound and each factor being at most one. The resulting degrees are nonnegative and sum to one on every positive-mass neighbor.

This gives all the hypotheses of the selection argument with coordinates $(\theta,\psi)$, $L=\max_{i\in K}g_i$, and common $G=g_j$. In that argument each $j\in J$ obeys the same conditional mean equation in the second coordinate. If a supported singleton of any $j$ gives $\theta\ge L$, it can be selected alone. Otherwise when the multi-player convex hull fails to meet $[L,\infty)\times[G,\infty)$, every $J$-action class has conditional mean of $\theta$ strictly below $L$. The action-degree weighted sum forces the mean to equal $L$, and every supported singleton to belong to $K$ and have label $L$. Solan's Lemma 5.3 then applies to $\mu$. If all average inequalities are equalities, every supported singleton is already indifferent. The resulting uniform equilibrium is in the original game, using its own true security levels in all three cases. $\square$

**Boundary.** The four-player, two-gate example in [the fixed-base obstruction](terminal-team-selection-obstruction.md) fails the lower-envelope hypothesis on both teams. Its two teammates' physical live rewards are $-2$ and $2/5$; replacing both by their minimum reduces the larger floor from $2/5$ to $-2$, since the other gate can freeze that team's payoff indefinitely. This identifies what the clipping result requires in the unresolved case with arbitrary live and terminal rewards.

**Verification.** A separate reviewer reconstructed the discounted cap comparison, the directional Lipschitz estimate for vanishing actions, the degree bound, and the common-price selection. This proof uses Solan's original one-state minmax convergence and physical implementation lemmas. It does not require a new result for multistate stochastic games.

## A condition in terms of physical deviations

The lower-envelope hypothesis above can fail when a low live reward is also exactly the recipient's security payoff. The following condition uses those individual security levels. For any product $x$, let
$$
 E_j(x)=\max_{a_j}\big[D_j(a_j,x_{-j})+
                      (1-w(a_j,x_{-j}))m_j\big].
$$
Assume some $j_*$ attains $m_{j_*}=M$ and that for every stationary opponents' product $y$ there is an own mixed action $z$ such that $w(z,y)=0$, $h_{j_*}(z,y)\ge M$, and
$$
                     h_k(z,y)\ge E_k(z,y)\quad(k\in J\setminus\{j_*\}).
$$
Then the original game also has a uniform Nash equilibrium payoff.

**Proof.** Keep the auxiliary live payoffs of $K$ and replace those of all $J$ players by
$$
                  f_J^\#(x)=\min\big(M,\min_{j\in J}
                               [h_j(x)+M-E_j(x)]\big).
$$
Every $E_j$ is independent of $x_j$ and is convex and uniformly Lipschitz in each other individual simplex, being a finite maximum of functions affine in that coordinate. Therefore $f_J^\#$ is bounded, continuous, separately concave and uniformly Lipschitz. The stationary best-response and action-tie steps above remain applicable.

At any stationary rivals' product $y$ for $j_*$, if $E_{j_*}(y)\le M+\sqrt\lambda$, the stated zero-absorption reply $z$ receives at least $M-\sqrt\lambda$ at every stage in the auxiliary game. If $E_{j_*}(y)>M+\sqrt\lambda$, a pure maximizing action has $w(u-M)>\sqrt\lambda$, where $u$ is its conditional terminal payoff to $j_*$. Hence $u>M$ and $w>\sqrt\lambda/C$, taking $C=1+\max_f|\psi(f)-M|$. Its stationary continuation in (1) is within $O(\sqrt\lambda)$ of $u$, uniformly in $y$, by boundedness of $f_J^\#$ and $\lambda/(\lambda+\beta w)=O(\sqrt\lambda)$. In either case $j_*$'s optimal discounted stationary reply yields $M-O(\sqrt\lambda)$. Consequently $G\ge M$ as before.

For $q=1$ one has $G=f_J^\#(x)\le M$, hence $G=M=f_J^\#(x)$. This gives $h_j(x)\ge E_j(x)$ for every $j\in J$. The other players retain $h_i(x)\ge g_i\ge E_i(x)$, and the physical nonabsorbing profile satisfies Lemma 5.1. Every other branch uses only the common saturation bound $f_J^\#\le M$, physical minmax floors and the conditional tie equations, all proved above. $\square$

In the four-player example take $J=\{C,D\}$ and $j_*=D$. Against every rivals' product, $D$'s veto is an eligible reply: it prevents absorption under every action change by $C$, hence $E_C=-2=h_C$, while $h_D=M=2/5$. Thus the primitive condition solves this example even though the earlier literal lower envelope fails.

The primitive condition itself can fail on both sides. In the unanimous-offers, individual-effort example at the end of [the team price note](terminal-team-prices.md), each team has two members. For every choice of its representative, prescribe low effort and refusal to its teammate, and prescribe refusal to a member of the opposite team. Changing only the representative's move cannot cause absorption or raise its teammate's flow. That flow is $k_i-1$ while the teammate's physical one-action cap is $m_i=k_i$, because the opposite refusal blocks every one of its own unilateral exits. The hypotheses then fail for every representative on either side. Coordinating all players on high effort and refusal is an exact uniform equilibrium in that example. The remaining selection problem allows teammates' effort or safety actions to depend on each other.
