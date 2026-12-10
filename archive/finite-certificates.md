# Finite certificates for ordinary quitting games

This reduction concerns games in which the only nonabsorbing action profile is unanimous continuation in one live state, each player has exactly one quit and one continue action there, and the first nonempty quitting coalition fixes the reward starting at its own stage. Write $c_i=r_i(\varnothing)$ for the constant live reward and $R=\max_i(\max_S r_i(S)-\min_S r_i(S))$. The ordinary FC strategies in this class are precisely independent distributions of planned dates $D_i\in\overline{\mathbb N}=\{1,2,\ldots,\infty\}$, as proved in [the payoff-set note](payoff-set.md). Allow all $n\ge1$.

## Terminal formulation and the horizon quantifier

Let $F_i(\mu)$ equal expected terminal payoff, taking $c_i$ if nobody quits. Let $B_i(\mu_{-i})=\sup_d F_i(d,\mu_{-i})$. Mixed or history-dependent deviations cannot improve on this supremum by the planned-date representation. Define $g(\mu)=\max_i(B_i-F_i)$ and $d_*=\inf_\mu g(\mu)$.

**Proposition.** The FC predicate for this game is equivalent to $d_*=0$.

For necessity use fixed-profile bounded convergence both on the profile and for each fixed pure date. For sufficiency take profiles of regret tending to zero. Compactness of the bounded set of payoff vectors gives a convergent subsequence of their terminal payoffs, with one limit $v$. For each fixed profile $\mu$, put $\rho_i(t)=\Pr(t<\min_{j\ne i}D_j<\infty)$, with empty minimum infinity. Against any time-$d$ deviation, expected stage reward at $t$ differs by at most $R\rho_i(t)$ from a terminal deviation payoff. If $d\le t$, use that very date. If $d>t$, use the terminal deviation never to quit, whose payoff agrees unless the first opponent quits after $t$ but at a finite date. Thus every expected stage payoff is at most $B_i+R\rho_i(t)$. Cesàro averaging gives an upper error tending to zero uniformly over all deviations. The prescribed average converges to $F_i$ by bounded convergence. Take a sufficiently accurate single profile from the subsequence, then one threshold for the finitely many players. Absorbing initial states use their fixed payoffs. This yields both FC inequalities at every sufficiently large horizon. See also [Solan and Vieille (2001), Proposition 2.13](https://www.math.tau.ac.il/~eilons/quitting19.pdf).

## Quantitative compression theorem

Let $d_K$ be the minimum of **unrestricted** terminal regret over profiles supported on $\{1,\ldots,K,\infty\}$. This is a finite polynomial optimization because it suffices to test the pure deviations at dates $1,\ldots,K,K+1,\infty$. All finite dates after $K$ have the same payoff, possibly different from never quitting. For each $\delta>0$, with $K=2\lceil n/\delta\rceil+1$, one has
$$
      d_K-R(n+\tfrac12)\delta\ \le\ d_*\ \le\ d_K.
$$
In particular a counterexample to FC in this class is equivalent to a *strict positive gap* $d_*>0$. For rational payoff tables it is equivalent to the existence of a rational $\delta>0$ for which the finite program certifies $d_K>R(n+\tfrac12)\delta$. No such table or lower bound is established here.

**Proof.** At each finite date let $m_t=\sum_i\Pr(D_i=t)$. Total mass is at most $n$. Keep each date with $m_t>\delta$ in a singleton cell. In the intervening stretches greedily take maximal consecutive cells of mass at most $\delta$, including any zero mass dates. A final light cell may be infinite. Two adjacent cells have combined mass greater than $\delta$, since either one is heavy or greediness stopped at their boundary. Pair consecutive disjoint cells to bound their number by $K$. The same counting applied to partial pairs precludes an infinite list. Map each finite date to the index of its cell, and keep $\infty$ fixed. This map preserves independence.

The coalition of first quitters can change only if at least two different players' dates share a light cell. If $m_i(b)=\Pr(D_i\in b)$, the probability is at most
$$
  \sum_{\text{light }b}\sum_{i<j} m_i(b)m_j(b)
   \ \le\ \tfrac{\delta}{2}\sum_{b,i}m_i(b)\ \le\ n\delta/2.
$$
Consequently prescribed payoffs change by at most $Rn\delta/2$. For a pure deviation at a compressed cell, compare with any representative original date in the cell. Opponent collisions cost at most $(n-1)\delta/2$, and a deviator's light cell containing some opponent costs at most $\delta$. A heavy singleton needs no extra allowance. The never deviation compares directly with never. For any finite date strictly beyond the last cell, compare with a finite original date $T$, then let $T\to\infty$. The probability that an opponent has a finite date at or after $T$ tends to zero. Thus the compressed best reply payoff is at most $B_i+R((n-1)/2+1)\delta$. Combine it with the prescribed-payoff bound and take the infimum. Embedding a finite profile in unrestricted time gives the reverse bound $d_*\le d_K$.

On the finite product of simplices the $n(K+2)$ pure deviation inequalities have degree at most $n$. Real quantifier elimination can decide any rational strict lower bound, regardless of practical cost. Perturbing all entries of a payoff table by at most $h$ changes every profile's regret by at most $2h$, hence changes $d_*$ by at most $2h$. A strictly positive-gap real counterexample in this class would therefore have a rational neighbor with the same property. This is a reduction in possible proof methods, not an effective assertion of nonexistence in any example.

## Why finite Nash existence stops one date short

For a supported profile,
$$
 F_i(K+1,\mu_{-i})-F_i(\infty,\mu_{-i})
    =(r_i(\{i\})-c_i)\prod_{j\ne i}\Pr(D_j=\infty).
$$
Consider two players. The no-quit payoff is zero. A sole quitter receives 1 and the other player receives 2. Joint quitters each receive 1. In the truncation with choices $1,\ldots,K,\infty$, each player choosing $K$ and $\infty$ with equal probabilities is an exact Nash equilibrium. Every pure action earns 1. In unrestricted time the deviation $K+1$ earns $3/2$, independently of $K$. The game also has an ordinary uniform equilibrium (one designated player quits immediately, the other never quits). Thus taking arbitrary equilibria of ordinary finite truncations fails even if their horizons tend to infinity. A theorem selecting profiles that satisfy the extra inequalities, or a global lower bound on the finite program for a specific table, is still required.

Independently reconstructed in the research chat. No polynomial solver or numerical optimizer was run. With multiple live profiles or public random returns, independence of static planned dates generally fails; the finite dimension bound does not cover those games.
