# A tangent condition for the full strategic regret and a physical obstruction

Fix a public initial state of a finite stochastic game. One possible route to uniform equilibrium is to drive the vector of full behavioral deviation gains toward zero by changing the players' independent strategies in the underlying game. For an ordinary finite prior on deadline horizons, its tangent condition contains two distinct terms. Even at one fixed, arbitrarily patient horizon, the term measuring the effect of changing a second player can make every feasible local direction point away from the no-regret target. The example below gives the exact size of the resulting barrier. This tests a proposed adaptation of approachability to a strategic profile space. Blackwell's original theorem concerns average vector payoffs of separately playable rounds. Directional methods for static bimatrix Nash regret already distinguish stationary points from global equilibria. [Blackwell, *An analog of the minimax theorem for vector payoffs*](https://msp.org/pjm/1956/6-1/pjm-v6-n1-p01-s.pdf) · [Tsaknakis and Spirakis, *An Optimization Approach for Approximate Nash Equilibria*](https://doi.org/10.1080/15427951.2008.10129172)

## Tangent identity on actual physical histories

Let $\theta$ be a finite probability on horizons, $H=\max\operatorname{supp}\theta$, $U_i^N$ the physical expected $N$-stage payoff, and $x$ an independent profile of distributions over pure contingent plans through $H$. These plans prescribe actions conditional on the actual public history. A player can privately sample its plan at the start and use it with perfect recall. Equivalently at each observed history it uses the conditional distribution of its next action among plans consistent with its own earlier actions. The chance and rival likelihoods for a fixed realized history are common to those plans, proving behavioral realization equivalence against any opponent strategies. Plans sampled by different players are independent. Every behavioral strategy through $H$ conversely has such a representation by sampling its local actions along the finite public tree.

Write $\bar U_i=\sum_N\theta_N U_i^N$. Let $B_i^N(x)$ be the set of pure best-response plans at horizon $N$ against $x_{-i}$ and define
$$
 \begin{split}
 R_\theta(x)&=\sum_{i,N}\theta_N\left[\max_{\tau_i}U_i^N(\tau_i,x_{-i})-U_i^N(x)\right],\\
 D_i(x)&=\sum_N\theta_N\max_{\tau_i}U_i^N(\tau_i,x_{-i})
                    -\max_{\tau_i}\bar U_i(\tau_i,x_{-i}).
 \end{split}
$$
Here $D_i$ is the benefit to a best responder of knowing the tested horizon. Pick for each player $j$ any plan $y_j$ maximizing $\bar U_j(y_j,x_{-j})$. For distinct $i,j$ define the physically realized two-player difference
$$
 \Delta_{ij}^N(t_i,y_j;x)=U_i^N(t_i,y_j,x_{-ij})-U_i^N(t_i,x_{-i})
       -U_i^N(y_j,x_{-j})+U_i^N(x),
$$
where in $U_i^N(y_j,x_{-j})$ the actor varied is $j$, so $i$ keeps $x_i$. All four terms are expectations in the original game from the same root. They can visit different histories through their choices and the genuine transition law.

Let each player independently replace its original plan with $y_j$ with probability $t$. The right derivative of the resulting objective at $t=0$ is
$$
 {\frac{d}{dt}}_{+}R_\theta\bigl((1-t)x+ty\bigr)\big|_0
 =-R_\theta(x)+\sum_iD_i(x)
   +\sum_{i,N}\theta_N\max_{t_i\in B_i^N(x)}
                          \sum_{j\ne i}\Delta_{ij}^N(t_i,y_j;x).       \tag{1}
$$
Indeed each expected payoff is multilinear in the independent plan distributions, so its derivative sums the one-player replacements. The maximum of finitely many differentiable functions has right derivative equal to the maximum of their right derivatives over the active set. The derivatives contributed by the honest player's own replacement sum to $-R_\theta+\sum_iD_i$. Subtraction of the remaining honest derivatives gives exactly the displayed pair terms. The expression changes if replacements share a common random draw; the independence of plans and of their replacement coins is essential.

At a minimizing product the right side of (1) must be nonnegative. Thus a proof by descent requires control of both private horizon information and the effect of a second player's plan on a first player's optimal deviation payoff relative to honesty. In particular, at a global minimum (1) bounds $R_\theta$ above by these two correction terms for every choice of the averaged best responses. It yields a conditional route to FC through the [finite-prior characterization](informed-horizon-regret-priors.md) if one can bound both corrections uniformly at suitable global minimizers of all patient priors. The two-seat terms are analytical quantities. Physical Nash imposes no two-player deviation constraint.

## A sharp barrier with genuine strategic players

Take any $n\ge2$ and $K>1$. At the initial state the players simultaneously choose a bit. After their choices the actual public state records the tuple permanently, all subsequent actions are immaterial, and each player receives the following reward forever, including the first stage:
$$
 g_i(a)=a_i\left(1+\frac K{n-1}\sum_{j\ne i}a_j\right).
$$
A convention with zero first-stage payoff scales each $N$-stage computation by $1-1/N$. Choosing one strictly dominates zero for every player. The unique equilibrium at the initial state has all bits one. Every finite-horizon deviation, even if behavioral and informed of the horizon, has only its initial bit to choose. The full space of payoff-relevant physical profiles is therefore exactly the cube of independent probabilities $x_i$.

Player $i$'s unrestricted regret is
$$
 R_i(x)=(1-x_i)\left(1+\frac K{n-1}\sum_{j\ne i}x_j\right).
$$
At the all-zero product $R_i=1$ for each $i$. For any simultaneous right tangent with coordinates $u_i\ge0$, the derivative of the sum of regrets is $(K-1)\sum_i u_i$. This is strictly positive in every nonzero direction. The vector $R=(1,\ldots,1)$ is its own outward normal for squared distance to the nonpositive orthant. Thus no feasible nonzero strategic tangent meets the Blackwell descent halfspace there. The same point is a strict local minimum of maximum regret and of Euclidean regret norm by the mean lower bound below. This failure already holds with zero horizon-information term.

In fact write $t=n^{-1}\sum_ix_i$ and $\operatorname{Var}(x)=n^{-1}\sum_i(x_i-t)^2$. Direct expansion gives
$$
 \frac1n\sum_iR_i(x)=(1-t)(1+Kt)+\frac K{n-1}\operatorname{Var}(x).
$$
Every continuous path of independent profiles from all zero to Nash must cross $t=(K-1)/(2K)$. The smallest possible peak of mean regret is exactly $(K+1)^2/(4K)$. The diagonal path $x_i=t$ attains the bound at every level of $t$. Maximum regret and the root-mean-square regret have the same minimax peak since each dominates the mean and agrees with it on the diagonal. After dividing rewards by $K+1$, all rewards lie in $[0,1]$, the starting regret is $1/(K+1)$, and the exact barrier is $(K+1)/(4K)$, tending to $1/4$. Every nontrivial such path that finishes with each regret strictly below its initial value must already cross this peak, because the mean cannot drop below its initial value for $0<t\le1-1/K$. The example works for four or more genuinely strategic players without spectator actions.

If an outside public lottery selected the all-zero or all-one product before the initial actions and revealed its result, the average regret of the announced products would decrease linearly along the mixture. That interpolation is absent from the physical game. The only payoff-relevant public action history appears after the irreversible decision. Independent private plan mixtures instead produce the variance formula above. A route predicated on local monotone improvement at every independent product, or on a small-regret sublevel path from any approximately stable product to equilibrium, therefore fails. The example has an exact equilibrium. It places no lower bound on the global minimum and leaves open methods that select a different starting profile, make a nonlocal update, or use public histories that actually exist before an incentive-relevant state change. No numerical search or Lean build was used.

## A patient obstruction starting at a strict equilibrium of the averaged evaluation

The preceding starting product fails even finite-horizon Nash. The obstruction to local deformation persists if the starting prescription must be a genuine Nash equilibrium of a patient averaged evaluation, and it can hold for every player's regret separately.

Use one fixed finite game for all horizons. At the first date the bits are chosen simultaneously. The public state thereafter records the tuple and alternates between two states with no further strategic choices. Pay at date $t$
$$
    a_i\left(K\,\frac{\sum_{j\ne i}a_j}{n-1}+\delta_t\right),
 \quad \delta_1=1,\quad \delta_t=-2\ \text{at even dates},\quad
 \delta_t=2\ \text{at odd dates after the first}.
$$
Thus $\sum_{t=1}^N\delta_t=1$ for odd $N$, and $-1$ for even $N$. For odd $H>1$ put probability $\theta=1/3$ on horizon $H$ and $1-\theta$ on $H+1$. The averaged gain from replacing bit zero by one, when all rivals use zero, is
$$
 \bar d=\frac{\theta}{H}-\frac{1-\theta}{H+1}<0 .
$$
All-zero is a strict Nash product for the averaged evaluation at the genuine decision. Its informed expected regret is $\theta/H$ for each player. Bit one strictly dominates at the odd horizon, so zero informed regret requires all-one, which works also at the even horizon for $K>1$.

Write $u_i\ge0$ for a feasible tangent from all-zero, $\bar u_{-i}$ for the mean of the other coordinates, and $\bar x_{-i}$ for the analogous opponents' probability mean. In a sufficiently small neighborhood of zero the maximizing bit is one at $H$ and zero at $H+1$. The exact informed individual regret there is
$$
 \theta(1-x_i)(1/H+K\bar x_{-i})
 +(1-\theta)x_i(1/(H+1)-K\bar x_{-i}).
$$
Its derivative equals $-\bar d\,u_i+\theta K\bar u_{-i}$, strictly positive for *each* player in *each* nonzero feasible direction. Thus no choice of nonnegative nonzero weights reveals a decreasing direction. Because the feasible unit directions form a compact simplex and the derivative is uniformly positive for fixed $H$, each individual regret strictly increases on a common punctured neighborhood.

At an arbitrary profile, one can test bit one whether or not it is optimal. The prior-averaged regret of each player is therefore at least $(1-x_i)(\bar d+K\bar x_{-i})$. At the level $t=n^{-1}\sum_i x_i=1/2$, the mean of these lower bounds is at least $K/4+\bar d/2$ by the earlier variance identity. Every continuous path to zero informed regret passes through that level. Conversely on the diagonal each of the two horizon-specific regrets is within $2/H$ of $K t(1-t)$, since changing the pure bit-one return by at most $1/H$ changes its best-response and honest values by at most $1/H$ each. Therefore the minimum, over all paths from all-zero to zero informed regret, of the maximum mean regret along the path converges to $K/4$ as $H\to\infty$ through odd numbers. The same limit holds for maximum individual or root-mean-square regret. Shifting each reward by two and dividing by $K+4$ puts the entire game in $[0,1]$ with limiting barrier $K/(4(K+4))$. The initial regret in this same fixed game tends to zero. This last fact matters: the example refutes a method of monotonically improving an averaged equilibrium all the way to exact simultaneous optimality; it does not obstruct a proof that uses its already-small initial regret or jumps to the all-one profile.

### Exact size at fixed patient horizons

For the fixed alternating game and odd $H\ge5$, the exact minimax peak is $(K+\bar d)^2/(4K)$. The lower envelope $(1-t)(\bar d+Kt)$ is maximized at $t_*=(K-\bar d)/(2K)$, which every path crosses. On the diagonal and above $t_0=1/[K(H+1)]$ both horizon best responses are one, giving exactly the lower envelope. Below $t_0$ the diagonal expression is $\theta/H+(\theta K-\bar d)t-Kt^2$, increasing through $t_0$ since $\theta K-\bar d-2/(H+1)>0$. Here $t_*>t_0$. These observations give the same peak for all three norms considered above.

## Endogenous public votes can hide a repair to arbitrarily high order

Fix $n\ge2,\ k\ge2,\ K>1$ once. At the initial decision $n$ players choose their bits. The public state permanently records their tuple. At each subsequent stage $2k-1$ additional players publicly vote independently and simultaneously. A majority of plus votes sets $\delta=1$, a majority of minus votes sets $\delta=-3$. Initial $\delta=1$. Bit owner $i$ earns $a_i(K\bar a_{-i}+\delta)$ that stage. Each voter receives one on a unanimous vote and zero otherwise, with one initially. Voters at the root and bit owners after the root each have a singleton action set. The current votes and root tuple are ordinary physical public actions. The game dynamics and rewards do not depend on the chosen calendar horizon.

For each $H\ge2$ prescribe all root bits zero and all votes plus through date $H$, minus forever after, at *every* public history. Test deadlines $H,2H$ with probabilities $1/3,2/3$. The mean intercept $\delta$ by the two deadlines is $1,-1$, respectively. This is a Nash equilibrium of the evaluation averaged over that prior: a root bit change earns $-1/3$ against the fixed opponents, the bit owners have no subsequent move, and voters receive their maximal payoff at every stage. However the informed regret is exactly $1/3$ for each bit owner and zero for voters, independently of $H$. A zero-regret profile exists, for instance unanimous plus forever and all root bits one.

Measure a behavioral change by the maximum total variation distance of an action row at any public history through $2H$. On any changed profile within distance $z$, the conditional probability that the actual majority differs from the prescribed date's majority is at most
$$
 B_k(z)=\Pr\{\operatorname{Bin}(2k-1,z)\ge k\}.
$$
At least $k$ voters must change their date-specific prescribed action. Independence conditional on every actual public history gives this Poisson-binomial bound. It holds under any initial bit profile or unilateral bit deviation, since the unchanged reference voting prescriptions are specified even on histories with nonzero root bits. The voting contribution to a bit owner's expected payoff at either horizon is thus within $4B_k(z)$ of the payoff against frozen reference voting. The expectation is bounded separately at each physical stage, so this estimate costs no factor $H$. The same bound holds for best-response values by taking suprema over the identical set of unilateral plans. Thus each bit owner’s informed regret changes by at most $8B_k(z)$ relative to that under the same bit distributions with reference voting.

With votes frozen, for all sufficiently small $z$ the informed regret of each bit owner is at least $1/3$ for every perturbed root product. In fact with $d=-1/3,\theta=1/3$, and all root probabilities $x_i\le z<\min(\theta,1/K)$, its increment is
$$
 -d x_i+K(\theta-x_i)\bar x_{-i}\ \ge0.
$$
All voters' original regrets were zero. Hence the aggregate informed regret can decrease in the entire behavioral $z$-neighborhood by at most $8n B_k(z)=O_k(nz^k)$, uniformly in $H$. The same argument works for a neighborhood of independent plan mixtures where each whole reference plan is replaced with probability at most $z$, using the ex ante probability of selecting at least $k$ replacement plans to bound the entire voting difference. The strategic order of the obstruction can grow with the number of genuine voters.

This bound is attained in order. Keep all root prescriptions and all voting prescriptions on the all-zero root path. Only when the observed root has *exactly one* bit one, let every voter use minus with probability $z$ at dates $2,\ldots,H$; use the original prescription thereafter. The aggregate change has behavioral size $z$. No unilateral voter can create that history and honest voters still earn one. A bit owner testing one reaches exactly this public history. Its early gain becomes $1-4(H-1)B_k(z)/H$, its late gain becomes $-1-2(H-1)B_k(z)/H$, and its zero choice gives zero throughout. For sufficiently small $z$ this reduces every bit owner's informed regret by precisely $4(H-1)B_k(z)/(3H)$, with every voter regret zero. Independent private plan replacements produce the same payoff improvement by having a selected voter vote minus at all early singleton-root dates. This alternative correlates one voter’s votes across dates. Its public history law differs from the fresh behavioral draws, while its conditional majority probability at each date given the initial singleton-root action is the same. Because $B_k(z)=\binom{2k-1}{k}z^k+O(z^{k+1})$, both estimates have the same order. In particular an inward strategic tangent need not exist even at fixed, nonvanishing informed regret in a single finite game for arbitrarily large deadlines. A repair actually exists here and acts only through publicly observed histories unreachable under honesty. A first-order test, or any universally bounded order of a local test independent of game size, can miss it.

The construction separates local accessibility from equilibrium existence and from the global prior minimum. The example itself has an ordinary uniform equilibrium, and the number of voters depends on the specified order $k$. No delay-dependent state expansion or external correlating signal enters this obstruction.
