# A five-state concurrent reachability game with sharp stationary regret

There is one live state, one absorbing target $f_i$ for each of three players, and one absorbing loss state $f_0$. Each live player chooses wait or quit simultaneously using independent behavioral randomization. Player $i$ maximizes the probability of ever reaching its singleton target $f_i$. If everyone waits, the game remains live. For a nonempty quitting coalition $J$, enter $f_i$ with probability $r_i(J)/4$ and $f_0$ with the remaining probability, according to this table.

| $J$ | $r(J)$ |
|---|---|
| $1$ | $(1,3,0)$ |
| $2$ | $(0,1,3)$ |
| $3$ | $(3,0,1)$ |
| $12$ | $(1,0,1)$ |
| $23$ | $(1,1,0)$ |
| $13$ | $(0,1,1)$ |
| $123$ | $(0,0,0)$ |

The row sums are $4,2,0$ for coalitions of size $1,2,3$, respectively. Targets are genuinely disjoint. Perpetual waiting reaches none of them. The terminal lottery is a physical state transition drawn after all strategic play ends. Under every behavioral profile, including every unilateral deviation, player $i$'s reachability probability is exactly one quarter of the expected receipt $r_i$ at the first quit with zero on perpetual waiting.

**Proposition.** From the live state the infimum, over randomized memoryless profiles, of the maximum unilateral reachability gain is $1/24$. Every memoryless profile has gain strictly greater than $1/24$. An ordinary three-period profile is an exact equilibrium with reachability probabilities $(1/4,1/2,1/4)$.

The unscaled quitting table and the qualitative stationarity and cyclic equilibrium conclusions are those of Flesch, Thuijsman and Vrieze, §2 and Theorems 3.2–3.3. The sharp infimum is calculated below. [Flesch, Thuijsman and Vrieze, *Cyclic Markov Equilibria in Stochastic Games*, International Journal of Game Theory 26 (1997), 303–314](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf)

## All behavioral responses to a memoryless profile

Use the unscaled units until the final division by four. Write $x,y,z$ for the quitting probabilities of players 1, 2, 3 at each visit to the live state. For player 1 the rival quit probability is $u=y+z-yz$. Its immediate quit yields $Q=1-z$. For $u>0$, waiting forever yields $B=z(3-2y)/u$. Indeed, player 3 alone pays three, players 2 and 3 together pay one, and player 2 alone pays zero. Waiting up to date $n$ and then quitting pays
$$
 [1-(1-u)^{n-1}]B+(1-u)^{n-1}Q .
$$
Before absorption there is precisely one public history at each date. An arbitrary behavioral alternative can be sampled as a private planned first quit date independent of rivals' draws. The exact best response value is thus $\max(B,Q)$. If $u=0$ the rivals always wait and a finite planned quit pays one, with zero if no one ever quits.

Put $h=1-(1-x)(1-u)$. For $u>0$ the honest expected payoff is $[xQ+(1-x)uB]/h$ by conditioning on the first nonempty event. Therefore, writing
$$
 D=u(B-Q)=z(2+z)-y(1+z^2),
$$
the gains from waiting forever and quitting immediately are respectively
$$
 \frac{xD}{hu},\qquad -\frac{(1-x)D}{h}.
$$
Cyclic relabeling gives both formulas for each player. No extra dependence on private stopping rules can yield more than the larger of these two gains.

## The sharp lower bound

Let $R$ be maximal unscaled regret. At $x=y=z=0$, quitting immediately gains one. Otherwise set $S=x+y+z>0$ and $(a,b,c)=(x,y,z)/S$. Rotate labels so that $a$ is the largest coordinate. If $b=c=0$, player 3 gains one by quitting immediately while player 1 otherwise quits alone, so take $b+c>0$. Since $D\ge 2z-y$ and $h\le S$, $u\le y+z$, the waiting gain gives
$$
 R\ge a\frac{2c-b}{b+c},\qquad R\ge b\frac{2a-c}{a+c}\ge b/2 .
$$
The first inequality for a negative right side follows from $R\ge0$. For player 3's quitting gain, $-D_3=x(1+y^2)-y(2+y)\ge x-3y$, whence $R\ge(1-z)(a-3b)$ whenever $a\ge 3b$.

Suppose $R\le1/6$. Then $b\le1/3$. The first inequality rearranges to $(2a-1/6)c\le(a+1/6)b$. Since $a\ge1/3$, it gives $c\le b$. Substituting this into the second inequality and using $a+c=1-b$ yields
$$
 R\ge\frac{b(2-5b)}{1-b}.
$$
The right side is strictly larger than $1/6$ whenever $1/10<b<1/3$, since $30b^2-13b+1=30(b-1/10)(b-1/3)$. If $b\le1/10$, then $a\ge4/5$ and $z=cS\le c/a\le1/8$ since $x=aS\le1$. Player 3's quitting gain is at least $(7/8)(1/2)=7/16$. The only possibility left is $b=1/3$. Equality in $R\ge b(2a-c)/(a+c)\ge b/2$ then forces $c=a$, so $a=b=c$.

For equal quitting probabilities $x=y=z=t>0$, $D=t(1+t-t^2)>0$. The exact maximal gain, from waiting forever, equals
$$
 R(t)=\frac{1+t-t^2}{(3-3t+t^2)(2-t)} .
$$
For $0<t\le1$ the numerator is at least one and the denominator is strictly less than six. This excludes $R\le1/6$ also in the equal case. As $t\downarrow0$ the gain tends to $1/6$, so the infimum is sharp. Dividing by four proves the memoryless reachability assertion. In particular no randomized state-only profile is an $\varepsilon$-Nash equilibrium when $\varepsilon\le1/24$.

## A genuine strategy using three dates

On dates $1,2,3$ modulo three the designated player $1,2,3$, respectively, quits with probability $1/2$ and the other two wait. The initial unscaled values are $(1,2,1)$, with the other two phase vectors obtained by cyclic rotation. These satisfy the one-step recursion by direct substitution, and every honest three-date block survives with probability $1/8$, so they are the actual terminal values. At the first phase player 1's quit and wait both pay one. Player 2's immediate quit pays $1/2$ compared with the prescribed two. Player 3's quit pays one compared with its prescribed one. Rotation gives every phase comparison. Each player faces two rival attempts in every three-date block, so the probability of surviving $k$ blocks under any unilateral behavioral deviation is at most $4^{-k}$. Iterating the one-step comparisons bounds all behavioral payoffs. This proves exact Nash at the live state. At the four absorbing states there are no further strategic choices.

If target indicators are paid as stage rewards at absorbing states, the difference between the first-$N$ average and the terminal reachability probability is bounded by a common constant divided by $N$ under this period-three profile and every unilateral deviation, by the same geometric block estimate. Conversely each fixed stationary prescription and fixed deviation has limiting expected average equal to its reachability probability by bounded convergence. Thus the example also excludes arbitrarily accurate stationary uniform profiles under the FC evaluation. It supplies an ordinary equilibrium with unrestricted behavioral strategies and leaves FC #7957 open.

## Formal verification

[ReachabilityStationaryGap.lean](ReachabilityStationaryGap.lean) verifies the identity for the endpoint difference, the impossibility of all three necessary cleared regret comparisons at unscaled regret $1/6$ after rotating a positive largest hazard into the first position, and the strict lower bound and limit $1/24$ for the symmetric positive-hazard formula. Zero rival hazards are permitted in the cleared comparison. The game representation, the conditional stopping-date calculations, the cyclic relabeling, the all-wait case and the physical period-three equilibrium are proved above on paper. An independent reader reconstructed the constants, boundary cases, and the correspondence from the paper to the Lean statements.

The four exported declarations `difference_identity`, `endpoint_gap`, `equal_strict` and `equal_limit` each have precisely the transitive axioms `propext`, `Classical.choice` and `Quot.sound`. Lean 4.33.1 checked the source with warnings as errors against mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Final source SHA-256 `e38aa0f40bdf16315d03fd47e6f2257dff48660d5df2e82eb2f2903af0d5dd95`. Run `python3 replay_lean.py --project "/path/to/formal-conjectures" --source ReachabilityStationaryGap.lean --log reachability_stationary_gap_replay.jsonl` from this directory. The [replay records](reachability_stationary_gap_replay.jsonl) include the initial memory-cap exit on a broad import, the subsequent linter diagnostics, and the clean final replay using focused imports, one thread, 55 CPU seconds, 75 wall seconds and a 2200 MB Lean limit.
