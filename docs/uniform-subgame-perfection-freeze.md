# A unilateral pause with an endogenous release date

**Theorem (paper proof).** Start with any one-live-state game with permanent absorbing prizes satisfying the [unrestricted target](uniform-subgame-perfection.md#exact-target). Add a new action Freeze for one player $i$. It keeps play live with certainty against every rival tuple. If the entire reward vector on Freeze is constant, the enlarged game satisfies the same target.

There is a more general low-payoff case. Allow **all** the rewards on Freeze to depend arbitrarily on the rivals' actions. If adding Freeze leaves $i$'s limiting upper minmax unchanged, the base payoff vector itself still works. The base witnesses may have history-dependent cutoffs and oscillating honest averages at nonroot histories. The proof even permits several new unconditional pauses at once for this player under the unchanged-minmax hypothesis.

The construction spreads the date of return to the base profile over many scales. It uses only the realized public actions. A deviator can delay the return indefinitely. Conversely, a rival administering the pause can affect its duration, but against the prescribed player $i$ the remaining time at every history is bounded uniformly over that rival's conduct.

## The two minmax estimates

Let $B\ge1$ bound absolute rewards and prizes. For discount odds $z>0$ define the live upper minmax $w(z)$ by
$$
 (1+z)w(z)=\min_q\max_a \{z g_a(q)+(1-r_a(q))w(z)+R_a(q)\}.
$$
Here $q$ is an independent product of rivals, $a$ an action of $i$, $g_a$ its expected current reward, $r_a$ the probability of exit and $R_a$ the expected permanent receipt times the exit indicator. The normalized right side is a contraction. Its fixed point lies in $[-B,B]$ and is semialgebraic by real quantifier elimination, so it has a limit $m$ as $z\downarrow0$. Use this definition separately in the base and enlarged games. If the only added action pays $i$ the constant $c_i$, the enlarged value is $\max(c_i,w_{\rm base}(z))$. Indeed the added row is independent of $q$, and at a fixed point that row alone requires $w\ge c_i$. The equality follows by substitution and monotonicity of the base residual. This describes the two cases of the theorem.

We give the estimates for clarity. For any $0<d<1$ there is a finite $A_d$ such that against **any** opponents in the base game the best total for $n$ dates at any live history is at least
$$
 n(m_{\rm base}-d)-A_d . \tag{1}
$$
In the enlarged game a single prescription of the rivals, started afresh, caps $i$'s total at
$$
 n(m_{\rm aug}+d)+A_d . \tag{2}
$$
It also gives this estimate with a history-dependent additive constant at every later live history. Its public memory can be held fixed whenever $i$ uses a pause. During such dates the analysis may credit the constant $m_{\rm aug}$ in place of the actual reward on any chosen subset predictable before the rivals draw, including after a decision to stop the comparison and cash out that constant.

Here are details for both signs. In (2) take $w=w_{\rm aug}$, $m=m_{\rm aug}$ and a minimizing product at odds $z$. In (1) take $w=-w_{\rm base}$, $m=-m_{\rm base}$, negate the rewards and prizes, and choose a maximizing base action for the observed prescription of the rivals at each history. For the resulting signed data on each date in either case,
$$
 R-rw\le -z(g-w). \tag{3}
$$
The lower estimate uses knowledge of the opponents' strategy and never observes their current draws in advance. Fix a public balance $M\ge K$ starting at $K$, use $z=M^{-2}$ and write $u=g-m-d/2$ for the signed conditional mean excess on the chosen pure action. Use $M'=\max(K,M-u)$, including a bookkeeping update on exit, then keep the balance fixed after exit. In (2) on any pause instead set $M'=M$. Its conditional reward is at most $w$ by (3), so this also works with the specified replacement credit. On ordinary dates the update is computable from the realized action of $i$ and the prescribed product. Fix the minimizing product once for each balance.

Choose $K$ so that $|w-m|\le d/4$ and, with $D=2B+1$, $K>2D$ and $2D^2/K\le d/4$. On ordinary dates
$$
 \frac1{M'}-\frac1M\le zu+2D^2z/K,
 \qquad R-rm+\frac1{M'}-\frac1M\le (d/4)r .
$$
The last inequality also holds on pauses. After summation the expected excess of the permanent receipt over $m$, counted only on exits by any given date, is at most $1/K+d/4$. The reflection $e=(K-M+u)_+$ on ordinary dates requires $M\le K+D$ and $g>m+d/2$. Then $2Br\ge zd/4$ by (3), so $e\le C_K r$ with $C_K=8BD(K+D)^2/d$. Thus on every live date
$$
 g-m\le d/2+M-M'+C_Kr.
$$
Summing over live dates costs at most $nd/2+M_{\rm start}-K+C_K$. Counting permanent excess on each subsequent date by the preceding prefix estimate and taking $1/K\le d/4$ gives (1) and (2), with $A_d$ the larger of the two constants $C_K$ at a fresh start. At later starts add $M_{\rm start}-K$. This proof permits arbitrary adaptive actions and any horizon.

If the vector $c$ on Freeze is constant and $c_i>m_{\rm base}$, prescribe Freeze always and use (2) for the rivals. Player $i$ receives $c_i=m_{\rm aug}$ and every other player receives its constant coordinate regardless of its own actions. This proves the high case with the fixed live vector $c$.

In the unchanged-minmax case with singleton rival menus, prescribe the original witness at the projected history deleting every added pause. For a base witness of tolerance $q$, the honest total at each such history is eventually at least $n(m-d-q)-A_d$ by (1). The unique rivals give an upper bound $n(m+d)+A_d$ by (2). Thus the regret is at most $2d+q+2A_d/n$ and the original honest root payoffs are preserved. Below assume a rival has at least two actions.

## A delay whose release is diffuse under deviations

Now $m_{\rm aug}=m_{\rm base}=m$. Fix a base witness at tolerance $q>0$. At ordinary dates follow the witness on a projected base history $h$. A base action taken by $i$ advances that history with the actual actions and successor. Any added pause triggers a delay starting **next** date. Keep $h$ fixed through the trigger and delay, ignoring those observations in the base projection. On a live release resume at $h$. An exit always gives its actual prize. All rules apply also at histories of probability zero.

Number the delays $j=1,2,\ldots$. Choose positive $d_j<1/8$ with arbitrarily small sum. Write $A_j=A_{d_j}$, choose $H_j\ge1$ so that
$$
 H_j\ge (2A_{j+1}+2B)/d_{j+1},
$$
and fix $j$ for the next construction. Put $d=d_j$. Throughout the delay prescribe one specified pause for $i$. The rivals use the fresh cap (2) with a small modification. Count ordinary (nonpause) actions by $i$ in this delay, writing $k$ for the count before a date. The current cap product is $q_M$. If it is pure, mix one rival's prescribed action with a different action of that rival with probability $d/[4(k+1)^2]$. Otherwise use $q_M$ itself. The balance always uses the original cap rule and ignores the modification. The resulting product has a specified rival event of probability $0<p\le1/2$, for example a least positive marginal atom of a mixing rival. During consecutive pauses $k,M,p$ stay fixed. The modification on any ordinary move costs total variation at most $d/[4(k+1)^2]$. On pauses this is also an upper bound on the change of the reward law.

Partition delay ages into windows $[2^l,2^{l+1}-1]$, $l\ge0$, inclusive. For each $p$ choose $L\ge1$ with $p^L\le d^2$. Call a window eligible if its start is at least $H_j$ and its length is at least the $L$ determined at its start. A release is possible only at the end of an eligible window spent entirely on pauses. Release there if the specified event occurred on each of the first $L$ dates of the window. Also release there after $J$ such complete eligible windows since the last ordinary action or the start of the delay, where
$$
 (1-p^L)^J\le d/[4(k+1)^2].
$$
Use the least such $J$. An ordinary action resets this count and disqualifies the current window. While $k$ stays fixed, $M$ stays fixed and eligibility, once attained at a window start, persists. Against any one rival's deviation with $i$ obedient the number of dates until release from any current live delay history has a finite deterministic bound. This includes a history in a previously disqualified window.

Against a deviation by $i$, at any given window the probability of a release by the event test is at most $d^2$, conditionally on the window start. Indeed one can first sample the rival sequence for uninterrupted pauses. Cancellation by an ordinary action can only remove matches. Conditional on first reaching any $k$, the probability of a forced release without a match during that run is at most $d/[4(k+1)^2]$. Such a release requires that the first $J$ eligible complete windows in the hypothetical uninterrupted run all miss. Adaptive cancellations do not increase this probability. Summing over $k$ costs less than $d/2$. Thus for any horizon $n$ from delay entry, writing $T$ for the release age, infinite if there is no live release,
$$
 \Pr(dn<T\le n)\le d/2+(2+\log_2(1/d))d^2\le 2d. \tag{4}
$$
This uses the number of endpoints $2^{l+1}-1$ in that range. From an interior history the same bound with $3d$ holds for all sufficiently large remaining horizons, with $T$ now time from that history. The current window and the latest possible forced release for the current uninterrupted run have fixed finite endpoints. For large $n$ they lie before $dn$. Future fresh runs use the same summable estimates. Translating the interval by the current age only reduces the endpoint ratio.

## Comparison through a delay

Write $D(h,n)$ for the best **total** against the base rivals. Set $D(h,0)=0$. On live release by $n$ credit $D(h,n-T)$ for the rest of this comparison, on exit credit the actual permanent stream, and through the delay use the physical rewards. Under any deviation the expected total so obtained is at most
$$
 D(h,n)+(4+10B)d_j n+2A_j . \tag{5}
$$
For an interior delay history the same bound holds for large $n$ with $4+12B$ and an additional constant depending on that history.

To verify this, first credit $m$ per remaining date at a live release. The cap (2) bounds this total by $(m+d)n+A_j$ before perturbation, since the cap can be paused forever at that credit. The perturbation adds at most $3Bd n$. In detail, run a comparison with the unperturbed product on ordinary moves, retaining the modified law for the public samples on pauses. Such samples can affect later decisions arbitrarily, because the cap inequalities are conditional on the past and on $i$'s action and keep the balance fixed on pauses. Their one-date expected reward difference costs at most $2Bd/4$. On ordinary moves couple until the first mismatch, whose probability is at most $\sum_k d/[4(k+1)^2]<d/2$. Its cost is at most $2Bn$ times this probability. The slack in $3Bd n$ covers both costs. The comparison also applies inside a delay with the later-start constant of (2).

The correction on a live release is $D(h,n-T)-m(n-T)$. For $T\le dn$ this is at most $D(h,n)-mn+2Bdn$ by the bounded one-date difference of optimal totals. With no release the correction is zero, and $D(h,n)-mn\ge-dn-A_j$ by (1). Thus the contribution of early release is at most $D(h,n)-mn+2Bdn+dn+A_j$, even if the premium is negative. On later releases the correction is at most $2Bn$ times their probability. Apply (4), or its interior version, to obtain (5). In particular no convergence of $D(h,n)/n$ at this history was used.

## All histories and the fixed root payoff

At ordinary dates with a base action of $i$, the Bellman inequality for $D(h,n)$ uses the actual next projected history and remaining horizon. On an added pause, the trigger date and the change from $D(h,n)$ to $D(h,n-1)$ cost at most $2B$. Apply (5) for the subsequent delay, through the deadline or live release. These are conditional inequalities for every action. Sum them, equivalently by backward induction on the remaining horizon, retaining the base total as the account at each ordinary entry. A delay can be charged only once at its index. In $N$ dates the proportional costs sum to at most $(4+10B)N\sum_j d_j$. The first entered delay has a fixed additive cost at this starting history. Every later delay $j$ needs a preceding completed delay of length at least $H_{j-1}$, so $2A_j+2B\le d_j N$. From inside a delay first apply its interior estimate. The next index may also have a fixed additive cost because only the remainder of the current window was observed. Thus from any fixed history the upper bound for $i$ is
$$
 D(h,N)+(5+12B)N\sum_j d_j+O_{\rm history}(1)
$$
for all sufficiently large $N$. This includes deviations changing the exit date, refusing to release, or conditioning later play on any samples during a delay.

At an ordinary history honest play and all rival deviations face the original base comparison. From a delay history, against any rival deviation, $i$ follows the specified pause until release in bounded time. The same projected history $h$ is then used regardless of the rival's behavior. Comparing the remaining horizon with $N$ costs at most twice $B$ times this bound on duration in totals, by the bounded differences of both honest and optimal base totals. This also bounds the honest comparison for $i$. All these bounds apply to every feasible history. At original starts the honest payoff is exactly the base payoff at every horizon.

Choose $q$ and $\sum d_j$ so that $q+(5+12B)\sum_jd_j<\varepsilon$, then take the cutoffs large enough to absorb the vanishing terms. The original fixed base payoff vector works with the maximum cutoff over the finitely many starts. This proves the theorem.

## Several owners and two limits on preservation

One can add pauses for several players simultaneously. Require each owner's limiting upper minmax to be preserved in the game adding just that owner's pauses. During its delay use the prescribed pause of the owner and the cap using only original rival actions before the lottery perturbation. With two or more owners there is always a rival with an alternative action, possibly a new pause. Even then the perturbation estimate applies, since an ordinary-action mismatch is charged the entire remaining payoff range. During any other owner's delay a deviating rival can influence only a bounded prefix, provided the prescribed pause is a certain self-loop even against new rival actions. The same proof also works if simultaneous new actions keep the state fixed for every joint tuple but have arbitrary rewards. At ordinary dates use a deterministic priority for simultaneous triggers and count all delays in one list. From any starting history the first inherited delay and the immediately following delay cost at most history-dependent constants in addition to the proportional error. Under a unilateral deviation every subsequent delay belongs to the deviator. Thus the estimates above sum in the same way with $A_j$ maximized over owners.

**A varying rival reward in the high case.** Let a rival choose $L$ or $R$. The only base action $U$ exits for $(0,2)$ or $(1,1)$ respectively, also paid on the exit date. Give Freeze the respective flows $(1/2,0)$ and $(1/2,1)$. The base payoff is $(0,2)$ and the owner's floor rises from zero to $1/2$. An always-Freeze path cannot work to arbitrary accuracy. The rival guarantees one by playing $R$, even if the owner responds by exiting. Under an always-Freeze path the expected frequency of $R$ is therefore eventually at least $1-\varepsilon$. Some fixed date has probability of $R$ at least $1-2\varepsilon$. Following Freeze until that date and then using $U$ yields at least $1-2\varepsilon$ in the limit, against $1/2$ honestly. This refutes the two particular choices of preserving the base payoff or freezing forever. The [one-stopper theorem](uniform-subgame-perfection-one-stopper.md) covers this game.

**A changed successor in the low case.** In a two-state base game player $i$ has one ordinary action. At $s$ the rival chooses $C$ to stay or $A$ to move to $t$, both paying $(0,1)$ today. At $t$ the rival chooses common reward zero or one forever anew each date. The prescription $C$ at $s$ and one at $t$ has zero regret at all horizons. Add Freeze at $s$, paying $(1,1)$ against $C$ and $(0,1)$ against $A$, and a redundant copy of the ordinary action at $t$ called Freeze. The upper minmax of $i$ is still zero in both states, since the rival can choose $A$ and zero. Yet the base payoff from $s$ cannot be preserved. At every fixed recorded entry to $t$, the honest average eventually pays both players at least $1-\varepsilon$ by the rival's guarantee. At $s$ let $i$ independently use the ordinary action with probability $\alpha>0$ at each visit and resume the prescribed play at $t$. Through $N$ dates the expected number of live $A$ choices is at most $1/\alpha$ by counting transitions to $t$. The expected number of ordinary actions at $s$ is at most $\alpha N$. These bound the loss relative to one at $s$. For the time at $t$, condition on the countably many entry histories and use bounded convergence on the positive part of the deficit below $1-\varepsilon$ in expected remaining averages. The deviating lower limit is at least $1-\alpha-\varepsilon$. Thus the honest lower limit must be at least $1-2\varepsilon$ as $\alpha\downarrow0$. The enlarged game itself admits perpetual Freeze against $C$, with one at $t$. This example refutes the general preservation claim for state-dependent release with an unchanged minmax. It exhibits the need to reprice upstream decisions when the credible successor pays more than its minmax.

## A finite-state consequence of the public price test

For any finite game already passing the [finite public price tests](uniform-subgame-perfection-public-prices.md), one can add any number of actions at any nodes of the physical game that hold the state fixed and give the acting player at most its base limiting upper minmax there, against every rival tuple. On such an observation keep the public label fixed. Prescribe none of the added actions. If several added actions can conflict, only the unilateral rows against original actions matter, and every other feasible observation still needs a label at the actual successor.

Indeed the upper row inequality of that test implies $y_i\ge w_i^{\rm base}(z)-\eta$ at every label, by discounted iteration against the given rivals. Here the finite-state version of the minmax equation uses the full expected successor value instead of the single live term and permanent receipts. Its unique bounded fixed point is again semialgebraic and converges. Against any labeled opponents a best current row for this fixed point gives the discounted lower bound by telescoping. Therefore the new self-loop rows satisfy the test with tolerance $3\eta$ for small $z$. All honest rows and biases are inherited. This proves the stated closure in the full graph model.

## A common cutoff also suffices for low pause rewards

Suppose instead that for every $q>0$ the base game has a witness with prices $x(h)$ at all histories, one cutoff $K$ common to **all** histories, and
$$
 n(x_i(h)-q)\le U_i(h,n)\le D_i(h,n)\le n(x_i(h)+q)\qquad (n\ge K)
$$
for every player, with the required fixed root prices. Here $U,D$ are the honest and best unilateral totals. Then the same prices at the original starts work after adding any unilateral self-loops whose rewards to the owners are at most their respective base limiting upper minmaxs at the current state. Other players' receipts on such loops can be arbitrary. In fact it suffices for the conditional mean of the owner's receipt against the prescribed base opponents to be at most the account $Y_i(h)$ defined below, plus $q$.

Prescribe the base actions and erase each such pause from the record used by the base strategy. For simultaneous new actions that change the state, restart the projection at the actual successor. These records need a continuation even though no unilateral deviation from the prescription produces them. By countable diagonal extraction take a common sequence $n_l\to\infty$ with $D_i(h,n_l)/n_l\to Y_i(h)$ everywhere. The bounded one-date difference and Bellman recursion give
$$
 Y_i(h)=\max_a\mathbb E_{a,\sigma_{-i}}Y_i(h').
$$
In particular these prices are supermartingales under unilateral play, also on pauses by erasure. They are at least the current minmax by the finite-state lower estimate proved below, and $|Y_i(h)-x_i(h)|\le q$.

Fix a deviation for $N$ dates and extend it by using only ordinary actions after $N$. Count ordinary dates in blocks of $K$, including all ordinary dates spent in permanent states. Begin a block whenever the preceding one ended strictly before $N$, starting the first at time zero. Its inclusion is known at entry. The block is completed with at most $K$ extra ordinary dates beyond $N$. Conditional on entry the projected ordinary moves form an admissible base deviation: during erased dates the deviator may simulate its own and the rivals' draws, then use the conditional distribution of its next ordinary action given the projected history. Fresh rival draws on that ordinary date have exactly the prescribed independent law. This works even when every remaining physical date would be a pause.

In a begun block write $Y_0,Y_1,\ldots,Y_K$ for the projected prices at entry and after successive ordinary moves. The common cutoff gives a conditional expected block reward at most $K(Y_0+2q)$. By supermartingality its excess over the sum of the $K$ pre-action prices is therefore at most
$$
 2qK+K(Y_0-\mathbb E Y_K).
$$
Summing over begun blocks telescopes the price drops at cost at most $2BK$. Removing padded dates costs at most $2BK$ more in excess, and there are at most $N/K+1$ blocks. Adding the pause excess and bounding the expectation of each physical pre-action price by its initial value gives the upper total
$$
 NY_i(h)+3qN+2qK+4BK.
$$
Honesty gives at least $N(Y_i(h)-2q)$ for $N\ge K$. This proves the claim with a common cutoff by decreasing $q$. Charging active blocks avoids an unjustified replacement of a random number of ordinary dates by a fixed horizon.

## A comparison at changing successors

Here is a different finite-state extension. The base profile need only satisfy the original all-history tests. Add pauses for one owner $i$ at **every** state, all certain self-loops, with arbitrary rewards. Suppose $m_{\rm aug}(s)=m_{\rm base}(s)=m(s)$ at every state. Denote the best base total for $i$ by $D(h,n)$. Assume some rival has a choice of two actions at each state. The theorem below uses this assumption only for the release lottery.

Use a minimizing product of the enlarged discounted minmax at each state and each sufficiently small discount. Require a rule assigning, at a projected history $h$ during the delay, a new feasible base history $h'$ over the actual successor after each **ordinary** action $a$ of $i$. The rule may use the observed tuple, successor and current cap parameters, and must be specified also off support. Require for some $C<\infty$, every $a$ and every $r\ge1$,
$$
 \mathbb E_{a,q}\,D(h',r-1)\le D(h,r)+C, \tag{6}
$$
where $q$ is the unperturbed minimizing rival product at the last state of $h$. The same rule must work for all $r$. One needs this for the base witnesses of arbitrarily small tolerances, with $C$ allowed to depend on the witness. Then **the original root payoff vector still works**. This is a sufficient comparison with the actual successor. For the exact base witness in the two-state example, the enlarged minimizing product plays $A$ surely at $s$, so (6) would require $r-1\le C$ at every horizon.

For example, suppose the base opponents use only the state sequence, and for each ordinary row against $q$ the successor law is also obtainable by a mixed action against the base opponents at $h$. Select any feasible base extension with the realized new state. The future $D$ depends only on the state sequence. The base Bellman inequality with that mixed action yields (6) with $C=B$. In particular this covers arbitrary state transitions controlled by the owner, including stochastic transitions, when the base opponents use only the state sequence.

**Finite-state cap.** In either signed problem used in (1)–(3), use the full discounted vector $w(z,s)$ with corresponding signed limit $m(s)$. The contraction and semialgebraic arguments give $\|\partial_z w\|_\infty=O(z^{\nu-1})$ for some $0<\nu<1$ as in the [block clock](uniform-subgame-perfection-public-block-clock.md#the-shorter-honest-horizon). Choose $p>1$ with $p(1-\nu)<1$, let $z=M^{-p}$ and set
$$
 W(M,s)=w(z,s)+\frac{M^{1-p}}{p-1}.
$$
Given an ordinary own action and the prescribed rivals, use $u=g-w(z,s)-d/2$ with the signed conditional mean $g$, and $M'=\max(K,M-u)$. On a pause set $M'=M$. The signed Bellman inequality gives
$$
 \mathbb E W(M',s')-W(M,s)\le -dz/4
$$
on ordinary actions for all sufficiently large $K$. Indeed the current-parameter price drift is at most $-z(g-w)$, the scalar correction changes by at most $zu+O(z/M)$, and the price change from updating $M$ is $O(M^{-1-p\nu})=o(z)$. On pauses the drift is zero and the expected reward is at most $w$. Increase $K$ so that $|W-m|\le d/4$. Reflection costs at most $2B+1$ and occurs only at $M<2K$. Hence for some finite $L_K$, putting $F=M+L_K W$ yields on every row
$$
 g-w(z,s)\le F(M,s)-\mathbb E F(M',s')+d/2 .
$$
One may take $L_K=4(2B+1)(2K)^p/d$. Summation and the supermartingale bound on $W$ prove (1) and (2) with the initial state's minmax and additive constant $A_d+M_{\rm start}-K$, where $A_d$ can be taken as the larger of $2L_K(B+1)$ in the two signs. This proof only uses ordinary rows on the lower-bound side.

**Proof of the extension.** Use the same triggers, lottery and cap, keeping the projected history fixed on a pause and updating it by (6) on every ordinary move in the delay. Conditional on each run of pauses the physical state stays fixed, so (4) and its interior version apply verbatim. Under any rival deviation an obedient owner keeps the state and projected history fixed until a release of bounded remaining duration. Continue the base prescription there.

Here are details of the owner comparison from a delay with $n$ dates left. Put $k_*=\lfloor dn\rfloor$ and follow the delay until the earlier of release and $k_*$. At each ordinary move conditional on the past, (6) bounds the expected increase of the sum of physical receipts and remaining base account by $C+B$. A pause costs at most $2B$ by bounded differences. For this accounting and for the rest of the delay, one may first use unperturbed laws on ordinary moves, with actual perturbed pause samples. Coupling on the ordinary moves costs at most $Bdn$ in total since the entire payoff including a residual base account is bounded by $Bn$. The one-date pause reward discrepancy is bounded by $Bd/2$ in conditional mean. Thus the initial part costs at most $(C+2B)dn$ before these perturbation costs, increasing $C$ to be nonnegative.

If still in the delay at $k_*$, continue the cap hypothetically through the deadline, ignoring any subsequent release. This changes the comparison by at most $2Bn$ times the probability of release in $(dn,n]$, bounded by (4) under the same comparison law. At that intermediate history, in its actual state $t$, before the separately charged pause reward perturbation, the cap for the remaining $r=n-k_*$ dates is bounded above by
$$
 r(m(t)+d)+A_d+M_{\rm start}-K+(2B+1)k_* .
$$
Here $M_{\rm start}$ refers to the initial delay history and the last term bounds the increase of the balance. By (1) at the updated base history this is at most its remaining base account plus $2dn+2A_d+M_{\rm start}-K+(2B+1)k_*$. This intermediate comparison requires no uniform base cutoff. Combining the bounds gives (5) with coefficient $C+15B+5$ in place of $4+10B$, also valid for sufficiently large horizons from an interior history with the additional balance constant. The same summation by delay index and honest comparison prove the stated conclusion.
