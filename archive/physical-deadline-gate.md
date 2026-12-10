# Making a geometric deadline with physical continue actions

Consider the one-state layer $E=\{s\}$ of the stationary timeout-price test. Staying in the layer returns to $s$. Every first departure has a public label $y$ and can start an actual child with payoff and timeout $(W_y,q_y)$. True absorption uses its given reward and $q_y=0$. The minimizing child at $s$ has actual limiting summary $(w,q_*)$, where $q_*>0$; assume $q_y\le q_*-\Delta$ on departures for a fixed $\Delta>0$. All payoffs are bounded, $W_y$ dominates the successor minmax, and a physical cutoff at a live state pays its actual minmax. The finite prefix omits live stage rewards. As usual, actual limiting summaries are used via finite children approximating honest payoffs, all unilateral ceilings, and timeout. [Stationary auxiliary game](stationary-timeout-penalty.md) · [Finite-prefix reduction](full-game-obstruction.md)

**Claim.** Take a sequence of stationary auxiliary equilibria with deadline price $h\downarrow0$, deadline probability $\lambda\downarrow0$, and products $x_\lambda\to x$, suppressing the $h$ index. Suppose the support of $x$ at $s$ can be enlarged by one unused action for each of two distinct players, and that all pure profiles in the enlarged product stay at $s$ surely. Then an ordinary physical prefix has vanishing unilateral regret and honest timeout
$$
                p_\lambda q_*+\sum_y \pi_{\lambda,y}q_y+o(1).
$$
Here $p_\lambda$ is the auxiliary probability of ending by deadline, and $\pi_{\lambda,y}$ the probability of ending by departure $y$. Thus if $1-p_\lambda$ is bounded away from zero along a subsequence, this construction contradicts a genuine positive minimum at $s$. The case $p_\lambda\to0$ also admits the earlier deterministic truncation without the safe signaling actions.

## Two reference values at the same physical state

In the auxiliary game the device ends play *before* a physical action with probability $\lambda$, paying $L=w-h\mathbf1$. Let $V$ denote the auxiliary equilibrium payoff just before this test. Conditional on no deadline, let $B$ denote the equilibrium payoff before the action is taken. With $P_s,P_y$ the transition probabilities to $s$ and to the departure labels, the equilibrium equations are
$$
 V=\lambda L+(1-\lambda)B,\qquad
 B=P_s(x_\lambda)V+\sum_y P_y(x_\lambda)W_y .
$$
For every player $i$ the second right side in coordinate $i$, evaluated at any own action $b_i$ against $x_{\lambda,-i}$, is at most $B_i$. Bounded payoffs give $\|B-V\|_\infty=O(\lambda)$. Also $V_i\ge m_i(s)-h$: while the auxiliary trial runs, the player can choose at each step a response that preserves expected successor minmax from below. On a departure $W_y$ covers that minmax, and the deadline charges at most $h$ against it. Auxiliary play ends almost surely. [Minmax comparison](stationary-timeout-penalty.md)

For a physical unilateral action during signaling let $C_i(b_i,z_{-i})$ be its expected payment if one cuts at the successor, using the true reward at absorbers and the successor's minmax otherwise. At the auxiliary opponents' product,
$$
 C_i(b_i,x_{\lambda,-i})
 \le P_s(b_i,x_{\lambda,-i})V_i+
       \sum_yP_y(b_i,x_{\lambda,-i})W_{y,i}+h
 \le B_i+h.
$$
The inequality holds for all own actions, including those unused by the auxiliary product. Finite-game multilinearity therefore gives $C_i(b_i,x_{-i})\le V_i+h+O(\lambda+\|x_\lambda-x\|)$, uniformly in actions and players. This is the needed bound for quitting during the signal. A different signaling product with independently verified bounds $C_i\le V_i+o(1)$ and the same safe enlargement would work as well.

## One physical gate per auxiliary stage

Set $K=\lceil\lambda^{-2}\rceil$. Before each of at most $K$ ordinary $x_\lambda$ actions run a fresh binary gate at $s$. Its target probability for label 1 is $\lambda$. Label 1 starts the actual child $w$ immediately. Label 0 prescribes one ordinary simultaneous action at $x_\lambda$. After that action start the actual $W_y$ child on departure, and otherwise return to a fresh gate. If the $K$-th action returns to $s$, cut at $m(s)$. Gate histories are public and the prescribed physical action after label 0 is always $x_\lambda$. The deviator may use the entire history.

Here are the quantitative gate settings. Use the enlarged safe product at $x$, with each signaler independently playing the extra action with probability $\delta=\lambda^6$, otherwise sampling the baseline. At each gate initialize $z=\lambda$, use band width $d=\lambda/3$ and a cap of $T=\lceil\lambda^{-13}\rceil$ signal dates. On each date set $j=1$ when $z\ge\lambda$, $j=0$ otherwise. For the two observed extra-action flags $a,b$, update
$$
 z'=z+(j-z)\frac{(a-\delta)(b-\delta)}{(1-\delta)^2}.
$$
A double flag selects $j$. Any other outcome moves to $z'$, unless $|z'-\lambda|\ge d$ or the gate cap is reached, when the players cut at $m(s)$. A still-unsupported action during the gate ends it at the actual successor cutoff. All quantities here refer to internal bookkeeping or physical actions. The gate does not require an external clock or a coin supplied to the players.

Given any one player's admitted action, $z'$ has exact conditional mean $z$. On a nondouble step the increment is bounded by $2\delta$. The honest bound for an unselected gate is
$$
 e\le C\delta/d^2+(1-\delta^2)^T
        =O(\lambda^4)+O(\exp(-1/\lambda)).
$$
The constant can be uniform as the target $\lambda$ shrinks. On the band $0\le z\le1$, a nondouble step has conditional second moment at most $C\delta^3$, and its conditional drift is $\delta^2(z-j)/(1-\delta^2)$, directed toward the center. Stopping the squared-distance estimate before the first double flag costs at most $C\delta^3/\delta^2=C\delta$. Division by $d^2$ bounds the band-crossing probability. The remaining cap term is the probability of no double flag in $T$ independent honest trials. Optional stopping of $z$, which also stays in $[0,1]$ on a final nondouble step for small $\lambda$, bounds the two honest label masses by $\lambda$ and $1-\lambda$ respectively. Their shortfalls sum to the cutoff probability. [Binary gate proof](adaptive-public-lottery.md)

For incentives, the gate reference is $\Phi(z)=(1-z)B+zL$. Its starting value is exactly $V$. Every admitted own action preserves its conditional expectation until the actual payment replaces it. A selected zero returns the reference $B$, which is honored by the next ordinary action and its continuation inequality. A selected one returns reference $L$ and an actual child ceiling at most $w_i+\eta=L_i+h+\eta$. Here $\eta\to0$ is the chosen child approximation error. A departure child after an ordinary action similarly costs at most $\eta$ against its reference $W_{y,i}$. These are terminal uses of children.

At a gate cutoff the reference is within $O(d+\delta)$ of $V$, even on the last band-crossing step. Paying $m_i(s)$ therefore costs at most $h+O(d+\delta)$ above this reference. At a still-unsupported gate move the expected actual payment is at most $V_i+h+O(\lambda+\|x_\lambda-x\|+\delta)$, by the cap bound and the $O(\delta)$ perturbation of rival actions. It exceeds the current reference by at most the same bound plus $O(d)$. The final cutoff after $K$ ordinary actions costs at most $h$ above $V_i$ on a return to $s$.

In each comparison an excess can occur only when the parent ends. Summing conditional inequalities over the bounded tree thus gives, against every unilateral behavioral deviation, an upper payoff
$$
             V_i+h+O(\lambda+\|x_\lambda-x\|+d+\delta)+\eta .
$$
In particular a player may deliberately suppress her flags and force a cutoff with probability one. No estimate of the cutoff probability under a deviation is used. The actual $h$ uplift at label 1 and the possible cutoff discrepancy occur on disjoint terminal histories. There is no per-gate charge for a successfully executed label 0. The reference $B$ need not be a pre-existing attainable continuation at $s$; its inequality is implemented by the actual $x_\lambda$ action and the bounded sequence of subsequent gates.

## Honest law and the three deadline regimes

Under honest play the label distribution of each gate, with cutoff as a third outcome, has total variation distance at most $e$ from the auxiliary deadline draw with no cutoff. Conditional on a matching zero, couple the actual action and successor to the auxiliary ones. Uniformly over histories, the chance of any mismatch in $K$ gates is at most $Ke=o(1)$. The auxiliary chance of still running after $K$ stages is at most $(1-\lambda)^K=o(1)$, irrespective of the physical transition. Hence honest physical payoff is within $o(1)+O(\eta)$ of the auxiliary unpriced payoff $V+h p_\lambda\mathbf1$. The same coupling gives the timeout formula in the claim, with child errors of at most $\eta$. Together with the unilateral bound this proves vanishing regret. All trees have finite length at each fixed precision, even though their signaling stages can be numerous. A horizon threshold in the final Cesàro implementation may depend on this precision.

Since $\sum_y\pi_{\lambda,y}=1-p_\lambda$, the timeout bound is at most $q_*-\Delta(1-p_\lambda)+o(1)$. This gives the following cases.

- If $p_\lambda\to0$, deterministic truncation works with any stationary product. Remove the deadline, run the physical trial for $k=\lfloor\sqrt{p_\lambda}/\lambda\rfloor$ stages, and cut at minmax on survival. The honest chance of reaching the cap is $O(\sqrt{p_\lambda})$. A deviator still active there can secure at least $m_i(s)-h$ in the auxiliary comparison, so the early-deadline disagreement and the cutoff give vanishing regret. [Deterministic truncation proof](stationary-timeout-penalty.md)
- If both $p_\lambda$ and $1-p_\lambda$ are bounded below, the physical gate gives a fixed saving at a safe signaling limit. Indeed if $a_\lambda$ is the stationary physical departure probability in one action, $p_\lambda=\lambda/(\lambda+(1-\lambda)a_\lambda)$. A lower bound on $p_\lambda$ gives $a_\lambda=O(\lambda)$ and ensures that the limiting product itself stays surely. The separate requirement is that two additional publicly distinguishable actions keep its enlarged support safe, including the corner where both are played.
- If $p_\lambda\to1$, then $a_\lambda=o(\lambda)$. The implemented child law converges to the old child at $s$, and this argument supplies no fixed timeout saving. A limit with insufficient safe signaling actions also remains outside the gate theorem. The stationary price inequalities alone do not supply those actions or positive limiting departure mass. [Exact limitations of the signaling argument](adaptive-public-lottery.md)

A fixed positive $h$ can preserve a strict comparison when deriving necessary stationary inequalities. Here the physical implementation charges a terminal error of up to $h$. The claimed contradiction uses sequences with $h\to0$, together with a departure mass bounded below on that sequence.
