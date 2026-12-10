# Simultaneous rare moves that enforce a genuine departure

Consider a finite stochastic game with one live state, any finite number of players, and genuine absorbing labels with fixed rewards $r$. Live-stage rewards are arbitrary. Write $m$ for the vector of independent-opponent uniform upper minmax values at the live state. For each pure joint move $a$, let $e(a)$ be its probability of absorption and $D_i(a)=\mathbb E_a[{\bf1}_{\rm exit}r_i]$. Extend $e,D_i$ multilinearly to products. Include all stage, absorbing and minmax payoffs in one interval of finite length $R$. Let $K$ be the convex hull of $m$ and all conditional absorbing reward vectors $D(a)/e(a)$ for pure $a$ with $e(a)>0$. Put
$$
 U_i=\max\{u_i:u\in K,\ u\ge m\}.
$$
The inequalities between vectors are coordinatewise. The scalar $U_i$ can have a different maximizer for each player.

**Sufficient condition.** Fix a nonempty subset of players $J$ and one action distribution $b_i$ for each $i\in J$. Assume both of the following.

1. Against each pure tuple of unforced players, the product $\prod_{i\in J}b_i$ gives positive probability of genuine absorption.
2. For each $i\in J$, pure rival tuple $y$, and pure own action $d$ with $e(d,y)=0$,
$$
                   D_i(b_i,y)\ge e(b_i,y)U_i .                       \tag{1}
$$

Then the game has a uniform Nash payoff in precisely the ordinary independent behavioral sense of FC #7957. Condition (1) permits the left and right sides both to vanish. A single player's forced action need not have any chance of absorption against the other players' unperturbed actions.

**Construction.** Fix $0<t<1/2$. Take a physical prefix of $H$ stages that stops at the first absorption, pays $r$ on this event and $m$ on a live deadline. Omit stage rewards inside this finite terminal comparison. At every stage restrict the action simplex of $i\in J$ to $t b_i+(1-t)\Delta(A_i)$. Each other player has their full simplex. Backward induction gives ordinary independent Nash prescriptions at each stage, with a single continuation payoff vector $V$ upon return to the live state. In particular the continuation after a return depends on the number of stages remaining and can be chosen independent of the most recently observed joint action. All players optimize their own expected terminal payoffs. The $t$-share is a constraint in the comparison, and induces an ordinary behavioral prescription in the physical game.

For any $i\in J$, finiteness and (1) give a common $C$ such that
$$
          e(b_i,y)U_i-D_i(b_i,y)\le C e(d,y)                        \tag{2}
$$
for every pure $d,y$. Choose $C$ on the finitely many positive-denominator rows and use (1) on the other rows. Multilinearity extends (2) to mixed rival products and mixed tested $d$. For scalar live continuation $v$, write $P_d v=(1-e_d)v+D_i(d,y)$, always using the same rival law $y$; write $e_b=e(b_i,y)$.

Against any prescribed rival product an action $d$ gives $P_d m_i\ge m_i$, by the limiting Bellman equation for the true upper minmax. At each stage choose such a pure action, and for a forced actor replace it with $\widehat d=(1-t)d+t b_i$. Since $m_i\le U_i$, (2) gives $P_d m_i-P_b m_i\le(R+C)e_d$. Thus the legal comparison loses at most $t(R+C)e_d$ of expected floor at that stage. The comparison's actual departure probability is at least $(1-t)e_d$. Along its own law, summing these probabilities up to the first exit or deadline has expectation at most one. Telescoping and backward optimality imply that every honest continuation vector satisfies $V_i\ge m_i-t(R+C)/(1-t)$. The same lower bound holds without loss for unforced players, who may play a floor-best action directly.

Every continuation vector belongs to $K$ since it is an expectation of the terminal cutoff and genuine rewards, conditioned on the absorbing pure joint action when appropriate. For each coordinate take an optimal dual multiplier for the finite linear program defining $U_i$, with $K$ expressed as mixtures of its finitely many generators. It remains dual feasible if the floors are relaxed by $\delta{\bf1}$, at objective cost bounded by a constant times $\delta$. Consequently each actual continuation $V_i$ is at most $U_i+C't$, uniformly over dates, horizons and backward selections. The multiplier and constants depend only on the game and the chosen lotteries.

Now test an unrestricted action $d$ at a stage whose next live continuation has value $v=V_i$. The one-state return gives the exact identity
$$
 P_d v-P_b v=(D_i(d,y)-e_d v)+(e_b v-D_i(b_i,y)).
$$
By boundedness, (2) and the upper bound on $v$, this is at most $(R+C)e_d+C't e_b$. Comparing $d$ with its legal version $\widehat d$, its one-stage Bellman gain above the prescribed current value is therefore at most
$$
                        t(R+C)e_d+C't^2 e_b.                            \tag{3}
$$
An unforced player's gain is at most zero. The coefficient $e_b$ is essential when absorption requires several rare moves.

**Stopping rule.** Before the next action, for each forced $i$ compute the sum of $t e(b_i,x_{-i})$ over previously played live stages plus the proposed next stage, using the original prescriptions. Stop at the current live state if any such sum would exceed $L$. Keep the deterministic deadline $H$, and pay $m$ at all live stops. Under the unmonitored honest law $t e(b_i,x_{-i})\le e(x)$, since the prescribed $i$-mixture contains the $t b_i$ share. The expected sum of $e(x)$ over visited stages is the probability of absorption by the deadline. Hence the probability of an honest early stop is at most $|J|/L$. By assumption 1 and finiteness the conditional honest departure probability at every stage is at least $\beta t^{|J|}$ for some $\beta>0$ independent of $t,H$. Thus the honest probability of any live stop is at most
$$
                         |J|/L+(1-\beta t^{|J|})^H.
$$

Fix a unilateral behavioral deviation by $i$. On actual played stages, the sum of $t e_b$ is at most $L$ pathwise. The expected sum of the tested action's actual exit probabilities $e_d$ is at most one under the deviating law, with no restriction on how long the deviator can keep play live. Thus (3), telescoped only through played stages, bounds the expected increase in the original continuation references by $O(t+tL)$. At a monitored stop, replacing the original live reference by $m_i$ can increase the deviator's payoff by at most $O(t)$, once. For an unforced player the argument uses its original nonpositive Bellman gains and its lower continuation bound. The honest reference payoff changes by at most $R|J|/L$ under coupling. Hence unrestricted terminal regret of the monitored tree is $O(t+tL+1/L)$, uniformly over all finite $H$.

For example take $L=t^{-1/2}$ and $H=\lceil t^{-|J|}\log(1/t)\rceil$. Both terminal regret and honest timeout probability vanish. A public blame assignment at the rare live stop and uniform minmax punishment from its true state turn this terminal construction into the required ordinary physical profile. The original physical horizon goes to infinity after $H$ and the continuation tolerances are fixed; one common profile works above the resulting threshold. Pass to a convergent subsequence of honest terminal payoff vectors. Absorbing starts have their prescribed rewards. [Finite-prefix transfer and the attribution theorem](minmax-timeout.md#extension-of-the-sufficient-direction-to-several-live-states) · [Upper minmax convergence and punishment](https://ratio.huji.ac.il/files/dp295.pdf)

The proof of (3) and the stopping rule also applies if one proves directly, for a particular sequence of constrained games and their backward equilibrium selections, that the unmonitored honest probability of absorption tends to one. The uniform bound in assumption 1 supplies that fact without any equilibrium selection.

## Boundary examples

If two players choose Wait or Mark and absorption at $(1,1)$ requires both to Mark, all live rewards zero, the true live minmax is zero for both and $U=(1,1)$. Forcing each player to Mark satisfies (1) including against a waiting rival, where $e_b=0$. At unanimous Wait no unilateral change has any probability of departure. This exhibits the distinction between the joint departure hypothesis and a unilateral physical departure hypothesis.

The absence of a unilateral departure need not give the more substantive incentive comparison (1). Let each of two players choose Wait, Red or Blue. Every joint action with a Wait returns with live flow $(0,0)$; every pair of colors absorbs. Matching colors pay $(1,0)$, mismatched colors pay $(0,1)$. Minmax is $(0,0)$: each player can ensure zero by waiting and an opponent can cap their payoff at zero by waiting. Here $K=\operatorname{conv}\{(0,0),(1,0),(0,1)\}$ and $U=(1,1)$. Condition 1 forces both players to be in $J$, since an unforced player may wait forever. Against a fixed rival color the tested action Wait has zero exit probability. For row's forcing distribution $b$, applying (1) against Red requires $b(\mathrm{Blue})=0$ and against Blue requires $b(\mathrm{Red})=0$. Thus $b$ can never mark and condition 1 fails. The same incompatibility occurs for column with colors exchanged. The game itself has the uniform equilibrium in which both players use a fair color at each live date: either color gives conditional reward $1/2$, waiting gives current reward zero and returns to the same lottery, and each player gains nothing by changing their stopping date. This example isolates a failure of the sufficient comparison. The full question remains open.

## Choosing the coalition at the actual product and a common price

A price- and product-dependent test uses conditional rewards that can arise near the same product. For each pure action $d$ of $i$ with some positive absorption probability against a pure rival tuple, and each fully mixed product $x$, record the actual conditional reward $r_{id}(x_{-i})=D_i(d,x_{-i})/e(d,x_{-i})$. Keep the finite list of these numbers, denoted by $\mathbf r(x)$, jointly with $x$. Let $\mathcal M$ be the compact closure of this graph over fully mixed products. The law of each pure action's conditional reward may have different limits at a boundary product. In a point $(x,\mathbf r)\in\mathcal M$, the whole list has to arise from one sequence. Put $Q=K\cap[m,\infty)$.

Suppose that, for every $v\in Q$ and every $(x,\mathbf r)\in\mathcal M$ with $e(x)=0$, there are a nonempty set $J$ and one pure mark $b_i$ for each $i\in J$ such that
$$
         e(b_J,x_{-J})>0,\qquad r_{i b_i}\ge v_i\quad(i\in J).       \tag{4}
$$
Here the first expression inserts all the proposed marks simultaneously. Each indicated recorded reward exists, since a jointly positive departure includes a pure rival tuple against which $b_i$ can cause an exit. This criterion implies existence of an ordinary uniform Nash payoff. It also suffices to impose (4) only at $v\in H\cap[m,\infty)$, where $H$ denotes the convex hull of actual conditional absorbing vectors, provided that intersection is nonempty: such points weakly dominate each $v\in Q$ by the representation $v=p m+(1-p)u$. If $H\cap[m,\infty)$ is empty the adaptive-discount proof already gives a physical solution. [Floor incompatibility](floor-incompatibility.md)

Fix $\kappa>0$. On the compact space $\mathcal M\times Q$ take a finite cover of size $A$, and a continuous partition of unity $\rho_\alpha$ subordinate to it. A patch centered at positive honest exit has label 0 and requires $e(x)\ge\beta$. Every other patch has label $(J,b_J)$ with $e(b_J,x_{-J})\ge\beta$ and $r_{i b_i}\ge v_i-\kappa$ for all participating $i$, including on its partition support. Such neighborhoods exist by continuity on the marked space and (4), with a common $\beta=\beta(\kappa)>0$ after taking the finite cover.

Fix a horizon $H_0$, and small $t,\xi>0$ with $t+\xi<1$. Choose a full-support distribution $\nu_i$ for each player. At a backward step let $V$ be the actual already constructed next live continuation and $v$ its Euclidean projection onto $Q$. For a candidate product $x$ whose marginals contain the compulsory shares $\xi\nu_i$, evaluate the partition at $(x,\mathbf r(x),v)$; these are genuine, continuous ratios on this compact restricted domain, since every candidate is fully mixed. Require of player $i$ the shares $\xi\nu_i$ and $t\rho_\alpha$ on each mark $b_i^\alpha$ on a positive-weight patch in which $i$ participates. All remaining probability can be assigned freely. A best reply treating these shares as fixed allocates its free mass among ordinary maximizing pure actions. The resulting correspondence has nonempty compact convex values and closed graph and maps the restricted product simplex into itself. Kakutani gives a product of such best replies. Freeze the shares at that product, then continue backwards. The output is a calendar of fixed independent ordinary prescriptions; the virtual restrictions are used to compare payoffs.

At a chosen product some patch has weight at least $1/A$. If its label is 0, honest departure probability is at least $\beta$. Otherwise each member of its coalition puts probability at least $t/A$ on the specified mark. By independence the honest departure probability is at least $\beta(t/A)^{|I|}$. The bound is independent of $\xi$.

Write $B_i=\sum_{\alpha:i\in J_\alpha} t\rho_\alpha e(b_i^\alpha,x_{-i})$ for the forced departure hazard of $i$ at a stage, omitting the full-support share. For any tested action $d$, its adapted version follows all the imposed shares and puts the remaining mass on $d$. Against the actual rival product, every positively weighted mark with $i$ participating earns a conditional reward at least $v_i-\kappa\ge m_i-\kappa$. Therefore the one-step floor loss from adapting $d$ is at most
$$
            t R e_d+\kappa B_i+\xi R .
$$
Indeed a principal share's loss is its probability times $D_i(d,x_{-i})-e_d m_i+e_b m_i-D_i(b,x_{-i})$. The separate full-support share has loss at most $\xi R$. Under the adapted floor-best response its conditional hazard is at least $(1-t-\xi)e_d+B_i$. Each player's comparison therefore gives, at every suffix and independently of the size of the finite cover,
$$
       V\ge m-\Delta{\bf1},\qquad
       \Delta=tR/(1-t-\xi)+\kappa+H_0\xi R .
$$
The compact polytope $K$ has a fixed linear error bound for the added inequalities $V\ge m$: for $V\in K$ with these lower bounds relaxed by $\Delta$, its distance to $Q$ is at most $C\Delta$. This is the finite polyhedral error bound, equivalently obtained by linear programming for the sup-norm distance and finitely many possible optimal dual bases. Multiplying its constant by the square root of the number of players gives the same result for Euclidean projection. [Finite polytope bound](one-patient-martin.md)

Consequently a forced mark earns at least $V_i-\kappa-C\Delta$ at the actual continuation being compared. The one-step Bellman gain of an unrestricted tested action is at most
$$
             t R e_d+(\kappa+C\Delta) B_i+\xi R .
$$
Stop before a prospective cumulative $B_i$ of any player would exceed $L$, paying actual $m$ at the extra stop as before. Honest probability of an extra stop is at most $|I|/L$, since the honest hazard dominates $B_i$ at every stage. Under any unilateral deviator the expected sum of $e_d$ is at most one, regardless of which marks and coalitions were chosen at the successive stages. Paying $m$ at an extra stop can increase a deviator's payoff by at most $\Delta$. It follows that unrestricted terminal regret is bounded by
$$
     tR+(\kappa+C\Delta)L+H_0\xi R+\Delta+R|I|/L ,
$$
and that honest live-deadline probability is bounded by $|I|/L+(1-\beta(t/A)^{|I|})^{H_0}$. Take $L\to\infty$, $\kappa,t\downarrow0$ with $L(\kappa+t)\to0$. After fixing the associated cover, take $H_0$ sufficiently large to make its exponential term small; finally take $\xi$ small enough that $L H_0\xi\to0$. This proves the criterion by the finite-prefix transfer. No extra public randomization enters the construction.

Taking $x$ to be both players waiting in the color example above, approach it by fully mixed products with equal small positive probabilities of each color. The recorded payoff of either of row's color marks is $1/2$. The common price $(1,0)$ belongs to $Q$. Any jointly successful tuple against unanimous Wait must involve row, which has no recorded mark paying 1. Thus (4) fails even with jointly attainable recorded ratios. Positivity of the physical probability of a multi-player exit, alone, leaves its participants' incentives open.

## Strict comparison at genuinely attainable prices

Let $\mathcal C$ be the compact set of limits of honest payoff vectors of finite public terminal trees in this game, with genuine absorbing rewards, minmax at any permitted live stop, and root terminal Nash regret tending to zero. Finite deterministic deadlines alone can instead be used in this paragraph. In both definitions $m\in\mathcal C$ by stopping immediately. Compactness follows from boundedness and diagonal selection.

Suppose (4) holds with $r_{i b_i}>v_i$ for every participant and only for $v\in\mathcal C$, with the same quantifier on marked products. Then a uniform physical equilibrium also exists. By strictness and compactness there is a fixed neighborhood of $\mathcal C$, relative to $K$, on which a finite partition with uniformly positive joint exit probabilities can be chosen so that every forced mark pays at least the *actual* supplied price. More explicitly, take finitely many open patches on $\mathcal M\times K$ with strict positive margins at their centers covering $\mathcal M\times\mathcal C$; a fixed closed tube around $\mathcal C$ is covered. Shrink the tube if necessary and use a subordinate partition there.

Perform the same backward construction, starting at $m$ and supplying the actual next-price vector without projection. Continue until the chosen horizon or until a newly constructed continuation leaves this tube. At each constructed stage the upcoming price was covered. Every player's one-step Bellman gain is consequently at most $t R e_d+\xi R$. Over the whole finite prefix unrestricted terminal regret is at most $tR+H_0\xi R$; no hazard-budget monitor is needed, and the estimate holds for each earlier suffix too.

Take $t\downarrow0$, $H_0\to\infty$ with $\beta(t/A)^{|I|}H_0\to\infty$, and $H_0\xi\to0$. If first exits from the tube occurred along a subsequence of these constructions, their prices would be payoffs of finite trees of the just-established vanishing terminal regret. A convergent subsequence would lie in $\mathcal C$ by its definition, contradicting the fixed positive distance of the first exiting prices from $\mathcal C$. Thus for small $t$ the chosen horizon is reached, and the honest probability of live timeout vanishes by the hazard bound. This proves the assertion. Strictness enters this version at the fixed-neighborhood step. The weak comparison on all of $Q$ proved above has no such requirement.

## Conditioning on an exit the actor cannot avoid

Both product-dependent tests extend to any specified finite catalogue of fixed *mixed* marks. Include their conditional rewards in the recorded graph whenever the mark can cause an exit. Inserting all coalition marks in (4) now means playing their independent product. The lower bound on true departure follows because every participating marginal contains the prescribed subprobability $t\rho_\alpha b_i^\alpha$.

One may also enlarge the graph, for each recorded mark, by adding
$$
    \lambda_{ib}(x)=\frac{\min_{d\in A_i}e(d,x_{-i})}{e(b,x_{-i})}\in[0,1]
$$
from fully mixed products and taking the joint closure. The denominator is positive there by eligibility of the mark. At a marked point it suffices for each participant to meet **either** $r_{ib}\ge v_i$ **or** $\lambda_{ib}>0$. Use $r_{ib}>v_i$ in the first alternative for the test restricted to genuinely attainable prices. The second alternative means that even the actor's least risky action retains a positive fraction of the forced departure probability along that sequence.

In the finite-cover proof, fix for each participant on each patch one of its applicable comparisons. On a patch using the second, some $c_\kappa>0$, uniform after the finite subcover, satisfies $e_b\le e_d/c_\kappa$ against its actual rivals for **every** tested action $d$. Then even a conditional loss of full range $R$ at this mark adds at most $t\rho_\alpha R e_d/c_\kappa$ to either the floor loss or the unrestricted Bellman gain. On the remaining patches the original bounds apply. Replace the coefficient $Rt$ of $e_d$ by $Rt(1+1/c_\kappa)$ in both estimates; in $B_i$ one can retain every principal forced share. Choose $t$ after $\kappa$ so that $Lt/c_\kappa\to0$. For the strict attainable-price argument the fixed neighborhood gives a fixed positive $c$; its unmonitored estimate is still $O(t+H_0\xi)$. Every calendar and punishment remains ordinary behavioral play.

The fixed mixed-lottery condition (1) is included in this extended marked criterion. Use its lotteries amongst the recorded marks. From (2), $U_i-r_{ib}\le C\lambda_{ib}$ on fully mixed profiles. The same inequality holds at every graph limit. If $\lambda_{ib}=0$, the recorded mark therefore pays at least $U_i$, which is at least $v_i$ for $v\in Q$. The joint exit guarantee supplies the required coalition. The color-game obstruction to the product-dependent test persists even allowing mixed marks and this alternative: with a fair conditional rival color, every row mark with any positive color mass has conditional reward exactly $1/2$, and Wait makes the minimal exit probability zero.

The catalogue can be chosen after covering the compact space. Record, for each player and each nonempty subset $E$ of their pure actions that can cause an exit, the vector of ratios $e_d/\sum_{a\in E}e_a$, $d\in E$, and the ratio $\min_a e_a/\sum_{a\in E}e_a$ on fully mixed rivals. These numbers are bounded and there are finitely many subsets. Keep the eligible pure actions' conditional rewards in the same graph. For a fixed mixed mark $b$, take $E$ equal to the eligible pure actions in its positive support. A jointly successful mark has $E\ne\varnothing$. Its normalized exit chance $e_b/\sum_E e_a$ is at least $\min_{d\in E} b(d)>0$; the conditional reward of $b$ and its protected ratio $\lambda_{ib}$ are entire continuous functions of these records for that fixed $b$, including at boundary marked points. Consequently (4) and the protected-ratio alternative can ask for *some* mixed mark tuple at each point of this single compact graph. Positivity and the reward comparisons persist on a patch for that particular tuple; a finite collection of actual tuples then suffices for the construction.

In fact $(1,0)$ in the color example belongs to $\mathcal C$ itself. Until a public column action other than Red, row plays Red with probability $p$ and Wait otherwise, and column always plays Red. If such a column action occurs without absorption, row waits forever. Honest absorption pays $(1,0)$ and has geometric rate $p$. Row can gain no more than the original honest timeout probability in the finite terminal test. Column receives zero until its first departure from its instructed action. Conditional on taking Blue there, the probability that row plays Red at that date is $p$; if absorption fails, the punishment prevents every future absorption. Taking Wait gives zero. Thus the unconditional terminal gain against every column deviation is at most $p$. With $p\downarrow0$ and a deterministic deadline $H_0$ satisfying $pH_0\to\infty$, regret and honest timeout vanish. The fair-color marked point therefore defeats the coalition coverage condition even at a *genuinely attainable* price; joint availability by itself cannot make coverage automatic.

## Coupling genuine prices to one-stage incentives

For the **strict** test on $\mathcal C$, the marked points tested can be restricted further. In the subset records above take $E$ to be all eligible pure actions of player $i$. Put $h_{id}=e_d/\sum_{a\in E}e_a$ on the graph, setting $h_{id}=0$ for identically ineligible actions. If $E$ is empty use zero scores for all that player's actions. Define $G_{id}(v)=h_{id}(r_{id}-v_i)$, interpreting the expression as zero for ineligible actions. Keep a marked point at price $v$ for this test only when for every player
$$
     \sum_d x_i(d)G_{id}(v)=\max_d G_{id}(v).                         \tag{5}
$$
At an interior product these are the one-stage best-reply conditions after dividing all of one player's payoff increments relative to return by the same positive quantity $\sum_{a\in E}e_a$. The quantities in (5) remain continuous on the enlarged compact graph and in $v$. In particular (5) retains incentive information when every unnormalized payoff increment tends to zero.

To prove the restricted strict test, add a cover patch with a dummy label wherever (5) is false. Its support requires a normalized best-reply gain above a fixed positive number for some player, using the actual supplied value vector. A positive honest hazard, a strict-protected coalition, or such a non-equilibrium patch is available everywhere on $\mathcal M\times\mathcal C$ by the hypothesis at (5). As in the strict test, pass to a finite cover on a fixed tube. The dummy label imposes no principal forced shares. At an actual Kakutani fixed point all free mass goes to maximizers of $G_{id}(V)$, because multiplying the original gain relative to return by a common positive scalar does not change its maximizers. The total compulsory mass is at most $t+\xi$. Since all scores are bounded in absolute value by $R$, the normalized best-reply gain of the entire product is at most $2R(t+\xi)$ for every player. This contradicts any active dummy patch's fixed lower bound for small $t+\xi$. Thus the previous proof, including its true-price tube and its lower bound on honest absorption, applies unchanged. This argument uses the fixed open margins of the strict test. For the weak test on $Q$, the lower gap on a dummy cover can deteriorate as $\kappa\to0$; the projection estimate alone supplies no uniform comparison to that gap.

## Weak reward comparisons at normalized equilibria

The weak test on $Q$ also suffices when imposed only at (5). Specifically, at each $v\in Q$ and each point of the compact marked graph with $e(x)=0$ satisfying (5), suppose there are simultaneous marks with $e(b_J,x_{-J})>0$ such that each participant has $r_{ib}\ge v_i$ or $\lambda_{ib}>0$. The marks may depend on this point. The conclusion is a uniform Nash payoff for the physical one-live-state game.

Form the preceding finite partition at tolerance $\kappa>0$, adding dummy patches on the open set where (5) fails. On the support of any dummy patch at least one normalized best-reply gap exceeds $g_\kappa>0$. On each forcing patch either $r_{ib}\ge v_i-\kappa$ (an affordable share) or $\lambda_{ib}\ge c_\kappa>0$ (a protected share) for each participant. Let $A$ be the number of patches and $\beta>0$ the common honest or joint hazard bound. These constants may all depend on $\kappa$.

At each backward step the honest continuation $V$ already belongs to $K$. For selecting and optimizing the next action use a different vector $v$, the Euclidean projection of $V$ onto the nonempty polytope
$$
        Q_V=\{z\in Q:z_i\le\max(V_i,m_i)\text{ for every }i\}.
$$
The point $m$ is feasible. By the polyhedral error bound of Hoffman, $\|v-V\|_\infty\le C_0\delta(V)$, where $\delta(V)=\max_i(m_i-V_i)_+$. The matrix in a half-space representation of $Q_V$ is fixed, and its right-hand side may vary. At $V$ only its lower floors can be violated. In particular $v_i=m_i$ when $V_i<m_i$; otherwise $m_i\le v_i\le V_i$. [Hoffman, *On approximate solutions of systems of linear inequalities*](https://nvlpubs.nist.gov/nistpubs/jres/049/4/V49.N04.A05.pdf)

In the stage fixed point, use $v$ as input both to the partition and to all players' unconstrained best replies. Continue to propagate the **true** vector $V^+=P_xV$ to the preceding date, with $P_x$ evaluated in the physical one-step law. More explicitly, a player's correspondence prescribes $\xi\nu_i+\sum_\alpha t\rho_\alpha b_i^\alpha$ plus all remaining mass on maximizers of $P_d v_i$ against the candidate rivals. Sum only over patches on which this player participates. Evaluate the continuous $\rho_\alpha$ at the actual fully mixed candidate and $v$. As before the restricted product simplex and this upper hemicontinuous correspondence with nonempty compact convex values satisfy Kakutani's hypotheses. At a fixed point the normalized gap at the **same** $v$ is at most $2R(t+\xi)$; take $2R(t+\xi)<g_\kappa$. Every dummy patch then has zero weight. A patch of weight at least $1/A$ supplies honest hazard at least $\beta(t/A)^n$, where $n$ is the number of players. This avoids having to compare $\delta(V)$ with $g_\kappa$.

Write $e_x=e(x)$, $B_i=\sum_\alpha t\rho_\alpha e(b_i^\alpha,x_{-i})\le e_x$, and $c=c_\kappa$ (use $c=1$ if there are no protected patches). For arbitrary tested $d$, comparison with its free-share version at the fixed point gives
$$
 P_d v_i-P_x v_i \le Rt(1+1/c)e_d+\kappa B_i+R\xi.                 \tag{6}
$$
Indeed the free scalar $D_d-e_d v_i$ is at most $R e_d$. An affordable share has $D_b-e_b v_i\ge-\kappa e_b$, and a protected share has $e_b\le e_d/c$. Full-support dust contributes at most $R\xi$.

Here is the uniform floor bound needed to return from virtual to true incentives. First suppose $V_i\ge m_i$, hence $V_i\ge v_i$. Against the fixed point rivals take a floor-best $d$ with $P_d m_i\ge m_i$. Since $v_i\ge m_i$, (6) gives $V_i^+\ge P_x v_i\ge m_i-Rt(1+1/c)-\kappa t-R\xi$. If instead $V_i<m_i$, then $v_i=m_i$. Let $f_i$ be the normalized free part of the prescribed marginal and $e_f=e(f_i,x_{-i})$. Free best replies satisfy $D_f-e_f m_i\ge0$. Affordable shares lose at most $\kappa B_i$ from their total exit surplus relative to $m_i$. Each protected share's hazard is at most $e_f/c$ because this comparison holds for every own pure action, and $e_x\ge(1-t-\xi)e_f$. The dust loses at most $R\xi$. The physical identity $V_i^+-m_i=(1-e_x)(V_i-m_i)+D_i(x)-e_x m_i$ therefore gives
$$
 (m_i-V_i^+)_+\le(1-e_x)(m_i-V_i)
          +\left(\kappa+\frac{Rt}{c(1-t-\xi)}\right)e_x+R\xi .
$$
Starting with $V=m$ at the deadline, the first bound controls every crossing of the floor. The second is a convex combination of the preceding deficit and a fixed number plus at most $R\xi$ per remaining stage. For $t+\xi<1/2$, all suffixes of a prefix of length $H_0$ have $\delta(V)\le \Delta=C_1(\kappa+t(1+1/c)+H_0\xi)$.

For the actual Bellman comparison, the correction to (6) is exactly
$$
      (P_dV_i-P_xV_i)-(P_dv_i-P_xv_i)=(e_x-e_d)(V_i-v_i).
$$
It is bounded above by $C_0\Delta(e_x+e_d)$. Stop before the sum of prescribed $e_x$ over the live stages already played and the proposed next stage would exceed $L$. Under honest play the expected sum of these hazards through absorption or deadline is at most one. The extra stop thus has honest probability at most $1/L$. Under *any* unilateral behavioral deviation the sum of prescribed hazards through played stages is at most $L$ pathwise and the expected sum of the actual conditional $e_d$ is at most one. Telescoping (6) with its correction, paying $m_i\le V_i+\Delta$ at an extra stop, and charging at most $R/L$ for changing the honest payoff gives terminal regret
$$
 Rt(1+1/c)+\kappa L+R H_0\xi+C_0\Delta(1+L)+\Delta+R/L .
$$
The honest timeout probability is at most $L^{-1}+(1-\beta(t/A)^n)^{H_0}$. Choose $L\uparrow\infty,\ \kappa L\to0$, then the finite cover, then $t>0$ with $Lt(1+1/c)\to0$ and $2Rt<g_\kappa/2$, then $H_0$ large enough for the geometric term to vanish, then $\xi>0$ with $LH_0\xi\to0$ and $2R\xi<g_\kappa/2$. If there are no dummy patches the gap restrictions are vacuous. The finite-prefix transfer yields the physical uniform payoff with a common profile at all sufficiently large horizons. The zero-range game is immediate. An independent mathematical reviewer reconstructed the projection, floor recurrence, fixed-point selection, deviation charge and stopping estimates. These steps have no new Lean verification.

**A genuine obstruction survives (5).** In the two-color game above take the genuinely attainable $v=(1,0)$. Approach the marked point in which row always waits and column uses each color with probability $1/2$: row places probability $\eta$ on each color and $1-2\eta$ on Wait; column places $\eta$ on Wait and $(1-\eta)/2$ on each color. The two eligible row actions each have normalized hazard $1/2$ and conditional reward $1/2$, so both have normalized score $-1/4$ and Wait has score zero. Each eligible column action similarly has normalized hazard $1/2$ and conditional reward $1/2$, hence each has score $1/4$; Wait has score zero. Thus both prescribed limiting marginals maximize their scores and (5) holds. At this profile every joint exit requires row to participate. Every eligible mixed row mark earns exactly $1/2<1$ at the marked point, and has protected ratio zero because row can always Wait. Hence no suitable coalition exists here. The obstruction uses a price achievable by genuine low-regret strategies, a marked profile satisfying all normalized best replies, and genuinely independent perturbations. It leaves open how to select favorable price/product pairs or use continuation strategies that depend on the observed actions.
