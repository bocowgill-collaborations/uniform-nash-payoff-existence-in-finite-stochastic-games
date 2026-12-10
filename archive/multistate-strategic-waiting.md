# Large coalition payoffs when the choice of how to wait is strategic

Consider a finite stochastic game with live states $S$ and permanent absorbing rewards. At each live state $s$, player $i$ has a nonempty set $W_i(s)$ of waiting actions. Any joint tuple of waiting actions remains within the live states. Its transition probabilities may depend on all the individual actions. Normalize each player's payoffs by the constant described below. Current live-stage rewards may depend arbitrarily on the actions and state and are bounded for each game.

For every stationary product $\beta$ of mixed waiting actions, assume the all-wait live kernel $K(\beta)$ is irreducible. It suffices to check this for pure joint stationary waiting policies. Indeed if a mixed policy had a closed proper subset, every pure choice from its positive supports there would also keep that subset closed, giving a pure counterexample. There are $n\ge2$ players. Give each a designated exit action at its anchor state $s_i$. Anchors may differ. Every nonwaiting action at every state, including the designated ones, has positive probability to absorb when the other players use any pure waiting tuple.

The transitions and the terminal reward contributions from every solo nonwaiting move against every tuple of waiting actions are fixed data. For each $\beta$ define $b_i(\beta)$ to be $i$'s conditional mean absorbing receipt from its own designated solo exit at $s_i$ against $\beta_{-i}$. These are bounded continuous functions since the solo hazard is bounded away from zero. In all the equations at a *fixed* $\beta$ subtract $b_i(\beta)$ from player $i$'s entire reward. For each other nonwaiting state/action pair of $i$, require that its conditional own solo receipt against $\beta_{-i}$ be strictly below $b_i(\beta)$ at every $\beta$. Compactness gives a uniform strict margin. An unused nonwaiting action with a rival designated attempt must have its own unconditional absorbing contribution bounded above independently of the exceptional prizes.

When exactly a set $C$ of at least two players at their common anchor $s$ makes designated attempts, write each recipient's *uncentered unconditional* absorbing payoff contribution as the sum of a uniformly bounded base term and an exceptional increment $d_i(s,C)$. This increment is independent of the other players' waiting labels. The base contribution and all transition probabilities can depend on those labels. The schedules used here attempt a designated action only at its owner's anchor. Only such scheduled tuples and single-player deviations from them enter the hypotheses. Set

$$
 L=\max_{s,C,i:\,|C|\ge2}|d_i(s,C)|^{1/(|C|-1)}.
$$

Using the centered rewards for this $\beta$, let $A^0(\beta)_{ij}$ for $i\ne j$ be $i$'s conditional absorbing reward from the designated solo attempt of $j$ against the waiting baseline at $s_j$, and set its diagonal to zero. Assume $A^0(\beta)$ is invertible for every $\beta$. For every exceptional $d_i(s,C)\ne0$, require at every $\beta$ that the column

$$
 \begin{cases}
 \mathrm{sign}(d_i(s,C))(A^0(\beta))^{-1}e_i, &i\in C,\\
 -\mathrm{sign}(d_i(s,C))(A^0(\beta))^{-1}e_i, &i\notin C
 \end{cases}
$$

is strictly positive. For a recipient with a nondesignated nonwaiting action anywhere, assume its exceptional *participant* increments are all nonnegative. An inverse-positive $A^0(\beta)$ throughout and large nonnegative participant increments or nonpositive outsider increments satisfy these sign hypotheses. Signed participant penalties in a strictly negative inverse column are also allowed for a player whose sole nonwaiting action in the whole game is its designated exit. Such a player still has all of its strategic waiting choices. The threshold below is uniform within a fixed selection of admissible signs. There are only finitely many such signs.

**Theorem.** Given the stated fixed data and bounds, for all sufficiently large $L$ there is a stationary uniform Nash payoff. Player $i$ attempts its designated exit with probability between $k/L$ and $K/L$ at $s_i$ for fixed positive constants $k,K$. Conditional on waiting at any state it uses an endogenously chosen strategic waiting mixture. Every unilateral behavioral deviation has expected time to absorption $O(L)$ uniformly over initial states and deviations. One profile works for every sufficiently large average-payoff horizon at each tolerance.

## A simultaneous fixed point

The notation and cofactor identities are those of the [single-wait proof](multistate-large-coalition-receipt.md). Write $p_i=rz_i$ with $r=\sum_i p_i$. Against $i$ always using $\beta_i$ to wait, the opponents independently attempt their designated moves at the scheduled states with hazards $p_j$, sampling $\beta_j$ on a waiting choice. Denote the resulting substochastic live kernel by $P_i^0$, its centered one-step absorbing contribution by $J_i^0$, and its actual terminal return vector by $V_i=(I-P_i^0)^{-1}J_i^0$. All baseline edges remain available with probability at least $1-r$ times their original value and a rival has positive probability to absorb at its anchor. Thus the inverse exists and varies continuously for positive interior directions. Write $P_i^1,J_i^1$ for the corresponding live row and centered absorbing term when $i$ attempts its designated exit at $s_i$.

For clarity, the exact anchor indifference becomes $T_i J_i^0=\delta_i J_i^1$, where $\delta_i=\det(I-P_i^0)$ and $T_i=(e_{s_i}^{\top}-P_i^1)\operatorname{adj}(I-P_i^0)$. If $\nu=\nu(\beta)$ is the stationary distribution of $K(\beta)$, then $\operatorname{adj}(I-K(\beta))=a(\beta)\mathbf1\nu^\top$, with $a>0$. Its trace $a$ is continuous and bounded away from zero on the compact set of stationary waiting baselines, as is every coordinate of $\nu$. Let $\eta_i(\beta)>0$ denote the conditional hazard from the designated solo action. The determinant and cofactor expansions are uniform on compact sets of interior directions and across all $\beta$:

$$
 \delta_i = a\sum_{j\ne i}\nu(s_j)\eta_j p_j+O(r^2),
 \qquad T_i=a\eta_i\nu^\top+O(r).
$$

In particular $\delta_i$ is comparable with $r$ and each entry of $T_i$ is bounded uniformly above and below by positive constants. Centering converts any unconditional absorption contribution $J$ and hazard $h$ to $J-b_i(\beta)h$; the exceptional increments are unaffected. For a fixed candidate $\beta$ this same centering is held fixed even when testing a different pure own waiting or exit action.

The anchor equations reduce exactly to $A(\beta)p=D(\beta,p)+E(\beta,p)$, where

$$
 A_{ij}=a\eta_i A^0(\beta)_{ij}\nu(s_j)\eta_j,\qquad
 \|E(\beta,p)\|_\infty\le Cr^2 .
$$

In fact the first-order base part of $T_iJ_i^0$ is $(Ap)_i$. The centered base part of $J_i^1$ is $O(r)$ because the own designated solo centered contribution vanishes at every $\beta$. A participant increment enters $D_i$ with coefficient $\delta_i$ times the exact probability of its designated rivals in $C\setminus\{i\}$ and no others. An outsider increment enters with minus $T_i(s)$ times the exact probability of the designated rivals in $C$. Each absolute coefficient is between uniform positive multiples of $r^{|C|}$ for $z_j$ bounded away from zero. The inverse columns of $A$ inherit the required signs from $A^0$. Compactness provides a common $\kappa>0$ bounding the entries of all relevant signed inverse columns normalized by their coordinate sums. Use the direction simplex $U=\{z:\sum_j z_j=1,\ z_j\ge\kappa/2\}$.

Use the radial and direction projections from the [one-state proof](large-coalition-receipt.md). In detail put $Y=A(\beta)^{-1}(D+E)/r$, $\psi=\mathbf1^\top Y$. Choose a sufficiently small common outer radius $\rho$ so the base errors above remain small relative to $\kappa$. The exceptional coefficient bounds imply $\psi(\beta,\rho,z)>2$ for every $\beta,z$ when $L$ is sufficiently large. For each fixed table a common inner radius $r_0>0$ gives $\psi(\beta,r_0,z)<1/2$. On $[r_0,\rho]\times U$ apply the two updates $r'=\Pi_{[r_0,\rho]}(r+1-\psi)$ and $z'=\Pi_U(Y)$.

Adjoin the product of all waiting simplexes to this domain. At every $i,s$ and $w\in W_i(s)$ use the genuine return from choosing $w$ against the rivals' prescribed mixtures and then reverting to $\beta_i$-waiting. Its advantage is

$$
 G_{isw}=J_i^w(s)+P_i^w(s)V_i-V_i(s).
$$

Update the waiting distributions simultaneously with the two previous projections by

$$
 \beta'_{isw}=\frac{\beta_{isw}+[G_{isw}]_+}
 {1+\sum_{u\in W_i(s)}[G_{isu}]_+}.
$$

These updates are continuous on the compact convex domain, so there is a common fixed point. The radial component must be interior by the face inequalities and hence $\psi=1$. The exceptional part of $Y$ is a sum of positive vectors whose coordinates are at least $\kappa$ times their respective coordinate sums. The remaining term is $O(r)$ uniformly. Each coordinate of $Y$ therefore exceeds $\kappa/2$ at the fixed point for small $\rho$, so $Y$ already belongs to $U$. This proves the designated anchor equations. The scalar equality also implies $r\asymp 1/L$ as in the one-state proof. Each individual exceptional contribution obeys $|d_i(s,C)|r^{|C|-1}=O(1)$.

By construction $\sum_w\beta_{isw}G_{isw}=0$ identically. At a fixed point, writing $S=\sum_w[G_{isw}]_+$ gives $\beta_{isw}S=[G_{isw}]_+$ for each $w$. If $S>0$ every supported waiting action would have strictly positive advantage, contradicting that mean equality. Thus every waiting move has nonpositive advantage and all supported ones have advantage zero. This step permits changing $K$ by an arbitrary sequence of privately selected waiting moves and is essential to the original deviations test.

The exceptional term estimate gives $J_i^0=O(r)$ at the fixed point, state by state. Consequently $V_i$ is bounded, and $\operatorname{adj}(I-P_i^0)=a\mathbf1\nu^\top+O(r)$ together with $\delta_i\asymp r$ gives $\max_s V_i(s)-\min_s V_i(s)=O(r)$. For a player with unused nonwaiting actions, exact anchor indifference and nonnegative participant increments imply

$$
(1-P_i^1\mathbf1)V_i(s_i)=J_i^1+O(r)\ge-O(r).
$$

Its anchor hazard is bounded away from zero, so $V_i(s)\ge-O(r)$ throughout. Against the prescribed rivals an unused exit has a one-step centered absorption contribution bounded above by a fixed negative constant plus $O(r)$ since all opponents wait with probability at least $1-r$ and all remaining contributions are bounded above. Its live continuation differs from $(P_i^w\mathbf1)V_i(s)$ by at most $O(r)$. Choosing $L$ sufficiently large thus makes the unused exit strictly inferior. No such check is needed for a player with only its designated nonwaiting action.

## Uniform bounds under steering

Fix $i$ and choose a rival $j$. Against fixed all-wait opponents $\beta_{-i}$ consider the finite decision process in which $i$ controls its waiting actions. From every state this process reaches $s_j$ with a probability bounded below within $|S|-1$ stages uniformly over its waiting policies and over $\beta_{-i}$. To see positivity at each $\beta_{-i}$ start with the target and repeatedly add every state from which *each* pure waiting action has a positive-probability edge to the current set. A nonempty residual set after stabilization would admit a pure stationary own waiting policy keeping it closed against $\beta_{-i}$, contrary to irreducibility of every stationary product. For uniformity let $f_k(s)$ be the minimal probability of hitting the target within $k$ all-wait transitions. Its finite Bellman recursion initializes $f_0=1_{\{s_j\}}$, keeps value one at $s_j$, and elsewhere takes the minimum over pure waiting actions of their expected $f_{k-1}$. Every $f_k$ is continuous in $\beta_{-i}$. The positive $f_{|S|-1}(s)$ have a positive common minimum on the compact baseline space.

At the target, any own waiting move leaves probability at least $a_0r$ that rival $j$ alone tries and absorbs, uniformly over baselines and directions in $U$. A nonwaiting move anywhere absorbs with at least a fixed positive probability when all rivals wait. By induction the probability of absorption under any behavioral deviation in the next $k+1$ stages is at least $a_0r(1-r)^k f_k(s)$ after decreasing $a_0$ if necessary. On an own waiting move use the probability of no rival attempts times the all-wait transition and the induction hypothesis. On an own nonwaiting move use the current solo absorption bound. The target itself still has its immediate lower bound. Thus blocks of length $|S|$ absorb with probability at least $a_1r$ from every history. The time to absorption has mean $O(1/r)$ uniformly. One-step value inequalities telescope to the terminal Nash comparisons against every behavioral deviation. Honest stage-average payoffs and deviation upper bounds differ from their terminal comparisons by at most the game's payoff range times $O(1/(rN))$. Restoring $b_i(\beta)$ at the fixed point gives a common vector in original units for all sufficiently large horizons.

**Payoffs depending on waiting labels.** The same proof allows exceptional increments $d_i(s,C,w)$ depending on the pure waiting tuple, provided they have a common admissible sign for each $i,s,C$. Replace $d_i(s,C)$ in the radial equations by its average $\bar d_i(s,C;\beta)$ conditional on the scheduled coalition. For an outsider $i$ this average includes its own waiting mixture at $s$. Let $L(\beta)=\max|\bar d_i(s,C;\beta)|^{1/(|C|-1)}$. The sufficient size hypothesis now uses $\inf_\beta L(\beta)$, ensuring a uniform outer face. Hazard order at the constructed equilibrium is $1/L(\beta^*)$. The waiting update itself already tests the exact payoff of deviating to any waiting label, including a deviation that accesses a rare payoff missed by the baseline mixture. Signed expectations cannot be replaced by the largest payoff at a single unused waiting label.

**A compatible table.** Take two live states and four players in two partner pairs. Give each two waiting actions. On every joint all-wait tuple let the next state be the first state with probability $1/4+k/8$, where $k$ is the number choosing the first waiting action, and the other state otherwise. Every all-wait kernel is irreducible although changing a waiting action changes the physical state distribution. Assign two players each anchor. Let a solo designated attempt absorb with probability $1/2$. At that exit give its actor zero, its partner 4 and both other players $-1$. One can realize these rewards using distinct permanent states for the solo exits. The inverse of this singleton matrix has diagonal $1/24$, partner entries $7/24$ and other entries $1/12$. A nondesignated exit at the other state can absorb with probability $1/2$ and give its chooser $-2$. Keep the base coalition contributions and off-designated payoffs bounded and make the first anchor players' double attempt absorb with probability one and give one participant a large positive prize. All failed attempts may for example use the all-wait kernel for the remaining labels with a fixed default label substituted for each attempted action. The hypotheses hold. Small changes in the solo receipts depending on the rivals' waiting labels preserve strict inverse positivity by compactness and can make the centering $b_i(\beta)$ genuinely depend on the rivals' waiting choices.

**Failure for a prize hidden behind an unused label.** In one live state use the four-player singleton matrix just displayed and give zero receipts on all simultaneous quits. Give player 3 two otherwise identical waiting labels. Only when players 1 and 2 are the exact quitters and player 3 uses its second waiting label, pay a large positive prize to 1 and a loss of one to 3. With all four proposed hazards strictly between zero and one the triggering label is strictly inferior to the first label for 3, as the event that 1 and 2 quit and 4 waits has positive probability. Thus any interior stationary equilibrium uses only the first waiting label. Against that label all own quitting actions return zero. For player $i$, the unconditional return when it waits is the all-other-wait probability times $\sum_{j\ne i}A^0_{ij} p_j/(1-p_j)$. Indifference for all four would therefore give $A^0(p_j/(1-p_j))_j=0$, impossible by invertibility. The raw exceptional prize can be arbitrarily large here. This refutes dropping the uniform effective-prize premise for the interior conclusion. Other profiles remain possible.

The result gives an ordinary uniform equilibrium for this class. A game may offer a waiting policy that traps play away from all designated rival anchors, or have singleton matrices with incompatible inverse columns. The proof supplies no radial or steering conclusion in those cases.

## Players may choose their exit states and exit actions

Keep the finite waiting sets, controlled irreducibility and positive solo hazards above. Now let $\mathcal G_i$ be the nonempty finite set of *all* nonwaiting state/action pairs $g=(s(g),a(g))$ for player $i$. A state with no such action for $i$ is allowed. There is no designated best solo action and no ordering of a player's solo rewards between different states. Put $\alpha_i\in\Delta(\mathcal G_i)$. In state $s$ the prescription uses each exit $g$ there with probability $p_i\alpha_{ig}$, and with the remaining probability draws a waiting action from $\beta_i(s)$. Thus its total exit probability there is at most $p_i$, independently across players. Write $\eta_{ig}(\beta)$ for that exit's solo absorption probability and $u_j(ig,\beta)$ for recipient $j$'s conditional mean permanent receipt given solo absorption. For each candidate point in these simplexes center the rewards of $i$ at the one number

$$
b_i(\alpha,\beta)=\frac{\sum_g\alpha_{ig}\eta_{ig}u_i(ig,\beta)}
                            {\sum_g\alpha_{ig}\eta_{ig}},\qquad
\bar\eta_i=\sum_g\alpha_{ig}\eta_{ig}.
$$

Assume all these solo data and the physical transitions are fixed as the exceptional amounts vary. For each tuple $g_C=(g_j:j\in C)$ with $|C|\ge2$ and common state $s$, decompose the uncentered unconditional absorbing contribution on exactly these exit moves into a bounded base part and an exceptional $d_i(g_C)$ independent of the waiting labels. More generally the common-sign, effective-size version below permits differences between waiting labels. Let $\nu=\nu(\beta)$ and $a=a(\beta)$ as before and set

$$
A_{ij}(\alpha,\beta)=a\bar\eta_i\sum_{g\in\mathcal G_j}
\alpha_{jg}\nu(s(g))\eta_{jg}\big(u_i(jg,\beta)-b_i(\alpha,\beta)\big)
\quad(i\ne j),\qquad A_{ii}=0 .
$$

Assume $A$ is invertible throughout the product of simplexes and that each column multiplied by $\mathrm{sign}(d_i(g_C))$ for a participant or by $-\mathrm{sign}(d_i(g_C))$ for an outsider is strictly positive there in $A^{-1}$. The condition concerns entries with $d_i(g_C)\ne0$. These column hypotheses permit signed participant penalties even when there are multiple exits, because every exit is now tested by a gain inequality.

For the fixed game define

$$
 L(\alpha)=\max_{i,g_C}
 \left(|d_i(g_C)|\prod_{j\in C}\alpha_{j g_j}\right)^{1/(|C|-1)}.
$$

**Result.** If $\inf_\alpha L(\alpha)$ is sufficiently large in terms of the fixed data, the bounded bases and the admissible column signs, the original game has a stationary uniform Nash payoff. Its total chosen exit parameters satisfy $p_i\asymp1/L(\alpha^*)$ for a physically implemented exit distribution $\alpha^*$. Exits with zero selected weight are still available to a deviating player. The conclusion also holds when each $d_i$ in this formula is replaced by its expected value over the waiting labels under $\beta$, with common admissible sign over those labels and the infimum over $\alpha,\beta$.

Indeed use $P_i^0,J_i^0,V_i,B_i=I-P_i^0,\delta_i=\det B_i$ as before, with $i$ always using $\beta_i$ to wait and rivals using the new exit allocation. For mark $g$ write $P_i^g,J_i^g$ for the live row and unconditional absorbing contribution at $s(g)$ if $i$ uses that exit, always with the same centering. Its exact gain is

$$
 G_{ig}=J_i^g+P_i^gV_i-V_i(s(g)).
$$

The scalar comparison now imposed for player $i$ is $\bar G_i=\sum_g\alpha_{ig}G_{ig}=0$. Its cofactor row is

$$
 T_i=\sum_g\alpha_{ig}(e_{s(g)}^\top-P_i^g)\operatorname{adj}B_i
     =a\bar\eta_i\nu^\top+O(r).
$$

All entries of $T_i$ remain uniformly positive. The determinant is $a\sum_{j\ne i}p_j\sum_g\alpha_{jg}\nu(s(g))\eta_{jg}+O(r^2)$, still comparable with $r$ uniformly in $\alpha$ on the interior direction simplex. The exact averaged relation is

$$
 T_i J_i^0=\delta_i\sum_g\alpha_{ig}J_i^g .
$$

The weighted sum's base solo term vanishes by the displayed choice of $b_i$. Individual solo terms need not vanish. Expansion of the base part of $T_iJ_i^0$ gives $(Ap)_i+O(r^2)$ as displayed, since a single rival mark occurs with first-order probability $p_j\alpha_{jg}$. Moving the remaining bounded terms gives the same exact radial equation $Ap=D+E$ with $E=O(r^2)$ across the entire compact baseline and exit-parameter domain.

For an exceptional participant contribution the right side multiplies the exact probability of the prescribed rival marks by $\delta_i\alpha_{ig_i}$. For an exceptional outsider contribution the multiplier on the left is $T_i(s)$ times the probability that exactly $g_C$ occurs when $i$ uses its waiting mixture. A prescribed rival mark $g_j$ occurs with probability $p_j\alpha_{jg_j}$, and any other rival's no-attempt probability at this state lies in $[1-r,1]$. Thus the absolute coefficient in either case is between fixed positive multiples of $r^{|C|}\prod_{j\in C}\alpha_{jg_j}$, including zero when a required weight vanishes. Compactness of all state/action products gives the same uniform inverse-column bounds as before. At the common outer radius $\psi>2$ by the lower bound on $L(\alpha)$, and a positive common inner radius exists for the fixed finite table by boundedness. At a radial fixed point $r\asymp1/L(\alpha^*)$.

Retain the waiting update and add one more simplex update independently for every $i$:

$$
 \alpha'_{ig}=\frac{\alpha_{ig}+[G_{ig}-\bar G_i]_+}
 {1+\sum_{h\in\mathcal G_i}[G_{ih}-\bar G_i]_+}.
$$

These gains compare pure exits at different public states with each state's own honest continuation. At a joint Brouwer fixed point the radial equation gives $\bar G_i=0$ for each player. The simplex update, by the same mean-zero argument used for waiting actions, makes every exit gain nonpositive, zero on its positive support, including when the alternative state has zero prescribed exit mass. The waiting update likewise enforces optimality of every supported waiting action. Thus the Bellman inequalities hold simultaneously at every public state. This reasoning does not require $V_i$ to be near the maximizing solo receipt, nor does it require a lower bound on $V_i$ to handle a missing action.

To bound absorption against arbitrary deviations, choose a rival $j$ and one of its marks with $\alpha_{jg}\ge1/|\mathcal G_j|$. The uniform finite-horizon hitting estimate above applies to $s(g)$ since it holds for every target in the finite live space. At that target the specific rival solo attempt absorbs with probability bounded below by a fixed multiple of $r$ if the deviator waits. Any deviating nonwait anywhere has uniformly positive solo hazard against pure waiting tuples. The block argument again gives finite expected absorption time of order $1/r$. Bellman telescoping and the average-payoff comparison yield the assertion for all deviations, starts and sufficiently large horizons.

There is a finite way to ensure the effective-size hypothesis. Suppose that for every selection of a single mark $g_i$ by each player, the selection contains some same-state subtuple $g_C$ and recipient with $|d_i(g_C)|^{1/(|C|-1)}\ge L_b$. Apply this condition to a largest-weight mark of each $\alpha_i$. Each chosen weight is at least $1/|\mathcal G_i|$, so $L(\alpha)\ge cL_b$ for a positive constant depending only on the finite mark counts. The condition can therefore be used with arbitrarily many states and exits. For example, give all four players in the controlled two-state example an exit at *both* states, with the same solo partner table and solo hazard $1/2$ wherever they exit. The aggregated $A$ is the partner singleton matrix multiplied on each side by positive diagonal matrices. Give positive exceptional participant payoffs at every same-state double attempt and no other exceptional increments. By the pigeonhole principle every single-mark assignment has such a pair. The theorem applies, although each player has two tied solo maximizing states and can independently steer the game using waiting actions. Small asymmetric perturbations of all solo receipts preserving uniform inverse positivity also satisfy the hypotheses.
