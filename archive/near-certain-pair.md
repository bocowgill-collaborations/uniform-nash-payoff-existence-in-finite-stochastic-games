# Equilibria concentrated on a pair, and a failure of forcing that pair

Use the four-player partner singleton table with solo payoff zero. Opponents acting alone give $A_{ij}=4$ for a partner and $-1$ for a nonpartner. Write $r_i(T)$ for the absorption reward when the nonempty set $T$ quits, and
$$
 d_i(T)=r_i(T\cup\{i\})-r_i(T),\qquad i\notin T,\quad T\ne\varnothing .
$$
Each player's array of joining gains can be prescribed independently of that player's array of receipts when staying out. This lets the order of magnitude of a payoff change while keeping the joining gain fixed.

**Positive result.** Take any fixed finite completion with nonnegative pair receipts for the participants. Pay an additional $K w_{i,T}$ to each player $i$ when the *other* players' quitting coalition at the first quit is exactly $T$, for every $|T|\ge2$; $w_{i,T}$ is fixed. Suppose that $w_{i,T}>0$ for every rival pair $T$. Weights for three rivals may be arbitrary. For every sufficiently large $K$ the resulting game has a stationary uniform equilibrium. For any specified nonpartner pair of seeds it has one in which the seeds' joint quit probability in the first period tends to one as $K\to\infty$. In particular this is a family with compulsory and actually realized simultaneous quitting. All unperturbed three- and four-player rewards are unrestricted. Each finite $K$ defines an ordinary game without correlated randomization. With all weights equal to one this operation adds the same reward to a player upon seeing two or more simultaneous rival quitters, irrespective of its own decision at the final date.

For seeds $i,j$, write $S=\{i,j\}$. Their pair joining gains $d_i(j),d_j(i)$ are strictly positive since their participant receipts are nonnegative and staying out gives minus one. If every outsider has $d_k(S)\le0$, let both seeds quit surely and everyone else wait. Nobody can avert absorption, and all comparisons hold. Assume henceforth that $M=\max_{k\notin S} d_k(S)/w_{k,S}>0$, and let $E$ be the maximizing outsiders.

Use $\delta=K^{-1/2}$. Put the seeds' probabilities at $1-a\delta,1-b\delta$, respectively, and each outsider's at $C\theta_k\delta$, where $\theta$ belongs to the probability simplex on $E$ and is zero for outsiders outside $E$. Let $P_k$ denote the probability of no rival quitting in one stage, and let $V_k^W$ be the terminal payoff of always waiting against the stationary rivals. Near the proposed profile at least one rival has high hazard, so
$$
 V_k^W=\frac{\sum_{T\ne\varnothing}\Pr_k(T)\,r_k^K(T)}{1-P_k},
 \qquad
 G_k=\sum_{T\ne\varnothing}\Pr_k(T)d_k(T)-P_k V_k^W ,
$$
where $\Pr_k$ denotes the law of the rival quitting coalition, and $r_k^K$ is the perturbed table. The increment from a fixed rival outcome is still $d_k(T)$ since the added reward is independent of one's joining. $G_k$ is the payoff gain from quitting immediately over waiting forever. For stationary rivals with positive hazard every possible planned quit date gives a convex combination of those two payoffs. Thus a mixing actor needs $G_k=0$, an inactive actor needs $G_k\le0$.

For $(a,b,C)$ in any compact positive box and all $\theta$, the gain functions extend smoothly through $\delta=0$ and satisfy
$$
\begin{split}
 G_i &= d_i(j)-bC\sum_{k\in E}\theta_k w_{i,\{j,k\}}+O(\delta),\\
 G_j &= d_j(i)-aC\sum_{k\in E}\theta_k w_{j,\{i,k\}}+O(\delta),\\
 G_k/w_{k,S} &= d_k(S)/w_{k,S}-ab+O(\delta)\qquad(k\notin S).
\end{split}
$$
Indeed $P_i=b\delta+O(\delta^2)$, whereas $V_i^W=(C/\delta)\sum\theta_k w_{i,\{j,k\}}+O(1)$: a pair of quitting rivals typically consists of $j$ and one rare outsider. The symmetric estimate applies to $j$. Each outsider sees both seeds quit with probability $1-O(\delta)$, while $P_k=ab\delta^2+O(\delta^3)$. The expression for $P_kV_k^W$ is a rational function with denominator tending to one. Its powers of $\delta$ with negative exponent cancel termwise by the displayed orders of its factors, giving a smooth extension locally in all parameters including $\theta$.

Impose the three equations $G_i=G_j=\sum_{k\in E}\theta_k G_k/w_{k,S}=0$. At $\delta=0$ they uniquely determine $bC,aC,ab$ as the positive numbers
$$
 \frac{d_i(j)}{\sum\theta_k w_{i,\{j,k\}}},\quad
 \frac{d_j(i)}{\sum\theta_k w_{j,\{i,k\}}},\quad M.
$$
The logarithms of these three products form an invertible linear transform of $(\log a,\log b,\log C)$. The Jacobian in those unknowns is invertible and the solutions depend continuously on $\theta$. The implicit function theorem on a neighborhood of this compact graph gives continuous positive corrected $(a,b,C)$ for every $\theta$ and all small $\delta>0$. More explicitly use finitely many local neighborhoods; compactness and local uniqueness identify the branches on overlaps for sufficiently small $\delta$. The solution remains in a fixed compact positive box. All displayed formulas thus describe valid probabilities.

For this fixed $\delta$, project $\theta+(G_k/w_{k,S})_{k\in E}$ onto the probability simplex on $E$, evaluating the gains at its corrected parameters. At a Brouwer fixed point the support of $\theta$ maximizes the projected increment. Its $\theta$-weighted mean is zero by the third equation. All active outsiders have zero gain and the other tied outsiders have nonpositive gain. The outsiders outside $E$ have strictly negative gain by their fixed limiting gap. The seed equations give their required equalities. These are all the unrestricted terminal incentive comparisons. For each fixed large $K$ every player faces a seed with stationary hazard bounded away from zero even if it deviates, so absorption time is bounded in expectation uniformly over all deviations. Every $N$-stage comparison differs from the terminal comparison by $O_K(1/N)$; this gives the common horizon threshold. Other starting states are the absorbers.

**An obstruction using only bounded rewards.** A player strictly wants to join a lone nonpartner quitter in this sign class. It need not be possible to commit *any* two players to quit surely at a reached date of an exact equilibrium. Here is an example that permits arbitrary future continuations. Give $d_i(j)=1$ for every $i\ne j$ (so pair participants get 0 or 5). For each pair $S$ select a single outsider $f(S)$, listed in order of pairs $12,13,14,23,24,34$, as $3,4,2,4,1,2$. Give $d_k(S)=1$ for $k=f(S)$, and $-1$ to the other outsider. Set $d_k(T)=-1$ when $T$ contains all three other players. Set all nonparticipant receipts against at least two rivals to zero, or to any fixed numbers. This fully specifies a finite game.

If both players of $S$ quit surely, the outsider not selected by $f(S)$ strictly prefers waiting regardless of the selected player's action. The selected outsider must now join. At each resulting triple $T$, at most two of its pair subsets selected the missing member of $T$. Thus some member $x\in T$ has $d_x(T\setminus\{x\})=-1$. It must be an original seed, because the selected outsider has joining gain 1. It gains exactly one by continuing while the other two still quit. A reached date with two certain quitters cannot occur in any exact terminal Nash equilibrium. This argument also applies in the bonus family since all joining increments are unchanged. For large $K$ the stationary construction solves this very table with two nearly certain seeds. A reduction insisting on two irrevocable current quits would lose those solutions.

For an arbitrary fixed table with no added passive reward, the expansion above gives no control of actual continuation prices $P_k V_k^W$. Existence for every partner completion with nonnegative participant pair receipts, and a fortiori FC #7957, is still open here. This is a paper argument. A second reader reconstructed the three expansions, the nonsingular limiting system and the tied-outsider fixed-point argument. No solver or proof process was launched.
