# When an absorbing game can generate a jointly controlled public bit

Consider a finite game with one live state. At every live date the players independently choose actions given the public history. The public observations are the joint action and the next physical state. A pure action tuple $a$ causes absorption with probability $h(a)$. Conditional on surviving, the next state is the same live state. Multiple absorbing labels are allowed. A **safe square** consists of two distinct actions for player $i$, two for a different player $j$, and one fixed action for everyone else, such that each of the four tuples has $h(a)=0$.

A sampling protocol consists of ordinary behavioral prescriptions and a deterministic public rule producing 0, 1, or failure. It can stop after seeing a joint action and its successor. Absorption ends the sampling experiment and its label can determine its output. An infinite play without output counts as failure. Write $q$ for the honest probability of absorption before or on the stage ending the sampler. A successful bit requires $q$ tending to zero and honest probabilities of 0 and 1 tending to $1/2$. For each $b\in\{0,1\}$, the supremum over any one player's unilateral behavioral deviations of the increase in the unconditional probability of output $b$ must tend to zero. A player may force a publicly observed failure without gaining credit for either label. Deviations may change when the sampler finishes.

**Theorem.** Such a sequence exists if and only if there is a safe square. With a safe square one actual simultaneous stage suffices. In its absence, let $p$ be the honest probability of output 1, and let $\delta$ bound the gain in that probability for each unilateral deviation. Put $n$ equal to the number of players and let $\beta$ be the smallest strictly positive pure absorption probability, or 1 if all moves are safe. Then every protocol satisfies
$$
p(1-p)\ \le\ \tfrac52 n\delta+
\left(1+\frac{4\binom n2}{\beta}\right)q.
\tag{1}
$$
In fact (1) only needs control of upward changes in the probability of output 1 for deviations with honest-likelihood ratio bounded above by two.

**First-order variation.** Pad the stopped public history with deterministic dummy moves. Let $F$ indicate output 1 and let $U_t$ be its conditional probability before stage $t$. The public path determines $F$, so the bounded martingale converges to $F$ in $L^2$. At a live, uncompleted history $H_t$, put $f(a)=E[F\mid H_t,a]$. On unsupported tuples define any missing values in $[0,1]$. The conditional projection of $U_{t+1}-U_t$ onto player $i$'s sampled action is
$$
 Z_{it}=E[F\mid H_t,a_i]-U_t.
$$
Every $i$ has $\sum_t E Z_{it}^2\le5\delta/2$. Here are the details of the [own-action likelihood argument](own-action-occupation.md). For each finite $T$, stop the sum $S=\sum Z_{it}$ at its first absolute crossing of 1 or at $T$. The density martingale $1+S/2$ lies in $[0,2]$ because every increment has magnitude at most 1. It is implemented by player $i$ tilting only the current own action probabilities by the ratio of consecutive densities, then reverting to honest play after stopping. At a zero-density history the choice has no effect. Independence preserves every rival action distribution and the physical transition law. The deviation's gain is $\tfrac12 E[FS]=\tfrac12 E[S^2]$, by conditioning on the pre-action history and the sampled own action at each unstopped date. Thus $E[S^2]\le2\delta$ and the probability of a crossing by $T$ is at most $2\delta$. Given its crossing history through the full stage, the remaining expected squared projections are bounded by the remaining martingale variation, at most $\operatorname{Var}(F\mid H)\le1/4$. Isometry for the stopped martingale bounds the entire own-action energy through $T$ by $2\delta+2\delta/4$. Pass to the limit. This argument covers arbitrary termination rules and infinite sampling.

**Interaction variation.** Fix a live sampling history. In the product law of the players' current actions write $f=\sum_{J\subseteq I} f_J$ for its orthogonal decomposition by coordinate subsets. Explicitly its summands are $\prod_{i\in J}(\mathrm{Id}-E_i)\prod_{i\notin J} E_i f$, where $E_i$ averages over coordinate $i$, holding the others fixed. The singleton summands are precisely the own-action projections just bounded.

Write $A$ for the sampled tuple. Redraw coordinates $i,j$ independently with their own prescribed laws, and call the three substitutions $A^i,A^j,A^{ij}$. Let $D_{ij} f=f(A)-f(A^i)-f(A^j)+f(A^{ij})$. Successive independent redraws give
$$
 E(D_{ij}f)^2
  =4\|(\mathrm{Id}-E_i)(\mathrm{Id}-E_j)f\|_2^2
  =4\sum_{J\supseteq\{i,j\}}\|f_J\|_2^2.
$$
The first identity follows by applying the independent-copy variance identity successively in coordinates $i$ and $j$. When either coordinate stays unchanged, the difference vanishes. Otherwise the four tuples form a square. If there is no safe square, at least one of them has positive absorption probability. All four have the same product marginal law. Each mixed difference has magnitude at most 2. Writing $h(x)=E[h(A)]$, the union bound gives
$$
 E(D_{ij}f)^2\le16\Pr(h(A)>0)\le16 h(x)/\beta.
$$
Each component of order at least two occurs in at least one of the pair sums. Hence their combined conditional variance is bounded by $4\binom n2 h(x)/\beta$. The remaining conditional variance from the physical successor after the joint action is at most $h(x)$. For fixed $a$, compare $U_{t+1}$ with its value on the unique surviving successor. They differ by at most one and only on absorption. If $h(a)=1$, choose any reference in $[0,1]$. This also allows an output chosen immediately on absorption.

The martingale isometry sums these three orthogonal contributions. The sum of expected one-stage absorption hazards before the sampler terminates is $q$, since a play can be absorbed only once. Together with the first-order bound this proves (1). In particular a fair limiting output cannot have both errors vanish.

**Construction.** In a safe square the two selected players independently play a fair bit once. The other players take their fixed actions. On the square announce the XOR of the two bits. On any observed unsupported action declare failure. Under honesty the bit is exactly fair and absorption probability is zero. A supported choice by one player against the other player's independent fair bit gives either label with probability exactly one half. An unsupported choice yields neither label. This verifies both unconditional deviation bounds against every behavior. The same prescription may be restarted at the live state.

**Application and boundary.** In the L-shaped binary example $00,10,01$ survive surely and $11$ absorbs. Each player individually has two safe choices at $00$, but (1) precludes generating a jointly controlled fair bit with vanishing physical losses. The argument applies equally to dilute trials, asynchronous schedules and arbitrarily long experiments. It identifies exactly when independent moves can supply this kind of public lottery in the one-live-state model. A particular game may implement an equilibrium with a payoff-dependent signal whose probabilities a player can influence. No conclusion about the nonexistence of an ordinary equilibrium follows from (1). The result and the constants were checked independently on paper. The [Lean likelihood lemma](OwnMoveLikelihood.lean) covers the finite first-order tilt. The square argument and the public-lottery theorem have not been formalized.
