# A genuine positive minimum with a single usable quitting date

Three players choose Quit or Continue. A singleton quitter gets zero. Every nonquitter receives 2 on every nonempty first quitting coalition. In a pair the cyclic winner receives 302 and the loser receives −98. At a triple all receive −9998. The live flow is 1 for each player. The true upper minmax is 1. Perpetually continuing guarantees at least 1, while opponents who always continue cap the player's reward at 1 at every horizon (up to a single stage under a delayed reward convention). This also proves that perpetual continuation by everyone is a uniform Nash equilibrium.

Consider the finite prefix tests used in the [full-game reduction](full-game-obstruction.md). The first nonempty coalition pays its true absorbing reward and surviving to the cutoff pays the minmax vector. Intermediate flows are omitted in this auxiliary test. There is just one live history at each date, so every deterministic public cutoff on survival is a calendar date. Write a single scalar in place of a constant vector with three coordinates.

**Theorem.** The exact set of limits of (honest prefix payoff, honest timeout probability) along finite prefixes with unrestricted unilateral regret tending to zero is

$$
 \big\{(1,1),\ (2-(100/101)^2,\ (100/101)^3)\big\}.
$$

In particular the second pair attains the genuine minimum across all such prefixes. Its payoff strictly exceeds the live flow and every player's own singleton reward. The live flow is strictly deficient relative to that promise in every nonzero nonnegative payoff direction. Nonetheless the pure waiting equilibrium realizes a different payoff.

**Proof.** Fix a prefix of regret at most ε, length T and independent hazards p_i(t). Let H_t be honest survival to the beginning of date t. Let B_i(t) be the best-reply value in its remaining tree, D_i(t) the payoff from quitting now, and C_i(t) the payoff from waiting now and best responding thereafter. With r_i(t) the chance that neither rival quits at t, we have

$$
 C_i(t)=2(1-r_i(t))+r_i(t)B_i(t+1),\qquad
 B_i(t)=\max\{D_i(t),C_i(t)\},\qquad B_i(T+1)=1.
$$

Waiting forever gives B_i(t)≥1 at every date. The difference between B_i(1) and the honest payoff is exactly the sum over dates of

$$
 H_t\{p_i(t)(B_i(t)-D_i(t))+(1-p_i(t))(B_i(t)-C_i(t))\}.
$$

This follows by telescoping the continuation value along honest play, including absorption at its actual reward. Every summand is nonnegative. The backward maximum takes all behavioral deviations into account.

Call a date large if some p_i(t)>1/1000. At any other date D_i(t)≤302/1000, since only a pair with the opponent that i beats can pay a positive reward to i on quitting. Hence B_i(t)-D_i(t)>1/2. Summing the previous display over players bounds the total *unconditional* probability of absorption on all dates that are not large by 6ε. If no large date occurs, the first limiting summary follows by bounded rewards.

Otherwise take a subsequence with a first large date t and convergent probabilities there. Its reach probability tends to 1, irrespective of the total prefix length. Pass also to limits of the bounded values B_i(t+1). At a positive limiting p_i, the display gives D_i≥C_i in the limit. No limiting p_i can equal one. Indeed its cyclic loser would get at most −98 on quitting and at least 1 on waiting, so the loser would have zero limiting hazard. The certain quitter would then lack the opponent it beats, giving it a quit payoff at most zero.

Put y_i=100p_i/(1-p_i) at the limit. If i beats j and loses to k, the inequality D_i≥C_i, on dividing by the positive probability that both rivals wait, is

$$
      3y_j-y_k-y_jy_k\;\ge B_i(t+1)_{\rm lim}\;\ge 1 .
$$

Here the three joins over the rivals' wait receipts 2 have increments 300, −100 and −10000. A positive p_i requires y_j>0, hence all three hazards are positive. Rearranging gives

$$
     y_k\le(3y_j-1)/(1+y_j)
         =y_j-(y_j-1)^2/(1+y_j)\le y_j.
$$

Applying this inequality around the cycle makes all three y's equal to one. The suffix best-reply values thus tend to 1 in every coordinate. Waiting forever in that suffix pays 2 minus the probability that neither rival has a future planned quit, by independence along the unique live history. Each such probability must tend to one. It follows that the honest probability of any future quit conditional on reaching the suffix tends to zero. This excludes every additional macroscopic atom, including sequences that attempted to hide one after a very long delay. The limiting hazard at the first large date is exactly 1/101 for every player. Its post-survival terminal payoff tends to 1. Honest absorption before it vanishes. Substituting in the stage comparisons gives the stated second summary. Both alternatives are attained at a single date, since at the nontrivial product each player's quit and wait values coincide. This proves the classification for all finite prefixes and all their limit points.

**Failure of repetition.** Put p=1/101, r=(1-p)^2 and w=2-r. If another copy of the atom is inserted at the start, its wait branch now pays an additional r(w−1), while its quit branch has the same price. Simply suppressing the first prescribed quit gives an exact gain p r(w−1)>0. The two-point classification proves failure of every proposed fixed improvement of the minimum, even with redesigned independent histories.

**First test of a counterexample.** Add one impatient player whose own solo reward exceeds its live flow. If each incumbent receives at least its own solo payoff from that new player's solo, let only the new player quit at a small fixed hazard h until absorption. Each incumbent can gain at most the payoff range times h from coinciding with the new player's first quit on its one attempted quit. Against an arbitrary incumbent deviation the new player forces absorption in mean time at most 1/h. The volunteer cannot gain by waiting indefinitely because its solo reward exceeds its live flow. This gives uniform equilibrium as h tends to zero, with one profile and threshold chosen in that order. In particular preserving the incumbents' strict minmax-over-solo margins forces this sufficient condition. Against a new player volunteering with hazard h and everyone else waiting, an incumbent's upper minmax is at most the maximum of its own solo and the volunteer's solo payoff to it, in the limit as h tends to zero. Any witness aiming to rule out this volunteer must reduce at least one incumbent's physical floor to its solo level or lower. How the three-player obstruction changes when these floors fall is open.

The generator and a separate referee independently reconstructed the full two-point classification. No search, simulation or Lean build was used. To reproduce the decisive algebra, expand the quit-minus-wait payoff against two independent rivals and use the displayed square identity. The full finite-game existence question remains open.
