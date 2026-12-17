# One strategic stopper with any number of other players

**Theorem.** The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds for the following finite games. There are finitely many live states and permanent absorbing prizes. At each live state the actions of one player $c$ partition into a nonempty set of safe actions and a possibly empty set of attempts. A safe action keeps play live against every joint action of the other players. Each attempt succeeds with probability at least $\rho>0$ against every rival tuple, giving an absorbing prize on success. Failure goes to a live state. All rewards, transition laws, success probabilities and prizes may depend on the state and full joint action. Assume every stationary joint safe policy induces an irreducible chain on the live states. In particular the one-live-state case has no condition on the relative preferences of the other players over live and absorbing rewards.

This resolves the mixed-sign case of the [one-stopper test](uniform-subgame-perfection-benchmarks.md#one-player-selects-whether-to-attempt-absorption). We select a separate weight for each rival's live and prize incentives. A common parameter orders the changes of weights so that in either regime, players who prefer the other regime already have the required best response and can be left out of the stopping rule. All estimates are from the actual recorded history.

## Simultaneous selection

Bound absolute rewards and prizes by $B\ge1$. Write $y_s$ for the stopper's safe mixture, $q_s$ for the product of the other players' actions, $P$ for the induced safe matrix and $\pi$ for its invariant probability. For player $i$ let $g_i(s)$ be the expected safe reward, $A_i=\pi g_i$, and take the centered bias
$$
v_i-Pv_i=g_i-A_i,\qquad \pi v_i=0.
$$
The invariant law is continuous by uniqueness and compactness, and every entry is positive. The bias is continuous since $I-P+\mathbf1\pi$ is invertible. Its kernel is zero by multiplying by $\pi$ and using constancy of harmonic functions on the irreducible chain.

If there are no attempts, select a stationary product by Kakutani with each player maximizing its own expected current reward plus expected next bias at each state. At a fixed point every pure override has expected reward minus $A_i$ bounded above by the expected bias drop, with equality honestly. Telescoping gives the theorem. Henceforth take at least one attempt.

Let $w$ be a distribution on all state-attempt pairs $(s,k)$. Write $r(s,k,j)$ for success probability at rival tuple $j$ and $R_i(s,k,j)$ for conditional mean prize. Set
$$
\lambda_s=\frac{\sum_k w_{sk}}{\pi_s},\quad
B_i=\frac{\sum_{s,k} w_{sk}\mathbb E_{q_s}[rR_i]}{\sum_{s,k} w_{sk}\mathbb E_{q_s}r},
\qquad
b_i(s)=\frac1{\pi_s}\sum_k w_{sk}\mathbb E_{q_s}[r(R_i-B_i)].
$$
Thus $\pi b_i=0$. Choose $h_i-Ph_i=b_i$ with $\pi h_i=0$. All quantities are continuous. For a rival $i\ne c$ playing pure $a$ at $s$, denote the corresponding expected safe reward, transition row and centered prize term by $g_i(s,a),P_{s,a},b_i(s,a)$, replacing only the current marginal of $i$ and retaining the original $\pi,A_i,B_i$ and biases. Define
$$
\Delta_i(s,a)=g_i(s,a)-A_i+P_{s,a}v_i-v_i(s),\quad
H_i(s,a)=b_i(s,a)+P_{s,a}h_i-h_i(s).
$$
Both scores have $q_{s,i}$-mean zero at every state.

Use Kakutani on the product of the safe and rival simplexes, the simplex of $w$, and scalars $t,p_i\in[0,1]$ for $i\ne c$ (one common $t$). Use these simultaneous responses.

* Choose $y_s$ supported on maximizers of expected safe reward of $c$ plus its expected next $v_c$ at $s$. Choose $w$ supported on maximizers, over **all** state-attempt pairs, of $\mathbb E_{q_s}[rR_c]/\mathbb E_{q_s}r$.
* Choose $t=0$ when $A_c>B_c$, $t=1$ when $A_c<B_c$, and any $t\in[0,1]$ at equality.
* Put $l(t)=\max(0,2t-1)$ and $u(t)=\min(1,2t)$. Choose $p_i=u(t)$ if $A_i>B_i$, $p_i=l(t)$ if $A_i<B_i$, and any point of $[l(t),u(t)]$ if they are equal.
* Choose $q_{s,i}$ supported on maximizers of $(1-p_i)\Delta_i(s,a)+p_iH_i(s,a)$.

The responses have nonempty convex compact values and closed graphs, including at ties. At a fixed point, putting $d_i=\Delta_i-H_i$, the zero means imply for every action
$$
\Delta_i\le p_i d_i,\qquad H_i\le -(1-p_i)d_i . \tag{1}
$$
Also $B_c$ is the global maximal conditional attempt prize and every safe override of $c$ has expected reward minus $A_c$ at most the expected drop of $v_c$.

For $t\le1/2$ use target $V=A$ and call this the low regime. Otherwise use $V=B_{\rm prize}=(B_i)_i$ and call this the high regime. In both cases $V_c=\max(A_c,B_c)$. Monitor precisely the rivals $i$ with $V_i=\max(A_i,B_i)$, including ties. In the low regime every unmonitored rival has $p_i=0$, hence $\Delta_i\le0$ for all actions. In the high regime every unmonitored rival has $p_i=1$, hence $H_i\le0$. The fixed-point variables and target precede the approximation parameters.

## The public prescription and its duration estimates

Choose $0<\delta\le1$ and let $d=-\delta$ in the low regime and $d=\delta$ in the high regime. Use a public number $m\ge K$, initially $K$, and let $z=m^{-2}$. At state $s$ choose attempt $k$ with probability $zw_{sk}/\pi_s$ and otherwise draw from $y_s$. The other players use $q_s$. On survival set
$$
u=d+\sum_{i\ {\rm monitored}} d_i(s,j_i),\qquad
m'=\max(K,m-u).
$$
Here $j_i$ is the observed action. Update also on failed attempts. The rule is defined on every feasible history. For accounting, make the same update at success and freeze thereafter. Fix $D\ge1$ bounding $|u|$ uniformly for $\delta\le1$, and $\Lambda=\max_s\lambda_s$. Take $K\ge2D$, $K^2\ge2\Lambda$, increasing $K$ below as needed. All subsequent estimates use dates counted from a given live history $h$ and $I_l$ for being live just before date $l$.

Under any policy, expected total attempts through any horizon are at most $1/\rho$, by counting disjoint successes. We next show, under honest play and any unilateral rival deviation,
$$
\mathbb E\sum_l I_l z_l\le C \tag{2}
$$
for a constant independent of $\delta,K,h$ and the deviation. Choose $s_*$ with $\lambda_{s_*}>0$. Under every history-dependent safe policy the chance of visiting $s_*$ in the next $L$ dates, including the current one, is at least $a>0$ for some $L,a$. Otherwise the decreasing sets of states from which some safe joint policy avoids $s_*$ surely for $l$ dates stabilize to a nonempty set closed under a choice of one safe joint action at each of its states. That contradicts irreducibility. Finite-horizon extrema are attained by backward induction.

Take $K\ge2LD$. In a live block of $L$ dates beginning at $m$, follow a hypothetical safe path to the first visit to $s_*$. The prescription assigns at least half its mass to safe play at each earlier node, including conditionally on any past. Up to the visit the balance is at most $m+LD$. Hence the chance of success in the block is at least
$$
a\,2^{-L}\rho\lambda_{s_*}/(m+LD)^2\ \ge\ c_* m^{-2},
\qquad c_* = a\,2^{-L}\rho\lambda_{s_*}/4.
$$
Each live balance in the block is at least $m-LD\ge m/2$. Summing over disjoint blocks gives (2) with $C=4L/c_*$. This proof allows rival actions to redirect the safe path after every observation.

The reflected increment $e_l=(K-m_l+u_l)_+$ is at most $D$ and is positive only at $m_l<K+D$. By (2) and telescoping the balance,
$$
\mathbb E\sum_{l\le n} I_l u_l\le
C_h:=m(h)-K+DC(K+D)^2 . \tag{3}
$$
Also for every $n$, using $m-u\ge m/2$,
$$
\frac1{m'}-\frac1m\le z u+\frac{2D^2}{K}z,\qquad
-\mathbb E\sum_{l\le n}I_l z_lu_l\le\frac{1+2D^2 C}{K}. \tag{4}
$$
For honest play or an unmonitored rival's deviation, $\mathbb E[u_l\mid\text{live past}]=d$ at every state. In the high regime (3) gives expected live duration at most $C_h/\delta$. In the low regime take $K\ge4D^2/\delta$. The first inequality of (4) then gives $\mathbb E\sum I_l z_l\le2/(\delta m(h))$, so the probability of ever absorbing is at most $2\Lambda/(\delta K)$. For a monitored unilateral deviation, conditional on the past and that player's chosen action, $\mathbb E u_l=d+d_i(s_l,j_i)$. All other monitored scores still have zero mean.

## Accounting for the physical rewards

Here are explicit errors for using the two centered scores. Put $V_b=\max_i\|v_i\|_\infty$, $H_b=\max_i\|h_i\|_\infty$, and
$$
E_N=\frac{2B/\rho+2V_b(1+1/\rho)}{N},\qquad
E_K=H_b\left(\frac{2+2/\rho}{K^2}+\frac{16DC}{K}\right).
$$
For a rival $i$, given a target coordinate $V_i$, let $a_l$ denote its realized action at a live date and write $r_i(s,a)=\sum_k w_{sk}\mathbb E_{a,q_{s,-i}}r/\pi_s$. Then
$$
\begin{aligned}
\gamma_i^N-V_i
={}&\frac1N\mathbb E\sum_{l=1}^N I_l\big(\Delta_i(s_l,a_l)+A_i-V_i\big)\\
&+\mathbb E\sum_{l=1}^N I_l\frac{N-l}{N}z_l
\big(H_i(s_l,a_l)+(B_i-V_i)r_i(s_l,a_l)\big)+E,\qquad
|E|\le E_N+E_K . \tag{5}
\end{aligned}
$$
Indeed, on each live date credit the expected safe flow for the chosen action. Its difference from the actual expected flow costs at most $2B$ times the attempt probability, summed using $1/\rho$. On success at $l$ credit the actual prize for the subsequent $N-l$ dates. Centering this conditional expectation gives the indicated expression with $b_i$ in place of $H_i$. The safe transition in each bias drop can be replaced by the actual transition, extending biases by zero after success. For the flow bias this costs at most $2V_b/\rho$ in total, and the remaining sum telescopes to at most $2V_b$. For the prize bias the weights $w_l'=(N-l)z_l/N$ are predictable. The transition replacement costs at most $2H_b/(\rho K^2)$. Summation by parts costs at most $H_b$ times the first weight plus the sum of absolute weight changes, with final weight zero. Along a live step $|z_{l+1}-z_l|\le16Dz_l/K$ by the derivative of $m^{-2}$ and $m'\ge m/2$. With the frozen convention the changes due to the time factor sum to at most $1/K^2$. Bound the other changes by (2). This proves (5), including arbitrary failure transitions and history-dependent policies.

In the low regime, for honest play and for any unmonitored deviator the safe term in (5) is zero or nonpositive respectively. The **uncentered** prize excess contributes at most $2B$ times the probability of success. Thus the upper error is at most $E_N+4B\Lambda/(\delta K)$ using just the flow bias, and the honest error is two-sided. In the high regime the absolute live contribution before bias correction is at most $2BC_h/(\delta N)$. The centered prize term with $H_i$ has nonpositive expectation for an unmonitored deviator and zero expectation honestly. Thus the upper error is at most $2BC_h/(\delta N)+E_K$, again two-sided honestly. These honest estimates apply to every rival, by the zero means under honest play.

For a monitored deviator discard both nonpositive differences from the target in (5). Use (1) and the conditional score identity. The flow term is at most $p_i(\delta+C_h/N)$ by (3). For the prize term average the partial-sum bounds (4) over prefix lengths $0,\ldots,N-1$ and use (2) for the drift term. The result is
$$
\gamma_i^N-V_i\le E_N+E_K+p_i(\delta+C_h/N)
+(1-p_i)\big(\delta C+(1+2D^2C)/K\big).
$$
This comparison allows a monitored player to change the exit probability at every stage or to try to keep the game live.

Finally, against any policy of $c$, every safe action has expected flow at most $V_c$ plus its safe bias drop, and every attempt's conditional expected prize is at most $V_c$. Summing the safe bias differences and bounding the missing drops at attempts gives upper error at most $E_N$. Honestly the supported actions attain $A_c$ and $B_c$ respectively at the corresponding comparisons. In the low regime any loss from $B_c<A_c$ is at most $4B\Lambda/(\delta K)$ by the exit bound, and in the high regime the loss from $A_c<B_c$ is at most $2BC_h/(\delta N)$ by the duration bound. The same $E_N$ covers the flow and attempt corrections.

Choose $\delta$ small, then $K$ large, then for each $h$ take $N$ large enough that all the displayed errors on each side are below $\varepsilon/2$. The fixed target is $V$ at every live initial state and the actual prize at every absorbing state. The finitely many initial states give a common root cutoff. All deviations may be chosen separately for each $N$. The prescription retains the full public balance from the given history, including after any zero-probability action or successor with feasible transition. This proves the theorem. $\square$

**Weaker recurrence condition.** When attempts exist it suffices that under every pure stationary safe joint policy each state with an available attempt is hit almost surely from every state. Indeed any nonempty set closed under some selection of safe rows must contain all attempt sites. This holds also for a mixed policy's closed classes, by choosing one supported joint action at each state. Hence every stationary safe policy has a unique recurrent class containing all attempt sites. Its invariant probability is positive on those sites, harmonic functions are constant by hitting the recurrent class, and the continuity and bias proofs still apply. Set $\lambda_s,b_i(s),b_i(s,a),r_i(s,a)$ equal to zero at sites without attempts, avoiding division by a zero invariant mass. The uniform hitting argument for $s_*$ uses exactly the stated closed-set property. All subsequent estimates follow as above.
