# Uniform Nash payoff existence in finite stochastic games

**Research handoff · December 17, 2026**

**Formal Conjectures #7957 has an affirmative answer.** Yannik Ole Schiffner proved that every finite stochastic game with public states and actions has a uniform Nash payoff. We independently rebuilt the proof, verified the exact Formal Conjectures statement in Lean, and checked the exported proofs in Nanoda. The same payoff vector precedes the error tolerance. At each tolerance, one profile works from every start against every unilateral behavioral deviation at every sufficiently long horizon. The joint Cesàro and discounted statement also passed. [Formal Conjectures #7957](https://github.com/google-deepmind/formal-conjectures/issues/7957) · [Schiffner's release](https://doi.org/10.5281/zenodo.25130585) · [Independent replay and Lean bridge](verification/fc7957/README.md)

**Unrestricted FC #7960 remains open.** A paper proof covers **all finite nonnegative recursive games**, with arbitrary public successor laws. The strict signed five-player benchmark also has a positive proof. In general games a counterexample would empty a state's continuation menu after finitely many applications of a physical prefix test. [Campaign handoff](docs/current-campaign.md#next-test) · [Nonnegative recursive proof](docs/uniform-subgame-perfection-positive-descent.md) · [Five-player proof](docs/uniform-subgame-perfection-safe-degree.md) · [Exact target](docs/uniform-subgame-perfection.md) · [Formal Conjectures #7960](https://github.com/google-deepmind/formal-conjectures/issues/7960)

## Start here

| If you want to… | Read |
| --- | --- |
| Resume work on the stronger equilibrium requirement | [December 17 stopping point](docs/current-campaign.md#december-17-stopping-point) · [Exact working target](docs/uniform-subgame-perfection.md) · [Signed residual tests](docs/uniform-subgame-perfection-signed-residual.md) |
| Verify the answer to #7957 against its original quantifiers | [Independent replay](verification/fc7957/README.md) · [Frozen statement and sources](docs/target-and-sources.md) |
| See what follows for nearby conjectures and where the new arguments stop | [December 14 findings](docs/december-14-findings.md) |
| Find the checked results and prepare a standalone Palomar submission | [Results and pinned releases](docs/results.md) · [Submission playbook](docs/palomar-submissions.md) |
| Study payoff selection, memory, and computability | [Bounded paths and selected payoffs](docs/current-campaign.md#bounded-continuation-paths-and-selected-payoffs) |
| Study the deterministic reduction, quitting games, and failed proof routes | [Research map](docs/research-map.md) · [Unit-prize frontier](docs/frontier.md) · [Minimum-timeout route](docs/timeout-route.md) |
| Reproduce a Lean check or exact calculation | [Reproduction guide](docs/reproduce.md) |

The four registered campaign results cover deterministic transitions and unit prizes, rational spline certificates, planar quitting games, and a concrete equilibrium in Simon's four-player game. OpenAI Codex helped formalize these results in Lean. The [chronological archive](archive/) preserves earlier proofs, exact failure examples, and dated checkpoints. The current guides record which questions remain active. [Results and verification](docs/results.md) · [Contributing](CONTRIBUTING.md)

## License

The original research notes, proofs, Lean code, and supporting scripts in this repository are licensed under the [Apache License, Version 2.0](LICENSE). Third-party material retains its own license and attribution.
