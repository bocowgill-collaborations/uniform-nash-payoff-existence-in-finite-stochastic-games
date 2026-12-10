# Actions that move the continuation bonus at a timeout minimum

Use the finite minmax-cutoff tests, actual menus $\mathcal M_y$, and genuine minima $q_y$ of the [proof tree](proof-tree.md). At an interior maximal minimum $0<q_*<1$, replacing a live cutoff by the state's selected actual child gives a fixed nominal saving. The [score monitor](monitored-menu-replacement.md) realizes the saving if all projected score second moments vanish. The present question is what a minimizing prefix must look like when those second moments stay positive, and whether one can reweight its tied actions.

## Sampling actions by their squared scores

Consider finite prefixes from $s$ with maximal regret $\epsilon_n\to0$ and honest timeout tending to $q_s$. Write $U_{n,j}(h)$ and $B_{n,j}(h)$ for the original honest payoff and exact best-response ceiling at history $h$. Put $G_j=B_j-U_j$ and $L_j(h,a_j)=B_j(h)-\mathbb E[B_j(H')\mid h,a_j]\ge0$. Subscripts $n$ are suppressed in identities on a single tree. Use a bounded nonnegative proposed terminal bonus for player $i$, with honest conditional expectation $Z_i(h)\in[0,M]$ and projected score
$$
      s_i(h,b)=\mathbb E[Z_i(H')\mid h,b]-Z_i(h).
$$
For the selected replacements at all cutoffs let $d_i(y)=w_i(y)-m_i(y)$; then $Z_i(h)=\sum_y d_i(y)T_y(h)$, where $T_y(h)$ is the conditional old timeout mass at $y$. In particular, this score is a projection of the full timeout law even when its total mass has no corresponding jump.

Assume along a subsequence $J_i=\mathbb E_\sigma\sum_h s_i(h,A_i)^2\ge\zeta>0$. Define the probability law of a marked $(h,b)$ by weighting its honest occupation mass by $s_i(h,b)^2/J_i$. This law selects mathematical data for the proof. The implemented strategies use independent behavioral draws.

**Finite-potential estimates.** Write $S=\sum_h s_i(h,A_i)^2$. A conditional projection costs at most the corresponding conditional variance of the $Z_i$ increment, by Jensen. The martingale-square identity implies that after every history the conditional expected remaining $S$ is at most $M^2$. In particular $\mathbb E S\le M^2$. Expanding $S^2$, the diagonal sum has expectation at most $M^2\mathbb E S$ since $|s_i|\le M$. In each cross term, condition at the successor following the earlier score and use the remaining-budget bound. This gives $\mathbb E[S^2]\le3M^4$, independently of the prefix length. If $E$ is any event of honest probability $p$, the total squared score charged to stages of paths in $E$ is at most $\sqrt{3}M^2\sqrt p$ in expectation.

Under honest play $G_j$ is a nonnegative supermartingale (subtract the martingale $U_j$ from the Bellman supermartingale $B_j$). Consequently $\Pr_\sigma(\max_h G_j(h)>\eta)\le\epsilon_n/\eta$ by stopping at the first crossing. Boundedness and the previous second-moment bound show that both $G_j(h)$ and $\mathbb E[G_j(H')\mid h,b]$ tend to zero in mean under the marked law. For the latter use $s_i(h,b)^2$ measurable conditional on $h,b$ and charge $G_j(H')$ at the actual successor. Also
$$
  \mathbb E_{\rm mark}[L_i(h,b)]
   \le\frac{M^2}{J_i}\,\mathbb E_\sigma\sum_h L_i(h,A_i)
   \le\frac{M^2\epsilon_n}{\zeta},
$$
by exact telescoping against the original terminal payoff.

**Limiting marked node.** Record the actual state and limiting product $x$, the marked action $b$, and the bounded original $U,B,T$ at the current and every possible action-successor label. Transitions have fixed probabilities determined by the state and pure action profile. Pass to a weak subsequential law of these finite-dimensional arrays. For almost every such tuple its successor data at each positive-probability original product branch are actual zero-regret children. This follows because the weighted expected next-history $G_j$ under the original product is at most current $G_j$. The same is true of each branch in the marked $b$ slice with positive probability under the limiting rival product $x_{-i}$, using the conditional estimate for that slice. In both cases each positive branch has equal limiting $B,U$ and its summary belongs to the closed actual menu of its successor. In particular this works when $x_i(b)=0$ in the limit. The marked action remains exactly tied for player $i$ by the bound on $L_i(h,b)$.

The limiting node's original pair $(u,r)$ also **minimizes actual timeout at its own payoff**. To show this, for fixed $a>0$ let $K_a$ be the compact subset of actual triples $(y,u,r)$ admitting a child $(u,r')\in\mathcal M_y$ with $r'\le r-a$. If the marked limiting law assigns $K_a$ positive mass, cover it by finitely many open neighborhoods of radius $\eta$ based at points of $K_a$, with one matching actual child chosen per neighborhood. Along large $n$, the total expected squared score at nodes in the union is bounded below, by the lower weak-limit bound for open sets and $J_i\ge\zeta$. The event of encountering the union has honest probability bounded below independently of $\eta$, by the $S^2$ estimate. At the first such public history replace the suffix by the associated child, realized to error at most $\eta$. At all matching histories, including off-path histories, the replacement alters honest continuation payoff by at most $2\eta$ and raises any best-response ceiling by at most $2\eta$, since the old ceiling dominates its honest value. Conditioning on the first matching history gives the same root bounds against any unilateral behavioral deviation. On the honest event the timeout saving is at least $a-2\eta$. Diagonalize over $\eta\downarrow0$, contradicting $q_s$. Apply this to positive rational $a$. This step uses genuine minimality at the root.

## Exact test for reweighting a tied action

Fix one limiting marked tuple and keep the other players' product $x_{-i}$ fixed. Let $S_j$ be the support of $x_j$, and put $I_i=S_i\cup\{b\}$. On $I_i\times\prod_{j\ne i}S_j$ use the actual limiting children certified above. On every other action profile stop with successor minmax or its true terminal reward. This is an actual punishment and is no greater than the limiting original best-response ceiling at that successor. For $j\ne i$ and each action $a_j$, define the conditional row vector $K_{j,a_j}(z)$ for $z\in I_i$ as the expected $j$-payoff of these children when $i$ plays $z$ and $j$ plays $a_j$, averaging over the remaining players and nature. Denote by $R_i(z)$ the honest conditional original timeout on the same $i$-slice when all other players use $x_{-i}$. Every action in $I_i$ pays player $i$ exactly $u_i$. Every other own action with the flag pays at most $u_i$, independently of the choice of mix $p$ over $I_i$. At the original $x$ the other players' supported actions give $u_j$; their unsupported actions give at most $u_j$ by the old Bellman bound.

The following finite linear program has no strict improvement at a genuine payoff-fiber minimum:
$$
\begin{array}{ll}
 \text{minimize}_{p\in\Delta(I_i)} & \langle R_i,p\rangle,\\
 \text{subject to}& \langle K_{j,a_j},p\rangle=u_j
                  \quad (j\ne i,\ a_j\in S_j),\\
 & \langle K_{j,a_j},p\rangle\le u_j
                  \quad (j\ne i,\ a_j\notin S_j).
\end{array}
$$
Indeed any feasible $p$ pastes a new actual child protocol at the same state. All reported values can be approximated by finitely many true children uniformly, followed by the chosen product. Backward conditioning gives vanishing entire-tree regret, since all original supported payoffs and the new ceilings meet $u$. Hence strict improvement violates the genuine payoff-fiber statement. This is sufficient for a **fixed** reduction at the original root if a positive-mass set of matched suffix summaries admits such an improvement bounded away from zero, by the first-hit graft above.

There is also a sharper version at any tuple with $r=q_y$. There one needs to preserve only comparisons between actions, since an actual pair at the same state with smaller timeout and any payoff would contradict the state minimum. Choose one anchor $a^0_j\in S_j$. Replace $K_{j,a_j}$ by $K_{j,a_j}-K_{j,a^0_j}$ and the right sides by zero. This program needs no fixed rival payoff levels. If $r>q_y$, the same program still cannot reach an objective strictly below $q_y$.

For example, at a state-minimal tuple where every rival is pure and all its unsupported comparisons are strict, the sharper program has no binding strategic constraints besides probability. Hence every action of $i$ in its positive support has the same conditional timeout and the marked action's conditional timeout is at least this value. A tied marked action that strictly lowers timeout gives a genuine improvement whenever its addition leaves these comparisons feasible. In the one-live-state model with a fixed terminal bonus, the bonus jump is simply the conditional timeout jump multiplied by the bonus. With heterogeneous timeout states, a jump in the bonus need not improve the total timeout.

An equivalent necessary comparison is local. Let $N$ consist of the mass row and supported equality rows, $A$ of the tight unsupported-action rows. A direction $d$ is feasible for small positive movement precisely when $Nd=0$, $Ad\le0$, and $d_z\ge0$ at coordinates with $x_i(z)=0$. Inactive finite cap inequalities stay feasible for sufficiently small movement. Thus $\langle R_i,d\rangle\ge0$ on this cone, or equivalently, by finite-dimensional linear inequality duality,
$$
    R_i=N^\top\lambda-A^\top\mu
          +\sum_{z:x_i(z)=0}\nu_z e_z,\qquad \mu,\nu\ge0.
$$
For directions confined to the old support the last term vanishes. This is the precise limit of an attempt to use the jumping player's tie alone. Opponents' action comparisons can still price a timeout-changing direction.

## A fixed improvement from suppressing costly tied actions

There is a finite-prefix criterion that does not require any one of the marked actions to have a probability bounded away from zero at its own history. Take the old conditional total timeout $R(h)$. Before the first marked action, select at each public history a subset $F(h)$ of player $i$'s supported actions, of original probability $f(h)$. Every member $b$ of the subset must have $\mathbb E[R(H')\mid h,b]\ge R(h)+\kappa$ for a fixed $\kappa>0$. Replace its total probability by $f(h)/2$, keeping the conditional distribution within the subset and proportionally reallocating probability to its complement. The complement has positive original mass when $f(h)>0$ because the old score is centered. Resume the entire original protocol after the first marked action. The following conditions concern every pre-mark history, including histories reachable only by unilateral deviation. One may leave any untested history unchanged by taking $F=\varnothing$.

* The new honest conditional expectation of every original $U_j(H')$ is at least $U_j(h)-\eta f(h)$.
* For each $j\ne i$ and every own action $a_j$, the new conditional expectation of the original $B_j(H')$ is at most $B_j(h)+\eta f(h)$.

The quantities are taken from the old actual tree, including its actual suffix payoffs. Exact row invariance gives these conditions with $\eta=0$. Approximate row invariance suffices at the scale of the marked-action probability.

Against any deviator $j\ne i$, as well as under honest play, the conditional probability of the first marked action at a pre-mark history is $f(h)/2$. Independence makes this statement valid conditional on $j$'s chosen action. Hence the expected sum of $f(h)$ before the first mark is at most two. With no change after that mark, telescoping gives honest payoff at least $U_j(\mathrm{root})-2\eta$ and the new deviation ceiling at most $B_j(\mathrm{root})+2\eta$. The latter bound also holds for $j=i$, whose rivals' full policies are completely unchanged and whose exact deviation ceiling is therefore unchanged.

For discount-free timeout accounting, the conditional drift of $R$ at a modified node is
$$
      -\frac{f(h)}{2(1-f(h))}\left(\mathbb E[R(H')\mid h,A_i\in F(h)]-R(h)\right)
             \le-\frac{\kappa f(h)}2 .
$$
Before the first mark every occurrence of an $i$-action in the complement has weakly higher probability in the modified profile. The new honest probability of every pre-mark history is therefore at least its old probability. Summing the drift and using the old expected sum of the original hazards gives the fixed bound
$$
      q_{\rm new}\le q_{\rm old}
                    -\frac{\kappa}{2}\Pr_{\rm old}(\text{a marked action occurs}) .
$$
Consequently any family with vanishing original regret, $\eta\to0$, and a probability of a mark bounded below gives a fixed reduction in actual finite trees. At a genuine minimum such a family is impossible. In a one-live-state game the marked set can be sought among positive jumps of the replacement bonus whenever that bonus is a fixed positive multiple of $R$. The missing implication is that near-ties at the marked actions give cross-player comparisons at the required scale. The local linear program identifies exactly the extra constraints even when the limiting marked action is actually tied.

**A realizable rare-action test.** In a one-live-state zero-flow game let row actions be $+, -, 0$; let column $W$ stay, $A$ absorb at $(0,0)$, and $G$ absorb at $(1,0)$, independently of row. The actual minmax is zero. For $N=\lceil 2/t\rceil$ trials, while column uses $W$, row independently plays $+$ and $-$ each with probability $t$. End at immediate cutoff on $+$; on $-$ have column play $A$ next; otherwise continue, using minmax at the ordinary deadline. Both original regrets are zero and replacing a live cutoff by $G$ is available as an actual child. With $n$ trials left the old timeout is $(1+(1-2t)^n)/2$. Mark $+$ in the first $\lfloor1/t\rfloor$ trials. For small $t$ its upward timeout jump exceeds $1/3$; the original mark probability tends to $(1-e^{-2})/2$. The payoff row conditions hold exactly, since column always earns zero and the original row ceiling against its unchanged rival is zero at every reached history. Halving the rare $+$ mass in this period gives a fixed improvement of at least $(1-e^{-2})/12-o(1)$ at zero regret. The true minimum is zero by immediate $A$, so this supplies a test of the finite rare-action mechanism.

### Rare-action variant using honest cross-payoff changes

When $\sup_h f(h)\to0$, the same suppression can use an honest average condition instead of pointwise conditions on deviating paths. Define $C_j(h,a_j)$ for $j\ne i$ to be the change due to suppression in the conditional expectation of the old $B_j(H')$ after $a_j$, and put $C_i=0$. Suppose along the original honest trials
$$
             \sum_{j\ne i}\mathbb E_{\rm old}
                         \sum_{h\ {\rm before\ first\ mark}} |C_j(h,A_j)|\ \longrightarrow\ 0 .
$$
No new $U$-row condition is needed. Cap the cumulative original pre-mark hazard $\sum f(h)$ at a fixed $K$, after which follow the original protocol. The original probability of reaching the cap before a mark is at most $1/K$, since the sum of the expected pre-mark hazards equals the hit probability. Take $K$ large compared with the hypothesized lower bound on that probability. The original mark probability before the cap remains bounded below, so the displayed fixed timeout saving still holds with that event. The new-to-original honest path likelihood ratio is bounded by $\exp(K+1)$ for all sufficiently small $\sup f$: each non-mark factor is $1+f/(2(1-f))\le\exp(f)$ when $f\le1/2$, and the first mark factor is $1/2$. At most one $f$ overshoots the cap.

This bound transports the original vanishing expected sum of $L_j(h,A_j)$ and the assumed vanishing sum of $|C_j(h,A_j)|$ to modified honest play. The expected drift of the old $B_j$ conditional on the player's current action is exactly $C_j-L_j$. Its old terminal values are the actual payoffs. Thus the modified unmonitored honest payoff tends to the old root ceiling. To control deviations, publicly sum $(C_j)^+$ for each $j$ and cut at actual successor minmax after the first threshold crossing. The bounded payoff range and $|C_j|=O(f)$ uniformly give overshoot $o(1)$ even on unused actions. For any unilateral deviation, the old Bellman conditional bound is at most $B_j+C_j$, and the new cut payoff is at most the old ceiling pointwise at the successor. Hence the deviating payoff is bounded by the old root ceiling plus the threshold and overshoot. The threshold goes to zero slowly enough that the honest alarm probability tends to zero by the transported $|C_j|$ estimate. This keeps the fixed timeout reduction and gives vanishing regret.

For interpreting the honest condition, each $C_j(h,a_j)$ equals $f(h)/2$ times the difference between the complement and marked mean conditional payoffs $B_j$, with the rivals of $i,j$ averaged out. It is thus enough that the limiting marked actual slices match the other players' corresponding conditional payoff rows, on their honest action supports, under the original occupation weighted by the marked-action probabilities. For raw positive jumps of size at least $\kappa$, this weighting is comparable to weighting by squared raw timeout projections restricted to those jumps. An exact tie for player $i$ enforces none of these other-player row matches. The scalar root example below has a nonzero discrepancy.

## Exact failure at a genuine state minimum in an unreduced game

There are three live states $s,y,x$ and terminal states for the listed rewards. At $x$ all actions are trivial, play stays and pays $(1,0)$ forever, so its ordinary minmax is $(1,0)$ and its finite-prefix menu has only timeout 1. At $y$ both players have $C,A$. Only $AA$ absorbs, at $(1/2,0)$; every other pair stays with live reward zero. Thus $m(y)=(0,0)$, and every finite honest suffix with first-coordinate value $v$ has timeout $1-2v$, $0\le v\le1/2$. Immediate $AA$ is an exact equilibrium. At the root $s$, use the following transition and reward table, with zero live reward there.

| | Column $C$ | Column $Q$ | Column $D$ |
|---|---|---|---|
| Row $C$ | live $y$ | absorbs $(1,-1)$ | absorbs $(0,-2)$ |
| Row $Q$ | live $x$ with probability $7/8$, else absorbs $(1,0)$ | absorbs $(0,1/4)$ | absorbs $(0,-2)$ |

The minmax at $s$ is $(0,0)$. Column $D$ caps row at zero and row's payoffs are nonnegative. Row $C$ caps column at zero, and column $C$ guarantees zero. In the one-stage continuation matrix with value $(v,0)$ at $y$, $D$ is strictly dominated by $C$. Strict opposing best responses at each pure $C,Q$ corner imply that the unique Nash equilibrium is fully mixed. Writing $p$ for row's $Q$ and $z$ for column's $C$ probabilities, column's tie is $0=-1+(5/4)p$, so $p=4/5$; row's tie is $z=zv+(1-z)$, so $z=1/(2-v)$.

These are the only limits of arbitrary finite vanishing-root-regret prefixes that take a stage at $s$. To see this, put the actual original best-response ceiling $B_1(y)\in[0,1/2]$ in the row continuation cell and $B_2(y)=0$ in the column cell. Root regret bounds the conditional one-stage Bellman loss of each player, since its honest suffix payoffs are at most those ceilings. Compactness therefore forces the limiting first product to be a Nash equilibrium in the corresponding matrix, with $p=4/5$ and $z\in[1/2,2/3]$. In particular $CC$ has positive limiting mass. Root regret then also forces $B_1(y)-U_1(y)\to0$ along that subsequence. Thus one can substitute the limiting honest $v$ and use the exact timeout identity at $y$. An immediate cutoff at $s$ has timeout 1. The attainable limiting timeout for any such sequence satisfies
$$
             q(v)=\frac{(1/5)(1-2v)+(4/5)(7/8)}{2-v},
             \qquad q(v)-\frac9{20}=\frac{v}{20(2-v)} .
$$
The minimum $q_s=9/20$ is achieved by using $v=0$, with selected payoff $(1/2,0)$.

At this genuine minimum, row's supported $Q$ is exactly tied and reduces its conditional old timeout from $1/2$ under $C$ to $7/16$ under $Q$. Its conditional bonus from replacing $y$ by the actual selected zero-timeout child falls from $1/4$ to zero. Fixing row at $Q$ would nominally save $1/80$ timeout, but column can gain $1/8$ by using $Q$ over its old mix. The payoff is fixed on these branches, so no adjustment of a successor promise can remove that gain. The all-cutoff bonus scores for row are $1/5$ on $C$ and $-1/20$ on $Q$, giving total $J_1=1/100$. A vanishing score threshold cuts every $C$ history and loses all planned $CC$ upgrades. Even jointly re-equilibrating after any positive $y$-upgrade strictly increases timeout; the selected upgrade gives $q(1/2)=7/15>9/20$. The obstruction is also exact in the local dual test. On row $C,Q$, column's $C$-minus-$Q$ payoff difference is $g=(1,-1/4)$ and the timeout row is $(1/2,7/16)=(9/20)\mathbf 1+g/20$. Preserving column's tie fixes the timeout. The full-game reduction removes $x$, which is already uniformly solved and has finite-prefix minimum 1 before reduction. This example therefore tests genuine state minimality, actual successor bonuses and exact near-ties, while leaving open the reduced maximal-interior case.

## Positive variance can accumulate from arbitrarily small actions

There is a single live state with zero flow, row actions $+,-$, and column actions $W,A,G$. Column $W$ stays, $A$ absorbs at $(0,0)$, and $G$ at $(1,0)$, independently of row. The minmax is zero and $G$ is an exact actual child with timeout zero. Implement the following old prefix with no external lottery. Start a public symmetric walk at $k=n/2$ on $\{0,\ldots,n\}$ for even $n$. While walking, row plays fair signs and column uses $W$. Stop walking at either boundary or at $n^3$ moves, whichever comes first. At the final position $k$, column independently chooses $W$ with probability $k/n$ and $A$ otherwise, with an immediate minmax cutoff after $W$. Its own payoff is identically zero, and row cannot induce $G$, so both original regrets are zero. The old timeout probability is exactly $1/2$ by bounded martingale sampling.

Replacing the cutoff by the actual $G$ child gives row bonus $Z=k/n$ while walking, since the final dispatch has conditional timeout $k/n$. Its action scores in the walk are exactly $\pm1/n$; at dispatch row has score zero. Column's bonus is identically zero. The first-boundary hitting time $\tau$ has mean $n^2/4$ by the martingale for $k(n-k)$, first stopping at a bounded cap and then taking the cap to infinity. Thus $\Pr(\tau>n^3)\le1/(4n)$. For $T=\min(\tau,n^3)$, bounded telescoping gives $J_1=\mathbb E T/n^2=1/4-\mathbb E[k_T(n-k_T)]/n^2\to1/4$. All individual projections tend uniformly to zero. Immediate $A$ or $G$ solves the fixture, so its old positive-timeout key is nonminimal. This rules out an inference of macroscopic jumps from positive total variance and exact ties alone.

## Remaining step

The weighted extraction recovers usable actual children even from rare actions and reduces a one-player reweighting to an exact finite test at a genuine minimum. The genuine-state example rules out a generic purification or re-equilibration argument based on the actor's tie. In the reduced interior branch it still remains to derive a constraint from the common minimum and closed component that loosens the opponents' binding comparisons, or to turn their dual multipliers into a joint construction. The diffuse example leaves a second concrete obligation: a positive projected second moment need not localize to an order-one change in one action, so such a construction must handle cumulative small changes or establish an additional concentration property from reduced minimality.

## Independent verification and replay

Independent reviewers reconstructed the squared-score extraction, rare marked slices, genuine-fiber graft, the finite reweighting test, and the capped suppression proof. Both negative fixtures were checked directly. The [Lean file](BonusJumpActions.lean) checks sufficiency of a finite signed dual certificate, the one-step suppression inequality, and three exact algebraic identities for the unreduced witness. The stochastic estimates, extraction, strategy implementation, and existence of dual multipliers are paper arguments. All five Lean declarations depend transitively on propext, Classical.choice, and Quot.sound.

Replay from this directory with the command below. It uses Lean 4.33.1, the prebuilt mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474, one worker, and limits of 55 CPU seconds, 75 wall seconds, and 2,200 MB. The final record has zero exit status, an exact source fingerprint, and no sorryAx. [Replay log](bonus_jump_actions_replay.jsonl)

```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source BonusJumpActions.lean --log bonus_jump_actions_replay.jsonl
```

The [diffuse follow-up](diffuse-payoff-tilt.md) gives a capped joint tilt for accumulated small changes, a genuine-minimum restriction for all endpoint laws, and full stopping-line rigidity before appreciable departure exposure.
