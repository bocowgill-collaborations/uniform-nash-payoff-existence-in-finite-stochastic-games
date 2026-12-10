# Which horizon-information gains can telescope?

Fix a finite public stochastic game and one root. Payoffs are bounded; let $B$ be the sum of the players' stage payoff ranges. Write $U_M$ for the uniform distribution on dates $1,\ldots,M$, and $\gamma_i^q$ for the expected stage payoff at a date drawn according to $q$. All evaluation distributions here have finite support. The [horizon-prior equivalence](informed-horizon-regret-priors.md) supplies hard finite priors on any unbounded sequence of deadlines if uniform equilibrium fails. This note tests the proposed iteration in which each deadline is replaced by another hard prior.

## A sharp bound on replacing one physical deadline

Define $d(M,N)=1-\min(M,N)/\max(M,N)$. If the children of deadline $M$ have prior $\theta$ and pooled evaluation $q=\sum_N\theta_N U_N$, then

$$
\operatorname{TV}(U_M,q)\ \le\ \sum_N\theta_N d(M,N)
\ \le\ (2-1/M)\operatorname{TV}(U_M,q).
$$

The first inequality is convexity. For the second, set $f(t)=(2t-1)/(2M)$ on $1\le t\le M$ and zero thereafter. Summing the first $k$ odd integers gives $\mathbb E_{U_N}f=(1-d(M,N))/2$ for every $N$. The range of $f$ is $1-1/(2M)$. The total variation bound applied to this single test proves the estimate. For $M\ge2$ take $N=M-1,M+1$ with weights $(M-1)/(2M),(M+1)/(2M)$. The pooled and original masses agree through $M-1$; exactly $1/(2M)$ has moved from $M$ to $M+1$, and the displayed upper bound binds. At $M=1$ both sides coincide for every prior.

This distance has physical content: in a one-state game with two actions giving stage payoffs zero and one and always returning, deterministic play can realize the date indicator of any set. Thus the worst honest-payoff error from replacing $U_M$ by $q$, even in this fixed finite game, equals their total variation. A particular game's payoff tests or a restricted set of relevant opponent profiles can be much less demanding.

More generally, take a finite tree of evaluations $q_v=\sum_c w_{vc}q_c$, with a single reference deadline $M_v$ at each node. Put $\delta_v=\operatorname{TV}(q_v,U_{M_v})$. For the prior on the children's representative deadlines, let $h_v$ denote its minimum expected sum of informed-horizon regrets. Then

$$
h_v\le (3-1/M_v)B\left(\delta_v+\sum_c w_{vc}\delta_c\right).
$$

Indeed the children's mean representative evaluation $\bar U=\sum_c w_{vc}U_{M_c}$ is within $\delta_v+\sum w_{vc}\delta_c$ of $U_{M_v}$. The preceding bound controls $\sum_cw_{vc}d(M_v,M_c)$ by $2-1/M_v$ times this error. At a Nash equilibrium of $\bar U$, the informed-horizon regret is bounded by $B\sum w_{vc}\operatorname{TV}(U_{M_c},\bar U)$, by comparing every informed deviation at its own deadline and at $\bar U$. The triangle inequality supplies the additional term. Thus fixed hardness at every level of a deep tree cannot coexist with tiny physical-evaluation distortion in total variation, even if child horizons straddle their parent.

## A hard posterior need not give a new gain from the next signal

For any $L\ge1$, choose $2^L$ ordered deadlines $N_1,\ldots,N_{2^L}$ with $N_{j+1}\ge3N_j$, starting arbitrarily late. A one-player deterministic finite game offers a single irrevocable initial choice of X or Y. Y pays $1/2$ thereafter, including the first date. Arrange the $N_j$-date average of X to be $v_j=3/4$ for odd $j$ and $1/4$ for even $j$. This uses constant rewards

$$
\frac{N_jv_j-N_{j-1}v_{j-1}}{N_j-N_{j-1}}
$$

on each intervening block, with $N_0=0$. They belong to $[0,1]$ by the horizon separation. A finite chain of forced states implements the stream; after the largest deadline it can pay a constant forever.

Take the uniform deadline and reveal its binary index from most significant bit to least. These bits are independent and fair; each posterior block is a consecutive interval of deadlines. At every internal node the honest value of either choice, and hence of every mixture, is $1/2$. The fully informed optimum averages $5/8$. Each posterior is therefore hard by exactly $1/8$, even for the profile minimizing its informed regret. Yet revealing any one of the first $L-1$ bits adds exactly zero. All $1/8$ of the information gain arrives with the final bit. This refutes a proposed bounded-depth inference even with no opponents, ordered disjoint blocks, and arbitrarily large successive deadline ratios. It describes finitely many tests of a finite game; it gives no asymptotic counterexample to FC.

## What changes when opponents reequilibrate

At a fixed opponent profile the best response to a pooled evaluation earns no more than the weighted best responses after observing a child. The increments across refinements telescope if the opponents stay fixed. But a hard child prior bounds the sum of the pooled Nash regret and this increment; it need not bound the increment at arbitrary opponents.

For example take two equiprobable deadlines. Players choose initial row U or D and column L or R, then have no further choices. Column receives one for R and zero for L at either deadline. Row's short-deadline payoffs are $(1,0)$ in U,D order against both columns. At the longer deadline they are still $(1,0)$ against L and become $(0,1)$ against R. Any such pair of deadline tables is implemented exactly by bounded deterministic reward streams after each initial tuple, by the preceding block formula; bounded signed rewards are allowed, or all rewards can be shifted and scaled together.

Let $a$ be column's probability of R. Its regret is $1-a$. Row's least average informed regret, varying its own common mixture, is $\max(0,a-1/2)$: U is always optimal for the pooled evaluation, and D improves upon it at the later deadline precisely if $a>1/2$. The minimum total regret is $1/2$. Nevertheless at $a=0$, U and R are respectively best replies at both deadlines against the fixed opponents, so acquiring horizon information has zero value to either player. The preexisting pooled regret pays the entire local lower bound.

There is a sufficient quantitative stability condition. At each node $v$ select a Nash profile $x^v$ for the pooled evaluation $q_v$, and let $W_v=\sum_i\gamma_i^{q_v}(x^v)$. For a child $c$, put

$$
e_{vc}=\sum_i\sup_{\tau_i}
\left|\gamma_i^{q_c}(\tau_i,x^v_{-i})-\gamma_i^{q_c}(\tau_i,x^c_{-i})\right|.
$$

Let $g_v$ be the sum of the players' expected improvement from learning the child at $x^v$, holding rivals at $x^v$. Then

$$
g_v\le\sum_c w_{vc}(W_c-W_v+e_{vc}).
$$

Indeed the parent pooled best-response sum equals $W_v$. At each child the best-response sum against the parent's rivals is at most its value against the child's own equilibrium rivals plus $e_{vc}$, and the latter best-response sum is $W_c$. Summing over all nodes through depth $L-1$ with their reach probabilities gives $\sum_{k<L}\mathbb E[g_{v_k}]\le B+\sum_{k<L}\mathbb E[e_{v_kv_{k+1}}]$. Hence arbitrarily many adjacent refinements with a fixed positive mean improvement would yield a contradiction if their mean opponent displacement per level tends to zero. If hard representative deadlines have been replaced by pooled children, their payoff errors against each relevant honest profile and each relevant unilateral best response must also be controlled before using their hardness here.

The edge distances in this inequality test only the child evaluation $q_c$. Even if they vanish, they need not control the benefit of full revelation against fixed root opponents. For four ordered deadlines, let column's payoff be zero everywhere. Against L, row always receives $1/2$; against R, the payoff pair U,D alternates $(1,0),(0,1),(1,0),(0,1)$. These finite deadline averages can be implemented by the same signed-stream construction. Split the dates into consecutive pairs. Choose R at the root equilibrium and L at every pair and leaf equilibrium, with the same row action U throughout. At every pair mean both columns and both row actions yield row $1/2$. Thus all child-evaluation edge distances and all local equilibrium information gains are zero, while revealing the leaf against the root column R is worth $1/2$ to row. Comparisons to that fixed root require control at the finer descendant evaluations.

The [previous finite-prior theorem](informed-horizon-regret-priors.md) produces hardness relative to the fully informed deadline. It supplies neither fresh adjacent improvements nor stable opponent responses. The replacement estimate and the finite games identify independent failures of those implications. An independent reviewer reconstructed the bounds and payoff tables. The full conjecture remains open. No solver or Lean build was launched.
