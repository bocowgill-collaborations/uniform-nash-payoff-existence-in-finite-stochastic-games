# A finite quitting game with a nonsemialgebraic uniform Nash payoff set

**Theorem.** A ten-player finite quitting game with integer receipts has a nonempty set of ordinary uniform Nash payoffs that is nonsemialgebraic, even allowing arbitrary real coefficients. Its intersection with a supporting hyperplane is exactly the graph of the two-clock continuation values. The payoff set is not even a countable union of semialgebraic sets. An eleven-player variant forces gradual absorption directly on the corresponding section.

There is one live public state, independent simultaneous quit/wait moves, and public observation of all realized actions. A first nonempty coalition of quitters fixes the permanent reward. All-wait play receives the live flow at each date. Absorbing initial states have fixed payoffs under every profile. Write $E$ for the set of payoffs from the live state satisfying the FC uniform-equilibrium definition. For each tolerance one profile must work against every unilateral behavioral deviation at all sufficiently large horizons.

## The ten-player game and its supporting hyperplane

Use nine players indexed by $(k,l)\in(\mathbb Z/3)^2$ and an observer $o$ who can also quit. Column $i$ of $C_g$ gives $g$ to $i+1$, $-1$ to $i-1$, and zero to $i$. If $(i,j)$ quits alone, pay

$$
r_{kl}(\{(i,j)\})=(C_2)_{ki}+(C_3)_{lj},\qquad
r_o(\{(i,j)\})=1+\mathbf1_{\{(i,j)=(0,0)\}}.
$$

On a solo quit by the observer each of the nine other players receives $-1$, and the observer receives zero. All simultaneous quits pay the zero vector. All live flows are $-1$. Every player's own solo receipt is zero. Define $W(b)=\sum_{kl}b_{kl}$. Every good absorption (one joint-index player quits alone) has $W=3(2-1)+3(3-1)=9$. The observer's solo quit and perpetual waiting give $-9$, and simultaneous quits give zero. Consequently $W\le9$ on every terminal payoff and on $E$.

We use the geometric result for the displayed singleton matrix $A$. The bounded solutions of

$$
v'=v-Aq,\qquad v\ge0,\qquad q\in\Delta_{10},\qquad v_iq_i=0
$$

have as their possible initial points precisely a compact graph $\Gamma$. On this graph two three-phase clocks have periods $3\log 2,3\log 3$. Each joint-index stock is the sum of two nonnegative clock coordinates. One joint-index player is scheduled at almost every time, its stock is zero, and the observer's stock is the discounted integral of its receipts from those two clocks. Conversely every phase pair starts such a path. In particular $W=9$ on the graph. Its open straight section in the second clock's stock coordinate $1<z<3$ has infinitely many distinct derivative jumps at rational points $3^{3n}/2^{3m}$, of size $-3^{-3n}$. This rules out semialgebraicity. The proof includes arbitrary measurable rates, reconstruction of the two clocks from the stocks, and uniqueness of the observer's value. [Two-clock theorem, §§1–4](semialgebraic-continuation-counterexample.md)

## Every equilibrium on the section gives a bounded path

Fix $b\in E$ with $W(b)=9$. Take witnesses of regret $\varepsilon_n\downarrow0$. Under any fixed profile, including one with a fixed unilateral deviation, the stage reward converges pathwise to its permanent receipt on absorption and to the live flow on perpetual waiting. Bounded convergence of the averages gives terminal honest values $b_n\to b$, with terminal regret at most $\varepsilon_n$ against every deviation for the $n$-th profile. Since $W(b_n)\to9$, the total honest probability of simultaneous exits, observer solos and perpetual waiting tends to zero.

The following extraction treats dates having large solo exit probabilities. It specializes the earlier proof for vanishing collision mass to the present all-zero collision table. [Earlier extraction](necessary-simultaneous-quits.md#extracting-a-continuous-path-without-assuming-small-individual-quit-probabilities) · [Asymmetric formulation](asymmetric-simultaneous-quitting.md#from-approximate-nash-play-to-a-continuous-path)

Suppress $n$ temporarily. Write $S_t$ for the probability of reaching date $t$, $p_i(t)$ for the honest conditional probability that $i$ quits, $U_i(t)$ for its honest conditional terminal payoff, $u_{-i}(t)$ for the conditional probability some rival quits, and $\rho$ for the total collision probability. A reply that follows honesty until the beginning of $t$ and quits there earns zero upon reaching $t$, regardless of the others. Thus $S_tU_i(t)\ge-\varepsilon_n$. There is also a cumulative inequality

$$
\sum_t S_t p_i(t)\,U_i(t)_+\ \le\ \varepsilon_n. \tag{1}
$$

Indeed, privately draw $i$'s honest planned first quitting date along the all-wait history. If that date $t$ arrives with $U_i(t)>0$, discard the prescribed quit and resample the honest continuation starting at $t$, including its current mixed action. The payoff conditional on this switch rises from zero to $U_i(t)$. The switch events are disjoint, have probabilities $S_t p_i(t)$ at the selected dates, and do not change the distribution of future rival draws given survival. This device defines a distribution over first intended quit dates, realizable by ordinary behavioral hazards conditional on surviving. Thus it respects independent randomization. No off-path equilibrium assumption enters (1).

Stretch date $t$ over $[1-S_t,1-S_{t+1}]$, assigning each coalition's unconditional exit mass uniformly on that interval. Ignore null intervals and allocate the residual interval to perpetual waiting. The cumulative mass functions of these finitely many outcome types are nondecreasing and 1-Lipschitz and sum to $x$ on $[0,1]$. Extract a subsequence converging uniformly. Only the nine good singleton measures have nonzero limits, with densities $p_j(x)\ge0$ summing to one almost everywhere. Set the observer density to zero. Let $F_i(x)$ be the interpolated future receipt numerator, the integral of the receipts of all remaining masses, and let $V_i(x)=F_i(x)/(1-x)$. These numerators converge uniformly to $\int_x^1(Ap(y))_i\,dy$. Denote the normalized limit by $V_i^*(x)$ for $x<1$. The convergence of normalized values is uniform on each $[0,1-\kappa]$, $0<\kappa<1$. At date boundaries the numerators are $S_tU_i(t)$. They are affine between boundaries and on the residual interval ending at zero. Hence their limit and $V_i^*$ are nonnegative.

To prove complementarity inside a date interval, its numerator at fraction $\theta$ is $S_t(U_i(t)-\theta e_i(t))$, where $e_i(t)$ is the conditional expected receipt contributed by absorption on the date, inclusive of its probability. In absolute value $e_i(t)$ is bounded by $M u_{-i}(t)$ for a uniform reward bound $M$, since own solo quit pays zero. Let $\mu_i$ assign the interpolated solo-$i$ masses. Its mass on this cell is at most $S_t p_i(t)$. At $x\le1-\kappa$ we obtain

$$
\int_{[0,1-\kappa]} (V_i)_+\,d\mu_i
\ \le\ \kappa^{-1}\sum_t S_t p_i(t)\bigl(U_i(t)_++M u_{-i}(t)\bigr)
\ \le\ (\varepsilon_n+M\rho)/\kappa. \tag{2}
$$

The sum $\sum_t S_t p_i(t)u_{-i}(t)$ counts the probability of a collision involving $i$, using independence at each live date. The residual cell has no solo mass. The normalized values converge uniformly and the limiting measures have no atoms, so the left side tends to $\int_0^{1-\kappa}(V_i^*)_+p_i\,dx$. It vanishes for every $\kappa$. Put $x=1-e^{-t}$, $v(t)=V^*(x)$, and $q(t)=p(x)$. Differentiation of the integral gives $v'=v-Aq$ almost everywhere. The stocks are locally absolutely continuous, bounded and nonnegative, their initial value is $b$, and (2) gives complementarity. Thus $b\in\Gamma$.

## Every point of the graph is a uniform Nash payoff

Start the two clocks at the desired phase pair and partition operational time at every switch of either clock, optionally subdividing each resulting interval into finitely many intervals of length at most $d>0$. There are finitely many switches on each bounded interval. Each positive-length interval $[t,t+\ell]$ determines one physical date. Only its scheduled joint-index player attempts to quit, with probability $1-e^{-\ell}$. All randomizations are independent. Honest survival to that date is $e^{-t}$, so the honest terminal payoff from its start is the stock $v(t)$ exactly.

For a joint-index deviator on its own scheduled date both quitting and waiting have assigned value zero, since its stock vanishes at both endpoints. On another actor's date, quitting always pays it zero while honest waiting gives $v_i(t)\ge0$. The observer earns zero from any quit and has positive honest values. Thus the expected absorbed receipt plus the next assigned stock on survival is bounded by the current stock for every player's choice. This bounds every finite truncation of every unilateral behavioral deviation by backward induction, with the assigned terminal stock.

For each player the total operational lengths assigned to rivals are infinite. For a joint-index player its row clock alone spends two full legs out of every three on other rows; for the observer every leg belongs to a rival. Even if the deviator always waits, its survival probability through any prefix is at most the exponential of minus the accumulated rival lengths. This tends to zero independently of the deviation. Removing the bounded terminal stock proves zero terminal regret against every deviation. Moreover, with $s_{i,k}$ the same upper bound on survival to physical date $k$, the difference between the deviation's expected $N$-average and terminal payoff is at most $2M N^{-1}\sum_{k\le N}s_{i,k}$, up to $2M/N$ if the absorbing receipt first applies one date later. This tends to zero uniformly over its deviations. The finite number of players permits one threshold for the honest payoff and all deviation comparisons. In this ten-player example every graph point has a single fixed calendar for all tolerances. We have proved

$$
E\cap\{b:W(b)=9\}=\Gamma.
$$

An affine section of a semialgebraic set is semialgebraic, so the full equilibrium payoff set fails to be semialgebraic. There is a stronger conclusion. The corners are dense in the whole open stock interval $(1,3)$. In fact $\{m\log 2/\log 3\}$ is dense modulo one. For the terms whose fractional parts lie in $(2/3,1)$ take $n=\lceil m\log 2/\log 3\rceil$. Their stock coordinates $3^{3(1-\{m\log 2/\log 3\})}$ form a dense subset of $(1,3)$.

Every subset of this straight graph section definable in an o-minimal expansion of the ordered real field, with arbitrary real parameters, is finite. Otherwise its projection onto the stock coordinate would be an infinite definable subset of the line and would contain a nonempty open interval. Restricting to that interval would make the graph of the section function definable there, by uniqueness of its value above each stock. The function is locally Lipschitz by the summable Lipschitz estimates in the two-clock proof. Its nondifferentiability set is definable from the graph by the derivative limit criterion, has measure zero by one-dimensional almost-everywhere differentiability, and is dense by the corners just proved. Such a set cannot be a finite union of points and intervals. This contradiction proves the assertion.

It follows that $E$ cannot be a countable union of sets definable in o-minimal expansions, even with a different expansion and real parameters on each piece. Otherwise pull each piece back to the straight stock section using the same affine substitution as in the two-clock proof and the equation $W=9$. Each resulting subset of the section graph would be finite, whereas the graph projects onto all of $(1,3)$. In particular a countable list of finite real-algebraic certificate formats, each sound for *existence at the specified payoff* and tested by a real closed field formula, cannot jointly certify all payoffs in this game. Each format would accept a semialgebraic set by real quantifier elimination. This argument allows uncountably many possible real witnesses within a single format. It does not restrict formulas that quantify over all precision levels or use other structures.

## An eleven-player variant with individually small absorption dates

Retain the ten players and add an eleventh who can profit by joining a quit. Retain the nine good receipt columns, giving the additional player zero on each. Give every player zero on every other outcome and on live play, with exactly one exception. The additional player receives one if it quits together with at least one joint-index player. Again $W$ is 9 on good outcomes and zero on all others.

On the section $W=9$, any sequence of uniform witnesses has vanishing probability of every bad outcome, and the additional player's honest payoff tends to zero. For each date $s$, that player can wait up to $s$ and then quit. Couple rivals' planned dates to the honest draw. Whenever play originally gave a good absorption at $s$, this reply earns one. Its payoff on every other outcome is nonnegative. Its terminal payoff thus bounds from above the unconditional probability of a good exit at $s$. The additional player's honest payoff plus its regret bounds its terminal payoff from above, uniformly in $s$. The maximum unconditional mass on a single date therefore tends to zero, as does perpetual-wait probability.

The [gradual absorption extraction](diffuse-quitting-specified-payoffs.md#necessity-from-root-regret) now applies directly. In its cumulative-mass interpolation the observer and the additional player have zero limiting solo mass because their solo quits are bad. All limiting rates are on the nine good columns. The resulting nine stocks and observer value consequently solve the same ten-player path equation with inactive rates suppressed, irrespective of the modified observer solo column. The additional stock is zero. Hence every payoff on the section belongs to $\Gamma\times\{0\}$.

Conversely use the same finely subdivided calendar from any graph point. The nine joint-index players and observer have the same incentive comparisons and rival survival bounds as above. A pure planned date for the additional player's quit earns at most the honest probability of an exit exactly at that date, at most $1-e^{-d}$. A behavioral deviation gives a distribution over such dates, with the same bound. Its rival exposure diverges and the average-payoff estimate above applies. Taking $d\downarrow0$ proves equality of the section with $\Gamma\times\{0\}$.

## Scope and pickup

The finite integer tables and the distributional arguments are paper proofs. The Lean checks for crossings in the two-clock note concern the graph's analytic construction. The behavioral extraction, implementation, and full-payoff-set theorem here have not been formalized in Lean. The section refutes a finite semialgebraic description of all specified equilibrium payoffs in this game. It leaves open free existence in arbitrary finite stochastic games and algorithms using other kinds of certificate. No additional computation is needed to reproduce the two payoff tables.
