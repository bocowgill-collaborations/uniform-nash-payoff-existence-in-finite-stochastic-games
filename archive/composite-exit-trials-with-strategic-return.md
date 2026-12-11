# Composite exit trials with strategic return probabilities

## The game and a sufficient condition

Let \(s\) be a public state of a finite stochastic game and \(F\) a set of permanent reward states with prize vectors \(u(f)\). A round starts with a pure joint action \(a\) at \(s\), and ends at the first subsequent visit to \(s\) or entry to \(F\). Assume that its expected duration, and the expected time from any other initial state to \(s\cup F\), are bounded by a common \(B\) under all strategies. Let \(m_i(z)\) denote the ordinary physical upper minmax with independent opponents. Set \(m_i=m_i(s)\) and \(m_i(f)=u_i(f)\). Define the cost of an observable anchor deviation at a given tuple by
\[
                    P_i(a)=\sum_z Q(z\mid s,a)m_i(z).
\]
No player chooses the successor after observing the tuple. This expression prices the punishment that starts *at the realized successor*.

Classify anchor tuples as safe or risky. A safe tuple returns to \(s\) under every inner policy. Assume that on each risky tuple used in the construction, the probability of absorption during the ensuing round is at least \(d>0\) under every inner policy. Other anchor tuples can have arbitrary proper excursions provided no tuple classed as safe can lead to absorption.

Fix an independent product \(x\) at \(s\) supported on safe tuples. An exit mode \(E=(J_E,c_E)\) replaces the actions of the players in \(J_E\) by the specified pure actions \(c_E\), leaving all other marginals at \(x\). All strict subsets of the replacements induce only safe tuples. The full replacement induces a risky tuple with probability \(h_E>0\). Denote by \(\rho_E\) the conditional distribution of this tuple given that it is risky. Every designated action lies outside its owner's old support, by minimality and nonnegativity of probabilities.

Use a finite list of modes with \(|J_E|\ge2\), give them positive weights \(\mu_E\) summing to one, and set \(\rho=\sum_E\mu_E\rho_E\). Define
\[
                    G_i=\max_{c_i}\sum_{a_{-i}}x_{-i}(a_{-i})P_i(c_i,a_{-i}).
\]
The true minmax throughout an all-policy safe excursion is \(m_i\), as justified below. In particular \(G_i\ge m_i\).

**Theorem.** Suppose \(\sum_a\rho(a)P_i(a)\ge G_i\) for every player. Then the physical game has an ordinary uniform Nash payoff from all initial states, with a common horizon threshold and all behavioral deviations permitted. The payoff at \(s\) may be taken to be the terminal payoff \(r\) of any stationary all-state Nash equilibrium of the forced lottery described below. More generally the conclusion holds whenever one such equilibrium has \(r_i\ge G_i\) for every \(i\). The physical game needs no additional public signal. The conclusion allows arbitrary bounded live rewards, independent simultaneous inner actions and strategic variation in the probability of returning on supported deviations.

If a risky tuple immediately absorbs at an exogenous prize, this specializes to the composite-neighbor payoff construction in Solan's Lemma 4.5. Here the payoff that can be implemented is a terminal equilibrium price of a repeated collection of strategic excursions. It can differ from the average of the individual minmax vectors after the first transition. [Solan, *Absorbing Team Games*, Lemma 4.5](https://www.math.tau.ac.il/~eilons/team.pdf#page=10)

## Choosing the price of return

In an auxiliary stochastic game a chance transition at \(s\) samples a public risky tuple \(a\sim\rho\), whose physical excursion is then played. The next return gives a fresh independent draw. Its sole payoff is the prize at the first true absorption. This auxiliary game is used to choose strategies and a price. Give it an extra publicly labeled state for the sampled tuple if necessary. For any strategies, the expected number of rounds is at most \(1/d\), by conditioning at each entrance, and the expected time to absorption at most a fixed constant by the uniform bound on round lengths.

Here is a direct proof of stationary all-state Nash existence for this auxiliary terminal game. For each product of stationary strategies its vector of terminal values at all states is continuous in the strategies by truncation and the uniform time bound. For each player and state take all mixed actions maximizing the expected next-state value under the current rival stationary marginals and current value vector. This product correspondence has convex nonempty compact values and closed graph. Kakutani gives a fixed point \(\pi\). At each state its expected value obeys the Bellman equality for honest play and the Bellman upper bound for each unilateral action. Optional stopping at absorption gives the all-state Nash inequalities for every behavioral deviation. Let \(r\) be the terminal payoff at the auxiliary anchor. For a selected risky tuple \(a\) let \(e_a\) be the honest physical exit probability and \(b_{ia}\) its unconditional contribution of player \(i\)'s true prize. On safe tuples set \(e_a=b_{ia}=0\). Reusing the stationary prescription just after \(a\), every unilateral excursion policy with true-exit payoff \(u_i\) and return payoff \(r_i\) has value at most \(b_{ia}+(1-e_a)r_i\), by resuming the auxiliary game on return. The forced-anchor identity is
\[
                    \sum_a\rho(a)\bigl(b_{ia}-e_a r_i\bigr)=0.       \tag{1}
\]

For the promised floor comparison, the physical upper minmax from an interior state equals the upper minmax of its terminal excursion paying \(m_i\) on return and \(u_i\) on true exit. Indeed the normalized discounted physical upper minmax equations on the interior reduce to the discounted excursion with discounted physical anchor value as fallback. The independent rivals can paste their continuations separately at every public successor. Replacing discounted flows and discounted endpoint by the undiscounted endpoint costs \(O(\lambda B)\) uniformly over all policies at stage discount \(\lambda\). The discounted anchor minmax tends to \(m_i\), so passing to zero discount proves the identity. The identity holds at an immediate endpoint as well. Thus on a safe tuple \(P_i(a)=m_i\). On a forced risky tuple at fallback \(m_i\), a deviator facing the fixed rivals \(\pi_{-i}\) can attain at least \(P_i(a)\) up to arbitrary slack by conditioning on the first successor. [Neyman, Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf#page=39)

For each \(i\) let \(T_i(v)\) be this player's best-response value for one forced draw and excursion against \(\pi_{-i}\), paying \(v\) on return. It is nondecreasing and \((1-d)\)-Lipschitz. We have \(T_i(r_i)=r_i\) by auxiliary Nash and stationarity. The sufficient condition gives \(T_i(G_i)\ge T_i(m_i)\ge \sum_a\rho(a)P_i(a)\ge G_i\). Monotone iteration of this contraction implies \(r_i\ge G_i\). Only the last inequality \(r_i\ge G_i\) is needed below.

## Implementing the lottery through independent actions

Cycle deterministically through the finitely many modes once each, beginning anew at every period. The index advances after each completed round that returns, including a return from a risky excursion. Let \(0<p\) be small. At a round of mode \(E\), each designated player independently uses its new action with probability
\[
                         \theta_E=(p\mu_E/h_E)^{1/|J_E|},
\]
and otherwise draws from its baseline marginal. The remaining players draw from their baseline marginals. Write \(x^t\) for this stage product. Minimality implies that a risky tuple occurs with probability exactly \(p\mu_E\), with conditional law \(\rho_E\). At a safe tuple choose any physical inner policy. At each selected risky tuple use the auxiliary prescription \(\pi\). This defines a nominal unmonitored schedule. At unreached tuples no inner policy is required by the argument.

Let \(W_{it}\) be its expected permanent prize from round \(t\) under perpetual honest play. The conditional true absorption hazard at each round is at least \(dp\min_E\mu_E\). The bounded \(W\)'s are periodic and solve
\[
      W_{it}=p\mu_E b_{iE}+(1-p\mu_E e_E) W_{i,t+1},\qquad
      (b_{iE},e_E)=\mathbb E_{\rho_E}(b_{ia},e_a).
\]
Consequently \(|W_{it}-W_{i,t+1}|\le Cp\). Over the fixed period, summing these identities gives \(\sum_E\mu_E e_E W_{i,t(E)+1}=\sum_E\mu_E b_{iE}=r_i\sum_E\mu_E e_E\) by (1). The weights are strictly positive. Hence the distance of every \(W_{it}\) from \(r_i\) is at most the oscillation over one period, \(Cp\). Constants here and below may depend on this fixed game, mode list, weights and price. This argument permits irrational mode weights in a fixed-length deterministic cycle.

## Incentives throughout a finite prefix

At each supported root action \(c\) let
\[
 D_{it}(c)=\mathbb E_{a_{-i}\sim x^t_{-i}}
       [\,b_{ia}+(1-e_a)W_{i,t+1}\mid a_i=c\,]-W_{it},
 \qquad
 h_{it}(c)=\Pr(\text{risky tuple}\mid a_i=c).
\]
The conditioning notation fixes the player's action before drawing the rivals. Each honest score has mean zero. Let \(s_p\) be the maximum supported \(h_{it}(c)\) over players, actions and the finite period. For a designated player using the replacement, risk requires all other designated replacements, giving a bound \(\theta_E^{|J_E|-1}\). For an old supported action of that player the probability is zero. For a nondesignated player the bound is \(\theta_E^{|J_E|}\), even after conditioning on a particular old action. Thus \(s_p\to0\) and \(s_p>0\). Since \(\mathbb E h_{it}=p\mu_E\) and all values are bounded, the scores satisfy
\[
        |D_{it}(c)|\le C(h_{it}(c)+p),\qquad
        \mathbb E_{x_i^t}|D_{it}|^2\le Cp(s_p+p).
\]
Put \(u_p=s_p+p,\ L=u_p^{-1/4},\ H=\lceil L/p\rceil,\ b=u_p^{1/4}\). From the first anchor, continue until true absorption or a live stop under the following rules.

* If a root action is unsupported, stop just after the physical successor is observed, paying its minmax vector (including its actual prize if absorbing).
* For a supported root tuple, record each player's score, even on the round of absorption. Finish the entire excursion under the prescribed policy. If it returns, stop at the anchor if any running score exceeds \(b\), or if \(H\) rounds have been completed. Pay the actual anchor minmax vector there.

Under honesty, each running sum, frozen after cessation, is a martingale. Through \(H\) rounds the sum of its expected conditional variances is \(O((L+p)u_p)\). The martingale maximal inequality and a union bound show that the probability of any score alarm is \(O((L+p)u_p/b^2)=o(1)\). Without an alarm the probability of an honest live deadline is at most \((1-dp\min_E\mu_E)^H=o(1)\), by comparison with the nominal schedule. Changing the payoff on a live stop changes its expectation by \(o(1)\); the nominal expectation from the start is \(W_{i1}\to r_i\).

Fix any deviator \(i\). For a supported tuple, conditional on its entire prior history and tuple \(a\), the inner equilibrium inequality at \(r_i\) bounds its expected terminal outcome with **nominal continuation label** \(W_{i,t+1}\) at return by
\[
                 b_{ia}+(1-e_a)W_{i,t+1}
                 +2\sup_t|W_{i,t}-r_i|\mathbf1_{\{a\ {\rm risky}\}}.       \tag{2}
\]
For a safe tuple both inner policies return and the comparison is exact. For a risky tuple changing the return label alters the deviating and prescribed expectations by at most the size of that change each. The expected number of entered supported risky excursions is at most \(1/d\), even against an adaptive deviator. Given the past and the tuple, each such completed excursion yields probability at least \(d\) of a true exit; the exit events are disjoint. Thus the sum of the error terms in (2) is \(O(p/d)\), uniformly. No tests of inner actions or invariance of supported return probabilities are needed.

For an unsupported action stop without charging a score increment. Conditional on the reached history and on the deviator's current action, his expected terminal minmax is \(\mathbb E_{x_{-i}^t}P_i(c,a_{-i})\le G_i+o(1)\le W_{it}+o(1)\), uniformly since the rival marginals tend to \(x_{-i}\). This conditioning precedes observation of the opponents' actions. A supported round that stops at the anchor pays \(m_i\le W_{i,t+1}+O(p)\), a loss in the upper bound on only the last return.

To telescope, assign potential \(W_{it}\) at each ongoing round start, the prize at a genuine absorption, and the specified terminal minmax on a live stop. On a supported round first use \(W_{i,t+1}\) at any return, including the last one. Conditional on the player's own mixed action being realized as a supported \(c\), average (2) over the independent rival actions. The conditional expected increase in potential is at most \(D_{it}(c)\) plus the conditional expected risky-cell error in (2). Use the preceding unsupported bound on the one possible unsupported last move and the last-return bound once. The realized sum of supported scores up to this stop is at most \(b+C u_p\): before a last supported increment all scores are at most \(b\), and every supported increment is at most \(C u_p\). This includes the last score even if the excursion absorbs or another player triggers the stop. Consequently the deviating terminal payoff is at most \(W_{i1}+o(1)\), uniformly in the entire behavioral deviation. Suppressing all honest trials is included.

This stopped tree has at most \(H\) rounds. Its mean physical length is at most \(HB\) (enlarge \(B\) to at least one for an unsupported stop). After fixing \(p\), impose a deterministic physical deadline \(T\) with \(HB/T\le p\) and pay the state minmax on that additional stop. Markov's inequality changes every expected terminal payoff by \(O(p)\), uniformly by extending truncated deviations arbitrarily. This order lets every risky excursion finish in the counting argument for (2).

Finally, the finite tree now has regret \(o(1)\), true-absorption payoff on success, statewise minmax on any live stop, and honest live-stop probability \(q=o(1)\). Apply Alon et al.'s finite-horizon blame function to the union of the live stops. Pad a stopped transcript deterministically after the actual stop, and encode each public chance transition as a separate fixed participant's move after the public action tuple. The function is available at the original stop since its padded transcript is then determined. Its unconditional probability of incorrectly blaming a unilateral deviator at a live stop is \(O(\sqrt{q+p})\); a chance label may be reassigned to a real player. On such a stop use a uniform minmax punishment of the player identified at the physical state reached. Under honesty this changes expectations by \(O(q)\); under any deviation the excess over the terminal bound is \(O(\sqrt{q+p})\) plus punishment slack and \(O(T/N)\) for sufficiently large physical \(N\). All constants use bounded payoffs. Thus for each accuracy one fixed \(p\), finite prefix and set of continuation strategies work at every sufficiently large horizon. [Alon et al., Theorem 2.6 and Remark 2.10](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf#page=4) · [Physical finite-prefix comparison](minmax-timeout.md)

For any nonanchor initial state, play a terminal Nash equilibrium of the proper first excursion, paying \(r\) on arrival at the anchor and the true payoff on arrival at \(F\). Such an equilibrium exists by compactness of behavioral profiles and approximation of the terminal expectations by finite truncations, uniformly over profiles. For a finite simultaneous-move tree use backward induction in mixed stage equilibria. Take a convergent subsequence of their profiles (extended arbitrarily), preserving Nash against each fixed deviation by the uniform approximation. The resulting terminal vector is fixed independently of the desired accuracy. Paste the fixed-accuracy anchor witness on a hit of \(s\). A deterministic initial-prefix truncation for the estimates costs a uniformly vanishing tail by the bound \(B\), after which the horizon exceeds the anchor threshold plus that truncation. Taking maxima over the finitely many starts gives the original quantifiers. This proves the theorem.

## When deviations can suppress the physical hazard

The implementation has a weaker hypothesis than the existence argument for the auxiliary equilibrium. Drop the all-policy lower bound \(d\) on selected gates. Suppose instead that a vector \(r\ge G\) and prescriptions \(\pi_a\) are given, with every selected \(\pi_a\) a Nash equilibrium of its proper one-round terminal game at fallback \(r\). Suppose (1) holds and \(\bar e=\sum_a\rho(a)e_a>0\). Then the same all-state uniform Nash conclusion holds with anchor price \(r\).

To prove this, add one cutoff on return from the \(K\)-th entered risky tuple, with \(K=\lceil p^{-1/2}\rceil\). In the honest periodic schedule the true hazard in a period is
\[
  1-\prod_E(1-p\mu_E e_E)\ge1-\exp(-p\bar e)\ge p\bar e/2
\]
for small \(p\). The expected number of entered gates during each period conditional on reaching it is at most \(\sum_E p\mu_E=p\). Summing the geometric bound over periods gives expected honest entries at most \(2/\bar e\). Thus the additional honest live stop has probability \(O(1/(K\bar e))=o(1)\). Also \(H\) rounds still contain order \(L/p\) complete periods, so the honest nominal deadline probability tends to zero. The weighted average of the \(W_{i,t(E)+1}\)'s is still \(r_i\), using the nonnegative weights \(\mu_Ee_E\) with positive total \(\bar e\); their oscillation bound is unchanged. Under any deviation (2) is now charged on at most \(K\) gates, at a total cost \(O(Kp)=o(1)\). All the other estimates and the finite-time implementation are unchanged. This proves the claim even for an inner action that suppresses true absorption forever under deviation.

In particular the theorem's scalar floor test works if just one selected tuple with positive \(\rho\)-mass has a positive all-policy true hazard. More generally put \(d_a=\inf_{\text{inner policies}}\Pr(\text{true absorption}\mid a)\). If \(\bar d=\sum_a\rho(a)d_a>0\), each forced lottery round terminates with conditional probability at least \(\bar d\). The stationary auxiliary equilibrium and its floor comparison follow verbatim using \(\bar d\) for the contraction. Its honest hazard satisfies \(\bar e\ge\bar d\), so the gate cutoff gives the physical implementation even when other selected risky tuples can be made to return surely.

The acceptance problem when \(\bar d=0\) is finding compatible inner payoffs with \(\bar e>0\). All-policy properness of each *individual excursion* alone does not imply \(\bar e>0\) for the selected inner equilibria.


## Boundary tests and the remaining obstruction

Four players suffice for a test with changing supported return probabilities. Players 1 and 2 choose \(0,A,B\) at the anchor. Only \(AA\) and \(BB\) are risky, and each enters a one-stage simultaneous match between players 3 (row) and 4 (column). Row H yields certain true absorption, row T yields probability \(1/2\) of true absorption and otherwise returns. Upon absorption their prizes are opposite, with player 3's prize matrix
\[
                    \begin{pmatrix}1&-1\\-2&2\end{pmatrix}.
\]
Players 1 and 2 receive \((2,1)\) on absorption after \(AA\) and \((1,2)\) after \(BB\). All live flows vanish. The physical floor at the anchor is zero for everyone. For either gate owner a rival can prevent any gate, and the owner can guarantee zero. For an inner player a gate owner can preclude all gains, and fair independent play at each match guarantees expected zero, since its absorption-weighted signed-prize matrix is matching pennies. This same equalization yields zero terminal value from each match to players 3 and 4 at return price zero. Thus either gate has \(P_3=P_4=0\) and \(P_1,P_2\ge0\); from \(x=(0,0)\) all single-player probes return safely. Equal mode weights therefore satisfy the theorem. Both inner players playing fair give an auxiliary equilibrium with \(r=(3/2,3/2,0,0)\), because each color has true exit probability \(3/4\) and internal deviations affect only players 3 and 4's own comparison at zero. Player 3 may choose either supported row and change the true exit probability from \(1/2\) to one. The equilibrium implements a nonzero pair of owner payoffs in the physical game.

The composite assumption enters the supported score variance estimate. A single designated owner who selects a unary replacement can create a risky excursion with probability bounded away from zero conditional on that action. A fixed gap between this conditional continuation and \(r_i\) can then yield an order-one score jump. The proof does not imply that all games admit a safe product and modes satisfying the vector test. It proves a sufficient branch of the full existence question. Its arguments are on paper; no Lean replay or numerical search was used.
