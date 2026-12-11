# Uniform equilibrium with controlled transitions among communicating live states

**Theorem.** A finite stochastic game has a finite nonempty set $S$ of live states. In every live state each player has a nonempty set of safe actions. At most three players, called owners, also have exercise actions in one or more states. An all-safe tuple keeps the game live, with an arbitrary action-dependent transition kernel and stage payoff. If anybody exercises, the game absorbs permanently at a possibly random prize. The distribution of the prize can depend on the whole action tuple and state. Actions and states are public and the players randomize independently conditional on public history.

Suppose that under every all-safe policy, from every history, the conditional expected time to reach any specified live state is bounded by a common constant $K$. Then there exists a uniform Nash equilibrium payoff field. For every tolerance, one behavioral profile and one horizon threshold give both the payoff approximation and the unilateral regret bound at every larger horizon from every initial state. The number of players without exercise actions is unrestricted.

In the hitting hypothesis a visit at the present decision may count immediately. Starting a new search from the next decision gives expected time at most $1+K$. It suffices to impose the hypothesis for product behavioral policies; finite-horizon optimal control of hitting time by a centralized controller can choose a deterministic joint tuple at every public history, so it has the same bound. We take the permanent prize to start on the exercise date. Changing its first-stage convention costs $O(1/N)$ in an average over $N$ dates.

The proof extends the [single-state calibration](uniform-equilibrium-with-three-players-able-to-end-play.md) and the [deterministic-cycle argument](uniform-equilibrium-on-a-deterministic-cycle-of-live-states.md). The additional issue is that varying one's safe policy changes both the exercise-site receipts and the invariant distribution on the live states.

## Preliminaries

Fix an initial live state $o$, the anchor. Let $m_i$ be player $i$'s physical uniform upper minmax starting at $o$. The opponents have a product of behavioral strategies capping its expected average payoff by $m_i+\delta$ at every sufficiently long horizon, uniformly over its responses. Its discounted upper minmax $m_i^\lambda(o)$ converges to $m_i$ as the current-stage discount weight $\lambda$ tends to zero. These statements apply with independent opponents under perfect monitoring. [Neyman, Corollary 1(a) and preceding paragraphs](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

Use $w_i(s)$ for a safe marginal at $s$. Write $P_w$ for the all-safe transition matrix under the stationary product $w$. Every such matrix is irreducible by the hitting hypothesis. It has a unique invariant distribution $\mu_w$, positive on all states and continuous in $w$. Indeed, along any convergent sequence of matrices every limit of their invariant distributions is invariant for the limiting matrix, hence equal to its unique invariant distribution. Compactness gives a single constant $d>0$ with $\mu_w(s)\ge d$ for all $w,s$. Let $g_i(s,w)$ be each mean all-safe flow. For an owner define $s_i=s_i(w_{-i})$ to be its largest mean solo prize over **all** sites and exercise actions, with every rival using its safe marginal at that site. This is continuous. Letters for states in subscripts below do not denote solo prices.

We use the following elementary estimate more than once. If a bounded vector $V$ on $S$ satisfies $\|V-P_wV\|_\infty\le\zeta$, then $\operatorname{osc}(V)\le K\zeta$. Iterate until the first hit of any target state, first truncating at a finite time and then using bounded convergence and the hitting bound. In particular this holds uniformly across all stationary safe products.

If there are no owners, the all-safe game itself has a uniform payoff. For completeness take any stationary discounted Nash product for each $\lambda$, obtainable by the usual finite simplex best-reply fixed point with discounted values. All players' discounted value vectors have oscillation $O(\lambda)$ by the estimate just proved. Subtract their coordinate at $o$, divide by $\lambda$, and pass to a subsequence in the bounded relative values, products and anchor payoffs. The limiting one-stage average-reward Bellman inequalities for each player give a common constant gain and bounded relative-value function against the limiting opponents, with equality for the prescribed moves. Telescoping shows $O(1/N)$ payoff and regret errors from every start. We assume at least one owner below.

## An occupation-measure bound for punishment

Fix the rivals' safe policies $w_{-i}$. Let $\mathcal O_i(w_{-i})$ consist of nonnegative arrays $\nu(s,a)$ on the state and own safe action, with total mass one, satisfying the flow equations
$$
\mu_\nu(t):=\sum_a\nu(t,a)=\sum_{s,a}\nu(s,a)P(t\mid s,a,w_{-i}(s)).
$$
Every such array is the invariant occupation measure of the safe policy $x_\nu(a\mid s)=\nu(s,a)/\mu_\nu(s)$. To see this, fill zero-mass rows arbitrarily and use irreducibility and the flow equations to conclude that $\mu_\nu$ is the unique everywhere-positive invariant distribution. Conversely every safe policy gives an array of this form. In particular every row mass is at least $d$. The nonempty compact convex correspondence $\mathcal O_i$ is continuous in the rivals. Closedness of the flow equations gives upper hemicontinuity. For lower hemicontinuity fix the row-normalized policy of a desired array and recompute its invariant occupation against nearby rivals.

Define the live row $G_i(\nu)=\sum_{s,a}\nu(s,a)g_i(s,a,w_{-i})$. There is also one row for each triple $b=(s,j,c)$ with a rival owner $j$ and an exercise action $c$ of $j$ at $s$. Its value is
$$
L_b(\nu)=\frac{\sum_a\nu(s,a)r_i(s,a;j,c,w_{-i,-j})}{\mu_\nu(s)}.
$$
Here $j$ alone exercises with $c$, $i$ plays safe action $a$, and all remaining players are safe. For an actor with no exercise action the rows include all owners. Let $b_i$ be the maximum over $\nu\in\mathcal O_i$ of the least of $G_i$ and all $L_b$. The maximizing set $Z_i$ is nonempty compact convex with closed graph, and its value is continuous. Indeed the objective is continuous with convex upper level sets: its superlevel constraints become affine after multiplying a site row by its positive denominator. The occupation correspondence is continuous and compact.

We claim
$$
m_i\le\max(s_i,b_i)\quad\text{for an owner},\qquad m_i\le b_i\quad\text{otherwise}.
\tag{1}
$$
Fix $\ell>b_i$. The vector of affine residuals
$$
\left(G_i(\nu)-\ell,\ \left(\sum_a\nu(s,a)[r_i(s,a;j,c,w_{-i,-j})-\ell]\right)_b\right)
$$
has a compact convex range disjoint from the nonnegative orthant. Strict separation gives coefficients $\theta_*,\theta_b\ge0$, summing to one, for which the weighted residual is strictly negative for every feasible $\nu$. The $\mu_\nu(s)$ factors on the site rows matter.

Give each rival at each site odds $t\theta_{s,j,c}$ on each exercise action $c$, relative to total safe probability there, and use its fixed safe marginal conditional on safety. Let $t=\lambda/\theta_*$ if $\theta_*>0$ and $t=\sqrt\lambda$ otherwise. With these opponents fixed, an optimal stationary deterministic physical discounted response exists by finite discounted dynamic programming. If it exercises at some site, a shadow all-safe trajectory hits one of its exercise sites in expected time at most $K$. Up to that hit, each date has $O(t)$ probability of rival exercise. Its probability of rival preemption or collision is therefore $O_K(t)$, and the effect of flows and discounting before the intended exercise is $O_K(\lambda)$. The discounted return at $o$ is at most $s_i+O_K(t+\lambda)$.

If it always stays safe, let $\mu$ and $\nu$ be the invariant distribution and occupation of that policy with the fixed safe rivals. Its probability of rival cash at $s$ is $e_s=t\sum_{b\text{ at }s}\theta_b+O(t^2)$, and the contribution of multiple cash at that site is $O(t^2)$. Let $F_s$ be its conditional exit prize there (arbitrary bounded value if $e_s=0$). Its exact discounted equation is
$$
V(s)=e_s F_s+(1-e_s)\{\lambda g_i(s)+(1-\lambda)(P V)(s)\},
\tag{2}
$$
where $P$ is its all-safe matrix. Thus $|V-PV|=O(\lambda+t)$ and $\operatorname{osc}(V)=O_K(\lambda+t)$. Write $D=\sum_s\mu(s)[e_s+\lambda(1-e_s)]$. Invariance gives the exact identity
$$
\sum_s\mu(s)[e_s+\lambda(1-e_s)](PV)(s)
=\sum_s\mu(s)[e_sF_s+\lambda(1-e_s)g_i(s)].
\tag{3}
$$
Hence the right side divided by $D$ differs from $V(o)$ by $O_K(\lambda+t)$. For $\theta_*>0$, divide numerator and denominator by $t$; for $\theta_*=0$ the same division removes the live term in the limit. The ratio tends to
$$
\frac{\theta_*G_i(\nu)+\sum_b\theta_b\mu(s_b)L_b(\nu)}
{\theta_*+\sum_b\theta_b\mu(s_b)}\le\ell .
$$
The denominator is bounded below by $\min(1,d)$. If all site weights vanish the ratio is simply $G_i(\nu)$. The errors above are uniform over the finitely many deterministic responses. Thus the physical discounted minmax is bounded in the limit by $\max(s_i,\ell)$ for owners and by $\ell$ for other actors. Send $\ell$ down to $b_i$ to prove (1).

## A fixed point for physical safe policies

Take $\lambda,\eta>0$ tending to zero. The auxiliary fixed-point variables are arrays $x_i$ of total mass one with nonnegative entries and each state mass at least $d$, owners' probabilities $p_i(s)$ of exercise at each site where it is possible, and conditional exercise marginals $u_i(s)$. Put $p_i(s)=0$ elsewhere. Row-normalize $x_i$ to get the actual safe policy $w_i$. The domains are fixed compact convex sets. Write $e_s=1-\prod_j(1-p_j(s))$, $E=\max_s e_s$. Let $t=t_\lambda(E)$ equal one below $\sqrt\lambda$ (including equality), zero above $2\sqrt\lambda$, with affine interpolation between.

For owner $i$ put $d_i=\min(1,\max(0,1+(s_i-m_i)/\eta))$ and replace its live flow, on every action tuple and state, by $(1-d_i)g_i+d_i(s_i-1)$. All exercise prizes are physical. Players who cannot exercise keep their true flows. Compute each player's stationary discounted value $V_i$ under the resulting fixed physical product of action probabilities and these auxiliary flows. The value exists, is bounded uniformly and depends continuously on the inputs for fixed $\lambda,\eta$ by discounted contraction.

For any $i,s$ let $Q_i^s(a)$ be its auxiliary discounted one-step safe-action payoff using continuation $V_i$ on survival. This includes physical prizes when rivals exercise, and the remaining discounted continuation at the actual successor. For a cash action let $C_i^s(c)$ be its expected permanent prize against the current rivals, including all simultaneous exercises.

* Update $u_i(s)$ to any mixture of actions maximizing $C_i^s(c)$, even when $p_i(s)=0$.
* Update $p_i(s)$ to any best mixture between the input cash marginal and the input safe marginal $w_i(s)$ evaluated at $C_i^s$ and $Q_i^s$. Thus at a fixed point $V_i(s)$ is at least both their conditional values, and equality holds on every type played with positive probability.
* Let $Y_i$ be the occupations in $\mathcal O_i(w_{-i})$ supported in each row on maximizers of $Q_i^s(a)$ over physical safe actions. Update $x_i$ to any element of $tZ_i+(1-t)Y_i$, where $Z_i$ is the protective set above for the same $w_{-i}$. For actors without cash only this update is needed.

There is a common fixed point by Kakutani. In particular $Y_i$ is nonempty by choosing a maximizing action at every site and taking its invariant occupation against $w_{-i}$. Its graph is closed by continuity of all one-step scores, its values convex since incompatible coordinates are set to zero, and it is compact. The weighted sum correspondence also has compact convex values and closed graph. The other updates have the same properties.

At each fixed point write $x_i=t\nu_i^z+(1-t)\nu_i^y$, and use $z_i,y_i$ for their row-normalized policies. The actual $w_i(s)$ is a convex combination of $z_i(s),y_i(s)$ with coefficients proportional to $t\mu_z(s),(1-t)\mu_y(s)$. These coefficients can vary by state. Because $y_i(s)$ maximizes the **full** safe one-step comparison, including the controlled transition on survival, we have
$$
V_i(s)\ge Q_i^s(w_i(s))\ge Q_i^s(z_i(s)).
\tag{4}
$$
For a player without cash the first inequality is equality. Discounted iteration bounds $V_i$ below by the always-safe-$z_i$ value against the fixed opponents. Array interpolation ensures this pointwise domination and keeps protection evaluated against the actual opponents.

### The all-safe case

If $E=0$, then $w_i=z_i$ and every owner must have $s_i<m_i$. Otherwise its auxiliary flow is everywhere $s_i-1$ and it would prefer cash at a site attaining $s_i$. Therefore by (1) each player's mean live gain $G_i$ under $w$ covers $m_i$, and for owners it also covers $s_i$. Use this profile at the anchor and all other live sites until an alarm. To handle action-dependent travel choose a bounded solution $h_i$ of
$$
G_i+h_i(s)=g_i(s,w)+(P_wh_i)(s).
$$
It exists for an irreducible finite chain, for instance by summing the centered rewards until first return to the anchor with its bias set to zero. A safe action $a$ of $i$ at $s$ receives score
$$
g_i(s,a,w_{-i})+P(\cdot\mid s,a,w_{-i})h_i-h_i(s)-G_i .
$$
Conditional on the state the honest action has centered, bounded score. This remains true for an honest player's score when a different player steers the states, because the score is computed against prescribed safe marginals.

Use successive deterministic blocks of lengths $B+b$ for $b=1,2,\ldots$. At the end of a surviving block whose average score for some player exceeds $\delta$, select one such player by fixed priority. Play safe $w$ until reaching $o$, then punish it there at $m_i+\delta$. Starting at any alarm the expected bridge length before the anchor or earlier exercise is bounded by $1+K$. A cash by the deviator on the bridge earns at most $s_i$ against the fresh safe rivals. For an honest player the scores on an auxiliary all-safe path are bounded martingale differences, even if a deviator controls its safe actions from history. One may append hypothetical safe actions after any actual cash. Azuma's inequality on each block and summation over $b$ make the probability of an erroneous alarm arbitrarily small as $B\to\infty$ at fixed $\delta$. This bound covers the honest profile and every unilateral deviation.

For the deviator, until the first cash or alarm, the expected actual excess in live rewards above $G_i$ equals the expected cumulative safe scores up to a bounded terminal difference of $h_i$. This is optional telescoping of the displayed score identity against the true safe transition of the deviator and the honest rivals, first stopping at the evaluation horizon. Scores in passed blocks sum to at most $\delta$ times their total lengths. The first rejected or last partial block contributes $O(B+\sqrt N)$ dates up to horizon $N$. A deviating owner's actual cash earns conditional mean at most $s_i$ over the remaining horizon. The bridge contributes $O(K/N)$ in average reward, and a short residual horizon below a fixed punishment threshold costs at most its length divided by $N$ times the payoff range. The same telescoping and small false-alarm probability give the honest payoff. This proves uniform existence with target $G$ in this case.

### A positive limiting hazard

Otherwise pass to a convergent sequence of fixed points with $E>0$ as $\lambda,\eta\downarrow0$. All limits below can be taken on subsequences, including the bounded $V_i$. If $E^*>0$, eventually $t=0$ so $w_i=y_i$. At the limit the one-step inequalities therefore cover every actual safe and exercise action, and equality holds for the prescribed product. The auxiliary live-flow term vanishes. Score each exercise at its true prize and a surviving transition at the limiting $V_i$ of the actual public successor.

Under the limiting product honesty has bounded expected absorption time. More generally any player facing a rival with positive hazard at some site has a bounded expected absorption time uniformly over its own deviations. Use an all-safe shadow until visits to that site; after each visit the chance of absorption is at least a fixed positive number. Expected time to each subsequent visit or earlier absorption is bounded by $1+K$: couple conditional safe actions at each history with a hypothetical never-exercise continuation, stopping when the actual game absorbs. This gives a uniform geometric bound on the expected number of visits needed. If two distinct owners have positive hazard somewhere, every deviator faces such a rival. Bellman iteration up to absorption gives exact terminal Nash with honest payoff $V_i(o)$, and the bounded expected duration gives $O(1/N)$ errors for every physical deviation and honesty.

If only $j$ has positive limiting hazard, its limiting terminal value is constant and equals $s_j^*$. Indeed waiting gives $V_j\ge P_{w^*}V_j$ at all states and the chain is irreducible; its invariant distribution has full support, so the inequality is equality everywhere and the harmonic vector is constant. It bounds all solo cash actions, with equality at a supported cash action. This constant is at least $m_j$: otherwise eventually $d_j=0$, $t=0$ and the full safe, cash-label and type Bellman comparisons make $V_j$ the original discounted best response against the fixed rivals. At $o$ it would satisfy $V_j(o)\ge m_j^\lambda(o)\to m_j$, a contradiction. Use the limiting plan through a fixed large physical deadline and, on survival, bridge safely to the anchor and punish $j$. Against honesty and deviations by others the chance of reaching the deadline is arbitrarily small by the bounded mean absorption time. Against $j$ every predeadline or bridge cash is bounded by its global solo cap, and surviving to the punishment costs at most $m_j$ plus tolerance. Bounded prefix and mean bridge time give the required all-horizon comparisons after taking the threshold sufficiently large.

## Rare exercise

Suppose $E\to0$. All constants in the estimates below depend only on the finite game and the uniform hit bound. At a fixed point the equation for $V_i$ is (2) with $\mu=\mu_w$, $P=P_w$, actual total hazards $e_s$, conditional terminal means $F_{i,s}$, and mean all-safe auxiliary flows $\widetilde g_i(s)$. In particular
$$
\operatorname{osc}(V_i)=O(\lambda+E),\qquad
\bar e=\sum_s\mu_w(s)e_s\in[dE,E],\qquad D=\bar e+\lambda(1-\bar e).
$$
Put $v_i=V_i(o)$ and $\bar F_i=\sum_s\mu_w(s)e_sF_{i,s}/\bar e$. Identity (3) yields
$$
Dv_i=\bar e\bar F_i+\lambda\sum_s\mu_w(s)(1-e_s)\widetilde g_i(s)+O(D(\lambda+E)).
\tag{5}
$$
At a site maximizing the global own solo price $s_i$, the best cash against the actual rare rivals gives at least $s_i-O(E)$, and this alternative is dominated by $V_i$ there. Hence $v_i\ge s_i-O(E+\lambda)$ for every owner. Moreover, at any site where $p_i(s)>0$, $V_i(s)$ is its chosen cash return. The solo price of every supported cash label there is at least $s_i-O(E+\lambda)$ by the uniform oscillation bound and rare collision probability.

For an owner with limiting $s_i^*<m_i$ the flow is eventually physical. For such an owner and for every player unable to exercise we claim $v_i\ge m_i-o(1)$. Indeed the always-safe policy $z_i$ in (4) satisfies $G_i(\nu_i^z)\ge m_i$ and protects each rival site/label row at $m_i$ by (1). Compare its physical discounted value to $m_i$ using (2)–(3) now with its **own** all-safe matrix $P_{(z_i,w_{-i})}$ and invariant distribution $\mu_{\nu_i^z}$. Every site's expected receipt at rival exercise is at least $m_i-O(E)$: on every solo the row is protected, and under independent rare hazards the probability of two or more rival exercises conditional on at least one is $O(E)$ (uniformly at sites, omitting a site with no rival hazard). Its mean live contribution relative to $m_i$ satisfies
$$
\sum_s\mu_{\nu_i^z}(s)(1-e_{-i,s})[g_i(s,z_i,w_{-i})-m_i]\ge-O(E),
$$
since removing the factors $1-e_{-i,s}$ costs $O(E)$. In (3) the flow error is multiplied by $\lambda$, the exit error by the mean rival hazard, and the overall denominator is their sum up to a factor $1-O(E)$. The oscillation estimate applies to this safe policy too. Its value at $o$ is thus at least $m_i-O(E+\lambda)$. Iterating (4) proves the claim for the actual profile. At a strictly nonaffordable owner's sites its actual cash alternatives are at most $s_i+O(E)<m_i-o(1)$, so its hazards are all zero eventually.

The aggregate conditional probabilities $\mu_w(s)\Pr(\text{solo }j\text{ with label }c\mid s)/\bar e$ have limiting masses $\theta_{j,s,c}$ summing to one, after passage to a subsequence. This is because the conditional multiple-exercise mass at every positive-hazard site is $O(E)$. Let $\theta_j=\sum_{s,c}\theta_{j,s,c}$. Each positive share belongs to $U=\{j:s_j^*\ge m_j\}$. For $\theta_j>0$ let $R_i^j$ be the average physical singleton prize at $(s,j,c)$ against $w^*_{-j}(s)$ with weights $\theta_{j,s,c}/\theta_j$. Every term of positive weight earns $j$ exactly $s_j^*$, by the supported-cash estimate. For a zero-share owner choose any genuine site and pure cash action attaining its global solo cap and take that actual singleton column. In either case $R_j^j=s_j^*$. Put $f_i=\sum_j\theta_jR_i^j$; then $\bar F_i\to f_i$.

### Exact protection on the rare subsequence

If infinitely many fixed points have $t=1$, restrict to those. At each, $w_i=z_i$. For a given owner on indices with $s_i<m_i$, (1) covers all rival singleton rows at the actual policies by $m_i$. Its own supported singleton receipts are at least $s_i-O(E+\lambda)$ by the cash comparison above, so $\bar F_i\ge s_i-O(E+\lambda)$. On indices where $s_i\ge m_i$, the artificial flow is $s_i-1$. By (5) and $v_i\ge s_i-O(E+\lambda)$,
$$
\bar e(\bar F_i-s_i)\ge \lambda(1-\bar e)-C D(\lambda+E).
$$
Since $1-\bar e\to1$, for small parameters the positive term absorbs the part $C\lambda(1-\bar e)(\lambda+E)$. Dividing only the remaining error by $\bar e$ gives $\bar F_i\ge s_i-O(E+\lambda)$. Thus $f_i\ge s_i^*$ regardless of which of these two tests holds on a particular index.

The matrix $A_{ij}=R_i^j-s_i^*$ restricted to the owners in $U$ has zero diagonal and $A\theta\ge0$. With $|U|\le3$, the [three-owner classification](three-owners-with-a-strategic-prize-selector.md#a-finite-alternative-on-the-singleton-columns) constructs a bounded nonnegative locally absolutely continuous path $v$ and measurable rates $q(t)\in\Delta(U)$ with $v'=v-Aq$, $q_i v_i=0$ almost everywhere. Set $W_i(t)=s_i^*+v_i(t)$ for these owners. For actors outside $U$ define $W_i(t)=\int_0^\infty e^{-a}\sum_jq_j(t+a)R_i^j\,da$. Each singleton used for these actors gives at least $m_i$: at the limiting product their protective rows are all covered, since the limiting $x_i$ still lies in the closed graph of $Z_i$ and (1) applies to the strict outside owners and all other actors. This includes any zero-share column selected above which is subsequently used in the path.

### Incomplete interpolation on the rare subsequence

Otherwise $t<1$ eventually, even if $t$ tends to one. Necessarily $E>\sqrt\lambda$, so $\lambda/\bar e\to0$. By (5) all $v_i$ tend to $f_i$. Thus for owners $f_i\ge s_i^*$; positive $\theta_i$ forces equality by the supported-cash and oscillation estimates. For every actor $f_i\ge m_i$ by the safe comparison for strict outside owners and other players, and by $f_i\ge s_i^*\ge m_i$ for affordable owners. Use constant rates $q=\theta$ and constant $W=f$.

In both branches the bounded Lipschitz field satisfies
$$
W_i'=W_i-\sum_j q_j R_i^j,\qquad W_i(t)\ge m_i,\qquad
W_i(t)\ge s_i^*\ \text{for owners},\qquad q_i(t)[W_i(t)-s_i^*]=0\ \text{a.e.}
\tag{6}
$$
Every effective column used is a known mixture of physical site/exercise pairs attaining the scheduled owner's global solo price. In the next construction the mixture is implemented by a deterministic sequence of small trials. No selection of the site by a public lottery is required.

## Visiting actual sites and checking all deviations

Fix an operational endpoint $T$ and partition $[0,T]$ into cells of length $\ell\le h\le1/2$. For a cell starting at $b$, assign owner $j$ total mass $\int_0^\ell e^{-a}q_j(b+a)\,da$ and split that mass among its site/action pairs in their fixed column proportions. Order the finitely many positive masses in the cell. For the pair $(s,j,c)$ travel with the all-safe product $w^*$ until the next designated visit to $s$, and there have $j$ exercise with $c$ with probability $p$ equal to its assigned mass divided by survival to that trial within the cell. Otherwise it uses the safe marginal $w_j^*(s)$. All rivals use their own $w^*$ there and throughout travel. Look for the next trial starting at the next physical decision. For the fixed finite calendar, the mean duration through completion or earlier exit against any single deviator is at most the number of trials times $1+K$, up to the final bridge discussed below. Use an all-safe shadow subject to the deviator's arbitrary safe choices until its first actual cash. All target sites are reached almost surely on this shadow from every public history.

Each hazard $p\le1-e^{-\ell}\le h$, each completed cell survives with probability $e^{-\ell}$ under honesty, and the sum of all scheduled hazards along the calendar is at most $T$ (sum of the negative log survival factors). Use the terminal price $W(T)$ at the virtual end, and at a physical decision use its deterministic nominal calendar value, before the pending trial or after it as appropriate. Travel, even when influenced by past safe choices, preserves this value in the terminal evaluation because the fixed designated site is eventually reached. By (6), the true honest nominal recursion gives exactly $W(b)$ at each cell boundary. Within the cell its value differs from $W$ anywhere in that cell by $O(Mh)$, where $M$ bounds all prizes and prices. At most $h$ preceding mass has been removed, the surviving mass is at least $e^{-h}$, and (6) bounds the variation in $W$. Thus each actor's nominal price covers $m_i-O(Mh)$ and every owner's price covers $s_i^*-O(Mh)$. On a positive trial of $j$, its present and next prices are $s_j^*+O(Mh)$ by complementarity at some point of that cell.

At a trial assign the safe action $a_i$ of each $i\ne j$ score $p$ times the difference between its conditional receipt from this solo exercise at this actual site and the receipt under its prescribed safe marginal, holding the remaining marginals at $w^*$. On travel and on an owner's own scheduled trial its score is zero. Keep a separate cumulative sum for each player. After the first upper crossing of $\xi$ at a surviving date, pick an identified actor by a fixed priority, bridge safely with $w^*$ until reaching $o$, and punish the identified actor there at its physical $m_i$ to a chosen tolerance. A cash during this bridge yields at most $s_i^*$ to the deviator; after a safe bridge the punishment yields at most $m_i$ plus tolerance for all long residual horizons. Both are covered up to $O(Mh)$ by the nominal price. The conditional mean bridge duration is bounded by $1+K$ before any earlier exercise.

The bad-event and incentive estimates can be checked on the finite list of trials despite their random physical dates. On an all-safe shadow an honest player's trial actions are fresh draws from its prescribed marginal at that fixed site. Their scores are centered conditional on all previous history, uniformly bounded by $2Mp$, with sum of conditional variances at most $4M^2Th$. This is valid if another player controls travel or stops according to past labels: contingent on the earlier public history, the next decision at the target still has fresh simultaneous draws. Complete the hypothetical list after stopping if needed. The martingale maximal inequality bounds an honest actor's probability of any false alarm by $4M^2Th/\xi^2$. Sum over actors and charge the effect of a wrong alarm by the payoff range times that probability.

At travel, choosing another safe action has no terminal excess since the same pending site and price are reached. At a rival's actual trial, a safe action's expected excess over its present price, using the next nominal price on survival, is exactly its score. On its own trial, choosing safe has excess at most $p\,O(Mh)$ over the intended mixture, since the designated cash earns $s_i^*$ and the next price differs from that by $O(Mh)$. A first actual cash anywhere, with any label, earns at most $s_i^*+O(Mh)$ since a rival hazard is at most $h$, and the solo bound holds against the same actual rival safe policy at every state. Charge this excess once. Telescoping to first exit, alarm or endpoint gives a total excess bounded by $\xi+O(Mh+MTh)$, plus wrong-alarm and punishment errors. The final safe score can overshoot the running threshold by at most $2Mh$, even when the last date absorbs; $\sum p\le T$ bounds all skipped own offers. Travel changes, alternative safe actions at trials, and subsequent exercise in one unilateral behavioral deviation are all covered by these conditional comparisons.

If at least two owners have infinite total rate, survival to the endpoint without alarm is arbitrarily unlikely under honesty or any one deviation as $T\to\infty$. The sum of rival log survival losses in each cell is at least its rival assigned mass and hence at least $e^{-h}$ times its integrated rival rates. Every next physical target is reached on the all-safe shadow under the deviator's safe policy, so suppressing its own offers cannot increase the bound obtained by multiplying rival survivals. Arbitrary actual continuation can replace the endpoint on this small event. If only $j$ has infinite total rate, append travel to an actual site/action attaining $s_j^*$ and there prescribe its certain exercise. On public refusal bridge safely to $o$ and punish $j$. An earlier or later deviating cash by $j$ against the safe rivals earns at most $s_j^*$, and a refusal followed by punishment is capped by $m_j$ plus tolerance, with $m_j\le s_j^*$. The nominal endpoint is at least $s_j^*$. For honesty and every other deviator the endpoint has vanishing reach as $T\to\infty$.

For a required tolerance, fix $T$ for the tail, then $\xi,h$ and the punishment accuracy. With these fixed the conditional expected total number of physical prefix dates before exit, replacement, or the start of punishment is bounded by a finite constant $B$ under honesty and every unilateral deviation, counting the terminal offer and bridges. These dates have bounded flows, so replacing them by terminal evaluation costs $O(MB/N)$ in the $N$-stage average. If a punishment starts late, the probability that the remaining horizon is below its fixed uniform threshold $N_1$ is at most $B/(N-N_1)$ for $N>N_1$, counting only paths that reach that time before the prefix ends. On the other paths the uniform punishment bound applies conditional on the public history at the anchor. The arbitrary endpoint was already charged on its small reach event. Taking one sufficiently large threshold proves both the honest payoff and the unilateral regret inequalities with target $W(0)$. The other branches give their stated targets.

Finally repeat the argument with each possible public initial state as anchor. The initial observation selects the appropriate profile, and the largest of the finitely many thresholds works from every start. Absorbing initial states have their permanent values. This proves the theorem on paper. The argument uses universal communication under safe play both in the occupation estimates and to visit the designated exercise and punishment sites under deviations. It establishes a class of games satisfying Formal Conjectures #7957; games with more general transitions remain open.
