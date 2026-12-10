# Actual probes of binding actions with negligible support

The [forced-action test](binding-minmax-slices.md) replaces a charged predecessor by a pure floor-maximizing move and actual successor contracts. It requires conditional comparisons for every rival on the forced slice. This note gives two alternatives when the whole honest forced payoff vector can be matched but a rival would gain on that slice. Work with the actual minmax-cutoff menus of the [reduced interior branch](proof-tree.md). All markers and stopping rules below depend on public histories and actual actions.

## Rare activation along a long old parent

Consider old finite parents of regret tending to zero with old exact ceilings $B_j(h)$, old one-action losses $L_j(h,a_j)\ge0$, and old conditional honest timeout $R(h)$. Mark some eligible histories. At each select a publicly identified action $b(h)$ of an actor $i(h)$, which may vary by history. Its old probability is $\pi(h)\le\bar\pi\to0$. Tag the actual full action profile and state after this action, and specify a genuine child contract there for each branch supported by the old rivals. All true absorbers keep their rewards. With rivals at their old laws, assume the selected children have mean actual payoff $V(h)$ and timeout $r_b(h)$ with
$$
 \sup_{\mathrm{eligible}}\|V(h)-B(h)\|\to0,\qquad
                  r_b(h)\le R(h)-\delta
$$
for fixed $\delta>0$. The choice is made from actual menus, including when the action had old probability zero. It is an unconditional vector comparison on the forced slice. No rival conditional-action tie is imposed there.

Choose $t\downarrow0$ with $\bar\pi/t\to0$. Until the first marked action, change its probability at each eligible history to $t$; rescale all other probabilities by $k=(1-t)/(1-\pi(h))$. Use the actual child immediately on the first observed marked action, including an action with positive old probability. Noneligible stages and the part after a deterministic cap on the number of attempted probes use the old policy. Each profile is independent at a given history. Flag all otherwise unsupported moves at the actual successor minmax. The cap will be of order $1/t$.

**Activation lemma.** If the honest probability of activation stays bounded away from zero, the resulting monitored profiles have vanishing regret and a fixed timeout reduction. No per-rival payoff comparison on the forced slice need vanish.

To prove it, put reference $B_j$ on ordinary successors and the selected child's payoff on an activation. At a supported ordinary action of the actor its conditional drift is exactly $-L_i(h,a_i)$. For an unused ordinary action the flag only lowers the reference, and its expected payoff is still capped. At his marked action the conditional drift is $V_i(h)-B_i(h)$, since rivals are using their old product. Charge zero to the actor on the ordinary steps and this latter difference on activation. Its absolute size vanishes and it is charged at most once.

For each rival $j$ at an eligible history let $K_j(h,a_j)$ be the conditional payoff of the selected branch given $b(h)$ and own $a_j$, with successor minmax for unused $a_j$. Let $T_j(h,a_j)=\mathbb E_{\rm old}[B_j(H')\mid h,b(h),a_j]$, defined by the old continuation even off support. Conditional reference drift is bounded by
$$
 -kL_j(h,a_j)+s_j(h,a_j),\qquad
 s_j=t(K_j(h,a_j)-B_j(h))-k\pi(h)(T_j(h,a_j)-B_j(h)).
$$
This follows from the exact mixture of the old nonmarked actions and the new marked branch. Flags on ordinary actions can only lower that comparison. The scores are uniformly $O(t)$ for every rival action, including unused actions. Their honest current means are bounded in absolute value by $t\,o(1)+O(\bar\pi)$. Noneligible steps retain the old Bellman upper comparison with score zero.

Before a marker, each new honest nonmarker probability factor divided by its old factor is $k\in[1-t,1]$ at an eligible history. Thus the honest expected old losses on all relevant ordinary paths are bounded by the old root regret. In particular this applies to the rival terms $kL_j$, averaged over their unchanged action laws, and to the actor's realized ordinary losses with the rescaled old probabilities. At active visits the honest marker hazard is $t$, so the new expected sum of $t$ before marker or cap equals the probability of activation, at most 1. It follows that the total expected absolute predictable score drift of a rival tends to zero and the sum of its expected squared scores is $O(t)$. For a player who is sometimes the actor and sometimes a rival, use the corresponding formula at each publicly determined history. The actor term adds $o(1)$ to the honest drift and squared-score budgets.

Accumulate the signed scores publicly. Cut after the first positive crossing of a threshold going sufficiently slowly to zero, paying actual successor minmax or the true absorbing reward. The honest alarm probability tends to zero by the martingale maximal inequality and the predictable drift bound. An alarm only lowers the ordinary or activated successor comparison, since old ceilings and actual menu payoffs dominate minmax. For each unilateral deviation the total charged score is at most the threshold plus a uniform $o(1)$ overshoot. Conditional inequalities and bounded stopping therefore control every behavioral deviation, including strategies that avoid activation entirely. On unmonitored honest play the sum of the exact losses on ordinary branches is $o(1)$ and the charge means have total $o(1)$; honest payoff tends to the old root ceiling. The uniformly approximated actual child costs an additional $o(1)$ once. Coupling up to alarms proves vanishing regret.

For timeout use the old continuation martingale $R$ on ordinary branches and the actual timeout probability on the marked branch. The active conditional drift is
$$
 t(r_b(h)-R(h))-k\pi(h)\big(\mathbb E_{\rm old}[R(H')\mid h,b(h)]-R(h)\big).
$$
It is at most $-\delta t+O(\bar\pi)$. The accumulated error is $o(1)$ by the hazard calculation. Hence timeout goes down by at least $\delta\Pr_\nu(\mathrm{activation})-o(1)$. Honest alarms and actual child approximation change this by $o(1)$. This proves the lemma.

**A genuine-minimum restriction on frequency.** In a genuinely minimizing sequence, fix $\delta>0$ and per-history error bounds $\eta_n\downarrow0$. Count eligible occurrences with some old action probability $\le\eta_n$ and an actual forced assignment within $\eta_n$ of the whole old ceiling vector and at least $\delta$ cheaper. These counts must be tight in honest probability. If not, on a subsequence there is fixed $p>0$ with at least $m_n\to\infty$ eligible visits with probability at least $p$. Decrease $m_n$ if needed so $m_n\eta_n\to0$, take $t_n=1/m_n$, and cap at $m_n$ attempts. Under the old law, the probability of a marked action among the first $m_n$ eligible visits is at most $m_n\eta_n$. On surviving old premarker histories the new likelihood is at least $(1-t_n)^{m_n}$. Thus the new expected sum of active $t_n$ is at least $(1-t_n)^{m_n}t_nm_n(p-o(1))$, bounded away from zero. The lemma contradicts the genuine minimum. The proof allows arbitrary history dependence after leaving the closed component. A bounded mixture of stopping laws gives positive honest hit probability but need not give this growing number of visits. In particular a single binding bottleneck still requires a different comparison.

**A full-support rival example.** At one live zero-flow state row chooses $W,Q$, column chooses $A,B$, and a third indifferent dispatcher can wait or use $G$. Row and dispatcher always earn zero. With $W$, waiting stays live and $G$ absorbs at zero with probability $1/2$, staying live otherwise. With $Q$ the profile absorbs immediately and column gets $1$ under $A$, $-1$ under $B$, independently of the dispatcher. All upper minmaxs at this state are zero: row and dispatcher can suppress $Q$ and all positive payouts against column, while column can secure zero by $A$.

In the old parent use $W$, fair column, and $N$ waiting dates followed by $G$ and a cutoff if live. Old regret is zero, payoff zero, and timeout $1/2$. At all waiting dates the unused $Q$ matches the whole honest vector against the old column, has actual timeout zero, and fails the pure-forced column comparison by 1. Inject $Q$ with rate $t$ for $N=\lfloor c/t\rfloor$ before the unchanged deadline. Honest timeout tends to $e^{-c}/2$, and the monitored variant has regret tending to zero by the lemma. Both column actions have full old support. Thus monitoring addresses a real supported comparison. This finite positive-timeout parent is nonminimal; repeated $G$ under $W$ gives a genuine zero-timeout limit.

### Limits on the timing of probes

Tight eligible-visit counts imply vanishing activation for uniformly vanishing insertion rates on the same old paths. Truncate at $M$ visits. Both an insertion and a removed old marker before that cap have probability bounded by $M$ times the respective maximal rate. Send $M$ to infinity using tightness. Bounded-density changes of the old paths also preserve tightness.

For strictly unused actions one can use predictable rates $t(h)$ with vanishing supremum and a pathwise bounded sum $K$. The proof still applies when the actual vector matches and the nonnegative timeout gains $\delta(h)$ satisfy $\mathbb E_{\rm old}\sum_h t(h)\delta(h)\ge c>0$. Ordinary path density is at least $\exp[-K/(1-\sup t)]$, and rival score variance is $O(K\sup t)$. A floor stopping-law charge can itself be such a rate, after fixed scaling, since each rule charges at most once. A genuine minimum rules out a uniformly diffuse positive charge on wholly affordable unused actions. Bounded total charge alone gives no such diffuseness.

If a modified near-equilibrium reaches its first marker with fixed positive probability, its reached successors approach actual all-player menus. At the public line just after the first marker or earlier terminal, the expected suffix regret in each coordinate is at most root regret. This avoids division by old propensities. If the actor's proposed honest predecessor value has vanishing positive excess over the marked expected successor minmax throughout the honest path, the new ceiling has the same property because the new suffix regret gap is a nonnegative honest supermartingale. Its expected successor ceiling surplus conditional on the marked move is at most the predecessor ceiling minus that move's expected successor minmax. Weight by the actual first-marker probabilities. This puts reached contracts on the actor's minmax face in the limit, and does not make that face cheap.

## Repairing a single probe through incumbent branches

At a limiting old predecessor let $u=B=U$, $r^0$ be its timeout, and $x$ its old product. Its supported children are actual in the limit by optional regret and compactness. For an unused action $b$ of $i$, choose actual new-slice children with actor expected payoff $u_i$, mean timeout $r_b<r^0$, and payoff $K_j^b(a)$ conditional on rival $j$'s supported action $a$. These rival values may vary with $a$.

Insert $b$ with probability $t=\alpha/(1+\alpha)$ and use the old own product with probability $1-t$. Choose actual incumbent children keeping all old supported actor comparisons equal to $u_i$ and making each supported rival row pay
$$
                      u_j+\alpha(u_j-K_j^b(a)).
$$
The average of the incumbent and marked branches is exactly $u_j$. Unused actor actions flag against the unchanged rivals. An unused rival action needs the mixed successor-minmax condition, with its incumbent and marked flagged payoffs $F_j^0(a),F_j^b(a)$,
$$
                    \alpha(F_j^b(a)-u_j)\le u_j-F_j^0(a).
$$
An old cap that binds and then strictly rises rules out every positive insertion for this parent. A strict old cap remains feasible for sufficiently small fixed $\alpha$.

Let $R_{\rm inc}(\alpha)$ be the least incumbent mean timeout over actual child choices obeying the supported rows, or $+\infty$ if infeasible. Once the unused caps pass, the exact old-payoff repair saves timeout precisely when
$$
  \frac{R_{\rm inc}(\alpha)+\alpha r_b}{1+\alpha}<r^0
   \quad\Longleftrightarrow\quad R_{\rm inc}(\alpha)<r^0+\alpha(r^0-r_b).
$$
For example, exact coordinate adjustments on each old branch, preserving the actor and changing each supported rival's payoff by $\alpha(u_j-K_j^b(a_j))$, suffice when their mean incumbent timeout cost is $o(\alpha)$. Choose a small fixed $\alpha>0$. With positive honest hit probability this actual old-payoff improvement gives a fixed root gain by the [finite-cover graft](binding-minmax-slices.md#an-actual-forced-action-test). An $O(\alpha^2)$ payoff mismatch at fixed $\alpha$ alone gives only a fixed regret bound.

**An actual repair with no timeout cost.** Use row $W,Q$, column $A,B$, and an indifferent dispatcher. Row and dispatcher always earn zero. Both $W$ branches enter $y$, where the dispatcher can wait, absorb paying column 0, or absorb paying column 2. Live flows are zero. A one-stage dispatch and cutoff realize all column contracts $0\le v\le2(1-r)$. Against $Q$, $A,B$ immediately absorb paying column 0,1 respectively. The old parent plays $W$, fair column, and at $y$ payoff $1/2$ with timeout $1/2$, so regret is zero. $Q$ binds at row minmax zero. For fixed $0<t<1/2$, choose the actual incumbent children after $WA,WB$ to pay column $1/[2(1-t)]$ and $(1/2-t)/(1-t)$, both at timeout $1/2$. These requests are feasible. With $Q$ played at rate $t$, both column rows now pay $1/2$ and root timeout is $(1-t)/2$, with exact regret zero. The old key is nonminimal.

**Exact repair can buy the wrong amount of timeout.** Instead let $WA,WB$ reach live $y_A,y_B$, allowing wait or absorption at column payoff $c_A=5/4,c_B=5/2$, respectively. Their actual menus obey $v_a=c_a(1-r_a)$ for $a=A,B$. Each point is attainable, and the identity holds for arbitrary finite children. The $Q$ branches now absorb paying column $4,-2$, respectively. The old fair column under $W$ gets 1 in each incumbent row at mean timeout $2/5$. The unused $Q$ slice binds for row, matches the whole old honest average under fair column, and has timeout zero. For fixed small $t>0$, preserving both rival comparisons at payoff 1 forces
$$
                       v_A=\frac{1-4t}{1-t},\qquad
                       v_B=\frac{1+2t}{1-t}.
$$
These are feasible, for example at $t=1/8$. Thus arbitrary actual children preserving this rival mix and payoff yield timeout
$$
         (1-t)\!\left(1-\frac{v_A/c_A+v_B/c_B}{2}\right)=2/5+t/5.
$$
At fixed $t$ the same bound holds in the limit under vanishing payoff error. The repair costs more than the probe saves, despite convex child menus and all state minima being zero. Immediate $Q,A$ is an exact solution. The obstruction concerns the stated fixed-payoff repair. In the genuine unreduced $1/3$ example from the preceding note, a different constraint binds: the old unused rival cap rises under the probe.

## Remaining obligation

The rare-activation construction needs a fixed whole-vector match at recurring opportunities, and genuine minimality proves those opportunities cannot accumulate under the old law. A bounded stopping charge can persist on a single history. The fixed insertion can handle such a history if incumbent actual menus have affordable payoff directions and the mixed unused caps pass. No argument yet forces either directional flexibility or a different viable product at a genuine reduced interior minimum.

## Verification and replay

Two independent reviewers checked the exact conditional drift, bounded stopping comparison, genuine-minimum tightness argument, incumbent repair, and finite examples. The [Lean file](NegligibleSupportProbes.lean) verifies the activation comparison algebra, exact incumbent payoff cancellation, the strict repair-price test, and the adverse timeout slope. The stochastic and actual-menu arguments are on paper. All four declarations depend transitively on propext, Classical.choice, and Quot.sound. [Replay record](negligible_support_probes_replay.jsonl)

The command below uses Lean 4.33.1 and prebuilt mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474, with one worker, 55 CPU seconds, 75 wall seconds and 2,200 MB Lean memory.

```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source NegligibleSupportProbes.lean --log negligible_support_probes_replay.jsonl
```
