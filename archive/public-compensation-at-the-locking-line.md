# Compensation using an observed physical prize

This paper test gives an exact positive and negative result in a one-live-state deterministic game with one positive upper minmax. A player's current prize can change future compensation. When the other players can make the current award permanent, a publicly preassigned recipient can create a deviation that no future ledger payment repairs.

## An optional stopping game

At the live state, $A$ chooses a target $j\in\{B,C\}$ and a bit. Each rival chooses a guessed bit. The selected rival receives the current unit on a match, and $A$ receives it on a mismatch. Every player's own move also includes a Lock flag. If anyone locks, the current winner receives the prize forever starting on the current stage; otherwise the game repeats, paying today's prize to the actual winner. The extra absorbing states have categorical permanent rewards. All actual actions and rewards are public after the simultaneous move.

The live upper minmax vector is $(1/2,0,0)$. Player $A$ can lock immediately with a fresh fair bit. For the opposite bound both rivals can lock immediately with fair guesses. To cap either rival at zero, $A$ targets the other rival and locks. Nonnegativity gives the matching lower bounds for the two rivals.

The entire uniform equilibrium payoff set from live is
$$
 \bigl\{(1/2,\ q/2,\ (1-q)/2):0\le q\le1\bigr\}.
$$
Indeed $A$ can obtain at least $1/2$ with an immediate lock. Against any fixed opponents player $j$ can lock and guess the more probable $A$-bit conditional on being selected. Its expected permanent payoff is at least half its selection probability. Summing the two rivals' deviation bounds gives at least $1/2$. Since player payoffs sum to one at every horizon, every limiting equilibrium vector has the displayed form.

Conversely fix $q$. At every live history let $A$ choose $B$ with probability $q$ and choose a fresh fair bit given the target. Both rivals submit fresh fair guesses. Nobody locks. Conditional on every pre-action history and any current action of a single deviator, its expected current reward is exactly its displayed coordinate, and its expected reward forever upon using Lock is also that coordinate. Consequently each adaptive deviation has exactly the same expected average at every horizon as honest play. All locking at the first date with these marginals also gives an equilibrium since opponents' locks make absorption certain. The construction proves existence with either perpetual honest survival or immediate honest exit.

## A bound against publicly earmarking the next recipient

At a live public history $h$ before the next simultaneous moves write $q_j$ for the probability of selecting $j$, $a_j$ for the probability of $A$'s bit being one conditional on selecting $j$, and $b_j$ for the probability of $j$'s guess being one. Choose $a_j$ arbitrarily when $q_j=0$. Let
$$
 X=\max_j|b_j-1/2|,\qquad Y=\sum_jq_j|a_j-1/2|,\qquad D=X+Y .
$$
These definitions permit the bit, target, or guess to correlate with the same player's own Lock flag. They concern the current winner before conditioning on whether this round will survive. The players' current choices are independently randomized.

Player $A$'s best immediate locking action pays $1/2+X$ in expectation. The two rivals' best immediate locks pay $1/2+Y$ in total, across their separate unilateral experiments. The corresponding total honest expected continuation is always one. If $M(h)$ is the largest conditional probability of any particular current prize recipient, then
$$
  M(h)\le \tfrac12+2XY\le\tfrac12+\tfrac12D^2 .
$$
Indeed the conditional probability that a selected $j$ wins is $1/2+2(a_j-1/2)(b_j-1/2)$. Weight by $q_j$ for that rival's prize and sum the complementary events for $A$'s prize. The bound from $X,Y$ follows in either case, and the second inequality is the arithmetic–geometric mean inequality. Equality is possible in the local bound by selecting one rival surely and giving the bit and its guess the same upward bias, with the unused guess fair.

For any pre-action public stopping time $T$ occurring only while live, consider three deviations that follow honest play until $T$, then lock optimally. Set $T=\infty$ on paths where no intervention occurs. Coupling up to $T$ and summing the expected gains gives exactly
$$
 E\left[1_{\{T\le N\}}\frac{N-T+1}{N}\,D(H_T)\right].
$$
The honest remaining stage-payoff sum is $N-T+1$ at every reached history, however future compensation depends on today's events. If one profile is $\varepsilon$-Nash for all large horizons, take $N\to\infty$ in this bound of $3\varepsilon$, with the same profile. Applying it at the first time $M(h)\ge p$, for any $p>1/2$, proves
$$
 \Pr_\sigma(\text{ever reach a live history where } M(h)\ge p)
 \le \frac{3\varepsilon}{\sqrt{2p-1}} .
$$
In particular, publicly assigning the first date's actual winner with certainty costs at least $1/3$ regret at every horizon. Disclosure can arise from an arbitrary function of the previous physical prize history. This argument leaves room for publicly announced *probabilities* of future awards and for ordinary ex-post observation of every realized unit.

## A compensating account that does work

At each live date $t$ let $q_t$ be a public function of previous actual prize recipients. Let $A$ select $B$ with probability $q_t$ and use a fresh fair bit conditional on the target; both rivals guess with fresh fair bits and nobody locks. Specify the same rule following every live history. Assume $0\le q_t\le1$ and that under the honest law $q_t$ is a martingale. The full history filtration gives the same conditional-expectation test as the winner history because the subsequent rule depends only on that history. In this family the martingale condition is sufficient for exact Nash at every horizon, and necessary for the same fixed profile to have vanishing asymptotic regret.

For sufficiency attach the value $q_t/2$ to player $B$ while live and its actual permanent payoff after absorption. Against an arbitrary unilateral deviation of $B$, conditional on its current chosen guess, the honest bits and independent target give the usual current winner distribution. If it stays unlocked, the value at the next date thus has conditional expectation $q_t/2$ by the ledger's martingale identity. If it locks, its conditional expected permanent payoff is exactly $q_t/2$. The expected current reward equals the same amount in either case. Histories of winners so reached already lie in the honest winner support, even when the deviator has chosen other guesses, because a changed guess cannot change the conditional winner law. This proves that the account remains a martingale under each deviation and its expected reward at every date is its initial value. Use $(1-q_t)/2$ for $C$. Under any deviation by $A$ its own live value is the constant $1/2$ and the fair guesses suffice, whatever it does to the rivals' future account. Thus arbitrary behavioral deviations, including horizon-dependent stopping, cannot improve any horizon payoff.

Conversely, let $T_B,T_C$ be any bounded public pre-action stopping times on the honest all-live path. Player $B$ can follow until $T_B$ and lock for expected permanent share $E q_{T_B}/2$ and $C$ can secure $(1-Eq_{T_C})/2$. The two deviations may use different stopping times. Summing their gains and letting $N$ tend to infinity removes their bounded prefixes. The two rivals' honest total is exactly $1/2$ at every horizon. Hence a fixed uniform $\varepsilon$-profile satisfies
$$
 \sup_{T_B}E q_{T_B}-\inf_{T_C}E q_{T_C}\le4\varepsilon .
$$
When the regret tends to zero for this fixed profile, all bounded stopping expectations equal $q_1$. Compare $T=t$ against the time that uses $t+1$ on any event in the pre-action history at $t$ and $t$ otherwise. This gives the conditional martingale identity.

There is an exact quantitative converse. Write $S=\sup_T E q_T$, $I=\inf_T E q_T$ over bounded stopping times for the public winner history, and $a_N=N^{-1}\sum_{n\le N}E q_n$. The optimal $N$-stage payoffs tend to $S/2$ for $B$ and $(1-I)/2$ for $C$. For example an arbitrary $B$ deviation with possibly randomized first lock $\tau$ has expected average $(2N)^{-1}\sum_{n\le N} E q_{\tau\wedge n}$, extending the winner process hypothetically after the lock as needed. For each fixed $n$ the stopped expectation lies between $I$ and $S$. Indeed, each date's probability of stopping conditional on reaching that winner history defines a randomized stopping rule there. A decision to continue leaves the next winner distribution unchanged even conditional on the raw past and the deviator's current guess. Thus one can reproduce the stopped winner law using fresh auxiliary randomization at each winner history. Fixing the auxiliary tape gives ordinary bounded stopping rules and preserves the bounds by averaging. Conversely every bounded stopping time gives its own expected mark up to a vanishing prefix cost. Taking its supremum or infimum gives the asserted optimal-payoff limits. Since honest rivals receive $a_N/2$ and $(1-a_N)/2$, the exact limiting superior of maximal player regret is
$$
 \tfrac12\max\{S-\liminf_N a_N,\ \limsup_N a_N-I\}.
$$

For example take any $0<\eta\le1$. Starting at $0<q<1$, lower the next entitlement to $q-\eta q(1-q)^2$ after $B$ wins, raise it to $q+\eta q^2(1-q)$ after $C$ wins, and leave it at $q$ after an $A$ win. The three honest winner probabilities are $q/2$, $(1-q)/2$, and $1/2$, so the increments have zero conditional mean and the updated value stays in $[0,1]$. This is an actual compensation for previously realized physical prizes. Announcing the next award with high confidence would instead expose the stopping gain above.

Every division of the rivals' half-share is an attainable uniform equilibrium payoff and nonconstant public ledgers work. Outside this game the open issue is to find physical safe or exiting prescriptions that protect each player's continuation account when it deviates, while producing the mean promised by the account. Positive minmax for a single actor has not supplied these prescriptions for arbitrary menus. An independent reader reconstructed the stopping-line test, the sharper $4\varepsilon$ converse and the exact scalar stopping-value formula. No solver or Lean process was launched.
