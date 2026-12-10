# Common and opposed preferences over absorption

The game has finitely many states, players, public actions and bounded stage rewards. The designated absorbers $F$ pay constant rewards $r_i(f)$. Within the live states, transitions and stage payoffs are unrestricted. Write $m_i(s)$ for the physical uniform upper minmax with independent opponents.

## One common order

Assume $r_i(f)=b_i+d_i\theta(f)$ with $d_i\ge0$ for every $i$. This requires a common *affine* index for lotteries over endpoints. In any such finite game with a nonempty live set there is a live state with a uniform Nash payoff. In particular the full FC assertion holds for such games with one live state. There is also a sufficient condition covering every live start in a multistate game.

Call a joint control from $s$ proper if it reaches $F$ almost surely. If proper controls exist from every state, define
$$
 U(s)=\sup_{\pi\ {\rm proper\ from}\ s}\mathbb E_\pi[\theta(S_\tau)],
 \qquad U(f)=\theta(f).
$$
A controller can choose any pure joint action and use all public history and its own randomization. If $b_i+d_iU(s)\ge m_i(s)$ for every state and player, the vector $v_i(s)=b_i+d_i U(s)$ is a uniform Nash payoff from all starts.

**Proof.** First make a proper pure fallback policy with finite expected absorption time from every state. Among all joint controls the maximal probability of absorption by horizon $H$ tends to one at every start by proper reachability. A finite-horizon maximizer is deterministic by backward induction. Choose one $H$ that gives absorption probability at least one half for every start; restarting its deterministic policy in successive $H$-stage blocks gives a common geometric tail. Splicing near-optimal proper controls at every successor shows $\sum_z P(z\mid s,a)U(z)\le U(s)$ for every pure joint move $a$.

For each accuracy choose near-optimal proper controls from every start. Truncating them at some common finite $T$, then using the fallback, changes their endpoint means by at most the scalar reward range times the chance of truncation. Optimize the finite $T$-stage terminal-payoff problem with the known expected scalar of the fallback at each cutoff state. A deterministic joint plan attains its optimum at all starts. Appending the fallback gives a proper deterministic plan whose honest terminal means are within the chosen accuracy of $U$. Its honest expected time to absorption is at most $T+2H$ uniformly in starts.

Prescribe the plan until absorption or a first observed action mismatch. On mismatch punish the identified actor at the actual successor with the original uniform minmax. Under any unilateral behavior the expected number of stages preceding and including the first mismatch or absorption is bounded by the honest expected absorption time: couple the two plays before disagreement, on which the public prescription is pure. Before this stopping date $U(S_t)$ is a supermartingale even at the mismatching action, by the pure-row inequality. At absorption its value gives the true reward under $b_i+d_iU$. At mismatch the same function bounds the successor minmax; here nonnegativity of $d_i$ matters. More explicitly, stop the supermartingale at the first post-move successor on mismatch or absorption, or after $K=\lfloor\sqrt N\rfloor$ stages, whichever comes first. The probability of an unresolved stop at $K$ is at most $(T+2H)/K$ uniformly over unilateral deviations. Early stage payoffs cost $O(K/N)$; the post-stop punishments have the requested slack for every remaining horizon of at least $N-K$, once $N$ is sufficiently large. These estimates bound every unilateral expected average by $b_i+d_iU(s)$ plus the chosen slack and a common vanishing term. Applied to honest play, the duration estimate places its payoff near the selected honest terminal mean at all large horizons. Choosing all initial slacks small gives the two FC inequalities.

For existence at some live state, suppose that none is solved. Then the [Martin-source alternative](martin-survival-source.md) supplies, for all sufficiently small tolerances, honest independent profiles that reach $F$ almost surely from each live state. Their mean terminal payoffs are at least $m_i(s)-\eta$ for every player. Hence proper controls exist at every state and $b_i+d_iU(s)\ge m_i(s)$ everywhere. The preceding implementation gives a contradiction. If $F$ is empty, the survival alternative immediately yields a solved live state. In a multistate game, a previously solved live state may have a payoff vector off the terminal line. The conclusion about one live state therefore does not by itself induct across all the original states.

## Two terminal utility types at one live state

Suppose there is one live state. After positive affine normalizations of individual utilities, each nonflat player's absorbing reward has one of at most two forms $u_G(f)$, indexed by a team $G$. The physical live rewards of members of a team can differ arbitrarily. Opposite preferences over a line give $u_+(f)=\theta(f)$, $u_-(f)=-\theta(f)$. For this part use the normalized units for each player's security floor $m_i$. An affine change back to physical units can be absorbed in the final choice of the tolerances.

For player $i$, opponents' product $y$ and own pure action $a$, put
$$
 e_i(a,y)=\sum_{f\in F}P(f\mid a,y),\qquad
 D_i(a,y)=\sum_{f\in F}P(f\mid a,y)r_i(f),\qquad
 \Phi_i(z)=\min_y\max_a\bigl(D_i(a,y)-e_i(a,y)z\bigr).
$$
The continuous nonincreasing function $\Phi_i$ has zero set an interval $[L_i,U_i]$ allowing infinite endpoints. It contains $m_i$ by the limiting upper-minmax Bellman equation. If the live stage payoff is replaced by a constant $c$, the new upper minmax is
$$
                         p_i(c)=\operatorname{proj}_{[L_i,U_i]}c.
$$
Indeed its discounted value $w$ with normalized rate $\lambda>0$ solves $\lambda(w-c)=(1-\lambda)\Phi_i(w)$. If $c$ is in the interval, $w=c$; if $c<L_i$, $c\le w\le L_i$ and every vanishing-discount limit must be a zero, hence equals $L_i$. The reflected argument handles $c>U_i$. This convention pays $c$ on the physical action date and the absorbing reward from the successor onwards. [Neyman, §3 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

For each team set
$$
        M_G=\max\{m_i:i\in G,\ m_i>L_i\}.
$$
If the set is empty one may choose any finite $M_G$. Flat players, whose true reward at absorption is a constant $b_i$, are omitted from these maxima. If any flat player has $m_i>b_i$, the [terminal-hull test](martin-survival-source.md) already proves existence at the one live state. Otherwise they may be given a fictitious utility of either team in the surrogate below.

**Exposure condition.** For every all-live product $x$, some nonflat player $i\in G$ with $U_i\ge M_G$ has an action $a$ such that
$$
 e_i(a,x_{-i})>0,\qquad
 D_i(a,x_{-i})/e_i(a,x_{-i})\ge M_G .                            \tag{1}
$$
Under this condition the original game has a uniform Nash payoff. There is no lower bound on exposure in (1), and a given action can be blocked by other rival products.

To prove this, fix $\delta>0$. Give every member of team $G$ the common live reward $c_G=M_G-\delta$ at all physical action tuples, keeping its specified terminal utility $u_G$. Treat the flat players' actions as before with their assigned fictitious team utility. This is an ordinary absorbing team game. Solan's Theorem 3.5 gives a uniform equilibrium payoff, with opponents still randomizing independently. The definition on pp. 247–249 implies the required small-regret and fixed-target estimates after rescaling the accuracy. His action-specific absorption probability $w(a)$ is unrestricted; conditional lotteries over absorbing labels may be replaced by their means in that theorem because every subsequent payoff is fixed by the realized label. [Solan, *Absorbing Team Games*, Definitions 2.1–2.2 and Theorem 3.5](https://www.math.tau.ac.il/~eilons/team.pdf)

For each nonflat member, $p_i(c_G)\ge m_i-\delta$. For $m_i=L_i$ use $p_i(c_G)\ge L_i$; otherwise use $c_G\ge m_i-\delta$ and the fact that the zero interval contains $m_i$. If arbitrarily accurate surrogate witnesses have probability of eternal survival bounded away from zero, the [surviving occupation theorem](survival-occupation-necessity.md) and compactness give an all-live product $x$ at which every unilateral successor-minmax cap in the surrogate is at most that player's constant live reward. For instance, take a cluster point of products in the supports of the vanishing-slack occupations. Every occupation has mean $c_G$ for team $G$ because it is supported at the live state. At a player in (1) we have $p_i(c_G)\ge c_G$ since $U_i\ge M_G$. The proposed action has successor-minmax expectation at least
$$
                  (1-e_i)c_G+e_iM_G=c_G+\delta e_i>c_G .
$$
This is a contradiction. Thus at fixed $\delta$ the eternal-survival probabilities tend to zero as the surrogate tolerances vanish.

Choose one such witness for each $\delta\downarrow0$ with both regret and honest eternal-survival probability tending to zero. Cut its tree at a finite horizon so late that the honest live-cutoff probability $q$ tends to zero. In the original finite terminal tree, an absorber pays its true reward and a live cutoff pays its true $m$. For nonflat players, after any cutoff history extend a deviating prefix with a best response to the fixed surrogate opponents for each remaining horizon. The remaining value is at least the corresponding finite-horizon upper minmax, tending to $p_i(c_G)\ge m_i-\delta$. With the length of the prefix fixed, take the original comparison horizon to infinity; honest surrogate play differs from its finite terminal payoff by at most a constant times $q$ in this limit. Thus finite terminal regret is at most the surrogate regret plus $\delta+O(q)$, even for a deviation that makes cutoff certain. For a flat player every true terminal payment is at most $b_i$, and honest payment is at least $b_i-O(q)$; this argument does not require agreement with the fictitious utility. The [finite-prefix implementation theorem](minmax-timeout.md#extension-of-the-sufficient-direction-to-several-live-states) now supplies a uniform Nash payoff in the physical game.

One may more generally use any sequence of team constants $c_G^n$ with $p_i(c_G^n)\ge m_i-o(1)$ for all nonflat players for which the all-live cap inequalities have no common solution for each $n$. This includes the case $L_i>c_G^n$ for some player, since every cap dominates that player's surrogate upper minmax. Formula (1) is an explicit sufficient test in the observed action and transition data.

**Physical actions at a failed test.** Fix a team with finite $M_G=\max_{i:m_i>L_i}m_i$ attained by $i$. At a product from a surviving constant-price surrogate with $c_G=M_G-\delta$, this player's surrogate minmax is at least $c_G$, since $U_i\ge m_i=M_G$. Consequently every unilateral action with $e_i>0$ has conditional exit payoff at most $c_G<m_i$. There must be a pure unilateral action with $e_i=0$ whose expected physical current reward against the stationary $x_{-i}$ is at least $m_i$. Indeed the best limiting discounted response against these fixed opponents is a stationary pure action at the one live state. Its limit is the maximum over the finitely many pure actions of the physical current reward for $e_i=0$ or of $D_i/e_i$ for $e_i>0$. This maximum is at least $m_i$ by convergence of the physical discounted upper minmax. Thus a resistant row must offer an all-live, physically paying response to every such team member. These are unilateral statements at the same rival prescription; combining the responses of several players can cause absorption.

## Why opposite endpoint preferences still leave a case

Take two players on each side. They may all refuse, or each may offer label 0 or 1. Absorption requires four offers and pays a public label $\theta$ equal to 1 if all offers are 1 and to 0 otherwise. The teams have true terminal utilities $\theta$ and $-\theta$. Players also independently choose a high or low private-effort action each period, which is publicly observed with their other action. On a live move, player $i$'s payoff is $k_i$ for high effort and $k_i-1$ for low effort, where $k_i$ may vary within a team. The action at the absorption date may be paid by this same rule. Each true live minmax is $k_i$: refusing with high effort guarantees it, and a permanently refusing rival caps the payoff at it. The zero interval of every $\Phi_i$ is the whole line because each player or the opponents can prevent absorption against any actions of the other side.

Under any chosen team constants, unanimous refusal and low effort forever is an exact surrogate equilibrium, since one player cannot produce absorption. Switching to high effort every date gains one in the physical game. All-refusal and high effort is an actual exact equilibrium. For example take $k_i$ in $[0,0.4]$ on the positive side and $[-1,-0.6]$ on the negative side, so a whole interval of mean terminal labels is individually rational. Thus even the existence of strictly acceptable terminal means does not force surrogate witnesses to terminate. In general an all-live product where every promising unilateral exposure is blocked or strictly adverse remains outside the two-team proof.
