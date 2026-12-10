# Stochastic absorption and several live states

The [finite-player theorem based on two unassigned comparisons](partner-crossed-score-degree.md) has an extension with stochastic absorption, several live states, and any bounded live rewards. These statements concern ordinary independent behavioral play. An attempted quit can fail and that failure and the actions may be observed.

## A reference game with one live state

Write $\omega(S)$ for the probability of absorption when the set of players who attempt to quit is $S$. Assume $\omega(\varnothing)=0$ and $\omega(S)>0$ for every nonempty $S$. Given absorption the expected permanent prize is $r(S)$. Give player $i$ its own solo prize zero by translating its payoffs. For each of its pure choices $b\in\{C,Q\}$ at a fixed rival product, let $H_b$ and $R_b$ denote respectively the absorption probability and unnormalized expected terminal prize for that player. Use the actual stochastic score
$$
                   F_i=H_C R_Q-H_Q R_C .
$$
The matrix and positivity tests of the finite-player theorem still use the physical normalized singleton prizes. The face conditions must use these new scores. Then a uniform Nash payoff exists with arbitrary bounded flows. For each tolerance the profile can be stationary.

Indeed $H_Q$ at zero rival rates equals $\omega(\{i\})=\omega_i>0$, $R_Q=0$ at that point, and the linear part of $R_C$ is $\sum_j\omega_j r_i(\{j\})p_j$. Thus the singleton residual matrix entries are multiplied by $\omega_i\omega_j$. In outsider coordinates the matrix becomes $D_O M D_\pi$ with positive diagonal entries, and $b^s$ becomes $\omega_sD_\pi^{-1}b^s$; the core derivative $d^s\cdot b^s$ is multiplied by $\omega_s^2$. The determinant and derivative signs used in the degree proof persist. The argument therefore gives a nonzero full fixed point with all assigned outsider comparisons equal to zero.

To exclude single active players use the terminal perturbation in the finite-player proof. Conditional prizes at a multi-quit change only for participants among the assigned outsiders. At the lower face, where the designated actor waits, the increment in $F_i$ is
$\delta H_C\,\mathbb E[\omega(S\cup\{i\})\,{\bf1}_{S\ne\varnothing}]$, where $S$ is the set of rival quit attempts. It is strictly positive if a rival attempts with positive probability. At the upper face the increment is $-\delta H_CH_Q<0$. With a sole active designated actor $e=\pi(i)$ at rate $s>0$, the exact score of $i$ would be
$$
 s\omega_e\{s\,\omega(\{i,e\})[r'_i(\{i,e\})-M_{ii}]-(1-s)\omega_i M_{ii}\}<0 .
$$
Here $M_{ii}>0$ follows from the lower face singleton tests as in the original proof. The original upper face at a sure designated actor implies $r_i(\{i,e\})\le M_{ii}$. This rules out a single active outsider, and the strict lower sign rules out a single active core actor. A shared absorbing state can be distinguished for this auxiliary perturbation by the publicly observed coalition which reached it; all actual strategies used before absorption are stationary and the payoff coupling is uniform.

With at least two active players every unilateral deviation faces per-stage absorption probability at least $\min_{S\ne\varnothing}\omega(S)$ times its positive rival attempt probability. In particular $H_C,H_Q>0$. The stationary honest terminal mean $v_i$ is the maximum of $R_C/H_C,R_Q/H_Q$, by the score signs on the actions used. Thus $R_b+(1-H_b)v_i\le v_i$ for either action, with equality on honest support. Iteration at every observed history bounds arbitrary behavioral deviations including those depending on failed attempts. Geometric absorption gives an $O(1/N)$ bound for the discrepancy between average and terminal evaluations at this fixed profile. Return from the perturbations by the same bounded-payoff and compactness argument as before.

## A transfer to controlled live dynamics

There may be any finite number of live states with arbitrary conditional return transitions following nonabsorption. Suppose the conditional mean absorbing prizes for every $S\ne\varnothing$ are a common $r(S)$, and in each live state $s$
$$
 \omega_s(S)=\kappa_s\,\omega(S)\prod_{j\in S}t_{sj},
 \qquad \kappa_s>0,\quad t_{sj}>0 .
$$
The data must be physical probabilities. All-wait is safe in every state. No communicating assumption is needed. If the reference game has a stationary terminal best-response profile with at least two active players, so does this game for the same vector on all live states. The perturbation proof above therefore supplies uniform Nash existence for all such state-dependent versions of its class.

Specifically prescribe $p_{sj}=p_j/[p_j+t_{sj}(1-p_j)]$. Then for every coalition, including when some $p_j$ is zero or one, its probability times $\prod_{j\in S}t_{sj}$ under the physical product equals its probability under the reference product times the constant $\prod_j t_{sj}/[p_j+t_{sj}(1-p_j)]$. This follows one factor at a time for a quit or a wait and needs no division by the probability of a realized action. For a unilateral forced pure action use the product of factors for the rivals only and the additional factor $t_{si}$ if the action is Quit. Consequently both $H_b$ and $R_b$ are multiplied by the same positive constant for each state, actor and own pure choice. Each physical inequality $R_b-H_bv_i\le0$ follows from its reference counterpart. All nonabsorbing successors retain exactly the same vector $v$ whatever transition followed that action. The finite family of states has a positive minimum absorption rate against any unilateral deviation by the same two-active-player argument. This gives one horizon threshold for all initial states. Physical absorbing starts have their actual permanent payoffs.

In particular the result does not assume that the failed-attempt transition is an uncontrolled chain or that players overlook the attempted actions. It does assume strictly positive absorption probabilities on all nonempty coalitions. If a simultaneous quit can block absorption, even a sure rival attempt can leave a deviator able to keep play live forever. Also a general change in coalition probabilities cannot be undone by this particular coordinate change: on a positive face its probability weights change only by a common factor and the independent product of the players' odds multipliers. The fully general state-dependent table remains open.

The single-live-state stochastic score and perturbation, and the multistate product normalization including zero and sure attempts, passed separate independent paper reconstructions. No Lean or solver process was launched.
