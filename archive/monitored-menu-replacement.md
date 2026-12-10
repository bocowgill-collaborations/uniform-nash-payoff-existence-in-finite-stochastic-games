# Actual successor laws and monitored replacement at a timeout minimum

These arguments use the actual finite minmax-cutoff menus of the [replacement theorem](timeout-replacement.md). The [vector comparison](vector-payoff-selection.md) gives a second, complementary method when usable pair trials and actual cap-covering reserves are available.

## What a genuine minimum says about actual successors

For a sequence of finite prefixes at the genuine minimum $q_s$ with vanishing root regret, take any sequence of public stopping lines. Include the original terminal histories in these lines if they can occur sooner. At a stopping-line history $h$, write $U_n(h),D_n(h),R_n(h)$ for the honest payoff, best-response ceiling, and honest timeout of its original suffix from the actual state $y(h)$. All vectors remain uniformly bounded. For each player
$$
        \mathbb E_\sigma[D_{n,i}(h)-U_{n,i}(h)]
                  \le \operatorname{Regret}_{n,i}.
$$
A deviator can follow the original strategy up to the line and optimize at each subsequent public history. Thus every subsequential weak limit of the honest law of $(y(h),U_n(h),R_n(h))$ is supported on actual menus. To see this directly, uniform boundedness implies that any sequence of suffix summaries at distance bounded away from those menus has regret bounded away from zero, by compactness and finiteness of the state set.

More strongly, the limit is supported on actual **minimum-timeout fibers at the suffix payoff**. For fixed $a>0$, the points $(y,u,r)$ that have an actual same-payoff child at $y$ with timeout at most $r-a$ form a compact set. If that set has positive limiting probability, cover it by finitely many open neighborhoods of radius $\eta$ centered on such points and choose the associated realizable lower-timeout child for each neighborhood. Replace the suffix on every history mapped into their union. The replacements are uniformly within $2\eta$ of the old honest suffix payoffs and have ceilings at most $2\eta$ above the old ceilings, using finite realizations with error at most $\eta$. The latter statement holds at off-path stopping histories as well, by the range of their old observed suffix payoff and $D_n(h)\ge U_n(h)$. Conditioning on the first stopping-line history reached then bounds the increase of the root deviation ceiling by $2\eta$. When $\eta\ll a$, timeout falls by at least $a/2$ on a set with honest mass uniformly bounded below. The Portmanteau lower bound for the open cover gives this bound for fixed $\eta$ and all large $n$. Diagonalize as $\eta\downarrow0$ to contradict $q_s$. Apply this to positive rational $a$.

For a common component $D$ with selected $(w^*,q_*)$, a stopping line contained in $D$ with honest probability tending to one has suffix law converging to $(w^*,q_*)$ in honest probability. Indeed every limiting timeout on this line is at least $q_*$, and its mean is $q_*$, so the line lies on the minimizing fiber almost surely. Expectation of honest payoff is $w^*$. Lexicographic minimality then forces equality of the first coordinate almost surely and successively all the others.

Now stop at the first departure from $D$ or the original cutoff inside $D$, whichever comes first. Retain the departure versus inside-cutoff indicator in the stopping-line law. If along a subsequence the inside-cutoff probability has a strictly positive limit $p$, condition the limiting suffix law on departure. Its actual-child mean $(V,R)$ satisfies
$$
    V=\frac{w^*-p\,\mathbb E[m(y)\mid\text{inside cutoff}]}{1-p}\ge w^*,
    \qquad R=\frac{q_*-p}{1-p}<q_*.
$$
The inequalities follow from $m(y)\le w^*$ inside $D$, and $0<p\le q_*<1$. In a one-live-state absorbing game this gives $p=q_*$ and $R=0$. Carathéodory gives a finite representation of the same point using the actual menu support of the limiting law. These weights are honest first-departure frequencies. A separate construction is needed to implement them with playerwise incentive bounds. For multiple live states the probability $p$ may also tend to zero when most live cutoffs occur after departure.

**Failure of a direct realization inference.** With one live state, two players, minmax and live payoff $(0,0)$, let $CC$ stay, $QC,CQ$ absorb at $(-1,2),(2,-1)$, and $QQ$ at $(3,3)$. Choosing $C$ guarantees 0 and the rival's $C$ caps at 0. A one-stage original prefix at minmax with each quitting with probability $1/2$ is exact Nash since against quit probability $p$, $C$ pays $2p$ and $Q$ pays $-1+4p$. The conditional actual exit payoff is $(4/3,4/3)$ with timeout zero. Yet the only surely staying baseline is $CC$; no clean physical pair exists since either novelty already ends the trial, and every clean singleton pays its initiator $-1$, below the common required caps. Thus the conditional average cannot be substituted for a catalogue of the earlier type. Immediate $QQ$ is itself an exact equilibrium, so the displayed positive-timeout prefix is nonminimal.

## Projecting the actual replacement bonus onto individual actions

The same game can contain a fixed-parent replacement with significant raw incentive effects. The following criterion controls these effects when the original prefix is sufficiently diffuse in a specific sense. It works with unrestricted behavioral strategies throughout.

Take an original finite prefix with root values $U,B$ and timeout $q$. At any marked live cutoff $h$, prescribe a genuine finite child, with honest payoff $u_i(h)$, timeout $r(h)$, and best-response payoff at most $u_i(h)+e$. At unmarked cutoffs keep the original minmax. Equivalently the replacements may be specified by limiting actual menu values and realized uniformly within $e$. In the latter formulation set $d_i(h)=v_i(h)-m_i(y(h))\ge0$ at a replaced cutoff and $d_i(h)=0$ at other terminal histories, including true absorbers. Use this nonnegative formulation. Let $H'$ denote the immediate public successor, and fix the following arrays at every original history, reached or unreached:
$$
 \begin{split}
 B_i(h)&=\text{original suffix best-response ceiling},\\
 Z_i(h)&=\mathbb E_\sigma[d_i(H_{\rm terminal})\mid h],
 \qquad X_i(h)=B_i(h)+Z_i(h),\\
 s_i(h,a_i)&=\mathbb E[Z_i(H')\mid h,a_i]-Z_i(h).
 \end{split}
$$
On zero-probability histories the expectations are defined by the prescribed original policies from that history. All expectations conditional on $a_i$ use the independent prescribed rival actions and the true state law. $Z_i$ is a nonnegative martingale under original honest play. Define
$$
              J_i=\mathbb E_\sigma\sum_{h\ {\rm traversed}} s_i(h,A_i)^2 .
$$
Each player publicly accumulates their own scores $s_i(h,A_i)$ while the parent runs. After the first move making any score exceed a threshold $\kappa>0$, stop at the actual successor and pay its minmax, or its true payoff if it is terminal. Otherwise use the selected child at the original cutoff.

**Incentive bound.** Fix a unilateral behavioral deviation of player $i$, with arbitrary dependence on the history. At a stage where player $i$'s own score does not trigger an alarm, conditional on the current public history and their chosen action, the expected next accounting value or alarm payoff is at most $X_i(h)+s_i(h,a_i)$, by the original Bellman inequality. Other players' alarms can only lower the next accounting value pointwise, since $B_i(H')\ge m_i(y(H'))$ at live successors and $Z_i\ge0$. At a stage where player $i$'s own score triggers an alarm, this fact is determined by their action and the preceding public history alone. Whatever the rivals do, the monitor cuts at the actual successor. Its conditional expected payoff is then at most $\mathbb E[B_i(H')\mid h,a_i]\le B_i(h)\le X_i(h)$. Charge zero for that step, discarding its overshoot. The sum of charged scores through the cut is at most $\kappa$ on every path, including when a different player alarms first. Iterated conditional expectation through the bounded original prefix gives the ceiling $X_i(\text{root})+\kappa+e$, with child approximation error incurred only once. This handles unused actions and large upward jumps.

**Honest bound.** Against the original profile the score sums are martingales, with terminal second moments $J_i$. By the maximal inequality and a union bound their alarm probability in a coupling to unmonitored play is at most $\sum_i J_i/\kappa^2$. Without the monitor the honest payoff differs from $U_i+Z_i(\text{root})$ by at most $e$; the actual honest payoff differs from this by an additional bounded payoff range times the alarm probability. Timeout is at most
$$
            q-\mathbb E_\sigma[\mathbf 1_{\{\mathrm{replaced}\}}(1-r(h))]
                 +e+\sum_i J_i/\kappa^2 .
$$
Thus a sequence of such replacements with vanishing original regret, $e\to0$, $\sum_iJ_i\to0$, and strictly positive limiting timeout saving gives fixed progress by taking $\kappa\downarrow0$ slowly. If the original prefixes minimize timeout, their payoff-changing replacements must fail at least one of these conditions.

**Exact full-support test.** Let a single live zero-flow state have player 1 moves $W,A$ and player 2 moves $W,R,G$. Any $G$ absorbs at $(1,0)$ and $(A,R)$ absorbs at $(0,0)$; other profiles stay. The actual minmax is zero because all rewards are nonnegative and player 2's $W$ caps player 1 at zero. Immediate $G$ gives the exact actual child $(1,0)$ with timeout zero. In an old prefix of $\lfloor\log(2)/t^2\rfloor$ stages play $A,R$ independently at rate $t$ and never $G$. Both old regrets are zero. Player 1 cannot choose $G$, and every leaf against player 2's old policy pays zero. Every reward to player 2 is zero, including after $G$. Original timeout tends to $1/2$. Bare replacement at the deadline by $G$ gives honest player 1 payoff tending to $1/2$, yet always $W$ is a supported deviation earning 1. For the monitored replacement, the score of player 2 is zero. Player 1's conditional competing absorption probabilities are $t$ and 0, so her score variance per reached stage is at most $t^3$; $J_1=O(t)$. The monitor attains payoff $(1/2,0)$ with timeout zero in the limit and unrestricted regret tending to zero. This verifies finite nonminimal-key progress even where unsupported-action flags alone offer no remedy.

## Remaining obligation

At a genuine positive minimum any family of actual replacements with a fixed honest saving must have total projected variance bounded away from zero along the minimizing prefixes to which it is applied. Otherwise a subsequence would satisfy the theorem with vanishing child error. In the general interior branch $q_*<1$, one concrete family always has a fixed saving: replace every live cutoff at state $y$ by the state's selected actual $(w(y),q_y)$. The nominal saving has limit inferior at least $q_*(1-q_*)$ from a selected state. Thus a genuine minimum must have positive projected variance for the specific continuation bonuses $w_i(y)-m_i(y)$. This comparison uses all actual selected child rewards, without matching them to minmax.

With one live state and date-dependent honest prescriptions that ignore earlier actions after every survival, this gives a sharper reduction. Let $\rho_t$ be the original honest absorption hazard at stage $t$ and $\rho_{t,i}(a_i)$ the hazard conditional on a supported own action. If all these conditional hazards are at most $\alpha$, the projected score is the difference $\rho_t-\rho_{t,i}(A_i)$ times the bounded continuation bonus and the honest probability of subsequent timeout. Its conditional variance is at most $C\alpha\rho_t$ for a constant $C$ depending only on the payoff range, because $0\le\rho_{t,i}\le\alpha$ and $\mathbb E[\rho_{t,i}]=\rho_t$. Multiplying by the probability of reaching $t$ and summing gives $J_i\le C\alpha(1-q)$. A minimizing sequence of such prefixes with maximal supported conditional hazard tending to zero therefore cannot have $q>0$ in the interior branch. The date-only premise matters because actions may otherwise change the public continuation even on survival.

Neither the vector-safe first-departure law nor the genuine-fiber constraint supplies the small projected variance. The next question is whether near Nash indifference on the positive-variance actions permits another construction. The original best-response Bellman losses give a starting identity. Write $L_i(h,a_i)=B_i(h)-\mathbb E[B_i(H')\mid h,a_i]\ge0$. Its cumulative honest expectation is at most root regret, by telescoping and nonnegative suffix regret. At a first-departure predecessor with honest hazard $\rho(h)>0$, normalize the expected local loss by $\rho(h)$. Under the honest law conditional on departure the average of this ratio is at most root regret divided by the departure probability. Thus a supported action contributing a fixed positive fraction of the hazard, with its own conditional departure probability bounded below, has small original Bellman loss on most of that part of the exit law. A bound converting these local near-ties into one enforceable vector is missing.

**A tighter drift score does not remove the asymptotic obstruction.** The exact $X_i$ drift is $s_i-L_i$, with $L_i$ the nonnegative original Bellman loss. One can use any score $S_i\ge s_i-L_i$ with honest conditional mean zero. The same monitor proof applies. A bounded such score is obtained by lifting $s_i-L_i$ to a floor chosen to give mean zero. But both centered scores satisfy
$$
      \mathbb E_\sigma[|S_i-s_i|\mid h]
          =2\mathbb E_\sigma[(s_i-S_i)_+\mid h]
          \le 2\mathbb E_\sigma[L_i\mid h].
$$
The cumulative honest expected $L_i$ equals the original regret on the full prefix, since $B_i$ agrees with the terminal payoff at every leaf. For uniformly bounded scores the total projected second moments can therefore differ by at most a constant times that regret. Even without a bound on $S_i$, the possible decrease in the second moment is at most $2\sup|s_i|$ times the total expected absolute difference, by $s_i^2-S_i^2\le 2s_i(s_i-S_i)$. Exact Bellman slack cannot turn a positive limiting projected variance into vanishing variance along a near-equilibrium sequence. Reducing it requires changing the original prefix or the child bonuses.

An independent reviewer reconstructed the genuine-fiber substitution, the first-departure comparison, the monitor's incentive bound, and the supported-action example. The stopping-line and monitored-replacement arguments are paper proofs. The scalar comparison for removing an alarm overshoot is checked in [Lean](VectorPayoffSelection.lean). This does not mechanize the martingale or the game.

The [action analysis follow-up](bonus-jump-actions.md) extracts actual tied action slices under the squared-score law, including rare actions. It states the exact one-actor feasibility test and distinguishes a true source minimum from the additional reduced maximal-interior conditions.
