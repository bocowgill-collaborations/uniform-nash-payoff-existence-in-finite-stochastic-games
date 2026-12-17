# A public block clock in arbitrary finite stochastic games

**Theorem (paper proof).** Consider the [full finite-state model](uniform-subgame-perfection.md#exact-target). Fix constants $c_i>0$, one per player. Along some sequence $z\downarrow0$, take stationary Nash products $x$ for discount odds $c_i z$ from every state. Write $P$ for the honest transition matrix, $G_i$ for the honest expected stage reward vector, and
$$
D_i(z)=c_i z\big((1+c_i z)I-P\big)^{-1},\qquad w_i(z)=D_i(z)G_i .
$$
Suppose along the sequence $D_i(z)\to D_i^*$ and $w_i(z)\to v_i$ for each $i$. A sufficient condition for the unrestricted Cesàro target with this fixed $v$ is
$$
D_i^* v_i=v_i\qquad\text{for every player }i. \tag{1}
$$
In particular it suffices that each limiting discounted occupation matrix be idempotent. The construction gives the payoff approximation to $v$ from **every** history, with a history-dependent cutoff. It allows arbitrary changes to the state law under a deviation, including deviations that keep play inside one region forever.

The [one-state discount clock](uniform-subgame-perfection-discount-clock.md) uses scores of individual actions. For several states a stage reward can differ persistently from a state's promised payoff before the chain has time to move. We use a block shorter than the discount horizon and long enough to recover the honest mean. A bounded public score for the entire block prices each player's expected excess under that player's own deviations. Its bound is independent of the number of dates, actions and histories when the excess is normalized per date.

## A finite-horizon score lemma

Consider any finite horizon from a fixed history with independent behavioral strategies $x$ conditional on the public record. Let $X_i$ be public random variables in $[-1,1]$ on the resulting finite tree, defined also on feasible paths of zero prescribed probability. For any $\epsilon>0$ there is a single public random variable $U$ on the same tree with
$$
\mathbb E_x U=0,\qquad |U|\le C_{n,\epsilon},\qquad
\left|\mathbb E_{\tau_i,x_{-i}}U-
  (\mathbb E_{\tau_i,x_{-i}}X_i-\mathbb E_x X_i)\right|\le\epsilon \tag{2}
$$
for every $i$ and every unilateral policy. Here $n$ is the number of players.

**Proof.** First take $x$ fully supported. Write $\mathbb E$ for its expectation. Index pure continuation plans of player $i$ by $a$ and let $L_{ia}$ be their likelihood ratios against $x$. The likelihood ratio multiplies only the ratios of that player's action probabilities. For distinct $i,j$,
$$
\mathbb E L_{ia}=1,\qquad \mathbb E[L_{ia}L_{jb}]=1,
$$
since the product is the likelihood ratio for the simultaneous replacement of the two plans. The actual successor law appears in all these path probabilities and cancels on their common support.

For real coefficients $d_{ia}$ with $\sum_{i,a}|d_{ia}|=1$, set
$$
\alpha_i=\sum_a|d_{ia}|,\qquad
F_i=\sum_a d_{ia}(L_{ia}-1),\qquad
F=\sum_i F_i,\qquad A=\mathbb E|F|.
$$
The likelihood identities give $\mathbb E|F_i F_j|\le4\alpha_i\alpha_j$ for $i\ne j$. We claim
$$
\mathbb E|F_i|\le3A+(\sqrt6+2)\sqrt A. \tag{3}
$$

Reveal each date's actions one at a time in fixed order, followed by the next state. These intermediate revelations are used only to analyze the law. Given the preceding full history the action draws are independent, including when plans depend on earlier recorded actions. Thus the conditional expectation of $L_{ia}$ is the product of its likelihood factors already revealed. It changes only when an action of $i$ is revealed. For the martingale $M_k=\mathbb E[F\mid\mathcal F_k]$ in this order, $M_0=0$, $M_N=F$ at the last revelation, and the increments at the revelations of $i$ sum to $F_i$.

Let $T$ be the first $k$ with $|M_k|>1$, taking $T=\infty$ if there is none. By conditioning at the first crossing, $\Pr(T\le N)\le\mathbb E[|M_T|\mathbf1_{\{T\le N\}}]\le A$. Set $Z_k=\mathbf1_{\{T>k\}}(M_k-M_{k-1})$ and $b_k=\mathbb E[Z_k\mid\mathcal F_{k-1}]$. Since $\{T\ge k\}$ is known before revelation $k$,
$$
\sum_k\mathbb E|b_k|
\le\mathbb E[|M_T-M_{T-1}|\mathbf1_{\{T\le N\}}]\le2A.
$$
Expanding $Z_k^2$ gives $\mathbf1_{\{T>k\}}(M_k^2-M_{k-1}^2)-2M_{k-1}Z_k$. The first terms sum to $M_N^2$ on no hit and $M_{T-1}^2$ on a hit, with total expectation at most $A+\Pr(T\le N)\le2A$. The remaining terms cost at most $2\sum_k\mathbb E|b_k|$ because $|M_{k-1}|\le1$ wherever $b_k$ can be nonzero. Thus $\sum_k\mathbb E Z_k^2\le6A$. On no hit, $F_i$ equals the sum of $Z_k$ at player $i$'s revelations. The centered terms $Z_k-b_k$ are orthogonal martingale differences, so the expectation of $|F_i|$ restricted to no hit is at most $\sqrt{6A}+2A$.

On a hit use
$$
|F_i|\le |F|+\sqrt{\sum_{j\ne i}|F_i F_j|}.
$$
Indeed $(|F_i|-|F|)_+$ is bounded both by $|F_i|$ and by $\sum_{j\ne i}|F_j|$. The expectation on the hit event is at most $A+2\sqrt A$ by Cauchy–Schwarz and the likelihood identities. This proves (3).

To get (2), first seek an uncentered score $W$ with $|W|\le M$ and
$$
|\mathbb E[(L_{ia}-1)W]-\mathbb E[(L_{ia}-1)X_i]|\le\epsilon
$$
for every pure plan. The compact convex set of attainable vectors on the left before subtraction, enlarged by the coordinate box of radius $\epsilon$, has support function $M A+\epsilon$ at $d$. By (3) the desired vector has scalar product with $d$ at most
$$
\sum_i\mathbb E|F_i|\le n\big(3A+(\sqrt6+2)\sqrt A\big)\le M A+\epsilon
$$
for $M=3n+n^2(\sqrt6+2)^2/(4\epsilon)$. Separation gives $W$. Center it by subtracting $\mathbb E W$, giving (2) with $C_{n,\epsilon}=2M$. Behavioral deviations are covered by averaging over pure plans obtained by pre-sampling at all own decision nodes. Finally approximate a given $x$ by fully supported profiles. The bounded scores live in a fixed finite-dimensional box, and all pure-plan inequalities and centering pass to a convergent subsequence by continuity of the finite path probabilities. $\square$

## The shorter honest horizon

For discount odds $d>0$ the first normalized discount weight is $d/(1+d)$. The matrix $D(d)=d((1+d)I-P)^{-1}$ is stochastic by its geometric series. At a stationary discounted Nash product the rows of each unilateral pure action $a$ satisfy
$$
P_{i,a} w_i-w_i(s)\le-c_i z\big(g_{i,a}-w_i(s)\big), \tag{4}
$$
with equality on the prescribed support. Here $g_{i,a}$ and $P_{i,a}$ are the reward and actual next-state law against the prescribed rivals at $s$. These inequalities characterize the discounted best replies by iteration. Stationary Nash products for these player-dependent discounts exist by Kakutani applied to the product of simplices of maximizing rows evaluated at the product's own discounted values. At fixed positive discounts those values are continuous in the product.

Select a semialgebraic family $x(z),D_i(z),w_i(z)$ for all small positive $z$ with the indicated limits. The equations defining the stochastic matrices, discounted inverses, simplexes and (4) are polynomial after clearing the positive denominators. The fibers are compact. Minimize the squared distance of the matrix and payoff entries to their limits, and break ties by successive coordinate minima. Real quantifier elimination gives semialgebraicity. Each positive tolerance is met for all small $z$, since a semialgebraic subset of the line containing a sequence tending to zero contains an interval to the right of zero. We use the standard one-variable semialgebraic monotonicity and growth properties. [Coste, *An Introduction to Semialgebraic Geometry*, 2002, §2](https://perso.univ-rennes1.fr/michel.coste/polyens/SAG.pdf)

In detail, there is a common $\nu>0$ such that the matrix and payoff errors are $O(z^\nu)$ and $\|w_i'(z)\|_\infty=O(z^{\nu-1})$. Here is a direct justification. For a scalar entry minus its limit, a finite polynomial sign description of its graph yields a nonzero polynomial vanishing on the graph by taking the product of the nonzero polynomials in the description. At any point where none vanish the signs persist on a neighborhood, whereas a graph has empty interior. Divide out the common power of $z$. The remaining polynomial at $z=0$ is nonzero and has a root at zero of some order $k\ge1$. Comparing its value at the entry with the value of the full polynomial gives $|\text{entry}|^k\le C z$ near zero. For regularity, factor the polynomial and select an irreducible factor vanishing along a tail by semialgebraicity. It depends on the entry variable. Its derivative in that variable is coprime to it over the rational function field in $z$, so outside finitely many $z$ the root is simple. The ordered real root branches are smooth there by the implicit function theorem and are semialgebraic by the polynomial order tests. The chosen root index is constant on a tail. The derivative is semialgebraic by implicit differentiation, and its absolute value is eventually monotone by the sign of its derivative on a tail. The mean value theorem on $[z/2,z]$ or $[z,2z]$, using the side with larger absolute derivative, gives the stated derivative bound. Constant entries cause no restriction.

Let $q=z^{a_0}$ with $0<a_0<1$ and $1-a_0<\nu$. On the **same** product put $\widehat w_i=D(q)G_i$. For $t=q/(c_i z)\ge1$ one has
$$
D(q)=tD_i(z)[I+(t-1)D_i(z)]^{-1},\qquad
[I+(t-1)D_i(z)]^{-1}=I-(1-1/t)D(q).
$$
These identities follow by multiplying the resolvents, and the second matrix has sup operator norm at most two. Consequently
$$
\|\widehat w_i-v_i\|_\infty
\le 2t\|w_i(z)-v_i\|_\infty+2(t-1)\|D_i(z)v_i-v_i\|_\infty
=O(t z^\nu)=o(1)
$$
by (1). Choose $a_0<a<1$ and take a block of $L=\lceil z^{-a}\rceil$ physical dates. For an absolute reward bound $B\ge1$ define its excess
$$
X_i=\sum_{l=0}^{L-1}\big(g_i(S_l,A_l)-w_i(z,S_l)\big).
$$
Here $S_0=s$ is the block start and $S_L$ the actual state after the block. Honest expectations satisfy
$$
\frac{|\mathbb E_x X_i|}{L}
\le \|\widehat w_i-w_i(z)\|_\infty+\frac{2B}{qL}=o(1) \tag{5}
$$
uniformly in $s$. Indeed $G_i-\widehat w_i=(I-P)\widehat w_i/q$ telescopes. Meanwhile every deviation throughout the block satisfies
$$
\mathbb E[w_i(z,S_L)]-w_i(z,s)\le-c_i z\,\mathbb E X_i \tag{6}
$$
by summing (4), with equality honestly. The same inequality applies to every shorter initial piece with its own sum. No mixing assumption on the deviator's chain enters (6).

## The public rule

Choose $p>1$ close enough to one that $pa<1$ and $p(1-\nu)<1$. Fix $0<\delta<1$. A public balance $m$ starts at $K$ and remains at least $K$. At a block start play $x(z)$ with $z=m^{-p}$ throughout its $L=\lceil m^{pa}\rceil$ dates. By applying (2) to $X_i/(2BL)$ and rescaling, choose a centered score $U$ with $|U|\le C_\delta L$ such that
$$
\left|\mathbb E_{\tau_i} U-(\mathbb E_{\tau_i} X_i-\mathbb E_x X_i)\right|\le\delta L/4
$$
from this state for every unilateral policy in the block. All choices can be fixed in advance at the countably many reachable block starts, including those following zero-probability histories. Set
$$
u=U-\delta L,\qquad m'=\max(K,m-u).
$$
For $K$ sufficiently large, (5) gives, under every deviation by $i$,
$$
-3\delta L/2\le \mathbb E u-\mathbb E X_i\le-\delta L/2,\qquad
|u|\le C L. \tag{7}
$$
The constant $C$ can depend on the game and $\delta$. Honestly $\mathbb E u=-\delta L$. All expectations can be conditioned on the entire actual record at block entry. In particular future deviations may choose the plan as a function of this record.

### Controlling changes of state

Put $\phi(m)=m^{1-p}/(p-1)$ and $Y_i(m,s)=w_i(m^{-p},s)+c_i\phi(m)$. Since $L/m\to0$, for large $K$ we have $|m'-m|\le |u|\le m/4$. Reflection increases the argument of the decreasing function $\phi$. Taylor's bound with $\phi'=-z$ gives
$$
\phi(m')-\phi(m)\le zu+O(zL^2/m).
$$
The absolute difference is at most $C' zL$. The derivative estimate gives uniformly over the next state
$$
|w_i((m')^{-p},S_L)-w_i(z,S_L)|
\le C' L m^{-1-p\nu}=o(zL).
$$
Both error ratios tend to zero uniformly on $m\ge K$ as $K\to\infty$. Combining (6)–(7), increase $K$ so that for every deviation of $i$,
$$
\mathbb E[Y_i(m',S_L)]-Y_i(m,s)\le-\tfrac14 c_i\delta zL. \tag{8}
$$
Under honest play the absolute expected change of $Y_i$ is at most $C'' zL$ by (6) with equality and boundedness of $X_i/L$. Also the honest expected change of $\phi$ is at most $-\delta zL/2$. Summation gives
$$
\mathbb E_x\sum_{\text{all blocks}} z L\le 2\phi(m_{\rm start})/\delta. \tag{9}
$$
The sum is over an infinite sequence of blocks, by monotone convergence. These bounds hold from every block start.

### Controlling physical rewards

For $m\ge2K$, reflection does not occur and (7) gives
$$
\mathbb E X_i\le m-\mathbb E m'+2\delta L.
$$
For $K\le m<2K$ the error in this inequality is at most $C' L$, since both the block excess and balance change are bounded by constants times $L$. On this region the drop in (8) is at least $c_i\delta(2K)^{-p}L/4$. Thus for a fixed sufficiently large $C_K$ and all block starts,
$$
\mathbb E X_i\le B_i(m,s)-\mathbb E B_i(m',S_L)+2\delta L,\qquad
B_i(m,s)=m+C_K Y_i(m,s). \tag{10}
$$
Here $B_i$ is bounded below on $m\ge K$. The same constant works for all players by finiteness. This is where the negative drift under every deviation pays for reflection, including when the deviator never exits its current region.

Number physical dates from zero at a block start $(m_0,s_0)$. At any fixed date $t$, the block containing $t$ has index a bounded stopping time for the filtration of block starts, since its length is already known at its start and every block lasts at least one date. By (8) its expected starting $Y_i$ under any deviation is at most $Y_i(m_0,s_0)$. Honestly the absolute difference is at most $2C''\phi(K)/\delta$ by summing the conditional drift bounds up to this stopping time and using (9). Within that block the offset from its start to date $t$ is known at entry on the event it contains $t$. The shorter form of (6) gives an additional upper error at most $2Bc_i zL$ for the expectation of $w_i(z,S_t)$ relative to its block-start value, and a two-sided bound of this size honestly. Since $\sup_{m\ge K}zL\to0$, we obtain uniformly over dates and block starts
$$
\mathbb E_{\tau_i} w_i(z_{\rm current},S_t)\le v_i(s_0)+o_K(1),\qquad
\left|\mathbb E_x w_i(z_{\rm current},S_t)-v_i(s_0)\right|\le o_K(1), \tag{11}
$$
where $\delta$ is held fixed and $x$ here denotes following the block rule. This argument conditions at the beginning of the block containing $t$, without conditioning on a future state inside the block.

For an $N$-date average sum (10) over complete blocks in $[0,N)$. Whether a block fits is known at its entry. The bias telescopes and is bounded below. The last incomplete block, if any, has length at most $1+(m_0+CN)^{pa}$, since the preceding balance changes are bounded by $C$ times their lengths. Its excess is bounded by $2B$ times this length. Thus
$$
\frac1N\mathbb E_{\tau_i}\sum_{t<N}
\big(g_i(S_t,A_t)-w_i(z_{\rm current},S_t)\big)
\le 2\delta+
\frac{B_i(m_0,s_0)-\inf B_i+2B[1+(m_0+CN)^{pa}]}{N}.
$$
The fraction vanishes at every fixed entry, uniformly over deviations, since $pa<1$. The honest absolute excess per date is at most $\delta/4$ on complete blocks by (5) and the choice of $K$, with the same vanishing incomplete-block correction. Together with (11) this proves the desired upper and lower estimates at block entries.

### Histories inside a block

At an arbitrary feasible history the pending length $l$ of the current block is fixed by the record. The prescribed product until the next boundary is still $x(z)$ at the current block's fixed odds. Its old score can have any conditional law, but its absolute bound still gives $|m'-m|\le CL$. Therefore the shorter form of (6), now started at the recorded state $s$, gives
$$
\mathbb E_{\tau_i}v_i(S_l)\le v_i(s)+o_K(1),\qquad
|\mathbb E_x v_i(S_l)-v_i(s)|\le o_K(1)
$$
using only $\|w_i(z)-v_i\|_\infty\to0$ and $zL\to0$. The next block starts at one of finitely many possible records, each covered by the preceding estimates. Take the maximum of their cutoffs. The physical prefix of length $l$ adds at most $2Bl/N$ to the average comparison. This proves the same asymptotic bounds from the actual recorded history, with a possibly larger cutoff. It includes histories reached by an unsupported action or a change of the exit date.

Choose $\delta$ small, then $K$ large, then a cutoff at each history so the absolute honest error and the deviator's upper excess relative to $v_i(s)$ are each less than half the requested tolerance. The maximum across the finitely many original states supplies the root threshold. The limiting vector was fixed in (1) before the tolerance. This proves the theorem. $\square$

## Reading the critical scale from the transition matrix

For a sequence of honest chains define
$$
F_z(d)=\det(dI+I-P)=\sum_{k=0}^{|S|}a_k(z)d^k,\qquad
b_k(z)=\frac{a_k(z)z^k}{F_z(z)} .
$$
All $a_k(z)$ are nonnegative. The eigenvalues of $I-P$ have nonnegative real parts because $P$ is stochastic. Real roots in the factorization give factors $d+\lambda$ with $\lambda\ge0$, and complex conjugate pairs give $d^2+2\operatorname{Re}(\lambda)d+|\lambda|^2$. In particular the $b_k(z)$ sum to one. Pass to a subsequence where they and $D(z)$ converge, writing $b_k^*$ and $D^*$ for the limits.

The matrix $D^*$ is idempotent exactly when a single $b_k^*$ equals one. Indeed
$$
\det(I+(t-1)D^*)=\lim_{z\to0}\frac{F_z(tz)}{F_z(z)}=\sum_k b_k^* t^k\qquad(t>0).
$$
For an idempotent the determinant is $t^{\operatorname{rank}D^*}$. Conversely, if the right side is $t^k$, the limiting occupation matrix at odds $tz$ is $tD^*[I+(t-1)D^*]^{-1}$ by the resolvent identity. Its entries are polynomials in $t$ divided by $t^k$, and belong to $[0,1]$ for all $t>0$. Boundedness at both zero and infinity forces them to be constant. Evaluating at $t=1$ and $2$ gives $(D^*)^2=D^*$. This argument also gives the same limit at each fixed $c_i z$. Thus a unique leading order among the terms $a_k(z)z^k$ suffices. When several orders tie, the payoff-specific test (1) can still hold.

### Player-specific powers

The block argument also applies to stationary equilibrium products $x(z)$ that are semialgebraic in $z$ with odds $d_i=c_i z^{\gamma_i}$, $c_i,\gamma_i>0$, of possibly different orders. Write $D_i(z)=D(d_i)$. Suppose, for some $\nu_i>0$ and target $v$,
$$
\|D_i(z)v_i-v_i\|_\infty+\|w_i(z)-v_i\|_\infty=O(z^{\nu_i}),
\qquad \max_i(\gamma_i-\nu_i)<\min_i\gamma_i.
$$
The derivative bound $\|w_i'(z)\|_\infty=O(z^{\nu_i-1})$ continues to hold for real powers. To see this, every finite sum of real powers of $z$ times smooth semialgebraic coefficients has constant sign on a tail, allowing the identically zero case. Induct on the number of terms. Discard coefficients vanishing on a tail, divide by one nonvanishing term and differentiate. The constant disappears and the derivative of each remaining $z^r f(z)$ is $z^{r-1}(rf(z)+zf'(z))$, again of the required form. The induction hypothesis gives eventual monotonicity of the quotient and hence eventual sign. By Cramer's rule the entries of $w_i$ and their first two derivatives are ratios of such sums. Thus the absolute first derivatives are eventually monotone, and the previous mean-value estimate applies.

Choose $0<a_0<a<\min_i\gamma_i$ with $a_0>\max_i(\gamma_i-\nu_i)$, then $1/\min_i\gamma_i<p<1/a$. For $q=z^{a_0}$ the acceleration bound is $O(z^{a_0-\gamma_i+\nu_i})=o(1)$, so (5) holds with the same common block length for all players. Equations (4) and (6) use $d_i$ in place of $c_i z$.

Use the same score and balance, with
$$
\phi_i(m)=\frac{m^{1-p\gamma_i}}{p\gamma_i-1},\qquad
Y_i(m,s)=w_i(m^{-p},s)+c_i\phi_i(m).
$$
Here $p\gamma_i>1$, $pa<1$, and $p(\gamma_i-\nu_i)<1$. The price variation is $O(Lm^{-1-p\nu_i})=o(d_i L)$ by the derivative estimate above, and the Taylor error of $c_i\phi_i$ is $O(d_i L^2/m)$. Thus (8) gives a drop of at least $\delta d_i L/4$. Under honesty the sum of $d_i L$ has expectation at most $2c_i\phi_i(m_{\rm start})/\delta$ by the same argument as (9). The reflection estimate uses $d_i\ge c_i(2K)^{-p\gamma_i}$ for $m<2K$, and $\sup_{m\ge K}d_i L\to0$ controls unfinished pieces. This proves (10)–(11) and the same history-dependent thresholds. The comparison of powers is a sufficient condition for this choice of a single block length.

## A consequence of failure in the full model

For each fixed positive vector $(c_i)$, failure of the exact target would imply some $\eta>0$ and $z_0>0$ such that **every** stationary discounted Nash product at $0<z<z_0$ has
$$
\max_i\|D_i(z)w_i(z)-w_i(z)\|_\infty\ge\eta.
$$
Otherwise compactness gives a sequence satisfying (1). The same argument gives a common gap over any compact set of positive rate ratios, by taking the rates as additional variables in the semialgebraic selection when the set is a closed positive box. For a general compact subset it suffices to enclose it in such a box. In this varying-rate argument use the limiting constants in $Y_i$ and the actual coefficients in (4) and (6). Their difference times $z\,\mathbb E X_i$ is $o(zL)$, absorbed in (8).

The gap is a finite real-algebraic condition using the matrix equations and the one-step Nash tests. It concerns the actual expected rewards and the actual transition law at a discounted equilibrium. The outstanding step is to handle a nonzero residual at the discount horizon, where the honest short-block centering in (5) can fail.

## Unequal discount powers can all leave a gap

Consider three players in cyclic order at one live state. They choose Wait or Quit and earn $-1$ on every live date, including the exit date. Unanimous Wait keeps play live. At any nonempty exit all quitters earn zero permanently. A waiter receives $2$ against its predecessor alone, $-1$ against its successor alone, and $1$ against both. This is covered by the [three-player solo-cycle theorem](uniform-subgame-perfection-solo-cycles.md). For **every** positive vector of discount odds $(d_i)$ and every stationary discounted equilibrium we have
$$
\max_i \|D(d_i)w_i-w_i\|_\infty\ \ge\ \frac{1}{4(1+\max_i d_i)}. \tag{12}
$$
In particular using different powers of a small parameter for different players cannot in general ensure (1).

Write $p_i$ for the quit probabilities, $C_i=(1-p_{i-1})(1-p_{i+1})$ and $w_i$ also for the live entry of the payoff vector. The unconditional permanent contribution from waiting on a rival exit is
$$
B_i=2p_{i-1}(1-p_{i+1})-p_{i+1}(1-p_{i-1})+p_{i-1}p_{i+1}
=2p_{i-1}-p_{i+1}.
$$
The Bellman equation reads $(1+d_i)w_i=-d_i+\max(0,B_i+C_i w_i)$. If $p_k=1$, its successor has $C_{k+1}=0$, $B_{k+1}>0$ and waits surely. The remaining player then has $C_{k+2}=0$, $B_{k+2}=-1$ and quits surely. This forces $k$ to wait by $C_k=0$, $B_k=2$, a contradiction. Thus every player puts positive probability on Wait, and
$$
B_i=d_i+(1+d_i-C_i)w_i\ge d_i C_i/(1+d_i)>0,
$$
using the immediate Quit bound $w_i\ge-d_i/(1+d_i)$. A zero $p_k$ would give $B_{k+1}=-p_{k+2}\le0$. Hence all players mix, all $w_i=-d_i/(1+d_i)$, and $B_i=d_i C_i/(1+d_i)$.

Summing yields $H=1-\prod_i(1-p_i)\le\sum_i p_i=\sum_i B_i\le\sum_i d_i$. Let $R_i$ be the honest unconditional permanent prize contribution on exit. Then $(H+d_i)w_i=-d_i+R_i$. Evaluating the occupation operator on the vector of continuation values pays $w_i$ while live and the permanent prize after exit. Its live excess over $w_i$ is therefore
$$
\frac{R_i-Hw_i}{H+d_i}
=\frac{d_i}{(1+d_i)(H+d_i)}.
$$
Taking a player with largest odds proves (12). The obstruction concerns the discounted selection criterion. The all-history theorem for this game uses chronological variation of the quitting products.
