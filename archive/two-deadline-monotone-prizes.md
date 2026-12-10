# Two deadlines for monotone constant-sum games

Fix the initial public state of a finite stochastic game. Normalize the stage total to one. Partition the players into $D$ and $U$ such that, along each feasible infinite path, the average through $N$ is nonincreasing in $N$ for each $i\in D$ and nondecreasing for each $i\in U$. It suffices that each player's stage rewards are themselves monotone in the stated direction. For a behavioral profile $x$ set $B_i^h(x)=\sup_{\tau_i}\gamma_i^h(\tau_i,x_{-i})$. For integers $b\ge a\ge1$, define

$$F(a,b)=\min_x\left(\sum_{i\in D}B_i^a(x)+\sum_{i\in U}B_i^b(x)-1\right).$$

**Theorem.** A uniform Nash equilibrium payoff exists from this state if and only if $\lim_{a\to\infty}\lim_{b\to\infty}F(a,b)=0$. More precisely the double limit equals the infimum of the total unilateral regret for the pathwise limiting payoffs. Every $F(a,b)$ is nonnegative. The two deadline indices can be assigned to different players in the same strategy profile. The optimization in $F$ permits all profiles, including approximate equilibria of that asymmetric finite game. Restricting its optimization to exact asymmetric Nash equilibria can instead give an iterated limit of **one**, even when the game has a stationary uniform approximate equilibrium for every tolerance.

## Proof of the criterion

For any fixed $x$, replace the best response in each term by the honest strategy. The resulting sum is at least one, by comparing all components at horizon $a$. Finite-horizon best-response functions are continuous in the profile: a finite public tree has finitely many pure contingent replies, and each has a continuous expected payoff. Infinite behavioral profile space $X$ is compact in its product topology. Independence is imposed at each history by taking the ordinary product of the players' marginal simplexes.

Write $B_i^\infty(x)$ for the best response to the limiting payoff, the expectation of the bounded pathwise limit. For $i\in U$, $B_i^h\uparrow B_i^\infty$ by interchanging the two suprema. For $i\in D$, $B_i^h\downarrow B_i^\infty$: for fixed opponents, every level below the decreasing limit of the maxima gives nonempty nested compact upper-level sets of behavioral replies. A reply in their intersection attains at least this level in the limit by bounded convergence. For fixed $a$ the expression defining $F(a,b)$ increases pointwise with $b$. The compact nested-set argument, now applied to profile **sublevel** sets, gives

$$\lim_b F(a,b)=\min_x\left(\sum_{i\in D}B_i^a(x)+\sum_{i\in U}B_i^\infty(x)-1\right).$$

For completeness, if $L=\sup_b F(a,b)$, each closed sublevel set with bound $L$ is nonempty and their intersection supplies a profile with limiting expression at most $L$. As $a$ increases the right side is nonincreasing. Taking its infimum in $a$ and commuting the two infima gives $\inf_x[\sum_i B_i^\infty(x)-1]$. Honest limiting payoffs sum to one, so the expression is exactly the sum of limiting Nash regrets.

If the value is zero, take successive profiles of limiting total regret tending to zero and pass to a subsequence on which their honest limiting payoff vectors converge to $v$. At each such fixed profile, its finitely many honest payoffs and best responses converge with the horizon. Choosing a common threshold gives the prescribed payoff bound and all unilateral horizon-specific inequalities for every larger horizon. Conversely for a fixed uniform witness, send $N$ to infinity in the honest and best-response comparisons. The limiting total regret is at most the number of players times the witness tolerance. Finitely many starting states combine by conditioning on their public identity and taking the largest required threshold. The [reachability cutoff argument](one-safety-player-finite-cutoffs.md) also treats monotone best responses, but it does not require asymmetric games or establish the counterexample below.

With just a safety player A and a reach player R, write $v_h$ for R's finite zero-sum reach value. The two terms use disjoint opponents' strategies, so finite minimax yields the exact formula $F(a,b)=v_b-v_a$. In particular the inner limit is $v_\infty-v_a$ and it tends to zero. A finite-$a$ optimal reach strategy and one safety strategy minimizing $B_R^\infty$ bound total regret by $v_\infty-v_a$ at every horizon beyond $a$. Compactness as above gives that single minimizing safety strategy.

## What the honest timing term measures

Suppose every live date pays a single safety player A one, and each absorbing state forever pays its winner one. The others are reach players. Let $T$ be the first date paying the actual terminal reward, and set $d_h(T)=\min\{(T-1)/h,1\}$, with $d_h(\infty)=1$. For any profile its expression in $F(a,b)$ is the sum of its unilateral regrets in the asymmetric game (A uses $a$, reach players use $b$) plus

$$\mathbb E[\mathbf1_{\{\text{a reach player wins}\}}(d_a(T)-d_b(T))].$$

This follows by subtracting the honest $a$-average reach receipts from their $b$-averages. The expression belongs to $[0,1]$ at every *exact* asymmetric equilibrium because only the displayed timing term remains. Selecting exact equilibria with vanishing timing term would therefore suffice. The following finite game rules out that selection in the strongest possible sense.

## Every exact asymmetric equilibrium can lose a full unit

There is one live state. A has one action. Three reach players indexed cyclically choose Wait or Quit independently. The live state pays A one on every decision date, including a date on which someone quits. All Wait repeats. A nonempty coalition $S$ of quitters draws a permanent winning label on the next date. The conditional probabilities of the three reach labels are the following vector divided by three. Any residual probability gives A the permanent prize.

| $S$ | Raw reach vector $r(S)$ |
|---|---|
| $1$ | $(1,2,0)$ |
| $2$ | $(0,1,2)$ |
| $3$ | $(2,0,1)$ |
| $1,2$ | $(1,0,1)$ |
| $2,3$ | $(1,1,0)$ |
| $1,3$ | $(0,1,1)$ |
| $1,2,3$ | $(0,0,0)$ |

This modifies the cyclic game of Flesch, Thuijsman and Vrieze by replacing each singleton coefficient $3$ with $2$. The lottery is the game's genuine stochastic transition, observed only after exit. At each actual state the reward is a deterministic unit vector, and all four reward paths have the required monotonicity. The safety player has no influence on the game. At asymmetric deadlines the three active players all maximize their $b$-stage average. [Flesch, Thuijsman and Vrieze, *Cyclic Markov Equilibria in Stochastic Games*, original table and Theorem 3.3](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf)

**Every finite behavioral Nash equilibrium.** Measure the reach players' payoffs in raw units, multiplying their actual payoffs by three. With $k$ stages remaining at a live history write $V_k$ for their common raw equilibrium payoff, to be proved independent of the equilibrium. $V_1=0$ because the current decision date still pays A. At $k\ge2$ every terminal outcome reached now pays $(k-1)r(S)/k$. Waiting together pays $(k-1)/k$ times the continuation values. There is just one live history at each depth.

No player can quit surely at a reached live history with $k\ge2$. If $i$ quits surely then its successor $i+1$ strictly waits: its pure quit-minus-wait payoff is negative against either move of the remaining player. With $i$ sure and $i+1$ waiting, $i-1$ strictly quits. Against $i-1$ quitting and $i+1$ waiting, $i$ strictly prefers to wait, a contradiction. All comparisons here are between absorbing outcomes, so they make no assumption on an unreachable future promise. All Wait therefore has positive probability. Its continuation is itself a Nash equilibrium by splicing any strictly profitable deviation at that reached history.

Assume inductively that the continuation pays each reach player the same $w=V_{k-1}\in[0,1)$. Dividing out the common factor $(k-1)/k$, the gain for $i$ from quitting instead of waiting, against pure $(i-1,i+1)$ choices coded as bits $00,01,10,11$, is respectively

$$1-w,\quad 1,\quad -2,\quad -1.$$

If anyone waits surely its successor strictly quits because the first two entries are positive, contrary to the preceding paragraph. All three players mix in the interior. Equality of the two action returns, writing $p_i$ for $i$'s quit rate, yields

$$p_{i-1}=\frac{1-w+w p_{i+1}}{3-w+(w-1)p_{i+1}}.$$

The derivative has positive numerator $1+w$ and the denominator is positive on $[0,1]$. A strictly increasing map of an interval has no nonconstant finite orbit, so all three rates equal $p$. The indifference equation reduces to $p=(1-w)(1-p)^2$. For $d\in[0,1]$, let $f(d)$ be the unique $p\in[0,1)$ satisfying $p=d(1-p)^2$. It is continuous and increasing, and $0\le f(d)<d$ for $d>0$. Quitting gives any player exactly $1-p$ raw units against the common rate. Consequently

$$V_k=(1-1/k)(1-p),\qquad d_k:=1-V_k=1/k+(1-1/k)f(d_{k-1}).$$

This completes the induction $0\le V_k<1$. Taking the limsup in the recursion gives $d^*=f(d^*)$ and hence $d_k\to0$. Thus $V_b\to1$, and at each fixed early date the prescribed quit probability tends to zero as $b\to\infty$. This reasoning applies to every exact Nash equilibrium, including those whose strategies away from reached live histories are arbitrary.

For fixed $a$, the probability of any quit in the first $a$ decision dates tends to zero by a finite union bound. A's honest short average tends to one. The sum of the three honest long averages equals $V_b\to1$, so the honest timing term tends to one. This holds for every sequence of exact asymmetric equilibrium choices and **every** fixed $a$. Its outer limit as $a\to\infty$ remains one.

**Uniform equilibrium of the very same game.** From the live state give each reach player a fresh independent quit probability $p\in(0,1)$. If player $i$ waits, the two others cause absorption with probability $2p-p^2$, and the unconditional contribution of the actual absorbing payoff to $i$, in raw units, is $2p(1-p)+p^2=2p-p^2$. Thus waiting with live continuation priced at one has value one. Quitting has value $1-p$. These comparisons bound the terminal return of every behavioral deviation by one, by iteration of the one-step inequalities. Under any unilateral deviation two independent rival clocks ensure that the mean time through absorption is at most $1/(2p-p^2)$. Honest terminal payoff is at least $1-p$ in raw units: the single possible loss from the unit continuation comparison is $p$ at a date the actor quits, and that happens at most once. Finite horizon deviations have physical reach average bounded above by their terminal return. For fixed $p$ the honest average converges to its honest terminal payoff, including for A. Constant sum gives A's honest terminal share at most $p$. Letting $p$ go to zero and then choosing the common horizon threshold gives the uniform payoff $(0,1/3,1/3,1/3)$ in the order A followed by the reach players. All absorbing starts have their fixed prize.

Here the infimum over all profiles in the two-deadline theorem has double limit zero, whereas the infimum restricted to exact asymmetric equilibria has double limit one. The order requires $b\to\infty$ first. A single profile from the stationary witnesses handles every pair beyond a large common lower bound approximately. The counterexample identifies an invalid proof step for the full existence question; the conjecture itself remains open.

**Check with the original payoff table.** An independent derivation used the published singleton coefficient $3$ and normalization by $4$. The third pure gain becomes $-3$, and the response equation becomes $p_{i-1}=(1-w+w p_{i+1})/[4-w+(w-2)p_{i+1}]$, still strictly increasing. Its diagonal gives $1-w=(2-w)p(2-p)$, or $p=1-(2-w)^{-1/2}\le(1-w)/2$. The same recursion for $V_k$ yields $1-V_k\le2/k$. The long reach sum now converges to $3/4$, while the short reach sum again vanishes. The published three-phase independent profile gives exact terminal reach payoff $(1,2,1)/4$ and a physical uniform witness. In raw units only the designated actor attempts with probability $1/2$ at its phase, and the phase continuations cycle through $(1,2,1),(1,1,2),(2,1,1)$. In phase one the owner is indifferent at one; the opponents' immediate quit payoffs are $1/2\le2$ and $1\le1$. The other phases rotate these comparisons. Two rival attempts of probability one half in each cycle guarantee uniformly bounded mean absorption time under any unilateral deviation.

**Why the short horizon still has to increase.** Even with no strategic choices, the inner limiting score can be positive for every finite short horizon. Let $T$ be a geometric first date paying a reach winner with hazard $q\in(0,1)$; all previous dates pay A. Then $\lim_b F(a,b)=\mathbb E d_a(T)=(1-q)[1-(1-q)^a]/(aq)>0$, tending to zero with $a$. If the initial state must pay A on the first decision date, let $T$ be one plus that geometric decision time; the corresponding numerator is $1-(1-q)^a$ and the same conclusion follows.

An independent reviewer devised the maximal-gap specialization and checked the original-table finite response recursion. The compactness argument, the categorical implementation, the maximal-gap derivation, and its physical uniform witness have been reconstructed on paper. No computation or Lean verification underlies the counterexample.
