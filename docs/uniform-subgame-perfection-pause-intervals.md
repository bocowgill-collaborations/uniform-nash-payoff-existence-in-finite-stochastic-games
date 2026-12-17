# Communicating ordinary play with strategic pause rewards

**Theorem (paper proof).** Give each player a nonempty set of ordinary actions at each state. Some states also give one player, the owner there, additional actions called pauses. There is at least one such site. A pause holds the state for one date. All rewards, including those on pauses, and all ordinary transition laws may depend on the entire joint action. Different sites can have different owners. Assume the following.

1. Every pure stationary joint ordinary policy hits every pause site almost surely from every start.
2. Each owner has a site and a pause there giving it its largest own pause receipt over all sites, labels and rival tuples against **every** rival tuple.

Then the [unrestricted Cesàro conclusion](uniform-subgame-perfection.md#exact-target) holds. In particular the second condition holds whenever the owner's own pause receipt depends only on the site and label. The other players can then have any incentives on pause dates.

We combine [selection on a return interval](uniform-subgame-perfection-controlled-attempts.md#1-one-return-interval) with [interpolation at indifference](uniform-subgame-perfection-pause-graph.md#an-arbitrary-mixture-at-indifference). A rival can speed up the end of a local episode in the interpolation. We give the rival a small positive addition to the destination price in the local proof. Removing it produces a negative term at each visit weighted by the prescribed probability of staying. This pays for repeated comparisons even if the rival keeps moving forever. A preliminary return with a small own-payoff penalty supplies a common continuation for a separate case where essentially one owner is responsible for all stays.

## Ordinary play and deletion

Subtract each owner's maximum own pause receipt from all its payoffs. A best pause as in hypothesis 2 now gives zero. Take $B>2$ strictly bounding the absolute normalized rewards even after a change of magnitude one. Add a passive player with one action and zero rewards if necessary to have at least two players.

Fix a stationary ordinary Nash product, its mean $G$ and bounded biases $u_i$ with
$$
 g_i(s,a)+P_{s,a}u_i-u_i(s)\le G_i
$$
for every unilateral ordinary action against that product, with equality in expectation honestly. The [stationary bias argument](uniform-subgame-perfection-one-stopper.md#simultaneous-selection) applies since any closed class under a stationary product contains all pause sites. The common hitting hypothesis also gives a uniform bound on expected ordinary time to any specified pause site, under adaptive joint control. Otherwise the finite decreasing sets of states from which such a site can be avoided surely for successively longer times stabilize to a nonempty set closed under some choice of ordinary rows.

Start with all owners active. A cheap pause for $i$ is a site of another active owner $j$ and a product of a mixture of $j$'s pauses and ordinary actions of all players other than $i,j$ such that **every** action of $i$ gives it expected receipt at most zero. Repeatedly remove any owner $i$ with $G_i\ge0$ and no cheap pause. If none remain, the ordinary product works. Each owner's own pauses satisfy its bias inequality because the state stays fixed and its reward is nonpositive. The total error from the bias at either end is at most $2\|u_i\|_\infty$ on either side.

For now omit the removed owners' pauses. Each removed player has a response earning at least zero in conditional expectation on dates of any remaining owner's pause, against any product of its conditional pause mixture and the other rivals' actions. This follows from the removal test at the time of deletion. The response can be chosen before knowing whether the owner pauses, since conditional on the public history the players draw independently. We will restore these options at the end.

## Prices for two successive returns

Fix a small parameter $d>0$, and put
$$
 \zeta=d,\qquad \tau=d^3,\qquad \eta=d^6,\qquad r_0=J=d^{10}.
$$
Constants implicit in $O(\cdot)$ below depend only on the game and its ordinary hitting bounds unless a dependence on the fixed calendar or history is indicated.

Choose a remaining pause site $o$. One interval starts at $o$, runs to the next visit to $o$ after at least one ordinary transition, then does the same once more. Call the two parts preliminary and main. At the second return pay a timeout vector $w\in[-B,B]^n$. In the preliminary part decrease the pausing owner's own reward by $\zeta$ on every pause. This artificial change costs at most $\zeta$ per physical date. Use separate stationary data in each part.

For selection only, a visit to a site $s$ of owner $c$ ends in a synthetic prize with probability $1-r_s$ and otherwise makes one ordinary transition. With $y$ a mixture of the owner's pauses, $b$ a mixture of its ordinary actions and $q$ the rival product, put
$$
 A_i=\mathbb E_{y,q} g_i^{\rm pause},\qquad
 B_i=\mathbb E_{b,q} H_i(\text{next}),\qquad
 H_i(s)=(1-r_s)A_i+r_s B_i .                                      \tag{1}
$$
Here $H$ includes the part as well as the state, using the main start on the first return and $w$ on the second. The prize is $A$, and the ordinary row uses $(b,q)$. At sites without active pauses simply use the expected next price under an ordinary product. These equations define the honest prices uniquely and continuously for any input products and probabilities by truncation. Under all adaptive ordinary controls the number of ordinary transitions to the end has a geometric tail in blocks of fixed length. Including a possible final prize, use $T$ as a uniform bound on the expected number of visits from any interior start, enlarged as needed below.

Each pause site has probability at least $\kappa>0$ of a pre-action visit in a complete ordinary return from $o$, uniformly over all controls. Otherwise compactness on finite histories would give a policy avoiding that site surely up to the return. Repeating it would avoid the site forever. For $o$ use the initial visit. Each part thus has this property in the ordinary process. For a complete double return the synthetic probability of a prize is at least $\kappa a$, where $a=\max_s(1-r_s)$ over both parts. Couple to the ordinary process up to the first prize. Earlier prizes already count, and otherwise there is the indicated chance at the specified visit. The upper bound from any partial start is $Ta$ by counting visits.

### The degree map

At an active site let $t,p_i\in[0,1]$ be further variables, one $p_i$ for each rival. Use the following responses, always evaluating the right sides at the input data.

* The owner maximizes $A_c$ over pause labels and $B_c$ over ordinary labels in the respective simplexes.
* Update $t$ by projecting $t+B_c-A_c$ to $[0,1]$ and $r_s$ by projecting $r_s+t-1/2$ to $[0,1]$.
* Update $p_i$ by projecting $p_i+A_i-B_i-d$ to $[\max(0,2t-1),\min(1,2t)]$. Rival $i$ maximizes the score $(1-p_i)A_i(a)+p_i B_i(a)$, with $a$ replacing its marginal in the two expectations.

At other sites each player maximizes its expected next price. For each simplex maximization use the continuous update projecting the current marginal plus the score array onto its simplex. Let $F_w$ be this whole continuous update and $\Pi$ the projection to the product of its variable domains. Use the zeros of $z-F_w(\Pi z)$ in a bounded open box strictly containing the product. The total Brouwer degree is one by homotopy of the subtracted map to a constant in the product. At a zero each supported action maximizes its score. In particular $H_c(s)=\max(A_c,B_c)$, and $0<r_s<1$ requires $t=1/2$ and equality of these two prices.

An arrow goes from $w$ to the preliminary start price $Y=H(o)$, with weight $a$. The all-ordinary zeros ($a=0$) exist exactly when every active coordinate of $w$ is nonnegative. Indeed then take $t=r_s=p_i=1$ everywhere, arbitrary ordinary products and maximizing pause mixtures. Conversely the prices are constant $w$ in the absence of prizes, and the main best site of an owner with negative price would force $t=r_s=0$.

On the set where every active coordinate is at least $\alpha>0$, the all-ordinary zeros are uniformly isolated from the other zeros and have degree one as a group. Homotope $F_w$ by convex combination to a fixed product point with $t=r_s=p_i=1$ everywhere. At a homotopy zero with $a$ small, all $H$ differ from $w$ by at most $2BTa$. Thus $B_c>A_c$ everywhere, so the homotopy equation forces $t=1$, then $r_s=p_i=1$. This isolates the group through the homotopy. It also gives a strictly positive lower bound $h_\alpha$ on other weights for the original map.

For each nonnegative active price vector with $w_i=0$, add arrows with the sole prize at a main best site of $i$ and probability $a\in(0,\eta]$ there. Fix $t=1/2,r_s=1-a$ there and $t=r_s=1$ elsewhere. Solve the remaining continuous responses by Brouwer. Player $i$ has price zero everywhere, so the required indifference holds. At other active sites the owner may prefer a pause to its ordinary price by at most $2BTa$. Ordinary actions are optimal among ordinary choices there, and $p_j=1$ for all rivals there. Write $\lambda$ for the probability of a prize. Then
$$
 Y=w+\lambda(A-w),\qquad \kappa a\le\lambda\le Ta,\qquad A_i=0.
$$
These are the boundary directions used in the degree proof.

For precision, apply [the sublevel proof in section 4](uniform-subgame-perfection-controlled-attempts.md#4-selecting-a-return) with no interrupters. Its active set is the remaining owners, all other coordinates are unrestricted, and its map is the one just given. The required properties are total degree one, output in the box, the all-ordinary test and isolation above, and limit directions $(Y-w)/a$ tangent in coordinate $i$ and inward at the box faces. The latter follow from the last display and the strict prize bound. In this application the isolated all-ordinary group can contain varying optimal $y$'s. Only its degree and its common output $w$ are used. To recall the critical-level step, a smooth drop by the weight gives selected degree constant within each strict sublevel component, selecting zeros by output in that component. A component meeting the active zero boundary with selected degree one has a minimum with only the all-ordinary group selected, at strictly positive active prices. Such components exist at high levels and cannot first exist at their infimum level, by a compact path from the minimum to the boundary. Just above that infimum, follow a path to the first small positive minimum coordinate and then the uniform descent to the boundary from the cited proof. Positive-weight outputs lie below the infimum along the path, first by isolation and then by descent. Their degree into the final lower component remains zero from the minimum. Just before the boundary the isolated all-ordinary group adds one in that lower component, a contradiction. This handles both continuations of positive-weight zeros and the group that could merge with them at zero weight.

Consequently [translation and smoothing](uniform-subgame-perfection-safe-degree.md#from-the-contradiction-to-physical-calendars) give a cyclic list of $P$ double returns with $\sum_\ell a_\ell\ge1$. Translate all prices of phase $\ell$ by one vector of sup norm at most $r_0$. The sum over the period of distances from each translated timeout to the next translated preliminary start, including the wrap, is at most $J$. The synthetic honest process reaches a prize with probability at least $1-e^{-\kappa}$ per period. Its expected terminal prize from any phase and state differs from its $H$ by $O(r_0+J)$, by telescoping (1). Translations cost at most $r_0$ times the probability of a prize, joins cost at most $J$ per traversal, and one initial partial traversal is allowed.

## Local physical estimates

A physical visit ends on the first ordinary move, including a self-transition. Before it the owner can pause for arbitrarily many dates. Write $n$ for the remaining horizon at entry, $L$ for dates consumed through transfer or deadline and $n''=n-L$. The destination term $n''H_i(\text{next})$ is zero if there is no transfer. At a fresh visit let
$$
 \mathcal E_i=\mathbb E\left[\sum_{k=1}^{L} g_i(k)+n''H_i(\text{next})\right]-n H_i(s).
$$
Use the artificially adjusted rewards for now. For any $\epsilon'>0$ the local rules below, chosen after the calendar, give a common finite constant $C$ at fresh visits with the following bounds. Put $h_s=1-r_s$ and use $h_s=0$ at ordinary sites.
$$
\begin{array}{ll}
 |\mathcal E_i|\le\epsilon' n+C &\text{under honesty},\\[2pt]
 \mathcal E_i\le\epsilon' n+C+O(d+\eta)\mathbb E L
             -\dfrac d4 n h_s\,\mathbf1_{\{s\text{ owned by a rival}\}}
              &\text{under unilateral deviation}.                    \tag{2}
\end{array}
$$
At an interior history use the current local target below for the initial price, a constant $C_h$ allowed to depend on the history, and omit the negative charge on this first visit. For the owner at a site with $t=1$ on a boundary arrow we use the direct ordinary rule below.

Here are details deriving (2). At a site with no active pause, or with $t=1$, make the selected ordinary move. On an unexpected pause repeat this record. Ordinary incentives hold for the expected next price, and every own pause pays at most the owner's price plus $2BT\eta$. This gives the estimates by charging the single ordinary date at most $2B$. At all other active sites use the [one-stopper balance](uniform-subgame-perfection-one-stopper.md#the-public-prescription-and-its-duration-estimates) at a single state with safe mixture $y$, transfer mixture $b$, and rival product $q$. The two biases are zero. Let $\Delta_i(a)=A_i(a)-A_i$, $K_i(a)=B_i(a)-B_i$. The response inequality is
$$
 \Delta_i(a)\le p_i(\Delta_i(a)-K_i(a)),\qquad
 K_i(a)\le-(1-p_i)(\Delta_i(a)-K_i(a)).
$$
For a rival choose $e_i\in[d/4,3d/4]$ with $|\beta_i|=|B_i-A_i+e_i|\ge d/4$, using the farther endpoint. In the upper comparison add $e_i$ to every destination price of this rival. The centered score $K_i$ is unchanged.

* For $t\le1/2$ the low rule has target $A$. Monitor rivals with $A_i\ge B_i+d$. They prefer $A_i$ even to $B_i+e_i$. All others have $p_i=0$ and satisfy $\Delta_i\le0$.
* For $t\ge1/2$ the high rule has rival comparison target $B_i+e_i$, and owner target $B_c$. Monitor rivals with $A_i\le B_i+d$. All others have $p_i=1$ and satisfy $K_i\le0$. For a monitored rival the positive part of $A_i-(B_i+e_i)$ is at most $d$, costing at most $d\mathbb E L$ in totals.

Use the indicated regime at $r_s=0,1$ respectively. In each regime the [physical estimates for one stopper](uniform-subgame-perfection-one-stopper.md#accounting-for-the-physical-rewards) now give upper error $\epsilon'n+C$ with the extra $d\mathbb E L$ just stated, before removing the destination bonus. Specifically, the reflected balance uses the sum of $\Delta_i-K_i$ over the displayed monitored set with negative or positive small drift. For each monitored deviation its conditional mean increment before reflection is that drift plus the deviator's score difference. The two prefix estimates (3)–(4) there bound its two centered terms. The only discarded term whose sign changes is the high flow difference just bounded. Unmonitored deviations leave the drift unchanged, so the low transfer probability is arbitrarily small and the high expected duration finite. Under honesty use the unshifted prizes directly. The low probability of transfer or the high bound on expected duration gives two-sided estimates, since honest transfer conditional on its date has mean $B_i$. The owner can always be compared directly by $A_c$ on pauses and $B_c$ on transfer, with a bounded charge for the transfer date. These arguments retain the current balance at inherited histories.

For $0<r_s<1$ use [interpolation](uniform-subgame-perfection-pause-graph.md#an-arbitrary-mixture-at-indifference) from $x=r_s$ with the above $\beta_i$. In this single-state case use transfer probability $a_0$ and after any pause update
$$
 (1-a_0)(x'-x)=-a_0(1-x)-a_0\sum_{i\ne c}K_i(j_i)/\beta_i ,
$$
where $j_i$ is the observed rival action. Switch to the low or high rule within a small distance $\delta$ of 0 or 1. Choose $a_0>0$ small enough that the change is at most $\delta$. The rival price $A_i+x\beta_i$ with transfer price $H_i(\text{next})+e_i$ has exactly zero expected drift under every current rival override, by conditional independence and the centered scores. The owner has $A_c=B_c$ throughout. The interior duration under honesty or a rival deviation has mean at most $1/a_0$. Stopping the price at transfer, switch or deadline thus costs a bounded additive amount for consumed dates and $O(\delta)n$ for rounding at a switch. Under honesty $x$ with transfer counted as 1 is itself a martingale, giving the same comparison for the unshifted price $A_i+x(B_i-A_i)$. Use this unshifted target also at inherited histories. The owner can keep the interior live, but each of its pauses and ordinary actions satisfies its own comparison separately. Choose the rounding and balance errors small enough for the prescribed $\epsilon'$.

The shifted rival initial price exceeds the actual target by $r_s e_i$. Removing the bonus on transfer therefore adds exactly
$$
 e_i(n r_s-\mathbb E n'')= e_i(\mathbb E L-n h_s)
$$
to the upper error. This proves (2), also with $x$ or the current endpoint in place of $r_s$ at an inherited visit. Translating current and destination prices by the same vector costs at most $r_0\mathbb E L$ on either side. Restoring the actual rewards costs at most $\zeta\mathbb E L$.

## When a single owner supplies almost all the stays

Write $q_{\ell i}$ for the maximum $h_s$ in phase $\ell$ at sites of owners other than $i$, zero if none. If $\sum_\ell q_{\ell i}\ge\tau$ for every player, keep the calendar above. Otherwise fix an exceptional $i$ with sum below $\tau$. It is active. The total probability of a rival synthetic prize from any start under honesty is $O(\tau)$, by the visit bound $T$, one partial traversal and the geometric survival bound.

In the synthetic process let $i$ take its best prize at its main best site on each visit, making ordinary moves at its other sites. Keep the prescribed data at all other sites. At its own sites $H_i$ bounds the ordinary choices from above. It also bounds the best prize zero at the main best site on map arrows and on boundary arrows for $i$. On a boundary arrow for another owner this last comparison can cost $2BT\eta$, since the timeout for $i$ is nonnegative and the chance of a prize from the site is at most $T\eta$. This cost occurs only on actually taking the best prize, hence at most once. Elsewhere the numerical recursion is unchanged. This policy has probability at least $\kappa$ of a prize per complete double return. The chance of a rival prize is again $O(\tau)$. Telescoping with the same translated prices gives
$$
 H_i(\ell,s)\ge-O(\tau+r_0+J+\eta)
$$
at every start in either part. The honest synthetic comparison also gives the reverse upper bound $O(\tau+r_0+J)$ since all own prizes are nonpositive.

In particular **no preliminary site of $i$ can have $h_s>0$**. Otherwise $H_i=A_i\le-\zeta$ there by the owner response, and the extra boundary arrows use only main prizes. Consequently the sum of all preliminary maximum hazards is at most $\tau$. In each preliminary part all prices differ from the following main start price $V_\ell$ by at most $2BTq_{\ell i}$, even from arbitrary states. Each active $j$ has price at least $-\zeta-2BT\eta$ at its preliminary best site by the owner comparison. Therefore
$$
 (V_\ell)_j\ge-\zeta-2BT(\eta+q_{\ell i})\qquad
 \text{for every active }j .                                      \tag{3}
$$
This is the common price needed to change the entire preliminary route. The sum of the main maxima of $h_s$ over sites of $i$ is at least $1-\tau$, since $a_\ell$ is at most that maximum plus $q_{\ell i}$.

Make the following changes.

* In the main part at every site of a rival owner of $i$, $r_s>0$ and hence $t\ge1/2$. Use the high rule, retaining direct ordinary play where it already applied, and omit $i$ from its monitored set. Under honesty and under deviations by any $k\ne i$ the local proof still works. The omitted increment has mean zero, and every other deviation has exactly its former conditional increment. Use $B$ of that site as the local vector in place of (1), costing at most $2Bq_{\ell i}n$ at entry. Here and below the scalar bound $B$ in error terms is distinct from the vector $(B_j)_j$. Drop the negative charge at these sites. Against $i$ the expected duration of each such visit is now bounded by a finite constant depending on the chosen local parameters, because the high drift is unchanged.
* Replace the whole preliminary part by a route ending at $o$ with price $V_\ell$. If $G_i\le0$, play the ordinary Nash product for $L_0$ dates and then travel by ordinary play to $o$. If $G_i>0$, there is a cheap pause for $i$ by the deletion test. Travel by ordinary play to that site, prescribe its cheap product for $L_0$ dates, then travel by ordinary play to $o$. At the cheap site $i$ uses any fixed ordinary action. An early ordinary release by the cheap owner ends the wait and begins the final trip at the actual successor. Take $L_0\ge1$. A trip to a site already reached requires no moves. On the other parts of the route count down scheduled ordinary dates also on unexpected pauses, and on a trip keep the same destination after a pause.

For honesty the preliminary route has bounded expected duration for fixed $L_0$. Under any rival deviation by $k\ne i$ the expected number of ordinary dates on it is bounded by $L_0+1$ plus two ordinary hitting bounds. To see the hitting bound, extend the path beyond the deadline by ordinary play, omit all pauses and use the conditional law of the next ordinary tuple as an adaptive joint ordinary control. The successor given that tuple has its original law. Outside the scheduled waits, a deviator's extra pauses earn at most zero and are priced by (3), with error $O(d+\tau)$ per such date. The fixed scheduled dates cost at most $2BL_0$ in totals. Thus the route gives the required honest and rival comparisons with $V_\ell$, with bounded additive error and $O(d+\tau)$ per consumed date. At fresh entry replacing the preliminary start price by $V_\ell$ costs at most $2BTq_{\ell i}n$. At an inherited route history use $V_\ell$ directly. This covers premature release against the cheap product, even when that release changes the successor law.

Against $i$ itself, all its own pauses in the main part pay at most zero. Every main visit outside its sites has bounded conditional mean duration under this deviation, by the modified high rule or direct ordinary play. The expected number of ordinary transitions in a main return is uniformly bounded by compression, so the expected positive contribution per main return, ignoring own pauses, is at most a constant independent of $L_0$. On the cheap route the conditional expected receipts during the wait are nonpositive, and travel costs only a bounded expected number of ordinary dates. In the ordinary Nash version the bias inequality bounds the expected total over the scheduled dates by $2\|u_i\|_\infty$, even with own pauses and truncation. These estimates hold also for a partially completed last phase. Each completed preliminary route under $i$'s deviation uses at least $L_0$ dates. Hence from any history the deviating upper total is at most
$$
 C_1(2+N/L_0)+C_h,                                                \tag{4}
$$
where $C_1$ is independent of $L_0$ and $C_h$ allows an inherited high balance. Choose $L_0$ large enough that $C_1/L_0\le d$ after fixing the local rules. Every honest initial target for $i$ is at least $-O(d)$, including at inherited histories. At its own sites the local target equals $H_i$, since interior mixing and switching between endpoints require indifference. This price is maximizing except possibly at a direct ordinary site on a boundary arrow, where it is within $2BT\eta$ of the maximum. At a replaced main site $B_i$ differs from $H_i$ by at most $2Bq_{\ell i}$, and on the preliminary route use $V_\ell$.

## Adding the visits without a bound on transfer counts

We give the accounting for every deviator except the exceptional one in (4), if present. Call these the tested players. There is at least one. In the unchanged case let $b_{\ell k}=q_{\ell k}$ for a tested player $k$ and $\sigma=\tau$. In the modified case let $b_{\ell k}$ be the main maximum at sites of the exceptional $i$ and $\sigma=1/2$. In both cases $\sum_\ell b_{\ell k}\ge\sigma$. Count the negative charges in (2) just at rival sites used in these maxima. In the modified case they are all in the main part.

Consider a complete phase begun with $n_\ell$ dates remaining, possibly truncated by the deadline. Let $D_\ell$ be its actual dates consumed. In the unchanged case both ordinary returns, and in the modified case the main return, can be continued hypothetically past the deadline by ordinary control. If necessary finish the preliminary route first. On deleting pauses the indicated site attaining $b_{\ell k}$ is visited before the end with conditional probability at least $\kappa$. On this event its remaining horizon at entry is at least $n_\ell-D_\ell$, counting zero if the visit is beyond the deadline. Thus, conditionally at phase entry,
$$
 \mathbb E\sum_{\rm counted\ visits} n h_s
       \ge\kappa n_\ell b_{\ell k}-\mathbb E D_\ell .                 \tag{5}
$$
The same compression bounds the expected number of local visits per phase by a constant $T'$ independent of the calendar and $L_0$, counting the entire replacement route as one visit. Each finished local visit uses one ordinary transition. Allow one unfinished visit. The bound applies also from an interior start, counting that first visit once. The visits on an ordinary trip inside a replacement route are already covered by its separate comparison.

Let $S$ be the expected sum of remaining horizons at the starts of successive traversals of the list, beginning with the first fresh phase after any initial partial phase. Cyclically order the list from that phase. Absent starts count zero. By monotonicity of remaining horizons,
$$
 \mathbb E\sum_{\rm fresh\ phases} n_\ell b_{\ell k}
                 \ge \sigma(S-N).                                 \tag{6}
$$
Indeed each whole traversal pays at least $\sigma$ times the remaining horizon at the next start. An initial partial phase costs at most one extra phase in the following upper estimates.

Add the local comparisons, conditioning at each entry and using the actual destination on every transfer. Interior prices cancel. Joins cost at most $J(S+N)$. The extra replacements in the exceptional case cost at most $C_2\tau(S+N)$ by the conditional visit bound and $\sum q_{\ell i}<\tau$, with $C_2$ depending only on the game. Set this cost to zero in the unchanged case. Terms proportional to dates consumed cost at most $C_3 dN$, including (5). Fresh additive constants, including those for the replacement routes, can be absorbed into another $\epsilon'n$ for $n\ge C/\epsilon'$. For shorter remaining horizons their total is bounded by a constant for this fixed profile since every fresh visit consumes at least one date. A single inherited visit has its own additive constant. In all, with
$$
 \Lambda=2\epsilon'T'(P+1)+J+
             C_2\tau\,\mathbf1_{\{\rm modified\}},
$$
the deviating upper total minus $N$ times the starting translated target is at most
$$
 C_3 dN+C'_h+\Lambda(S+N)-\frac{d\kappa\sigma}{4}(S-N).              \tag{7}
$$
The starting target at an inherited visit uses the current local regime or interpolation value, then the same phase translation. All comparisons are uniform in the behavioral deviation, which may depend on $N$.

Choose $\epsilon'$ after the list so that $\Lambda\le d^2\kappa\sigma/16$ for all sufficiently small $d$. This is possible with the specified $J,\tau$ in both cases. The later choice of $L_0$ only changes additive constants. Equation (7) gives the upper average error $O(d)+C'_h/N$. Keeping the negative term and using the trivial lower bound on total rewards gives
$$
 S\le C_4 N/(d\kappa\sigma)+C''_h                                  \tag{8}
$$
with $C_4$ independent of the calendar. For honesty apply this estimate with one tested player following the prescription. The two-sided honest estimates for **all** coordinates sum with absolute error at most $C_3 dN+C'_h+\Lambda(S+N)$, now $O(d)N+O_h(1)$ by (8). This also supplies the honest lower comparison needed in (4).

## Restoring all actions and fixing the payoff vector

For each fixed profile the expected number of ordinary dates under every tested deviation is $O_h(\sqrt N+1)$. Traversals starting with at least $\sqrt N$ dates left have expected count at most $S/\sqrt N$ by (8), and the final suffix uses at most $\sqrt N$ dates. Each traversal has bounded conditional expected ordinary count for the fixed profile, including the scheduled dates and trips in any replacement routes. Allow one partial initial phase. Every removed player is tested. Its response from the deletion argument therefore guarantees average at least $-o_h(1)$ in the reduced game, since all pause dates have nonnegative conditional expected contribution for that response. The upper estimate then shows that at **every** fresh or inherited record the translated target for that removed player is at least $-O(d)$, with the proportional constant independent of the record.

Restore the removed actions. A pause at a removed owner's site keeps the entire current public record there, including any route counter. Under honesty or another player's deviation this never happens. For the removed owner's own deviation, at such a site in an ordinary phase the prescribed action is an ordinary move. Its unexpected pauses now cost at most $O(d)$ per date against the site's target, leaving exactly the same prices for the eventual ordinary move. In a replacement route they have the same bound against its constant target and freeze the route. The compressed visit and ordinary hitting estimates, (5) and hence (7) still apply. One may group these extra dates with the following ordinary move or the unfinished visit. At a scheduled cheap wait the site belongs to an active owner. These rules specify play after every feasible history using the recorded observations, including unsupported actions. All randomizations are independent conditional on that record.

At every original start use the first preliminary part from the actual state, as a partial return if it differs from $o$. In the modified case start the entire replacement route from that state. The finitely many starting prices are bounded. Along a sequence $d\downarrow0$ take a subsequence on which their vectors converge and restore the normalization. For each tolerance take one sufficiently late profile and then a sufficiently large common cutoff for its original starts. The honest and unilateral estimates give the root payoff approximation and Nash inequalities for every larger horizon. At every recorded history the same comparisons with its current target give the continuation inequalities after a cutoff allowed to depend on that history. This proves the theorem. $\square$
