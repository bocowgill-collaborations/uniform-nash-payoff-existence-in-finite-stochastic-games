# Concurrent reachability and positive recursive games

Source audit, November 29, 2026. The memoryless existence assertion for multiplayer concurrent reachability is **false**. The literature contains a proof correction, and a five-state instance follows from a 1997 game. Neither fact refutes existence for unrestricted behavioral profiles in FC #7957.

## Which result was claimed?

The October 2003 Berkeley report defines a strategy on public state-action histories and a memoryless strategy as one mixed action per state. Section 2 tests a profile at an initial state against *all* unilateral strategies. Section 3, Theorem 1 asserts that in every finite concurrent game with individual reachability sets, for every positive accuracy, there is an approximate Nash equilibrium at every initial state and that a memoryless profile suffices. The proof seeks common selectors for all starting states. The payoff is the probability of ever visiting the player's target set, with no discount and no finite horizon. The failure below occurs at a single designated start. The conference version appeared in CSL 2004, LNCS 3210, pp. 26–40, DOI 10.1007/978-3-540-30124-0_6. [Berkeley report, §§2–3](https://www2.eecs.berkeley.edu/Pubs/TechRpts/2003/Archive/CSD-03-1281.pdf) · [Conference publication](https://doi.org/10.1007/978-3-540-30124-0_6)

The author's publication list flags the error beside the CSL entry. The erratum identifies an omitted dependence of a continuity constant on the discount parameter and explicitly withdraws the proof of multiplayer concurrent approximate equilibrium existence. It preserves separate turn-based and lower-bound results. The 2005 report on upward-closed objectives invokes the 2004 result in its own Lemma 8. A paragraph of the MFCS 2026 paper repeats the memoryless existence claim as a citation to [16], the CSL paper. It supplies no independent proof of that claim. The September 2026 preprint of Rajasekaran, Raskin and Vardi, §§2–3 and 8, gives the relevant stationary definition with arbitrary behavioral deviations and specifically asks whether such equilibria always exist without payoff constraints. [Publication list and erratum](https://pub.ista.ac.at/~kchatterjee/byyear.html) · [Erratum](https://pub.ista.ac.at/~kchatterjee/errata-csl04.pdf) · [Upward-closed objectives, §§3–4](https://www2.eecs.berkeley.edu/Pubs/TechRpts/2005/Archive/CSD-05-1407.pdf) · [MFCS 2026, §1 and ref. 16](https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.85/LIPIcs.MFCS.2026.85.html) · [Rajasekaran–Raskin–Vardi, arXiv v1](https://arxiv.org/html/2609.04396v1)

## The failed estimate

Berkeley Lemma 1 asserts $v-v^\beta\le\beta$ for an MDP whose reward is reaching a target and whose killed version independently stops with probability $\beta$ at each step. A deterministic two-step path to a target has values $1$ and $(1-\beta)^2$, so the claimed difference bound fails for every $0<\beta<1$. Lemma 4 applies Lemma 1 to the deviator's MDP obtained by fixing rivals at their equilibrium of the very same killed game. Even reverting to ordinary pointwise convergence of these values does not suffice since those rivals may vary with $\beta$. If each stage reaches the target with positive chance $p$ while otherwise restarting, then
$$
 v=1,\qquad v^\beta=\frac{(1-\beta)p}{\beta+(1-\beta)p}.
$$
For $p=\beta^2$ the latter tends to zero. Such a hazard can arise by changing just a rival's mixing probability in a fixed game. This calculation isolates the quantitative mistake without any numerics. [Berkeley report, Definition 1 and Lemmas 1 and 4](https://www2.eecs.berkeley.edu/Pubs/TechRpts/2003/Archive/CSD-03-1281.pdf)

## A finite reachability counterexample to the memoryless assertion

Use the three-player game of Flesch, Thuijsman and Vrieze, §2. At the single active state each player independently chooses Continue or Quit. If the quitting set is empty, repeat at zero stage reward. The following table gives the permanent prize when the quitting set is nonempty, using the players' published ordering. Their Theorem 3.2 rules out a sequence of stationary $\varepsilon_k$-equilibria with $\varepsilon_k\downarrow0$, even when the permitted test deviations are pure stationary best replies. Their Theorem 3.3 gives a three-period Markov equilibrium. [Flesch, Thuijsman and Vrieze (1997), pp. 305–310](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf)

| Quitters | Prize |
| --- | --- |
| 1 | (1,3,0) |
| 2 | (0,1,3) |
| 3 | (3,0,1) |
| 1 and 2 | (1,0,1) |
| 2 and 3 | (1,1,0) |
| 1 and 3 | (0,1,1) |
| All three | (0,0,0) |

Build a concurrent reachability game with a single active state and four absorbing states $t_1,t_2,t_3,d$. Player $i$'s entire target set is $\{t_i\}$. All Continue returns to the active state. For each nonempty quitting set $Q$, draw $t_i$ with probability $r_i(Q)/4$ and otherwise draw $d$. This is a rational transition kernel since all coordinates are nonnegative and all row sums are at most four.

At each date there is just one pre-absorption public history, consisting of previous all-Continue actions. The pre-absorption behavioral strategies in the two games correspond, also when strategies observe only states, and a memoryless profile at the active state corresponds exactly to an FTV stationary profile. Choices after absorption have no payoff effect. Conditioning on the first quitting set proves for every profile, including every unilateral deviation, that $\Pr(\text{reach }t_i)=\gamma_i/4$, where $\gamma_i$ is the original expected undiscounted payoff. Never quitting pays zero on both sides. Thus if the new game admitted memoryless $\varepsilon$-equilibria for every $\varepsilon>0$, the original game would have stationary $4\varepsilon$-equilibria for every $\varepsilon>0$, contradicting Theorem 3.2. In particular some *positive rational* accuracy suffices to rule out all memoryless profiles. This construction alone does not compute a numerical threshold. It gives a negative answer to the unconstrained universal question raised in the September 2026 preprint, even with three binary-action players, five states, and disjoint singleton targets. No realizability complexity classification follows. The source game is due to Flesch, Thuijsman and Vrieze. No priority is asserted for translating its rewards into hitting probabilities.

## Why an unrestricted reachability proof would matter for FC

The same lottery works in every finite positive recursive game: live rewards are zero and fixed absorbing vectors $r(f)$ are nonnegative. Choose $C>0$ at least the largest coordinate sum at any absorbing label and assign disjoint terminal winners with probabilities $r_i(f)/C$, keeping the remaining probability for a null terminal. Nature draws only on a true absorption, after the last payoff-relevant decision. Accordingly an unrestricted reachability $\eta$-equilibrium would give terminal-payoff regret at most $C\eta$ in the recursive game.

For any fixed profile, the expected $N$-stage nonnegative recursive payoff tends to its expected terminal reward and never exceeds it (a bounded reward on the entry date can separately cost $O(1/N)$). For a fixed reachability equilibrium the honest convergence holds uniformly over the finite set of starts and players. For *every* deviation, including one chosen after seeing $N$, the finite-horizon upper bound is its own eventual payoff. Consequently a single profile at accuracy $\eta$ serves every sufficiently large $N$, with regret at most $C\eta$ plus the honest convergence error. If a reachability result is stated for separate initial states, select the profile by the publicly known start. Compactness of the finitely many honest payoff coordinates along $\eta\downarrow0$ fixes the required vector. Conversely, uniform recursive equilibrium gives terminal equilibrium by fixing each deviation and passing its inequality to $N\to\infty$. This proves the bridge for positive recursive games; the false stationarity assertion supplies no unrestricted existence result. The FTV cyclic profile itself survives the transformation.

The terminal lottery and horizon comparison were independently reconstructed on paper. No solver or Lean build was used.
