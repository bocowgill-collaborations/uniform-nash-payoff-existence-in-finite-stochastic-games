# Uniform subgame perfection with strategic return and exit excursions

A terminal subgame-perfect equilibrium of an ordinary quitting game can be played at successive visits to one physical state. The transfer allows strategic choices and variable duration between visits. It preserves the limiting horizonwise best-response value at every recorded history.

## The physical game and its quitting game

Fix an anchor state $s$, a set $S_R$ of return states, a set $S_E$ of exit states, and permanent absorbing states. At the anchor each player has one Quit action and a nonempty finite set of safe actions. A joint safe action leads to $s$ or to $S_R$. A nonempty set of quitters leads to $S_E$ or directly to an absorber. In $S_R$ play stays in $S_R$ until its first return to $s$. In $S_E$ play stays in $S_E$ until absorption. Allow arbitrary finite action sets, rewards, and transition laws within the two sets. Assume a uniform bound $D$ on the expected number of stages to return or absorption, respectively, from every state of either set under all joint behavioral policies. In particular, every such excursion ends almost surely.

Choose a stationary profile $\beta$ on $S_E$ that is Nash from every state for the expected permanent prize. Such a profile exists. In the discounted game with zero rewards on $S_E$, stationary discounted Nash products exist by Kakutani on the one-stage maximizing simplexes with the product's own discounted values as continuation values. Their Bellman inequalities hold against arbitrary behavioral deviations by iteration. For normalized discount $\lambda$, a discounted payoff differs from the expected permanent prize by at most $M\lambda D$, where $M$ bounds absolute rewards. The terminal evaluation is continuous along converging stationary profiles, also with any fixed unilateral behavioral deviation. Truncation after $m$ stages gives error at most $M D/m$, and the truncated expectations are continuous finite sums. A limit of discounted equilibria as $\lambda\downarrow 0$ gives $\beta$. Its stationarity gives the same terminal comparison after every recorded history in $S_E$.

For a nonempty quitter set $Q$, let $R(Q)$ be the mean permanent vector when the observed anchor tuple is followed by $\beta$. Assume this vector depends only on $Q$. This is automatic with one safe label per player or when the exit successor law at the anchor depends only on the set of quitters. The law itself may vary with the safe labels. Since $\beta$ is Nash from every entry into $S_E$, conditional on any observed anchor tuple, an inner deviation cannot improve the deviator's expected terminal prize over $R_i(Q)$.

We next define the perpetual-Wait vector $c$ using the finite safe subgame on $\{s\}\cup S_R$, with Quit unavailable at $s$. It has a stationary product $x$ and a vector $c$ with the following properties. Its honest expected average tends to $c$ from every safe state. Against $x_{-i}$, every unilateral behavioral policy has expected total reward at most $n c_i+O(1)$ over $n$ safe stages. Moreover, there is a bounded bias giving this upper comparison at each pure action, so it can be applied up to a random first quit.

To prove these properties, consider any stationary safe product $y$. Let $c_i(y)$ be the expected total receipt from $s$ to the next visit to $s$, divided by the expected length of this cycle. Each cycle has at least one stage and expected length at most $D+1$. Define $b_i^y(s)=0$ and define $b_i^y(z)$ for $z\in S_R$ as the expected total of $g_i-c_i(y)$ until hitting $s$. Conditioning on the first stage gives
$$
g_i^y(z)-c_i(y)=b_i^y(z)-(P_y b_i^y)(z).
$$
The equation at $s$ follows from the definition of the cycle ratio. The biases are bounded uniformly by $2MD$. Discounted summation of this equation bounds the difference between the normalized discounted value and $c_i(y)$ by $2\lambda\lVert b_i^y\rVert_\infty$ at any state.

The cycle ratio is continuous in $y$. Indeed, the return-time assumption gives a uniform geometric tail. Markov's inequality gives probability at most $1/2$ of still being away from $s$ after $\lceil 2D+2\rceil$ stages. Apply the same bound conditionally in successive blocks on survival. Cycle lengths and cycle totals therefore have uniformly vanishing expected truncation errors. Now take a limit $x$ of stationary discounted equilibria of the safe game, which exist by the same maximizing correspondence. The uniform discounted estimate and continuity give
$$
c_i(x)\ge c_i(y_i,x_{-i})
$$
for each stationary safe deviation $y_i$. Write $c_i=c_i(x)$.

Against the fixed $x_{-i}$, let $g_i(z,a_i)$ and $P_i(z,a_i)$ denote the safe one-stage expectation and successor law. There is a bounded $b_i$ with
$$
g_i(z,a_i)-c_i\le b_i(z)-P_i(z,a_i)b_i
\tag{1}
$$
for all pure safe actions. Otherwise the finite alternative for linear inequalities produces a nonnegative state-action array $\xi$ satisfying flow balance and $\sum_{z,a_i}\xi(z,a_i)(g_i(z,a_i)-c_i)>0$. Normalize it to mass one and normalize its state rows to recover a stationary safe deviation. Its state marginal is invariant. Under every stationary safe profile all states hit $s$ almost surely, so there is a unique recurrent class, containing $s$, and a unique invariant distribution. Multiplying the displayed Poisson equation for this deviation and its fixed rivals by that invariant distribution identifies its mean with the cycle ratio. The array's positive centered receipt would therefore contradict stationary optimality of $x_i$. This proves (1). The bias $b_i^x$ gives the honest equality.

The resulting ordinary quitting game has safe flow $c$ on perpetual play and terminal prizes $R(Q)$. A macro calendar $\sigma$ is a sequence of independent quit products, one per anchor visit while the game remains live. This is the full behavioral strategy space of the ordinary binary quitting game, since unanimous Wait is its only live action history. Define $U_i(k)$ as the honest terminal payoff beginning at visit index $k$, assigning $c_i$ if there is never a quit. Define $W_i(k)$ as the supremum of this terminal payoff over unilateral macro continuations against $\sigma_{-i}$.

## The physical prescription and its limiting comparisons

At each anchor visit draw the macro quit decisions independently. A player whose decision is Wait independently draws its safe label from $x_i(s)$. Within $S_R$ use $x$, and within $S_E$ use $\beta$. Advance the calendar by one on each unanimous safe action at the anchor. At a history in $S_R$, the current position is the next anchor index already determined by the recorded safe actions. From a start in $S_R$ with no previous anchor visit, the calendar starts at index zero on the first arrival. These rules use only the public history and apply equally to zero-probability histories.

Fix a feasible history $h$ ending at the anchor or in $S_R$, with pending index $k$. With dates counted from $h$, let $T$ be the physical date of the first nonempty quitting action at the anchor, or $\infty$ if absent. Write $Z_i$ for its eventual realized permanent prize when $T<\infty$. For an $N$-stage comparison, extend the deviation arbitrarily after $N$ so $Z_i$ is defined. The credited average is
$$
C_i^N=c_i+\frac{(N-T+1)_+}{N}(Z_i-c_i),
\tag{2}
$$
where the added term is zero when $T=\infty$. Before $T$ the comparison credits $c_i$. From $T$ onward it credits the eventual prize, even during the exit excursion.

At a safe anchor stage, condition on the deviator's own action and on all rivals choosing Wait. The rivals' safe labels still have law $x_{-i}(s)$ by independence. Thus (1) holds conditionally through that stage. It also holds at each return state. The expected bias drops telescope through the safe prefix up to date $T-1$ or $N$, whichever comes first. The discrepancy from dating the prize at the first Quit has expected total absolute value at most $2M(D+1)$, since the exit excursion has conditional expected duration at most $D+1$ under every continuation. Consequently for every physical unilateral deviation,
$$
\gamma_i^N(h,\tau_i,\sigma_{-i}^{\rm phys})
\le \mathbb E[C_i^N]+\frac{2\lVert b_i\rVert_\infty+2M(D+1)}{N}.
\tag{3}
$$
When the deviator also uses the safe labels of $x_i$ whenever it waits and follows $x_i$ in $S_R$, the bias equality gives the corresponding two-sided estimate with $b_i^x$. This includes honest play.

A physical unilateral deviation can use the whole excursion record to choose whether to quit. For any fixed number of anchor visits, average its conditional quit probabilities over physical histories consistent with the macro history. These conditional probabilities define a macro behavioral deviation. The macro rivals use the same independent product at every physical history with the same visit index, so the law of the first quitting index and quitter set up to that number of visits agrees in both games. If a quit occurs, the physical expected prize for the deviator conditional on that anchor history and action is at most $R_i(Q)$ by the terminal branch comparison. If the deviator follows $\beta_i$ inside the branch, it equals $R_i(Q)$.

### Upper bound uniform over horizon-dependent deviations

Write $q_r$ for the probability of at least one rival quit at the $r$th pending macro visit, with $r=1$ referring to calendar index $k$. Let $J$ be the first macro visit with a nonempty quitter set. Up to the earlier of a quit and completion of $K$ unanimous-Wait rounds, the expected physical duration is at most
$$
L_K=(K+1)(D+1).
$$
This includes an unfinished return excursion at $h$. The bound applies to all physical deviations by conditioning separately on entry into each excursion.

If $\sum_{r\ge1}q_r=\infty$, then $\Pr(J>K)\le\prod_{r=1}^K(1-q_r)\to0$ uniformly over deviations. On $J\le K$, replacing (2) by the prize changes the expected comparison by at most $2ML_K/N$. On $J>K$, the credited average is bounded by $M$. Compare with a macro deviation matching the first $K$ visits and then waiting. Its tail payoff is at least $-M$, so
$$
\mathbb E[C_i^N]\le W_i(k)+2M L_K/N+2M\prod_{r=1}^K(1-q_r).
\tag{4}
$$

If $\sum_{r\ge1}q_r<\infty$, put $\delta_K=\sum_{r>K}q_r$ and $m_i=\max\{c_i,R_i(\{i\})\}$. Conditional on reaching the tail, couple the actual law to one in which rivals always choose Wait there, keeping their safe labels and inner prescriptions. Up to the first actual rival quit the two laws agree. The probability of any such quit is at most $\delta_K$ by conditioning on reached visits and summing their hazards. Under the suppressed law the credited residual average is at most $m_i$ in expectation at every residual horizon. At an own quit the weight on $Z_i$ in (2) is already determined by the entry date, and the conditional mean of $Z_i$ is at most $R_i(\{i\})$. If the deviator never quits, the credit stays at $c_i$.

It follows that the tail residual under the actual law is at most $m_i+2M\delta_K$. The virtual macro deviation that matches the first $K$ visits and then always waits or quits immediately, whichever attains $m_i$ under suppression, gives at least $m_i-2M\delta_K$ on that same macro tail. For the earlier physical prefix, crediting the tail payoff or a first-$K$ prize for the entire horizon instead of after the corresponding physical date has expected upper error at most $2ML_K/N$. This also covers paths whose prefix outlasts $N$, since their error is bounded by $2M$ times the prefix length truncated at $N$, divided by $N$. Hence
$$
\mathbb E[C_i^N]\le W_i(k)+2M L_K/N+4M\delta_K.
\tag{5}
$$
Equations (3)–(5) first allow $N\to\infty$ with $K$ fixed and then allow $K\to\infty$. All bounds hold for deviations chosen separately for each $N$. The summable case is where a player may keep the game live at will. Its possible tail return is accounted for by $m_i$, including both continued flow and the option to quit.

### Honest convergence and the reverse bound

Lift any fixed macro unilateral strategy by using $x_i$ on all safe choices and $\beta_i$ within every exit excursion. Its macro law agrees with the original law. Every finite number of returning rounds completes almost surely. Thus $T$ is finite almost surely on any event of a finite macro quit. The bounded credit in (2) converges to the eventual prize on a quit and to $c_i$ otherwise. Bounded convergence and the two-sided bias bound give convergence of the physical average to the macro terminal payoff. This applies to honest play and to each fixed macro deviation. Taking the supremum over such deviations for the lower bound, and using (3)–(5) for the upper bound, proves
$$
\lim_{N\to\infty}\gamma_i^N(h,\sigma^{\rm phys})=U_i(k),
\qquad
\lim_{N\to\infty}\sup_{\tau_i}
\gamma_i^N(h,\tau_i,\sigma_{-i}^{\rm phys})=W_i(k).
$$
At a history already in $S_E$, the expected time until absorption is at most $D$ under every deviation. The honest and deviating finite averages each differ from their terminal comparisons by at most $2MD/N$. Terminal optimality of $\beta$ bounds continuation regret there by $4MD/N$. Absorbing histories have fixed receipts.

## Consequence for FC #7960

The exact target holds whenever the reduced game has macro terminal profiles whose regret tends to zero uniformly over their live histories. In particular this applies to every reduced game with at most four players and to reduced games of any size satisfying the global chain test. The latter includes the five-player collision-penalty family for every fixed finite penalty. [Four-player theorem](uniform-subgame-perfection-solo-cycles.md) · [Global chain test](uniform-subgame-perfection-global-selection.md)

The lift makes the limiting physical continuation regret at any safe history exactly the corresponding macro terminal regret. Select a subsequence of the bounded honest root payoff vectors as the macro regrets go to zero and fix its limit $v$. The honest limit at a safe initial state is the macro initial value $U(0)$. At exit and absorbing initial states it is the fixed expected prize of $\beta$ and the permanent receipt, respectively.

For any $\varepsilon>0$ select one member of this subsequence with limiting regret below $\varepsilon/2$ and limiting root payoffs within $\varepsilon/2$ of $v$. The limits above supply a cutoff at each history that works for all $N$ beyond it and every unilateral behavioral deviation. The maximum cutoff across the finitely many original starts gives the root threshold and can be increased to ensure the payoff approximation. With a periodic macro calendar, the finite state and phase suffice for the continuation laws, so a common threshold also works over all histories. $\square$

## A priced test for fallible attempts

The same comparison covers a conditional extension in which an attempted round can return to the anchor. At the anchor the macro actions are Wait and finitely many attempt labels. A joint safe action still launches a return-only excursion using the safe profile $x$ from above. A nonempty attempted tuple $a$ launches an excursion which ends at either an absorber or the anchor, with the same uniform bound $D$ on remaining duration. The observed anchor tuple specifies the branch, even if different branches share physical states.

For each such tuple fix a branch profile $\beta^a$ and start it afresh on each invocation. Suppose, from every feasible history within its branch, it is terminal Nash for two return vectors $-M\mathbf 1$ and $M\mathbf 1$, with the true prize on absorption. It is then terminal Nash at every return vector in this box. For each unilateral deviation its payoff difference is affine in its coordinate of the return vector, so the two endpoint inequalities suffice. Suppose also that the branch has absorption probability at least $\rho>0$ from entry against any single deviator. These conditions allow the deviations to change both the return probability and the prize on exit.

Use the honest endpoint law under $\beta^a$ as the macro hazard and mean prize table. If there are several safe labels per player, require that the honest hazard and unconditional expected prize contributions depend only on the macro tuple. A failed attempt advances the macro visit index. Consider a macro profile depending only on that index, irrespective of the past failed tuples. Deviations may use all observations.

The honest and best-response values $U_i(k),W_i(k)$ now use the terminal evaluation of this fallible macro game, including $c_i$ on perpetual play. The best-response value satisfies an exact Bellman equality at visit $k$. For each own action take the immediate prize on absorption and $W_i(k+1)$ on survival, average over the prescribed rival product, and maximize. One direction follows by bounding every suffix by its supremum. The other follows by appending an arbitrarily accurate reply at the next visit. Thus the actual expected prize on physical absorption, or the quote $W_i(k+1)$ on physical return, is at most $W_i(k)$ under any unilateral physical policy for that round. To see this first apply branch optimality at the quote $W_i(k+1)$ and then apply the macro Bellman inequality. Iteration bounds the expected prize on absorption through any fixed number of rounds plus the last quote on survival. The honest recursion uses $U_i$ and equality.

The expected number of attempted rounds is at most $1/\rho$. Conditional on entering each, its chance of being the absorbing round is at least $\rho$, and there is at most one absorbing round. Thus the expected total duration of attempted rounds is at most $(D+1)/\rho$. Credit the realized prize beginning at the entry of the absorbing round, and credit $c_i$ before then, including throughout failed attempts. On the safe stages use (1). On attempted stages charge both the flow discrepancy and the bias increment by $2M+2\|b_i\|_\infty$ per stage. The bias telescopes after putting these increments back, so the error in the average is $O(1/N)$ uniformly over deviations. The same two-sided bound applies under honest safe play. Dating a successful branch's prize at entry makes its remaining-horizon weight depend only on the entry date, even when the prize and exit duration are correlated.

Let $q_r$ now be the chance of a rival attempt at the $r$th pending visit. If its sum diverges, survival after $K$ rounds is at most $\prod_{r\le K}(1-\rho q_r)$ under every deviation. The first $K$ rounds take expected duration at most $L_K$, as above. Replacing the credited average by the prize on success through those rounds costs at most $2ML_K/N$. On survival the bounded receipt and the last quote differ by at most $2M$. The iterated inequality at $W_i$ thus gives the analogue of (4).

If the rival hazard sum is finite, suppress rival attempts after the first $K$ rounds at a cost at most $2M\delta_K$ in expected credited residual average. Let $s_i$ be the best own conditional solo prize in the macro table and put $m_i=\max(c_i,s_i)$. For any unilateral policy inside a solo attempted branch, write $E$ for absorption in that branch. Optimality of $\beta^a$ at the return quote $m_i$ gives
$$
\mathbb E[\mathbf1_E(Z_i-m_i)]\le 0
$$
since that inequality holds for the honest solo branch. Multiply by the nonnegative remaining-horizon weight at entry and sum over attempted rounds. At most one succeeds, and $c_i\le m_i$, so the suppressed credited residual average is at most $m_i$. In the macro game without rival attempts the player can earn $c_i$ by always waiting, or $s_i$ by repeating a best solo label until success. Its continuation value in the actual macro tail is at least $m_i-2M\delta_K$ by the same coupling. Applying the iterated inequality with this last quote bounds the credited physical average by $W_i(k)+2ML_K/N+4M\delta_K$. A player without a solo label uses $m_i=c_i$.

These bounds prove the upper limit. Honest convergence and the reverse bound follow by implementing fixed macro strategies with the prescribed interior profiles, as above. At an already begun attempted branch the two limiting values are its honest branch evaluations with return quotes $U_i(k+1)$ and $W_i(k+1)$, respectively. The first follows by conditioning on the branch endpoint. For the second, use branch optimality at $W_i(k+1)$ and condition on the endpoint, with an expected prefix of length at most $D$. A short residual after return contributes at most a fixed cutoff times $2M/N$. For the lower bound follow the branch profile and then take a nearly optimal fixed macro reply on return. Replacing the return quote $U_i(k+1)$ by $W_i(k+1)$ raises the branch value by at most the macro regret at that slot. Consequently the same regret bound applies at every interior branch history. Initial states already inside such excursions may be assigned a branch with the same properties, with return starting at index zero.

This is a transfer criterion. Uniformly proper exit branches that always absorb meet its price requirement automatically. For a branch with a genuine chance of returning, the comparison depends on the macro best-response quote. A branch profile selected at another quote requires a separate test there.
