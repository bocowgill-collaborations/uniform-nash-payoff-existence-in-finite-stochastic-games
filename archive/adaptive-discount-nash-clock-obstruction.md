# Adaptive player-specific discount clocks on a discounted Nash branch

**Proposition.** In a four-player finite quitting game there is a fully mixed stationary Nash branch for every vector of four discounts. Its discounted continuation vectors are constant in all four parameters. Every strategy that chooses a point of this branch afresh from the public history at each live stage has terminal Nash regret exceeding $1/100$. No sequence of these strategies can satisfy the two uniform equilibrium inequalities with errors tending to zero. The same game has another branch giving an exact uniform equilibrium.

## The branch

Pair players 1 and 2, and players 3 and 4. An all-wait stage pays everyone $-1$. On a singleton quit the quitter earns zero, its partner earns four and both outsiders earn $-1$. Two or more simultaneous quits pay everyone zero. Absorption pays the specified prize from the quitting stage onward. Let $A$ have recipients as rows and singleton quitters as columns. The inverse has diagonal $1/24$, partner entries $7/24$ and all remaining entries $2/24$, by matrix multiplication. Each row and column of the inverse sums to $1/2$.

Write $\lambda_i\in(0,1)$ for each player's present-stage discount weight. Set
$$
 x=A^{-1}\lambda,\qquad p_i=x_i/(1+x_i).
$$
Here $x_i$ is the odds of quitting and $p_i$ is its probability. All odds are strictly positive and at most $1/2$. With live continuation price zero, quitting pays zero in all cases. Against $p_{-i}$, waiting has discounted score
$$
 \frac{-\lambda_i+(Ax)_i}{\prod_{j\ne i}(1+x_j)}=0 .
$$
The all-wait event contributes $-\lambda_i$, the single-rival exits contribute their permanent prizes and all other events contribute zero. The discounted dynamic programming equation for each responding player is a contraction. Hence this profile is a stationary Nash equilibrium against behavioral deviations and its discounted live payoff is zero in every coordinate. At absorbing states its price is the prize. These prices have zero variation along any path of discount parameters.

Now choose any such discount vector at every public live history. Before the first quit there is a single public history of each length, so this is an arbitrary sequence of four-vectors $\lambda(t)$. Each player still privately randomizes its move independently, conditional on that history. These are exactly the public clocks on this selected branch. The all-quit profile gives a separate exact Nash equilibrium because any unilateral action leaves at least three quitters.

## Uniform regret bound for arbitrary public clocks

Put $h_t=1-\prod_i(1-p_i(t))$, $H_t=\prod_{r=1}^t(1-h_r)$, $H_0=1$, and $s=\lim H_t$. Two estimates at each date will be used. The column sums of $A^{-1}$ and its smallest entry give $x_i\ge\sum_jx_j/12$. Since $p_i\ge(2/3)x_i$ and $h_t\le\sum_jx_j$, this gives $p_i(t)\ge h_t/18$.

The conditional probability of a singleton given absorption is at least $c=32/65$. It equals $e_1/(e_1+e_2+e_3+e_4)$, where $e_k$ is the degree-$k$ elementary symmetric polynomial in the odds. For a $k$-set, bound its product by $2^{1-k}$ times the average of the $k$ entries. After summing, $e_k/e_1\le 2^{1-k}\binom{4}{k}/4$. The four upper bounds sum to $65/32$.

For terminal evaluation, a path receives its permanent prize or $-1$ if it never absorbs. Write $v_i(t)$ for honest terminal payoff conditional on survival to date $t$, and $W_i(t)$ for the supremum against the prescribed remaining rival strategies. It suffices to compare real, unrestricted deviations. Quitting immediately yields zero. Following honestly until date $K\ge t$ and quitting on survival preserves every earlier prize and replaces the remaining payoff by zero. As $K\to\infty$, this gives
$$
 W_i(t)\ge v_i(t)+s/H_{t-1},\qquad
 \sum_i W_i(t)\ge 2c(1-s/H_{t-1}).
$$
Indeed the limiting comparison drops the honest penalty for everlasting survival. Honest terminal payoffs from a singleton sum to two, and all other absorbing receipts sum to zero. In particular $R_i(1):=W_i(1)-v_i(1)\ge s$.

At a surviving history, let $B_i(t)$ be the immediate expected contribution of rival exits on a pure wait, and let $l_i(t)=\prod_{j\ne i}(1-p_j(t))$. The continuation term on a wait has coefficient $l_i$. By response optimization,
$$
 W_i(t)\ge B_i(t)+l_i(t)W_i(t+1).
$$
The inequality follows by waiting and then using responses arbitrarily close to the supremum. The honest recursion is $v_i(t)=(1-p_i(t))[B_i(t)+l_i(t)v_i(t+1)]$. Multiplying the response inequality by $1-p_i$ and subtracting yields
$$
 R_i(t)\ge p_i(t)W_i(t)+(1-h_t)R_i(t+1).
$$
All terms on the right are nonnegative. Iterate over finite prefixes, sum over players and take the increasing limit. The two one-stage estimates give
$$
 \sum_iR_i(1)\ge\frac c9\sum_{t\ge1}(H_{t-1}-s)h_t .
$$
If $s>0$, $\sum_t h_t\le-\log s$ and $\sum_t H_{t-1}h_t=1-s$. When $s=0$ the sum on the right equals one directly. Thus with $0\log 0=0$,
$$
 \max_i R_i(1)\ge
 \max\{s,\ (c/36)(1-s+s\log s)\}>1/100.
$$
For $s\le1/100$, the function in parentheses decreases on $[0,1]$ and is at least $0.99-0.01\log 100>0.94$. For $s>1/100$ use the first bound. This holds separately for every choice of the public clocks. Any uniform $\varepsilon$-Nash profile in this game is a terminal $\varepsilon$-Nash profile, by taking $N\to\infty$ separately for each fixed strategy and deviation and applying bounded convergence to the sample average. No exchange of a supremum and a limit is needed.

The [fixed-rate obstruction](partner-all-discount-rates.md) treats stationary clocks and arbitrary multiple-quitter payoffs. The proof here specializes those payoffs to zero and excludes every adaptive public clock on the displayed branch. If the clocks impose a small absolute bound $W_i(1)\le\eta$ in all four coordinates, then $\sum_i W_i(1)\ge 2c(1-s)$ implies $s\ge1-2\eta/c$. Honest play then earns at most $-s+4(1-s)$ in each coordinate. Separate upper bounds do not supply a matching honest payoff, even when every unilateral action satisfies an exact one-step discounted Bellman equality at every clock vector.

## Scope and independent checks

The obstruction persists if fresh independent public signals may select clocks. At a particular surviving public history use the conditional probability $q$ of everlasting survival in place of the deterministic expression $s/H_{t-1}$. The late-quit and Bellman comparisons hold conditionally. Summing over actual surviving histories gives $\sum_i R_i(1)\ge (c/9)[1-s-\mathbb E(\mathbf 1_{\rm never}\sum_t h_t)]$, where $s$ now denotes the unconditional probability of never absorbing. Sample the external signals along the entire hypothetical all-wait path in advance, without revealing future signals to players. Conditional on this tape, the survival probability is $s_\omega=\prod_t(1-h_t)$, and $\sum_t h_t$ along the all-wait path is fixed. The conditional contribution to the expectation is at most $-s_\omega\log s_\omega$, by truncation also when $s_\omega=0$. Concavity gives $\mathbb E[-s_\omega\log s_\omega]\le-s\log s$. This yields the same lower bound. An independent reviewer reconstructed both the deterministic argument and this extension.

The finite obstruction also extends to an arbitrary centered singleton matrix $A$ with zero diagonal and entrywise strictly positive inverse $B$, provided all live payoffs $g_i$ are strictly negative and every multiple quit pays the centered zero vector. Use odds $x_i=[B(-\lambda g)]_i$, with the product inside the brackets taken componentwise. The same discounted equalities hold. Finite upper bounds on these odds and strict positivity of all entries of $B$ give constants $\kappa,c'>0$ uniform in the discount vector such that $p_i\ge\kappa h$ and the singleton fraction conditional on exit is at least $c'$. For the former, $x_i/\sum_j x_j\ge\min_k B_{ik}/\sum_j B_{jk}$, where the minimum is taken over the entire column ratio, and $p_i/x_i$ is bounded below. For the latter, the higher elementary symmetric polynomials are bounded by a constant times $e_1$ on a bounded odds cube. Normalize the positive row vector $\mathbf1^\top B$ to weights $a^\top$ summing to one. Then $a^\top A=d\mathbf1^\top$ for some $d>0$. Every singleton exit therefore yields weighted welfare $d$. The late-quit comparison gives $\sum_i a_i W_i(t)\ge c'd(1-s/H_{t-1})$ and $R_i(1)\ge -g_i s$. Summing the Bellman residuals with these weights yields
$$
 \max_iR_i(1)\ge\max\{s\min_i(-g_i),\ \kappa c'd(1-s+s\log s)\}.
$$
The minimum of this right-hand side on $[0,1]$ is strictly positive. This variant is a direct consequence of the same inequalities. It does not quantify over the other equilibrium branches of these games.

## A sufficient joint condition

Let $u_i^\lambda$ and $w^\lambda$ be bounded scalar price families on a finite public stochastic game, each of bounded variation near zero, with limits $u_i^0,w^0$. Fix weights $a_i>0$ summing to one and require $w^0(s)=\sum_i a_i u_i^0(s)$ for every state. Suppose for every small error $e>0$, all sufficiently small vectors $(\lambda_0,\ldots,\lambda_n)>0$ admit, at every state $s$, a single product $x$ satisfying
$$
 \lambda_i g_i(s,d_i,x_{-i})+(1-\lambda_i)P_{s,d_i,x_{-i}}u_i^{\lambda_i}
 \le u_i^{\lambda_i}(s)+e\lambda_i
$$
for every player and every pure unilateral action, and
$$
 \lambda_0\sum_i a_i g_i(s,x)+(1-\lambda_0)P_{s,x}w^{\lambda_0}
 \ge w^{\lambda_0}(s)-e\lambda_0 .
$$
Then $u^0$ is a uniform Nash payoff. Run one scalar Mertens–Neyman clock for the negated price $-u_i$ and shifted reward $-g_i+e$ for each player, and one for $w$ with honest welfare reward $\sum a_i g_i+e$. Each clock can use the observed public history. Inductively choose one witnessing product at each public history, of which there are countably many. Under any unilateral behavioral deviation, its player's first inequality holds conditionally by linearity. The welfare inequality holds on the honest path. The scalar transfer with tolerance $e$ gives, at every sufficiently long horizon, an upper bound $u_i^0+2e$ under deviation and a lower bound $w^0-2e$ on honest welfare. The horizon threshold is common to laws satisfying the appropriate one-step test. It can be maximized over finitely many initial states and players. Subtracting the other honest upper bounds yields an honest lower bound $u_i^0-2e(2-a_i)/a_i$ and hence regret at most $4e/a_i$. Taking $e<\varepsilon\min_i a_i/4$ gives both original inequalities. This uses the scalar process inequality (8) and conclusion (MN.3) of [Solan and Vieille, Section 4.1](https://www.math.tau.ac.il/~eilons/correl8.pdf).

The outstanding full-game problem is how to produce products and compatible prices giving the honest welfare lower bound together with all deviation bounds, or an alternative enforcing equilibrium. The extra welfare clock is a sufficient condition only. No computational or Lean verification was performed for this note.
