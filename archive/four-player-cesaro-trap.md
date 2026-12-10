# Every exact finite-horizon equilibrium spends one third of the horizon live

Consider the first game in [the four-player payoff table](four-player-test.md). Every exact Nash equilibrium of its $N$-stage average-reward game has the same live-path strategy. As $N\to\infty$, the expected fraction of live stages tends to $1/3$. The probability of absorption during any $o(N)$-date prefix tends to zero.

The unique payoff limit of the exact finite equilibria is the zero vector. Every uniform equilibrium payoff has coordinate sum at least two, so the zero vector lies at sup-norm distance at least $1/2$ from the entire uniform payoff set. The original game has an explicit stationary terminal equilibrium. Its restrictions to large finite horizons have vanishing Nash regret and bounded expected absorption time. [Fast-absorption criterion](fast-exit-quitting.md)

## The one-stage equilibrium

Players are cyclically ordered $1,2,3,4$, with partners $1,2$ and $3,4$. The live payoff is $-1$. A single quitter earns zero. A continuer facing one quitter earns 4 for a partner and $-1$ otherwise. Facing at least two rival quitters, a continuer earns $K=3600$. Against any nonempty rival set $T$, joining changes player $i$'s payoff by $\sum_{j\in T}d_{ij}$, where $d_{i,i-1}=10$ and the other two off-diagonal entries are $-30$. A quitting coalition's payoff starts on its quitting date.

Given independent quit probabilities $p_i$, write $\Pi_i(p)=\prod_{j\ne i}(1-p_j)$. If the payoff on unanimous continuation is $b_i$, the gain from quitting instead of continuing is

$$
 \Delta_i=-b_i\Pi_i(p)+\sum_{j\ne i}d_{ij}p_j.
 \tag{1}
$$

No player can quit with certainty in a Nash profile at a reached date, even if the continuation is asymmetric or off path. If $j$ surely quits, each player other than $j$ and its successor faces a $-30$ adjustment from $j$ and at most one positive adjustment of 10. Those two players must continue. The successor now strictly prefers to quit, whereupon $j$ strictly prefers to continue. All comparisons depend only on immediate absorbing payoffs. Thus every live date of every exact finite-horizon Nash profile is reached with positive probability. A profitable continuation deviation there could be spliced into a root deviation.

**Lemma.** For common continuation $b\ge0$, unanimous continuation is the unique Nash profile. For $b=-t$ with $0<t\le1$, all players mix with the same hazard $h$, uniquely determined by

$$
 t(1-h)^3=50h.
 \tag{2}
$$

For $b\ge0$, $\sum_i p_i\Delta_i\le-20\sum_{i<j}p_ip_j$, since $d_{ij}+d_{ji}\le-20$. Every summand on the left is nonnegative at equilibrium. Two active players are therefore impossible. A sole active player would strictly prefer continuing when $b>0$. At $b=0$, its successor would strictly prefer joining. Unanimous continuation satisfies the equilibrium inequalities.

Now let $0<t\le1$. Unanimous continuation gives each player a strictly profitable solo quit. Every active player has an interior hazard by the no-certainty argument, hence must be indifferent. A sole active player strictly prefers quitting. For two consecutive active players, the successor's gain is $t(1-p)+10p>0$. Two opposite active players would each have $p=t/(30+t)$. An inactive player then has gain $t(1-p)^2-20p=t(300-20t)/(30+t)^2>0$.

With three active players, rotate their labels to $1,2,3$, with hazards $x,y,z$. From the first indifference equation, $30(y+z)=t(1-y)(1-z)\le t$. The third and second equations give, respectively,

$$
 x=\frac{t+(10-t)y}{30+t(1-y)}\ge\frac{t}{31},\qquad
 z=\frac{t+(10-t)x}{30+t(1-x)}\ge\frac{40t}{961}>\frac{t}{30}.
$$

This contradicts $y+z\le t/30$.

Finally, put $d_{ii}=0$ and let $D=(d_{ij})$. Its circulant Fourier eigenvalues are $-50,-10,30+40\mathrm i,30-40\mathrm i$, so $\|Dz\|_2\ge10\|z\|_2$. On the probability cube, the absolute row and column sums of the Jacobian of $p\mapsto(\Pi_i(p))_i$ are at most 3. Its Euclidean Lipschitz constant is at most 3. Two fully mixed solutions of $Dp=-t\Pi(p)$ would then satisfy $10\|p-p'\|_2\le3t\|p-p'\|_2$, hence coincide. Equation (2) has a unique root in $(0,1)$ by strict monotonicity of its two sides in opposite directions. The common-hazard profile at that root is an equilibrium.

## The average-reward recursion

Let $v_n$ be the common conditional payoff with $n$ dates remaining, and set $S_0=0,\ S_n=nv_n$. With unanimous continuation, the one-stage payoff for the $n$-stage recursion is

$$
 b_n=\frac{S_{n-1}-1}{n}.
 \tag{3}
$$

At $n=1$ this gives $-1$. In any live subgame a player can guarantee at least $-1$ by always continuing. Thus $b_n\ge-1$ inductively. At an absorbing action the $n$-stage payoff is simply the terminal vector. Applying the lemma backward gives a unique profile at every live date. Its continuation payoff is common to all four players because, at equal hazards, each faces one partner and two nonpartners. Reachability and the splicing argument above show that the same recursion applies to every root Nash equilibrium.

If $b_n\ge0$, put $h_n=0$. Then $S_n=S_{n-1}-1$. Otherwise take $h_n=h$ from (2) with $t=-b_n$. The common payoff is the continuing-action value. Exactly one rival quits with contributions $4,-1,-1$, and at least two rivals quit with probability $h^2(3-2h)$. Hence

$$
\begin{aligned}
 v_n&=b_n(1-h)^3+2h(1-h)^2+Kh^2(3-2h)\\
    &=h[-48+(3K-4)h+(2-2K)h^2].
\end{aligned}
\tag{4}
$$

The bracket is at least $-48$, since $(3K-4)+(2-2K)h\ge K-2>0$. Since $h\le t/50$, the mixing branch has $v_n\ge-(24/25)t$ and

$$
 S_n\ge\tfrac{24}{25}(S_{n-1}-1).
$$

On the other branch $S_n\ge0$. Starting with $S_0=0$ gives $S_n\ge-24$ for every $n$. In particular

$$
 0\le h_n\le\frac{1}{2n}.
 \tag{5}
$$

For all sufficiently large $n$, the bracket in (4) is strictly negative whenever the mixing branch occurs, by (5). From that point a mixing date gives $S_n<0$ and forces the mixing branch at every larger horizon. If the waiting branch were to persist, $S_n$ would decrease by one at each step, eventually forcing $S_{n-1}<1$ and thus mixing. Consequently the mixing branch persists for all large $n$, and $S_n\in[-24,0]$ there.

Writing $\rho_n=v_n/b_n$ on this branch, (2) and (4) give

$$
 \rho_n=
 \frac{[48-(3K-4)h_n-(2-2K)h_n^2](1-h_n)^3}{50}
 =\tfrac{24}{25}+O(1/n).
$$

Thus $S_n+24=\rho_n(S_{n-1}+24)+(24-25\rho_n)$. For all large $n$, $|\rho_n|$ is bounded by a constant strictly below one. Iteration gives $S_n+24=O(1/n)$: in the resulting geometric sum, the last $n/2$ forcing terms are $O(1/n)$ and the earlier bounded terms have exponentially small total weight. Equations (2) and (3) now give

$$
 v_n=-24/n+O(n^{-2}),\qquad h_n=1/(2n)+O(n^{-2}).
 \tag{6}
$$

## Survival and the limiting live fraction

Let $\tau_N$ be the first quitting date of the $N$-stage equilibrium, with $\infty$ assigned when every player continues through the horizon. For $t\le N$,

$$
 \Pr(\tau_N>t)=\prod_{j=N-t+1}^{N}(1-h_j)^4 .
$$

For $t=o(N)$, (5) gives $\Pr(\tau_N\le t)\le 2t/(N-t+1)\to0$. For each fixed $0\le x<1$, take $t=\lfloor xN\rfloor$. By (6), the logarithm of the survival probability equals $-2\sum_{j=N-t+1}^{N}j^{-1}+o(1)$, which tends to $2\log(1-x)$. Hence

$$
 \Pr(\tau_N>\lfloor xN\rfloor)\longrightarrow(1-x)^2,\qquad
 \frac1N\mathbb E\min\{\tau_N-1,N\}\longrightarrow
 \int_0^1(1-x)^2\,dx=\tfrac13.
$$

The second limit follows by bounded convergence applied to the survival step functions; shifting their index by one changes the integral by at most $1/N$. In particular the probability of any absorption by the deadline tends to one. More precisely, summing $4\log(1-h_j)=-2/j+O(j^{-2})$ gives $\Pr(\tau_N>N)\sim C N^{-2}$ for some $C>0$.

## The finite-horizon payoff limit is separated from every uniform payoff

Every absorbing outcome has total payoff at least two. A singleton's total is $0+4-1-1=2$. At a pair the two outsiders receive $K$ each and the two quitters get at least $-31$ each. If three or four players stop, every player's base payoff is $K$ and her total joining adjustment is at least $-90$.

For an unrestricted terminal $\varepsilon$-Nash profile write $D_i$ for the independent planned dates and $q=\Pr(\min_iD_i=\infty)$. A player can leave all her finite dates unchanged and replace the event $D_i=\infty$ by a late finite date $M$. On every path on which some player has a finite date, the absorbing payoff is eventually the same as before. On the remaining paths the deviator replaces her payoff $-1$ by her solo payoff zero. Bounded convergence therefore bounds $q$ by $\varepsilon$. The total prescribed terminal payoff is at least $2(1-q)-4q\ge2-6\varepsilon$.

For any uniform equilibrium payoff $u$, take increasingly accurate uniform witnesses. Their terminal payoffs tend to $u$ and their terminal regrets tend to zero, by bounded convergence for the prescribed profile and for each fixed unilateral deviation. Consequently $\sum_i u_i\ge2$. Since some coordinate must be at least $1/2$, the unique finite-horizon equilibrium payoff limit $0$ has distance at least $1/2$ from every such $u$.

## Exponentially accurate finite profiles absorb quickly

In the unrestricted stationary equilibrium, players 1 and 3 each stop with probability $1/31$ per live date, and players 2 and 4 always continue. Every unilateral deviation leaves a rival with that same positive hazard. The expected absorption time is uniformly bounded and the stationary terminal payoff is $(-1,3690/61,-1,3690/61)$. [Stationary equilibrium verification](four-player-test.md)

In fact the restriction of this fixed profile to $N$ average-reward stages has exact Nash regret

$$
 \frac{280}{961N}\left(\frac{900}{961}\right)^{N-1}.
$$

Each active player's live reward and reward from waiting when her nonpartner rival quits are both $-1$. Quitting now yields $-31$ with probability $1/31$ and zero otherwise, again giving $-1$. Induction on the horizon gives exact indifference and regret zero.

For an inactive player, the two rivals both continue with probability $s=(30/31)^2$. The expected first stage reward under prescribed play is $-s+(90+3600)/961=2790/961>1$. At date $t$ the expected reward is $-s^t+(1-s^t)(3690/61)$, since the conditional terminal mean is the same at each absorption date. These expected stage rewards increase, so every honest finite-horizon average is at least $2790/961$. For $n\ge2$, the effective unanimous-continuation value under honest future play is therefore at least $(2790/961-1)/2>0$. Equation (1) gives negative gain from immediately quitting, and allowing an optimal deviation later only increases the payoff to continuing. At the last date, the gain from quitting is $s-20/31=280/961$. The optimal deviation therefore waits to the last date and quits there if still live. Its event has probability $s^{N-1}$, and only the last stage's payoff changes. This proves the formula.
