# Contributing

Start with the [current handoff](docs/current-campaign.md), [exact working target](docs/uniform-subgame-perfection.md), and [research map](docs/research-map.md). For public formalization releases, use the [Palomar playbook](docs/palomar-submissions.md). Read the linked witness before revisiting a failed argument. The shortest path to a useful contribution is often to isolate the first unproved implication and give a proof or an explicit game that tests it.

For a new argument, record the following in a Markdown note and link it from the relevant route.

1. State the exact claim and identify the edge of the proof tree it would close.
2. Give every dependency and the version of any external source. Distinguish a proved claim, a paper argument under review, a formal lemma, a computational observation, and an open obligation.
3. Specify the physical histories, allowable actions, and behavior under every unilateral deviation. Check the all-horizon threshold and the fixed payoff vector if the claim reaches uniform equilibrium.
4. Include the first failure witness when an implication is false. Record whether the game also has a solution using a different policy.
5. For formal or computational evidence, give an exact input, reproducible command, scope, and resource limits. Record the checked declaration and its transitive axioms for Lean. Run local checks serially when they compete for memory.

Use the [replayed #7957 theorem](verification/fc7957/README.md) as the base result. For #7960, a claimed resolution needs a complete proof or a rigorous counterexample against unrestricted behavioral strategies, verified source dependencies, and independent reconstruction of the decisive steps. Check continuations from feasible histories that have zero probability under the witness, and record the allowed dependence of each horizon threshold. A special case or a counterexample to a strategy restriction should identify the exact step it settles. Use the original public source snapshots for the released Lean theorems.
