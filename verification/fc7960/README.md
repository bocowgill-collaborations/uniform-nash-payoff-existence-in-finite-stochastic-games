# Verification for the FC #7960 campaign

The [degree argument](../../docs/uniform-subgame-perfection-safe-degree.md) proves the unrestricted Cesàro target for the strict five-player benchmark. The [five-player replays](#exact-false-returns-in-first-exit-relaxations) check exact rational witnesses for limits of proposed edge constraints.

## Guard-loss game

Run the following from the repository root using Python 3.10 or later with its standard library.

~~~sh
python3 -B verification/fc7960/guard_rotation.py
~~~

The [self-contained verifier](guard_rotation.py) stores the 233-symbol backward word and the exact decimal center. It uses outward integer intervals at precision $10^{-380}$, the derivative of the return map and a rational inverse to certify a zero inside a box of radius $10^{-185}$. The checks also certify all supports, waiting inequalities, collision probabilities and a lower bound on rival hazard over four rotations. The resulting period is 932. The [proof and full encoding](../../docs/uniform-subgame-perfection-guard-rotation.md) give the history and horizon comparisons for the guard-loss table at $M=3600$ and every $L\ge258$, including $L=M$. The guard's prize for joining a singleton differs from that of the strict benchmark.

For $L=1$ the [rational replay](../../docs/uniform-subgame-perfection-guard-trap.md#rational-replay) uses Python's standard library. It checks the arithmetic for two specified quotes in the [backward trap proof](../../docs/uniform-subgame-perfection-guard-trap.md). The exclusion concerns neighborhoods of these quotes. Other starting prices remain available.

## Exact period-two test for the repaired quitting table

The [paper proof](period2-proof.md) excludes stationary and two-phase profiles for the repaired four-player table, with terminal regret bounded away from zero within this class. The game has arbitrarily accurate all-history equilibria by [Schiffner's chain extension](../../docs/uniform-subgame-perfection-quitting-chains.md). This directory also preserves a separate exploratory solver run on the proper exact two-phase test with overlapping supports.

## Polynomial constraints

Use the [repaired table](../../archive/four-player-test.md#the-repaired-table-is-also-positive) with cyclic positions \(0,1,2,3\) corresponding to players \(1,3,2,4\). Opposite positions are partners. A phase support mask uses bit \(i\) for position \(i\). Use two supports of sizes at least two that have nonempty intersection. Rotation of positions and exchange of phases preserve all the constraints, so use the lexicographically least pair in each orbit.

Write \(x_{tj}=p_{tj}/(1-p_{tj})\) for the odds in phase \(t\), positive on the guessed support and zero otherwise. The absence of certain quitters follows from the joining comparisons in the paper proof. The union of the two supports has size at least two, so under every unilateral deviation a repeating pattern absorbs in bounded mean time. For player \(i\), let \(J\) be the rival support at \(t\), \(D=\prod_{j\in J}(1+x_{tj})\), and \(v_{ti}\) the terminal quote. Waiting is in support for every player. Its value equation is

\[
D v_{ti}
=v_{1-t,i}
+\sum_{j\in J} R_i(\{j\}) x_{tj}
+3600\sum_{\substack{T\subseteq J\\|T|\ge2}}\prod_{j\in T}x_{tj}.
\]

The singleton coefficient is \(4\) for a partner and \(-1\) otherwise. The inequality preventing immediate Quit is

\[
v_{1-t,i}\ \ge\ \sum_{j\in J}d_{ij}x_{tj}\prod_{k\in J\setminus\{j\}}(1+x_{tk}),
\]

with equality for active \(i\). Here \(d_{ij}=10\) when \(i\) is the cyclic successor of \(j\) and \(-30\) otherwise. These equations result from dividing the raw waiting value and gain from joining by the rival-survival factor \(1/D\). Quotes lie in \([-1,3600]\) since always Wait secures at least \(-1\) and \(3600\) is the largest payoff. Conversely, the equations make the stopped quote a martingale under compliance and a supermartingale against any behavioral deviation, with vanishing bounded terminal residual by properness. Thus they are equivalent to the exact terminal test on the specified supports.

## Replay

From the repository root with Python 3.10 or newer and Z3 on the path, run

```sh
period_dir=$(mktemp -d)
python3 verification/fc7960/period2.py "$period_dir" --timeout 12 --jobs 6
```

Add `--generate-only` to reproduce the 18 SMT-LIB files without invoking Z3. Run one file directly with `z3 "$period_dir/support-03-03.smt2"`. The generated inputs are byte-identical to the original scratch inputs. [Generator](period2.py) · [Input digests](period2.sha256)

Z3 5.5.0 returned `unsat` for mask pairs \((3,3),(3,5),(3,6),(3,10),(5,5)\). The remaining pairs \((3,7),(3,11),(3,13),(3,14),(5,7),(5,11),(3,15),(5,15),(7,7),(7,11),(7,13),(7,15),(15,15)\) reached the external timeout of 12 seconds per input. No solver certificate was collected. The paper proof supplies the nonexistence argument, including the supports omitted or undecided by the solver.

## Exact triple transition witnesses

From the repository root, run the standard-library Python script.

```sh
python3 -B verification/fc7960/strict_triple_witness.py
```

The script encodes the five-player positive fifth-only receipt game at $b=1/100000$ and $M=3600$. For each of the two rational triples it enumerates the 16 rival action profiles separately for both pure actions of each player. It checks the one-stage best-response inequalities, the exact convex weights of the timeout vector in the solo-prize hull, and the two collision comparisons. It also checks the integer power inequalities used for successive backward changes and the rational margins in the proof that every triple's first actor has a negative current quote. Square-root comparisons are replayed by squaring positive rationals. The tests concern the stated one-stage claims and arithmetic bounds. [Encoding](strict_triple_witness.py) · [Transition proof and scope](../../docs/uniform-subgame-perfection-triple-transitions.md)

## Exact false returns in first-exit relaxations

From the repository root run these three standard-library Python scripts. They use exact rational arithmetic.

```sh
python3 -B verification/fc7960/strict_construct_moment_loop.py
python3 -B verification/fc7960/strict_moment_pairwise.py
python3 -B verification/fc7960/strict_moment_composition.py
```

The first script checks two rational self-loops in aggregate relaxations and verifies the participation bounds that exclude them. The second checks a rational self-loop with the first two one-stage comparisons exact, the two-sided participation bounds, and an independent-product realization of its first-exit law. A deviation strictly improves on that realization. The aggregate law also violates the opposite-pair composition bound, which rules out every ordering of that same law as a limit of credible tails. The second script also enumerates the two independent copies of a four-date clock order and checks a profitable rule despite all five root always-Wait equalities. These computations concern proposed edge constraints. [First encoding and scope](strict_construct_moment_loop.md) · [Second encoding](strict_moment_pairwise.py) · [Composition proof](../../docs/uniform-subgame-perfection-marked-moments.md#restrictions-on-the-composition-of-collision-mass) · [Clock-order proof](../../docs/uniform-subgame-perfection-clock-orders.md)

The third script checks a rational self-loop that also satisfies the collision composition and independent-product moment bounds. Its first 25 dates pass exact incentive comparisons. Its literal realization has an immediate deviation gain greater than $2/25$ at date 26. The tail would need positive triple mass to cross the indicated adjacent quotes, so every timing of its zero-triple tail law is excluded. The example meets the strict guard at $\theta=1/1000000$ and uses a mark threshold at most $1/200000$ and a collision floor at most $1/500000$, permissible weakenings of the structural constants. [Third encoding](strict_moment_composition.py) · [Triple-mass bound](../../docs/uniform-subgame-perfection-marked-moments.md#a-tail-must-spend-triple-mass-to-break-a-strict-adjacent-configuration)
