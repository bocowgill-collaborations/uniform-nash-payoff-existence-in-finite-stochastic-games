# Simon’s four-player game with real stopping dates

**Theorem.** Let each of four players privately and independently choose a date in $[0,\infty]$. The players choosing the earliest finite date quit together. If everyone chooses infinity the payoff is zero. For the following date-independent Simon payoffs there exists $\delta>0$ such that every profile has a unilateral deviation gaining at least $\delta$. The proof gives an existence bound on $\delta$.

Index the players cyclically. A sole quitter earns 1. A continuing player earns 100 when her opposite player quits and zero otherwise. A quitter earns $-1$ when her successor quits, and 99 when her successor continues and some other player quits. A pure deviation is any finite date or infinity. Private randomization over these deviations cannot improve on their supremum. This definition uses ordinary Nash incentives at the initial date. [Simon, *A Topological Approach to Quitting Games*](https://doi.org/10.1287/moor.1110.0524)

Laraki, Solan and Vieille's Theorem 1.5 applies directly to these finite-player, constant-payoff, undiscounted timing games. Existence of an $\varepsilon$-equilibrium for every $\varepsilon>0$ implies existence of an exact Nash equilibrium. Thus exclusion of exact equilibrium also suffices here. Their journal article, §5.2, already exhibits a different three-player zero-sum timing game with a positive regret gap. The argument below directly excludes sequences with vanishing regret and identifies which intermediate-date deviations distinguish Simon's continuous and discrete versions. [Laraki, Solan and Vieille, *Continuous-time games of timing*, Theorem 1.5 and §5.2](https://doi.org/10.1016/j.jet.2004.02.001)

## Reduction to integer calendars with an idle date after every occupied date

Write $R=101$ for the payoff range. For a stopping-time law on $[0,\infty]$ with cumulative distribution $F$, give mass $1/m$ to each of the quantiles $F^{-1}(j/m)$, $1\le j\le m$, using infinity if the level is never attained at a finite date. The resulting cumulative distribution differs from $F$ and its left limits by at most $1/m$, comparing each with its own counterpart, including the limit at infinity.

With the other three realized dates fixed, the payoff as a function of one date $s$ takes constant values $a,b,c$ on $s<t,s=t,s>t$, where $t$ is the earliest of the fixed dates. Its integral is $c+(a-b)F(t^-)+(b-c)F(t)$. When all three fixed dates are infinite, the analogous two-piece formula uses $F(\infty^-)$. Changing this one marginal therefore changes expected payoff by at most $2R/m$. Successive replacement of the four independent marginals changes every honest payoff by at most $8R/m$. Replacing only the opponents changes the payoff of every pure deviation, uniformly in the deviating date, by at most $6R/m$. Thus maximum regret can increase by at most $14R/m$. Simultaneous atoms retain their correct payoff in this estimate.

Place the ordered distinct finite dates of the resulting joint support at integer dates $1,3,\ldots,2k-1$. Retain every player's mass at infinity. The honest outcome is unchanged. Each odd date in this finite range represents its original date. Each intervening even date represents a real point of the corresponding open interval. Every finite integer date after the last represents a real date after the last occupied date. Infinity represents infinity. This realizes all integer deviations in the real game, including deviations by a player who has no prescribed mass at the chosen date. If the smallest real support date is positive, deleting dates strictly before it only decreases available deviation gains. If the support is entirely at infinity, a finite solo deviation gains one.

Hence existence of real-date profiles with regret tending to zero would give a sequence of ordinary discrete profiles of regret $\varepsilon_k\to0$ with an idle date immediately after each occupied date. We show that such a sequence cannot exist.

## The limit on the absorption-probability clock

Here are the precise compactness and incentive facts used from the [discrete limit argument, §§1–5](simon-limit.md). They use ordinary root Nash regret. The compactness method also appears in [Ashkenazi-Golan, Krasikov, Rainer and Solan, §4](https://doi.org/10.1007/s10107-022-01807-6).

* For a profile let $S_n$ be the probability the game reaches date $n$, $x_n=1-S_n$, and $V_i(n)$ its conditional honest payoff. At positive survival, a pure action at $n$ followed by the prescription gains at most $\varepsilon_k/S_n$ conditionally. The same bound holds for any fixed alternative suffix, by following the profile to $n$.
* The perpetual outcome has probability at most $\varepsilon_k$. If an intended infinite date is moved to a late finite date, its limiting improvement on the opponents' perpetual outcome is one and its improvement on each opponents' finite outcome eventually vanishes. Independence and bounded convergence give the bound.
* Interpolate the cumulative absorbed mass $F_A^k$ of each coalition $A$ linearly on every date cell $[x_n,x_{n+1}]$, and append the perpetual mass as its own cell. The $F_A^k$ are 1-Lipschitz and sum to $x$. Take uniform limits $F_A$ and a Hausdorff limit $E$ of the closed date-cut sets (including 1). The perpetual coordinate vanishes. At $x<1$ define $Y(x)=\sum_Au(A)[F_A(1)-F_A(x)]/(1-x)$. These residual payoffs converge uniformly on compact prefixes. The limit is continuous there. At an original date cut the corresponding prelimit payoff equals $V(n)$.
* Each component $(l,r)$ of $[0,1]\setminus E$ is the limit of a single date cell and has a limiting product hazard $p$ with $r-l=(1-l)[1-\prod_i(1-p_i)]$. No $p_i$ equals one. Indeed, if $p_i\to1$ at dates with survival bounded away from zero, the partner and predecessor strictly prefer continuing by a margin bounded away from zero, so both their hazards tend to zero. The successor then strictly prefers quitting, so her hazard tends to one. This makes $i$ strictly prefer continuing, a contradiction. These comparisons hold before taking any post-value limit. In particular $r<1$. The one-step inequalities then pass to the limit. With continuation $W=Y(r)$, $p$ is a Nash profile at that date and has expected payoff $U=Y(l)$.
* At almost every $x\in E$, all density belongs to singletons and $F'_{\{i\}}(x)>0$ implies $Y_i(x)=1$. For the singleton-density assertion, a date cell of conditional absorption probability $h$ has probability at most $6h^2$ of a multiple quit, by independence. On a compact prefix the small date cells thus contribute arbitrarily little multiple-quitter density. The finitely many cells longer than any fixed threshold contribute in limiting gap interiors. For the incentive assertion, let $B_i$ be the best pure-date payoff and $L_i(n)$ the payoff from quitting at date $n$. Waiting until $n$ and then following the prescription gives
  $$
  B_i-L_i(n)\ \ge\ \Pr(D_j\ge n\text{ for all }j\ne i)\,[V_i(n)-Q_i(n)],
  $$
  where $Q_i(n)$ is the payoff of quitting immediately at that reached date. Integrating against the player's own date law bounds her total terminal participation on dates with $V_i(n)-Q_i(n)>b$ by $\varepsilon_k/b$. At short cells on a compact prefix $Q_i(n)$ approaches one uniformly as the cell-length threshold goes to zero. Thus her singleton density vanishes almost everywhere on $E\cap\{Y_i>1\}$. The following idle-date inequality supplies the lower bound.

**Post-values at physical cuts.** Fix $x\in E$ with $0<x<1$. Approximate $x$ by nonzero original date cuts below one. For large $k$ they are actual calendar cuts because the perpetual mass is at most $\varepsilon_k$. Each chosen cut is the endpoint of a positive-length occupied cell, possibly repeated across zero-length cells. The first idle date after that cell has exactly the same cut and honest value. At this date immediate quitting gives one. The root-deviation bound and compact-prefix convergence give $Y_i(x)\ge1$ for every $i$. In particular every gap satisfies $W\ge\mathbf 1$.

**Welfare at every reached cut.** Each player can continue forever from any reached date, receiving 100 whenever her opposite player belongs to the original first quitting coalition. To see the lower bound, couple the deviation with a dummy draw from her own prescribed residual law. On that event removing her own quit leaves her partner among the earliest opponents. Summing over players counts every finite terminal event at least once. The conditional perpetual probability is at most $\varepsilon_k/S_n$, and summing the four incentive errors costs at most $4\varepsilon_k/S_n$. Passage to the limit gives $\sum_iY_i(x)\ge100$ at every $x\in E$, $x<1$, including $x=0$.

## The possible gaps

Write $a_i=1-p_i$ and $R_i=\prod_{j\ne i}a_j$. No hazard is one, so every player has continuing in her support. The two action payoffs give
$$
 C_i=100p_{i+2}+R_iW_i=U_i,\qquad Q_i=-1+100a_{i+1}-98R_i.
$$
When $p_i>0$, $Q_i=U_i$, which gives
$$
 (W_i-1)R_i
 =99p_{i-1}a_{i+1}a_{i+2}-p_{i+1}-p_{i+2}-99p_{i+1}p_{i+2}.             \tag{1}
$$
In a support of size two or three, take an active player whose predecessor is inactive. At least one of her successor and opposite is active, so (1) gives $W_i<1$. Every gap is therefore either a singleton or fully mixed. On a singleton gap for $i$, the same equations give $U_i=W_i=1$. Since the intervening interpolated absorption pays her one, her own $Y_i$ equals one throughout that closed gap.

**Every fully mixed gap has $U_i>1$ for all $i$.** Suppose $U_{m-1}\le1$ and write the four hazards starting at $m$ as $(P,X,Y,Z)$. The formula for $Q_{m-1}$ gives
$$
 X+Y-XY\le \frac{P}{49(1-P)}.
$$
Using $W_{m-1}\ge1$ in (1) and the preceding bound on $(1-X)Y$ gives
$$
 0\le99Y(1-P)(1-X)-P-X-99PX
 \le (50/49)P-100X.
$$
Hence $X\le P/98$. Applying (1) to $m+2$ now gives
$$
 P+Z+99PZ\le99X(1-Z)(1-P)\le (99/98)P(1-P).
$$
As $P>0$, this implies $P\le1/99$ and $Z\le P/98$. Also $Y\le P/[49(1-P)]$. All four hazards are at most $1/99$. Yet $Q_i\le1+98(p_{i-1}+p_{i+2})$ for each player, whence $\sum_iU_i\le4+784/99<100$, contradicting the welfare floor.

The same payoff upper bound implies that every fully mixed gap has $\sum_i p_i\ge96/196$. Thus its conditional absorption probability is at least $\max_i p_i\ge96/784$. Only finitely many fully mixed gaps can start before any specified $x<1$, because each has length at least $(1-x)96/784$.

If a fully mixed gap begins at $x>0$, all four values are strictly above one in a left neighborhood of $x$, by continuity. No singleton gap can meet that neighborhood. Its intersection with $E$ has measure zero because almost everywhere on $E$ at least one active singleton density is positive and that player's value is one. The neighborhood is therefore covered almost everywhere by finitely many fully mixed gaps. One must end exactly at $x$. Iterating, with only finitely many such gaps starting before $x$, leads to zero. All fully mixed gaps form a consecutive initial chain.

## An infinite fully mixed chain is impossible

We use the [opposite-partner expansion, with its singular-value proof](simon-symmetry.md#opposite-partner-expansion-in-a-fully-mixed-step). Its only hypotheses are full indifference, all hazards strictly between zero and one, and $\sum_i U_i\ge100$. At each such step, for an absolute $\kappa>1$,
$$
 \|(W_1-W_3,W_2-W_4)\|_2
 \ge\kappa\|(U_1-U_3,U_2-U_4)\|_2 .
$$
For clarity, with waiting probabilities $a,b,c,d$, the vector of current opposite differences is
$$
 \begin{pmatrix}98bd&100\\-100&98ac\end{pmatrix}
 \begin{pmatrix}a-c\\b-d\end{pmatrix}.
$$
This matrix has positive determinant. On an infinite consecutive full chain, next values are the current values of the next gap, and all such payoff differences are bounded. Repeated expansion forces both differences to vanish at every step. Invertibility then gives $a=c,b=d$ at every step.

Denote the opposite teams' values by $U_A,U_B,W_A,W_B$. Substituting waiting probabilities $(a,b,a,b)$ in the action-payoff equations gives
$$
 \frac{U_A+1}{U_B+1}=\frac ba=\frac{W_B+98}{W_A+98}.
$$
Indeed the current numerators are $b(100-98ab)$, $a(100-98ab)$. The last two values plus 98 are $[100(a+b)-101]/(ba^2)$ and $[100(a+b)-101]/(ab^2)$ for $W_B,W_A$, respectively. They are strictly positive. For $z,w\in[0,100]$, integration gives
$$
 |\log((z+98)/(w+98))|\le(101/198)|\log((z+1)/(w+1))|.
$$
The initial cut also has nonnegative coordinates by the option to continue forever. Boundedness of the next log-ratios and iteration now give $U_A=U_B$ and $a=b$ at every step.

Write $p$ for the common quit hazard and $r=1-p$. The current common payoff is $Q=-1+100r-98r^3$, and $Q=100p+r^3W$. Put $G=100/(1+r+r^2)$. It follows that
$$
 Q-W=(1-r^3)(G-Q)/r^3 .
$$
This is positive. For $0<p\le1/6$, expanding in $p$ gives $Q\le1+194p\le100/3<G$. For $p\ge1/6$, $Q\le1+98\max_{[0,1]}(r-r^3)=1+196/(3\sqrt3)<39$ and $G\ge3600/91>39$. The welfare bound yields $p\ge96/784$. Also $W+98=[200r-101]/r^3>0$ gives $p<99/200$. On the compact interval between these two bounds, the continuous difference $Q-W$ has a positive minimum. A bounded scalar continuation payoff cannot fall by this amount at each step of an infinite chain. Hence there are only finitely many fully mixed gaps.

## The residual singleton mass

Let $x_0<1$ be the end of the full chain, taking $x_0=0$ when there are no full gaps. On the entire suffix, the only absorbed coalitions of positive mass are singletons. Set
$$
 z_i(x)=F_{\{i\}}(1)-F_{\{i\}}(x),\qquad
 R_{ij}=u_i(\{j\})-1,\qquad x_0\le x\le1 .
$$
Then $\sum_i z_i=1-x$ and $Rz=(1-x)(Y-\mathbf1)$ for $x<1$. The matrix $R$ is symmetric with diagonal zero, both neighbors $-1$, and the opposite entry 99. Whenever $F'_{\{i\}}>0$, almost everywhere on this suffix $Y_i=1$. This was proved on $E$ and on every singleton gap individually. Absolute continuity therefore gives
$$
 (z^\mathsf T Rz)'=-2\sum_iF'_{\{i\}}(Rz)_i=0
$$
almost everywhere. Since $z(1)=0$, the quadratic is identically zero.

Choose a cut $x\in E\cap[x_0,1)$ with $x>0$. Such a cut exists: if $x_0>0$ use $x_0$, and if $x_0=0$, absence of a cut strictly between zero and one would make $(0,1)$ a forbidden last gap. Then $z\ge0$, $z\ne0$, and $Rz\ge0$ by the idle-date bound. Consequently $z_i(Rz)_i=0$ for all $i$. A singleton support has a negative neighboring row. With two positive coordinates, the row of either active player is the nonzero mutual entry times the other player's positive coordinate. With three positive coordinates, the player opposite the missing coordinate has a strictly negative row. With four, $Rz=0$ is impossible because the column sums are 97 and $\sum z_i>0$. This contradiction proves the theorem.

## Consequences for discrete calendars

On the ordinary positive-integer calendar Simon's table has a certified exact equilibrium of period 1856. Giving each player any fixed positive finite number $K$ of ordered decision dates per period of the original clock yields again an ordered copy of the positive integers. Relabeling the same periodic equilibrium works on this refinement when the players may use all its dates. The dense-time theorem concerns the game with real stopping dates, where a player can also act strictly between any two consecutive atoms of a proposed calendar. It gives no negative result for the finite-state discrete-time stochastic-game existence problem. [Discrete periodic equilibrium and certificate](simon-periodic-proof.md)

There is a quantitative interpretation for a fixed ordinary discrete profile of root regret $e$. Place its first date at real time zero and its later dates at consecutive integers. Between each consecutive pair there is one additional payoff-equivalence class of deviations. Let $D_i$ be player $i$'s original prescribed date and $V_i(t)$ the value of starting her prescribed suffix at old date $t$, against rivals conditioned on all reaching $t$. For a zero-probability own history, use any specified behavioral continuation there. Quitting in the gap immediately preceding $t$ and waiting to $t$ to follow this suffix have identical outcomes when some rival quits before $t$. Their root payoff difference is exactly
$$
 \Pr(D_j\ge t\ \text{for all }j\ne i)\,[1-V_i(t)].
$$
The waiting deviation is available in the original game and gains at most $e$. Choose any $\delta$ strictly between zero and the dense model's infimum of maximum regret. If $e<\delta$, some player obtains a gain exceeding $\delta$ at an inserted gap, because old pure dates and infinity give at most $e$. For that player and date the displayed weighted deficit exceeds $\delta-e$. Thus any sequence of discrete equilibria with regret tending to zero has an intervening-date incentive bounded away from zero when embedded in real time.
