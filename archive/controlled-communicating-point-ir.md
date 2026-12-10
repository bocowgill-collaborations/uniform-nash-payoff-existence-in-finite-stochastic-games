# A point of individually rational terminal receipts in a controlled communicating region

Let $C$ be a finite live set in a public simultaneous stochastic game. All other states are absorbing with genuine permanent rewards. The stage flow is $g_{i,s}(a)$, the substochastic live kernel is $Q_{s,a}$, the departure probability is $h_s(a)$, and $B_{i,s}(a)$ is the unconditional contribution of an immediate departure to the terminal receipt. A product is safe at a state if it stays in $C$ surely. Assume that every state admits a safe product, and that every stationary selection of safe products induces an irreducible chain on $C$. Put
$$
 M_i=\max_{s\in C}m_i(s),\qquad
 H=\operatorname{conv}\{B_s(a)/h_s(a):s\in C,\ h_s(a)>0\},
$$
where $m_i$ is the true independent-opponent uniform upper minmax. Suppose $H\cap(M+\mathbb R_+^n)=\{v\}$. Let $G=\{i:v_i=M_i\}$, and assume $m_g(s)=M_g$ at every $s$ for each $g\in G$. The other players' floors may vary freely with the state.

**Theorem.** This game has a uniform Nash equilibrium payoff against arbitrary unilateral behavioral deviations, simultaneously from all initial states. Either $v$ is achievable from every live state, or one safe irreducible stationary product has invariant stage flow $F$ dominating every player's local pure successor-minmax cap and $F$ is achievable from every live state. Transitions may depend on the whole action tuple even conditional on survival, and all physical stage flows are unrestricted.

## Invariant occupations at the incumbent rivals

Fix a full-support distribution $\nu$ on $C$. Associate to every real row the stochastic row $K_{s,a}=Q_{s,a}+h_s(a)\nu$. Every stationary product induces an irreducible $K_x$: a proper closed subset cannot contain a leaking row because $\nu$ has full support; if all its rows are safe, fill its complement with any safe choices, contradicting assumed communication. Thus the invariant probability $\pi_x$ is continuous, and by compactness there is $c>0$ with every $\pi_x(s)\ge c$. The centered inverses for the Poisson equation on $K_x$ are uniformly bounded. Indeed $I-K_x+\mathbf 1\pi_x$ is invertible by irreducibility and has bounded inverse on the compact product. For every start and every joint behavioral policy, the time to any fixed live target or real exit has a uniform geometric tail. The finite elimination proof is in [the communication estimates](multistate-guardian-estimates.md): a nonempty subset avoiding the target which survives the reachability iteration would permit a closed pure safe selection.

Write $S_{g,s}=B_{g,s}-h_s M_g$. Point geometry supplies $\beta_g>0$ with $\sum_g\beta_g S_{g,s}(a)\le0$ at every state and tuple, and every $y\in H$ with $y_g\ge M_g$ for all $g\in G$ equals $v$. These follow by separation of the finite tangent cone, as in [the one-state theorem](singleton-terminal-ir-uniform.md). For empty $G$, the second implication means $H=\{v\}$ and no guardian tests are needed.

Fix a small $\alpha>0$ and a feasible trimming constant $\eta>0$ for each nonbinding player's marginal simplex at each state. Write $\kappa=\sup_{0<a\le\alpha,g,s}|m_g^{a/(1+a)}(s)-M_g|$, taking $\kappa=0$ if $G$ is empty. Convergence of the actual discounted upper minmax gives $\kappa\to0$. At an incumbent $x$, let $q=\pi_x h(x)$ and freeze the testing weight
$$
               t=\min\{\sqrt{\kappa+\sqrt\alpha},\,q+\alpha\}>0 .
$$
In each guardian's response hold its rivals $r=x_{-g}$ fixed. The guardian selects an occupation $\mu$ for the redirected chain against $r$. Its feasible polytope is
$$
   \mu\ge0,\quad \textstyle\sum_{s,b}\mu(s,b)=1,\quad
   \sum_b\mu(z,b)=\sum_{s,b}\mu(s,b)K_{s,b,r_s}(z)\qquad(z\in C).
$$
Every own stationary policy $p$ gives the occupation $\mu(s,b)=\pi_{p,r}(s)p_s(b)$. Conversely every feasible $\mu$ has state masses at least $c$ and this form: decode at positive-mass states by conditioning, choose anything elsewhere, and use stationarity and irreducibility to show its invariant law charges all states. The feasible set varies continuously with $r$; the forward map from $p$ is jointly continuous on a fixed compact policy space and onto. For any state/own-action reward array $D$ write $\mu D=\sum_{s,b}\mu(s,b)D(s,b)$.

At each guardian's local row $(s,b)$ form the following finite list of arrays, using $\widetilde S=S_g+\kappa h$. Here the superscript 0 evaluates against $r_s$. The superscript $jzd$ overrides rival $j\ne g$ at state $z$ with pure action $d$, leaving all other marginals unchanged:
$$
   \widetilde S^0,\quad
   (1-t)\widetilde S^0+t\widetilde S^{jzd},\quad
   \widetilde S^0+\alpha(g_g^0-M_g+\kappa).
   \tag{1}
$$
The guardian maximizes the minimum over these arrays of $\mu D$. In the override column the **same** incumbent-rivals occupation $\mu$ weights the changed instantaneous rewards. This is an auxiliary test, not an assertion that the same invariant law results after a physical deviation.

**Security bound.** The value in (1) is at least $-CE$, where $E=t^2+\alpha t+\kappa t$, with $C$ independent of all small parameters, states, and policies. Take a lottery over the columns and call its flow weight $\theta$ and its single-rival weights $\ell_{jzd}$. Perturb the independent marginals at $z$ by
$$
       y_{j,z}=(1-t\sum_d\ell_{jzd})r_{j,z}+t\sum_d\ell_{jzd}\delta_d.
$$
The reward array of the column lottery differs uniformly by at most $O(t^2+\alpha t)$ from $\widetilde S(s,b,y)+a(g_g(s,b,y)-M_g+\kappa)$ with odds $a=\alpha\theta$. This follows from first-order expansion of the finite product of marginals, and changing the flow costs $O(\alpha t)$.

The true discounted upper minmax Bellman inequality at these independent $y$ supplies a pure own policy $p$ such that statewise, with $e(s)=m_g^{a/(1+a)}(s)-M_g$,
$$
    S_g(p,y)+a(g_g(p,y)-M_g)+Q_{p,y}e-e-ae\ge0.
$$
At $a=0$ use $e=0$, by the limiting Bellman inequality and constant physical guardian floor. Average this display against $\pi_{p,r}$, which is invariant under $K_{p,r}$, *not* necessarily under $K_{p,y}$. The only continuing-terms discrepancy is bounded by
$$
 |\pi_{p,r}(Q_{p,y}e-e)|\le
 |\pi_{p,r}(K_{p,y}-K_{p,r})e|+\pi_{p,r}h(p,y)|\nu e|
       \le C\kappa t+\kappa\pi_{p,r}h(p,y).
$$
The added $\kappa h$ and $a\kappa$ cover the hazard and flow terms. The feasible occupation for $p,r$ therefore obtains lottery score at least $-CE$. Minimax for a compact polytope against finitely many affine columns gives the security bound.

Use a common compact convex domain for each guardian's occupation variable given by all probability tables on its state/actions with state masses at least $c$. Decode a candidate table into physical statewise marginals by conditioning. Each guardian's response is its set of maximizing feasible occupations for (1) at the decoded incumbent. This has convex compact nonempty values and a closed graph by continuity of the feasible correspondence and the finite objective. The remaining players' variables are physical statewise policies trimmed at $\eta$. They simultaneously best respond for their **true discounted MDP**, at odds $\alpha$, over these trimmed simplexes and against the decoded physical rivals. The MDP Bellman contraction has continuous optimal value; local optimal-marginal faces yield the required convex-valued closed-graph response. Kakutani gives a simultaneous fixed point. At such a point the state masses in every guardian's chosen occupation are the *same* $\pi_x$, because each is the invariant distribution of the actual redirected chain $K_x$ of the decoded product.

## Four bounds at the fixed point

Write $\bar f=\pi_x f(x)$. All estimates are uniform at fixed $\eta$ as $\alpha\downarrow0$. The choice of scale satisfies
$$
  (E+\kappa q)/(q+\alpha)\longrightarrow0,\qquad
  (E+\kappa q)/t\longrightarrow0.
$$
For the first, $t\le q+\alpha$, $t\to0$, and $\kappa q\le\kappa(q+\alpha)$. For the second, $E/t=t+\alpha+\kappa$; when $t=q+\alpha$ use $\kappa q/t\le\kappa$, otherwise use $\kappa q/t\le\sqrt\kappa$.

1. Positive exposure and the base columns imply $|\bar S_g|\le C(E+\kappa q)=o(q+\alpha)$ for every guardian. The flow column yields
   $\bar S_g+\kappa q+\alpha(\bar g_g-M_g+\kappa)\ge-CE$.
2. For a single rival change at one state $s$, the corresponding override column differs from the base by $t\pi_x(s)[\widetilde S_{g,s}(d_j,x_{-j,s})-\widetilde S_{g,s}(x_s)]$. The base upper bound, security value, scale just proved, and $\pi_x(s)\ge c$ show $S_{g,s}(d_j,x_{-j,s})\ge S_{g,s}(x_s)-o(1)$.
3. For every state $s$ each guardian's supported own-action scores $S_{g,s}(b,x_{-g,s})$ tend to zero uniformly over those actions, including arbitrarily rare supported ones. Choose an optimal dual column lottery, with stage reward array $D(s,b)$. Uniformly $\|D-S_g^0\|_\infty=O(\kappa+t+\alpha)=o(1)$. Its optimal average value $l$ lies between $-CE$ and the base payoff $\bar S_g+\kappa q=o(1)$. At each state choose a pure own action maximizing $S_g^0(s,b)$; each maximum is nonnegative by the local zero-odds Bellman bound. Under this pure policy $p$ its state masses $\pi_{p,r}$ are at least $c$, and its average $D$ is at most $l$. Consequently every local maximum of $S_g^0$ is $o(1)$. Since $\bar S_g=o(1)$ and $\pi_x(s)\ge c$, none of the honest local expectations $S_{g,s}(x_s)$ can be bounded below zero by a fixed gap along a subsequence. Thus the local expected rewards $D(s,x_{g,s})=o(1)$. Solve the centered Poisson equation at $K_x$, $l\mathbf 1+z=D(x_g)+K_xz,\ \pi_x z=0$. It has $\|z\|=o(1)$. For each local pure row $b$,
   $$
              D(s,b)+K_{s,b,r_s}z-z(s)\le l .
   $$
   Indeed a strict improvement at one state, keeping $x_g$ elsewhere, would strictly improve the average $D$ when weighted by the changed policy's strictly positive invariant mass, which contradicts optimality. Equality holds for each supported action by averaging the inequalities with the incumbent and using its Poisson equation. This proves the support assertion, and also gives $S_{g,s}(b,x_{-g,s})\le o(1)$ for *every* own action.
4. For a donor override all local guardians' $S_g$ are at least $-o(1)$ by 2 and 3. Thus $B_s(d_i,x_{-i,s})-h_s(d_i,x_{-i,s})v=o(1)$ in every coordinate. If its hazard stays positive, divide and use point geometry in compact $H$; if the hazard vanishes, use boundedness. Every player's physical successor-minmax cap is at most $v_i+o(1)$, since live minmax receipts are at most $M_i\le v_i$ and the actor's own surplus relative to $v_i$ is at most $o(1)$.

## Passing to a physical payoff

Fix $\eta$, send $\alpha\downarrow0$, and take subsequences. If $q$ has a positive limit, at the limiting product there is a leaking state; no proper live closed class is possible by filling its complement with safe products. Thus absorption occurs from every initial state in finite mean. Each positive-hazard local honest terminal mean is $v$ by 3 and point geometry. All supported own scores at $v$ vanish by 3 and 4, and all local deviation caps are at most $v$. This gives uniform payoff $v$ by [finite monitoring and timeout](calendar-routing-audit.md).

If $q\to0$ while $q/\alpha$ stays bounded below, 1 and point geometry give $\bar B/q\to v$. Put $A_{i,s}=B_{i,s}(x_s)-h_s(x_s)v_i$. Each $h_s\le q/c$, hence $\|A_i\|=O(q)$, and $\bar A_i=o(q)$. Solve $(I-K_x)\phi_i=A_i-\mathbf1\bar A_i,\ \pi_x\phi_i=0$. Then $\|\phi_i\|=O(q)$ by the uniform inverse. Use temporary live prices $v_i+\phi_i(s)$. At each state the signed honest drift is $\bar A_i-h_s\nu\phi_i=o(q)$. At the uncorrected price each own-action score $L_i(s,b)=B_{i,s}(b,x_{-i,s})-h_s(b,x_{-i,s})v_i$ is $o(1)$ on support and $|L_i(s,b)|\le C h_s(b,x_{-i,s})$. Thus its honest variance is $o(q)$, because the hazard averages to $h_s=O(q)$. The $O(q)$ correction to all own conditional scores leaves variance $o(q)+O(q^2)$. At any leaking product $\pi_x=q\nu(I-Q_x)^{-1}$ by invariance, so expected absorption time from any start is at most $1/(q\min_s\nu(s))$. The total expected conditional variance and expected total absolute predictable drift therefore vanish. The corrected price is at least the true minmax up to $O(q)$, and local pure successor-minmax caps exceed the corrected incumbent price by at most $o(1)$. Each error is charged only upon first alarm/terminal timeout. [The monitoring proof](calendar-routing-audit.md) implements $v$ at every live start, against all unilateral behavioral deviations.

It remains to consider $q/\alpha\to0$ at each fixed $\eta$ unless a preceding branch applies. Write $\lambda=\alpha/(1+\alpha)$ for the true donor discount weight. By 1 every guardian's invariant flow $\bar g_g\ge M_g-o(1)$. Fix a donor and let $u$ be its unrestricted optimal discounted MDP value against these current physical rivals. Its stagewise maximum unilateral hazard $h_*=\max_{s,b}h_s(b,x_{-i,s})$ is at most $q/(c\eta)$ by trimming. For any two states, play any own policy until hitting the other state or exiting and, upon a hit, use the optimal continuation. The mean stopping time is bounded by the uniform communication estimate. A true exit preceding that hit has probability at most $C h_*$ by the conditional-hazard sum. Bounded payoffs, normalized discounting and $1-(1-\lambda)^k\le k\lambda$ therefore imply $u(s)\ge u(t)-C(\lambda+h_*)$. Swapping states bounds the span by $C(\lambda+h_*)$. Since $u(t)\ge m_i^\lambda(t)$ for all $t$, $\min_s u(s)\ge M_i-o(1)$ for fixed $\eta$.

At $u$, every state's range of one-step discounted action payoffs is $O(\lambda+h_*+\operatorname{span}u)$. To see this, subtract a common live scalar and use the above hazard bound on missing live mass and on $B$. Trimming an optimal pure action into the $\eta$-simplex costs at most $C\eta(\lambda+h_*)$ in Bellman score. Discount contraction then gives the actual trimmed optimal value $V(s)\ge u(s)-C\eta(1+h_*/\lambda)$. By the fixed-point donor best response, $V$ is the true honest discounted value under $x$. In particular $\min_s V(s)\ge M_i-O(\eta)-o(1)$ at fixed $\eta$. Its Bellman equality, averaged against $\pi_x$, gives
$$
         \alpha\,\pi_x V=\alpha\,\bar g_i+\pi_x B_i-q\,\nu V .
$$
The last two terms are $O(q)$, whence $\bar g_i\ge M_i-O(\eta)-o(1)$.

Take a convergent subsequence at fixed $\eta$. The limiting stationary selection is safe at every state. Each donor's every local override is safe by its positive marginal; its actual successor-minmax cap is at most $M_i$. Every guardian's cap is at most $M_g$, by 3 and its constant physical live floor. If a previous branch works at any chosen $\eta$, we have $v$; otherwise send $\eta\downarrow0$ and take a further compact limit. Continuity of the stationary law and of all finite local pure caps gives a safe stationary selection $x^0$ with invariant flows $F_i\ge M_i$ and all unilateral caps at most $F_i$. The [surviving occupation theorem](survival-occupation-bridges.md) implements $F$: its balanced occupation is $\pi_{x^0}(s)$ on the one prescribed product per state, and the required controlled reachability follows from the irreducible prescribed chain. An alternative check uses the centered Poisson bias for the actual $x^0$ flow, with one-action monitoring increments $g_i(s,b,x_{-i})+Q_{s,b,x_{-i}}z_i-z_i(s)-F_i$ on supported safe rows. The finite public monitors and true minmax punishments preserve the order of the uniform-horizon quantifiers.

The proof uses the physical discounted Bellman and convergence theorem for independent-opponent upper minmax, finite-dimensional minimax, irreducible finite-chain linear algebra, Kakutani, and the stated physical timeout and surviving-occupation implementations. The redirected chain is used to weight a finite-dimensional feasibility problem. It is never introduced in actual play. A closed class allowing reducible safe products, varying *binding* minmax across states, or an individually rational terminal face with multiple points remains outside this theorem.
