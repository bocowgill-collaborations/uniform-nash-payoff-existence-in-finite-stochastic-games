# A uniformly proper finite-memory source with a conditional terminal surplus

Work in a reduced finite game whose designated boundary $F$ consists of true permanent absorbers, with $n$ players and absolute stage and permanent rewards bounded by $M\ge1$. Suppose there is **no** solvable live state for the full uniform Nash objective. Write $m_i(s)$ for the true physical independent-rivals uniform upper minmax. The following strengthens the proper-profile branch of the [Martin-prescription alternative](martin-survival-source.md). It constructs real independent behavioral play, not an equilibrium.

**Claim.** A constant $r>0$ depends only on this reduced game. For each sufficiently small $\eta>0$ there is one finite-memory independent profile reaching $F$ almost surely from every live state and after every legal nonterminal public history. Its residual hitting time has a common geometric tail in blocks, although the block length can depend on $\eta$. If $U_i(h)$ is its true expected permanent receipt after a history $h$ ending at $s$, then at *every* such history
$$
 U_i(h)\ge m_i(s)-3\eta,\qquad
 U_i(h)\ge \max_{d_i}\sum_z P(s,d_i,x_{-i}(h);z)m_i(z)-3\eta,\qquad
 \sum_i[U_i(h)-m_i(s)]\ge r .                                    \tag{1}
$$
The actor receiving the strict surplus can vary with the history. No common positive surplus for each individual actor is asserted.

**Input from the Martin source.** For each small $\eta$, a physical profile $\sigma$ at its legal histories uses products that are Nash equilibria of the one-stage games with successor Martin payoffs $D_i$. The functions satisfy $m_i(s)-\eta\le D_i(h)\le m_i(s)$. They are bounded submartingales under the honest law, with current increment in conditional expectation $d_i(h)=E_{\sigma(h)}D_i(h')-D_i(h)\ge0$. The continuation at every legal history reaches $F$ almost surely. There is a $\kappa>0$ independent of small $\eta$ such that the total expected cumulative drift from *every* legal live history, summed over the players, is at least $\kappa^2$. In particular its original eventual terminal payoff vector $W(h)$ satisfies
$$
 \sum_i [W_i(h)-m_i(s)]\ge \kappa^2-n\eta .                      \tag{2}
$$
This uses the dispersion-or-solvability conclusion of the source note, Markov's inequality, and optional stopping of $D_i$ once at $F$. Merely requiring finite positive surplus at the initial roots would not give this uniform statement. Replace $\kappa$ by a smaller positive constant if needed to have $\kappa\le1$. For the underlying Martin-function existence theorem see [Flesch and Solan, Theorems 3.1 and 4.4](https://arxiv.org/pdf/2208.12096).

**Block reset.** From every live site $s$ select a fresh Martin prescription with its legal starting history corresponding to initial state $s$. Let $\beta=\kappa^2/(8nM)\le1/8$. The finitely many fresh prescriptions are each proper, so some finite common $T$ makes the probability of not reaching $F$ by $T$ at most $\beta$ from every fresh start. Use a fresh prescription for its first $T$ dates only. If $F$ is still unvisited, forget the block history and start a fresh prescription from the public current state. All public observations within a block use the corresponding branch of its actual finite Martin tree, including histories that had zero probability at its root. This policy has finite memory and ordinary product randomization. From the middle of any block the probability of surviving another $(k+1)T$ dates is at most $\beta^k$. At a fresh start it is at most $\beta^k$ after $kT$ dates.

Write $U_i(s)$ for the resulting expected terminal receipt at a fresh start and let $\phi_i=\min_s[U_i(s)-m_i(s)]$. At the first absorption or block endpoint, the Martin submartingale and $m_i\ge D_i$ give an expected physical minmax at least $m_i(s)-\eta$. On an endpoint still live the post-reset payoff is at least the minmax there plus $\phi_i$. Thus, if $\phi_i<0$, $\phi_i\ge-\eta+\beta\phi_i$. It follows in all cases that $\phi_i\ge-\eta/(1-\beta)$. At an arbitrary live history $h$ of a block, let $q_h$ be the honest chance that its remaining block times out. The same optional-stopping argument gives
$$
 U_i(h)\ge m_i(s_h)-\eta-q_h\eta/(1-\beta) .
$$
In fact the expected Martin value already increases by $d_i(h)$ on the *next* date, and all expected later increments up to the bounded stop are nonnegative. Thus $U_i(h)\ge D_i(h)+d_i(h)-q_h\eta/(1-\beta)$. The stage Nash condition implies $\sum_z P(s_h,d_i',x_{-i}(h);z)m_i(z)\le D_i(h)+d_i(h)+\eta$ for every pure action $d_i'$. These inequalities give both individual bounds of (1), also on the last active date before a block reset.

For total rent, at every fresh start couple the original proper prescription to its reset version until the first block end or absorption. Each coordinate's expected terminal receipt changes by at most $2M\beta$. By (2), taking $n\eta\le\kappa^2/4$ yields fresh-start summed rent at least $\kappa^2/2$. At an arbitrary intra-block history, if $q_h\le\beta$, the same conditional coupling with the *original continuation at this history* gives summed rent at least $\kappa^2/2$. If $q_h>\beta$, optional stopping until this block's end gives expected total endpoint minmax at least $\sum_i m_i(s_h)-n\eta$. At every live endpoint the added expected total fresh rent is at least $\kappa^2/2$. Hence in this case
$$
 \sum_i[U_i(h)-m_i(s_h)]\ \ge\ -n\eta+q_h\,\kappa^2/2
                       \ \ge\ -n\eta+\kappa^4/(16nM).
$$
For $n\eta\le\kappa^4/(32nM)$, the claim follows with $r=\kappa^4/(32nM)$.

**Comparison after a supported action.** For every $a_i$ in the support of $x_i(h)$ and every pure probe $d_i'$,
$$
 E_{a_i,x_{-i}}U_i(h')\ \ge\ E_{d_i',x_{-i}}m_i(s_{h'})-4\eta .
$$
In fact $U_i(h')\ge m_i(s_{h'})-3\eta\ge D_i(h')-3\eta$, including the first history after a block reset. At terminal histories the three continuation values agree. Every supported $a_i$ is a best reply for the one-date $D_i$ game. Its expected successor $D_i$ therefore equals $D_i(h)+d_i(h)$, which bounds the probe's expected physical minmax from above with error $\eta$. Also, conditional on any complete pure tuple $a$, (1) gives
$$
 E_a\!\left[\sum_i(U_i(h')-m_i(s_{h'}))\right]
       \ge r P(s_{h'}\notin F\mid s_h,a).
$$
This last inequality includes tuples outside the honest support.

**Scope.** This gives an actual finite controller of the conditional absorbing law, with uniform tails over histories for each fixed accuracy and the upper comparison for all pure probes against terminal minmax pricing. A supported change of action may change the law of the subsequent *surplus* $U_i(h')-m_i(s_{h'})$. None of the estimates above makes that change unprofitable. The profile need not be a uniform Nash witness. No Lean, solver, or numerical search is used.
