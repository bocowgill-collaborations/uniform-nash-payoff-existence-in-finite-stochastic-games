# Redesigning parents in the heterogeneous interior-timeout branch

This note follows [public-history tagging](public-history-tagging.md) in Branch B of the [proof tree](proof-tree.md). Work in the reduced game with $0<q_*<1$. At each live state $y$, the selected pair $(q_y,w(y))$ minimizes the honest timeout probability first and then the payoff vector lexicographically among limiting zero-regret minmax-timeout prefixes. At a true absorber $f$ put $q_f=0$ and $w(f)=m(f)=r(f)$. The class $C$ of maximal selected keys has common pair $(q_*,w^*)$.

## A constraint on re-equilibrating a finite parent

Let a parent prefix pay true rewards on true absorptions and a promised payoff $v_h$ at each live cutoff history $h$, including cutoffs of zero honest probability. Suppose the actual state at $h$ has an attainable zero-regret child summary $(v_h,r_h)$ with timeout $r_h$. The parent may be redesigned using these leaf payoffs. For an equilibrium of that redesigned finite game, let $p_h$ be the honest probabilities of the histories. Composition produces a limiting zero-regret summary with timeout $\sum_h p_h r_h$. The child error in any honest payoff or best-response ceiling is bounded by the maximum over the finitely many leaves. Conditional at each leaf, the deviator faces the actual child opponents, so this applies to all behavioral deviations. This is the same reset calculation as in [the tagging proof](public-history-tagging.md).

At a state $s\in C$ the deficit relative to the selected timeout satisfies
$$
 q_*-\sum_h p_h r_h
   = q_*\Pr(\text{true absorption in the parent})
                  +\sum_h p_h(q_*-r_h).
$$
A positive right hand side for an exact parent equilibrium contradicts minimality. For a sequence of parents with regrets tending to zero, a fixed positive right hand side along a subsequence also contradicts it. The leaf count may increase because the largest approximation error remains uniform over endpoint laws.

**Full substitution at arbitrary depth.** If one assigns the selected child $(w(y),q_y)$ to every ordinary cutoff, every exact equilibrium of the new parent from $s\in C$ must avoid true absorption and end at a state in $C$ almost surely. The same conclusion holds for limiting honest endpoint laws of approximate equilibria with regret tending to zero, even with changing parent lengths. One may leave public cutoffs after unsupported actions at minmax when these cutoffs have zero honest probability. To prove the claim, use the deficit identity with $r_h=q_y\le q_*$. Any positive probability of a true absorption or a state with $q_y<q_*$ would contradict the $q$-minimum. With all endpoints having $q_y=q_*$, the composite payoff is the average of their $w(y)$. Each is lexicographically at most $w^*$. If strict inequality occurs with positive probability, the average is lexicographically below $w^*$, violating the second selection criterion. For the asymptotic claim pass to a limit of endpoint state laws on the fixed finite state set before using the same argument. This conclusion is about **terminal** states of the parent. Intermediate states may differ.

This closes off the prescription to upgrade every cutoff to the selected promise and then choose whichever parent equilibrium absorbs in time. Existence of such an equilibrium would already contradict the minimum. Strategy and payoff changes on selected histories, or genuinely different attainable child summaries, are needed in this line of attack.

A quantitative version applies if actual child strategies along a common parameter $\theta\in[0,1]$ give cutoff probabilities at most $1-\theta(1-q_*)$ at all ordinary cutoffs. Writing $Q(\theta)$ for the redesigned parent's own live cutoff probability, minimality implies
$$
 Q(\theta)\ \ge\ \frac{q_*}{1-\theta(1-q_*)}.
$$
If $Q(0)=q_*$ and $Q$ has a right derivative, this forces $Q'(0)\ge q_*(1-q_*)$. Any selection theorem proving a smaller right derivative with a uniform strict margin and uniform remainder would give progress. The proposed rays must be implemented by actual child strategies.

## Redesign using the action support as a public tag

The full-substitution result can be turned into a stronger one-stage structural test. Fix a state $s$, a product distribution $x$, and $u_i=P_xw_i(s)$. Prescribe the following public tag on the first-stage history. If all actions were supported, proceed to the selected child at the actual successor. If some action was unsupported, terminate at the actual successor with its ordinary minmax vector. True absorbers always keep their true rewards.

The resulting parent has zero regret in the limit of accurate children if and only if its one-stage product satisfies
$$
 \begin{split}
  P_{b_i,x_{-i}}m_i(s)&\le u_i \qquad\text{for every }i,b_i,\\
  x_i(b_i)\big(P_{b_i,x_{-i}}w_i(s)-u_i\big)&=0 \qquad\text{for every }i,b_i .
 \end{split}
$$
In fact a supported choice faces the selected payoff at the successor and an unsupported choice faces minmax. The expected value from honest actions is $u_i$. An optimal unilateral reply first chooses a pure current action, then uses conditional best replies in the selected child. This yields exactly the displayed conditions: the average over supported actions equals $u_i$, so if each supported value is at most $u_i$, each equals it. The minmax inequalities for supported actions follow from $m\le w$. Uniform child approximation changes this calculation by at most twice the maximum payoff error.

The limiting timeout of the composed prefix is $P_xq(s)$. This is a realizable redesign. There is no public lottery. In particular a pure profile $a$ with $P_a q(s)<q_*$ and
$$
                  P_{b_i,a_{-i}}m_i(s)\le P_a w_i(s)
                  \quad\text{for every }i,b_i
$$
would give a fixed improvement at $s\in C$ with vanishing regret. For a pure profile there are no additional supported equalities to check. If $P_a q(s)=q_*$ but some successor has a strictly lower payoff key, the lexicographic step still contradicts selection.

**Stronger necessary structure for a counterexample.** Every product satisfying these monitored conditions at a state of $C$ keeps play in $C$, by the full-substitution result with unsupported cutoffs flagged. The family is compact and described by polynomial equalities and inequalities. It contains every Nash product of the ordinary successor-$w$ stage game because $m\le w$. Take a bottom strongly connected component in the union of the transitions of the enlarged family on $C$. Every product in the family there stays inside this component. Once inside, each has $u_i=w_i^*$, so it lies in the admissible occupation menu of the [full-game obstruction](full-game-obstruction.md). The occupation and monitoring proof there only needs these successor-minmax inequalities and a strongly connected supply of routing products. Thus the strict weighted deficit conclusion holds for this new component as well. This strengthens the necessary closure from Nash products against promises everywhere to Nash products using publicly observed unsupported-action tags.

For strictness, consider the [three-player quitting table](prefix-obstruction.md#waiting-through-the-entire-prefix) with sole quitter payoff 1 and nonquitters 10, two quitters receiving 2 and the nonquitter 0, and three quitters receiving $-1$. Its minmax is zero and an attainable prefix promise has every coordinate above 1. The ordinary successor game at that promise has continuing as a strict dominant action. Yet the pure prescription of one designated quitter is compatible with the tagged conditions. That quitter would receive zero through the unsupported continuation deviation, and any other player who joins the quitter receives 2 instead of 10. This exits immediately. The promise used in the example is an attainable non-minimizing one. The example shows that the new finite exclusion can reject candidate promises passing the earlier one-stage closure test.

**A longer exact test that still fails.** In the [four-player quitting table](four-player-test.md), the minmax-timeout one-stage equilibrium gives a promise $w_i>1$ to every player. Use this particular promise at every ordinary cutoff of an exact finite parent, and flag unsupported moves at their actual successors. These flags still cannot construct an exit. To see this, at any reached live date no player can quit surely: a sure quitter forces every other player except their successor to keep waiting (joining has strictly negative gain while absorption is certain), which makes the successor quit surely. Then the original quitter would strictly prefer to wait. None of these comparisons depends on a promise at a live successor, because all tested outcomes absorb. With no sure quitter, the only possible unsupported action is a quit by an inactive player, which itself absorbs and pays its true reward. Every live date is honestly reached with positive probability. Its conditional incentives are therefore the ordinary ones. At $w>1$ the one-stage comparison in the table note gives only unanimous continuation. Backward induction from the selected cutoff now forces continuation for the entire parent. This is failure for exact finite parents tied to that particular attainable promise. Different approximate blocks solve the original example; its true timeout minimum is zero.

## Selecting an internal public history

A tag can replace a suffix *before* the original deadline. For a specified finite prefix let $U(h)$ be the conditional honest payoff, $D(h)$ the conditional best-response ceiling, and $Q(h)$ the conditional honest timeout probability at a live public history $h$. If player $i$ follows the original strategy up to a public stopping rule and then takes a best response, her root gain is the expectation of $D_i(h)-U_i(h)$ at that rule's live endpoints. Consequently along a sequence of root regrets tending to zero, large conditional regrets have vanishing probability at any choice of public stopping rules, even when the rule depends on the prefix.

This gives two necessary conditions. First, for any fixed $a>0$, the honest probability of *ever* visiting a live history with $Q(h)\le q_{y_h}-a$ tends to zero. Stop at the first such history. By compactness of finite-prefix summaries, any prefix from state $y$ with timeout at most $q_y-a$ must have some regret bounded below by a positive constant whenever such prefixes exist. A conditional suffix is itself an admissible prefix from the live state $y_h$ by hard-coding the preceding public history. Use the minimum of the positive lower bounds over the finitely many states, and the sum of the playerwise stopping-rule gain bounds.

Second, suppose the original sequence minimizes timeout from $s$. Fix $a>0$ and mark first visits to an honestly reachable live history where
$$
       Q(h)\ge q_{y_h}+a,\qquad
       \lVert U(h)-w(y_h)\rVert_\infty\le\eta .
$$
Reset to the selected child at each marked visit, preserving all other play. This is a deterministic tag and these histories are disjoint stopping events. The child payoff differs from the original conditional honest payoff by at most $\eta+\delta$ with child approximation error $\delta$. Its best-response ceiling is at most the old $D(h)$ plus $\eta+\delta$, since $D(h)\ge U(h)$. At the root this raises regret by at most $2(\eta+\delta)$, by maximizing the prefix deviation and comparing continuation ceilings at every possible history. Honest timeout drops by at least $(a-\delta)$ times the honest stopping probability. Thus if these histories had positive limiting mass as $\eta\downarrow0$, choosing a diagonal sequence would give a realizable fixed improvement at vanishing regret. In a genuinely minimizing family that mass must vanish. This test can compare against the original continuation value at an intermediate history, which is often strictly above the minmax used at the final deadline.

Together these conditions constrain the joint evolution of the conditional timeout and payoff processes. Neither bounds timeout from above at a history whose payoff differs substantially from its state's selected promise. To make the replacement constructive in general one would need a positive-mass region with matching continuation values or a different argument allowing for the payoff mismatch.

## Local redesign along attainable child rays

In a fixed finite parent, let $p_h(x)$ be the probabilities of the cutoff histories and $Q(x)=\sum_h p_h(x)$ their total, with $x$ denoting mixed parent choices. Suppose tagged child rays are genuinely attainable with
$$
 v_h(\theta_h)=m(y_h)+\theta_h d_h,\qquad
 r_h(\theta_h)=1-\theta_h e_h,\qquad 0\le\theta_h\le 1.
$$
An untagged history has $\theta_h=0$. Treat the finite parent in its normal form of pure contingent policies. Independent mixtures in this form have behavioral realizations by conditioning on the player's own past actions along the public history. Thus normal-form Nash controls all behavioral deviations and introduces no correlation.

Take an exact equilibrium $x_0$ at $\theta=0$ and parameterize the interiors of its support simplexes. In these coordinates let $F(x,\theta)=0$ be the supported payoff indifferences, using one fixed supported reference action per player. Assume the outside-support inequalities are strict and $J=D_xF(x_0,0)$ is invertible. The usual implicit function theorem gives a local differentiable branch of Nash equilibria $x(\theta)$. Supported probabilities remain positive and the strict inequalities persist by continuity. Unreachable or redundant contingent policies can make these assumptions fail. They are sufficient assumptions about this finite parent.

Let $a_h\ge 0$ be a proposed direction in tag weights. With $\theta_h=ta_h$, the composite timeout is
$$
 T(t)=Q(x(ta))-t\sum_h p_h(x(ta))e_h a_h .
$$
Differentiating the indifferences and the timeout gives
$$
 -T'(0)=
 \sum_h a_h\left[
 p_h(x_0)e_h+
    \nabla Q(x_0)J^{-1}\partial_{\theta_h}F(x_0,0)
 \right].
$$
The first term is the tag's direct progress. The second measures the response of the parent equilibrium. A positive value gives an actual local improvement with zero limiting regret, using a fixed sufficiently small positive $t$ and actual children. If the baseline is an exact minimizing finite parent, any positive value is already a contradiction. For a sequence whose timeouts approach $q_*$, one needs a common lower bound $c>0$ on this derivative and a uniform remainder bound $\lvert T_n(t)-T_n(0)-T'_n(0)t\rvert\le ct/2$ on a common interval. Then choosing a single positive $t$ gives a fixed decrease of at least $ct/2$ before child realization error. Regularity of each finite parent separately supplies neither uniformity nor a sign.

## A worked redesign and an exact bad-slope witness

Use a two-player one-stage parent with rows $T,B$ and columns $L,R$, a live state $y$, and heterogeneous true absorbers. All live flows are zero. Row $T$ absorbs at $(1,-1)$ on column $L$ and $(-1,1)$ on $R$. On $BL$, a chance $\ell=3/4$ leads to $y$, otherwise to $(-4,4)$. On $BR$, a chance $r=1/4$ leads to $y$, otherwise to $(4/3,-4/3)$. At $y$ player 1 has a dummy move. Player 2 can stay or go to a true absorber paying $(d,0)$, with $d>0$. Its minmax is $(0,0)$, and every ray strength $\theta\in[0,1]$ is attained by one attempt at probability $\theta$, followed by cutoff if it fails. The child has payoff $(d\theta,0)$, success $\theta$, and zero regret.

The old parent is matching pennies with unique exact equilibrium both mixing fairly and timeout $q_0=(\ell+r)/4=1/4$. Use tags for the two histories reaching $y$. Let $A=\ell\theta_L$, $B=r\theta_R$. In the updated parent, player 2's payoffs are unchanged and player 1's payoff in row $B$ increases by $dA,dB$. When $dA<2$, the strict pure best-response cycle persists and the mixed equilibrium is unique and regular. Player 1 still chooses row $B$ with probability $1/2$. If $x$ is the new probability of column $L$, its exact equation is
$$
       4(x-1/2)=dS,\qquad S=Ax+B(1-x).
$$
The timeout at the redesigned equilibrium is $Q_{\rm new}=\frac12[\ell x+r(1-x)-S]$, so
$$
                Q_{\rm new}-q_0
                 =\frac12\left(\frac{d(\ell-r)}4-1\right)S .
$$
This identity accounts for the updated equilibrium probabilities, as opposed to only evaluating the tag at the old profile.

* With $d=4$, upgrade only $BR$ with strength 1. At the old parent this upgrade gives player 1 a profitable supported deviation to $B$, of gain $1/4$. After redesign, $x=3/5$, so regret is zero and $Q_{\rm new}=9/40$, a fixed decrease of $1/40$. This uses a realizable tag and the full finite-game best-response conditions.
* With $d=10$, **every nonzero small tag assignment** increases total timeout, even after selecting the unique equilibrium of the updated parent. More precisely the increase is $S/8>0$ throughout $10A<2$, and is proportional to the honest success contributed by the tags. This includes every $BR$-only upgrade, even strength 1. On the compact set $0\le\theta_L\le1/5$, $0\le\theta_R\le1$, the same failure holds in the limit for vanishing-regret redesigned parents: take a limit of the tag strengths and normal-form profiles, then use uniqueness and continuity. The condition on $A$ has uniform strict slack on this set. With both tags at strength 1, absorption occurs within two stages for every root action profile, so some redesign gives zero timeout. The example refutes the generic local or small-update argument despite genuine rays, heterogeneous payoffs, and unique regular parent equilibria. The old parent is not minimizing.

## Remaining proof obligation

The support-tagged construction strengthens the full-game structural reduction in both timeout branches. A genuine counterexample now needs a component closed even under the enlarged class of supported-indifference products, while satisfying the same invariant reward deficit. The regular-branch calculation gives a sufficient criterion for some moderate or small updates and an exact reason it is not automatic. The unresolved case has no escaping monitored product and no known family of longer re-equilibrated parents satisfying the deficit budget. The next question is whether the stronger closure and weighted deficit together force an escaping longer construction with partially revalued public endpoints. The finite table above rules out arguing from local equilibrium regularity alone.


## Verification and replay

Independent readers checked the full-substitution constraint, the support-tagged product test and its strongly connected component argument, the equilibrium derivative, the worked finite example, and the internal-history and longer-exact-parent arguments. The [Lean file](ParentRedesign.lean) verifies the exact finite support-test equivalence, the timeout accounting identity, and the algebraic equilibrium-routing identity. Each declaration's transitive axioms are `propext`, `Classical.choice` and `Quot.sound`. The game strategies, limiting selection, and occupation and monitoring arguments are on paper.

From this directory use `python3 replay_lean.py --project "/path/to/formal-conjectures" --source ParentRedesign.lean --log parent_redesign_replay.jsonl`. The replay used one worker, a 55-second CPU limit, a 75-second wall limit and a 2,200 MB Lean memory limit. It exited successfully with warnings treated as errors. [Replay record](parent_redesign_replay.jsonl)

Both tracked compiler and wrapper PIDs were absent at closeout. The FC checkout was clean. Process closeout (historical record omitted)
