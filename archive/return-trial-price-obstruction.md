# An open set of prices at which every improving return trial is exploitable

Fix any finite game and a public state $s$. Let $(w,q_*)$ be a limiting minmax-cutoff summary at $s$ attaining the lowest possible timeout across *all* zero-regret limiting payoffs there. Suppose $q_*>0$. The following result is about this genuine statewise minimum. It permits arbitrarily small honest exit probabilities, deviations that force an exit, and arbitrary intermediate states. No all-live irreducibility, stationarity, signaling device or external clock is assumed.

Fix $0<\Delta\le q_*$. A trial is a finite behavioral prescription from $s$ on a public finite stopping tree. At each leaf either return at the actual state $s$, or call an actual child at its actual successor. Each nonreturn leaf has a fixed limiting payoff $W$, equal to its best-response ceiling, and honest timeout $r$. True absorbing rewards and minmax cutoffs are allowed. The chooser may specify children also at histories reached only by a deviation. Let $a>0$ be the honest probability of nonreturn. Require only $\mathbb E[r\mid\mathrm{nonreturn}]\le q_*-\Delta$ under honest play. There is no such restriction on deviating paths. Before the leaf the stage flows are omitted as in the [finite-prefix reduction](full-game-obstruction.md).

For a vector $B$ used as the payoff at a return, let $L_i(B)$ be the honest expected terminal payoff; let $L_i^\nu(B)$ and $a_\nu$ be the corresponding payoff and nonreturn probability under an arbitrary unilateral behavioral deviation within the trial. Define
$$
 f(B)=\inf_{\text{trials}}\ \sup_{i,\nu}\frac{[L_i^\nu(B)-L_i(B)]_+}{a+a_\nu}.
$$
The trial family, including its assigned child contracts, is independent of $B$. An empty family already excludes this type of construction. Otherwise $f$ is nonnegative, finite and 1-Lipschitz in sup norm: the unnormalized difference changes by $(a-a_\nu)(B_i'-B_i)$, and the positive part, supremum and infimum preserve the common bound.

**Necessary obstruction.** Every neighborhood of $w$ contains an open ball and a number $\kappa>0$ on which $f\ge\kappa$. In particular, at prices in that ball, every trial meeting the conditional timeout requirement has a unilateral deviation whose gain is at least $(\kappa/2)(a+a_\nu)$. Testing deviations that preserve the honest chance of return would miss this conclusion.

**Proof.** If the conclusion fails, continuity implies that $f=0$ throughout a closed ball of positive radius centered at $w$. On that ball let $R>0$ bound the distance between any price and any possible nonreturn payoff. Choose a smaller concentric ball and a fixed $c>0$ so that moving by at most $Rc$ from $w$ stays in its interior. Fix $\eta>0$. At every price of the smaller ball choose a trial of normalized defect less than $\eta/2$. The same trial works with defect at most $\eta$ on a relative neighborhood by the Lipschitz calculation. Take a finite subcover. Its finitely many trials each have positive honest nonreturn probability, so these probabilities have a strictly positive minimum for this tolerance. No quantitative lower bound uniform in $\eta$ is needed.

Start with an ideal final returning child at $s$ of payoff $w$ and timeout $q_*$. Work backwards. If the current suffix's honest expected terminal payoff is $B$, prepend a covering trial and use the suffix at every returning leaf. Update the price to its exact honest payoff $L(B)$. The update has length at most $Ra$, since the returning part of the new payoff is exactly $(1-a)B$. Stop the first time the sum of the prepended honest probabilities reaches $c$. Until the last trial the current price stays in the smaller ball. The last output need not stay there. Termination is finite for each $\eta$, and $c\le\sum_j a_j\le c+1$.

In chronological order, each suffix restarts afresh upon its public return. For any unilateral deviation, conditional on each reached trial history, compare the payoff of that trial, priced at the exact honest suffix value, to its honest payoff. Sum these conditional gains. The intermediate return prices cancel by iterated conditional expectation. Each summand is at most $\eta(a_j+a_{\nu,j})$. The expected sum of the reached $a_j$'s is at most $c+1$. The expected sum of the reached $a_{\nu,j}$'s is the probability of ever taking a nonreturn leaf, at most one. Thus total regret is at most $\eta(c+2)$, including deviations changing their behavior after each public return. The honest probability of reaching the final returning child is $\prod_j(1-a_j)\le e^{-c}$. The conditional child timeout bound gives overall timeout at most $q_*-\Delta(1-e^{-c})$.

Now replace the ideal child values by finite realizations within $\eta$ in all summary coordinates. There are finitely many, and each realized path uses at most one substitution. Honest payoffs and deviation ceilings therefore change by at most $\eta$ in their respective directions. The assembled parent is a single finite physical tree. Send $\eta\downarrow0$; a subsequence of its bounded root payoffs converges. Its regret vanishes while its timeout is bounded strictly below the minimum. This contradiction proves the obstruction. It is a paper argument.

**Direct one-stage consequence.** Suppose there is just one live state, with actual children of timeout at most $q_*-\Delta$ upon departure. For a product $x$ of departure probability $a>0$ that is Nash in the one-stage game with continuation price $Y$, a pure deviation of departure probability $e$ has gain at price $B$ bounded by $(a-e)(B_i-Y_i)$. Therefore its normalized defect is at most $\|B-Y\|_\infty$, including deviations that can force departure. If the prices admitting any absorbing one-stage Nash product are dense in a neighborhood of $w$, the preceding proof builds a deterministic calendar with a fixed timeout saving. No lower bound on the individual hazards or endogenous public randomness is needed. Equivalently every neighborhood of an actual minimizing $w$ contains an open ball with no such equilibrium price. At an auxiliary geometric equilibrium, the one-stage Nash price is exactly its priced value $V$. If the clock pays $B-h\mathbf1$, then $\|B-V\|_\infty\le h+R(1-p)$, where $p$ is its honest deadline probability. Thus even a physical exit with probability much smaller than the clock probability can be used when such products approximate all prices in the neighborhood. Taking only the single price $w$ is insufficient in this argument.

**A strict return prescription on a resistant ball.** Suppose in a particular finite trial tree every nonreturn leaf has timeout at most $q_*-\Delta$. Choose $B$ and $B-h\mathbf1$ within one of the resistant balls, with $h>0$. Finite Nash existence in the priced terminal tree at the lower price supplies an equilibrium. Positive honest nonreturn would have zero defect and violate resistance there, so it returns surely. At the higher price, for every player and every deviation, its deviation gain is at most $-h a_\nu$, exactly by translating the return payoff. This is an incentive guarantee for one excursion and every deviation within it. Repetition still requires accounting for the actual physical rewards during the excursion. [Physical renewal test](renewal-mean-comparison.md)

**Boundary witness.** With two players in a one-state game, perpetual continuation pays $(1,1)$, a solo quitter receives zero and the other receives one, and a simultaneous quit pays zero. The true upper minmax is $(1,1)$. At that cutoff each player can always secure one. Every physical exit loses at least one unit of total terminal payoff, so every $\varepsilon$-Nash finite cutoff prefix exits with probability at most $2\varepsilon$. The true minimum is one. Throughout a neighborhood of $(1,1)$ continuing strictly dominates quitting in the one-stage priced game. Perpetual continuation is an exact equilibrium of the full game: the solved-state reduction removes it. This example shows why the original physical flows, or an argument using the absence of a solved state after reduction, are needed to eliminate a resistant ball. A minimum attaining strictly between zero and one in a genuinely reduced game remains a distinct proof obligation.

The [earlier return-price result](linear-return-price.md) covers full uniform witnesses of finite visit-budget games at a potentially different proxy. The present obstruction applies to all finite public returning trials with actual child menus and measures a gain against both the honest and the deviator's probabilities of nonreturn. Both proofs permit multiple trials to change the payoff while they accumulate a fixed probability of departure.

## Balancing exit payoffs and timeouts at the minimizing price

Allow all finite return trials with actual children as above and positive honest nonreturn probability $a_T$. Individual trials may now have any conditional timeout. Write $d_T(B)$ for their individual normalized defect and $z_T=(v_T,r_T)$ for their joint honest mean payoff and timeout conditional on nonreturn. Let $K$ consist of the limits of $z_{T_n}$ along sequences with $a_{T_n}\to0$ and $d_{T_n}(w)\to0$. These requirements concern the same trials. All coordinates are bounded, and a diagonal selection shows $K$ is closed.

**Balanced exits.** At a genuine minimum,
$$
       \operatorname{conv}K\ \cap\ \bigl(\{w\}\times(-\infty,q_*)\bigr)
       =\varnothing .
$$
Thus different modes can pay some players more and others less. Some modes can even increase timeout. It suffices for a contradiction that their convex combination matches $w$ and has strictly cheaper mean timeout. The convex combination only guides a deterministic choice of which trial to prepend.

**Proof.** Suppose $(w,r)\in\operatorname{conv}K$ with $r<q_*$. Fix a finite convex combination representing this point. For each $n$, approximate its finitely many vertices by actual trials from their defining sequences. Let $b_n=(v_n,r_n)\to(w,r)$ be the same combination of their exit vectors. Let $\alpha_n$ and $\eta_n$ be the maximum honest nonreturn probability and maximum defect at $w$ among the chosen trials. Both tend to zero. Fix a Euclidean bound $M$ on the distance between any such exit vector and $b_n$.

Start the backward construction with the virtual summary $X=(w,r_n)$. Given $X$, select a trial with $\langle X-b_n,z_T-b_n\rangle\le0$. Such a trial exists because the weighted mean of these inner products is zero. Prepending it gives $X'=(1-a_T)X+a_T z_T$. Expanding the square and using the sign of the cross term yields
$$
     \|X'-b_n\|^2
       \le (1-a_T)\|X-b_n\|^2+a_T\alpha_n M^2 .
$$
Hence every virtual summary stays within $D_n=\max\{\|w-v_n\|,M\sqrt{\alpha_n}\}$ of $b_n$. Its payoff coordinate $B$ is the exact honest payoff of the current suffix with final tail priced at $w$. At every step $\|B-w\|_\infty\le D_n+\|v_n-w\|$, so each chosen trial has defect at most $\eta_n+D_n+\|v_n-w\|$ there.

Stop when the sum of the chosen $a_T$'s first reaches one. This takes finitely many prepends because the list for this $n$ is finite and every member has $a_T>0$. The sum is at most two. The telescoping deviation bound above therefore gives regret at most $3(\eta_n+D_n+\|v_n-w\|)$. Write $P_n$ for the honest probability of reaching the final tail. Then $P_n\le e^{-1}$. The virtual timeout differs from $r_n$ by at most $D_n$. Restoring the tail's actual timeout $q_*$ increases the root timeout by exactly $P_n(q_*-r_n)$. For large $n$ one has $r_n<q_*$, so the limiting upper bound on actual timeout is
$$
          r+e^{-1}(q_*-r)<q_* .
$$
Finite realization of the actual children and the tail costs $o(1)$ as before. This contradicts minimality. $\square$

In fact every $(w,r)\in\operatorname{conv}K$ is an attainable zero-regret summary. Keep the same construction, replacing the stopping threshold one by $c_n\to\infty$ so slowly that $(c_n+2)(\eta_n+D_n+\|v_n-w\|)\to0$. The bound on all virtual summaries holds for any number of trials, and the same telescoping estimate gives vanishing regret. The actual timeout differs from the virtual one by at most $e^{-c_n}|q_*-r_n|$, so the actual summary converges to $(w,r)$.

**Payoff prices for graded savings.** If $K\ne\varnothing$, for each $\epsilon>0$ there is a vector $\lambda_\epsilon$ such that
$$
         r+\lambda_\epsilon\cdot(v-w)>q_*-\epsilon
             \qquad\text{for all }(v,r)\in K .
$$
Indeed $C=\operatorname{conv}K$ is compact in finite dimensions. Its upper closure $C+(\{0\}\times[0,\infty))$ is closed and convex and excludes $(w,q_*-\epsilon)$ by balanced exits. Strict separation from this point gives coefficients $(\ell,\mu)$ with
$$
       \min_{(v,r)\in C}\{\ell\cdot(v-w)+\mu(r-q_*+\epsilon)\}>0,
       \qquad \mu\ge0 .
$$
The vertical ray forces the sign of $\mu$. If $\mu=0$, the strict margin and bounded timeouts on $C$ allow a small positive $\mu$ in the displayed inequality. Dividing by $\mu$ gives the claim.

If $w$ belongs to the relative interior of the payoff projection of $C$, one finite $\lambda$ gives $r+\lambda\cdot(v-w)\ge q_*$ on $K$. The least $r_0$ with $(w,r_0)\in C$ satisfies $r_0\ge q_*$. In the affine hull of the payoff projection times $\mathbb R$, support the upper closure at its lower boundary point $(w,r_0)$. Its inward normal has nonnegative vertical coefficient. A zero vertical coefficient would give a nonconstant linear functional minimized at a relative-interior point of the projection, which is impossible. Normalize the positive coefficient to one. The resulting payoff weights can have either sign.

## An interior minimum with a quadratic deviation gain

A fixed positive saving in the price-ball theorem cannot in general be replaced by a linear charge for savings of every size. Consider a three-player binary simultaneous move $x_i\in\{0,1\}$ at $s$. For each action tuple set
$$
 u_1=-x_1x_2,\qquad u_2=x_2(x_3-x_1/2),\qquad u_3=x_3(x_1-x_2).
$$
When $x_1=1$, absorb with reward $u$. When $x_1=0$, a fair chance move either absorbs at $u$ or enters a compulsory, permanently live state with constant reward $u$. The latter state's minmax cutoff therefore pays $u$ as well.

Any prefix that plays the root pays exactly $u$ for every root action tuple, whatever public stopping rule follows. With independent root probabilities $p_i=\Pr(x_i=1)$, its honest timeout is $(1-p_1)/2$. A cutoff at the root has timeout one. In the root payoff game, if $p_1>0$ at Nash equilibrium, player 1's optimality requires $p_2=0$. Player 3 then strictly prefers action one because its advantage is $p_1-p_2>0$. With $p_3=1$, player 2 strictly prefers action one because its advantage is $1-p_1/2>0$, contradicting $p_2=0$. Thus all exact equilibria have $p_1=0$. By compactness of the product cube and continuity of regrets, $p_1\to0$ on every vanishing-regret sequence of prefixes that play the root. The all-zero product is Nash and pays zero, so $(0,1/2)$ attains the genuine statewise minimum.

For $0<t\le1$, prescribe $(p_1,p_2,p_3)=(t,t,t/2)$. Players 2 and 3 are indifferent, and player 1 gains exactly $t^2$ by using action zero. Take the one-stage trial which cuts off the compulsory live child and uses the actual reward at each absorber. There are no returns to $s$, so $a=a_\nu=1$ and the normalized defect is $t^2/2$ at every price. Its conditional timeout saving is $t/2$. The defect divided by the saving tends to zero. This is an unreduced game with solvable permanent states. It refutes a scale-independent linear charge at arbitrary genuine minima and leaves the reduced-game obstruction open.
