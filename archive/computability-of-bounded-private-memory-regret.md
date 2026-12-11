# Computing the best regret achievable with bounded private memory in quitting games

**Theorem.** In a rational finite ordinary quitting game, fix a positive integer cap on each player's private controller states. The infimum of terminal Nash regret over all such independently randomized time-homogeneous controllers is a computable real, uniformly in the game and the caps. Deviations have unrestricted behavioral memory. The same holds if the objective also includes the error from a specified rational payoff or the shortfall from a specified rational linear welfare level.

The algorithm does not enumerate a fixed horizon for testing deviations. Its accuracy is uniform over controller probabilities that may give finite stopping dates arbitrarily large typical values or place mass at infinity. The cost of its finite algebraic calculations can be very large.

## Stopping laws and regret

The game has one live state. Each player simultaneously chooses quit or wait. The first nonempty set of quitters $J$ earns a permanent vector $r^J$, and perpetual waiting earns $c$. The live reward when everyone waits is $c$. Use $M\ge1$ as a rational upper bound on the absolute values of these payoffs. Counting the first absorbing receipt from the following date instead changes finite averages by $O(M/N)$.

There is only one public history of each length before stopping. Each private controller is described on that history by its initial probability row and a substochastic matrix giving the probability of waiting and moving to each next private state. Missing row mass is the quitting probability. Every such pair is implementable. This includes private initial randomization and arbitrary dependence of subsequent private updates on the player's own choice. One can pad a smaller memory to its cap with inaccessible states. Let $\theta$ denote all these parameters.

For a player $i$, draw its rivals' first intended dates independently on the hypothetical path of unanimous waiting. Let $S$ be their minimum and $J$ their nonempty first coalition if $S<\infty$. If no rival ever quits, set $(S,J)=(\infty,\varnothing)$. For any intended date $d\in\{1,2,\ldots,\infty\}$, let $f_d(S,J)$ denote player $i$'s terminal reward. For $S<d$ it is $r_i^J$, for a finite tie it is $r_i^{J\cup\{i\}}$, and for $d<S$ it is $r_i^{\{i\}}$. If $d=S=\infty$ it is $c_i$. Conditional on a deviator's own random draws, its first intended date on the all-wait history is deterministic and independent of its rivals' draws. Thus its unrestricted best-reply payoff is exactly $B_i(\theta)=\sup_d \mathbb E_\theta f_d$. Let $u_i(\theta)$ be the honest terminal payoff.

Our base objective is $F(\theta)=\max_i(B_i(\theta)-u_i(\theta))$. For specified payoff $v$, take the maximum of this and $\|u(\theta)-v\|_\infty$. For a welfare requirement $W(u)\ge w$, take the maximum with $(w-W(u(\theta)))_+$. All honest payoffs are bounded so these objectives have effective bounds from the input data. We compute their infima; an optimizer need not be assumed.

## A distribution-free approximation to best response

For $k$ independent samples $Z_j=(S_j,J_j)$ of one player's rival outcome, put

$$
\widehat B_{i,k}(\theta)
=\mathbb E_\theta\!\left[\max_d\frac1k\sum_{j=1}^k f_d(Z_j)\right].
$$

The expectation includes a fresh sample in each repetition. For fixed observed data there are at most $2k+2$ distinct payoff vectors $(f_d(Z_j))_{j=1}^k$. There is one candidate for each distinct finite sample date, one for each nonempty gap of finite integers (including before the first date and after the last), and one for $d=\infty$. When all samples have $S_j=\infty$ the two candidates are a finite date and infinity. In particular the displayed empirical maximum is attained.

Uniformly in $\theta$ and the player,

$$
0\le\widehat B_{i,k}(\theta)-B_i(\theta)
\le2M\sqrt{\frac{2\log(2k+2)}{k}}
\le4M k^{-1/4}. \tag{1}
$$

For the lower bound, take the expectation after comparison with each fixed $d$. For the upper bound let $P_k,P'_k$ be the sample averages from two independent copies and $P$ the population mean. The bias is bounded by $\mathbb E\sup_d(P_k-P)f_d\le\mathbb E\sup_d(P_k-P'_k)f_d$ by conditioning. Independently swap the two observations in each pair with probability $1/2$. The joint law is unchanged, so the last quantity is at most twice $\mathbb E\sup_d k^{-1}\sum_j e_j f_d(Z_j)$ for independent uniform signs $e_j$. Conditional on the observations the supremum is a maximum over at most $2k+2$ vectors. For any one such vector $z$, the exponential moment of $\sum e_j z_j$ at $\lambda>0$ is at most $\exp(\lambda^2 kM^2/2)$ by $\cosh x\le e^{x^2/2}$. Bound the exponential of the maximum by the sum, take a logarithm and minimize over $\lambda$. This gives (1), using $\log(2k+2)\le2\sqrt{k}$ for $k\ge1$. The supremum over dates is countable and causes no measurability qualification.

## Exact finite calculation for each sample size

Simulate $k$ independent copies of the rival controllers in parallel by their product transition matrix. A copy stops at its first rival quit and records its first coalition. Track a finite public record of the simultaneous stopping dates of these copies, in chronological blocks. Within each block retain the labels of the copies that stopped and all their marks. Before each finite block record whether there was at least one date with no stops since the preceding block. Use the fixed sentinel date zero before the first block. Only one pending Boolean flag is needed. The record contains at most $k$ nonempty blocks.

This augmented process has a finite state space whose transition probabilities and initial distribution are polynomials with rational coefficients in $\theta$. Stop tracking the private state of each finished copy. A finite Markov chain enters a terminal communicating class with probability one. Inside such a class no unfinished copy can stop: its completion would permanently increase the number of completed copies, contrary to communication. Therefore the class determines which copies have stopping date infinity and the whole finite-block record. A flag that becomes permanently true on a silent infinite tail adds no fictitious stopping date.

The record suffices to evaluate the exact empirical maximum. At each occupied finite date one knows all earlier, tied, later and perpetual outcomes. Before the first occupied date, or between consecutive occupied dates, include the candidate strictly between only if the relevant initial or intermediate gap flag allows it. A finite date after all occupied dates is always available, also when there are no finite stops. Evaluate $d=\infty$ separately, since it pays $c_i$ rather than the solo reward on never-stopping samples. These comparisons use finite rational arithmetic on the given rewards.

One now computes $\widehat B_{i,k}$ as the sum of those rational class rewards weighted by the class-entry probabilities. Partition the controller parameter space by which edges of the finite augmented Markov graph have positive probability. These are finitely many semialgebraic conditions. On each nonempty stratum the terminal classes and the set of transient states are fixed. With transient-to-transient matrix $Q$ and matrix $L$ of one-step entry probabilities into the terminal classes, the hitting matrix is $(I-Q)^{-1}L$. Indeed the finite transient chain has $Q^n\to0$ at each point of the stratum. This also handles arbitrary initial mass already in terminal classes. The hitting probabilities are rational functions on the stratum. The same finite argument for one copy of all players gives the exact honest vector $u(\theta)$, assigning the live payoff to a class where nobody ever quits. No uniform transience across a stratum is required.

## Infimum and equilibrium quantifiers

Replace each $B_i$ in the objective by $\widehat B_{i,k}$, leaving honest-payoff terms exact. Call the resulting objective $F_k$. Its graph is effectively semialgebraic, and (1) gives

$$
\inf_\theta F_k(\theta)-4M k^{-1/4}
\ \le\ \inf_\theta F(\theta)\ \le\ \inf_\theta F_k(\theta).
$$

Quantifier elimination for real closed fields decides $\exists\theta\ [F_k(\theta)<a]$ at any rational $a$. Bisection on an effective enclosing interval computes its infimum to arbitrary accuracy without requiring attainment or continuity. Choosing $k=L^4$ makes the additional interval width at most $4M/L$. The same bound holds jointly over all players because each $\widehat B_{i,k}$ already includes the expectation over its samples. This is a deterministic approximation algorithm, with no random estimation or simulation step.

Real and rational controllers have the same infimum for these objectives. Fix the support of every primitive initial distribution and every row of probabilities for waiting with each new state or quitting. These constraints give a product of relative interiors of rational simplex faces, in which rational points are dense. Every edge of the constructed product chain is a sum of products of these nonnegative probabilities, so the support of that chain is constant on the product of faces. All approximating objectives are continuous there by the hitting-matrix formula. Their uniform convergence makes $F$ continuous on the same product. This proves equality of infima and also gives an algorithm for a rational controller within any prescribed positive additive error of the infimum. Choose a sample size with smaller uniform error, approximate its optimum, and enumerate rational controllers until an exact evaluation of $F_k$ is strictly below a slightly looser bound.

For these objectives, infimum zero exactly expresses the corresponding bounded-private-memory uniform existence, payoff membership or welfare-attainment question with the caps fixed across tolerances. The profiles themselves may vary with tolerance. For necessity, fix each witness, pass $N\to\infty$ in its average inequalities by bounded convergence, and test each deterministic deviation date. For sufficiency, take profiles with objectives tending to zero and a convergent subsequence of their bounded honest payoff vectors, retaining the prescribed target or welfare bound. Freeze one profile. At physical date $t$ a pure $d\le t$ has its terminal payoff already settled. For $d>t$, its expected current receipt is bounded above by $B_i+2M\Pr(t<S<\infty)$, by comparing with the terminal deviation $d=\infty$. Indeed if a rival has already quit the receipts agree, and if no rival ever quits they both pay $c_i$ at that date. The added error tends to zero for the fixed rival profile, independently of $d$. Cesàro averaging gives a common upper error at all long horizons, valid for every behavioral deviation by independent mixing. Honest averages separately converge to their terminal values. Choosing the profile first and the threshold second gives the asserted order of quantifiers. Absorbing initial states have their fixed payoffs and impose no additional strategic conditions. [Fixed-rivals terminal comparison](finite-certificates.md)

In particular rejection at a fixed rational input is recognizable by a terminating search whenever the infimum is positive. Run the approximation at increasing precision until its certified lower endpoint is positive. Thus zero-gap membership is co-recursively enumerable. This result gives a computable real value even at zero, without giving a decision test for exact zero.

For the [integer two-clock quitting game](private-memory-lower-bound-for-the-two-clock-quitting-game.md), the separate memory theorem proves a strictly positive infimum of the maximum of regret and shortfall from welfare nine at each fixed cap. The present procedure will therefore return a strictly positive rational lower bound when run for any specified cap. If the candidate uniform payoff has welfare nine, coordinate error at most $\varepsilon$ on the nine weighted coordinates implies terminal shortfall at most $9\varepsilon$. Any returned bound $b>9\varepsilon$ therefore excludes that cap at this tolerance. No numerical lower bound or complexity estimate for this particular game is claimed here.

The [three-state private-controller example](validating-private-quitting-controllers.md) shows why an exact finite semialgebraic validation test cannot be substituted for the sequence of approximations, even for a specified controller. The present theorem concerns infimal regret and permits increasing finite work as the required precision improves. It does not settle uniform Nash existence for arbitrary finite stochastic games. The proof and error bounds are on paper. An independent reader checked the distribution-free bound, the date-zero sentinel, the separate late finite and infinite deviations, the silent recurrent classes, and the fixed-profile horizon comparison.
