# Punishment from every live alarm site

Let the finite live sites be $S$. All absorbing states are permanent. Write $Q_s(a,t)$ for the probability of moving to live site $t$, $h_s(a)=1-\sum_tQ_s(a,t)$ for the absorption probability, and $B_{i,s}(a)$ for the expected terminal receipt times its absorption indicator. Assume every site has a zero-hazard pure joint tuple, and every stationary choice of one such tuple at each site induces an irreducible Markov chain on $S$. All expected stage flows and permanent receipts are bounded in absolute value by $M$.

**Uniform hitting lemma.** For a fixed target $t$, let $T$ count moves until first entering $t$ or a permanent state, taking $T=0$ if already there. There are constants $L<\infty$ and $q>0$, independent of history and joint behavior, with $\Pr(T>kL)\le(1-q)^k$. In particular $D=\sup\mathbb E T<\infty$.

Start with $A_0=\{t\}$ and form $A_{j+1}$ by adding each site at which every pure tuple has positive probability of absorption or of moving to $A_j$. A fixed point short of $S$ would permit choosing at each site in its complement a zero-hazard tuple supported in that complement. Complete the choices with arbitrary zero-hazard tuples on the remaining sites. The resulting safe chain would be reducible. Thus every site is added within $L=|S|$ rounds. The finitely many positive one-step target-or-absorption probabilities used in this construction have a positive minimum $b$, putting $b=1$ when there are no sites to add. Regardless of behavior, each step before reaching the target has conditional probability at least $b$ of absorbing or moving to a strictly lower layer. Hence we may take $q=b^L$. The conditional estimate on successive length-$L$ blocks proves the claim. No irreducibility condition is imposed directly on a deviating player's policy.

**Alarm-site cap.** Fix a stationary baseline $x$ safe at each site, a player $i$, the true physical independent-opponents uniform upper minmax $m_i(s)$, and a constant $C$ with $C\ge\min_s m_i(s)$. Suppose every site and every own pure label $d$ satisfy

$$
B_{i,s}(d,x_{-i,s})\le C h_s(d,x_{-i,s}).
$$

Then the opponents can hold $i$ to $C+\varepsilon$ for all sufficiently long horizons from every live site against every behavioral deviation. In particular $m_i(s)\le C$ at **all** sites, including an alarm whose occurrence depends on past steering. This is available also immediately after an action with a random live successor.

Choose a target $t$ minimizing $m_i(t)$. Play the stationary independent rival marginals $x_{-i,s}$ until absorption or entry to $t$. On live entry start a uniform upper-minmax punishment of $i$ at $t$ with error $\eta$ and threshold $n_0$. On every earlier move, conditional on the live history and the deviator's chosen label, the expected excess of the permanent receipt over $C$, multiplied by the absorption indicator, is nonpositive. For each pre-entry date $j\le N$, multiply by the deterministic remaining length $N-j$ and the prior indicator that the test is still live and has not reached $t$. Summing bounds the expected total post-absorption excess on all these branches by zero. All pre-entry stage-flow excess is at most $2MD$ in expectation, taking $C\in[-M,M]$ without loss. On entering $t$ with $n\ge n_0$ stages left, expected remaining excess is at most $n\eta$ conditional on the entire entry history. When $n<n_0$ its total is at most $2Mn_0$. Thus uniformly

$$
\gamma_i^N\le C+\eta+2M(D+n_0)/N .
$$

The deviator's ability to condition its action on the physical date, the past actions, or the residual horizon is included. Restarting the very same strategies at any public alarm history gives the same estimates in its residual horizon. This supplies a site-uniform enforceable cap. At an off-support exit trial with continuation punishment it also gives the genuine limiting comparison $B+(1-h)C\le C$. If the trial's rivals approach the safe baseline the finite one-step comparison has an additional uniformly vanishing error. For a selector unable to change the hazard, the premise on $B$ is automatic at this baseline. For a controller, its price must dominate every positive-hazard unilateral conditional prize. An absorbing prize larger than $C$ on an individual outcome is allowed provided the conditional expected receipt satisfies the premise. A bound solely on a selected basket of trial payoffs does not suffice for this lemma.

**Necessity of the probe premise for this argument.** With two sites, a deterministic safe alternating chain, and one player able to stop at the first site for $1$ while the other can stop at the second site for $0$, the first player's upper minmax equals $1$ at the first site and $0$ at the second. Give safe moves flow zero and each site one active controller. The first player can absorb on the very first pre-entry move. Taking $C=0=\min m_i$ fails the displayed probe test at that site and cannot cap the first-site alarm. The positive estimate above identifies the additional condition that rules this out.

This paper proof uses only the physical upper-minmax punishment at the target, the finite hitting estimate, and conditional expectations. It establishes an implementation lemma and does not settle FC #7957.
