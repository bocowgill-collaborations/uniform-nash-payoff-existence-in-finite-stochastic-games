# Uniform Nash payoff existence in finite stochastic games

**Research handoff for Formal Conjectures #7957 · December 11, 2026**

Does every finite stochastic game with publicly observed states and actions have a uniform Nash equilibrium payoff? At each accuracy, one profile must approximate a fixed payoff vector and deter every unilateral behavioral deviation at every sufficiently large horizon. The game has simultaneous moves and independent randomization at each public history. [Formal Conjectures #7957](https://github.com/google-deepmind/formal-conjectures/issues/7957) · [Exact statement and sources](docs/target-and-sources.md)

**The general question remains open.** This library contains the campaign's results, working proofs, exact failure examples, and verification records. The four registered Lean results include a reduction to deterministic transitions with one unit prize per stage, an equivalence with rational spline certificates of nonexistence, and two existence results for quitting games. OpenAI Codex helped formalize these results in Lean. [Results and pinned snapshots](docs/results.md)

## Start here

| If you want to… | Read |
| --- | --- |
| Resume the campaign or choose a problem to work on | [Current handoff and next mathematical step](docs/current-campaign.md) |
| Check the quantifiers, model, or literature | [Target and sources](docs/target-and-sources.md) |
| Find a proved result and see exactly what Lean checks | [Results and verification](docs/results.md) |
| Prepare or file a Palomar submission | [Ranked candidates, proof dependencies, and release instructions](docs/palomar-submissions.md) |
| Pick up the bounded-path and computability work | [Counterexample, benchmark games, and payoff-set results](docs/current-campaign.md#bounded-continuation-paths-and-selected-payoffs) |
| Pick up the latest existence and obstruction tests | [December 10 results and open step](docs/frontier.md#the-december-10-tests) |
| See a family that requires simultaneous quitting and an explicit equilibrium | [Collision theorem and three-group calendar](archive/DEC10_FINAL_HANDOFF.md#what-was-established) |
| Study singleton quitting incentives or learn why a deadline can fail | [Quitting opportunities and deadline selection](docs/frontier.md#quitting-opportunities-and-deadline-selection) |
| Compare equilibria with and without an external public signal | [Finite public draws, their cost, and the remaining selection problem](docs/frontier.md#what-public-draws-can-change) |
| Continue the original proof by timeout reduction | [Minimum-timeout route and failure witnesses](docs/timeout-route.md) |
| Find the status and dependencies of another line of work | [Research map](docs/research-map.md) |
| Replay a Lean lemma or a finite calculation | [Reproduction guide](docs/reproduce.md) |

## Where the main proof is stuck

The current route uses [exact matching of continuation prices](archive/uniform-equilibrium-via-weighted-matching-of-continuation-prices.md). A proof must produce vanishing total error between the successor prices promised by feasible independent moves and the prices available at those states. The corresponding proof attempts and small-game failures are in the [campaign guide](docs/current-campaign.md#work-on-the-full-conjecture).

- **Efficient floors with distinct fractional values.** A paper proof covers some games with two distinct fractional exit rewards. It requires a bound on the prices at which players return to an unresolved state. A four-player table shows that price bounds and removal of dispensable actions can both fail. [Theorem and exact witness](docs/frontier.md#the-december-10-tests)
- **Inefficient positive floors.** A persistent deadline forces a closed class of independent action choices sharing a single law of terminal outcomes. In a deterministic unit-prize game, the sum of the players' largest unilateral claims across that class must be strictly below one. The open step is to realize a physical payoff or to eliminate the class when this inequality holds. [Common terminal law and payoff comparisons](archive/positive-timeout-common-terminal-laws.md)
- **Minimum timeout.** In the original stochastic game, the structural reduction gives a closed live component at a positive minimum. A first exit for timeout one and a fixed reduction with vanishing regret for heterogeneous interior timeout remain open. [Proof tree](archive/proof-tree.md) · [What was tried](docs/timeout-route.md)

The [archive](archive/) preserves the mathematical record across the campaigns. Its dated notes include provisional claims, superseded plans, and counterexamples to intermediate steps. Use the guides above for current status. See [Contributing](CONTRIBUTING.md) for how to record a result so another collaborator can verify it and continue.

## License

The original research notes, proofs, Lean code, and supporting scripts in this repository are licensed under the [Apache License, Version 2.0](LICENSE). Third-party material retains its own license and attribution.
