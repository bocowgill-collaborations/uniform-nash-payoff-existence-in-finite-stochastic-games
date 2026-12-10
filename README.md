# Uniform Nash payoff existence in finite stochastic games

**Research handoff for Formal Conjectures #7957 · December 9, 2026**

Does every finite stochastic game with publicly observed states and actions have a uniform Nash equilibrium payoff? At each accuracy, one profile must approximate a fixed payoff vector and deter every unilateral behavioral deviation at every sufficiently large horizon. The game has simultaneous moves and independent randomization at each public history. [Formal Conjectures #7957](https://github.com/google-deepmind/formal-conjectures/issues/7957) · [Exact statement and sources](docs/target-and-sources.md)

**The general question remains open.** This library contains the campaign's results, working proofs, exact failure examples, and verification records. The four registered Lean results include a reduction to deterministic transitions with one unit prize per stage, an equivalence with rational spline certificates of nonexistence, and two existence results for quitting games. OpenAI Codex helped formalize these results in Lean. [Results and pinned snapshots](docs/results.md)

## Start here

| If you want to… | Read |
| --- | --- |
| Check the quantifiers, model, or literature | [Target and sources](docs/target-and-sources.md) |
| Find a proved result and see exactly what Lean checks | [Results and verification](docs/results.md) |
| Pick up the latest deterministic-game investigation | [Deterministic unit-prize frontier](docs/frontier.md) |
| Continue the original proof by timeout reduction | [Minimum-timeout route and failure witnesses](docs/timeout-route.md) |
| Find the status and dependencies of another line of work | [Research map](docs/research-map.md) |
| Replay a Lean lemma or a finite calculation | [Reproduction guide](docs/reproduce.md) |

## Where the main proof is stuck

- **Efficient floors with distinct fractional values.** An unsolved state can lead to several solved states with different continuation payoff vectors. The proof needs a selection from the actual exit menus that protects every player's comparisons. A feasible continuation price can make all local Nash profiles wait even in a game with an explicit uniform equilibrium. [Frontier and guard example](docs/frontier.md#two-barriers-to-extending-the-proof)
- **Inefficient positive floors.** A deviator may reach a state with a positive original minmax. The proof must account for that punishment value on the actual history. The existing bound leaves a positive correction even as the target error goes to zero. [Frontier and affine regret bound](docs/frontier.md)
- **Minimum timeout.** In the original stochastic game, the structural reduction gives a closed live component at a positive minimum. A first exit for timeout one and a fixed reduction with vanishing regret for heterogeneous interior timeout remain open. [Proof tree](archive/proof-tree.md) · [What was tried](docs/timeout-route.md)

The [archive](archive/) preserves the mathematical record from both campaigns. Its dated notes include provisional claims, superseded plans, and counterexamples to intermediate steps. Use the guides above for current status. See [Contributing](CONTRIBUTING.md) for how to record a result so another collaborator can verify it and continue.
