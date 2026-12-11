# A fixed guardian and a patient average with zero-sum minimax gap one

Consider a repeated game with one public state. Each of two residual players chooses a bit at every date. A third player, the guardian, chooses a bit $b$ and always receives zero. The residual players' stage payoffs are $b$ and $1-b$. All actions are simultaneous and public. A deterministic strategy of the guardian is specified below. For a free ultrafilter $U$ on positive dates, evaluate a profile by the $U$-limit of its expected Cesàro payoffs. The associated positive linear evaluation agrees with ordinary limits, and deleting any fixed number of initial stages leaves it unchanged.

**Theorem.** Some fixed deterministic guardian strategy and some single free $U$ give the residual zero-sum game lower value zero and upper value one. Every behavioral profile has regret at least $1/2$ for one of the two residual players.

**Universal choice of guardian.** Write $X=(\{0,1\}^2)^{\mathbb N}$ for the compact space of paired residual action streams. Enumerate all rational tables $C_j:X\to[0,1]$ depending only on a finite prefix, repeating each infinitely often. If the $j$-th table has depth $k_j$, pad after the previous endpoint until date $s_j\geq k_j$. In a following block of length $L_j$, the guardian outputs exactly $L_j C_j(x)$ ones. Choose $L_j$ divisible by every table denominator, large enough that $s_j/(s_j+L_j)\leq1/j$, and use a deterministic order. The guardian can read the required residual prefix before its first move in the block. At $T_j=s_j+L_j$, for every $x$, the physical average $A_{T_j}(x)$ differs from $C_j(x)$ by at most $1/j$.

The guardian's output is a deterministic function of residual public history. Every residual prefix therefore has exactly one guardian-compatible physical lift. A behavioral strategy in either model induces a strategy in the other with the same residual law against every opponent. Values on incompatible histories can be assigned arbitrarily. In particular, introducing the guardian supplies no external public randomization.

**Singular laws.** Enumerate all residual row and column behavioral strategies as $(\sigma_\alpha,\tau_\alpha)_{\alpha<\mathfrak c}$, where $\mathfrak c=2^{\aleph_0}$ is taken as its initial ordinal. A strategy on countably many finite histories is specified by countably many probabilities, so this bound suffices. A fixed word for either player means a pure strategy following its successive bits independently of history.

For each ordinal $\alpha$, choose a column word $y_\alpha$ outside the set of atoms of the column marginals of all previously defined winning laws $\nu_\beta$, $\beta<\alpha$. Set $\mu_\alpha=\mathop{\rm Law}(\sigma_\alpha,y_\alpha)$. The vertical slice specified by $y_\alpha$ has full $\mu_\alpha$-mass and zero mass under each earlier $\nu_\beta$. Next choose a row word $x_\alpha$ outside the atoms of the row marginals of all losing laws $\mu_\beta$, $\beta\leq\alpha$, and set $\nu_\alpha=\mathop{\rm Law}(x_\alpha,\tau_\alpha)$. Its horizontal slice separates it from each of those losing laws. Each excluded set has cardinality at most $\max(\aleph_0,|\alpha|)<\mathfrak c$, since a probability measure has at most countably many atoms. Consequently $\mu_\beta\perp\nu_\alpha$ for every pair. This argument also works when the continuum is a singular cardinal.

**One evaluation for all responses.** For each losing law $\mu$ and rational $e>0$, require $\int A_N\,d\mu<e$. For each winning law $\nu$ require $\int A_N\,d\nu>1-e$. Any finite collection of these requirements holds at arbitrarily large common $N=T_j$. Indeed, finite sums of selected losing and winning laws are mutually singular. To see this, intersect the full-measure separating sets for each selected losing law over the finitely many winning laws, then take their union over the losing laws. By regularity on the compact zero-dimensional metric space $X$, take disjoint compact subsets capturing all but arbitrarily small mass of the two sums, and separate the compact subsets by a clopen cylinder union. Its indicator is a table with integrals as close to zero on all selected losing laws, and to one on all selected winning laws, as desired. A missing family can be handled by a constant table. Take a sufficiently late occurrence of the table in the guardian's enumeration.

The date sets and all cofinite sets have the finite intersection property. Extend their filter to a free ultrafilter $U$. Then $u(\sigma_\alpha,y_\alpha)=0$ and $u(x_\alpha,\tau_\alpha)=1$ for all $\alpha$, where $u=\lim_U \int A_N\,d\mathop{\rm Law}$. Against any row strategy the column can hold the row to zero. Against any column strategy the row can attain one. At a profile with row payoff $p$, the row can gain $1-p$ and the column can gain $p$. This proves the theorem. A single profile satisfying the ordinary large-horizon inequalities for all deviations with error below $1/2$ would satisfy them under this same ultrafilter, which is impossible for this frozen guardian.

**Scope.** The ultrafilter is chosen after the guardian and the families of laws. All unilateral responses and all profiles then face this same evaluation. The example does not exclude choosing a favorable evaluation, choosing a structured guardian, or solving the physical game directly. Indeed, the endpoints testing the identically zero table support another free ultrafilter under which all profiles yield the same payoff. The unfrozen game has exact stationary equilibria. The construction takes ultralimits of expected averages. Treating these as expectations of an ordinary Borel path payoff would invalidate the argument. Martin's Blackwell determinacy for Borel zero-sum games therefore does not imply an arbitrary-patient-evaluation theorem here.

## Two related representation results

1. **An arbitrary Borel payoff in expectation.** Let $f:X\to[0,1]^2$ be bounded Borel. Give the guardian two output bits, enumerate pairs of rational tables, and apply the same dominant-block construction to both coordinates. For any finite list of probability measures on $X$, approximate both coordinates of $f$ in $L^1$ for the sum of the measures by a pair of rational cylinder tables. Density follows by approximating bounded Borel functions by simple functions, approximating their sets by clopen sets in measure using regularity, and truncating to the unit interval. Repeating the finite-intersection argument gives a single free $U_f$ such that $\lim_{U_f}\int A_{i,N}\,dP=\int f_i\,dP$ for every Borel probability $P$ and both players. This identifies every behavioral profile and unilateral deviation. It applies at every fixed residual prefix by prefixing its continuation law and using the $O(|h|/N)$ error of deleting the initial dates.

2. **An arbitrary Borel payoff by a shift-invariant physical occupation selector.** In another one-state game give the guardian three bits, two for rewards and one for a marker. Encode each residual letter by a digit in $\{0,1,2,3\}$, and the infinite word $x$ by the base-five fractional expansion $c(x)$ using these digits. This is a continuous injection, with continuous inverse on its compact image. At date $t$ the target marker is the prefix sum $c(x_{<t})$. Output successive floor differences of the cumulative target marker, which are bits. Rounding costs less than one in cumulative sum and the omitted base-five tail is summably small in $t$. Thus the marker's empirical average tends uniformly to $c(x)$. The two reward bits follow an exogenous calendar enumerating constant rational pairs in increasingly dominant blocks with exact within-block bit frequencies. Their empirical pair has every point of the square as a cluster point.

   For any physical play let $K$ be the nonempty compact cluster set of empirical joint-action occupations. It is unchanged on deleting finitely many dates and is a Borel function into the compact hyperspace. Indeed, hitting an open set is equivalent to visiting some member of a compact inner exhaustion of the open set infinitely often, with the forward implication obtained by taking a compact inner member whose interior contains the cluster point. Let $m(K)$ be the minimum marker frequency over $K$, which is continuous in $K$. Decode $m(K)$ to a residual word when it is in $c(X)$ and set the target to $f$ of that word, with an arbitrary fixed default reward pair otherwise. Select an occupation in $K$ minimizing the distance of its reward vector to that target, breaking ties lexicographically. The minimum-distance selection is Borel. On the compact parameter spaces of compact sets and target pairs the minimum distance is continuous. The graph of the compact argmin is closed, and successive coordinate minima are Borel by the compact-section projection theorem. The choice depends only on $K$, so it is a common shift-invariant Borel occupation selector on all physical paths. On every guardian-compatible path every cluster point has marker frequency $c(x)$. Moreover the reward projection of $K$ is the full square by compactness and the calendar property. The chosen reward pair on that path is exactly $f(x)$. Thus arbitrary simultaneous two-player Borel games arise after freezing one guardian and allowing the selector to depend on the payoff pair.

   A prescribed selector is a narrower target. If $f$ is Baire class one, a guardian tailored to $f$ can realize it for **every** selector. Indeed, write $f$ as a pointwise limit of continuous maps into the square, uniformly approximate the $j$-th continuous map by a finite-prefix table within $1/j$, and at date $t$ use the highest indexed table through $j\le t$ whose entire initial sequence of tables has its required prefixes available. Use zero until the first table is available. The index tends to infinity. Cumulatively round each coordinate as for the marker. On each path the table values tend to $f(x)$, hence the empirical payoff pair tends to $f(x)$. For deterministic guardians this is the exact regularity of pathwise convergence. Every finite-date average is a continuous cylinder function, so its pointwise limit is Baire class one.

The published two-player shift-invariance theorem assumes the residual game itself has finite states and shift-invariant payoff functions. Freezing a history-dependent guardian can make the resulting payoff depend on the first residual action. Regularity results give positive existence with extra hypotheses including history-independent minmax values. The examples above allow arbitrary general-sum Borel payoffs in the residual game, hence imposing a physical tail condition alone supplies neither hypothesis. [Flesch and Solan](https://doi.org/10.1016/j.matpur.2023.09.002) · [Ashkenazi-Golan, Flesch, Predtetchinski and Solan](https://doi.org/10.1007/s11856-024-2679-9) · [Related campaign transfer](borel-occupation-transfer.md)

## When erasing a prefix does preserve the residual game

Here is a sufficient condition for applying the two-player theorem of Flesch and Solan to a deterministic guardian. Assume the physical transition kernel after its prescription is a time-homogeneous function of the physical state and the two residual actions. Suppose also that on every residual state-action path, the aligned guardian action streams obtained from the entire path and after deleting its first stage differ on a set of dates of asymptotic density zero. For a common Borel selector depending only on the compact cluster set of empirical joint occupations, the residual path payoff is then Borel and shift-invariant. Indeed, the two empirical occupation vectors differ in total variation by at most the proportion of mismatched dates plus the cost of the one-date shift. They have identical cluster sets, giving equal selected payoffs. The residual transition is a genuine finite-state stochastic game, and the guardian's deterministic output supplies no additional information. The two residual players consequently have an approximate Nash equilibrium for their general-sum Borel objectives. If guardian payoffs are pinned by the security and projection conditions of the [campaign transfer](borel-occupation-transfer.md), that argument then gives the uniform physical conclusion under its hypotheses.

In particular a guardian can depend on an unbounded window. At date $t$, apply a fixed rule for words of length $k$ to the last $k=\min(t-1,\lfloor\sqrt t\rfloor)$ completed residual state-action records, allowing a dependence also on the current state. The two aligned windows coincide except when $k$ changes, on $O(\sqrt N)$ dates up to $N$. The transition hypothesis holds, for instance, if the guardian only changes stage rewards. If changing its action can change subsequent absorption, a discrepancy in even one prescribed transition can affect all later rewards.

## An obstruction for every positive-security Big Match guardian

Use the ordinary Big Match. At the live state row can quit for one against $L$ and zero against $R$, paid now and forever. Continuing pays zero against $L$ and one against $R$. Let row be the fixed guardian and suppose $\liminf_N\gamma_N(\sigma,w)\ge c>0$ against every pure column calendar $w$. The uniform security requirement is stronger. For a live public history $h$ let $q(h)$ be the guardian's conditional quitting probability. A behavioral strategy specifies this also off path. Only positive-probability live histories will enter the proof.

**Proposition.** There is one pure calendar and a single infinite live path of positive probability along which every finite list of transition hazards misses the true hazard on a set of positive lower density. Even the limiting expected payoffs of continuing with either of the two pure calendars $L^\infty$ and $RL^\infty$ cannot both be described by finitely many continuation types along that path.

**Proof.** Recursively prescribe $R$ on the continued word when $q_t>0$, and $L$ otherwise, where $q_t$ is evaluated before date $t$. If absorption occurs it pays zero, so the calendar's expected average is

$$
\gamma_N=\frac1N\sum_{t=1}^N S_t{\bf1}_{q_t>0},\qquad
S_t=\prod_{k=1}^t(1-q_k).
$$

Write $S_\infty=\lim_t S_t$. Security and Cesàro convergence give $S_\infty\ge c$. In particular every continued prefix is reached with positive probability. The positive product implies $\sum_tq_t<\infty$ by $1-z\le e^{-z}$. Replacing $S_t$ by $S_\infty$ in the displayed average costs $o(1)$, so the dates with positive hazards have lower density at least $c/S_\infty$. Since $q_t\to0$, every finite set of hazard values misses all sufficiently late positive hazards. The live path has probability $S_\infty$.

For any live history $h$ and eventually constant word $w$, let $V_h(w)$ be the ordinary limiting expected average from $h$ against $w$. This limit exists because each realized stage-payoff sequence is eventually constant, whether the guardian quits or continues forever. Let $h_t$ be the live prefix after date $t$. Switching the calendar after the first $t$ dates to $L^\infty$ gives no past winning absorption and has limiting root payoff $S_tV_{h_t}(L^\infty)$. Thus $V_{h_t}(L^\infty)\ge c/S_t\ge c$. On every positive-hazard date,

$$
V_{h_{t-1}}(RL^\infty)=(1-q_t)V_{h_t}(L^\infty).
$$

If both continuation probes take values in fixed finite lists at the two indicated histories, then $q_t$ belongs to a fixed finite set of ratios $1-a/b$ with $b\ge c$. All sufficiently late positive hazards lie outside that set. Therefore each such date has an exception at either $h_{t-1}$ or $h_t$. For any proposed finite lists for the two probes, the histories missing at least one listing have lower density at least $c/(2S_\infty)$.

A time-homogeneous finite residual game with a publicly known current type and a shift-invariant payoff gives a fixed continuation value for each type and fixed continuation action word. The proposition therefore obstructs any exact finite-type representation that preserves the two continuation probes at reached physical histories, even if it asks only for exact representation outside dates of density zero. Introducing additional hidden public-history-dependent distributions on types loses the fully observed finite-state hypothesis unless an equivalent observable representation is proved. Approximation by finite-valued payoff labels alone is weaker than exact representation and is not ruled out by the two-probe argument.

For a finite-menu approximation that actually prescribes publicly known Big Match hazards, there is a uniform error bound in the other direction. The same calendar applied to the replacement guardian bounds its expected average by $1/(Nq_*)$, where $q_*>0$ is its least positive hazard. Indeed $\sum S_t{\bf1}_{q_t>0}\le q_*^{-1}\sum S_{t-1}q_t\le1/q_*$. If every hazard is zero, use $L^\infty$. The original guardian secures at least $c$ in the limit against this very calendar. Thus no such replacement can approximate its root payoffs against all pure calendars to limiting error strictly below $c$. This covers finite menus with arbitrary public-history-dependent selection. It gives no impossibility for a transfer that strategically redesigns all three players.

The argument uses the security guarantee alone and hence applies to any adaptive public punishment achieving positive security in this normalization. The underlying finite game already has its uniform zero-sum value. [Original Big Match](https://doi.org/10.1214/aoms/1177698513) · [Existing finite-controller result and limited-memory references](big-match-controllers.md)

### A quantitative obstruction from the root, even after finite-state augmentation

The obstruction persists if a replacement may change the physical transitions and needs to match only root payoffs against pure calendars. Let $\lambda$ be the fair Bernoulli law of column words. For $\lambda$-almost every word $w$, its $R$ frequency converges to $1/2$. Conditional on this word, the realized Cesàro payoff converges on every row path, either to the terminal reward or to $1/2$ on infinite survival. Let $F(w)$ be its expectation over the guardian. Thus $F$ agrees with the limiting expected average on that set, and with every common empirical-occupation payoff selector and every patient ultralimit there. An arbitrary Borel extension to the null exceptional set suffices.

Let an alternative process have finitely many states, any initial distribution, and a time-homogeneous stochastic transition matrix $P_a$ for each input letter $a\in\{L,R\}$. Give the resulting state-action path any shift-invariant Borel payoff $H$ with values in $[0,1]$. Put $G(w)=\mathbb E[H\mid\text{the input calendar is }w]$, integrating the transducer's randomness at that fixed input. This definition allows stochastic dynamics and arbitrary dependence of $H$ on the full path.

**Theorem.** If the guardian secures $c>0$ against every pure calendar in limiting lower expected average, then

$$
\|F-G\|_{L^\infty(\lambda)}\ \ge\ c/4 .
$$

**Proof.** For a finite word $h$ let $A_h$ be the probability that row has already quit and won, and $S_h$ the probability of still being live after $h$. Write $\overline F(h)$ for the mean of $F$ on the fair cylinder specifying $h$. Fair future columns make the expected remaining payoff $1/2$ from every live history. Indeed, a first future quit wins with conditional probability $1/2$ on its date, and every continuing live date similarly contributes the fair mean for its current action. Equivalently an induction gives expected average exactly $1/2$ for each future horizon from that live history. Dominated convergence gives

$$
\overline F(h)=A_h+S_h/2.
$$

On appending $n$ letters $L$ the additional absorption mass $D_n$ is entirely winning. Hence $\overline F(hL^n)-\overline F(h)=D_n/2$. Against the deterministic calendar $hL^\infty$, the limiting expected payoff is $A_h+\lim_nD_n$. Security gives $\lim_nD_n\ge c-A_h$.

For the replacement process let $\pi_h$ be its state distribution after the input prefix $h$ and $v(z)$ its mean shift-invariant payoff under fresh fair inputs starting at $z$. Prefix invariance and the Markov property give $\overline G(h)=\pi_hv$ and $v=((P_L+P_R)/2)v$. On every closed irreducible class of the fair finite-state chain, $v$ is constant by the maximum principle. Each such class is closed under both $P_L$ and $P_R$. If $t(h)$ is the $\pi_h$-mass outside those classes, then for all $n$,

$$
|\overline G(hL^n)-\overline G(h)|\le t(h).
$$

To find a prefix where the estimates conflict, explore with independent input letters having probability $p\in(0,1)$ of $L$. The exploration transition matrix has the same directed graph as the fair chain. The probability of remaining outside its closed classes tends to zero. Thus for large enough deterministic $T$, $\mathbb E_p t(W_{\le T})\le p$. Also $\mathbb E_p A_{W_{\le T}}\le p$ since the chance of $L$ conditional on a current first-quit decision is $p$. Some length-$T$ word $h$ therefore satisfies $A_h+t(h)\le 2p$. Its fair cylinder and all its finite all-$L$ extensions have positive fair probability, however small.

Let $e=\|F-G\|_{L^\infty(\lambda)}$. Conditional mean differences are at most $e$ on each such cylinder. Combining the estimates and taking $n\to\infty$ gives

$$
(c-A_h)/2\le 2e+t(h),\qquad e\ge (c-4p)/4.
$$

Take $p\downarrow0$. This proves the bound. For a transducer with just one state the same conclusion follows directly from fair ergodicity and the two means $\overline F(\varnothing)=1/2$ and $\overline F(L^n)=1-S_{L^n}/2$. Indeed, essential shift invariance of $F$ itself would make all cylinder means equal. At a live prefix $h$ the means of its $L$ and $R$ child cylinders differ by $S_hq(h)$, so exact invariance would force zero quitting hazard at every reachable history.

The inequality before choosing the prefix also identifies a necessary property of a countable-state extension. Let $C$ be the union of disjoint state sets each closed under both letters and having constant fair continuation value $v$ within that set. Put $t(h)=\pi_h(C^c)$. The estimate for $\overline G(hL^n)-\overline G(h)$ and therefore $c-A_h\le4e+2t(h)$ still hold. For every date $T$ and every $p\in(0,1)$ this forces

$$
\mathbb P_p(Z_T\notin C)\ge (c-p-4e)/2 .
$$

In particular taking $C$ to be the closed recurrent classes of a countable fair Markov chain is valid, since every bounded harmonic function is constant on each irreducible recurrent class. Any representation accurate to $e<c/4$ must retain positive mass outside these classes for arbitrarily long rare-$L$ exploration.

### Sharpness

For each $0<c<1/2$, the infimum of the approximation error over all uniformly $c$-secure row strategies and all finite transducers is exactly $c/4$. A single-state process with a constant payoff suffices to approach this infimum. The endpoint $c=1/2$ is impossible even for pointwise liminf security against every pure calendar. It would imply $F\ge1/2$ almost surely and $\mathbb E F=1/2$, hence $F=1/2$ almost surely. The child-cylinder calculation above would then force row never to quit, losing against $L^\infty$.

To construct row, track the unconditional winning, losing, and surviving masses $A_t,Z_t,S_t$ after each prefix of the counterfactual live word, with $S_0=1$. Put $M_t=A_t+S_t/2$. Choose $\delta>0$ small and $0<\beta<1$ even smaller as specified below. While $A_{t-1}<c$, set $D_{t-1}=M_{t-1}-(1/2-\delta)$ and prescribe quitting probability $q_t=2\beta D_{t-1}/S_{t-1}$. Once $A_t\ge c$, never quit again.

The first-quit mass on an active date is $\alpha_t=2\beta D_{t-1}$. It adds to $A$ against $L$ and to $Z$ against $R$, reducing $S$ by the same amount. Therefore $D_0=\delta$, and $D$ is multiplied by $1+\beta$ on $L$ and by $1-\beta$ on $R$. In particular $M>1/2-\delta$. Since $M=1/2+(A-Z)/2$, every active date starts with $Z<A+2\delta$ and $S>1-2c-2\delta>0$. Also $D\le1/2+\delta<1$. Choose $\beta$ so $2\beta<1-2c-2\delta$. Induction now gives $0<q_t<1$. The final increase of $A$ overshoots $c$ by at most $2\beta$. Hence throughout play

$$
1/2-\delta\ \le\ M_t\ \le\ 1/2+(c+2\beta)/2 .
$$

For any calendar with limiting $R$ frequency $1/2$, the conditional large-horizon payoff is $A_\infty+S_\infty/2=\lim_t M_t$. The midpoint constant of the displayed interval therefore gives approximation error at most $c/4+\delta/2+\beta/2$ under the fair calendar law.

It remains to verify uniform security against potentially very unbalanced calendars. At every prefix of length $n$ consisting entirely of active dates, the multiplicative identity and $D_n\le1$ give

$$
\#R_n\ge r_\beta n-C,\qquad
r_\beta=\frac{\log(1+\beta)}{\log(1+\beta)-\log(1-\beta)},\qquad
C=\frac{\log(1/\delta)}{\log(1+\beta)-\log(1-\beta)} .
$$

Here $r_\beta<1/2$ and $r_\beta\to1/2$ as $\beta\downarrow0$. First choose $\delta$ with $c+\delta<1/2$, and then $\beta$ small enough that $r_\beta-\delta\ge c$ and the earlier feasibility bound holds. On the active prefix the expected reward on date $t$ is $A_t+S_t{\bf 1}_{R_t}$. Because every partial sum of $\mathbf1_{R_t}-r_\beta$ is at least $-C$, summation by parts with the nonincreasing weights $S_t$ bounds the weighted partial sums below by $-C$. Also

$$
A_t+r_\beta S_t=M_t-(1/2-r_\beta)S_t\ge r_\beta-\delta\ge c .
$$

Thus the expected cumulative reward on every active prefix of length $n$ is at least $nc-C$. Every subsequent date has expected reward at least $A_t\ge c$. This proves $\gamma_N\ge c-C/N$ at every horizon, uniformly over calendars. A behavioral column against this row generates a random input calendar by drawing its private random choices on the counterfactual live path. Only that path matters before absorption, so the same estimate holds for every behavioral column. Let $\delta,\beta\downarrow0$ through feasible choices. The preceding lower bound now proves sharpness. If uniform $c$-security is required to give the literal inequality $\gamma_N\ge c$ eventually, run the construction at $c+\xi<1/2$ and take $\xi\downarrow0$ in the infimum.

Only pure input calendars and the root were used for the lower bound. Additional publicly available signals could change the strategic problem for behavioral responses, but even their use inside such a finite transducer cannot repair its payoffs on pure calendars. The three-player reduction can give a residual player the same payoff as row and a dummy action. Its role is to test a proposed general representation of secure guardians. This example does not show a failure of the separate hypothesis that protected floors pin their payoff projection. A joint strategic redesign remains open for the main problem.

**Verification.** The filter arguments use choice, including ultrafilter extension. Independent reviewers reconstructed the zero-sum gap, the Borel expectation representation, the marker construction, the two-probe Big Match result and the finite-state root bound. The finite-state reviewer supplied the sharpness construction. Its feasibility, uniform security and approximation bound were independently rederived. These are paper proofs.
