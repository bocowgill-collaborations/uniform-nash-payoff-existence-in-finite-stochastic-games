# A large coalition payoff can force an interior stationary equilibrium

Take an ordinary finite quitting game with $n\ge2$ players, independent quit/wait moves, and a single live state. After subtracting each player's own solo receipt from its entire reward function, write $r_i(\{i\})=0$ and $A_{ij}=r_i(\{j\})$. The live payoffs may be arbitrary bounded numbers. Assume the fixed singleton matrix $A$ is invertible.

For any coalition $C$ of size at least two and recipient $i$, write $r_i(C)=u_{iC}+d_{iC}$, where $|u_{iC}|\le M$ and $d_{iC}$ is an exceptional signed amount. If $i\in C$ put $\epsilon_{iC}=1$ and otherwise put $\epsilon_{iC}=-1$. Require, whenever $d_{iC}\ne0$, that the column

$$
           \epsilon_{iC}\,\mathrm{sign}(d_{iC})\, A^{-1} e_i
$$

be strictly positive in every coordinate. Thus for inverse-positive $A$ one may make any quitters' prizes arbitrarily high and any nonquitters' prizes arbitrarily low, simultaneously and with unrelated magnitudes. The reverse parts of the receipts remain bounded. Mixed signs of columns of $A^{-1}$ are permitted in rows that carry no exceptional amount.

**Theorem.** There are constants $L_0,c_0,C_0>0$ depending only on $n,A,M$ such that, if

$$
 L=\max_{i,C:\,|C|\ge2}|d_{iC}|^{1/(|C|-1)}\ge L_0 ,
$$

there is a stationary equilibrium in which every player quits with probability between $c_0/L$ and $C_0/L$. It is an exact terminal Nash equilibrium against all behavioral deviations and gives a uniform Nash payoff in FC #7957. Both the duration before honest absorption and the duration under any unilateral deviation have uniformly bounded mean of order $L$ for a game with this parameter. The proof constructs an actual absorbing product.

## Root equations and uniform error

For hazards $p$ let $r=\sum_i p_i$. For each player let $h_i=1-\prod_{j\ne i}(1-p_j)$ and $\pi_{-i}(S)=\prod_{j\in S}p_j\prod_{j\notin S,\ j\ne i}(1-p_j)$ for $S\subset[n]\setminus\{i\}$. The player's payoff from quitting now is $Q_i=\sum_S\pi_{-i}(S)r_i(S\cup\{i\})$. The unconditional contribution from competitors' immediate quits if $i$ waits is $C_i=\sum_{S\ne\varnothing}\pi_{-i}(S)r_i(S)$. When every hazard is positive, equality between quitting now and waiting forever is exactly $C_i=h_i Q_i$. At equality assigning the live continuation $Q_i$ makes either own action deliver exactly $Q_i$ after one step.

Expand those equations as $Ap=D(p)+E(p)$. An exceptional term $d_{iC}$ contributes to $D_i$ as

$$
 \begin{cases}
 h_i\pi_{-i}(C\setminus\{i\})\,d_{iC},&i\in C,\\
 -\pi_{-i}(C)\,d_{iC},&i\notin C .
 \end{cases}
$$

The remainder is $E=Ap-C^{\rm base}+h Q^{\rm base}$, using componentwise products and base receipts bounded by $M$ at nonsingleton coalitions. It has $\|E(p)\|_\infty\le C r^2$ for $r\le1/2$, uniformly in the exceptional amounts. Indeed rival solo probabilities differ from their own hazards by a total at most $r^2$, and two or more rival quits have probability at most $r^2/2$. Also $|Q_i^{\rm base}|\le M h_i$ and $h_i\le r$. If $n=2$ there are simply no terms for two or more rival quits.

Every nonzero term of $A^{-1}D$ is a strictly positive vector whose normalized direction is the corresponding signed column of $A^{-1}$ divided by its coordinate sum. Over all possible such columns write $\kappa>0$ for the least normalized entry. If there are none, the theorem's large-$L$ hypothesis is empty. Set

$$
U=\{z\ge0:\ \sum_i z_i=1,\ z_i\ge \kappa/2\}.
$$

It is nonempty, convex and compact. For $z\in U$ write $p=rz$ and

$$
\psi(r,z)=\mathbf1^\top A^{-1}[D(rz)+E(rz)]/r .
$$

At $0<r\le\rho\le1/2$ the absolute coefficient multiplying $|d_{iC}|$ in its contribution to $\mathbf1^\top A^{-1}D$ lies between $a r^{|C|}$ and $b r^{|C|}$ for constants $a,b>0$ depending only on $n,A$. Each needed probability $p_j$ lies between $(\kappa/2)r$ and $r$ and each $1-p_j$ is at least $1/2$. For a participating recipient there is the additional factor $h_i$ between $(\kappa/2)r$ and $r$ since at least one rival is present. The column sums of the signed positive columns have a uniform positive lower bound. This proves the two estimates even when the prescribed rival set includes all rivals. Thus $\psi=\psi_D+O(r)$ where $\psi_D\ge0$ is bounded above and below by fixed positive multiples of $\sum_{i,C}|d_{iC}|r^{|C|-1}$.

## Finding simultaneous indifference

Choose $\rho>0$ so small that for $r\le\rho$,

$$
\|A^{-1}E(rz)\|_\infty/r
     +\kappa |\mathbf1^\top A^{-1} E(rz)|/r<\kappa/2,
\qquad |\psi-\psi_D|<1/2 .
$$

For all sufficiently large $L$, $\psi(\rho,z)>2$ for every $z\in U$, since one positive term in the lower bound for $\psi_D$ is at least $a(L\rho)^{|C|-1}$. For the *fixed* physical table we can choose $0<r_0<\rho$ so small that $\psi(r_0,z)<1/2$ uniformly on $U$. This uses $|C|\ge2$ and allows arbitrary ratios between the exceptional amounts.

On the product $[r_0,\rho]\times U$ consider the continuous map

$$
 (r,z)\longmapsto
 \left(\Pi_{[r_0,\rho]}(r+1-\psi(r,z)),\;
 \Pi_U(A^{-1}[D(rz)+E(rz)]/r)\right)
$$

where the projections are Euclidean projections. Brouwer's theorem gives a fixed point. Its radius is interior by the opposite strict face inequalities. Thus $\psi=1$. At this point the second projection's input has coordinate sum one and every coordinate is at least

$$
 \kappa\,\mathbf1^\top A^{-1}D/r-\|A^{-1}E\|_\infty/r
 \ \ge\ \kappa-
 \kappa |\mathbf1^\top A^{-1}E|/r-\|A^{-1}E\|_\infty/r
 \ >\kappa/2 .
$$

The input is already in $U$, so $p=rz=A^{-1}(D+E)$ as required. At this root $1/2<\psi_D<3/2$. The lower estimate on $\psi_D$ applied to a term attaining $L$ gives $rL\le C'$. For the other direction, if $rL\le1$, the upper estimate gives $\psi_D\le C''rL$ because $(rL)^{|C|-1}\le rL$ for all terms. Hence $rL$ is also bounded below away from zero. The bounds on $z_i$ prove the announced hazard estimates.

Against every unilateral deviation, conditional on continuing, the rivals quit with fixed probability $h_i\ge(\kappa/2)r$. Their actions are fresh and independent at every live date. The conditional expected value of paying $Q_i$ before an unabsorbed date and the genuine reward after absorption is preserved under either own action by $C_i=h_i Q_i$, and hence under all conditional mixtures. Iteration gives the same terminal expected payoff against every deviation, using the geometric survival bound. Comparing finite averages with the terminal receipt costs at most the game's bounded reward range times $O(L/N)$, uniformly over all deviations. This remains true if the current live stage has a different bounded reward on the decision date. Every absorbing initial state gives its fixed vector. One stationary profile therefore works for all sufficiently large horizons at each tolerance.

## Partial absorption and multiple actions

Consider a finite stochastic game with one live state and any number of permanent absorbing rewards. Distinguish a continue action and an exit action for each player. In the subgame on these two actions let $\eta_C\in[0,1]$ be the physical absorption probability when exactly coalition $C$ uses its exit actions and let $r_i(C)$ denote the conditional mean absorbing reward when $\eta_C>0$. Assume $\eta_\varnothing=0$ and $\eta_{\{i\}}>0$ for every player. Center each player's payoff at its own solo conditional receipt as before. All current rewards, including those on failed exit attempts, may be arbitrary bounded values. Failed attempts return to the actual live state. Put $A_{ij}=\eta_{\{j\}}r_i(\{j\})$ for $j\ne i$, and $A_{ii}=0$. For the binary action sets the theorem holds under the same signed positive-column assumption, with effective amounts $\eta_C d_{iC}$ in $L$. Constants may now also depend on the fixed absorption kernel.

Indeed let $h_i^b,J_i^b$ be the absorption probability and unconditional absorbing contribution when player $i$ continues ($b=0$) or uses the designated exit ($b=1$), facing the independent rival hazards. An interior physical stationary indifference is exactly

$$
             J_i^0=(h_i^0/h_i^1)J_i^1 .
$$

For $p=rz$ in the preceding direction simplex, $h_i^1\ge \eta_{\{i\}}(1-r)$ and $h_i^1\le1$. The hazard $h_i^0$ lies between $c_*r$ and $r$ for some $c_*>0$ because a solo rival exit occurs with probability at least $(\kappa/2)r(1-r)$ and has positive physical hazard. The base solo contribution to $J_i^0$ is $(Ap)_i+O(r^2)$, and the base part of $J_i^1$ is $O(r)$ by centering. Thus the same equation $Ap=D+E$ has $E=O(r^2)$. Its participant factor is $(h_i^0/h_i^1)\pi_{-i}(C\setminus\{i\})\eta_C d_{iC}$, its outsider factor is $-\pi_{-i}(C)\eta_C d_{iC}$. The lower and upper estimates by constants times $r^{|C|}$ continue to hold for each effective amount. The preceding fixed point therefore provides a physical stationary product. Its live value is $v_i=J_i^1/h_i^1=J_i^0/h_i^0$, with both pure actions satisfying the same exact one-step equation. The private draws remain independent and the physical failed-attempt history can be fully observed. At every pre-absorption history each tested action has absorption probability at least $c' r$, giving the geometrically uniform implementation even against deviations conditioning on every past failure.

There is also an unrestricted finite-action version. Besides the two distinguished actions, allow finitely many additional pure actions $b$ for each player. Require each such action, against the all-continue rivals, to absorb with positive probability and give its chooser a conditional mean strictly below zero after the same centering. Assume their absorbing reward contributions against joint moves of designated rivals are bounded above uniformly as the exceptional prizes vary. In the binary subgame require all exceptional **participant** amounts to be nonnegative, in addition to the applicable signed-column condition. Exceptional outsider amounts satisfying that condition may still be unbounded. These assumptions together imply existence once $L$ is large enough, with constants also depending on the strict deficits and those alternative action bounds.

In fact the genuine binary continuation satisfies $v_i=J_i^1/h_i^1\ge-O(r)$ since the centered binary solo contributes zero, base receipts when another player moves are bounded below, and all exceptional terms for a designated quitter are nonnegative. For any added action let $u_b<0$ be its own solo conditional reward and $\eta_b>0$ its solo physical hazard. With probability at least $1-r$ no rival deviates from continuing. Its unconditional absorbing contribution against the prescribed rivals is at most $u_b\eta_b(1-r)+O(r)$, using the stated upper bound on all other outcomes. For large $L$ this is bounded above by a strictly negative constant independent of $L$. Its physical hazard $h_b$ lies in $[\eta_b(1-r),1]$. Therefore $J_i^b-h_b v_i<0$. This gives the required one-step inequality under every added action. All pure choices face a uniformly positive absorption hazard against the prescribed rivals, so the bounded stopped comparison gives the full behavioral and all-large-horizons inequalities. The same proof works if the underlying realized absorbing rewards differ while their required conditional means are fixed. Rewards at action tuples involving two unsupported actions never enter a unilateral deviation.

## Boundary and relation to the original question

For the four-player singleton matrix paying 4 to a quitting player's partner and $-1$ to its nonpartners, the inverse has entries $1/24$ on the diagonal, $7/24$ for partners and $1/12$ for outsiders, so this theorem applies to every qualifying assignment of coalition prizes. The same matrix's vanishing-discount stationary branch may have a strictly positive limiting terminal regret [as shown separately](partner-all-discount-rates.md). The stationary profiles obtained here use the physical simultaneous-quit receipts in the exact indifference equations.

Merely nonnegative relevant columns need not suffice for a fully mixed solution. With two players, solo rewards zero for the quitter and one for its rival, $A=A^{-1}$ exchanges the coordinates. Give participants $(D,0)$ at the joint exit, with $D$ arbitrarily large. Against any positive rival hazard the second player receives 1 from waiting forever and 0 from quitting now. It cannot have positive quitting probability in a fully mixed equilibrium. This example itself has a pure uniform equilibrium. The proof requires strict positivity in the relevant directions to keep the lower bound on every member of an exceptional coalition's hazards.

For fixed normalized rewards in an arbitrary game the exceptional magnitudes can lie below the threshold, the transformed columns can have conflicting signs, or a large outsider receipt can reward waiting. This sufficient theorem does not settle those cases. No numerical computation or Lean verification was used.
