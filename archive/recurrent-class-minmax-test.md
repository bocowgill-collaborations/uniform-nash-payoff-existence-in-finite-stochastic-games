# A recurrent-class test for a stationary uniform Nash payoff

Consider a finite constant-sum stochastic game with independent behavioral randomization and publicly observed states and actions. Write $m_i(s)$ for player $i$'s physical uniform upper minmax against independent opponents. A deterministic joint policy fixes one pure action tuple per state. For a closed recurrent class $K$ of its finite Markov chain, let $b_i(K)$ be the mean stage reward under the unique invariant probability on $K$.

**Criterion.** Suppose every deterministic joint policy and every one of its recurrent classes satisfies

$$
 b_i(K)\le\max_{s\in K}m_i(s)\qquad\text{for each }i.
$$

Then every joint limit of stationary discounted Nash products and their payoffs as the discount vanishes supplies a stationary profile $x$ and payoff $v$ with honest expected averages tending to $v$ from all states and maximal Nash regret tending to zero. The very same $x$ works at every accuracy against arbitrary horizon-specific behavioral deviations, including off-path deviations.

**Proof.** Compactness gives a joint limit $(x,v)$. Discounted Nash payoffs dominate discounted upper minmaxs, so $v_i\ge m_i$ by uniform minmax convergence. Taking limits in the statewise discounted deviation inequalities gives

$$
   P_{d_i,x_{-i}}v_i(s)\le v_i(s)
$$

for every pure action $d_i$ at every state $s$. Against the fixed stationary rivals consider any pure stationary policy of player $i$. By superharmonicity, $v_i$ is constant on each recurrent class $K$ of the resulting chain: averaging the nonnegative Bellman differences in its positive invariant law makes every difference zero there, and the finite irreducible maximum principle applies.

The mean $i$-reward of this chain on $K$ is at most that common price. Indeed take the cooperative finite MDP on $K$ permitting at each state only pure joint tuples in the support of the prescribed product with this deviation. Every such tuple keeps the chain in $K$. A deterministic stationary maximizer of the long-run $i$-reward in this MDP attains a gain at least the mean of the original mixed chain. Its recurrent classes $K'\subseteq K$ have means bounded by $\max_{K'}m_i\le v_i|_K$ by the hypothesis; extend this policy arbitrarily outside $K$ to apply the test. This also bounds its gains from transient states. Hence from each original start the fixed response's mean is at most the expected recurrent price eventually reached, which is at most $v_i(s)$ by superharmonicity.

Against the fixed $x_{-i}$ a finite-MDP Blackwell selector attains the limit of the best finite-horizon average payoffs, with an $O(1/N)$ finite-horizon error. This bound includes every behavioral deviation depending on $N$. Applying the stationary-response bound above to that selector therefore bounds those best payoffs by $v_i(s)+O(1/N)$. In particular the honest limiting gain is at most $v_i(s)$ in each coordinate. Both the honest gains and $v(s)$ sum to the same constant, so all honest coordinates equal their respective limits $v_i(s)$. Fixed-chain Cesàro convergence and the finitely many states give the uniform thresholds. [Upper minmax convergence](https://ratio.huji.ac.il/files/dp295.pdf) · [Finite-MDP gain and bias bound](private-deadline-smoothed-mdp.md)

## Restricting the policies tested

Let $Q(s)$ be the convex hull of the payoff vectors from all deterministic stationary joint policies started at $s$. Every discount-limit payoff vector lies in $Q(s)$ by support-function comparison with the cooperative finite MDP at every linear weight. At state $s$ retain a product $z$ if there is some $w\in Q(s)$ with

$$
  w_j\ge\max\{m_j(s),\max_{d_j} P_{d_j,z_{-j}}m_j(s)\}
      \qquad\text{for all }j .
$$

Here $P$ applied to a value is the expected next-state value. The limiting products $x(s)$ are retained, using $w=v(s)$ and the preceding inequalities. In the criterion for player $i$ it consequently suffices to test deterministic joint policies using at each state $s$ only tuples $(d_i,a_{-i})$ for which $a_{-i}$ belongs to the support of the rival part of some retained $z$. The choice of $d_i$ is unrestricted. In the restricted MDP argument above these are precisely upper bounds on the allowed support sets. A choice outside $K$ for the extension always exists, since a limiting discounted Nash product is retained at each state. Testing affordability of individual realized pure tuples in place of the actual mixed product would not preserve the required supports.

## Example with a recurrent starting state and several individually rational payoffs

There are four players $A,B,C,D$ and two live states $a,b$. At $a$, $A$ can Continue to $b$ or Exit with permanent prize $(1/2,0,1/2,0)$. At $b$, $B$ can Continue to $a$ or Exit with permanent prize $(0,1/2,1/2,0)$. Each Continue pays $(1/2,1/2,0,0)$. With these moves alone, the live floors at $a$ are $(1/2,0,0,0)$ and at $b$ are $(0,1/2,0,0)$. Each owner can exit for its floor; the other owner can be held to zero by this exit, and perpetual continuation holds $C,D$ to zero. The owners' rewards never exceed $1/2$. The sole possible live recurrent class is the alternating pair, whose mean equals the vector of coordinatewise maxima of the two floors. Absorbers satisfy the test identically. Yet $Q(a)\cap\{w\ge m(a)\}$ includes the entire segment from $(1/2,1/2,0,0)$ to $(1/2,0,1/2,0)$. Both endpoints occur as uniform equilibrium payoffs, by both owners continuing or both exiting at their respective states.

The following additions separate the restricted test from the unrestricted one. At $a$ let $A$ also choose Risk or Park and let $D$ simultaneously choose Wait or Claim. $D$'s move affects only Risk. Risk/Wait returns to $a$ with single-stage prize $e_C$, and Risk/Claim absorbs at $e_D$. Park enters a transient state $t$ where $A$ chooses permanent $e_B$ or $e_C$. Give the finitely many transition dates of Park and the choice at $t$ the same bounded constant-sum reward $(1/2,1/2,0,0)$. The live floors remain exactly as above and $m(t)=0$ coordinatewise. The original individually rational segment remains.

Every path pays $A$ at most $1/2$ per date. Positive limiting reward for $D$ requires entering permanent $e_D$, where $A$ earns zero. Hence every $w\in Q(a)$ with $w_A\ge1/2$ has $w_D=0$. At $a$ the expected successor floor from a unilateral $D$ Claim is $z_A(\mathrm{Risk})$. Thus no retained product has positive Risk probability. The unrestricted test fails for $C$ on the Risk/Wait self-loop at $a$, whose mean for $C$ is one against floor zero. In the restricted test, for every $i\ne A$ that self-loop is unavailable because Risk is outside the rival support. Every other possible live recurrent class is the old alternating pair. For $i=A$ any class containing $a$ already has $A$'s mean at most $1/2=m_A(a)$. The test passes for all four players. Merely requiring the successor caps to sum to at most one would fail to exclude Risk: at $z_A=(1-p)\mathrm{Park}+p\mathrm{Risk}$ with $D$ waiting, the caps are $(1/2,0,0,p)$, which pass that sum test for $0<p\le1/2$.

The [singleton individual-rationality test](efficient-security-at-one-start.md) identifies an efficient root minmax. Here the root may have multiple equilibrium payoffs. The [earlier freezing criterion](flat-endpoint-discount.md) characterizes equality of the honest frozen gain with a discounted limit via a branch-dependent recurrent drift. In general it then adds public deviation alarms and minmax continuations. The present sufficient test instead bounds recurrent gains in *unilateral* finite MDPs and yields a fully stationary profile with no alarm. No general proof for FC #7957 or external priority claim follows. This is a paper argument; no computation or Lean build was used.
