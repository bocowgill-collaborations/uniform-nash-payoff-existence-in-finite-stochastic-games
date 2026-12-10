# Testing uniform equilibrium with distributions on separated horizons

Fix a finite stochastic game as in FC #7957 and one publicly observed initial state. Let $X$ be its ordinary infinite behavioral profiles, with independent randomization conditional on public history. Write

$$
R_N(x)=\sum_i\left(\sup_{\tau_i}\gamma_i^N(\tau_i,x_{-i})-\gamma_i^N(x)\right).
$$

The supremum is taken separately for each player and each horizon; the deviator knows the tested horizon. The profile $x$ is common across tested horizons. The following equivalence uses the [fixed-profile subsequence transfer](subsequence-equilibrium-transfer.md) for the underlying game.

## Exact equality, including on any predetermined unbounded set

Choose any unbounded $S\subseteq\mathbb N_{\ge1}$. For every $H$, define

$$
c_H(S)=\sup_{\substack{\theta\ {\rm finite\ probability}\\
                 \operatorname{supp}\theta\subseteq S\cap[H,\infty)}}
          \inf_{x\in X}\sum_N\theta_N R_N(x).
$$

Then

$$
\lim_{H\to\infty}c_H(S)
=\inf_{x\in X}\liminf_{\substack{N\to\infty\\N\in S}}R_N(x)
=\inf_{x\in X}\limsup_{N\to\infty}R_N(x).
$$

In particular a zero value is equivalent to the full uniform-payoff assertion at the specified root. The prescribed strategy profiles and payoff vectors in that assertion require no horizon information and no public seed.

**Finite observations and public mixtures.** The profile space $X$ is a compact metrizable product of finite-dimensional simplexes indexed by countably many finite histories. Each $R_N$ is continuous: honest payoffs depend on finitely many coordinates, and the finite-horizon best response is a maximum of finitely many pure-plan payoffs. The regrets are uniformly bounded and nonnegative. For a finite subset $J$ of the tested tail, the closed convex hull of $(R_N(x))_{N\in J}$ is compact and consists of moment vectors under probability measures on $X$. Finite-dimensional separation, or finite minimax against the simplex on $J$, gives

$$
\inf_{\mu\in\mathcal P(X)}\max_{N\in J}\int R_N\,d\mu
=\max_{\theta\in\Delta(J)}\inf_{x\in X}\sum_{N\in J}\theta_NR_N(x).
$$

The infimum on the left is attained. The right side is at most $c_H(S)$, so the closed sets defined by $\int R_N\,d\mu\le c_H(S)$ have the finite intersection property. Compactness of the probability measures on compact $X$ gives one $\mu_H$ satisfying all the inequalities on the infinite tail. The converse bound follows by integration against each finite prior. Hence $c_H(S)=\min_\mu\sup_{N\in S,\ N\ge H}\int R_N\,d\mu$. This convexification averages regrets of individually revealed profiles, so no hidden correlation can suppress the deviator's best reply.

**Returning to an ordinary profile.** Fatou gives $\int\liminf_{N\in S}R_N(x)\,d\mu_H(x)\le c_H(S)$. Some single ordinary $x$ therefore has liminf no larger than $c_H(S)$. Send $H$ to infinity; the values $c_H(S)$ are nonincreasing. In the other direction,

$$
c_H(S)\le \inf_x\sup_{N\ge H}R_N(x).
$$

The limit of the right side equals $\inf_x\limsup_N R_N(x)$, as both infima commute. To compare the middle and right expressions in the theorem, take a fixed $x$ and a subsequence in $S$ realizing its liminf. By compactness pass to limits of the honest occupations and the individual regrets $a_i$ on that subsequence. In the cited transfer proof the optimal deviation account of coordinate $i$ at the root is the honest limiting payoff plus $a_i$. Implementing with arbitrarily small error yields a single profile whose all-large-horizon regret for coordinate $i$ is at most $a_i+o(1)$, simultaneously for every player. Keeping these separate bounds preserves their sum. Now take the infimum in $x$. This proves the equality. At value zero the same transfer supplies honest payoff convergence to the selected occupations up to the desired error. Compact subselection across tolerances freezes a payoff vector; the finitely many roots can be pasted after observing the initial state, with the maximum of their horizon thresholds.

## Necessary shape of a hard horizon distribution

If the common value is $u>0$, let $\eta>0$. For every lower horizon bound, finite priors of informed-horizon regret at least $u-\eta$ exist on **any** prescribed unbounded sequence, even one with its successive horizon ratios tending to infinity arbitrarily fast. Successively choose $k$ such finite priors, each strictly after the preceding support. Their equal mixture still has value at least $u-\eta$, since the infimum of the weighted profile costs is concave in the prior. It has largest atom at most $1/k$, and the prescribed separation holds between every two distinct support points. A hard prior can therefore be taken to have both negligible individual atoms and arbitrarily separated scales.

Let $B=\sum_i(\max g_i-\min g_i)$ and $d(N,M)=1-\min(N,M)/\max(N,M)$. Each finite mean payoff under fixed strategies changes by at most the player's payoff range times $d(N,M)$; this is the total variation distance of the uniform stage-date laws $U_N,U_M$. The supremum over a player's strategies preserves that bound. Thus $|R_N(x)-R_M(x)|\le2B\,d(N,M)$ uniformly in $x$. Replacing tested horizons by mesh points via any coupling costs at most $2B$ times the mean $d$ displacement. In particular rounding on a logarithmic mesh of width $a$ costs at most $2B(1-e^{-a})$ when the integer grid achieves that relative resolution.

There is a sharper single-prior dispersion bound. Put $\bar U=\sum\theta_N U_N$ and take a finite Nash equilibrium for stage-date evaluation $\bar U$. Each horizon-informed best reply, if used at $\bar U$, earns no more than the honest $\bar U$-payoff. Its $N$-stage payoff can be higher by at most its range times $\operatorname{TV}(U_N,\bar U)$. The honest $\theta$-average is exactly its $\bar U$-payoff, so summing gives

$$
\inf_x\sum_N\theta_NR_N(x)
\ \le\ B\sum_N\theta_N\operatorname{TV}(U_N,\bar U)
\ \le\ B\sum_{N,M}\theta_N\theta_M d(N,M).
$$

Thus a narrow cluster of horizons cannot be a hard prior of much larger size than its relative diameter. This argument only bounds the benefit from knowing the horizon; it does not exchange the horizon-specific supremum with expectation.

## Why uniform weights and a bounded number of atoms would be stronger

The following compact example concerns general losses, not strategic regrets in a physical stochastic game. It shows that the preceding minimax and regularity arguments cannot discard nonuniform weights or compactify the number of tested scales.

Take $X$ to consist of $\varnothing$ and all nonempty finite $F\subset\mathbb N$ with $|F|\le\min F$, given the subspace topology from $\{0,1\}^{\mathbb N}$. Every violation, including an infinite set, has a finite witness, so $X$ is compact. Choose $N_0=0$ and $N_k=2^{2^k}$, $k\ge1$. On each block $N_{k-1}<t\le N_k$ give profile $F$ the stage loss $\mathbf1_{\{2^k\notin F\}}$. Its finite Cesàro means $B_N(F)$ are continuous and tend to one for every $F$. Thus for every probability measure on $X$ their expectations tend to one; the compact dual gives value one for arbitrary finite priors on every unbounded tail.

Consider instead a uniform prior on any $\ell$ distinct $N_{k_j}$ with all $k_j\ge k_0$. Choose $F$ containing all their labels $2^{k_j}\ge\ell$ and no others. Its size is at most $\ell$, so it belongs to $X$. At each included label the mean is at most $N_{k_j-1}/N_{k_j}$. At most $\max(0,\lceil\log_2\ell\rceil-k_0)$ labels are excluded. Dividing by $\ell$ bounds their fraction by $C2^{-k_0}$, uniformly in $\ell$. The supremum of these uniform-prior values tends to zero as $k_0\to\infty$. Also, for any fixed support count $k$ and arbitrary weights far enough along this sequence, all $k$ labels can be put in one admissible $F$, making the value tend to zero. Subtracting $\min_F B_N(F)$ makes every single-horizon minimum exactly zero without changing these limiting conclusions: that minimum tends to zero, since choosing the two most recent block labels removes their whole contribution.

What remains for FC is to prove that the informed-horizon value vanishes in every physical finite game, or to show a positive lower bound in a particular game. Merely constructing a finite Nash equilibrium for the averaged stage-date law leaves the horizon-information benefit in the dispersion bound. The equality and the separation argument received an independent paper check. No computation or Lean build was run.
