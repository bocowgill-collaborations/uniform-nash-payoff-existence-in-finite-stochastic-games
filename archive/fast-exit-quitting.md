# Fast absorption in ordinary quitting games

In a finite ordinary quitting game, an approximate Nash profile of the $N$-stage game can be truncated and extended to a uniform equilibrium when its expected fraction of live stages tends to zero. If a player strictly prefers quitting alone to perpetual continuation, this criterion characterizes each uniform equilibrium payoff. Two finite linear programs below give sufficient conditions on the payoff table.

There is one live state, with payoff $c$ when everyone continues. Write $r(S)$ for the payoff from the nonempty first quitting coalition $S$, repeated from that date onward, and $s_i=r_i(\{i\})$. Take $R$ as a common bound on all coordinate ranges of the payoffs. Write $\tau$ for the first quitting date, with $\tau=\infty$ on perpetual continuation. The alternative convention in which the absorbing payoff starts a date later changes a finite average by at most $R/N$.

Let $m_i^N$ be the upper minmax for the $N$-stage average against independent behavioral opponents. These quantities converge to the uniform upper minmax $m_i$. This is also the terminal upper minmax here. Every play's stage average tends to its terminal payoff, including $c_i$ on perpetual continuation. The uniform minmax upper strategy can be tested against each fixed reply and then passed to the limit. Against each fixed opponents' profile, the uniform response approaching the lower bound can likewise be passed to the limit. Dependence of this response on the opponents' profile is allowed. [Neyman, *Stochastic Games: Existence of the Minmax*, §1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

## Equivalence for a fixed payoff

Write $\gamma_N$ for the vector of expected $N$-stage averages and $\Delta=\max_i(s_i-c_i)$. If $\Delta>0$, the following three conditions on a vector $v$ are equivalent.

1. $v$ is a uniform Nash equilibrium payoff of the ordinary game.
2. For some sequence $N\to\infty$, there are $N$-stage profiles $x^N$ with Nash regret tending to zero, $\gamma_N(x^N)\to v$, and
   $$
   \alpha_N=\frac1N\mathbb E_{x^N}\min\{\tau-1,N\}\longrightarrow0 .
   $$
3. There are finite prefix profiles with timeout probability and Nash regret tending to zero, whose payoffs tend to $v$, when a prefix ending without absorption pays $m$.

The implications $2\Rightarrow3\Rightarrow1$ hold for every $c$. When $\Delta\le0$, the perpetual-continuation profile itself is an equilibrium. In the one-player game with $c=1$ and $s=0$, a near-optimal $N$-stage strategy has live fraction approaching one. This explains the hypothesis on the reverse implication.

**From uniform equilibria to fast absorption.** Fix a uniform $\varepsilon$-witness. Its terminal payoff is within $\varepsilon$ of $v$, and its terminal regret is at most $\varepsilon$, by bounded convergence for the prescribed profile and each fixed deviation. Under the convention bounding a deviator by $v_i+\varepsilon$ instead of bounding regret, use $2\varepsilon$ for the latter. Write $D_i$ for independent planned quitting dates. A player realizing $\Delta>0$ can replace only the atom $D_i=\infty$ by a fixed late date $L$. On every path with some finite planned date, the outcome eventually agrees with the prescribed outcome as $L\to\infty$. If all dates are infinite, the limiting gain is $\Delta$. Thus $\Pr(\tau=\infty)\le2\varepsilon/\Delta$. For this fixed profile $\alpha_N\to\Pr(\tau=\infty)$. Choose $N$ large enough for this convergence and the uniform payoff and deviation bounds, then take $\varepsilon\downarrow0$. [Planned-date and terminal-payoff argument](finite-certificates.md)

**From fast absorption to a finite prefix.** Write $a_N$ for the finite regret. Choose $T=\lceil N\sqrt{\alpha_N+1/N}\rceil$ for large $N$. Then $T/N\to0$, $N-T\to\infty$, and $q_N=\Pr(\tau>T)\le N\alpha_N/T\to0$. In the prefix game pay $r(S)$ on absorption by $T$ and $m$ on timeout. Its prescribed payoff differs from $\gamma_N(x^N)$ by at most $R(T/N+q_N)$.

For each unilateral prefix deviation, extend it on the live history at $T$ by a best response to the prescribed opponents during the remaining $N-T$ stages. The opponents' suffix is a valid independent profile, so this response earns at least $m_i^{N-T}$ there, even if the deviation makes timeout certain. Comparing the $N$-stage deviation to its prefix payoff loses at most $RT/N+\lVert m^{N-T}-m\rVert_\infty$. Hence the finite-prefix regret is at most

$$
 a_N+R(2T/N+q_N)+\lVert m^{N-T}-m\rVert_\infty .
$$

**From a finite prefix to a uniform equilibrium.** Let $z_i=\Pr(D_i>T)$ for a prescribed prefix with regret $a$ and timeout probability $q=\prod_i z_i$. Select $j$ with smallest $z_j$ and prescribe an independent upper-minmax punishment of $j$ after timeout. Against a deviation by $j$, the terminal best-response payoff there is at most $m_j+h$ for arbitrarily small $h>0$. For a deviation by $i\ne j$, the probability of timeout is at most $u_i=\prod_{k\ne i}z_k$. Since $u_i\le z_j\le z_i$, we have $u_i^2\le q$. The prescribed payoff changes by at most $Rq$, giving terminal regret at most $a+h+R(\sqrt q+q)$. The terminal-to-Cesàro argument for fixed planned-date profiles handles deviations that depend on the horizon. Taking a sequence of increasingly accurate prefixes gives $v$. [Minmax-timeout theorem](minmax-timeout.md) · [Uniform transfer](finite-certificates.md)

## A linear program using individual rationality

Let $z_S$ be the expected fraction of an $N$-stage profile's dates paid at the first coalition $S$. Together with $\alpha=\alpha_N$ these variables are nonnegative and sum to one. The expected payoff is exactly

$$
 u=\alpha c+\sum_{S\ne\varnothing} z_Sr(S).
 \tag{1}
$$

A profile of regret at most $a_N$ satisfies $u_i\ge m_i^N-a_N$. Therefore every limit of occupations for $a_N\to0,\ N\to\infty$ satisfies $u\ge m$ componentwise. Consider the program maximizing $\alpha$ subject to these limiting inequalities, (1), and the probability constraints. Its feasible set is nonempty by finite-horizon Nash existence and compactness.

If the maximum is zero, every sequence of approximate $N$-stage Nash profiles absorbs fast in the sense of condition 2. In particular exact finite equilibria admit a subsequence whose expected payoffs converge to a uniform equilibrium payoff. The zero maximum is equivalent to the existence of a vector $w\ge0$ satisfying

$$
 w\cdot r(S)\le w\cdot m\quad(S\ne\varnothing),\qquad
 w\cdot c<w\cdot m .
 \tag{2}
$$

Indeed, a positive live gap in (2) implies a zero maximum by summing the inequalities against the occupation weights. Conversely the linear-program dual minimizes $t-w\cdot m$ over $w\ge0$ subject to $t\ge w\cdot r(S)$ and $t\ge1+w\cdot c$. Its optimum of zero is attained. For every subsequential uniform payoff obtained here, $v_i=m_i$ whenever $w_i>0$. Thus a strictly positive $w$ yields precisely the payoff $m$.

## A stronger test from the deviation that never quits

Set

$$
 \ell_i=\min\bigl(\{c_i\}\cup\{r_i(T):\varnothing\ne T\subseteq I\setminus\{i\}\}\bigr).
$$

For each nonempty $S$, define $d_i(S)=0$ if $i\notin S$, $d_i(\{i\})=s_i-\ell_i$, and $d_i(S)=r_i(S)-r_i(S\setminus\{i\})$ when $i\in S,\ |S|\ge2$. Every profile of $N$-stage regret $a_N$ satisfies

$$
 \sum_{S\ne\varnothing}z_S d_i(S)\ \ge\ -a_N
 \qquad (i\in I).
 \tag{3}
$$

To verify this, sample the independent planned dates and an independent uniform score date in $\{1,\dots,N\}$. On a live score date, removing $i$'s planned quit changes nothing. If the score date is paid at $S$ with $i\notin S$, it is likewise unchanged. If $i$ is in a first group of two or more quitters, changing her date to infinity replaces $S$ by $S\setminus\{i\}$ at that very date. When $S=\{i\}$, her counterfactual score is at least $\ell_i$, whether or not a rival has quit before the score date. The expected difference of prescribed and deviating payoffs is at most the left side of (3), and equilibrium bounds that difference below by $-a_N$.

Add (3) with right side zero to the limiting occupation program. If its maximum live fraction is zero, the same uniform-payoff conclusion holds. Equivalently, there exist $w,h\ge0$ for which

$$
 w\cdot r(S)+h\cdot d(S)\le w\cdot m\quad(S\ne\varnothing),\qquad
 \delta=w\cdot m-w\cdot c>0 .
 \tag{4}
$$

The duality argument for (2) applies with one further nonnegative multiplier $h_i$ per deletion constraint. For any such certificate the finite-horizon live fraction obeys

$$
 \delta\alpha_N
 \le \|w\|_1(\|m^N-m\|_\infty+a_N)+\|h\|_1a_N .
$$

This follows by adding the two sets of lower bounds to (1), then applying (4) to its terminal weights. If $w_i>0$, the limiting payoff in that coordinate again equals $m_i$.

## Two payoff tables

**Deletion strengthens the test.** Let $c=(0,0)$, $r(\{1\})=(0,0)$, $r(\{2\})=(2,1)$, and $r(\{1,2\})=(1,3)$. Then $m=(0,1)$. Player 1 earns at least zero always, and a perpetually continuing opponent caps her payoff at zero. Player 2 can quit immediately for at least one, and a perpetually continuing opponent caps her payoff at one. The occupation with half its weight on $c$ and half on the joint quit is individually rational. For player 1, however, (3) requires $-z_{\{1,2\}}\ge0$ in the limit. Player 2's rationality condition then forces $z_{\{2\}}=1$. The strengthened test proves fast absorption of every sequence of approximate finite equilibria.

**A componentwise live-payoff gap allows long waits.** Let $c=(0,0)$, $r(\{1\})=(1,0)$, $r(\{2\})=(0,1)$, and $r(\{1,2\})=(2,2)$. Here $m=(1,1)$, by the same immediate-quit guarantee and never-quit upper bound for each player. For even $N$, have both players wait $N/2$ dates, then quit together; prescribe immediate joint quitting at every subsequent live date. Their honest $N$-stage payoff is $(1,1)$. Quitting earlier gives at most one, and waiting alone at the joint date gives zero. These are even subgame-perfect $N$-stage equilibria. They spend exactly half the horizon live. The same game has an immediately absorbing equilibrium. Thus a positive maximum in either program can leave both fast and slow equilibrium selections available.

## Singleton support on a strict face

Suppose (2) holds with $w_i>0$ for every player and strictly for each coalition of size at least two. Then there is a probability vector $q$ on players such that

$$
 m=\sum_i q_i r(\{i\}),\qquad q_i>0\implies s_i=m_i.
 \tag{5}
$$

To prove the support restriction, select exact finite-horizon subgame-perfect equilibria by backward induction. In any live subgame with $H$ dates remaining, the equilibrium payoff has coordinate floors $m_i^H$ and weighted upper bound $w\cdot m$. Positivity of all weights implies that every such payoff converges to $m$ uniformly as $H\to\infty$. At the root the expected live fraction and every nonsingleton terminal fraction tend to zero by strictness in (2).

Fix $i$ with $s_i\ne m_i$. At a date in the first half of a large horizon where $i$ quits with positive probability, her immediate-quit payoff equals her subgame value. If the conditional probability of a rival quit there is $e$, the immediate-quit payoff differs from $s_i$ by at most $Re$. Thus $e\ge\eta_i>0$ uniformly over these dates. Conditional independence implies that the probability of $i$'s participation there is at most $1/\eta_i$ times the probability of a multiple quit there. An early absorption counts for at least half the dates in its terminal occupation, so the unconditional probability of an early multiple quit tends to zero. The probability of surviving the first half tends to zero by the live fraction bound. Player $i$'s singleton occupation therefore vanishes. Taking a subsequence of (1) gives (5).

If all $s_i\le m_i$ and (5) has at least two positive shares, the stationary independent hazards $p_i=\delta q_i$ realize $m$ as a limit of approximate equilibria. The honest terminal payoff tends to $m$ as $\delta\downarrow0$, since ties have vanishing conditional share. Facing stationary rivals, a fixed quitting deadline mixes the payoffs from immediately quitting and from always continuing, by geometric survival. The former tends to $s_i$, and the latter tends to $(m_i-q_i s_i)/(1-q_i)=m_i$, for every player. Random deadlines average the same bounds. The terminal-to-uniform transfer applies. With a single supported quitter $j$, her rivals never absorb under this prescription and always continuing pays $c_j$. The general timeout proof handles this case as well as coordinates with $s_i>m_i$.

For a concrete singleton case take $c=(1,-1)$, $r(\{1\})=(0,0)$, $r(\{2\})=(-1,0)$, and $r(\{1,2\})=(0,-1)$. Here $m=(0,0)$. Player 1 guarantees zero by quitting and is capped at zero by player 2 quitting immediately. For player 2 every payoff is at most zero. Against any fixed player-1 date distribution, quitting at a finite $L$ earns zero except in the tie event $D_1=L$, whose probability tends to zero as $L\to\infty$. The weight $w=(1,2)$ satisfies the strict-face condition, and the unique vector in (5) is $q=(1,0)$. For every $\delta>0$ the prescribed stationary hazards $(\delta,0)$ pay player 1 zero, whereas never quitting pays her one.
