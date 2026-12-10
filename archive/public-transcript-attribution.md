# A public test for profitable unilateral deviations

Fix a finite physical stochastic game, an initial state, a finite horizon $N$, and any honest profile of independent behavioral strategies. All implemented actions and subsequent states are public. Let $P$ be the honest law on the full public transcript. Fix a player $i$. Let $Q$ be the transcript law under an arbitrary replacement of $i$'s behavior, with all other players honest. Let $R$ be the law under which $i$ remains honest and all other players may even act as a jointly randomized coalition. Its current joint draw is independent of $i$'s fresh honest draw, conditional on the public history. This class includes any prior mixture of disturbances by different players other than $i$.

**Theorem.** For total variation normalized as half the $\ell^1$ distance and affinity $\operatorname{aff}(Q,R)=\sum_h\sqrt{Q(h)R(h)}$,
$$
 \|Q-P\|_{\mathrm{TV}}
 \le\sqrt{2(1-\operatorname{aff}(Q,R))}
 \le\sqrt{2\|Q-R\|_{\mathrm{TV}}}.
$$
There is no dependence on the horizon, a minimum honest support, the probabilities of transitions, or the sizes of the action sets.

**Proof.** At each history write the four current joint action distributions as $x_i\otimes x_{-i}$, $y_i\otimes x_{-i}$, $x_i\otimes z_{-i}$, and $y_i\otimes z_{-i}$, respectively. The last defines an auxiliary probability law $S$. Choose versions of all conditional policies at unreachable histories arbitrarily and consistently, so each expression defines a full physical strategy. For every transcript $h$,
$$
 Q(h)R(h)=P(h)S(h).
$$
This follows by multiplying the step probabilities, including the common physical transition factors. It holds when some terms vanish. Thus $\operatorname{aff}(Q,R)=\operatorname{aff}(P,S)=a$. Coordinatewise,
$$
 Q-P=\sqrt Q(\sqrt Q-\sqrt R)+\sqrt P(\sqrt S-\sqrt P).
$$
Summing absolute values and applying Cauchy–Schwarz twice bounds the half norm by $\sqrt{2(1-a)}$. Finally $\sqrt{uv}\ge\min(u,v)$ proves the total variation bound. The rectangular affinity identity is the cut-and-paste principle for private randomization and fully observed transcripts. [Bar-Yossef, Jayram, Kumar and Sivakumar, Lemma 6.3](https://doi.org/10.1016/j.jcss.2003.11.006)

The same proof works for the complete stopped prefixes at any common bounded public stopping time. For infinite paths and total variation, apply the inequality at each finite prefix, observe that each pair's prefix TV is at most its full TV, and take the supremum over prefixes for the left side. Finite cylinder algebras generate the public path $\sigma$-field. Coarsening the recorded output before computing affinity need not preserve the rectangular identity.

**Uniform attribution over the strategy classes.** Let the public payoff $F(h)$ take values in an interval of length $D>0$. For each $\epsilon>0$, either there is no $i$-deviation with $\mathbb E_Q F\ge \mathbb E_P F+\epsilon$, or there exists a *single* public score $0\le t(h)\le1$ such that
$$
 \inf_{\epsilon\text{-profitable }Q}\mathbb E_Q t
 \;-\;\sup_{R:\ i\text{ honest}}\mathbb E_R t
 \ \ge\ \frac{\epsilon^2}{2D^2}.
$$
Indeed $|\mathbb E_QF-\mathbb E_PF|\le D\|Q-P\|_{\rm TV}$. The preceding theorem therefore gives the distance bound $\|Q-R\|_{\rm TV}\ge\epsilon^2/(2D^2)$ throughout both sets. At finite horizon, the set of $i$-deviation laws is convex compact: mixing laws corresponds to combining conditional $i$-policies with posterior weights at each reached history, or to linear sequence-form constraints. The same holds for the auxiliary class of rival coalitions, allowing all distributions on their joint current actions. The payoff halfspace preserves convexity and compactness. Apply finite-dimensional minimax to $\mathbb E_Q t-\mathbb E_R t$ on their product and the score cube. For each fixed $Q,R$ the supremum over the score cube is exactly their total variation. The score only describes statistics of an observed path and adds no public randomization to the game. It may depend on $N$, the profile, and the tested payoff.

**Consequence for hidden-type emulation.** Suppose two possible messages $u,v$ are to be conveyed using a block of any finite length under the same original honest design. For each message let controlling types $i\ne j$ implement it by changing only their respective private policies. Suppose the total variation between the two controlling types' full observable transcript laws is at most $\eta$ at each message. Each message law for type $i$ is within $\sqrt{2\eta}$ of the common honest law. Therefore the two message laws themselves have variation distance at most $2\sqrt{2\eta}$. If a public decoder can distinguish these messages with error at most $\delta<1/2$ under each, then $1-2\delta\le2\sqrt{2\eta}$. In particular exact nonrevealing emulation of two effective row commands is impossible, even using long blocks with adaptive physical actions.

## A sequential score with a square-root bound

There is an explicit positive score with exact expectation guarantees in both directions. For a finite block, fix any positive terminal quantity $W$ measurable from the public transcript. For *every* physically feasible prefix $h$, use backward honest evaluation $L(h)$, terminating at $L=W$; this also defines a positive value when $h$ has zero honest probability. For each publicly observed next own move $a_i$ compute
$$
 L_i(h,a_i)=\mathbb E_{x_{-i}(h),\,P(\cdot\mid h,a)}
                      [L(h,a,S')].
$$
Initialize $T=1$ and multiply it by $L_i(h,a_i)/L(h)$ at each step. Under every disturbance $R$ leaving $i$ honest, $T$ is a mean-one martingale because the honest marginal mean of $L_i(h,a_i)$ equals $L(h)$. Under every unilateral $i$-deviation $Q$, $L(h)/T(h)$ is a martingale: conditional on $h$ and the implemented $a_i$, the mean of the next $L$ is $L_i(h,a_i)$, for every deviating probability law on $a_i$. Consequently
$$
       \mathbb E_R T_{\rm end}=1,\qquad
       \mathbb E_Q[W/T_{\rm end}]=\mathbb E_P W .
$$
No rival policy, deviator model, or inference of the hidden command is needed to calculate the score.

Now run any $K$ consecutive finite public blocks, whose honest policies and payoff functions may depend on the starting public history. Let $F_b$ have conditional range of length at most $D>0$, and let $\mu_b$ be its honest expectation from the **actual** start of block $b$. Within the block use $W_b=\exp(\lambda(F_b-\mu_b))$. The honest moment $M_b$ satisfies $\log M_b\le\lambda^2D^2/8$ by Hoeffding's lemma. This bound also follows by differentiating the log moment generating function twice: its second derivative is the variance of a variable in an interval of length $D$ under exponential tilt, at most $D^2/4$.

Multiply all the public $T$ factors across successive blocks. Under $R$ this is one nonnegative martingale, so an alarm on first reaching $1/\delta$ has probability at most $\delta$. Under $Q$ the product of the reciprocal martingales normalized by each block's $M_b$ is also a mean-one martingale, including within the blocks. With probability at least $1-\delta$ under $Q$, at every endpoint $k\le K$ **before any alarm** one has
$$
 \sum_{b=1}^k(F_b-\mu_b)
 \le \frac{2\log(1/\delta)}{\lambda}
           +\frac{k\lambda D^2}{8}.
$$
Indeed the normalized reciprocal product is $\exp(\lambda\sum_{b\le k}(F_b-\mu_b))/(T_{\rm total}\prod_{b\le k} M_b)$. Bounding both the reciprocal product and the pre-alarm $T_{\rm total}$ by $1/\delta$ gives the displayed inequality. The nonnegative-martingale maximal bounds follow by stopping at the first crossing. Taking $\lambda=4\sqrt{\log(1/\delta)/K}/D$ makes the bound at most $D\sqrt{K\log(1/\delta)}$ simultaneously at all pre-alarm endpoints. If one includes a block interrupted by a crossing, its realized surplus can add at most one payoff range, regardless of its number of stages. Individual realized events do not require any new public randomization.

**Limit of the test.** A consequential discrepancy can first be observable only after physical commitment. At a live state let honest play be the all-zero action. A unilateral 1 can send play immediately to an absorbing reward of one for that player instead of zero. Once the actions are seen its identity is perfectly recognizable, but all pre-choice public observations coincide and the absorbing reward is irreversible. All subsequent block baselines reset to the already changed absorbing state and hence record zero further excess. Thus attribution of repeated within-block gains alone does not establish a uniform Nash strategy. It restricts transfers of hidden-information counterexamples in which a player must alter an entire public distribution while hiding which coordinate it controls.
