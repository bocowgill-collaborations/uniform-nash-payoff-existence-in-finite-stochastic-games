# A private selector schedule can give an unattainable Nash payoff

A fair bit shared by some players can conceal which owner's exercise and which selector label coincide. With independent strategies and public histories, a third owner can time its own exercise to exploit the information needed for the same match. The bound below applies to every physical strategy profile at every finite horizon.

## The game and two equilibria under different information

There is one live state, three binary exercise owners $1,2,3$, and a selector $0$ with labels $L,R$. They act simultaneously. Unanimous waiting earns live flow $(0,0,1,0)$ in coordinate order $(1,2,3,0)$ and returns to the live state. Any nonempty exercise set $J$ gives permanent prizes starting on the exercise date. Define the two matched exits by
$$
 E_1=\{J=\{1\},\,a=L\},\qquad E_2=\{J=\{2\},\,a=R\}.
$$
The prizes to owners 1 and 2 are the indicators of $E_1$ and $E_2$, respectively. The selector receives the sum of these two indicators. Owner 3 receives 1 on every exit without it, and $2\mathbf 1_{\{a=R\}}$ on every exit containing it, regardless of who else exercises. These rules specify all singleton and simultaneous exits. All realized actions and the state are public.

**Private recommendation.** At every live date an external source draws a fresh fair bit that owners 1 and 2 and the selector observe privately; owner 3 does not observe it before acting. On the first bit outcome prescribe $J=\{1\}$ and $L$, and on the other prescribe $J=\{2\}$ and $R$. Owner 3 always waits. This gives
$$
 v=(1/2,\,1/2,\,1,\,1)
$$
in an exact equilibrium at every horizon under this information. In either case the designated owner receives 1 immediately, its largest possible reward, including following a refusal. The other owner gets zero and joining the exercise leaves its reward zero. The selector gets its largest possible payoff. Owner 3 gets 1 by waiting and exactly 1 in expectation by exercising, since the bit is hidden. A deviation by owner 3 cannot postpone the designated owner's exercise. If the designated owner refuses and play survives, the same recommendation rule applies next date.

**A physical equilibrium.** With public histories and independent behavioral strategies, let owner 1 exercise, the others wait, and the selector choose $L$ whenever live. Its payoff $(1,0,1,1)$ is an exact Nash payoff at every horizon. Owner 1 and the selector already receive their largest possible reward. Joining owner 1 gives owner 2 zero and gives owner 3 zero. Thus this game admits an ordinary uniform Nash payoff.

## A deviation available against every physical profile

Fix a finite horizon $N$ and any independent behavioral profile $\sigma$. For any live public history $h$ before the current simultaneous move, let $y_h$ be the selector’s conditional probability of $R$. This is part of the opponents' given strategy. Conditional on $h$, the current label is independent of the current owner action profile. In particular,
$$
 \mathbb P_\sigma(J=\{2\},R\mid h)=q_h y_h,\qquad
 \mathbb P_\sigma(J=\{2\},L\mid h)=q_h(1-y_h),
$$
where $q_h$ is the conditional probability of just owner 2 exercising. Earlier public random signals and arbitrary strategies contingent on their realizations are allowed in this identity.

Let $U$ be an auxiliary uniform random date in $\{1,\ldots,N\}$ independent of play. No player observes or uses $U$. The expected reward at $U$ equals the expected $N$-stage average. Put
$$
 b=\gamma_2^N(\sigma),\qquad \delta=1-\gamma_0^N(\sigma).
$$
Thus $b$ is the probability that date $U$ is on or after a matched exit $E_2$, and $\delta$ is the probability that date $U$ is outside both permanent matched outcomes.

Fix $0<d<1/2$. On the honest history let $H$ be the first live date $t\le N$ whose history satisfies $y_h\ge 1-d$, taking $H=\infty$ if none occurs. Owner 3 can follow its prescribed strategy until that public threshold is reached, and then exercise surely. This defines a behavioral deviation without access to the forthcoming label, the other owners' current actions, or the auxiliary date.

The probability of reaching the threshold by the evaluation date satisfies
$$
 \mathbb P_\sigma(H\le U)\ \ge\ b-\frac{1-d}{d}\,\delta . \tag{1}
$$
Indeed, an $E_2$ exit by $U$ at a high-probability history implies $H\le U$. At a low-probability history $y_h<1-d$ the matched probability $q_hy_h$ is at most $(1-d)/d$ times the unmatched probability $q_h(1-y_h)$. Multiply by the probability of reaching that history and by $(N-t+1)/N$, the probability that its date-$t$ exit would still be counted at $U$. Sum over low live histories through date $N$. Each play has at most one exit, and all resulting unmatched exits are included in the event of probability $\delta$. This proves (1), including for profiles that often remain live or assign tiny hazard to a matched row.

The original play and the deviation can be coupled identically until $H$. On $H\le U$, the deviator's expected permanent reward at $U$ is at least $2(1-d)$ conditional on the history at $H$ and on $U\ge H$. Owner 3's honest reward at $U$ is 1 on both matched outcomes and at most 2 otherwise. On $H>U$ the two payoffs agree. Hence the deviation's gain is at least
$$
 (1-2d)\mathbb P_\sigma(H\le U)-\delta
 \ \ge\ (1-2d)\left(b-\frac{1-d}{d}\delta\right)-\delta . \tag{2}
$$

For any sequence of profiles and horizons whose expected payoffs tend to $v$, we have $b\to1/2$ and $\delta\to0$. First taking the lower limit in (2), then $d\downarrow0$, shows that owner 3's maximal deviation gain has lower limit at least $1/2$. There is also a finite separation: for $d=1/4$, if both $\lvert\gamma_2^N-1/2\rvert\le\varepsilon$ and $\lvert\gamma_0^N-1\rvert\le\varepsilon$, the gain is at least $1/4-3\varepsilon$. A profile satisfying both accuracy bounds and $\varepsilon$-Nash at this single horizon consequently requires $\varepsilon\ge1/16$. These are lower bounds; no sharpness is asserted.

The example rules out transferring this specified private-recommendation payoff by disclosing the designated volunteer, by shrinking the public trial periods, or by using independent private coins to simulate the missing shared bit. Inequality (2) covers all physical profiles. The [one-selector existence proof](three-exercise-owners-and-one-strategic-selector.md) uses a common distribution of labels across the trials in each constructed profile, so an owner's own solo opportunity is unaffected by which owner is designated. This note is a paper proof with no Lean verification.
