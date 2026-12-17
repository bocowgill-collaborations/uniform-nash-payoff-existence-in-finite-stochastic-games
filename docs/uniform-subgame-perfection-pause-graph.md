# Joint prices on a graph of regions with local stopping decisions

**Theorem (paper proof).** Consider the [full public stochastic game](uniform-subgame-perfection.md#exact-target) partitioned as follows.

* Some states are terminal for this construction. They may give permanent prizes or belong to closed games already satisfying the unrestricted target. Fix a vector at their original starts using those solutions.
* Partition the remaining states into finitely many regions. In a region $E$ one player $c=c(E)$ has its actions at every state partitioned into a nonempty set of safe actions and a possibly empty set of transfer actions. At least one state in the region has a transfer action. A safe action keeps play in $E$ against every rival tuple. Under **every** pure stationary joint safe policy, each state with a transfer action is hit almost surely from every state of $E$. A transfer action ends the current visit to $E$ and may have any physical successor, even a state in $E$ itself. A fresh visit starts whenever play transfers to a nonterminal state. Rewards, transfer laws and safe transition laws can depend on the entire action tuple and the state. The owner may differ by region.
* Also allow ordinary single-state regions in which every joint action is a transfer, with unrestricted action sets.
* Project each pure transfer tuple's successor law to the regions and a terminal symbol. In each region take the list of all these rows over all its states with transfers. Assume that **every selection of one row per region** gives a Markov chain hitting the terminal symbol almost surely from every region.

Then the unrestricted Cesàro target holds. In particular one can have a cyclic graph of individual states, each with a player able to hold play there forever by one or more actions with arbitrary rewards. Only the chain of transfers has to be transient. The same condition permits self-transfers. No bound on expected time to the next transfer under a deviator is needed.

The [one-stopper theorem](uniform-subgame-perfection-one-stopper.md) selects between a live payoff and an exit payoff. Closing a cycle of regions requires a selection at indifference. We implement *every convex combination* at that point by updating a public probability after each safe date. The update makes all the continuation comparisons hold simultaneously, without an external random signal. The fixed point selects both the preceding products and the prices of the actual destinations.

## A uniform bound on transfers

The case with only terminal states is immediate. Otherwise there is $T<\infty$ bounding the expected number of transfers under any physical policies from any history. To see this let $C_0$ be the set of all nonterminal regions. Obtain $C_{k+1}$ by retaining regions with a row supported on $C_k$. This decreasing sequence reaches the empty set, since otherwise one could choose rows preserving a nonempty set. Equivalently the maximal probability of still being nonterminal after $k$ abstract moves, computed by maximizing the expectation of the preceding probability over each list, is strictly below one everywhere for some $k$. Write $d<1$ for its maximum then. In the physical game the law of the first transfer from any visit, restricted to paths with a transfer, is a mixture of the listed rows with total mass at most one. Indeed condition on the pre-transition history and tuple and sum over transfer dates. Paths with no transfer contribute zero to the probability of making further transfers. The same bound $d$ thus applies to completing $k$ transfers with a nonterminal destination under arbitrary adaptive play. Iteration gives for instance $T=k/(1-d)$. Waiting, changing the transfer date or changing the transfer site cannot raise this bound.

## Simultaneous selection

Fix $B\ge1$ bounding absolute rewards and terminal targets. Use one variable $v(E)\in[-B,B]^n$ per region, where $n$ is the number of players. For a physical destination $t$ let $V(t)$ equal its region's variable or its fixed terminal target. A transfer is evaluated locally by $V(t)$, starting on the date **after** the transfer. This terminal vector is used for selection. Actual transfer-date rewards will be counted separately.

For a stopping region suppress the index $E$. Use the variables and responses from the [simultaneous selection for one stopper](uniform-subgame-perfection-one-stopper.md#simultaneous-selection), with every transfer successful and its prize the vector at its destination. Here are the definitions for this use. The safe mixture of the owner at state $s$ is $y_s$, the rivals' product is $q_s$, and $w$ is a probability distribution on the state-transfer pairs $(s,k)$. Write $P$ for the joint safe transition matrix and $\pi$ for its invariant probability. Let $g_i$ be the expected safe reward and $R_i(s,k,j)$ the expectation of $V_i(t)$ given the transfer action $k$ and rivals' tuple $j$. Set
$$
 A_i=\pi g_i,\qquad B_i=\sum_{s,k}w_{sk}\mathbb E_{q_s}R_i(s,k,j),
 \qquad \lambda_s=\frac{\sum_k w_{sk}}{\pi_s},
 \qquad b_i(s)=\frac{\sum_k w_{sk}\mathbb E_{q_s}(R_i(s,k,j)-B_i)}{\pi_s}.
$$
Use zero for $\lambda_s,b_i(s)$ at states without transfers. Choose the $\pi$-centered biases
$$
 u_i-Pu_i=g_i-A_i,\qquad h_i-Ph_i=b_i .
$$
These objects are continuous in all variables. Indeed every closed class of a stationary safe product contains every transfer site, by restricting to pure rows within the class. Hence there is one recurrent class, with all transfer sites of positive invariant mass. Harmonic functions are constant, giving invertibility of $I-P+\mathbf1\pi$ as in the one-stopper proof. Both right sides are centered. The same hitting assumption gives a uniform positive probability to hit any specified transfer site within a bounded number of dates, even under adaptive safe policies. Otherwise the sets of states from which a joint controller can surely avoid that site for successive lengths of time would stabilize at a nonempty closed set avoiding it.

For a rival $i\ne c$ and a pure action $a$, use the subscript or argument $(s,a)$ to replace only this rival's current action, retaining the displayed constants, distributions $w$ and biases. Put
$$
 \Delta_i(s,a)=g_i(s,a)-A_i+P_{s,a}u_i-u_i(s),\qquad
 H_i(s,a)=b_i(s,a)+P_{s,a}h_i-h_i(s).
$$
Both have mean zero under the prescribed marginal at that state.

Use the following simultaneous responses, with variables $t,r,p_i\in[0,1]$ local to the region.

1. Choose $y_s$ supported on maximizers of the owner's safe reward plus next $u_c$, and $w$ supported on maximizers of $\mathbb E_{q_s}R_c(s,k,j)$ over all state-transfer pairs.
2. Choose $t=0$ if $A_c>B_c$, $t=1$ if $A_c<B_c$, and any $t$ at equality. For each rival put $l=\max(0,2t-1)$ and $u=\min(1,2t)$. Choose $p_i=u$ if $A_i>B_i$, $p_i=l$ if $A_i<B_i$, and any $p_i\in[l,u]$ at equality. Choose each rival's marginal supported on maximizers of $(1-p_i)\Delta_i(s,a)+p_iH_i(s,a)$.
3. Choose $r=0$ for $t<1/2$, $r=1$ for $t>1/2$, and any $r\in[0,1]$ at $t=1/2$. The response for $v(E)$ is $(1-r)A+rB_{\rm prize}$, writing $B_{\rm prize}=(B_i)_i$.

At an ordinary region use best responses to the expected $V$ at the next state and take its expected vector as the response for $v(E)$. In all responses use the **input** variables on the right sides. In particular, the response for $v(E)$ uses the input $r$. This gives a product of nonempty convex compact values with closed graph on the product of boxes and simplexes. Kakutani gives a simultaneous fixed point. Fix all its data before choosing any tolerance. In a stopping region
$$
 v_c(E)=\max(A_c,B_c).
$$
Each safe override of the owner has conditional reward at most $A_c$ plus its expected bias drop. Each transfer override has expected destination price at most $B_c$. There is equality in the respective bounds on the selected supports.

## The two local regimes

An episode starts at a state of a region and ends at the first transfer. For an $N$-date comparison within this episode, count the true rewards through that date, and then pay $V$ of the actual destination for the remaining dates. If no transfer occurs by the deadline, count the actual rewards throughout. The policy after a transfer is not used in this local comparison.

For $t\le1/2$ the low regime of the one-stopper proof gives target $A$, and for $t\ge1/2$ its high regime gives target $B_{\rm prize}$. Both conclusions apply at equality. In fact at $t=1/2$ the owner is indifferent, every rival with $A_i>B_i$ has $p_i=1$, and every rival with $B_i>A_i$ has $p_i=0$. These are exactly the high and low requirements on rivals preferring the other regime. The two separate proofs apply with the same products and different public balance rules.

In detail, for any $0<\delta<1/4$ choose the [one-stopper balances and their parameters](uniform-subgame-perfection-one-stopper.md#the-public-prescription-and-its-duration-estimates) for the indicated regimes so that at each fresh start and each feasible internal history the honest local total is within
$$
 \delta N+C_h \tag{1}
$$
of $N$ times that regime's target, and the best unilateral total is at most the target total plus (1). This follows from the [physical estimates](uniform-subgame-perfection-one-stopper.md#accounting-for-the-physical-rewards) with success probability one and the fixed prices at destination. Choose the small drift and large starting balance for error strictly less than $\delta$ in the limiting estimates, and absorb short horizons into $C_h$, using bounded rewards. The additive constant is uniform over fresh starts since the regions, states and two regimes are finite. The comparison retains its public balance at every internal history. At an ordinary region simply use the selected Nash product. Its one-date comparison has error at most $2B$ in totals.

## An arbitrary mixture at indifference

It remains to start an episode with $t=1/2$ at the selected $r$. Maintain a public variable $x\in[0,1]$ with initial value $r$ and target
$$
 W(x)=(1-x)A+xB_{\rm prize}.
$$
If $x\le\delta$ switch permanently within this episode to the fresh low regime, and if $x\ge1-\delta$ to the fresh high regime. Replacing $W(x)$ by that regime's target costs at most $2B\delta$ per date. In the interior use the following rule.

For each rival $i$, let $\beta_i=B_i-A_i+e_i$ with $e_i=\delta$ when $B_i\ge A_i$ and $e_i=-\delta$ otherwise. Thus $|\beta_i|\ge\delta$. These shifts are only for the comparison. Choose a fixed number $a_0>0$ small enough that
$$
 a_0\max_s\lambda_s\le1/2,\qquad
 a_0\max_i\|h_i\|_\infty\le\delta,\qquad
 a_0\left(\max_s\lambda_s+\sum_{i\ne c}\max_{s,a}|H_i(s,a)|/\delta\right)\le\delta/2 .
$$
The owner uses transfer $k$ with probability $a_0w_{sk}/\pi_s$ and otherwise uses $y_s$. Rivals use $q_s$. After a safe move with observed rival actions $j_i$, set
$$
 (1-a_0\lambda_s)(x'-x)
 =-a_0\lambda_s(1-x)-a_0\sum_{i\ne c}H_i(s,j_i)/\beta_i . \tag{2}
$$
This is a deterministic public update. It lies in $[0,1]$ because $|x'-x|\le\delta$. It applies after any feasible safe move, including an unsupported owner label.

Under honesty or any unilateral rival deviation the expected duration of the interior part is bounded by a constant $D_\delta$ at every interior history. Fix $s_*$ with $\lambda_{s_*}>0$. Under any adaptive safe policy $s_*$ is visited within $L$ dates with probability at least $b>0$ as proved above. In a hypothetical run continuing the interior rule, the probability of no earlier transfer and then an attempt there within the $L$ dates is at least $b2^{-L}a_0\lambda_{s_*}$. This follows by sampling the safe trajectory with the rivals' policy on safe histories and conditioning on the first visit. Stopping earlier at the boundary only shortens the interior part. Thus one may take $D_\delta=L2^L/(b a_0\lambda_{s_*})$ by successive blocks.

For rival $i$ use the price
$$
 Z_i(s,x)=A_i+x\beta_i+a_0h_i(s)
$$
and on an interior transfer use the price $V_i(\text{destination})+e_i$. For a current pure override $a$ of $i$, the expected change of this price on one interior date is
$$
\begin{aligned}
 &(1-a_0\lambda_s)\beta_i\mathbb E[x'-x\mid\text{safe},a]
 +a_0\lambda_s(1-x)\beta_i+a_0b_i(s,a)\\
 &\hspace{3em}{}+a_0(1-a_0\lambda_s)P_{s,a}h_i-a_0h_i(s)
 =-a_0^2\lambda_s P_{s,a}h_i . \tag{3}
\end{aligned}
$$
Indeed, conditional on the safe choice of the owner and the rival's current action, all other rivals' terms in (2) have mean zero by independence. Substitution leaves $-a_0H_i(s,a)$ from the first two terms, yielding (3). The bias and the updated $x'$ may be correlated. Their contributions to the price are additive, so no factorization is used. This argument covers every rival, including one with $A_i=B_i$.

Stop at the first transfer, switch, or deadline, whichever comes first. At a switch or surviving deadline use the price $Z$ at that next state and probability. The expected total absolute drift error in (3) is at most $a_0\|h_i\|_\infty\le\delta$, since the sum of the expected conditional transfer probabilities on interior dates is at most one. The initial price differs from $W_i(x)$ by at most $2\delta$. On transfer the terminal error is $\delta$, and at a switch the error relative to its endpoint regime is at most $(2+2B)\delta$.

Multiplying the stopped price by $N$ in this comparison introduces an error at most $(2B+2)D_\delta$ for the dates already consumed, since both the true receipts and stopped prices are bounded by $B+1$. For the remaining dates after a transfer use the actual destination price, and after a switch apply (1) conditional on the switch history. If the deadline comes first, all the evaluated dates are already consumed. It follows that the honest total is within
$$
 (6+2B)\delta N+(2B+2)D_\delta+C_0 \tag{4}
$$
of $NW_i(x)$, and the unilateral total has the same upper error. Here $C_0$ bounds (1) at all fresh starts. These estimates apply also from an arbitrary interior history, for its current $x$.

The owner can prevent transfer. Its comparison must also allow an interior that lasts forever. Its price is $W_c(x)=A_c=B_c$ throughout the interior and in either regime. During the interior, on every safe action, the reward plus the expected next $u_c$ is at most $W_c(x)+u_c(s)$. On a transfer the expected destination price is at most $W_c(x)$ and the current reward costs at most $2B$ in excess. Sum the bias inequalities until the first switch, transfer or deadline. The bias terms cost at most $2\|u_c\|_\infty$ because safe moves occur consecutively before that stopping time. At a transfer date the remaining number of dates is known, so the bound on its conditional expected destination price gives the upper comparison for all remaining local dates. At a switch use (1). These give upper error $\delta N+C_0+2B+2\|u_c\|_\infty$ for the owner, with two-sided error under honesty by the supported equalities. This argument allows any adaptive changes of safe labels and of transfer site or action, even if the interior persists forever.

## From visits to one profile

Use the selected regime or interpolation at every fresh region entry, starting with the data of the actual state. After a transfer the next region starts afresh, including after a transfer back to the same region. At a terminal destination start the fixed solution for that state at accuracy $\delta$. At any feasible history the full sequence of modes and balances since the most recent transfer can be recovered from the public record. Only the players' independent choices and the original transitions are used.

For each episode begun during $N$ dates, let $n'$ be the number of dates remaining at entry. Consider the quantity
$$
 \text{total receipts through the end of the episode or the deadline}
 + n'' V_i(\text{destination})-n' v_i(E),
$$
where $n''$ is the remaining number after a transfer and the middle term is zero without one. At a starting history already inside an episode use its current local target for the last term. Conditional on the entry record, the upper expectation under a deviation is at most $(6+2B)\delta n'+C_*$, and the honest expectation has the same two-sided bound, by (1), (4), and the owner and ordinary-state comparisons. Here $C_*$ is a common finite constant for fresh starts. The first episode can instead have a fixed constant $C_h$ depending on the initial history. A terminal visit counts once, with no further transfer, and uses its fresh root estimates. Its honest error is at most $\delta n'+C_*$ and deviation upper error at most $2\delta n'+C_*$ by enlarging the common constant for short horizons.

Sum over these conditional comparisons. All inserted destination terms cancel with the next initial terms on the actual trajectory. There are at most $1+T$ episodes in expectation, counting a possible terminal visit. Thus the total honest two-sided error and unilateral upper error from a nonterminal history are at most
$$
 (6+2B)(1+T)\delta N+(1+T)C_*+C_h .
$$
The comparison applies even when the continuation policy after a transfer depends on the entire record and the horizon. From a history inside a terminal solution use that solution's given all-history comparison.

The prices $V$ were fixed before $\delta$. Take $\delta$ small enough for twice the proportional error to be strictly below the requested tolerance. Increase the cutoff at each history for the remaining additive terms and take the maximum cutoff over the original starts. This gives the fixed root vector, a single profile for each tolerance, and all the required continuation inequalities.

The proof allows arbitrary rewards on the dates of a transfer by charging them once per episode. When a deviator can make arbitrarily many transfers in expectation, this charge and the repeated continuation errors require further control.

## A weaker cycle condition using individual continuation prices

**Extension.** The last hypothesis of the theorem can be replaced by the following test at a simultaneous fixed point of the selection. In particular the test can hold with no terminal states. A transfer can change several players' prices in different directions.

For each player $i$ make its own lists of substochastic rows over regions. Start with the following conditional transfer laws and omit terminal destinations.

* In a region owned by $i$, take every transfer action at every transfer site against the selected rivals $q_s$.
* In another owner's region, at each $s$ with $\lambda_s>0$ take every pure action of $i$ against the remaining rival marginals and the owner's conditional transfer weights $w_{sk}/\sum_k w_{sk}$.
* At an ordinary region take each action of $i$ against the selected opponents.

Replace entries to regions $E'$ with $v_i(E')\ne v_i(E)$ by zero. Also replace the entire list at a stopping region with $r=0$ and $A_i\ne B_i$ by the zero row. Require every stationary row selection in these lists to be transient, separately for each $i$. Here a missing row mass is treated as termination. Equivalently there is no nonempty set of regions in which each region has a remaining row supported on the set with mass one. This is a condition on **conditional** transfers, with no restriction on how long play can continue before a transfer.

### Charges for transfers

Fix $i$. In every mode the conditional transfer laws against any deviation by $i$ lie in the indicated lists before erasure, or in their convex hull, by conditional independence. Conditioning first on the pre-transfer record, and taking account of the chance of never transferring, gives mixtures with total coefficient at most one. Several refinements to (1)–(4) apply at fresh entries.

* Where $r=0$ and $A_i>B_i$, the deviation upper comparison can retain the negative term
  $$
  -(A_i-B_i)\mathbb E[n''], \tag{5}
  $$
  with $n''$ as in the episode comparison above. For a rival this follows by retaining the term $(B_i-V_i)r_i(s,a)$ in [equation (5) of the one-stopper proof](uniform-subgame-perfection-one-stopper.md#accounting-for-the-physical-rewards). Its coefficient before dividing by the horizon is the conditional transfer probability times the number of dates remaining after that date. For the owner, apply the safe bias comparison up to the first transfer, retaining that its expected destination price is at most $B_c<A_c$. The bounded initial and final bias and the one transfer-date error enter the additive constant.
* Where $r=0$ and $A_i<B_i$, player $i$ is an unmonitored rival in the low regime. The probability of ever transferring under its deviation is at most $1/2$ by the [low-regime estimate](uniform-subgame-perfection-one-stopper.md#the-public-prescription-and-its-duration-estimates), increasing the initial balance if necessary. The same bound holds honestly at **all** low entries. These claims concern fresh entries. The upper bound on the chance of transfer comes from the sign of the expected balance update and applies even with arbitrary safe transitions.

For the deviation upper comparison choose $0<\kappa<1/(4B)$ and apply $f(x)=x-\kappa x^2$ to every stage receipt, initial price and destination price. Within each episode expand at the scalar entry price $p=v_i(E)$, using
$$
 f(x)-f(p)=f'(p)(x-p)-\kappa(x-p)^2,\qquad
 1/2\le f'(p)\le 3/2.
$$
Do this separately for every date consumed and for the destination price with weight $n''$. The conditional upper bound is at most twice the previous error minus
$$
 \kappa\mathbb E\big[n''(V_i(\text{destination})-p)^2\big],
$$
with zero charge on no transfer, and with at least half of (5) retained where applicable. For the honest lower comparison take $f(x)=x+\kappa x^2$ and bound the negative of the transformed difference. The same squared charge applies. The honest upper comparison is included among deviations.

For an upper comparison call a transfer a cut if it moves to a region with different $i$-price or leaves a region with $r=0$ and $A_i>B_i$. For a lower comparison only use the price-change cuts. For both, there is a fixed $d>0$ such that the conditional bound subtracts at least $d\mathbb E[n''\mathbf1_{\rm cut}]$. Take the minimum over the finitely many positive charges, or one if there are none. At a terminal visit apply the same expansion to the root comparison, with no further transfer.

### Summing through cycles

Between cuts the expected number of episodes, including a possible terminal visit, is bounded by a finite $T_*$ uniformly over histories at **fresh** entries. Indeed the remaining row lists are transient by the test. At the erased low regions where no charge is used, the actual row has mass at most $1/2$. Reinstating such rows preserves transience by the closed-set characterization, since they cannot be full-mass witnesses. Apply the bounded-block proof for transfers to this finite collection of rows, with convex mixtures and further missing mass allowed. In particular $T_*$ is independent of the accuracy parameters once the required $1/2$ bounds hold.

Take a fresh start with $N$ dates and count episodes with $n'\ge K$, for an integer $K$ to be chosen after all additive constants. Stop at the first remaining horizon below $K$ and cover it at cost at most $4BK$. Put $R=\mathbb E\sum n''\mathbf1_{\rm cut}$ over counted episodes. Divide at cuts into successive runs of counted episodes. Their initial remaining horizons have expected sum at most $N+R$ and their expected number is at most $1+R/K$. Consequently
$$
 \mathbb E\sum n'\le T_*(N+R),\qquad
 \mathbb E\#\{\text{counted episodes}\}\le T_*(1+R/K).
$$
Both inequalities condition at run starts and use that the remaining horizon is decreasing. The inserted transformed prices telescope. Writing $e=(6+2B)\delta$ and using a common fresh constant $C_*$, the transformed total error on the indicated side is at most
$$
 2eT_*(N+R)+2C_*T_*(1+R/K)+4BK-dR . \tag{6}
$$
For fixed $\kappa$, first make $2eT_*<d/2$, then take $K$ large enough that $2C_*T_*/K<d/2$. This disposes of $R$ even when its unrestricted size could be of order $N^2$. Returning to the original total adds at most $2\kappa B^2 N$ once, since only physical receipts and the starting price remain in the telescoped comparison. From an interior starting history complete the first episode with its own local error before applying this bound to a fresh remainder, allowing one extra fixed additive constant and $eN$ in proportional error. First choose $\kappa$ small for the desired accuracy, then $\delta$ small and $K$ large as above. All remaining errors vanish after division by $N$ with the history fixed. This proves the extension with the original fixed targets.

## A common owner who can transfer forever

**Extension.** Suppose every stopping region has the same owner $c$ and there is at least one other player. Ordinary regions are still allowed. The following variant needs the cycle test **only for the other players**, at a modified joint selection. It lets $c$ choose indefinitely many transfers even within a single level of its price. No cycle condition on its unilateral rows is imposed.

### Prices and the remaining tests

For $z>0$ use the same Kakutani responses but change the prize used by $c$ on every transfer, also in ordinary regions. Write $u(z,s)$ for the owner's safe bias $u_c(s)$ in the region of $s$, using zero at ordinary and terminal states. For a transfer tuple $a$ leading from $s$ to $s'$ use the owner's prize
$$
 \widehat R_c(z,s,a,s')=
 \frac{V_c(z,s')+z\big(u(z,s')+g_c(s,a)-u(z,s)\big)}{1+z}. \tag{7}
$$
Here $g_c(s,a)$ is the physical reward. Use the original destination variables $V_i(z,s')$ for every other player. As before the responses use input variables, including when computing biases and the destination values. The safe bias is independent of the transfer prices and uniformly bounded, say by $U_*$, over the compact product of safe profiles. Use a price box with bound $B\ge1$ larger than the physical reward bound plus $2U_*$ and the terminal price bound. Then (7) belongs to this box. Kakutani applies at each $z$.

Select a semialgebraic branch of fixed points for small $z>0$ and let $v^*$ denote the limits of their region prices, using $V^*$ at physical states. Such branches exist by real quantifier elimination and successive coordinate minima in compact fibers. Every function in the selection is semialgebraic, by the finite matrix formulas for safe policies and the polynomial best-response and interval tests. All selected variables and the safe biases are bounded, so they have limits and, on a tail, their derivatives are $O(z^{\nu-1})$ for some $0<\nu<1$ by the [one-variable estimates](uniform-subgame-perfection-public-block-clock.md#the-shorter-honest-horizon). The theorem applies if some such branch passes the following tests.

For each $i\ne c$ take the unilateral transfer lists of the preceding extension in the limit. Include the limiting conditional rows at **every** site with $\lambda_s(z)>0$ for arbitrarily small $z$, even if $\lambda_s(z)\to0$. The conditional weights exist on a tail and have limits by semialgebraicity. Use $v_i^*$ for price-change erasures. Erase low-region lists when $r(z)\to0$ and the limiting $A_i,B_i$ are different. Require transience after these erasures. The bounded-block constant can be taken uniform when the retained row entries vary sufficiently little from their limits, by continuity of the finite-step maxima. More explicitly, choose an integer $k$ and an upper bound $d_0<1$ on the maximal mass surviving $k$ steps with the limiting lists, reinstating any uncharged low rows at half mass. With all row perturbations sufficiently small the maximal mass is at most $(1+d_0)/2$, even when selected adaptively at successive visits.

### A balance updated only at transfers

Use $M\ge K_0$, initially $K_0$, and $z=M^{-p}$ with $p>1$ close enough to one that $p(1-\nu)<1$. Use that fixed point for the entire episode, with the same local rules as above. The balance $M$ is separate from any local balance. Against the prescribed other players, for a pure owner action let $g$ be its conditional physical mean and $P_a$ its actual transition row. Put
$$
 X=g-V_c(z,s)+P_a u(z,\cdot)-u(z,s).
$$
A safe action has $X\le0$ by the owner's safe comparison and $V_c(z,s)\ge A_c$. By (7) every transfer action satisfies
$$
 P_a V_c(z,\cdot)-V_c(z,s)\le -zX . \tag{8}
$$
This also holds for every owner's row at an ordinary region by its one-stage Nash condition. For a small $\alpha>0$ update $M'=\max(K_0,M-X+\alpha)$ on transfers and keep $M'=M$ on safe dates. This public update uses the realized owner action and the prescribed opponent product, even if the actual rivals deviated.

Write $\phi(M)=M^{1-p}/(p-1)$ and $W(M,s)=V_c(M^{-p},s)+\phi(M)$. On every transfer action,
$$
 \mathbb E W(M',s')-W(M,s)\le-\alpha z/2 \tag{9}
$$
for large enough $K_0$. Indeed $|M'-M|$ is bounded by a constant $D$ independent of $K_0$, and reflection reduces $\phi$. The scalar change is at most $z(X-\alpha)+O(z/M)$. The change of $V_c$ due to the parameter update is $O(M^{-1-p\nu})=o(z)$, so (8) gives (9). On safe actions $W$ stays constant. Use the accounting update on a transfer to a terminal game too, then freeze $M,W$ and use its fixed terminal price as the virtual reward thereafter.

Reflection costs at most $D$ and can occur only at $M\le2K_0$. Take $L\ge2D(2K_0)^p/\alpha$. With $F(M,s)=M+LW(M,s)+u(M^{-p},s)$ one has
$$
 g-V_c(z,s)\le F(M,s)-\mathbb E F(M',s')+2\alpha . \tag{10}
$$
For a safe action this is the safe bias inequality. On a transfer the reflected balance gives $X\le M-M'+\alpha$ plus its reflection cost. The drop (9) pays that cost where necessary. Changing the next safe bias's parameter costs at most $\alpha$ by the derivative bound. This proves (10). The accounts satisfy (9) with nonpositive drift and (10) also on virtual terminal dates, using zero bias there.

At any given history of the region construction, $F$ is finite and bounded below globally. Sum (10) for the physical horizon $N$ with the virtual terminal convention. Since $V_c\le W$ and $W$ is a supermartingale, the resulting owner average is at most
$$
 V_c^*(s)+2\alpha+o_{K_0}(1)
 +\frac{F(M,s)-\inf F}{N}.
$$
This applies to every unilateral deviation, including those changing the state and label sequence forever. The owner price at an inherited history tends to $V_c^*(s)$ as well. Where the two regimes can both be used the owner has $A_c=B_c$, and otherwise the chosen endpoint attains its maximal price. The virtual terminal comparison can be replaced by actual continuation at cost at most $2\delta+O_\delta(1/N)$, by the finitely many fresh terminal witnesses.

### Other comparisons and honest play

All local estimates at fresh visits are uniform for sufficiently large $K_0$ at fixed $\delta$. In the one-stopper proof the safe and prize biases and the action scores stay bounded on the selected branch. In each region some fixed site has $\lambda_s$ bounded away from zero because $w$ has mass one. Thus the finite hitting bound, the lower bound for that site's transfer intensity, and upper bounds on the scores and $\lambda_s$ give uniform choices of the small local drift and large local starting balance. In (2) use a common positive $a_0$ sufficiently small for the same bounds. Interior duration is then uniformly bounded. For any region with $r(z)\to0$, the initial rule uses the low regime on a sufficiently small tail, even when the chosen $r(z)$ is positive. In this extension define the low cuts in (5) only at regions with $r(z)\to0$ and strictly positive limiting $A_i-B_i$. Use half that limiting gap on a sufficiently small tail. An episode switching to low from an interior interpolation does not create a low cut by that fact alone. The probability bound $1/2$ is likewise uniform.

Evaluate each fresh local comparison first at the selected $z$, charging (7) as the owner's terminal prize in that episode. Its difference from $V_c^*$ at the actual destination is uniformly $o_{K_0}(1)$. For rivals the same follows directly from convergence of the selected prices. Replacing the entry target by $v^*$ and the terminal price by $V^*$ therefore increases the proportional local error by at most $2\delta$ after increasing $K_0$. This bound uses uniform convergence on the whole tail and is independent of the next balance update. For each rival, (6) now applies with $e=(8+2B)\delta$ and the limiting prices. It gives its two-sided honest bound and unilateral upper bound. The same per-episode two-sided honest error applies to the owner, by using the local proof for the selected prize (7). The actual transfer-date reward is still the bounded physical reward in every local comparison.

For clarity, a bound on the number of episodes weighted by their residual lengths is needed to sum the owner's **honest** errors. Fix one rival and use the lower comparison (6) for it with a fixed $\kappa>0$ and the limiting price cuts. The transformed total error on the left is bounded below by $-4BN$. In the notation of (6) choose $2eT_*\le d/4$ and $2C_*T_*/K\le d/4$. It follows that
$$
 R\le\frac{2}{d}\big((4B+2eT_*)N+2C_*T_*+4BK\big).
$$
In particular $R\le C_1N+O_{\delta,K}(1)$ with $C_1$ independent of $\delta$ for all sufficiently small $\delta$. Apply the same run count on the honest paths to the untransformed owner errors. The total is at most
$$
 eT_*(N+R)+C_*T_*(1+R/K)+4BK .
$$
Its limiting rate can be made arbitrarily small by first shrinking $\delta$ and then increasing $K$. A first inherited episode uses its own additive constant and at most one additional local proportional error. The constant $K$ merely truncates the accounting when few dates remain. The balance starts at $K_0$.

Thus, given the root vector $V^*$ selected before the tolerance, choose $\kappa$ for the rival comparisons, $\alpha$ for (10), $\delta$ for all local errors, and sufficiently large balances and accounting cutoffs as above. From terminal histories the installed closed-game profile gives the required continuation test. From all other histories choose the horizon large enough for the remaining additive terms, taking a common maximum at the original starts. All the displayed estimates allow deviations chosen separately for the horizon. This proves the extension.

## Recurrent graphs and costly forced actions

A different argument solves a class in which every player can keep the game live. It also permits arbitrary transitions on the extra actions of a player who can force a return. It uses only stationary products.

**Theorem.** In an arbitrary finite game, choose a set $D$ of state-player pairs and a fixed mixed action $m_{si}$ at each $(s,i)\in D$. For $0<\eta<1/2$ restrict the corresponding marginal to
$$
 \eta m_{si}+(1-\eta)y,\qquad y\text{ any mixed action at }s,
$$
and leave every other marginal unrestricted. Assume the following for all sufficiently small $\eta$.

1. Every stationary product satisfying these restrictions has one recurrent class, possibly with transient states.
2. For each $(s,i)\in D$ and every such product of the other players, from each possible successor of $m_{si}$ against that product, player $i$ has a policy satisfying its own restrictions which hits $s$ in expected time at most $T$. A common finite $T$ works for all the indicated products, sites, players and small $\eta$. The policy may depend on the opponents. A successor already at $s$ needs zero dates.

Then the unrestricted target holds, with stationary profiles and a common horizon cutoff over all histories. The return condition concerns the cost to the player whose action is forced. The actions that the player might prefer instead may have arbitrary rewards and transitions.

**Proof.** For any such product the invariant law $\pi$ and the $\pi$-centered biases $u_i$ solving
$$
 u_i-Pu_i=g_i-v_i\mathbf1,\qquad v_i=\pi g_i
$$
are continuous on the compact restricted product set, by uniqueness of the recurrent class and the same inverse-matrix argument as above. Use Kakutani on that set with each marginal maximizing the expected current reward plus the next bias over its restricted simplex. At a fixed point for the given $\eta$, every admitted current action has
$$
 \Pi_i(s,a):=g_i(s,a)-v_i+P_{s,a}u_i-u_i(s)\le0,
$$
with equality on the prescribed marginal. Hold the opponents fixed. From any successor $t$ in hypothesis 2, sum this inequality for the admitted return policy up to the hitting time of $s$. Truncate first and use the finite expectation and bounded bias for the fixed product. For a common reward bound $B$ this gives
$$
 u_i(t)\ge u_i(s)-2BT,
 \qquad \Pi_i(s,m_{si})\ge-2B(1+T).
$$
For any unrestricted pure action $a$ at this site the prescribed constraint admits the mixture of $a$ and $m_{si}$. Thus
$$
 (1-\eta)\Pi_i(s,a)\le-\eta\Pi_i(s,m_{si})\le2B\eta(1+T).
$$
At other sites for $i$ there is no error. Telescoping over all $N$ dates bounds every deviating average by
$$
 v_i+\frac{2B\eta(1+T)}{1-\eta}+\frac{2\|u_i\|_\infty}{N},
$$
while the honest average differs from $v_i$ by at most the last term. One may allow $T$ to depend on $\eta$ provided $\eta T\to0$. Pass along $\eta\downarrow0$ to a convergent subsequence of the mean vectors, fixing the limit as the payoff at each state. For any tolerance use a sufficiently late product and increase the common cutoff to handle its finitely many biases. The conditional comparisons apply from every recorded history and to arbitrary behavioral deviations. $\square$

**Different rates.** One can use a separate positive rate $\eta_{si}(d)$ at each forced pair, tending to zero as $d\downarrow0$. It suffices to bound the expected return time **averaged over the forced row** by $T_{si}(d)$, uniformly over the indicated opponents, with
$$
 \max_{(s,i)\in D}\eta_{si}(d)T_{si}(d)\longrightarrow0.
$$
Indeed integrate the stopped inequality for $u_i(t)$ over that row before bounding $\Pi_i(s,m_{si})$, and take the maximum of the resulting finitely many one-step errors. Thus one forced move may rely on another, more frequent forced move for its return.

**Communicating ordinary actions.** One common controller may have an arbitrary number of extra actions at some sites. Suppose that after removing those actions, every pure stationary joint policy visits every site of removal almost surely from every state. The extra actions may include self-loops with arbitrary rewards. Force a fixed mixture on the retained actions at each such site. Every closed class of a constrained product must contain all removal sites, by choosing supported retained actions there and one supported tuple elsewhere. For returns the controller may use the forced mixture at all removal sites and any retained actions elsewhere. The uniform hitting argument above gives a common $T$ against all rival products, including the ones selected as $\eta$ tends to zero. If there are no removal sites this argument instead needs the original single recurrent class hypothesis. This proves the result for an ordinary graph recurrent under every stationary choice, including the case where the minimum payoff guaranteed by the owner increases upon adding its pauses.

**A controller with one rule for communication.** More generally, suppose one player has a stationary rule under which every pure stationary rival tuple gives an irreducible chain. Force that rule at every state for just this player. For any constrained product, its transition graph contains the graph of this rule against some supported pure rival tuple, so it is irreducible. The owner can use its rule everywhere to return to any site in uniformly bounded expected time. Thus all of that owner's other actions, including arbitrary state changes, are covered.

## Different owners on different cycles

The discounted argument can be applied to several owners simultaneously, even when there is no common player controlling all the regions. Assume at least two players. Give each ordinary region an arbitrary owner as well. Write $o(E)$ for the resulting assignment, retaining $o(E)=c(E)$ on stopping regions. Use (7) in each region for **its own** $o(E)$ and keep the original destination variables for all other players. In that formula $u_i(z,s)$ is the safe bias of $i$ at a state of a stopping region owned by $i$, and zero everywhere else. As in the common-owner case take a semialgebraic branch, with prices converging to $v^*$.

**Test.** For each $i$ make a graph of the following items.

* If $o(E)\ne i$, the item is one episode from a fresh visit to $E$. Use the limiting unilateral row lists of the common-owner extension, including all sites with positive transfer intensity on a tail. Apply both the $i$-price erasure and the low-region erasure described there.
* If $o(E)=i$, the item is a whole run starting at $E$ and continuing through consecutive regions owned by $i$, up to the first transfer to a region owned by someone else or a terminal game. For its row list allow a point mass at **each** non-$i$ region reachable by a finite sequence of transfers with all preceding regions owned by $i$. Here one may allow all sites and all action tuples. Include the zero row. Erase entries to destinations with $i$-price different from $v_i^*(E)$. A run may continue forever, in which case there is no next item.

If every stationary row selection is transient in each of these graphs, the unrestricted target holds. In particular cycles internal to a single owner's regions are tested through that owner's entire run when considering its own deviations. There is no requirement on expected run length for that comparison. The use of point masses only enlarges the possible exit laws, and any smaller lists containing all the conditional laws up to convex combinations and lost mass would work as well.

**Proof.** Initialize $M=K_0$ at the beginning of a run of any owner. Use the fixed point at $z=M^{-p}$ throughout each episode, updating the current owner's $M$ on transfers as in (8)–(10). At an owner change initialize the new balance at $K_0$, independently of the old balance. This rule specifies one profile for all players. Every interior history has a known current owner and balance, and any local regime balance or interpolation variable is recovered as before.

For the upper comparison of $i$ on its own run use (9)–(10) until the run exits or the horizon ends. At exit, for this comparison only, retain the accounting update of $M$ and pay the price $V_i(z',s')$ for all remaining dates, where $z'$ uses that update. Freeze the accounting variables thereafter. The bias $u_i$ at this destination is zero, so (8)–(10) include the exit step. The actually inserted residual price $V_i^*(s')$ differs uniformly from this virtual price by $o_{K_0}(1)$, regardless of the new owner's balance. The same bounds therefore give, conditionally at every fresh run entry, the local upper error
$$
 (2\alpha+o_{K_0}(1))n'+C_{K_0,\alpha}
$$
for the entire item, with an inherited constant at an interior start. A nonowner item admits the preceding single-episode upper estimate with the strict low charge where applicable, uniformly regardless of the other owner's current $M$. At a terminal entry use the closed game's root comparison. All items have arbitrarily small common proportional error $e$ and some finite common additive constant $C_*$ at fresh entries.

Apply the concave transform and the proof of (6) to these items for player $i$. An owner item pays the actual stage receipts throughout its run, so its price-change charge uses the price at the first destination outside the run. All actual exit laws under a deviation are covered by the stated lists. The constants $T_*$ can be maximized and $d$ minimized over finitely many players, taking a fixed positive $d$ when no charged cut is possible. This gives every player's unilateral upper bound, with the original limiting prices. The first inherited item may always be accounted for separately with its current local target and additive constant.

It remains to justify honest lower bounds because an owner item may contain unboundedly many episodes. For each $i$ apply its **upper** transformed comparison also to honest play. The left side is bounded below by $-4BN$, so (6) with $2eT_*\le d/4$ and $2C_*T_*/K\le d/4$ gives
$$
 R_i\le (2/d)\big((4B+2eT_*)N+2C_*T_*+4BK\big).
$$
The run count following the cuts therefore bounds the expected sum of initial remaining horizons of counted $i$-items by $T_*(N+R_i)$ and their expected number by $T_*(1+R_i/K)$. These bounds hold for the same honest path law for all players. In particular take any two distinct players $i,j$. Each physical episode with initial remaining horizon at least $K$ is a single nonowner item in at least one of these two decompositions. A terminal visit is included as well. Thus the expected sum of initial remaining horizons of these episodes is at most $T_*(2N+R_i+R_j)$, and their expected number at most $T_*(2+(R_i+R_j)/K)$.

For an inherited start the same count is available by first charging the one inherited episode separately and then starting the item decompositions at the next episode. At that fresh episode its current owner may still have an inherited $M$. When applying the **run** upper estimate there, the initial account $F$ may then require a larger additive constant, but it is bounded in terms of the starting history alone: $M$ changes by at most $D$ on the one preceding transfer. Subsequent owner runs start at $K_0$. All fresh local single-episode constants are uniform over $M\ge K_0$.

Now telescope the two-sided untransformed **single-episode** estimates for honest play in each coordinate. They hold also within owner runs by the uniform replacement of (7) with the actual limiting price at each transfer. With the counts just proved the limiting error per date is bounded by a constant, independent of small $e$ and large $K$, times $e+C_*/K$, with $\kappa$ fixed. The uncontrolled remainder costs at most $4BK$ in totals. First take $\kappa$ small, then $e$ small using the local tolerances and the starting balances, and then $K$ large. This proves the honest comparisons. At histories inside closed terminal games use their own continuation tests. Taking the finitely many root cutoffs together gives the asserted result.

## A communicating graph with different pause owners

**Theorem.** At every state give each player a nonempty set of ordinary actions. Certain states also have one owner with one or more additional actions called pauses. A pause holds the state for one date and pays a fixed vector depending on the state and pause label. Different states may have different owners. Assume that every pure stationary joint ordinary policy hits every pause site almost surely from every state. With at least one pause site, this game satisfies the unrestricted target, with finite public memory and a common cutoff over all histories at each tolerance. Ordinary tuples have arbitrary rewards and transitions.

Here a pause can be followed by an ordinary action at the very next date. In particular, a different player may take over at the successor and keep the game there forever. The proof uses the degree construction of [controlled attempts](uniform-subgame-perfection-controlled-attempts.md) in an auxiliary game with irreversible exits. Two issues arise in using it. A player can reconsider a previously prescribed exit, and a player who ought to deter someone else's endless ordinary play may strictly prefer doing so for only a finite time.

Subtract each owner's largest own pause receipt from all that player's rewards. For now suppose the best pause of each owner is unique over its sites and labels, and denote the vector of this best pause by $R^i$, so $R^i_i=0$. Write $B\ge1$ for a bound on the absolute normalized rewards. Let $H$ bound the expected time to the next pre-action visit to any specified pause site under any adaptive joint ordinary policy. Such an $H$ exists by the closed-set argument in the simultaneous selection above. The bound also applies when counting only ordinary transitions between pauses, up to truncation. To see this for a finite horizon, extend play by ordinary moves after it. The conditional law of the next ordinary tuple, ignoring intervening pauses, defines a randomized joint ordinary policy. The next transition given that tuple has the original law. Pauses have no effect on the state.

### Removing some pause options and testing a single permanent pause

Choose a stationary Nash product for ordinary play with mean $A$ and bounded biases $u_i$ satisfying
$$
 g_i(s,a)-A_i+P_{s,a}u_i-u_i(s)\le0
$$
for each unilateral ordinary action against its opponents, with equality in expectation under honesty. The ordinary game has a single recurrent class under every stationary product since each closed class contains every pause site. The bias and fixed point proof under [recurrent graphs](#recurrent-graphs-and-costly-forced-actions) applies with no forced pairs.

Start with all owners active. Repeatedly remove an owner $i$ if $A_i\ge0$ and **every** pause of every other currently active owner pays $i$ at least zero. Removed owners will always be prescribed ordinary actions, although their pauses remain available as deviations. Every pause of any final active owner pays every removed owner at least zero. If there are no active owners, the ordinary product works. The inequality for any own pause follows from its nonpositive reward and the unchanged state. Summing the bias inequalities gives regret at most $4\max_i\|u_i\|_\infty/N$ at every history.

Suppose an active owner $i$ has $R^i_j\ge0$ for every other active owner $j$. This also holds for the removed owners. Prescribe the best pause of $i$ permanently whenever its site is reached, using the ordinary product elsewhere and for the other players there. If $A_i\le0$, this works directly. Every deviation by $i$ has total reward at most $2\|u_i\|_\infty$, by the ordinary bias comparison and the nonpositive own pauses.

If $A_i>0$, removal stopped only because some other active owner $j$ has a pause paying $i$ strictly less than zero. At that specific site prescribe this pause for $L$ consecutive dates at each visit, followed by one ordinary date, and reset the counter after the ordinary transition, even on return to the same state. Other players use their ordinary prescriptions during the wait. At all other states keep the previous rule. The best pause site of $i$ and this site are distinct. Decrement the public counter on the designated pause when positive and reset it on an ordinary tuple, with other pauses leaving it unchanged. Under any deviation by $i$, the expected number of ordinary dates through horizon $N$ is at most
$$
 H+(1+H)(1+N/L).
$$
Indeed the first arrival takes at most $H$ ordinary dates in expectation. Each ordinary departure from the specified site costs one date and at most $H$ more in conditional expected ordinary time to return, also for truncated excursions. There are at most $1+N/L$ such departures, allowing a partial initial wait. All pauses pay $i$ at most zero along this deviation, including arbitrarily many of its own. Thus its upper total is at most $B$ times the display.

In both constructions, when $i$ obeys, every other deviator can use at most $H$ ordinary dates in expectation before the permanent pause or deadline. There are at most $L$ prescribed waiting dates per ordinary departure plus one possibly unfinished wait, taking $L=0$ in the first construction. Any additional dates of the deviator's own pauses pay that player at most zero and hence at most $R^i_j$ for deviator $j\ne i$ who owns pauses. After the best site is reached all dates pay $R^i$. Thus every other player's upper total and the honest two-sided totals differ from comparison with $NR^i$ on the relevant side by at most $2B(1+L)(1+H)$. These bounds apply at each public counter value. First increase $L$ if needed, then increase the common horizon cutoff. This proves the single permanent pause case.

### A return with two sources of exit

It remains to consider a nonempty active set in which each best pause pays **some other active owner strictly less than zero**. In an auxiliary game, keep every ordinary option. Replace every active pause by immediate absorption at its vector and omit the removed owners' pauses. This has at most one player with exit actions at any state. Use [sections 1–4 of controlled attempts](uniform-subgame-perfection-controlled-attempts.md#1-one-return-interval) with all active owners in the core, $D=\varnothing$, and return state $o$ any active site. The weaker recurrence hypothesis there holds. The live-reward and cheap-rival tests in that theorem are used only in the final repair of a period with one effective actor. We give a separate argument for this case.

Here are the precise outputs used from the degree proof. For each $0<\eta<1/4$ take translation and total join bounds $r=J=\eta^2$. We get a cyclic list of $P_*$ intervals, with stationary independent products within each interval. A complete interval starts at $o$ and a surviving return to $o$ after a transition starts the next interval. Each has mean duration at most $T$ from every partial start under arbitrary policies. In phase $\ell$ write $a_\ell$ for the maximum prescribed exit probability over sites and $q_{\ell i}$ for the maximum prescribed exit probability of rivals of $i$ over sites. We have $\sum_\ell a_\ell\ge1$. From a complete start absorption has probability at least $\kappa a_\ell$ honestly and at least $\kappa q_{\ell i}$ against any deviation by $i$, for a fixed $\kappa>0$. The probability of a rival exit within even a partial interval is at most $Tq_{\ell i}$ against any such deviation. This follows by summing the conditional probabilities over the dates reached.

Write $w_\ell$ for the timeout and $H_i(\ell,s)$ for the honest expected prize or timeout starting at state $s$ in the interval. For $s=o$ use a complete interval. The output is $H(\ell,o)$. The interval comparison gives unilateral upper error at most $C\eta$ times the deviating absorption probability from a complete start, or at most $C\eta$ from a partial start, for a fixed $C$. A further property of the construction is
$$
 R_i(s,k)=H_i(\ell,s)
 \quad\text{for every exit label }k\text{ of }i
 \text{ used with positive probability at }(\ell,s).                 \tag{11}
$$
On map arrows there is no forced or penalized action since $D$ is empty. Every supported action maximizes the exact score. On core directions the sole exiting player has zero timeout and uses its own best label, so its honest value is zero everywhere. There are no projection arrows.

For clarity, if survival through one traversal from any complete start is at most $e^{-c}$ under the policy being tested, with the same bound conditional at successive traversals, define
$$
 E(c)= C\eta+r+\frac{J}{1-e^{-c}},\qquad
 F(c)= C\eta+r+J+E(c).
$$
From a complete start the expected terminal prize is at most the translated output plus $E(c)$ for a unilateral policy, with two-sided error for honesty. Indeed translations cost at most $r$ times the probability of absorption in each interval, the join charges are at most $J$ per traversal, and the bounded surviving remainder vanishes. From any state in a phase the corresponding comparison is with $H_i(\ell,s)$ and error $F(c)$, by first completing the current interval. Its timeout differs from the next translated output by at most $r+J$. Honesty always has $c=\kappa$.

Put $\tau=\sqrt\eta$. For all sufficiently small $\eta$ every such list satisfies
$$
 \sum_\ell q_{\ell i}\ge\tau\qquad\text{for every player }i.         \tag{12}
$$
Otherwise take a sequence with the same exceptional $i$ by finiteness. This must be an active owner since a player without exits has $q_{\ell i}=a_\ell$. Let $i$ use its best exit at every visit to its site, choosing ordinary actions elsewhere. This gives absorption probability at least $\kappa$ per complete interval by the safe visit bound in section 1 of the cited proof. Thus both honestly and under this deviation the probability of any rival exit, uniformly in the starting state and phase, is at most
$$
 p_\eta=T\tau\left(1+\frac1{1-e^{-\kappa}}\right).
$$
The deviation earns at least $-Bp_\eta$, so the honest terminal payoff of $i$ is at least $-Bp_\eta-2F(\kappa)$. If $\Delta_i$ is the smallest loss of $i$ at any of its other labels, the honest chance of a nonbest exit of $i$ is at most $(2Bp_\eta+2F(\kappa))/\Delta_i$ by the corresponding upper estimate using those losses. With no such labels the chance is zero. Consequently the honest terminal payoff vector converges uniformly over states and phases to $R^i$.

At the best site of each other active owner $j$ an immediate exit guarantees it zero. Already the partial interval inequality gives $H_j(\ell,s)\ge-C\eta$ there. The honest terminal payoff is at least this quote minus $F(\kappa)$. Taking limits gives $R^i_j\ge0$ for every such $j$, contrary to the case being considered. This proves (12) without bounding the period or assuming a minimum positive individual hazard.

### Reopening a prescribed exit

Return to the real game. A normal public record stores the current phase and state. Use the auxiliary products, with exits played as pauses. On an ordinary tuple update state and phase as in the auxiliary game. A pause with positive prescribed probability places play on hold at the **same** phase and state, recording its label. During a hold the owner repeats this label and all other players use the ordinary marginals at that stored record. A new supported pause by the owner keeps the same record and updates the held label. An unsupported pause restores normal play at the same record. An ordinary tuple ends the hold with the usual auxiliary update. In particular a removed owner's pause at a normal record just repeats that record. These rules give prescriptions at every feasible history.

Let $U_i(\ell,s)$ and $D_i(\ell,s)$ be the honest and optimal unilateral expected terminal prizes in the auxiliary calendar. By (12), with $c=\kappa\tau$, every unilateral policy reaches a prize almost surely and its expected duration, including the exit date, is at most
$$
 D_* = T\left(1+\frac{P_*}{1-e^{-c}}\right).
$$
Indeed start with one partial interval and sum over complete traversals. The preceding estimates give
$$
 H_i(\ell,s)-F(c)\le U_i(\ell,s)\le D_i(\ell,s)
       \le H_i(\ell,s)+F(c).
$$
At every site $D_i$ dominates every own pause receipt. This follows by immediate exit for active labels, and for a removed owner it follows from $U_i\ge0$, since all remaining prizes pay it at least zero. By (11) the receipt for the owner at a prescribed hold is at least $D_i(\ell,s)-F(c)$.

Fix a player $i$ and any behavioral deviation for $N$ dates. Use price $D_i$ at the recorded state and phase, including during holds by $i$. Once a rival begins a hold, it repeats its pause forever against this deviation, so use its actual prize to $i$ thereafter. The price is a supermartingale. At own pauses it is unchanged. On ordinary choices of $i$ the one-step upper comparison follows from optimality in the auxiliary calendar by conditioning on the current tuple and successor. This includes a rival's possible first pause and uses the same rival marginals even during a hold by $i$. Any own pause pays at most the pre-action price. After a rival's first pause the actual receipt equals the frozen price.

The expected number of ordinary dates before a rival's hold or the deadline is at most $D_*$. Indeed let $W_i(\ell,s)\le D_*$ be the supremal expected duration until absorption in the auxiliary calendar under any deviation by $i$. Use this same quantity during a hold by $i$ and zero on rival holds. It is unchanged on own pauses. For any ordinary action of $i$, its expected next value is at most its current value minus one by the one-step optimality inequality for duration. This includes a possible first rival hold. Summing conditionally until the deadline bounds the expected count of ordinary dates, even for a deviator pausing on every remaining date.

Charge at most $2B$ excess on each ordinary date and once at a rival's first pause. Supermartingality bounds the deviating total by
$$
 ND_i(\ell,s)+2B(D_*+1).
$$
From normal play the honest total differs from $NU_i(\ell,s)$ by at most $2BD_*$ by coupling until the first pause. From a hold of $i$ the honest total is exactly $N$ times the held receipt, and from a rival hold the deviator cannot alter any payoff. Thus regret from every recorded history is at most
$$
 2F(\kappa\sqrt\eta)+\frac{2B(2D_*+1)}{N}.
$$
The first term tends to zero, while the second has a finite coefficient for each chosen list.

For tied best pauses decrease the owner's own reward at each tied label except one by at most $\zeta>0$, keeping the other players' rewards fixed. This changes every average by at most $\zeta$ and every regret by at most $2\zeta$ under the same strategies and observed histories. Apply the proof at each fixed perturbation before sending $\zeta$ to zero. In all cases the honest averages have limits at the original starts for each chosen profile, as shown by the ordinary bias, the permanent pause or the absorption comparison. Take a convergent subsequence of these finite vectors with errors tending to zero, restoring the normalization. At each tolerance choose a sufficiently late profile and then one common cutoff for the finite-horizon terms. This fixes the vector before the tolerance and proves the theorem. $\square$

## Strategic rewards during pauses

**Extension.** The communicating graph theorem also holds with the following two types of pause sites in any combination.

* At a fixed-prize site each pause label has a fixed reward vector as above, with arbitrary ordinary transition laws.
* At a strategic site all rewards, including those on pauses, may depend on the entire action tuple. The transition law on an ordinary tuple at this site depends only on the owner's ordinary action. A pause still keeps the state for one date.

Other sites have unrestricted ordinary rewards and transitions. The proof chooses between a graph of possible adverse receipts and a stationary equilibrium with rare compulsory ordinary moves.

### Selecting the relevant owners

At a strategic site consider the finite stage game in which the owner is restricted to pauses and all other players have their full action sets. Call a Nash product of this stage game a local product. Its vector is a possible synthetic prize at the site. At a fixed-prize site take all pause labels as possible prizes. For each owner $i$, let $b_i$ be its largest own receipt among these possibilities at all its sites. This maximum exists by compactness.

Suppose some possible prize of owner $j$ pays another owner $i$ less than $b_i$. Choose this product at that site if it is strategic. At all other strategic sites choose a local product maximizing that site's own receipt. Retain every label at fixed-prize sites. Normalize each owner's rewards by subtracting its largest **retained** own receipt. The indicated adverse receipt is still strictly negative since the retained maximum of $i\ne j$ is $b_i$. Write $R(s)$ and $q^s$ for the normalized synthetic prize and local product at a strategic site.

Draw an arc from an owner to each different owner whom some retained prize of the first owner pays strictly less than zero. Starting at the head of any arc, take a reachable sink strongly connected component, allowing a path of length zero. Every member has an incoming arc, possibly from outside the component if it is a singleton. No retained prize in the component hurts an owner outside it. Use the component as the active owners. For ties of their best prizes, select one best per owner and lower that owner's own payoff at every other tied prize by $\zeta>0$. For a strategic prize this means lowering its own reward on **every** pause tuple at that site by $\zeta$, which preserves the local product. The normalization, arcs and cross receipts are unchanged. We may therefore assume uniqueness, taking $\zeta$ to zero at the end.

If an active owner has a best prize paying every other active owner at least zero, use the long finite wait construction in the preceding proof. The incoming arc supplies a cheap wait at a different owner's site, even if the latter is outside the component. At every strategic site prescribe the rivals' marginals of $q^s$. When the rule calls for a pause there, the owner uses its marginal of $q^s$, and any of its pause labels counts toward a scheduled wait. Use any ordinary marginals elsewhere when the rule calls for ordinary play. At fixed-prize sites keep the chosen physical labels. The previous ordinary-date counts use only communication. Every own pause pays its owner at most zero in conditional expectation against these prescriptions. During a scheduled wait a deviating rival gets at most its synthetic prize by stage Nash, including the negative receipt of the owner being deterred. Under a permanent pause all obedient receipts have the prescribed means and a deviating rival cannot raise its mean. Thus the same bounds hold. This single-prize argument permits arbitrary ordinary transitions even at strategic sites.

### Returning with two effective sources

Otherwise use the auxiliary calendar proof above with the retained prizes of the active owners. At a strategic site of an active owner there is one synthetic exit, and at fixed-prize sites use all the active labels. Every inactive owner's own pauses can still be evaluated at nonpositive receipts, as specified below. Every active prize pays each inactive owner at least zero. The proof of (11)–(12) and the estimates for $U_i,D_i,W_i$ therefore apply unchanged.

Keep the original reopening rules for fixed-prize sites. At a strategic site use the following three public modes.

* In normal play use the auxiliary products, drawing the owner's pause label from $q^s$ if it selects the synthetic exit. Upon **any** observed pause by this owner enter a hold if its synthetic exit had positive prescribed probability, and otherwise enter a temporary mode. This includes unprescribed pauses by inactive owners.
* In a hold use the full $q^s$ each date. In the temporary mode use the rivals of $q^s$ and the owner's original ordinary marginal, which has mass one on ordinary actions at the stored record. In either mode a pause retains the mode and the record.
* After any ordinary tuple use the usual auxiliary update and return to normal play.

For a deviating owner each pause in either special mode has conditional mean at most $R_i(s)$, which is at most $D_i$ by the immediate auxiliary exit or by inactivity. The first trigger in normal play can differ from the prize by up to $2B$, but there is at most one such trigger per ordinary departure plus one. The price $D_i$ and remaining duration $W_i$ still obey their former conditional inequalities on every ordinary action of this owner, even on release from the hold, because the transition law given that action is independent of the new rival marginals.

For a deviating rival a hold pays at most the synthetic prize in conditional mean on every date. Its first trigger in normal play can cost $2B$ once. From an initial temporary mode the obedient owner releases immediately. The ordinary successor law is exactly the one used in the auxiliary calendar at this record, even if the rival changes actions. Thus the one-step upper and duration inequalities hold also for this date. A unilateral deviation by a rival cannot cause a new temporary mode at that site. The honest coupling from normal or temporary play has identical ordinary successor laws and reaches the synthetic prize on the date after its trigger. In a hold the honest mean is exactly the synthetic prize in each coordinate.

Consequently the same supermartingale and duration bounds apply, charging in addition at most $2B(D_*+1)$ for first own triggers. The regret bound becomes
$$
 2F(\kappa\sqrt\eta)+\frac{2B(3D_*+2)}{N}
$$
at every recorded history. This also covers an owner entering and leaving temporary modes repeatedly. The perturbation and subsequence argument of the preceding proof applies.

### When every possible cross receipt is acceptable

It remains to consider the case where every possible prize of each owner pays every other owner $i$ at least $b_i$. Normalize by the $b_i$. For $0<d<1/2$ impose at each pause site ordinary probability at least $d$ on its owner. Every constrained stationary product has a single recurrent class, since any closed class must contain every pause site by restricting to ordinary support. The compact convex marginal constraints and bias fixed point proof above give a constrained stationary product with mean $v^d$ and biases $u_i^d$ maximizing each player's expected reward plus expected next bias at every state. Thus every unilateral ordinary action satisfies the upper bias inequality without error, as does every action away from the player's own pause sites.

Let $e_s\ge d$ be the actual ordinary probability at a pause site and set $e_s=1$ elsewhere. Let $P^o$ be the transition matrix conditional on ordinary play, and $\nu$ its invariant law. Uniformly in the product, each pause site has $\nu_s$ bounded below by a positive constant. Indeed the ordinary products form a compact set, the invariant law is continuous, and every such site is recurrent. The actual invariant law is
$$
 \pi_s=\frac{\nu_s/e_s}{\sum_t\nu_t/e_t},
$$
by substitution into the stationarity equations for rows $(1-e_s)\mathbf e_s+e_s P^o_s$, with $\mathbf e_s$ the point mass.

For an owner $i$ at $s$ put $m_s^d$ equal to the largest conditional mean of a pause against the selected rivals. A used pause label maximizes this score, since its next state is always $s$. If $e_s<1$, then $m_s^d\ge v_i^d$ by comparing the prescribed marginal to playing its ordinary part alone in the bias inequality. If $m_s^d>v_i^d$ then $e_s=d$. Indeed the pure ordinary scores after subtracting $u_i^d(s)$ are at most $v_i^d$, while the chosen average is $v_i^d$. Any slack in the ordinary constraint would permit an improvement by increasing the weight of a best pause.

We claim
$$
 \max_{s\ {\rm pause\ site}}(m_s^d-v^d_{c(s)})_+\ \longrightarrow\ 0,
$$
where $c(s)$ is its owner. If this fails, pass to a convergent subsequence of all products, probabilities, means, pause scores $m_s^d$ and invariant laws on which one site $s$ owned by $i$ has a strictly positive limiting advantage. There $e_s=d$ and $\pi_s\ge\nu_s$, so the limiting mass at $s$ is positive. All limiting mass lies on sites $t$ with $e_t\to0$ by the displayed formula. At each such strategic site the limiting product is a local product. The owner uses only best pause labels in the limit. A rival already maximizes current expected reward at each $d$, because its action cannot change the next-state law on either ordinary play or a pause there. Passing to the limit gives the rival's stage Nash inequality. At fixed-prize sites the limiting reward is a mixture of the available prizes.

In particular the limiting own reward at $s$ is $\lim m_s^d\le0$, so $v_i=\lim v_i^d<0$. Every other site of $i$ with limiting mass has limiting reward to $i$ at least $v_i$ by the used-pause inequality. Every positive-mass site of another owner pays $i$ at least zero by the cross-receipt assumption. The strict inequality at $s$ now contradicts $v_i$ being the invariant average. This proves the claim.

The displayed maximum bounds the one-step upper bias error of **every** unrestricted action. If it is $\omega(d)$, telescoping bounds regret at every history by $\omega(d)+4\max_i\|u_i^d\|_\infty/N$. Honest averages are within $2\max_i\|u_i^d\|_\infty/N$ of $v^d$. Pass to a convergent subsequence of the finite mean vectors and then take the common cutoff for the chosen product. This completes the extension. $\square$

### A limit of constrained products can fail when a rival controls movement

Take two states, owned respectively by players 1 and 2. In either state the owner chooses Pause or Move and the rival chooses Fast or Slow. In owner-rival order the vector is $(5,1/2)$ at Fast and $(0,1)$ at Slow, independently of the owner's choice. Pause holds the state. Move switches states with probability one at Fast and $1/4$ at Slow. Every ordinary policy communicates. The unique local pause product uses Slow, with owner payoff zero and rival payoff one.

With minimum Move probability $d$, consider Move with probability $d$ and Fast everywhere. Each player's mean is $11/4$. Its bias at its own state minus its bias at the other state is $9/(4d)$, by the two Poisson equations. The owner prefers the smallest admitted Move probability. The rival's score gain from Fast is
$$
 -\frac12+\frac34d\frac{9}{4d}=\frac{19}{16}>0.
$$
Thus these are constrained stationary equilibria. At its own state a player can pause forever for $5$, gaining $9/4$ asymptotically for every $d$. The limiting product at the site fails the local stage Nash condition.

This refutes the vanishing-error inference for arbitrary constrained equilibria once the rival controls movement. The game itself has an unrestricted solution. Use Move and Slow at each state. Each mean is $1/2$ and the own-state bias minus the other-state bias is $-2$. Pausing has score loss $1/2$ and changing to Fast has score loss $1/2+(3/4)2=2$. The ordinary bias comparison gives a common cutoff over all histories.

### Failure of isolation above the minimum pause guarantee

The [two-return degree proof](uniform-subgame-perfection-pause-intervals.md#the-degree-map) allows arbitrary ordinary transitions if each owner has a pause attaining its global maximum against every rival tuple. A direct replacement of that maximum by the minimum over rival products of the best pause receipt fails the isolation step. In the previous example change **only** the Move receipts to $(-1,-1)$ at both speeds and states. Each owner's minimum best pause receipt is zero, its maximum is five, and its ordinary mean is $-1$. Thus both owners remain active in the deletion test with the proposed normalization.

Use return state 1, timeout $w=(1/4,1/4)$ and the two-return map with $0<d<1/4$. The following are exact zeros for every $a\in[0,1]$.

* In the main part at state 1 use $t=1/2$, $r=1-a$, $p_2=1$ and let player 2 choose Fast with probability $1/20$.
* Everywhere else use $t=r=p=1$ with the rival choosing Slow. The owner has just one label of each type.

From state 2 in the main part the next ordinary return pays $w$ surely. Thus at state 1 the two ordinary continuation prices are also $w$, independently of the speed. The owner is indifferent since its expected pause receipt is $5/20=1/4$. The rival's is $39/40$, exceeding $1/4+d$, so $p_2=1$ satisfies its projection and makes both speeds optimal. The main start price is $(1/4,1/4+29a/40)$. This vector is the constant continuation throughout the preliminary return. There and at state 2 in the main return the prescribed Slow makes the owner's pause receipt nonpositive and the ordinary continuation strictly positive. The rival sees a constant ordinary continuation, verifying the other projections. Thus positive weights $a$ approach zero at a timeout strictly above both proposed floors.

The modified game itself has a stationary solution. Each owner moves with probability $1/3$ and each rival chooses Slow. The means are zero and each own-state bias minus the other-state bias is $-4$. Both owner actions have adjusted score zero. The rival's gain from Fast is $-(2/3)(1/2)+(1/3)(3/4)(-4)=-4/3$. The bias argument applies after every history.
