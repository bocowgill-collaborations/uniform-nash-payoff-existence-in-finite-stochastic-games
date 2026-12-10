# Martingale payoff prices and actual successor choices

Work in the [reduced interior branch](proof-tree.md), with $0<q_*<1$. The [compensation theorem](successor-payoff-compensation.md) uses an old nearly minimizing finite tree, a bounded-density diffuse change of its independent actions stopped at a public line, and actual successor children selected by public history. The exact comparison dual there allows multipliers at every history and action, with no uniform bound as the trees grow. This note uses genuine minimality to obtain bounded comparison prices for a fixed proposed timeout saving. It also gives a deterministic implementation test for a convexified menu problem.

## A stopping line with actually available cheap successors

Write $q_y$ for the genuine minimal timeout in the reduced game, with $q_y=0$ at true absorbers. From a state $s$ with $q_s=q_*$, stop the old parent on its first visit to any $y$ with $q_y<q_*$, or at its ordinary cutoff, whichever comes first. This line can pass through another equal-timeout component after leaving the particular $D$ of the [selection theorem](full-game-obstruction.md). Every path that truly absorbs in the original parent visits this smaller-timeout set. Its old honest visit probability is therefore at least $1-q_*-o(1)$. A two-sided capped tilt whose path density is uniformly bounded below by $l>0$ retains at least $l(1-q_*)-o(1)$.

At every stopped state use its genuine selected child $(w(y),q_y)$, or its true absorbing reward. By state finiteness, $\Delta=\min_{q_y<q_*}(q_*-q_y)>0$. The nominal honest timeout of this actual assignment is at most
$$
                 q_*-l(1-q_*)\Delta+o(1).
$$
All children in this bound are available without convexification. Thus a genuinely minimizing sequence rules out vanishing comparison error and adequate reference floors for this particular assignment. The bound identifies a fixed saving before testing incentives. It does not compare the new payoff $w(y)$ with the old continuation at the reached public history. For the diffuse parents below, the sum of the projected norm of $w(y(Z))$ and its reference-floor deficit is bounded away from zero along any minimizing sequence. Otherwise a subsequence would pass the monitor criterion. Thus this diagnostic tests actual continuations chosen from the correct states, and records the precise remaining payoff defect.

## Regular comparison prices

For the tilted parent write $\nu$ for its independent behavioral law and $p(z)$ for the honest probability of a line history $z$. First restrict the monitored parent to honest-supported histories and let the first unsupported action flag the actual successor at minmax. Only line histories with $p(z)>0$ enter the nominal choice of children. Let $B_j,U_j,L_j,C_j,A_j,F_j,X_j$ be the old ceilings, old honest payoffs, old Bellman losses, tilt comparison changes, accumulated common changes, terminal residuals, and references of the [compensation note](successor-payoff-compensation.md#a-compensation-criterion-on-a-public-stopping-line).

For each player $j$, let $\mathcal H_j\subset L^2(\nu)$ be the terminal values of martingales that start at zero and whose increment at public history $h$ is a conditionally centered function $g_j(h,A_j)$ of $j$'s current action. A terminal variable $F$ has orthogonal projection
$$
       \Pi_j F=\sum_{h<\mathcal L}
             \big(\mathbb E_\nu[F\mid h,A_j]-\mathbb E_\nu[F\mid h]\big)
$$
onto this space. Indeed inner products with each permitted increment agree, by conditioning, and different dates' centered increments are orthogonal. In particular
$$
       \|\Pi_jF\|_2^2=\mathbb E_\nu\sum_{h<\mathcal L}
          \big(\mathbb E_\nu[F\mid h,A_j]-\mathbb E_\nu[F\mid h]\big)^2 .
$$
This is the squared comparison error used by the monitor. Different players' spaces are orthogonal, since their current actions are independent conditional on history and cross-date increments are orthogonal.

Every supported comparison price is such a martingale density. Indeed, the row $(j,h,a)$ of the comparison operator has coefficient at $z$
$$
  \frac{p(z)\mathbf1_{\{h\preceq z\}}}{p(h)}
      \left(\frac{\mathbf1_{\{a_j(h,z)=a\}}}{\nu_j(a\mid h)}-1\right).
$$
For a row multiplier array $\Lambda$, divide the adjoint's endpoint weights by $p(z)$. The result is the sum of action increments
$$
       g_j(h,a)=\frac{\Lambda(h,a)}{p(h)\nu_j(a\mid h)}
                       -\frac{\sum_b\Lambda(h,b)}{p(h)} .
$$
Conversely $\Lambda(h,a)=p(h)\nu_j(a\mid h)g_j(h,a)$ gives any centered increment. Thus the price is centered and its innovation at a given move cannot depend on the subsequent chance draw or on the other players' current actions. It can depend on their previously observed actions.

**The accumulated change has vanishing regular price.** Let $S_j^{\rm loss}=\sum_{h<\mathcal L}L_j(h,A_j)$, and let $Y_j(h)$ be its conditional expected remaining sum under $\nu$. The old conditional expected remaining loss is bounded by the old payoff range, by Bellman telescoping. The old total expected loss tends to zero. Expand $(S_j^{\rm loss})^2$, using bounded individual losses on the diagonal and the bounded conditional remaining loss on the cross terms. Hence its old second moment tends to zero, and bounded density transfers it to $\nu$. Since
$$
     Y_j(h)=\mathbb E_\nu[S_j^{\rm loss}\mid h]
                       -\sum_{g<h}L_j(g,A_j),
$$
the sum of its honest expected squared increments tends to zero, by the martingale-square identity and the bound on the individual loss squares. The same is true of the squared norms of its individual-action projections.

The conditional tilted drift of $B_j$ is $\bar C_j-\bar L_j$ with $\bar L_j=\mathbb E_\nu[L_j\mid h]$, and the drift of $A_j$ is $\bar C_j$. Telescoping from any history gives the exact identity
$$
    X_j(h)=\mathbb E_\nu[v_j(Z)\mid h]+Y_j(h).
$$
In particular $\mathbb E_\nu[A_j(Z)-B_j(Z)\mid h]=A_j(h)-B_j(h)+Y_j(h)$. Taking each own-action projection of this martingale gives a sum of $-(C_j-\bar C_j)$, $L_j-\bar L_j$, and the projection of the $Y_j$ increment. All three have vanishing total squared variation. Thus
$$
            \|\Pi_j(A_j(Z)-B_j(Z))\|_2\to0,\qquad
            \langle M_j,F_j\rangle=\langle M_j,v_j\rangle+o(1)
$$
uniformly over regular prices $M_j\in\mathcal H_j$ of bounded $L^2$ norm. This also shows that the honest comparison seminorm is asymptotically the one for the selected actual child payoffs themselves. Floor constraints retain their full history dependence.

## Genuine minimality bounds prices at fixed progress

Define the comparison and safety errors for a tuple of actual successor contracts by
$$
  a(v)=\left(\sum_j\|\Pi_j F_j\|_2^2\right)^{1/2},\qquad
  b(v)=\max_{j,h\ {\rm supported\ preline}}(B_j(h)-X_j(h))_+ .
$$
If $a(v),b(v)\to0$, these contracts give vanishing regret after monitoring. On supported histories this is the second overshoot safeguard of the compensation theorem. If a unilateral deviation first uses an unsupported action, the flag pays the actual successor minmax. Conditional on this action its expected value is at most
$\mathbb E_\nu[B_j(H')\mid h,a_j]\le B_j(h)+C_j(h,a_j)\le X_j(h)+o(1)$.
Charge no last score for that action. Thus unused-action rows need not enter the dual. This argument assumes the usual diffuse uniform bound on $C_j$ for all actions. Line children are approximated uniformly on each finite tree, and true rewards remain literal.

Fix a proposed timeout target $Q=q_*-\gamma$, with $\gamma>0$. There is a finite constant $K=K(\gamma)$, independent of the tree length along the given minimizing sequence and chosen diffuse parents, such that eventually
$$
    \min_{\text{actual child tuples}}
       \big\{\mathbb E_\nu r(Z)+K[a(v)+b(v)]\big\}\ \ge Q .
$$
If not, pick a subsequence with penalized values below $Q$ for penalties tending to infinity. Since genuine timeouts are nonnegative, both errors then vanish. The monitored actual children contradict the genuine minimum. This argument uses a fixed timeout gap and places no uniform rate on $K(\gamma)$ as $\gamma\downarrow0$.

If the actual menu products are compact convex, this bound has a dual certificate with **unit timeout coefficient**. Use the $L^2$ ball $\sum_j\|M_j\|_2^2\le K^2$, $M_j\in\mathcal H_j$, for the first penalty, and nonnegative floor weights $\Gamma_{j,h}$ of total mass at most $K$ for the second. Finite-dimensional separation, or minimax for a bilinear form on compact convex sets, gives one price tuple with
$$
 \min_{\text{actual child tuples}}
 \left\{\mathbb E_\nu r(Z)+\sum_j\mathbb E_\nu[M_j F_j]
                   +\sum_{j,h}\Gamma_{j,h}(B_j(h)-X_j(h))\right\}\ge Q.
$$
Indeed the supremum over the displayed price balls equals the penalty pointwise. All spaces in a given tree are finite. The regular payoff terms may be replaced by $\sum_j\mathbb E_\nu[M_j v_j]$ with a uniform $o(1)$ error from the previous section. Floor weights have bounded total mass and can still concentrate on very unlikely histories. Nonconvex actual menus require a separate implementation argument to extract a certificate from their convex hulls.

For the *untilted* original parents stopped at their true absorbers and ordinary minmax cutoffs, all actual successor tuples satisfy $X_j\ge B_j$ because $A=0$ and $v_j\ge B_j(Z)$ there. Discard floor weights in this case. At a live leaf of state $y$ define the real menu price
$$
     \ell_y(M)=\min_{(v,r)\in\mathcal M_y}\{r+M\cdot(v-m(y))\}.
$$
It is at most 1 by immediate minmax cutoff. With convex actual menus and old honest timeout $q_n\to q_*$, the regular dual therefore yields
$$
       \mathbb E_\nu\big[\mathbf1_{\rm live}
                   (1-\ell_{y(Z)}(M(Z)))\big]\le\gamma+o(1).
$$
This follows by minimizing separately at every live history, while an absorber has no payoff change and zero timeout. It is an integrated supporting-price requirement on the actual menus. In particular if $d(y)=w(y)-m(y)$ and $s(y)=1-q_y\ge1-q_*$, testing the selected child and immediate cutoff gives
$$
        \mathbb E_\nu\big[\mathbf1_{\rm live}(s(y)-M(Z)\cdot d(y))_+\big]
                             \le\gamma+o(1).
$$
A regular price portfolio cannot ignore almost all live upgrades, at any fixed small enough gap.

The previous [closed-component rigidity](diffuse-payoff-tilt.md#before-appreciable-probability-of-leaving-the-closed-component) further localizes regular prices. For the extremally selected old law, at a stopping line staying in $D$ with probability tending to one, the old conditional endpoint law converges in $L^2$ to a constant. Its pairing with a bounded-energy price martingale stopped at that line vanishes by Cauchy–Schwarz and zero mean. This persists under bounded-density tilted sampling for the *old* conditional laws. It does not bound pairing with a new, history-dependent child payoff after departure.

**A direct affine floor test.** There is also a version using only the new parent law and selected actual payoff $v$. Put $u_j(h)=\mathbb E_\nu[v_j(Z)\mid h]$, and require two uniform inequalities, up to $o(1)$, at supported preline histories:
$$
      u_j(h)\ge m_j(y(h)),\qquad
      u_j(h)\ge \mathbb E_\nu[m_j(y(H'))\mid h,a_j]\quad\text{for every own action}.
$$
At terminal absorbers use the true reward in place of minmax, as usual. The score is the own-action increment of this honest martingale, namely $\Pi_jv_j$ in summed form. Other players' alarms use the state floor at the successor. The deviating player's own alarm or first unsupported action uses the action-conditional floor at the preceding history and erases its last increment. The same maximal-inequality and telescoping proof applies without using the old loss estimates. The penalty proof and convex dual apply with the maxima of these two affine floor deficits in place of $b(v)$. The comparison price then pairs directly with the actual child payoff. This is a separate sufficient floor test; near optimality of the old parent alone does not guarantee its uniform floors.

**A usable choice when the upgrade follows the old payoff.** At the untilted terminal line write $c_j(Z)$ for the old terminal payoff. Since there $B_j(Z)=c_j(Z)$ and $A=0$, the vanishing regular-price bound proves $\|\Pi_jc_j\|_2=o(1)$. Thus an actual live upgrade whose bonus $v_j(Z)-c_j(Z)$ is close in honest $L^2$ to $\alpha_j c_j(Z)+\beta_j$, for bounded coefficients, has vanishing comparison error, while its floor is automatic. The same holds if the bounded affine expression is replaced by a bounded-predictable martingale transform of the old $U_j$, plus any terminal variable orthogonal to $\mathcal H_j$. Indeed, applying a bounded predictable coefficient to each old martingale difference multiplies the projected squared sum by at most the squared bound. In either case an actual tuple with a fixed timeout saving gives progress. The test uses only the honest law for this fit. Unsupported deviations are controlled by the minmax flag and the old Bellman ceiling.

**A finite necessary test on terminal types.** At the untilted terminal line let $e$ record the physical state and whether it is an absorber or a live cutoff. Pass to any honest limiting law $p_e$ on these finitely many types. Let $c_j(e)$ be the old terminal payoff. Average the martingale price vector conditionally on type, $\widehat M(e)=\mathbb E_\nu[M(Z)\mid e]$. The function $\ell_y$ is concave in its argument, as the minimum of affine functions. Jensen therefore preserves the integrated gap bound after this compression. The endpoints satisfy the limiting moments
$$
           \sum_e p_e\widehat M_j(e)=0,\qquad
           \sum_e p_e c_j(e)\widehat M_j(e)=0 .
$$
For the second use bounded price energy and $\|\Pi_j c_j\|_2=o(1)$. The conditional Gram matrix is dominated in positive-semidefinite order by $\operatorname{diag}(\|M_j\|_2^2)$, since conditional expectation is an $L^2$ contraction and the distinct price martingales are orthogonal. The finite limit at fixed $\gamma$ follows by compactness at every type with positive $p_e$. Types whose probabilities vanish contribute vanishing expectations by Cauchy–Schwarz and the fixed bound $K(\gamma)$. Thus for each fixed $\gamma>0$ there are finite terminal-type prices satisfying these two moment equations and the menu-gap inequality in the limit. The compressed price need not belong to the own-action martingale space.

This finite test has a direct primal interpretation. Seek actual state-indexed contracts $(v(e),r(e))$ for which, on the support of $p$,
$$
            v_j(e)-c_j(e)=\alpha_jc_j(e)+\beta_j \quad\text{for each }j.
$$
Use true immutable contracts on absorbers. If their mean timeout is strictly smaller than $q_*$, the affine fit above supplies a fixed improvement. Types of vanishing mass may use immediate cutoff since their $L^2$ error vanishes. If the actual menus are compact convex, the minimum mean timeout in this finite test equals
$$
 \sup_{\substack{\lambda:\ \sum_e p_e\lambda_j(e)=0\\
                        \sum_e p_e c_j(e)\lambda_j(e)=0\ {\rm for\ all}\ j}}
  \sum_e p_e\min_{(v,r)\in\mathcal M_e}\{r+\lambda(e)\cdot(v-c(e))\}.
$$
To prove equality, first put a ball constraint on the dual vector in weighted $L^2(p)$. Minimax then gives the primal objective plus that ball radius times the distance of the bonus from the product of the affine spans. Send the radius to infinity and use compactness; immediate cutoff is feasible, and any bounded minimizing sequence has distance tending to zero. The formula is exact for this finite state-indexed affine proposal. A relaxed solution for nonconvex menus can use the rounding criterion below if its hypotheses hold. If a coordinate has two distinct immutable absorber payoffs on the honest support, the affine identity at those two points forces both coefficients to vanish in that coordinate, so live upgrades must match its old minmax payoff. This identifies a concrete restriction of the state-indexed test with heterogeneous absorption.

## Rounding relaxed contracts at diffuse public histories

A separate conditional way to use convexified menus applies to the untilted terminal line, where every actual contract respects the safety floor. Suppose a tuple of relaxed contracts drawn from the convex hull of each actual menu has a fixed timeout saving and small comparison norm. Represent each relaxed contract as the mean of finitely many actual contracts at its state. For the proof, independently sample one of those actual contracts for each leaf **offline**. A successful deterministic assignment, fixed before play, is the resulting policy.

Write $e_z=\mathbf1_{\{Z=z\}}/\sqrt{p(z)}$, an orthonormal terminal coordinate, and let
$$
  \ell_j^{\rm proj}(z)=\|\Pi_j e_z\|_2^2
     =\sum_{h\prec z}\frac{p(z)}{p(h)}
                    \left(\frac1{\nu_j(a_j(h,z)\mid h)}-1\right).
$$
The equality follows by conditioning on each own action and summing the orthogonal increment squares. These numbers measure how much of one terminal atom is controlled by the current-action comparisons. For the independent rounding, the expected squared change of the payoff projection is at most a constant times $\sum_z p(z)\ell_j^{\rm proj}(z)$, because centered errors at distinct leaves have zero covariance. The variance of the honest timeout change is at most $\sum_zp(z)^2$. Thus if the weighted projection sums and maximal atom tend to zero, there is a deterministic actual assignment with vanishing comparison error and the same limiting timeout. The floor remains valid, since all actual choices at a live cutoff pay at least minmax. A convexified certificate for arbitrary other stopping lines needs a corresponding floor argument.

Maximal atom size alone is insufficient. One may generate arbitrarily many rare public histories and have one player choose the last fair binary branch at each. Each leaf's last-action contribution to its projection factor is $1/2$, regardless of the small probability of the preceding history. An exact menu example below makes the difference consequential for every deterministic assignment.

## Exact limits of projecting away history

**A state-only action comparison misses a signed history price.** Adapt the [immutable-branch example](successor-payoff-compensation.md#exact-tests-using-actual-successor-menus). Before the mode player makes the sole consequential action $a\in\{0,1\}$, a different indifferent player emits a fair public bit $b$ while play stays in the same physical state. Set $H$ if $a=b$ and $L$ otherwise. The mode player honestly mixes fairly for either bit. In $L$ the dispatcher absorbs at $3/4$. In $H$ run the old sign walk and then enter $y$ with probability $p$, else absorb paying 1. At $y$ every actual child satisfies $v=(3/4)(1-r)$. Use the old fair walk with $p=1/2$ and child timeout $1/3$, so both modes tie and old timeout is $1/12$.

Give $H$ the diffuse sign bias with $p=p_n\to1/3$ and provisionally keep the old children. Honest timeout tends to $1/18$. Every mode action ignoring $b$ still sees a fair $H,L$ split. The supported behavioral deviation choosing $a=b$ instead gains $1/24$. The comparison price on $(b,a)$ can have checkerboard signs, positive on $a=b$ and negative otherwise. It annihilates each bit marginal and raw-action marginal, but its pushforward to terminal physical states need not vanish.

To allow arbitrary actual children indexed by the histories reaching $y$, let $Q_b$ be the conditional $H$-timeout contribution including the $y$-entry probability $p$. The mode payoff conditional on $H,b$ is $V_b=1-p/4-3Q_b/4$. The honest timeout is $(Q_0+Q_1)/4$, and the mode player's regret is $(|V_0-3/4|+|V_1-3/4|)/4$. Hence
$$
              \left|q-\frac{1-p}{6}\right|
                           \le\frac43\operatorname{Regret}_{\rm mode}.
$$
Thus arbitrary public tags at $y$ still force timeout toward $1/9$ if regret vanishes with this parent. The example is solved by immediate absorption and tests the restricted comparison rule, while leaving the reduced minimum open.

**Tiny history probabilities do not realize a convex hull.** Use a live child state $y$ where two players choose $A,B$ and the resulting profile always absorbs. Their common payoff is 0 at $AA$, 2 at $BB$, and $-2$ off diagonal. The third player is passive and always paid zero. The pure equilibria pay 0 and 2; the unique fully mixed equilibrium uses probability $1/3$ of $B$ and pays $-2/3$. These exhaust the Nash equilibria, by the two best-response thresholds. The upper minmax is $-2/3$ for the two active players, by minimizing the maximum of $-2p$ and $-2+4p$. From $y$ a finite prefix can cut immediately or take exactly one stage before absorption. Hence its actual menu consists of these three payoff points at timeout zero and the minmax payoff at timeout one. A payoff of 1 is in the convex hull at timeout zero, and is separated by distance at least 1 from every actual payoff to either active player.

At an earlier live state the third, indifferent player has two stay actions and a separate dispatch action. The stay actions leave the state unchanged for every profile and emit a public bit. Use them to emit $n$ fair bits. At the final prescribed dispatch move the first player chooses fairly between entry to $y$ and a true absorber paying that player 1. The transition uses that player's choice and ignores the rival's action. Every terminal history of the parent now has probability $2^{-n-1}$. At each fixed bit history the chooser's comparison has gap at least 1 for every actual child at $y$, so a behavioral deviation earns at least $1/2$ over the fair parent. The relaxed payoff of 1 instead gives an exact tie and zero timeout. Even with arbitrary finite near-equilibrium descendants, vanishing global regret would force vanishing average conditional child regret, by following the parent and best responding at each reached child. Compactness of the one-stage menu then gives the same gap bound in the limit. The final own choice contributes leverage $1/2$ at every leaf. Arbitrarily fine chance histories do not implement this relaxed solution. The full game has a pure equilibrium by selecting entry and the $BB$ child.

Moving an indifferent player's bit to *after* the routing action changes the conclusion. In a variant, the entry choice first goes to an intermediate live state where the indifferent player emits one fair public bit, independent of both active players' actions, then play enters $y$. Choose the actual $AA$ child after bit 0 and the $BB$ child after bit 1. The original chooser's two routing choices now genuinely tie at 1, and every branch has timeout zero. Deviations by either active player at $y$ are bounded by the chosen pure equilibrium, and the bit sender has constant payoff zero. This realizes the aggregate convexified payoff in the parent using only actual children and the game's own moves. It also shows why the relevant condition concerns when each player can affect the public lottery.

**Even bounded martingale prices can satisfy every moment and menu test.** Use one live state with zero live rewards, an indifferent dispatcher and a mode player. The dispatcher can wait, absorb paying the mode player 1, or absorb paying that player 2. First the mode player mixes $H,L$ fairly while the dispatcher waits. Undeviating $H$ mixes the payoff-2 absorption with an immediate live cutoff, equally. Undeviating $L$ pays 1 surely. The true minmax is zero, both modes pay 1, original regret is zero, and original timeout is $1/4$. Every actual child obeys $v\ge1-r$. The mode player's single centered action innovation $M=+1$ on $H$ and $-1$ on $L$ gives $\mathbb E M=0$ and $\mathbb E[M c]=0$. At every live cutoff $M=+1$, so the real menu price $\min(r+Mv)$ is exactly 1 and the integrated menu gap is zero. All other prices vanish. Every actual child that reduces the $H$ cutoff increases the payoff of $H$ and breaks the supported mode tie. Immediate payoff-1 absorption solves the game, so this witness does not have a genuine positive minimum. It shows why the moment and menu tests alone cannot exclude the binding regular prices.

## Remaining obligation

A genuine minimum now forces a quantitative defect for a specified family of actual cheap successors. For convex actual menus it also yields bounded own-action martingale prices at fixed progress, with a separate bounded-mass floor term. The regular prices can be large on the distinguished terminal branches even though their means and their pairings with old payoffs vanish. Neither small terminal atoms nor closure under physical state routing controls the last own comparison at each public history. The next step is to constrain the regular prices and floor charges at the cheaper-state stopping line, or to produce an actual menu assignment with small payoff projection there. The deterministic rounding result identifies one sufficient condition for using a convexified assignment. No proof that reduced minimality guarantees that condition or such an assignment is known in this record.

## Verification and replay

Two reviewers independently checked the price representation, bounded penalty argument, finite terminal-type comparison, deterministic rounding, safety floors, and exact examples. The [Lean file](HistoryPayoffPrices.lean) verifies the finite price centering identity, the fixed saving at a cheaper-state line, the binary tag regret bound, and the final fair-action leverage calculation. The stochastic identities, finite duality, and implementations are paper proofs. All four Lean declarations depend transitively on propext, Classical.choice, and Quot.sound. [Replay record](history_payoff_prices_replay.jsonl)

Run the command below from this directory. It replays with Lean 4.33.1 and prebuilt mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. Limits are one worker, 55 CPU seconds, 75 wall seconds, and 2,200 MB Lean memory.

```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source HistoryPayoffPrices.lean --log history_payoff_prices_replay.jsonl
```

The [floor-envelope follow-up](cheaper-state-floor-envelope.md) replaces the pointwise floor penalty by a stopping premium, bounds the dual floor density, and gives exact tests for the remaining conditional floor obstruction.
