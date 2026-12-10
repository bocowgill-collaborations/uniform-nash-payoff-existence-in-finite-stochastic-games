# Releasing a mandatory geometric quitting hazard

Consider a finite ordinary binary quitting game with one publicly observed live history at each date. Running payoffs are zero and all terminal rewards are nonnegative. The terminal event is the first quit, with the payoff vector determined by the quitting coalition. Fix $k$ and $0<\theta<1$. In the constrained game, $k$ must use a quitting probability at least $\theta$ each live date. The other players have their original action sets. When the floor is removed, the same profile remains legal and player $k$ can now use arbitrary postponement. No rival observes an advance signal about when a mandatory quit will occur.

## Exact option value of releasing the floor

Fix all rivals' strategies. Let $f_t$ be the terminal payoff from planning to quit at date $t$ if still live. It includes rival-only quits before $t$ and simultaneous quits at $t$. Let $f_\infty$ be the payoff from always waiting. If $a_k$ is $k$'s own solo receipt, then
$$
 \lim_{t\to\infty} f_t
 = f_\infty+a_k\Pr(\text{all rivals wait forever})\ge f_\infty
$$
by bounded convergence. Consequently the unrestricted best-response value is $W=\sup_{t<\infty}f_t$. Every behavioral response identifies a distribution on proposed dates independent of the rivals' proposed dates by sampling its actions along the hypothetical all-wait history.

Write $G_\theta$ for an independent geometric date, with $\Pr(G_\theta\ge t)=(1-\theta)^{t-1}$. All feasible constrained laws are obtained by stopping at $\min(D,G_\theta)$ for a possibly infinite independent voluntary date $D$. A feasible hazard $p_t$ splits as $\theta+(1-\theta)b_t$ for a voluntary hazard $b_t\in[0,1]$. Conversely this splitting implements every voluntary date distribution. Randomizing $D$ cannot exceed the supremum over deterministic choices. The constrained value therefore equals
$$
 W_\theta=\sup_{t\in\mathbb N\cup\{\infty\}}\mathbb E\, f_{\min(t,G_\theta)}.
$$
In particular the score for a finite $t$ is the geometric sum of early quit scores plus $(1-\theta)^{t-1}f_t$. An exact constrained Nash equilibrium has physical regret precisely $W-W_\theta$ for the affected player. The other players have zero terminal regret. For an $\eta$-equilibrium of the constrained game the physical regret for $k$ is between $W-W_\theta$ and $W-W_\theta+\eta$, with other players' regrets at most $\eta$.

Let $R$ bound every player's payoff range including nonabsorption. For $\epsilon>0$ let $T_\epsilon$ be the earliest finite date with $f_{T_\epsilon}\ge W-\epsilon$. Then
$$
 \epsilon[1-(1-\theta)^{T_\epsilon-1}]
 \le W-W_\theta
 \le \epsilon+R[1-(1-\theta)^{T_\epsilon-1}].
$$
For the upper bound, plan to quit at $T_\epsilon$ and charge at most $R$ if the geometric event happens sooner. For the lower bound, any plan to quit before $T_\epsilon$ loses at least $\epsilon$. Any plan to quit at or after that date loses at least $\epsilon$ whenever the geometric event occurs earlier. Thus for a sequence of possibly changing rival strategies and $\theta_n\downarrow0$ the release gap tends to zero if and only if, for every fixed $\epsilon>0$, $\theta_nT_{\epsilon,n}\to0$. Fixed rivals always satisfy this condition. A deterministic deadline would compare $W$ with $\max_{t\le T} f_t$ and would impose no losses on dates before the deadline. The weighted early-date losses are essential for the geometric problem.

Exact constrained equilibria exist for every fixed floor. One can use independent date distributions on $\mathbb N\cup\{\infty\}$, with the one-point compactification topology. For the forced player impose the equivalent linear inequalities $\Pr(D\ge t+1)\le(1-\theta)\Pr(D\ge t)$ for all $t$. These yield a compact convex set of date laws, and the rivals' full sets of laws are compact and convex. The expected terminal payoff is the uniform limit of continuous finite-prefix evaluations, since survival past $T$ has probability at most $(1-\theta)^T$ even under any legal deviation. Expected payoffs are separately affine. For a direct finite approximation, truncate at date $T$ with zero at timeout, take finite Nash equilibria, extend the date laws feasibly, and use uniform convergence and subsequential compactness. Each extended profile has full constrained regret at most $2R(1-\theta)^T$, hence a limiting constrained profile is exact. None of these compactness statements applies uniformly in $\theta$.

## Every choice of forced player admits a bad exact branch

Pair four players as $12,34$. Each singleton pays its own quitter $2$, the partner $6$ and both outsiders $1$. Every coalition with at least two quitters pays $2$ to everyone. All terminal rewards are strictly positive. Immediate quitting gives its player exactly $2$, and against rivals always waiting its best response is $2$. Thus each physical upper minmax is $2$.

For any choice of forced player $k$, put $t=\theta/(1-\theta)$. Use stationary odds $t$ for $k$, $7t$ for its partner and $2t$ each for both outsiders. Write $z$ for this odds vector and center terminal rewards by subtracting $2$. The centered singleton matrix $A$ has diagonal zero, partner entry $4$ and outsider entries $-1$. Direct multiplication gives $Az=24t\,e_k$. The multiple-quitter contributions are zero after centering. Everyone faces proper rivals, so the live reward has no effect on terminal payoff even under arbitrary unilateral deviations. Honest centered values are
$$
 v_i=\frac{(Az)_i}{\prod_j(1+z_j)-1}.
$$
For $i\ne k$, immediate quitting gives zero centered payoff, and waiting given continuation zero has current expected terminal contribution zero by $(Az)_i=0$. For $k$ the honest centered value is strictly positive while immediate quitting pays zero. At the proposed floor its honest value is the convex combination of the quit score and the wait-and-resume score, so the latter is strictly greater. Any feasible one-step increase in its quit probability weakens its payoff. Iterating these one-step inequalities against proper stationary rivals proves optimality against all legal responses. The profile is therefore an exact constrained equilibrium.

Physical $k$ can wait forever and obtain centered value $24t/[\prod_{j\ne k}(1+z_j)-1]$. This is actually its physical optimum: immediate quitting yields zero at every date, while the wait-forever value is strictly positive and solves the pure-wait Bellman equation. The honest and always-wait centered values tend respectively to $2$ and $24/11$. Hence removing the constraint has a regret cost tending to $2/11$, for each possible choice of the forced player. All honest payoffs throughout these branches exceed or equal the physical minmax bounds. The all-quit profile is a different, good exact equilibrium for every floor and for the physical game. This witness rules out transferring an arbitrary exact branch, including an arbitrary choice of forced identity; exact *selection* can matter.

## A finite sufficient test for stationary selection

Let $a_i=r_i(\{i\})$ and $A_{ij}=r_i(\{j\})-a_i$; thus $A_{ii}=0$. For a proposed forced player $k$, consider these two tests on the singleton table.

* The first obstruction is a vector $z$ with $z_k=1$, $z_j\ge0$ for $j\ne k$, $(Az)_j\ge0$ and $z_j(Az)_j=0$ for every $j\ne k$, and $(Az)_k>0$. It can be checked by enumerating supports and solving linear inequalities.
* The second obstruction requires $A_{jk}\ge0$ for every $j\ne k$, and some $j\ne k$ with $A_{jk}=0$ and $A_{kj}>0$.

**Sufficient condition.** If neither obstruction is present for some $k$, every sequence of exact stationary constrained equilibria for that player, with $\theta\downarrow0$, has physically vanishing regret after the floor is removed. In particular the ordinary game has a stationary uniform Nash payoff. The test depends only on singleton receipts; simultaneous-quitter payoffs may be arbitrary nonnegative numbers.

For each fixed $\theta>0$, exact stationary constrained equilibria exist. On the compact product of allowed hazard intervals every stationary product has an honest absorption probability bounded below by $\theta$. Honest terminal values are continuous ratios. At a proposed product take each player's best legal mixed action in the one-step game with those honest continuation values. These argmax correspondences have closed graphs and nonempty compact convex values. Kakutani gives a stationary fixed point. Every legal unilateral deviation, including those of player $k$, faces guaranteed absorption with survival through $T$ at most $(1-\theta)^T$, so iteration of its one-step inequalities verifies full constrained optimality.

For stationary rivals let $h$ be the chance of a rival quit, $U$ the conditional receipt on a rival exit given own waiting (defined when $h>0$), and $Q$ the receipt from quitting immediately. The honest stationary payoff when $k$ quits with probability $p$ is
$$
 \frac{pQ+(1-p)hU}{p+(1-p)h}.
$$
The physical optimum is $\max(Q,U)$ for $h>0$, by comparing planned stopping dates, and the constrained optimum chooses $p=\theta$ if $U>Q$, or $p=1$ if $Q>U$. If $h=0$, every session of eventual own quitting pays $a_k\ge0$ and endless physical waiting pays zero, so the release cost vanishes. Thus a positive release cost can occur only with $h>0$, $p_k=\theta$, and $U>Q$. Its exact value is
$$
 \frac{\theta(U-Q)}{\theta+(1-\theta)h}.
$$

Suppose this cost stays bounded below along a sequence with $\theta\to0$. Then $h=O(\theta)$ and $U-Q$ stays bounded away from zero along a subsequence. All hazards tend to zero. Extract limits $z_j=\lim p_j/\theta$ with $z_k=1$. Denote total prescribed hazard mass by $D=\sum_i p_i$. The probability of multiple quits is $O(D^2)$ and the chance of any quit is $D+O(D^2)$. The honest receipts thus converge to the vector weighted by $z/\sum z$ over singleton columns. Each unforced player can quit immediately for $a_j+o(1)$. When $p_j>0$, its probability is interior for all sufficiently small $\theta$, so that player is indifferent to immediately quitting. This yields $(Az)_j\ge0$ for each unforced $j$, with equality if $z_j>0$.

If $\sum_{j\ne k}z_j>0$, then conditional rival receipts tend to the rival singleton mixture with weights $z_j/\sum_{l\ne k}z_l$. Since $Q\to a_k$ and $U-Q$ stays positive, $(Az)_k>0$. This gives the first obstruction. If all rival $z_j$ vanish then $z=e_k$ and $A_{jk}\ge0$ for all rivals. Normalize instead the rival hazards by their nonzero total and take a limit $y$. Every rival with $y_j>0$ has positive quitting probability eventually. Its indifference forces $A_{jk}=0$ by the previous honest-value limit, even though $z_j=0$. Also $U-Q$ now tends to $\sum_j y_j A_{kj}>0$, so some such $j$ has $A_{kj}>0$. This gives the second obstruction and exhausts the cases. Once release costs vanish, choose a limiting honest payoff subsequence and apply the positive-recursive horizon comparison below.

For an example where every row has a desirable rival singleton, take
$$
 A=\begin{pmatrix}0&1&-1\\1&0&0\\-1&1&0\end{pmatrix}
$$
with all own solo receipts two. For $k=1$, row 2 has $(Az)_2=1$, so the first obstruction would require $z_2=0$, making $(Az)_1=-z_3\le0$. Row 3 has $A_{31}=-1$, ruling out the second obstruction. The condition therefore applies although no player's own solo is maximal across all singleton outcomes. Feasibility of either obstruction alone does not establish an actual equilibrium or a negative example.

The second obstruction can occur by itself and destroy release for exact equilibria. Give three players own solo receipts two, and use
$$
 A=\begin{pmatrix}0&1&-1\\0&0&1\\0&-1&0\end{pmatrix}.
$$
All collision payoffs are two except that player 3 gets one whenever both 1 and 3 quit. Thus every player's terminal utility varies across outcomes and all prizes are positive. Force player 1 and set $(p_1,p_2,p_3)=(\theta,\theta^2/2,0)$. All quantities in this calculation are centered at two. Against these rivals player 2 is indifferent, earning zero whether it quits or waits indefinitely. For 3, immediate quitting yields $-\theta$ and perpetual waiting yields
$$
 -\frac{(1-\theta)p_2}{\theta+(1-\theta)p_2}\ge-\theta
$$
because $(1-\theta)^2p_2\le\theta^2$. Thus player 3 optimally waits. For the forced player, $U=1$ and $Q=0$, so it optimally uses the floor. Its unrestricted gain tends to one. Yet the first obstruction is impossible: at $z_1=1$, $(Az)_3=-z_2\ge0$ implies $(Az)_1=-z_3\le0$. The good alternative exact equilibrium with hazards $(\theta,0,0)$ has zero release cost. This example distinguishes a rival active on the strictly slower scale from all first-order solutions and does not require any payoff-indifferent actor in the physical game.

For existence via *approximate* constrained selections, the first obstruction alone is the relevant obstacle. If bad stationary equilibria with only the second obstruction are encountered, their limiting inequalities give $A_{jk}\ge0$ for all $j\ne k$. Replace all rival hazards by zero and keep $k$ at the small floor. Its payoff is $a_k$, also its maximum against those rivals. Every other player $j$ gets $r_j(\{k\})\ge a_j$. Quitting with any alternative planned date can improve this by at most $R\theta$, since replacing waiting by quitting at a particular surviving date gives a solo payoff except for the probability $\theta$ of meeting $k$ there. This stationary modification has small constrained and physical regret. Thus if the first obstruction is absent for one $k$, a physical stationary uniform payoff exists and can be obtained with approximate floor-constrained profiles for that same $k$. In particular if no convex combination of singleton vectors strictly exceeds the own solo vector in every coordinate, some $k$ has no first obstruction: otherwise summing one witness $z$ per $k$ gives a positive vector with $Az>0$, which after normalization supplies the forbidden convex combination. This last singleton-hull corollary is a consequence of the test and makes no priority claim.

## What approximate selection would establish

For strictly positive solo rewards, the following two assertions for a particular game and target vector $v$ are equivalent.

1. The physical game admits $v$ as a uniform Nash payoff.
2. There are a single $k$, floors $\theta_n\downarrow0$ and constrained profiles with honest terminal payoffs tending to $v$, constrained terminal regrets tending to zero, and release gaps $W_n-(W_n)_{\theta_n}\to0$ for those particular rivals.

In fact a single strictly positive solo receipt suffices. To prove the forward implication, choose physical uniform witnesses with accuracy $\eta_n\to0$. A fixed profile's terminal regret is at most its uniform error by bounded convergence applied separately to every fixed deviation. If a player has solo receipt $a>0$, following the profile up to a late date and quitting then on survival yields an asymptotic gain of $a$ times the probability that everyone waits forever. This follows by coupling all players' independent planned dates, including the deviator's original date. Terminal regret thus bounds the honest probability of perpetual waiting by $\eta_n/a$. For each witness choose a finite $T_n$ so the honest timeout probability $q_n$ through $T_n$ tends to zero.

Write $z_i=\Pr(D_i>T_n)$ for the individual honest survival rates, so $q_n=\prod_i z_i$. Choose $k$ minimizing $z_i$ and pass to a subsequence fixing its identity. Modify only $k$'s strategy by replacing its planned date by $\min(D_k,G_{\theta_n})$. Choose $\theta_n$ so that $\theta_n T_n\to0$. Honest payoffs change by at most $R(\theta_nT_n+q_n)$, by coupling up to the timeout. The best physical response of $k$ is unchanged because all its rivals are unchanged. For $i\ne k$, the bound on a change of expected payoff under *any* deviation by $i$ is $R(\theta_nT_n+\sqrt{q_n})$. Indeed if the independent geometric clock did not ring early then the two coupled plays agree unless all original non-$i$ players survived $T_n$, which has probability $u_i=\prod_{j\ne i}z_j$. Since $u_i\le z_k\le z_i$, we have $u_i^2\le q_n$. This works also at zero probabilities. Taking suprema proves the same bound on changes in best-response payoffs. The new profiles have physical terminal regret tending to zero, and therefore constrained terminal regret and release gaps tending to zero. The new honest payoffs still tend to $v$.

For the reverse implication, the exact release-cost formula gives vanishing physical terminal regret. For a fixed profile of a positive recursive game the honest expected Cesàro average tends to its terminal payoff. Every deviation's finite-horizon average is bounded above by its terminal expected receipt, because live stages pay zero and absorption prizes are nonnegative. Thus a single profile for a given tolerance supplies the desired physical comparisons at all sufficiently large horizons. This direction requires no strictly positive solo. If all solo receipts are zero, existence itself is simple: any one player can quit with small constant probability while all others wait, earning zero against any own deviation, and each rival's possible benefit is at most $R\theta$ from a simultaneous quit. This argument concerns existence and does not assert approximation of every prescribed target in the zero-solo case.

A counterexample against every forced identity and every approximate selection with vanishing release cost would thus disprove equilibrium existence in the physical positive binary game. No such example or a general selection theorem for exact equilibria is obtained here. The open obligation is to construct rivals at a constrained equilibrium for which the earliest near-optimal stopping dates satisfy the displayed scale separation. The minmax bound does not enforce it, as the four-player calculation shows. The [finite forced-quitter argument](one-patient-martin.md) already proves an existence condition under a separate upper bound on the forced player's feasible continuation payoff. An independent reviewer reconstructed the stopping-date bounds, the equivalence, both stationary scale limits, the slower-rival example and the approximate selection repair. All calculations here are paper calculations.
