# Independent replay of Schiffner’s uniform equilibrium theorem

## Frozen inputs

- Target proposition: `StochasticUniformEquilibrium.uniform_equilibrium` in [Formal Conjectures PR #7964](https://github.com/google-deepmind/formal-conjectures/pull/7964), commit `326cddb8eee07ae19c82d4adee81af8288eac55b`. It uses `StochasticGame.Game.HasUniformPayoffs` and leaves the target vector outside the tolerance quantifier. The joint formulation is `Game.HasJointUniformPayoffs` in the same PR. [Issue #7957](https://github.com/google-deepmind/formal-conjectures/issues/7957)
- Schiffner’s paper theorem is checked through `Paper.uniform`. The bridge uses `UE.Game.uniform_equilibrium`, which admits any common reward bound. The [archived supplement](https://doi.org/10.5281/zenodo.25130585) has SHA-256 `715d6ab4b9c121d1c45a98afaed7c15f867845a476beb232eff0a505eb604e26`. The corresponding source revision is [9c93bc389c495acb735b50c60b9b61b27c2cc965](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/tree/9c93bc389c495acb735b50c60b9b61b27c2cc965).
- Lean `v4.37.0-rc2`, revision `97c12b4b3a30da846df0acb6ea9bedffa21428ea`, on macOS arm64. The official archive has SHA-256 `38509fdc22fe9a8f8d766faee8a209b982e26496b161bddc4dc111fbe3f369de`. Mathlib is `0c200c9b54fe785fbaeea52be8f47c60245788bc`. The supplement’s manifest pins the other dependencies.

## Replay design

The four FC library modules and their discounted companion are taken from the PR commit. The conjecture file supplies the reference proposition. The independent endpoint is proved without importing its placeholder. The original release files are rebuilt from source into an isolated object directory, with the official Mathlib cache providing dependencies. Each source compilation uses one Lean thread.

Schiffner records completed stages in reverse order, and his strategy domain includes impossible state sequences. The FC history type records feasible state transitions only. Restriction to feasible histories gives a profile of FC strategies. Every deviation in the FC game extends to Schiffner’s domain, with an arbitrary action on impossible histories. The restriction of this extension is exactly the original deviation.

The payoff comparison proves equality at every date. First, the coordinate marginal of the FC trajectory measure evolves by its turn kernel. Second, integrating a bounded continuation reward against the kernel gives exactly Schiffner’s finite sum over independent actions and next states. Zero transition masses contribute zero to his sum and are omitted by the FC support-dependent bind. Taking finite sums gives the same expected Cesàro average for all horizons and all profiles. Applying this equality to prescribed and deviating profiles transfers uniform existence. The FC Abel bridge gives its equivalent joint formulation.

## Pickup

Use an isolated writable scratch directory. Extract the pinned supplement and official Lean release there. Keep the supplement's `uniform-equilibrium-supplement` directory name. On macOS arm64 the scripts look for `lean-4.37.0-rc2-darwin_aarch64/bin` under scratch. Set `FC7957_LEAN_BIN` to the absolute path of the pinned release's `bin` directory on another platform. Use the same Lean revision, with both `leanexport` and `nanoda_bin` installed.

From a Git checkout that has the pinned FC commit, export the exact inputs under `fc`. This copies the sources without altering the checkout.

```bash
scratch=/absolute/path/to/writable/scratch
fc_repo=/absolute/path/to/formal-conjectures
mkdir -p "$scratch/fc"
git -C "$fc_repo" archive 326cddb8eee07ae19c82d4adee81af8288eac55b \
  FormalConjecturesForMathlib/GameTheory/StochasticGame \
  FormalConjecturesForMathlib/Probability/BoundedPayoffs.lean \
  FormalConjectures/Arxiv/2611.01151/UniformEquilibrium.lean \
  | tar -x -C "$scratch/fc"
```

From this replay directory, run the commands below with the same `scratch` setting. The first command checks out every package at its manifest revision. The full official Mathlib cache is needed because the imported `QuittingGames.Basic` starts with `import Mathlib`.

```bash
python3.12 fetch-packages.py "$scratch"
python3.12 prime-cache.py "$scratch" full
python3.12 rebuild.py "$scratch" upstream
python3.12 rebuild.py "$scratch" representation
python3.12 rebuild.py "$scratch" file PayoffCorrespondence.lean
python3.12 rebuild.py "$scratch" bridge
python3.12 rebuild.py "$scratch" external
```

The first partial cache contained 3,572 files. Its replay reached the explicit import of the whole Mathlib root and stopped with an absent `Mathlib.olean`. The full cache contains 9,165 files. Loading all of Mathlib exhausted the first 3,072 MiB Lean cap. The upstream replay raises that cap to 8,192 MiB for one worker. The individual FC representation and payoff modules keep the 3,072 MiB cap. The final FC declaration imports the full replay and uses the 8,192 MiB cap.

## Formalization notes

- The action distribution has a dependent type indexed by the current state. For the extension and restriction identity, fix that state and compare the two feasible pasts in a common action type. Reversing the list twice preserves the past. Proof irrelevance identifies the two feasibility proofs.
- The two libraries enumerate their finite joint action type using different decidability instances. Equality of the enumerating finsets follows by extensionality. It is enough to identify the two finite sums without requiring their enumerations to be definitionally equal.
- The joint result uses the FC Abel theorem, `Game.hasUniformPayoffs_iff_joint`. The stage and finite-average bridge is used before that theorem, so no separate alignment of the libraries’ discounted series is needed.

## Lean verification on December 14, 2026

All 246 modules in the upstream source closure were rebuilt and the archive’s `Statement.lean`
elaborated. [Upstream build log](upstream.log)

The three bridge modules compiled. The replay script copied the signature of
`StochasticUniformEquilibrium.uniform_equilibrium` directly from the frozen FC source and
elaborated the declaration with the new proof. The joint Cesàro and discounted version also
compiled against the frozen FC library. [Exact-signature check](FCStatementCheck.lean) ·
[Bridge log](bridge.log)

Lean reports exactly `propext`, `Classical.choice`, and `Quot.sound` as transitive axioms
for `UE.main`, `UE.Game.uniform_equilibrium`, `Paper.uniform`, the verbatim FC declaration,
and the joint FC theorem. The original FC modules were taken as source at the pinned PR revision.
Their older `BoundedPayoffs` file produces four deprecation warnings under the replay toolchain.

## Independent kernel check

Lean’s exporter produced a 586,393,784-byte proof export with SHA-256
`62a66ebcb19b9b76cd3f27ee56c64211c55f323428c95d7dd3634436bcf3c20d`.
Nanoda checked 69,243 declarations with no errors using one thread, with a hard error on any
axiom outside the three-axiom whitelist. The requested endpoints were
`UE.main`, `UE.Game.uniform_equilibrium`, `Paper.uniform`,
`StochasticUniformEquilibrium.uniform_equilibrium`, and `FC7957Replay.joint_uniform_equilibrium`.
[Nanoda log](external.log) · [Rendered endpoint types](nanoda-endpoints.txt)

The replay ended after the original FC proposition and its joint variant passed. All 257 Lean
source files in the published archive and all six frozen FC Lean files still match their
respective inputs byte for byte. The pinned source cache was separate from the user’s FC
checkout. After replay, the process inspection found no owned compiler, cache, export, or
checker jobs still running.
