# Large joint-exit payoffs at different players' preferred states

Let a finite stochastic game have $d\ge1$ live states and finitely many absorbing states with permanent rewards. At every live state each player has a distinguished action called waiting. When all wait there is no absorption and the live transition matrix $K$ is irreducible. Other actions and their possible live successor kernels are unrestricted subject to the solo-exit conditions below. The decision date of any successful exit may still pay its own arbitrary bounded stage payoff.

Choose one live state $s_i$ and one nonwait action $a_i$ there for each of the $n\ge2$ players. Against all-wait opponents every nonwait action at every state has strictly positive absorption probability. Center each player's rewards at its solo conditional receipt from using its designated $a_i$ at $s_i$, and suppose every other nonwait state/action pair for that player has strictly negative solo conditional receipt. The $s_i$ may differ. Let $\eta_i>0$ be the designated solo absorption probability and $r_j(i)$ the conditional payoff to $j$ at that solo attempt. Write

$$
 A^0_{ij}=r_i(j) \ (i\ne j),\qquad A^0_{ii}=0 .
$$

Assume $A^0$ is invertible and $(A^0)^{-1}$ has strictly positive entries. The proof also works when only the columns for recipients of exceptional prizes are strictly positive, with the additional actions tested below.

Consider the physical joint actions in which players outside a subset $C$ wait and every $j\in C$ uses its designated action at the same anchor $s=s_j$. For $|C|\ge2$ let $u_i(s,C)+d_i(s,C)$ denote player $i$'s **unconditional** absorption payoff contribution, i.e. the expectation of the absorbing reward times the indicator of absorption at this joint action. The base part $u$ is uniformly bounded in absolute value by $M$. Exceptional terms are nonnegative for $i\in C$ and nonpositive for $i\notin C$. They may differ arbitrarily in size. In particular they can occur at different states. Require also a common upper bound on the chooser's unconditional absorbing contributions whenever it uses a nondesignated nonwait action against any possible joint move of the other scheduled actors there. Fix the transitions, designated singleton rewards and the strict negative alternative solo margins. Define

$$
 L=\max_{s,C,i:\,|C|\ge2}|d_i(s,C)|^{1/(|C|-1)} .
$$

**Theorem.** Above a threshold for $L$ depending only on the stated fixed data and bounds, the original game has a stationary uniform Nash equilibrium payoff. Player $i$ independently uses its designated exit with probability $p_i$ of order $1/L$ at $s_i$ and always waits elsewhere. Every optimality comparison is with respect to the actual state transition and absorbing rewards. The conclusion permits arbitrary finite bounded live-stage rewards, general publicly observed failed-attempt transitions, and any number of absorbing labels.

## Equations for the anchored hazards

Initially take $p=rz$ with $r=\sum_i p_i$ small and $z$ in a compact interior sub-simplex. For $i$ playing wait everywhere against the stationary rivals, let $P_i^0$ be the substochastic live-state kernel, $J_i^0$ the vector of one-step unconditional absorbing contributions, $h_i^0=\mathbf1-P_i^0\mathbf1$, and $V_i$ the vector of true expected terminal returns. Every positive baseline transition remains available with probability at least $(1-r)$ times its baseline probability. Some live state has positive rival absorption probability. Irreducibility therefore gives almost sure absorption with finite mean, and $V_i=(I-P_i^0)^{-1}J_i^0$. Let $P_i^1$ be the single row of live transition probabilities when $i$ uses its designated exit at $s_i$, and $J_i^1$ its one-step unconditional absorbing contribution there. Write $B_i=I-P_i^0$ and $\delta_i=\det B_i$. Exact indifference at $s_i$ is

$$
     T_i J_i^0=\delta_i J_i^1,\qquad
     T_i=(e_{s_i}^{\top}-P_i^1)\operatorname{adj} B_i .             \tag{1}
$$

Use the stationary distribution $\nu$ of $K$. Since $K$ is finite irreducible, $\operatorname{adj}(I-K)=c\mathbf1\nu^\top$ for some $c>0$. In detail, the simple eigenvalue one supplies the left and right kernels. Its spectral projector is $\mathbf1\nu^\top$; the other eigenvalues contribute the product of $1-\lambda$, positive because nonreal eigenvalues occur in conjugate pairs and all other real eigenvalues are below one. This applies also when $K$ is periodic. For $d=1$ the empty spectral product is one. Since $P_i^0=K+O(r)$ uniformly in all directions,

$$
 \operatorname{adj} B_i=c\mathbf1\nu^\top+O(r),\qquad
 \delta_i=c\nu^\top h_i^0+O(r^2)
          =c\sum_{j\ne i}\nu(s_j)\eta_j p_j+O(r^2).
$$

The determinant expansion is its first-order derivative applied to $K-P_i^0$. The last equality uses the singleton expansion of the rival product at each state. Also $T_i=c\eta_i\nu^\top+O(r)$ because $P_i^1\mathbf1=1-\eta_i+O(r)$. In particular each entry of every $T_i$ is strictly positive and bounded away from zero at small radii, and each $\delta_i$ is between positive constants times $r$ on the chosen interior direction simplex. All constants in these expansions depend on transitions, independent of exceptional prize sizes.

Separate base and exceptional rewards in (1). The base approximation to its left side equals $(Ap)_i+O(r^2)$ with

$$
             A_{ij}=c\eta_i\, A^0_{ij}\,\nu(s_j)\eta_j.
$$

Moving the base right side incurs error $O(r^2)$ since base $J_i^1=O(r)$ by solo centering. Positive diagonal multipliers preserve the required strict signs of inverse columns. Thus (1) is exactly $Ap=D(p)+E(p)$, $\|E(p)\|_\infty\le Cr^2$. An exceptional participant receipt contributes $\delta_i\Pr_{-i}(C\setminus\{i\}\mid s_i)d_i(s_i,C)$ to $D_i$, where only individuals whose anchor is $s_i$ are scheduled. An exceptional outsider receipt contributes $-T_i(s)\Pr_{-i}(C\mid s)d_i(s,C)$ to the same coordinate, since it enters the always-wait payoff. Both coefficients multiplying $|d_i(s,C)|$ are positive and of order $r^{|C|}$, uniformly on directions with every $z_j$ bounded below. All other nonzero exceptional terms have one of these forms. The resulting $A^{-1}D$ is a sum of positive column vectors with coefficients between uniform positive multiples of $r^{|C|}|d_i(s,C)|$.

The [radial projection proof](large-coalition-receipt.md) now applies verbatim to this exact finite-state system. Choose the direction simplex by the minimal normalized entry in the used positive columns of $A^{-1}$, then choose the outer radius small enough for all determinant, cofactor and quadratic base estimates. The scalar $\mathbf1^\top A^{-1}(D+E)/r$ is greater than two on the outer radius for large $L$ and below one half on a sufficiently small inner radius for each fixed table. At a Brouwer fixed point of the scalar and direction projections its value is one and neither projection alters its input. This yields (1) simultaneously for every player with every $p_i$ of order $1/L$. It also gives $r^{|C|-1}|d_i(s,C)|\le C'$ for every exceptional receipt.

## All actions, deviations and horizons

At this root, at every state $s$ each $J_i^0(s)=O(r)$: its base part is $O(r)$ and each exceptional outsider part is $O(r^{|C|}|d_i(s,C)|)=O(r)$. The rank-one expansion of $\operatorname{adj}B_i$, divided by $\delta_i\asymp r$, shows all values $V_i(s)$ are uniformly bounded and differ between states by at most $O(r)$. At the designated anchor exact indifference gives

$$
       (1-P_i^1\mathbf1)V_i(s_i)=J_i^1+O(r).
$$

The right side is bounded below by $-O(r)$ since its base solo part vanishes and all exceptional participant terms in $J_i^1$ are nonnegative. The hazard $1-P_i^1\mathbf1$ is at least $\eta_i/2$. Hence $V_i(s)\ge-O(r)$ throughout. This control of actual equilibrium values is needed when other nonwait actions are available.

At any other tested nonwait action with own negative conditional solo reward $-a<0$ and physical solo hazard $b>0$, its one-step unconditional absorbing contribution is at most $-ab(1-r)+O(r)$ by the off-designated-action upper bound. Its live row $P'$ satisfies

$$
       V_i(s)-P'V_i=(1-P'\mathbf1)V_i(s)+O(r)\ge-O(r)
$$

by the common-value estimate across live states. For large $L$ the desired upper comparison is therefore strict. Wait is exactly harmonic at every state by definition of $V_i$; the designated action is indifferent at $s_i$ by (1). The profile selects only these two maximizing actions.

For completeness, arbitrary deviations also leave finite mean absorption time uniformly bounded by $O(1/r)$. For fixed $i$, from any live state choose a baseline route of at most $d-1$ edges with positive probability to an anchor $s_j$ of a rival. At that endpoint, an $i$-wait leaves probability of a successful designated rival solo bounded below by $c_1r$; any nonwait action has a positive lower bound on its own solo success when the rivals wait. At earlier route vertices a nonwait again gives that fixed absorption bound, whereas waiting gives at least a fixed positive probability of traversing the desired route edge with no other attempt. Finite backward induction with a minimum over current own actions gives a probability $\ge c_2 r$ of absorption within $d$ stages, uniformly over current state, history and all behavioral deviations. Iterate this bound in consecutive blocks. The stopped one-step payoff comparisons then give true terminal upper bounds $V_i(s)$ against every deviation; they are equalities under the honest strategy. Finite-horizon averages differ from the respective terminal values by at most the game's bounded reward range times $O(1/(rN))$. Thus the statewise vector $V$ and the same stationary profile meet the requested quantifiers. Absorbing starts have their fixed payoffs.

**Scope.** If every anchor is distinct there are no authorized multi-actor exceptional entries at any state, and the large-$L$ premise is empty. It is enough that one set of at least two players shares an anchor, even if every other player has a different preferred state. The sign and strict solo conditions can hold on an open set. Ties at different preferred states, genuinely safe alternative waiting actions, or large positive receipts on an untested deviation can invalidate the off-designated-action inequality. Coefficient limits and repeated switching between live states alone do not imply the equilibrium claim without those comparisons. This is a paper proof.
