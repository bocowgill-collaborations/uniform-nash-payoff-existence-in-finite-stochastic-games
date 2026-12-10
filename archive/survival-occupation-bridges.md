# Implementing an occupation from a surviving public path

Consider a finite stochastic game with publicly observed states and actions, transition law $q(\cdot\mid s,a)$, and stage rewards $|g_i(s,a)|\le M$. Active players randomize independently conditional on the public history. Absorbing states are included in the state space $S$. Write $I=\{1,\ldots,d\}$, $A(s)=\prod_i A_i(s)$, and $X(s)=\prod_i\Delta(A_i(s))$. For $x\in X(s)$, write $x(a)=\prod_i x_i(a_i)$ and extend $q,g$ by expectation.

Let $m_i(s)$ be player $i$'s full-game uniform upper minmax from $s$, with independent behavioral strategies for their opponents. For each $\kappa>0$, fix a punishment for each $(i,s)$ that holds the expected $L$-stage average below $m_i(s)+\kappa$ against every response for every $L\ge H_\kappa$. A common $H_\kappa$ exists since the sets of states and players are finite. Define the unilateral cap
$$
 c_i(s,x)=\max_{a_i\in A_i(s)}
      \sum_{s'}q(s'\mid s,a_i,x_{-i})m_i(s').
$$
The inequality $m_i(s)\le c_i(s,x)$ follows by using $x_{-i}$ on the first date and restarting a $\kappa$-punishment from the observed successor. The first reward contributes at most $M/L$, and then $\kappa$ can tend to zero. Equivalently, apply this upper bound to the finite-horizon upper minmax values and take their limit. [Neyman, *Stochastic Games: Existence of the Minmax*, §1.1 and Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf#page=37)

## Theorem

Fix an honest strategy profile and its law on infinite public histories. On a realization, let $C$ be the set of states visited infinitely often and $K_s$ the set of limit points of the prescribed products along visits to $s\in C$. Suppose the following conditions hold on a surviving realization in the probability-one set specified in the proof.

1. Every $s\in C$ is live. For some $F\in[-M,M]^d$ and $\eta\ge0$, every $x\in K_s$ satisfies $c_i(s,x)\le F_i+\eta$ for all $i$.
2. A probability measure $\mu$ on the pairs $(s,x)$ with $s\in C$ and $x\in K_s$ satisfies
   $$
   \mu_S(s')=\int q(s'\mid s,x)\,d\mu(s,x),
   \qquad F_i=\int g_i(s,x)\,d\mu(s,x).
   $$
   Its state marginal can give mass zero to some recurrent states.

For every $\varepsilon>0$, one ordinary behavioral profile, initialized from any state in $C$, has honest expected average payoff within $\varepsilon$ of $F$ in each coordinate and Nash regret at most $\eta+\varepsilon$ at every sufficiently large deterministic horizon. Both the profile and the horizon threshold work simultaneously for all unilateral behavioral deviations and all starting states in $C$. Before monitoring, its prescriptions come from a finite public controller whose honest state-action occupation can be made arbitrarily close to that of $\mu$. The monitor uses public cumulative scores, and the punishments use the full-game minmax strategies.

Here a surviving event of positive probability supplies a usable realization whenever the two hypotheses hold almost surely on it. The realization can be chosen before fixing $F,\mu$ as functions of that realization. The proof establishes the recurrence facts simultaneously for every subset of the finite state space. It never conditions the game's transition or action law on survival or on an exact value of a random $F$. An empirical weak limit of state-prescription occupations automatically has the required support and balance a.s. Indeed there are finitely many states, and empirical successor counts differ from sums of their conditional probabilities by bounded-increment martingales that are $o(n)$ a.s. The empirical frequencies of current and successor states differ by at most $1/n$. The reward identity must hold on the same subsequence, as it does when the empirical average reward there tends to $F$, by the same martingale law.

## 1. Closed products crossing every recurrent cut

Let $s_t,x_t$ be the current state and its prescribed product. Conditional Borel–Cantelli gives, simultaneously for every disjoint $D,B\subset S$, equivalence a.s. between infinitely many transitions $D\to B$ and divergence of
$$
 \sum_{t\ge1}{\bf1}_{\{s_t\in D\}}q(B\mid s_t,x_t).
$$
Work on this probability-one event, which depends only on the honest law. On the chosen path $C^c$ is visited finitely often. Consequently the total predicted hazard of leaving $C$ is finite. Every $x\in K_s$ is closed on $C$, meaning $q(C^c\mid s,x)=0$, by continuity along its defining subsequence. Nonnegativity then gives $q(C^c\mid s,a)=0$ for every $a$ in its product support. Compactness ensures $K_s\ne\varnothing$ for all $s\in C$. Thus $m_i(s)\le F_i+\eta$ throughout $C$.

Fix a nonempty proper subset $D\subset C$. The path visits both sides infinitely often and eventually stays in $C$, so it makes infinitely many single-step crossings $D\to C\setminus D$. At dates with $s_t\in D$ write $p_t=q(C\setminus D\mid s_t,x_t)$ and $e_t=q(C^c\mid s_t,x_t)$. We have $\sum p_t=\infty$ and $\sum e_t<\infty$. For every $\alpha>0$, dates with $p_t>0$ and $e_t\ge\alpha p_t$ have finite total $p_t$. Hence there is an increasing subsequence with $p_t>0$ and $e_t/p_t\to0$. Pass to a further subsequence on which $s_t=s\in D$ is constant and $x_t\to x^*\in K_s$.

At each such date choose a pure tuple $a$ maximizing $x_t(a)q(C\setminus D\mid s,a)$, and make it constant by taking another subsequence. If $J=|A(s)|$, then
$$
  x_t(a)q(C\setminus D\mid s,a)\ge p_t/J>0,\qquad x_t(a)\ge p_t/J .
$$
In particular every $x_{t,i}(a_i)>0$, even when its limit is zero. Put $B_i=\operatorname{supp}x_i^*\cup\{a_i\}$. There is a common $b_0\in(0,1]$ such that every action in every $\operatorname{supp}x_i^*$ has probability at least $b_0$ under $x_{t,i}$ eventually, by finiteness. For $b\in\prod_i B_i$, a coordinate equal to $a_i$ has ratio $x_{t,i}(b_i)/x_{t,i}(a_i)=1$. On every other coordinate the numerator is at least $b_0$ and the denominator at most 1. Multiplication gives
$$
     x_t(b)\ \ge\ b_0^d x_t(a)\ \ge\ b_0^d p_t/J.
$$
If $q(C^c\mid s,b)>0$, then $e_t/p_t\ge b_0^d q(C^c\mid s,b)/J>0$ eventually, a contradiction. Thus the entire rectangle $\prod_i B_i$ is closed on $C$.

For $0<u<1$, the product $y_i(u)=(1-u)x_i^*+u\delta_{a_i}$ has exactly that rectangle as its support. It crosses the cut with positive probability because it assigns positive mass to $a$. For any chosen $\theta>0$, continuity of the finitely many caps at $x^*$ gives $c_i(s,y(u))\le F_i+\eta+\theta$ for all players provided $u>0$ is small enough. Choose one such product per proper cut. Add one member of $K_s$ at each state, including in the singleton case. In the directed graph formed by the positive transition edges of these products every nonempty proper subset has an outgoing edge. The graph is strongly connected, since the set of vertices reachable from any given vertex is closed under outgoing edges. Each product used by the graph is closed on $C$.

## 2. A finite public controller

At each $s$, assign strictly positive weights to its finite list of products from §1. The weighted transition kernel has the strongly connected graph just constructed. Its invariant probability $\pi^0$ is strictly positive. The state-product occupation $\nu$ given by $\pi^0(s)$ times those local weights is balanced. For $0<\lambda<1$,
$$
     \mu^\lambda=(1-\lambda)\mu+\lambda\nu
$$
is balanced, gives every state positive mass, and induces an irreducible averaged kernel. Its reward differs from $F_i$ by at most $2M\lambda$. These weights specify occupation frequencies. Implementing them requires no public lottery.

At every $s$ of positive $\mu_S$-mass, replace its conditional law under $\mu$ by a finite mixture of products in $K_s$ with the same mean vector $(x(a))_{a\in A(s)}$. Such a mixture exists by compactness of $K_s$, continuity and Carathéodory's theorem. It preserves the entire state-action law and hence the rewards and transitions. Additional finitely many continuous tests on prescriptions can be included among the coordinates if desired. Keep the exploration products of $\nu$ explicitly. The conditional weights of the resulting $\mu^\lambda$ are positive on finite lists $x_{sk}$. Approximate the weights at each state by positive rational weights $w_{sk}$ summing to one. The new kernel
$$
      P(s,s')=\sum_k w_{sk}q(s'\mid s,x_{sk})
$$
has the same directed edges and is irreducible. Its invariant probability $\pi$ depends continuously on these weights at the chosen kernel. Indeed every subsequential limit of invariant probabilities is invariant for the limiting kernel, whose invariant probability is unique. Thus, given any $\beta>0$, choose $\lambda$ small and then the rational weights close enough to have
$$
       b_i=\sum_{s,k}\pi(s)w_{sk}g_i(s,x_{sk}),\qquad |b_i-F_i|\le\beta .
$$
The same two approximations give any prescribed accuracy on the finite state-action occupation.

Give state $s$ a periodic list, of length $L_s$, in which mode $k$ occurs $L_s w_{sk}$ times. On each visit to $s$, play the next prescription in its list and advance that state's counter. All counters are public and taken modulo $L_s$. At every date the strategic players use independent private draws from the current product. The number of uses of mode $k$ in any first $v$ visits to $s$ differs from $v w_{sk}$ by at most $L_s$. This holds from every initial phase. Under honest unmonitored play, for every pure tuple the empirical number of plays in each mode differs from its prescribed expected count by $o(n)$ a.s., by the bounded martingale strong law. The same law holds for transition counts. Therefore every subsequential empirical state law $p$ satisfies $pP=p$ and equals $\pi$. It follows that empirical state-action frequencies converge a.s. to $\pi(s)\sum_k w_{sk}x_{sk}(a)$ and empirical payoffs to $b$. Honest expected averages converge by bounded convergence, uniformly across the finitely many possible starting states and phases.

**Exact honest occupation.** If an exact almost-sure limit is wanted before monitoring, concatenate the finite controllers above. For controller $j$, take cap slack at most $1/j$ and limiting state-action frequencies within $1/j$ of the target in maximum norm. Almost-sure convergence from the finite set of starting states gives a deterministic $D_j\ge1$ such that, with probability at least $1-2^{-j}$, the empirical occupation of every initial segment of length at least $D_j$ is within $2/j$ of the target. Initialize its counters anew on entry into phase $j$. Precompute these $D_j$, and choose deterministic phase lengths $n_j\ge D_j$ with total time $S_j=\sum_{\ell\le j}n_\ell\ge(j+1)D_{j+1}$. Every phase starts in $C$, so its conditional failure probability is at most $2^{-j}$. By Borel–Cantelli, only finitely many phases fail almost surely. At phase endpoints the total empirical frequency then tends to the target by weighted averaging, since the initial finitely many stages have vanishing weight and the errors $2/j$ tend to zero. Within phase $j$, an initial segment of length below $D_j$ has weight at most $D_j/S_{j-1}\le1/j$ for $j\ge2$. Longer initial segments have error at most $2/j$ in every successful phase. This gives the same limit at every date and produces the exact reward $F$ almost surely. The same construction gives weak convergence to $\mu$ on state-product pairs by matching the first $j$ members of a fixed countable convergence-determining family of continuous tests in controller $j$, and choosing $D_j$ to handle these tests simultaneously. Such a family exists on the compact metric space $\bigsqcup_{s\in C}\{s\}\times X(s)$, and each fixed test is eventually included in every phase.

## 3. Public monitoring with player-specific scores

Choose a slope $v>0$, an intercept $B>0$, and an alarm date $\tau$ as follows. Until the first alarm, for every possible state $s$, mode $k$, tuple $a\in A(s)$, and player $j$, track the cumulative sum $D_{ska,j}(n)$ of the increments
$$
 {\bf1}_{\{(s_t,k_t)=(s,k)\}}
 \left(\prod_{\ell<j}{\bf1}_{\{a_{t,\ell}=a_\ell\}}\right)
 \left({\bf1}_{\{a_{t,j}=a_j\}}-x_{sk,j}(a_j)\right)
 \left(\prod_{\ell>j}x_{sk,\ell}(a_\ell)\right).
$$
If any realized action is outside its prescribed support, stop and name its actor. This has priority over any score alarm. If all actions are supported, stop at the first $n$ with $|D_{ska,j}(n)|>B+vn$ for any score and name the corresponding player. Fix a deterministic priority order for ties and multiple unsupported actors. From the following date, the other players restart the named player's $\kappa$-punishment from the actual successor. Scores freeze after the alarm.

Each score belonging to an honest $j$ is a martingale under any unilateral deviation by another player. Before the alarm, conditional on the public past and the other players' current actions, $j$'s current indicator has the displayed prescribed mean by independence. Whether a stage starts before an earlier alarm is predictable, so freezing preserves this martingale property. Each increment has absolute value at most one. If $J_0$ is the total number of scores, Azuma's inequality and a union bound give for all honest players together
$$
  \Pr(\text{some honest player's score ever exceeds its boundary})
  \le 2J_0\sum_{n\ge1}\exp[-(B+vn)^2/(2n)]
  \le \frac{2J_0 e^{-Bv}}{e^{v^2/2}-1}.
$$
For fixed $v$, choose $B$ large enough to make this at most any given $\alpha>0$. The same bound controls every honest alarm when all players comply. Under a unilateral deviation it bounds the probability of a wrong label, since an honest player uses only supported actions with probability one.

## 4. Flow control through the first alarm

Fix player $i$, any unilateral behavioral deviation and any horizon $N$. Let $T=\min(\tau,N)$, including the alarm stage in the initial segment. Set $\tau=\infty$ if no alarm occurs. For $s\in C$, define $\bar g_i(s)=\sum_k w_{sk}g_i(s,x_{sk})$. The finite irreducible kernel $P$ admits a bounded solution
$$
             h_i-Ph_i=\bar g_i-b_i .
$$
Indeed the kernel of $I-P$ consists of constants by the maximum principle and irreducibility. Its image has codimension one and is contained in the subspace of vectors with zero $\pi$-mean, hence equals that subspace. Extend $h_i$ by zero to $C^c$. Define
$$
 d_i(s,a)=g_i(s,a)+\sum_{s'}q(s'\mid s,a)h_i(s'),\qquad
 u_i(s,k)=\sum_a x_{sk}(a)d_i(s,a)-h_i(s)-b_i .
$$
For each $s$, $\sum_k w_{sk}u_i(s,k)=0$. Consequently complete periods of the prescribed list cancel on every realized sequence of visits to $s$. In particular,
$$
 \left|\sum_{t\le T}u_i(s_t,k_t)\right|
        \le U_i,\qquad U_i=\sum_{s\in C}L_s\max_k|u_i(s,k)|.
$$
This estimate includes the last prescription even if the action on that date was unsupported.

Summing all players' score increments for fixed $(s,k,a)$ telescopes the replacements of the prescribed coordinate probabilities by the realized indicators. The result is
$$
 \sum_j D_{ska,j}(T)=
     \sum_{t\le T}{\bf1}_{\{(s_t,k_t)=(s,k)\}}
                       ({\bf1}_{\{a_t=a\}}-x_{sk}(a)).
$$
No score had exceeded its boundary before $T$, and its last increment has absolute value at most one. Thus each right-hand side has absolute value at most $d(B+vT+1)$. Write $C_i=d\sum_{s,k,a}|d_i(s,a)|$.

The sum through $T$ of
$$
   h_i(s_{t+1})-\sum_{s'}q(s'\mid s_t,a_t)h_i(s')
$$
has mean zero. In fact $\{t\le T\}$ is decided before the stage starts, and the displayed difference has conditional mean zero given the current actions and past. Subtract $b_i$ from each stage reward, add the telescoping difference $h_i(s_{t+1})-h_i(s_t)$, and use the preceding three bounds to obtain
$$
 \mathbb E\sum_{t\le T}g_i(s_t,a_t)
 \le (b_i+C_i v)\mathbb E T+K_i,\qquad
 K_i=U_i+2\|h_i\|_\infty+C_i(B+1).
$$
The bound holds for every deviation despite its possible effect on the duration of the initial segment and the frequencies of visits to states.

## 5. Punishment and the uniform estimate

Write $L=N-T$. On a supported alarm the next state lies in $C$ almost surely, so $m_i(s_{T+1})\le F_i+\eta$, including after conditioning on the alarm. On an unsupported alarm under a unilateral deviation the named player is the deviator almost surely. At date $t$, conditional on no previous alarm, the past, and the deviator's current unsupported action, the other current actions still have their prescribed product law. The priority rule identifies this alarm without inspecting those other actions or the successor. Therefore the expected successor minmax on this event is at most $c_i(s_t,x_{s_tk_t})\le F_i+\eta+\theta$. This expected bound remains valid when multiplied by $N-t$ and summed over $t\le N$. It avoids selecting a favorable successor by conditioning on its realization.

For $L\ge H_\kappa$ a correctly assigned punishment earns the deviator at most $L(m_i(s_{T+1})+\kappa)$ in conditional expectation. For shorter remainders an additive $2MH_\kappa$ covers the excess, and a wrong label costs at most $2MN$ times its indicator. Consequently the continuation earns at most
$$
     (F_i+\eta+\theta+\kappa)\mathbb E L+2MH_\kappa+2MN\alpha .
$$
Combining this with the prefix bound gives the following upper bound on the deviator's expected average, simultaneously for all deviations:
$$
 F_i+\max\{\beta+C_i v,\ \eta+\theta+\kappa\}
           +2M\alpha+(K_i+2MH_\kappa)/N .
$$
Honest play coincides with the unmonitored controller until its first alarm. A coupling and the uniform convergence in §2 therefore place its expected average within $\beta+2M\alpha+o_N(1)$ of $F_i$. To obtain the theorem, choose $\theta,\kappa,\beta$ small, fix the resulting controller, then choose $v$ small enough for all $C_i v$, then $\alpha$ small and $B$ accordingly. Finally increase $N_0$ so the displayed remainders are small for every $N\ge N_0$. More explicitly, each of $\theta,\kappa,\beta,\max_i C_i v,2M\alpha,(K_i+2MH_\kappa)/N,|o_N(1)|$ may be bounded by $\varepsilon/10$ in that order. The deviator's excess above the honest payoff is then at most $\eta+\varepsilon$, and the honest approximation error is at most $\varepsilon$. $\square$

The conclusion applies from each state of the selected recurrent set. It leaves the existence of such a surviving path and occupation in the original equilibrium problem as a separate hypothesis. The finite-memory assertion concerns the controller that generates the occupation. The cumulative monitoring scores and the punishments are ordinary history-dependent strategies.

## Why the probability-one qualification matters

In live states $L,R$, two passive players receive $1_{\{L\}},1_{\{R\}}$. A third player always receives zero and chooses Stay or Try. A trial moves to the other live state or absorbs at zero with equal probabilities. The passive players' minmax values are zero because the controller can try on every date until absorption.

Prescribe trial probability $1/(t+1)$. Every finite prefix of a path that tries on square dates, always switches successfully, and stays otherwise has positive probability. This particular infinite path has probability zero. Its only limit prescription is Stay in both states, and the linearly growing alternating intervals give each state asymptotic weight $1/2$. Its balanced occupation and all its caps meet the displayed numerical hypotheses.

From $L$, at each date $t$ the probability of being at $R$ is at most the probability that the first trial before $t$ succeeded. The latter equals the probability that the first trial before $t$ failed, which is at most the probability of being absorbed at $t$. This applies to every behavioral profile, by conditioning on the date of the first trial. Hence every expected horizon payoff from $L$ satisfies $x_1+2x_2\le1$. From $R$, it satisfies $2x_1+x_2\le1$. The candidate $(1/2,1/2,0)$ violates both inequalities. On the displayed null path, the predicted risk of leaving the live set has divergent sum despite perpetual survival.
