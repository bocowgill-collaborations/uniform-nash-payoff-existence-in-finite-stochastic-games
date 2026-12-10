# Paying for accumulated rival payoff changes with actual successors

Use the [reduced interior branch](proof-tree.md) and the finite minmax-cutoff tests. At a selected state $s$ in $D$, a genuine minimum $(w^*,q_*)$ has $0<q_*<1$. In the preceding [diffuse tilt](diffuse-payoff-tilt.md), small independent changes in action laws can yield a fixed aggregate timeout decrease. The comparison scores for rival actions have vanishing honest squared variation, but their predictable common payoff changes can accumulate. Here the parent stops at a public line, which may include histories after leaving $D$, and must pay for its accumulated changes through actual successor continuations.

## A compensation criterion on a public stopping line

For each old finite tree fix a public stopping line $\mathcal L$, including any earlier terminal outcomes. On the parent before the line, let $B_j(h)$ be the original exact best-response ceiling and $U_j(h)$ the honest payoff of the original full subtree. At a live line-history $z$, write $R(z)$ for the old conditional suffix timeout. At an already terminal outcome use its true payoff and timeout zero if absorbing, or the ordinary minmax cutoff value and timeout one if live. A live member of the line can instead start any actual finite child from its successor state. The line and its tags are public. Different histories with the same state can select different actual contracts.

Change the independent prescriptions on the parent to $\nu$, before the line. For player $j$, let $C_j(h,a_j)$ be the change relative to the old prescription in conditional expected $B_j(H')$ after own action $a_j$. Write $\bar C_j(h)=\mathbb E_\nu[C_j(h,A_j)\mid h]$, and define the predictable accumulated change
$$
 A_j(\mathrm{root})=0,\qquad A_j(H')=A_j(h)+\bar C_j(h).
$$
This sum keeps the common payoff change even when the action comparisons are centered. Let $L_j(h,a_j)=B_j(h)-\mathbb E_{\rm old}[B_j(H')\mid h,a_j]\ge0$ be the original one-action Bellman loss. We assume, along the sequence, that
$$
 \sup_{h,a_j}|C_j(h,a_j)|\to0,\qquad
 \mathbb E_\nu\sum_{h<\mathcal L}(C_j(h,A_j)-\bar C_j(h))^2\to0,\qquad
 \mathbb E_\nu\sum_{h<\mathcal L}L_j(h,A_j)\to0.
$$
The bounded-density product tilts in the preceding note satisfy these three hypotheses before any public line. The first two follow from the uniformly small likelihood factors and the old quadratic budget of $B_j$. The last follows by transporting the original nonnegative sum, whose expectation is at most the old root regret. These hypotheses place no smallness condition on $\sum\bar C_j$.

Choose an actual menu pair $(v(z),r(z))$ at each live $z\in\mathcal L$. At true absorbers $v$ is the actual reward and $r=0$. For each tree finitely many genuine children suffice, realized uniformly to error tending to zero in honest value, ceiling and timeout. Define
$$
 F_j(z)=v_j(z)-B_j(z)+A_j(z),\qquad
 M_j(h)=\mathbb E_\nu[F_j(Z)\mid h],\qquad
 X_j(h)=B_j(h)-A_j(h)+M_j(h),
$$
where $Z$ is the reached line-history. These conditional arrays are defined by the prescribed continuation from every history, including off-path histories. At the line $X_j(z)=v_j(z)$. The key residual is
$$
 P_j(h,a_j)=\mathbb E_\nu[M_j(H')\mid h,a_j]-M_j(h).
$$

**Actual compensation theorem.** Suppose for every player the honest sum of squared residuals $\mathbb E_\nu\sum_{h<\mathcal L} P_j(h,A_j)^2$ tends to zero. At all live parent histories that can be used for alarms require $X_j(h)\ge m_j(y(h))-o(1)$ uniformly, and impose either of the following safeguards on the final score step.

* The positive score increments $S_j=C_j-\bar C_j+P_j$ are uniformly $o(1)$ on all own actions, including unused actions.
* The stronger reference bound $X_j(h)\ge B_j(h)-o(1)$ holds uniformly at pre-line histories, so a crossing caused by the deviating player's own action can discard its last score increment.

Then the choice of actual children yields vanishing root regret and honest timeout $\mathbb E_\nu[r(Z)]+o(1)$. In particular a fixed decrease in this aggregate below $q_*$ contradicts a genuine minimum. The root payoff can move by a fixed constant.

To prove the theorem, use the exact conditional comparison
$$
  \mathbb E_\nu[X_j(H')\mid h,a_j]-X_j(h)
                    =-L_j(h,a_j)+S_j(h,a_j).
$$
It follows since the increment of $A_j$ is known before the current action and $M_j$ is a martingale under $\nu$. The honest score increments have conditional mean zero and their total expected squares vanish. Honest payoff at the line equals $X_j(\mathrm{root})-\mathbb E_\nu\sum L_j$. Publicly accumulate the signed scores and, on the first positive crossing of a threshold tending slowly to zero, cut at the actual successor minmax or its true absorbing reward. The honest alarm probability tends to zero by the maximal inequality. The uniform floor controls any intervening cut, since it increases $X_j$ by at most $o(1)$, once. The actual child approximation also costs only once.

For a deviation of player $j$, condition at each step on the history and chosen action. The tilted rival actions remain independently prescribed, so the displayed comparison bounds the drift even off path. Under the first safeguard the total charged score is at most the threshold plus $o(1)$, even when another player triggers the alarm. Under the second, a crossing caused by $j$ is determined by the history and her current action. The cut then has conditional expected payoff at most $\mathbb E_\nu[B_j(H')\mid h,a_j]\le B_j(h)+C_j(h,a_j)\le X_j(h)+o(1)$. Charge zero on that step. If a different player alarms first, the usual floor and $j$'s own uncrossed score apply. Iterated conditional expectation controls arbitrary unilateral behavioral deviations. Coupling up to the first alarm controls the honest payoff and timeout. This proves the criterion.

An exact way to meet it is to make $F_j$ constant on the line, by paying $B_j(z)+a_j-A_j(z)$ through actual children. Here the corrections can have either sign, subject to the reference floor. Constancy may be replaced by an actual contingent $F_j$ whose conditional expectation has zero own-action projections. Immutable absorber rewards often preclude literal constancy. The projection condition handles some such cases, while the reference floor and the aggregate timeout test remain substantive.

**Integrated coverage for literal compensation.** The constant case also works with children whose values and ceilings are uniformly at most $B(z)+a-A(z)+o(1)$, provided the honest expected shortfall from this reference tends to zero. Use $X=B+a-A$ directly and the centered scores $C-\bar C$; the proof uses only this upper bound for deviations and the honest one-sided approximation at the reached line. This version permits a minmax fallback on an honest-negligible event.

Suppose the tilted stopped laws of $(y(z),B(z),A(z),R(z))$ converge weakly on a compact domain to $\mu$, and $X=B+a-A$ meets the minmax floor uniformly throughout the parent and line, taking actual rewards as the floor at absorbers. Assume $\mu$-almost every target value $v=B+a-A$ is actually attained at its state, with the singleton reward at any absorber. Define $r_{\min}(y,v)=\min\{r:(v,r)\in\mathcal M_y\}$, with the absorbing convention. The resulting timeout has limit superior at most
$$
                   \int r_{\min}(y,B+a-A)\,d\mu.
$$
For a proof, partition the bounded stopped arrays into finitely many cells of diameter $\eta$ with $\mu$-null boundaries, separately for each state. In each positive-mass live cell choose an actual contract at a point of the full-measure coverage set with timeout at most the essential infimum there plus $\eta$. Apply its finite approximation uniformly in that cell. All such histories, including off-path histories in the cell, have uniform payoff and ceiling error $O(\eta)$. Use minmax in zero-mass cells. Honest mass of those cells tends to zero for fixed partition; their ceilings respect the floor. True absorbers keep their rewards, and their honest mismatch tends to zero by the limiting coverage and boundedness. The minimum on each compact payoff fiber is measurable, since its sublevel sets are projections of compact menu subsets. Convergence of cell masses and diagonalization as $\eta\downarrow0$ give the bound, with the same honest and deviation estimates. This selection needs no menu convexity. In particular the integral must be at least $q_*$ for any such compensation at a reduced genuine minimum.

## An affine timeout price and the role of reducedness

Suppose literal compensation $v(z)=B(z)+a-A(z)$ is available on the line and meets the floor, and the tilted honest law has bounded density relative to the old law. Let $\lambda$ be a common vector of timeout prices. If the actual paired timeout costs satisfy
$$
        r(z)\le R(z)+\lambda\cdot(a-A(z))+\eta(z),
$$
then the compensated timeout minus old timeout is at most
$$
   (\mathbb E_\nu-\mathbb E_{\rm old})[R(Z)-\lambda\cdot U(Z)]
                 +\lambda\cdot a+\mathbb E_\nu\eta(Z)+o(1).
$$
Indeed the telescoped $B$-drift gives $\mathbb E_\nu A(Z)=\mathbb E_\nu B(Z)-B(\mathrm{root})+\mathbb E_\nu\sum L$, while $R$ is the old conditional timeout martingale. The conditional gap $B-U$ at the line has expectation $o(1)$ under both laws by bounded density and the old stopping-line regret bound. Thus the adjusted endpoint statistic is exactly the old timeout minus a multiple of actual old payoffs. A diffuse direction that decreases this statistic by more than the reserve price and menu errors gives fixed progress. For example, a first-order decrease of size $b\theta$ dominates $O(\theta^2)$ total menu and reserve costs for sufficiently small fixed $\theta>0$. The inequality requires actual paired costs, and a convex relaxation of a successor menu cannot supply those pairs by itself.

A genuine reduced interior minimum does exclude one particularly simple global obstruction. Let $\lambda\ge0$ and $M=\max_{\rm live}\lambda\cdot m(y)$. Every live state's selected child has $q_y<1$. At a state attaining $M$, individual rationality and the old endpoint decomposition give
$$
 M\le\lambda\cdot w(y)\le q_y M+(1-q_y)\max_{\rm abs}\lambda\cdot r(f).
$$
Hence at least one true absorber has weighted reward at least $M$. If a *single* inequality $r-\lambda\cdot v\ge\beta$ is valid across all actual menus and absorbers, then $\beta\le -M$. Each immediate live cutoff has $r-\lambda\cdot v=1-\lambda\cdot m(y)\ge\beta+1$, and each absorber's contribution is at least $\beta$. Taking the actual endpoint expectation in any menu yields $r-\lambda\cdot v\ge\beta+r$. In particular this inequality cannot be tight at any pair with positive timeout. The conclusion uses both common validity and nonnegative payoff weights. A signed or history-local price can still bind, and an affine upper menu cost for an actual replacement is a separate property.

For a common *signed* $\lambda$, a tight global inequality at a pair with $0<r<1$ still forces exact geometry. Set $L=\max_{\rm live}\lambda\cdot m$ and $T=\max_{\rm abs}\lambda\cdot r(f)$. Since every endpoint contribution is at least $\beta$, equality in its mean requires equality on every used endpoint. Both endpoint types have positive mass. Thus $\beta=1-L=-T$, and $L-T=1$. At a state $y$ attaining $L$, its selected live child has $\lambda\cdot w(y)\le q_yL+(1-q_y)T$. Hence
$$
                     \lambda\cdot(w(y)-m(y))\le -(1-q_y).
$$
A globally binding signed price in the reduced interior branch therefore requires genuine positive payoff surplus on its negative-price coordinates, with weighted magnitude at least $1-q_*$. This does not identify a mechanism to use that surplus in the history-dependent comparison rows.

## Exact dual test for a finite compensation problem

After fixing a finite tilted parent, require exact $P=0$ on its public history and action rows. This is stronger than the vanishing-energy criterion and suffices when the reference floor holds. At such exact neutrality all remaining comparison scores are uniformly small. The operator $P$ is linear in the terminal residuals $F$. Its row for $(j,h,a_j)$ is the difference between the tilted endpoint distributions conditional on the specified action and unconditionally at $h$. Each such row has total mass zero. Its adjoint therefore consists of signed endpoint weights with zero total for each coordinate, with further restrictions from the actual comparison rows. This is where different public histories with the same physical state can carry different prices.

For this finite problem let $p_z$ be the honest tilted probability of each line-history. Include all possible line-histories in the product of menus, also those with $p_z=0$. When these menus are genuinely convex compact, existence of a tuple meeting $P=0$, all live reference floors $X-m\ge0$, and $\sum_z p_zr(z)\le Q$ is equivalent to the absence of coefficients $\Lambda$ on the comparison rows, $\Gamma\ge0$ on the floor rows, and $\mu\ge0$ on cost with
$$
    \min_{\text{product of menus}}
        \left\{\langle\Lambda,P\rangle
          -\langle\Gamma,X-m\rangle+\mu\sum_zp_zr(z)\right\}>\mu Q .
$$
The finite-dimensional affine image of the compact convex product is separated from $\{0\}\times\mathbb R_+^{\rm floors}\times(-\infty,Q]$ if the two are disjoint. The signs come from boundedness of the separating functional on this latter set. Conversely the displayed strict inequality excludes feasibility directly. For example, with floor rows omitted, put $\rho=P^*\Lambda$ for the zero-total endpoint weights. The minimum separates over the actual histories into the sum of
$$
      \min_{(v,r)\in\mathcal M_{y(z)}}
           \{\rho(z)\cdot(v-B(z)+A(z))+\mu p_z r\},
$$
with the terminal singleton used at absorbers. This exhibits the exact tag-specific prices. In a nonconvex menu a strict certificate remains sufficient to exclude feasible compensation, while the separating converse concerns a convex relaxation.

For a minimizing sequence and fixed $b>0$, exact feasible selections with $Q=q_*-b$ cannot occur infinitely often under the diffuse hypotheses of the theorem. When the actual menus are convex, the finite dual certificates therefore occur eventually. This is a genuine-minimum restriction on the specific family of tilted parents and actual menus. It gives neither uniform regularity of these prices nor a reason they should assemble into one common affine payoff comparison.

## Exact tests using actual successor menus

**Public tags can compensate diffuse drift at the same successor.** There are three players, a sign mover, a mode player, and an indifferent dispatcher. The mode player is the only player ever paid, and every live reward is zero. At $s$ the dispatcher may wait $W$, send play to live $y$ with $T$, or absorb and pay 1 with $A$. Actions of the other players serve as public signals. At $y$ the dispatcher can wait, or absorb paying $a=3/4$ with $G$. All minmaxs are zero. The actual menu at $y$ has the exact identity $v=a(1-r)$ for the mode player's payoff and timeout. Every point on this segment is realized by one dispatch with a cutoff if waiting. The same identity holds for arbitrary finite children because all absorption there pays $a$.

The mode player initially chooses $H,L$ with equal probabilities while the dispatcher waits. Both tags use identical fair public sign walks on $\{0,\ldots,n\}$ starting at $n/2$ for even $n$. At a boundary or the $n^3$ cap, the dispatcher chooses $T$ with probability $k/n$ from position $k$, and $A$ otherwise. Ignore subsequent mode actions. Old $T$-probability is $1/2$ in both modes. With the same old actual child $v=1/2,r=1/3$ at every $y$, both modes pay $3/4$, all regrets are zero, and old timeout is $1/6$.

Only in $H$, bias each sign down by using up probability $(1-\theta/n)/2$ for fixed $\theta=\log 2$. The new $H$-probability $p_n$ of $T$ tends to $1/3$ by the biased upper-boundary formula and $O(1/n)$ cap error in the [diffuse example](diffuse-payoff-tilt.md#finite-tests-of-the-cancellation-condition). The individual reweightings are $O(1/n)$; the fair walk has $O(n^2)$ expected length. Keep the old $H$-child and give every $L$-tagged $y$ the actual child with payoff $v_L=1-p_n$. This belongs to $[0,3/4]$ for all large $n$. Both modes then pay $1-p_n/2$ exactly, and the new timeout converges to
$$
        \tfrac12\big[(1/3)(1/3)+(1/2)(1/9)\big]=1/12.
$$
The mode player controls only the initial tag; its two choices are tied. All other players always earn zero. Thus these are exact finite equilibria. The compensation criterion also applies directly. The old mode value at a walk position is $1-k/(2n)$; its mean drift in $H$ is nonnegative and current mode choices there are ignored. In $L$ the new actual child only raises old continuation value. Consequently $X_{\rm mode}\ge B_{\rm mode}$. The new total continuation increment agrees across the two initial tags and its own-action projection is zero throughout the parent. A common **state-only** reset at $y$ cannot tie the modes after this bias: their payoff difference is $(1/2-p_n)(1-v)$, with $v\le3/4$. For the old fair tag mixture its regret is bounded below by $1/48-o(1)$. The game itself has a uniform equilibrium by immediate $A$.

**An immutable outside payoff can make every tagged compensation raise timeout.** Add a dispatcher action that absorbs at payoff $3/4$, prescribe it directly in $L$, and keep the same $H$ walk, same fixed fair tag mix, and same $y$ menu. The old timeout is $1/12$. After any redesign of the $H$ signs giving probability $p_n<1/2$ of $T$, set $V_n$ and $Q_n$ to the expected contributions from the $y$-histories to $H$'s conditional payoff and timeout. They include the mass $p_n$, so the exact affine child identity gives $V_n=(3/4)(p_n-Q_n)$ for *arbitrary* public-history child selections. Vanishing mode regret under the fair tag mix implies $1-p_n+V_n=3/4+o(1)$. Hence
$$
                  Q_n=(1-p_n)/3+o(1),\qquad
                  q_{\rm new}=(1-p_n)/6+o(1).
$$
For $p_n\to1/3$, the forced new timeout is $1/9>1/12$. These comparisons include arbitrary finite descendants after every $H$ entry to $y$. They concern this parent with a fixed genuine absorbing $L$ branch and fair tag probabilities. Immediate $A$ again solves the game. This failure is a timeout price, independent of any rank or variance estimate.

**The affine obstruction can hold at a genuine root minimum before reduction.** For a separate example, at the root the mode player publicly selects the live state $H$ or $L$. At $L$ the next physical transition is forced and equally likely to reach a true zero absorber or a live state $x$ that stays forever and pays the mode player 1. At $H$ the dispatcher can wait, go to the zero absorber, or go to $x$. Again the mover and dispatcher always earn zero. Write $v$ for the mode payoff. The minmaxs in this coordinate are $m(H)=0$, $m(L)=m(s)=1/2$, $m(x)=1$. The root player can select $L$ to secure $1/2$, and the dispatcher can cap $H$ at zero. For every finite prefix from the root, $v\le q$ pathwise at its endpoint, and the root ceiling is at least $1/2$. Thus $q\ge1/2-\operatorname{Regret}_{\rm mode}$ for all behavioral prefixes.

Attain the minimum $1/2$ with the fair root mix, a fair sign walk in $H$ followed by dispatch to $x$ with probability $k/n$, and the forced transition in $L$. Cut at $x$. The root selected payoff for the mode player is $1/2$; indeed at $q=1/2$ the bounds force equality and the other players always get zero. The limiting endpoint law is unique at this pair, with all live cutoff mass at $x$, the only live cutoff paying 1. In $H$, the projected timeout increment is $\pm1/n$ and its aggregate squared energy tends to $1/4$ conditional on $H$. Biasing the walk down lowers honest timeout but gives a fixed gain from selecting $L$. The universal inequality $v\le q$ excludes *any* compensation or redesign that would keep regret vanishing and lower $q$ below $1/2$, at this actual root. The state $x$ has finite-prefix minimum 1 and is already uniformly solved by its constant reward. It is collapsed in the full reduction, so this fixture does not satisfy the reduced-interior premise. The nonnegative global-price calculation above explains why it cannot be used unchanged there.

## Remaining obligation

Actual continuation payoffs can offset a fixed cumulative rival effect even when each individual action comparison tends to zero. The exact condition is a comparison of the own-action projections of the terminal compensation residuals, with floor and timeout constraints at the actual successors. Genuine minimum precludes a global tight obstruction with one nonnegative payoff price and supplies precise integrated and finite-menu necessary conditions. It does not yet supply affordable compensation. The live and immutable branches can have different price vectors, and the finite dual comparisons depend on whole conditional history laws. The next step is to learn whether minimality and closed routing constrain those prices enough to obtain a strict inequality in the actual integrated timeout comparison.

An $O(\theta^2)$ remainder in *timeout cost* may be dominated by a first-order gain at fixed small $\theta$. The analogous error in *payoff matching* generally produces a fixed regret bound. For fixed progress, any such payoff discrepancy still needs exact compensation or vanishing projected error along the prefix sequence. Sending the tilt parameter to zero alone loses the fixed timeout improvement.

## Verification and replay

Independent reviewers reconstructed the signed-score and floor arguments, limiting menu selection, finite separation signs, and all three examples. The [Lean check](SuccessorPayoffCompensation.lean) verifies the conditional drift algebra, the maximal absorbing-payoff comparison and strict slack of a global nonnegative price, and both exact mode-payoff calculations. The stochastic implementation and finite-dimensional separation are paper proofs. All five Lean declarations depend transitively on propext, Classical.choice, and Quot.sound. [Successful replay](successor_payoff_compensation_replay.jsonl)

Replay from this directory. The checker uses Lean 4.33.1 and the prebuilt mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474, one worker, a 55-second CPU limit, a 75-second wall limit and a 2,200 MB memory limit.

```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source SuccessorPayoffCompensation.lean --log successor_payoff_compensation_replay.jsonl
```

The [history-price follow-up](history-payoff-prices.md) bounds regular comparison prices at every fixed proposed saving and gives a first-cheaper-state construction and a finite terminal-type test.
