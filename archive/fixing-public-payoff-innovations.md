# Removing public signals with small cumulative payoff variance

This criterion is for arbitrary physical states, actions and stage rewards. It permits an unlimited number of public signals and requires no product approximation to the honest marginal path law. Normalize rewards into [0,1]. Work with a fixed publicly mediated profile and a physical Borel payoff vector F selected from the convex hull of empirical payoff limits. Assume its public bounded-density and one-exercise tests have error δ, as in [the projection theorem](projecting-public-play.md). A public uniform Cesàro witness supplies such a selector.

Before the physical simultaneous move, expose that date's public signal. Let D_it be the change, caused by the signal, in the conditional expectation of F_i. Include any initial signal. Put J_i=Σ_t E[D_it²]. If arbitrarily accurate public profiles have every J_i→0, the ordinary FC assertion holds, with their honest expected payoffs preserved asymptotically. Conversely ordinary witnesses require no public signals and have J_i=0. This is a sufficient condition for a particular public construction and an equivalent existence criterion when profiles may be selected.

**Proof.** Generate each standard Borel public kernel by a fresh uniform variable, independent of the physical private and transition randomizations, and denote the entire sequence by S. Given S in advance the honest profile is an ordinary deterministic prescription of products at all physical histories, with reconstructed public labels. Let V_it be the full honest conditional payoff just after the tth signal. Let M_it be the next physical increment in that martingale, from after this signal to before the next signal. In joint L²,

$$
 F_i=E F_i+\sum_{t\ge1}M_{it}+D_i,\qquad D_i=\sum_{t\ge1}D_{it},
 \quad E[D_i^2]=J_i .
$$

Martingale convergence applies since F is measurable on complete physical paths. After initially revealing S, the M_it are still martingale differences for the successive physical steps. Conditional on S and physical history, the actual current product and successor kernel are exactly the original ones at the reconstructed post-signal history. Unseen future public uniforms do not change them. The honest conditional variance sum is finite, so the sum of these M is also an L² martingale in the enlarged filtration. Its conditional projection onto each own action is exactly the post-signal projection in the original game. For D_i the sum of projected own-action squared increments is bounded by its L² norm squared. Minkowski's inequality for the sequence of projections gives

$$
 E_S[e_i(\sigma^S)]\le (\sqrt{5\delta/2}+\sqrt{J_i})^2,
 \qquad E_S\big|E[F_i\mid S]-E F_i\big|\le\sqrt{J_i},
$$

where e denotes the ordinary honest own-action energy. For the first term use the public stopped tilt; public information may be standard Borel.

At each fixed-seed post-signal history the ordinary conditional payoff minus V_it is E[D_i|S,physical past]−Σ_{u≤t}D_iu. The expected supremum of its absolute value over t is at most 4√J_i by Doob's L² maximal inequality in the two filtrations. The physical cap c_i, calculated against the product just after the signal, is unchanged. Under the public law the probability that c_i ever exceeds V_it+η is ≤δ/η by first exercise. Hence the fixed-seed expected stopping defects, integrated over seeds, are at most η+δ/η+4√J_i. Across the finite set of players, choose a single seed with small sum of payoff errors, stopping defects and own-action energies. Apply [the ordinary repair and occupation transfer](own-action-occupation.md). Use one suitable seed per initial state for a prescribed tolerance and paste using that public initial state. The result gives both FC inequalities for all horizons beyond a common threshold.

The chosen seed needs no positive probability of occurring under the public signal stream. The proof uses full-measure conditional estimates and Fubini. Direct best replies against a known seed can have extra gains: the modification by physical monitoring and minmax punishments is part of the conclusion.

**Finite small changes alone.** Splitting a public binary disclosure into a fair gambler's-ruin walk can make every individual D_it arbitrarily small, without lowering their total expected squared sum. If the walk starts at probability b and terminates at 0 or 1, its total variance is b(1−b). If a finite-depth martingale terminates at 0 or 1 and every step is strictly below 1/2 in absolute value, it must start at an endpoint. At its last possible draw, two different endpoints would force a jump of at least 1/2; iterate backward. This accounts for the unbounded possible duration of gradual exact announcement. Choosing one path that balances the small changes can prevent the disclosure from ever ending.
