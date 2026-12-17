# Finite public memory and two continuation prices

**Theorem (paper proof).** The following family of tests suffices for [unrestricted FC #7960](uniform-subgame-perfection.md#exact-target) in the full finite model. It allows a different finite set of public memory states at every accuracy. It only tests one-step inequalities and the size of an honest-play bias. No exact discounted equilibrium is required. The proof uses the [bounded score lemma](uniform-subgame-perfection-public-block-clock.md#a-finite-horizon-score-lemma).

For each $\eta>0$ sufficiently small choose a finite nonempty set of labels over each state, a fixed initial label at every state and a deterministic update to a label over the actual successor, given the old state and label, the realized joint action and the successor. These data must work for every feasible observation, even if it has probability zero under the prescription. Call a state with its label a node. Use only nodes reachable by some feasible public record from the designated starts. The update uses no additional randomness.

On these nodes let $x$ be a family of independent products, $P$ the corresponding transition matrix and $G_i$ the expected reward vector. Write $P_{i,a},g_{i,a}$ for a node's transition row and reward to player $i$ with its current action replaced by $a$. Fix a bound $B\ge1$ on absolute rewards. Choose a finite $C\ge1$. Require, along a sequence $z\downarrow0$, products $x$ and vectors $y_i,h_i,b_i$ on the nodes with $|y_i|,|h_i|\le B+1$ and
$$
\begin{aligned}
 P_{i,a}y_i-y_i(s)+z(g_{i,a}-y_i(s))&\le\eta z &&\text{at every node }s\text{ and action }a,\\
 Ph_i-h_i&\ge-Cz\mathbf1,\qquad \|h_i-y_i\|_\infty\le\eta,\\
 \|G_i-y_i-(I-P)b_i\|_\infty&\le\eta,\qquad z\|b_i\|_\infty\longrightarrow0 .
\end{aligned} \tag{1}
$$
The notation $s$ here includes the label. All vectors and products may change with $z$. The graph and $C$ can depend on $\eta$ but are fixed along that sequence. The first price controls every unilateral deviation. The second controls the honest lower bound even when the first inequality has slack on the prescribed support. The bias measures how long it takes the physical rewards to agree with the first price.

For a fixed graph and accuracy this is a finite first-order test over the reals. Quantify $\exists C\ge1$ and then $\forall d>0$, requiring some $0<z<d$ satisfying the inequalities with $z\|b_i\|_\infty\le d$ for all players. The matrix entries are polynomials in the prescribed probabilities. In particular **failure** of #7960 would give a single positive accuracy at which every finite graph fails, regardless of its size.

## Implementing the test

Fix $\eta<1/10$. Pass to a subsequence on which the two prices converge at every node, writing $v_i$ for the limit of $y_i$. Use real quantifier elimination to select solutions for all sufficiently small $z$, converging to the same price limits with $zb_i\to0$. In detail use $d_i=zb_i$ as variables, restrict $\|d_i\|_\infty\le1$, and multiply the bias inequalities by $z$. Minimize the squared distance of the prices and $d_i$ to their specified limits in these compact fibers and break ties by coordinate minima. Each positive distance tolerance is attained on a semialgebraic subset of the line containing a sequence tending to zero, hence on an interval at zero. By the [one-variable power and derivative estimates](uniform-subgame-perfection-public-block-clock.md#the-shorter-honest-horizon) there is $\nu\in(0,1)$ with
$$
 \|b_i(z)\|_\infty=O(z^{\nu-1}),\quad
 \|y_i'(z)\|_\infty+\|h_i'(z)\|_\infty=O(z^{\nu-1}).
$$
Choose $1-\nu<a<1$ and $1<p<1/a$. At every block start with balance $m\ge K$, use $z=m^{-p}$ and play $x(z)$ for $L=\lceil z^{-a}\rceil$ dates. Update the public labels throughout. For a player $i$ put
$$
 X_i=\sum_{l=0}^{L-1}\big(g_i(S_l,A_l)-y_i(z,S_l)\big).
$$
All expectations below are conditional on the complete record at the block start $S_0=s$. By the last line of (1), $|\mathbb E_x X_i|\le\eta L+2\|b_i\|_\infty\le2\eta L$ for sufficiently large $K$. The first line gives, for each unilateral policy,
$$
 \mathbb E[y_i(z,S_L)]-y_i(z,s)\le -z\mathbb E X_i+\eta z L . \tag{2}
$$
This just sums the row comparisons with the true state and label transitions. The same bound applies to shorter prefixes with their own lengths and excesses.

Apply the bounded score lemma on the entire finite public block to $X_i/((2B+1)L)$ and rescale. This gives one public $U$ with $\mathbb E_x U=0$, $|U|\le C_\eta L$ and
$$
 |\mathbb E_{\tau_i} U-(\mathbb E_{\tau_i} X_i-\mathbb E_x X_i)|\le\eta L
$$
simultaneously for all unilateral policies of all players. Choose these scores in advance at all possible block starts. Set $u=U-6\eta L$ and $m'=\max(K,m-u)$, starting at $m=K$. Then
$$
 -9\eta L\le \mathbb E_{\tau_i}(u-X_i)\le-3\eta L,\qquad |u|\le C'_\eta L.
$$
In particular $|m'-m|\le m/4$ for large $K$. For $\phi(m)=m^{1-p}/(p-1)$, reflection and Taylor's bound give
$$
 \phi(m')-\phi(m)\le zu+O_\eta(zL^2/m).
$$
For either price, changing its parameter at the next node costs $O_\eta(Lm^{-1-p\nu})=o(zL)$ uniformly. This uses $p(1-\nu)<1$. Write $Y_i(m,s)=y_i(m^{-p},s)+\phi(m)$. Increasing $K$ in (2) gives
$$
 \mathbb E_{\tau_i}Y_i(m',S_L)-Y_i(m,s)\le-\eta z L . \tag{3}
$$
Under honesty $\mathbb E_x u=-6\eta L$, so the expected drop of $\phi$ is at least $3\eta zL$. Thus $\mathbb E_x\sum_{\rm blocks}zL\le\phi(K)/(3\eta)$ from every block entry. Meanwhile the expected decrease of $h_i$ between entries is at most $(C+1)zL$, by the second line of (1) and the price variation estimate.

For each date $t$ from a block entry $(m_0,s_0)$, sum (3) up to the start of its block. Whether a block ends by $t$ is known at entry. Within the last block, use the shorter form of (2) for the offset determined at entry. This gives
$$
 \mathbb E_{\tau_i} y_i(z_{\rm current},S_t)\le v_i(s_0)+o_K(1).
$$
Indeed the initial price differs from $v_i$ by $o_K(1)$, $\phi(K)\to0$ and $\sup_{m\ge K}zL\to0$. Under honesty the analogous lower bound follows by summing the expected decreases of $h_i$, with total loss at most $(C+1)\phi(K)/(3\eta)$ on complete blocks and $C\sup_{m\ge K}zL$ on the remainder. Switching between $h_i$ and $y_i$ at the start and at $t$ costs at most $2\eta$. Thus
$$
 \mathbb E_x y_i(z_{\rm current},S_t)\ge v_i(s_0)-2\eta-o_K(1).
$$
All errors here are uniform in $t$ and the entry, with the graph and $\eta$ fixed.

To bound the actual flow excess, when $m\ge2K$ there is no reflection and $\mathbb E_{\tau_i}X_i\le m-\mathbb E_{\tau_i} m'+9\eta L$. Otherwise the extra cost is at most $C'_\eta L$, which is covered by a constant $A_K$ times the drop in (3), since $z\ge(2K)^{-p}$. With $F_i=m+A_KY_i$ we have
$$
 \mathbb E_{\tau_i}X_i\le F_i(m,s)-\mathbb E_{\tau_i}F_i(m',S_L)+9\eta L .
$$
For $N$ dates, sum over the complete blocks, whose inclusion is determined at entry. The final incomplete piece has length at most $l_N=1+(m_0+C'_\eta N)^{pa}$. The upper error in the average relative to $v_i(s_0)$ is at most
$$
 9\eta+o_K(1)+
 \frac{F_i(m_0,s_0)-\inf F_i+(2B+1)l_N}{N}.
$$
The infimum is finite. Under honesty the lower error is at most $4\eta+o_K(1)+(2B+1)l_N/N$, using the honest block mean estimate. The fractions vanish since $pa<1$. The estimates hold also for policies chosen as a function of $N$.

From an interior history the remaining length $l$ of the current block is fixed. Its products and parameters are already prescribed. The shorter upper estimate (2) and the honest lower estimate for $h_i$ apply from the current node, even after a zero-probability prefix. At entry to the next block the limit price has expected value at most the current limit price plus $o_K(1)$ for the deviator, and at least the current limit price minus $2\eta+o_K(1)$ honestly. This uses $l\le L$, the uniform convergence of $y_i$ and the closeness of $h_i$, independently of how the past affects the score. Require $N$ to exceed $l$ plus the largest needed cutoff at the finitely many possible following entries and charge $2(B+1)l/N$ for the prefix. Thus the asymptotic regret at every history is at most $15\eta+o_K(1)$. A label at any history is recovered from the observed record, including on histories reached solely by a deviation.

Take $\eta\downarrow0$ and a converging subsequence of the finitely many original start prices, fixing the target vector. For each tolerance take one member with sufficiently small $\eta$ and start-price error, then one sufficiently large $K$, then the indicated history cutoffs. The maximum of the original cutoffs works from all starts. This proves the theorem.

## Two sources of witnesses

**Finite public controllers.** Suppose arbitrarily accurate profiles already exist with finite deterministic public memory, with the target's regret condition at all histories. In each lifted chain take $h_i$ to be the limit of the honest expected averages and $y_i(z)$ the optimal discounted payoff against the fixed opponents, at odds $z$. The honest limit exists in a finite Markov chain and $Ph_i=h_i$. A pure stationary best response at each positive discount follows by discounted dynamic programming. There are only finitely many such policies, and the discounted payoff of each tends to its limiting expected average by Abel summation. The all-history bound therefore gives $\limsup_{z\to0}\|y_i(z)-h_i\|_\infty$ at most the original regret tolerance. On every node the row comparison in (1) holds with zero error. Take a bounded bias solving $(I-P)b_i=G_i-h_i$. It exists by the Cesàro projection onto $\ker(I-P)$ along the image of $I-P$, since $P$ is power bounded. With original regret tolerance less than $\eta/2$, all tests pass. This covers periodic solutions of the [strict five-player game](uniform-subgame-perfection-safe-degree.md), including ones whose periods grow as the tolerance decreases.

**Discounted equilibria with a stable shorter horizon.** In the common-rate [occupation criterion](uniform-subgame-perfection-public-block-clock.md), take $h_i=y_i=w_i(z)$. The honest Bellman equation gives the lower drift with $C=2B$. For $q=z^{a_0}$ as in that proof, put $b_i=D(q)G_i/q$. Then $(I-P)b_i=G_i-D(q)G_i$, $z\|b_i\|_\infty\le Bz/q\to0$, and $D(q)G_i-w_i(z)\to0$. More generally one can use a prescribed product's honest discounted value for $h_i$ and its unilateral best discounted value for $y_i$ if those prices and the shorter honest evaluation agree within the test errors. A variant permits fixed positive player-specific rate ratios. Replace both occurrences of $z$ in the first inequality of (1) by $c_i z$ and $\phi$ in each $Y_i$ by $c_i\phi$. The drift in (3) is then at most $-c_i\eta zL$.

The remaining selection question is whether every finite game supplies (1) for all accuracies on some finite public graphs. A failure of these tests alone would leave open the use of more general memory. For ordinary binary quitting games the [periodic approximation theorem](uniform-subgame-perfection-quitting-chains.md#a-periodic-test-for-the-remaining-binary-games) gives the converse as well, so existence there is equivalent to passing these tests at every accuracy.
