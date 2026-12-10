# From constrained terminal values to physical uniform comparisons

Consider finitely many publicly observed live states and permanent terminal prizes. Every live state has a positive-probability cooperative path to absorption. At a sequence of stationary profiles constrain every pure action to have probability at least its prescribed positive lower bound, with maximum lower bound $\eta\downarrow0$. For each fixed set of bounds every constrained behavioral joint strategy is proper uniformly from every history. Indeed, from each live state fix a finite path to absorption of positive transition probability. In every block of the maximum of those path lengths, the minimum action tremble times the finitely many positive path probabilities provides a strictly positive conditional chance of absorption.

Suppose each profile is a constrained best reply in every coordinate and from every state for its true permanent terminal payoff. Write $V_i(z)$ for that honest terminal value. In the application to collinear terminal means, the derivative construction provides a subsequence for which
$$
 d_i(z)=\max_{a_i}\{B_i(z,a_i,x_{-i})+P_{\rm live}(z,a_i,x_{-i})V_i\}-V_i(z)\ge0,
 \qquad
 \max_{i,z}\mathbb E_z^x\sum_{t\ {\rm live}}d_i(S_t)\ \le e\longrightarrow0.
$$
The nonnegativity follows because the honest mixed action gives its own continuation value. The derivative construction establishing the integrated bound is a separate input to this note. Only $x$'s honest occupation enters that bound.

## Inheritance of upper minmax

Let the running payoff be zero and suppose each terminal prize has nonnegative conditional mean given its final live state, action tuple and absorption. The realized terminal coordinates themselves may have either sign. Let $m_i^H(z)$ be the finite-horizon upper minmax, with the infimum over independently randomizing opponents and expected $H$-stage average. Against any fixed constrained stationary rivals a response through $H$ stages earns at least $m_i^H(z)$. Perturb each of its own action distributions $u$ to $(1-\sum_a l_a)u+(l_a)_a$, where $l_a$ are the current action lower bounds. Its first $H$ stages can be coupled with the original response with failure probability at most $H\max_z |A_i(z)|\,\eta$. Complete the modified strategy by any constrained response. Conditional on each live history, its expected eventual permanent receipt is nonnegative, since it is proper and we may disintegrate on the last live state, tuple and date. Consequently its terminal expectation dominates its finite expected average. An exceptional payment on the absorption date costs only $O(1/H)$. The stationary constrained best-response value is therefore at least
$$
 V_i(z)\ \ge\ m_i^H(z)-O(H\eta)-O(1/H),
$$
with constants independent of the stationary opponents. The statewise Bellman optimum for constrained actions also bounds nonstationary constrained responses by finite iteration and uniform properness. Fix $H$ after choosing a desired error, use convergence of finite-horizon upper minmaxs, then send $\eta$ to zero. Thus $V_i(z)\ge m_i(z)-o(1)$, uniformly over players and states. [Neyman, upper minmax convergence](https://ratio.huji.ac.il/files/dp295.pdf)

## A pre-action gate and genuine punishment

The following implication permits arbitrary bounded live rewards and signed terminal labels. Assume $m_i^{\rm physical}(z)\le V_i(z)+o(1)$ uniformly at all live states, together with the displayed integrated profit bound. At a fixed profile choose $b\downarrow0$ with $e/b\to0$, and a deterministic $T$ so honest survival past $T$ is small from every start. Before each action, stop and start punishment at the current state if including any $d_i(S_t)$ would push that player's cumulative sum over $b$. Stop also at the deterministic deadline if still live. Under honesty the probability of a live stop is bounded by $|I|e/b$ plus the chosen honest survival tail. The state on the transition into the stopping date is observed; the action which would exceed the threshold is never performed in the active prefix.

For an arbitrary history-dependent response of player $i$, at every stage actually played before the gate the conditional expected absorbing receipt plus live continuation value is at most $V_i(S_t)+d_i(S_t)$. Stop at true absorption or the first live stop. Summing through this bounded stopping time gives
$$
 \mathbb E[\text{terminal receipt on absorption}+V_i(S_{\rm stop})\mathbf1_{\rm live\ stop}]
 \le V_i(z)+b.
$$
The cumulative charges are bounded pathwise, even if the deviator systematically steers toward expensive states. The honest corresponding sum has zero expected drift. Replace $V_i$ at a correctly identified live stop by the true physical upper-minmax punishment, with vanishing statewise error. Conditional on the past the deviator can still use any history-dependent response against that punishment; uniform upper-minmax control applies. Use the deterministic finite-history blame theorem on the event of any live stop, padding the public history deterministically afterward and representing the public chance move on a separate half-stage. Its bound on a wrong label and stop is unconditional and uniform over deviations. A chance label can be reassigned to a physical player. The payoff cost is at most the bounded reward range times this vanishing probability. The honest payoff changes by at most the honest live-stop probability times the range. [Alon, Gunby, He, Shmaya and Solan, Theorem 2.6 and Remark 2.10](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

For every $N$ beyond the chosen $T$ and the common punishment threshold plus $T$, pre-gate running rewards and the terminal-weight discrepancy contribute at most $O(T/N)$. This bound holds also for signed labels and for arbitrary physical running rewards. Thus on a convergent subsequence of the $V$'s, for each desired error the profile and deadline are fixed before $N$. The conclusion uses independent behavioral strategies and allows every horizon-specific unilateral deviation.

## Signed prizes and a state-dependent floor test

For an arbitrary signed terminal table set
$$
 L_i(z)=\inf_{\pi:\,\Pr_z^\pi(\mathrm{absorption})=1}\mathbb E_z^\pi[r_i].
$$
Here the infimum ranges over cooperative joint policies from $z$ reaching physical absorption almost surely. A full-support joint policy is available, so this quantity is finite. Use a proxy that pays $L_i(z)$ on live dates and leaves the physical permanent rewards unchanged. Let $m_i^L(z)$ be its independent upper minmax. Under every constrained strategy and after any reached live history, the continuation is a cooperative proper policy starting at its current state. Its conditional terminal expectation is at least $L_i$ there. On histories already absorbed it equals the realized permanent reward. Averaging over dates proves that its expected terminal payoff dominates its expected $H$-stage average in this proxy. The same $H$-step perturbation argument gives
$$
 V_i(z)\ \ge\ m_i^L(z)-o(1).
$$
The collinear derivative estimate is unchanged by translating every terminal payoff by a constant vector: every constrained play absorbs, so its value shifts by that same vector and its one-step advantages do not change. Thus for collinear signed terminal means, arbitrary physical live rewards are covered whenever $m_i^{\rm physical}(z)\le m_i^L(z)$ for all players and live states. This condition includes a constant low-live proxy floor dominating the physical floor whenever the constant lies below the smallest reachable terminal mean: $L_i(z)$ is at least that constant and proxy minmax is monotone. It also holds if the physical expected reward on any date using a live cell is at most $L_i(z)$, subject to the harmless single absorption-date convention. For the nonnegative zero-live case, $L_i(z)\ge0$, so the original hypothesis is automatic.

The signed extension needs a floor comparison. A decision maker can wait forever at zero or quit for $-1$. Every positively trembled policy gives $-1$, while the physical upper minmax equals zero. This separates constrained proper optimization from unrestricted equilibrium existence; waiting forever is an equilibrium. The proof here is an independent check of the minmax and implementation steps, conditional on the integrated profit bound. No computation or Lean build was run.
