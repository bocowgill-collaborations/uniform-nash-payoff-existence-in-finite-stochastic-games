# An asymmetric four-player quitting theorem from exchanging two payoff comparisons

There are four players and one live state. Normalize each player's solo-quitting payoff to zero by subtracting that constant from all its payoffs. The unabsorbed flow is nonpositive in these units. Rewards upon multiple simultaneous quits may be asymmetric. On the physical probability cube write
$$
 F_i=\Pr(\text{rival exit})\,Q_i-R_i ,
$$
where $Q_i$ is the player's actual expected receipt from quitting now, and $R_i$ its unconditional receipt on a rival exit when it waits. Both quantities depend only on rival probabilities. Write $h=p_1,k=p_2,u=p_3,v=p_4$. In the following signs the last argument of $F_3$ is $v$, and that of $F_4$ is $u$.

**Theorem.** Suppose for every $h,k\in[0,1]$ and $j=3,4$,
$$
 F_j(h,k,0)\ge0,\qquad F_j(h,k,1)\le0. \tag{1}
$$
Suppose players 3 and 4 benefit strictly from their partner's solo quit and strictly lose from player 1's and player 2's solo quits. Players 1 and 2 each strictly lose from either 3's or 4's solo quit. The two singleton receipts between 1 and 2 can be arbitrary. Then the game has a positive-absorption stationary profile which is optimal in the terminal evaluation against all unilateral deviations and yields a uniform Nash equilibrium payoff in the original Cesàro game. It needs no symmetry, equal magnitudes or common ratio between the singleton gains and losses.

For a direct class of tables satisfying (1), give outsider $j$ a nonnegative joining payoff if it joins a nonempty coalition of 1 and 2 without its partner, and a nonpositive waiting receipt on every such coalition. If its partner is already quitting, require that joining any coalition containing the partner never improves its receipt. The first sign in (1) then follows from $Q_j\ge0,\ R_j\le0$. The second follows by comparing the two actions separately on every realized tuple. These restrictions are sufficient. The actual polynomial comparisons (1) can be more permissive. In particular, the participants need not value their own simultaneous quits alike. There is no restriction on player 1's or 2's multiple-quitter payoffs.

**Proof.** Write $d_{ij}>0$ for the magnitude of a required negative singleton receipt to $i$ when $j$ quits. Write $a_{34},a_{43}>0$ for the outsider partner receipts, and $a_{12},a_{21}$ for the two arbitrary receipts. Start with the actual score polynomials, each of which vanishes at zero with linear part minus the sum of the rival singleton receipts times the corresponding quit probabilities. Indeed the solo reward is zero, so the product of the rival hazard with $Q_i$ is of second order. At fixed $h$ use the map on the three-cube
$$
 (k,u,v)\longmapsto
 \bigl(\operatorname{clip}(k+F_2),\operatorname{clip}(u+F_4),\operatorname{clip}(v+F_3)\bigr).
$$
The last two tests are exchanged only in the mathematical map. At any fixed point both $F_3=F_4=0$. In the interior this is immediate. At a zero last coordinate fixedness requires $F_3\le0$ and (1) gives $F_3\ge0$; at a unit last coordinate the two signs reverse. The same argument handles $F_4$. Thus players 2, 3, 4 are playing genuine best responses in the stationary terminal comparison. No player takes another's action in the game.

Suppose there is no proper stationary equilibrium. At $h=0$ every nonzero fixed point of this map must have $F_1>0$; at $h=1$ every fixed point must have $F_1<0$; and for $0<h<1$ fixed points cannot have $F_1=0$. Near the origin the implicit function theorem yields the unique local solutions of the two outsider indifferences:
$$
 u=(d_{41}h+d_{42}k)/a_{43}+O((h+k)^2),\qquad
 v=(d_{31}h+d_{32}k)/a_{34}+O((h+k)^2).
$$
They are interior for $h>0$ sufficiently near zero. Write $f_i(h,k)$ for $F_i$ after these substitutions. Then
$$
 \partial_h f_1(0,0)=d_{13}d_{41}/a_{43}+d_{14}d_{31}/a_{34}>0,\qquad
 \partial_k f_2(0,0)=d_{23}d_{42}/a_{43}+d_{24}d_{32}/a_{34}>0 .
$$
In particular a fixed point at $k=0$ near the origin has $F_1>0$. There is at most one local interior $k$ solving $f_2=0$. At an interior solution the Jacobian of the three scores $(F_2,F_4,F_3)$ in variables $(k,u,v)$ has determinant $\partial_k f_2$ times the determinant of the outsider block. This block is diagonal since a player's score omits its own probability. At the origin its entries are $-a_{43},-a_{34}$, so its determinant is positive nearby. Therefore the local degree of the identity minus this clipped map is $-1$, by the minus sign in each of three rows. For all sufficiently small $h>0$, every negative-$F_1$ fixed point must be in this neighborhood: an escaping sequence has a nonzero fixed limit at $h=0$ with $F_1\le0$. The negative group consequently has total degree zero or minus one.

Retract the ambient space to the cube before applying the map. On the compact parameter interval between such a small positive $h$ and 1, the positive and negative fixed groups are compact and disjoint. Homotopy invariance and excision preserve the degree of the negative group as in [the degree argument with a swap symmetry](partner-swap-stationary-degree.md). At $h=1$ it contains all fixed points, of total degree one since the cube-valued map is homotopic to a constant in a larger ball. This contradiction supplies a proper profile. Given rival hazard $a_i>0$, the larger of the immediate quit payoff and the stationary always-wait payoff is a Bellman upper bound attained by the prescribed behavior. A unilateral deviation faces mean time to absorption at most $1/a_i$. Bounded transient flow changes its expected horizon-$N$ evaluation by at most a constant times $1/(Na_i)$. A sole positive quitter can only wait at a nonpositive flow or earn zero by quitting. Honest payoffs converge and the maximum of finitely many horizon thresholds works for every initial state and every behavioral deviation. This proves the assertion.

**Where the reduction stops.** Without (1) the newly assigned boundary signs no longer force the corresponding actor's actual indifference. For instance a fixed point with $u=0$, $0<v<1$, $F_3=0$, $F_4<0$ can ask player 4 to mix although it strictly prefers waiting. This is a failure of the inference from the fixed point, and supplies no nonexistence result. The physical-rewards proof uses no solver or Lean job. An independent reader reconstructed the weak-endpoint map, its degree, and its boundary logic for equal partner and outsider magnitudes. The displayed Jacobian calculation is the extension to heterogeneous magnitudes.

## Any finite number of players

Keep 1 and 2 as the two players whose comparison equations stay attached to their own coordinates. For each remaining player $i\in O$, assign a distinct physical coordinate $x_i=p_{\pi(i)}$, where $\pi$ permutes $O$. Test that $F_i\ge0$ throughout $x_i=0$ and $F_i\le0$ throughout $x_i=1$, in each case for every product of the other physical rates. Let $a_{ij}$ be the singleton receipt to $i$ from $j$, in units centered at $i$'s own solo payoff, and define
$$
 M_{ij}=a_{i,\pi(j)}\ (i,j\in O),\qquad
 c^s_i=-a_{is}\ (s=1,2),\qquad d^s_j=-a_{s,\pi(j)} .
$$
If $\det M>0$, the vectors $b^s=M^{-1}c^s$ are strictly positive, and $d^s\cdot b^s>0$ for $s=1,2$, there is an absorbing stationary uniform Nash payoff. Live and solo payoffs satisfy the preceding theorem's ordering.

Indeed the new cube map has components for $k$ and $x_i$ using $F_2$ and $F_i$ respectively. Every outsider score is zero at every fixed point. Its first-order vector is $-Mx+c^1h+c^2k$. The unique local zero has $x=b^1h+b^2k+O((h+k)^2)$, strictly interior for $h+k>0$ sufficiently small. The positive reduced derivatives are precisely $d^1\cdot b^1$ and $d^2\cdot b^2$. At a small full interior root the sign of the Jacobian determinant of the identity minus the map is the sign of
$$
 (-1)^{|O|+1}\det(-M)\,(d^2\cdot b^2)=-\det M\,(d^2\cdot b^2)<0
$$
by the Schur complement and continuity. Excluding the $k=0$ boundary by the first positive derivative and carrying the negative degree group up to $h=1$ now proves the result verbatim. No other inverses, and no transitive preference identities, are assumed.

This class is nonempty with arbitrarily many independent payoffs. Take a fixed-point-free permutation of the outsiders, give each outsider singleton utility $+1$ for its designated actor, $-1$ for 1 and 2, and zero for every other singleton. Then $M=I$ and $b^1=b^2=\mathbf1$. Give players 1 and 2 a negative receipt on each outsider singleton. For each outsider separately, on multiple quits award zero when it waits, $+1$ when it joins without its designated actor, and $-1$ when it joins with its designated actor. This satisfies the weak face signs on the entire cube. On the face where the designated actor waits, all rival solo receipts to the outsider are nonpositive and all its joining receipts are nonnegative. On the opposite face its receipt from waiting is nonnegative and joining never pays more. Players 1 and 2 can have arbitrary multiple-quit rewards.

**A failed implication with physical numbers.** Use the $4,-1$ partner singletons and set all multiple-quitter payoffs to zero except that coalition $\{1,4\}$ pays player 3 one and player 4 minus two. At $(h,k,u,v)=(1,0,0,1/2)$, player 2 has score $-2$, player 3 has score zero, player 4 has score $-1$, and player 1 has score $1/2$. These are fixed-point signs for the map with the last two scores exchanged, even with $h=1$ and the correct sign for player 1. In actual play player 4 gains $1/2$ by waiting instead of mixing. The violated face condition is $F_4(1,0,0)\ge0$. The all-quit coalition is an actual equilibrium in the same game. This witness rules out unconditionally exchanging the two score equations.

## Arbitrary live payoffs under the same terminal conditions

For the full uniform Nash conclusion in the preceding finite-player theorem, live payoffs can be arbitrary. The same payoff vector works for all tolerances and each prescribed profile can be stationary. Under weak face signs this argument can select a different stationary product for different tolerances.

First, a fixed point of $\pi$ would force $F_i\equiv0$ by both boundary signs and own-probability independence, contradicting nonsingularity of $M$. On each assigned lower face, the score expansion along any other single rival at small probability gives $a_{ij}\le0$. In particular $M$ has nonpositive off-diagonal entries and $c^1\ge0$. From $Mb^1=c^1$ with $b^1>0$, a nonpositive diagonal entry would force the entire corresponding row to vanish, contrary to invertibility. Thus $M_{ii}>0$.

Fix $\delta>0$. For each outsider $i$, change only its own terminal reward when $i$ belongs to a coalition of size at least two. Add $\delta$ when its designated player is absent and subtract $\delta$ when that player is present. This changes no singleton and leaves every waiting receipt intact. At the assigned zero face $F_i$ rises by exactly $\delta a_i^2$, with $a_i$ here denoting rival exit probability, since the immediate quit receipt rises by $\delta a_i$. At the upper face it decreases by exactly $\delta$. The degree proof gives a nonzero full crossed fixed point in the perturbed game. This algebraic conclusion uses only the score polynomials. Every outsider score vanishes there. If the sole positive player were 1 or 2, each outsider would have strictly positive score on its zero face. If the sole positive player were an outsider $\pi(i)$, with quit rate $s>0$, outsider $i$'s score would be
$$
 s\big[s\,r'_i(\{i,\pi(i)\})-M_{ii}\big]<0.
$$
Indeed the original upper-face sign at that pure singleton rival gives $r_i(\{i,\pi(i)\})\le M_{ii}$, and the primed pair reward is smaller by $\delta$. Positivity of $M_{ii}$ proves the strict inequality also when $s<1$. This excludes every sole-quitter possibility.

Thus every player in that profile faces a positive rival hazard even under arbitrary behavioral deviations. Geometric convergence of the horizon payoffs to the terminal comparisons now holds for any bounded live payoffs, of either sign. Use a sequence $\delta\downarrow0$ and a subsequence on which the honest terminal means converge to a single vector $v$. A change of at most $\delta$ in each stage payoff changes each expected average by at most $\delta$ for every fixed horizon and profile, uniformly over deviations and initial states. Choose the subsequence index first for the desired tolerance, then its stationary product and finally a common geometric horizon bound. This gives the original quantifier order. At absorbing starts use their true physical rewards. Two readers independently checked the finite-player determinant and boundary argument and the arbitrary-live perturbation, respectively. This is a paper theorem. The degree argument has no Lean formalization or priority claim.
