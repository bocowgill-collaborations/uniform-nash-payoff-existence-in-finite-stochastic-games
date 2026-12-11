# Lean scope of the irrational-clock obstruction

[Lean source](IrrationalClockLeaf.lean) · [Paper proof](three-rigid-clocks-and-an-affine-viability-guard.md) · [Replay ledger](irrational_clock_leaf_replay.jsonl)

The strongest declaration is `IrrationalClockLeaf.clockLeaf_escapes_sign_boundary`. Set \(\alpha=\log(3)/(\log(2)+\log(3))\) and take any \(c\ne0\). On every open subset of the \(X,Y\) plane meeting the positive quadrant, the graph \(Z=c X^\alpha Y^{1-\alpha}\) has a point outside the boundary of a locally finite-sign-described set. More precisely, one open ambient set \(V\) contains the entire positive graph patch, and throughout \(V\) membership in \(E\subseteq\mathbb R^3\) is an arbitrary Boolean condition on the signs of a finite family of real trivariate polynomials. Then that patch contains a point outside \(\partial E\). The family may contain zero polynomials and may be empty. This is the local contradiction used in the 13-player paper proof.

Lean checks the following chain.

1. Irrational \(\alpha\) makes the map \((i,j,k)\mapsto(i+\alpha k,j+(1-\alpha)k)\) injective on natural triples.
2. A finite set of distinct frequency vectors admits a line direction separating all projected frequencies. A nonempty open subset in log coordinates contains enough equally spaced points along this direction. The exponentials evaluated at those points give an invertible Vandermonde matrix, forcing all coefficients of a vanishing sum to be zero.
3. Expanding an actual `MvPolynomial (Fin 3) ℝ` over its support gives those frequencies, with each coefficient multiplied by the nonzero \(c^k\). The proof translates between a log patch and a positive real-power graph patch. It also proves that \(\log(3)/\log(2)\), and hence the exact \(\alpha\), is irrational by comparing the parities of powers of \(2\) and \(3\).
4. Taking the product of the nonzero members of a finite polynomial family yields a point of the patch avoiding all their zero sets. All signs are locally constant there. The local membership equivalence places the point outside the topological frontier.

The matrix, continuation differential equations, forced orbit dynamics, guard, density and saturation of viable boundaries, and the semialgebraic projection and chart steps remain paper arguments. The Lean module begins with the local finite sign description. The general stochastic-game equilibrium conjecture does not follow from this obstruction.

## Replay

From this note's directory run

~~~sh
python3 replay_lean.py --project $FC_PROJECT --source IrrationalClockLeaf.lean --log irrational_clock_leaf_replay.jsonl
~~~

Lean 4.33.1 used the prebuilt Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. The final validated source SHA-256 is `e031051be8ea84b427c0b712ce6d729898f444a3deb8ae108d41b93254d7f6a0`. Warnings were errors. Each of the 11 public theorems has a transitive axiom audit giving exactly `propext`, `Classical.choice`, and `Quot.sound`. There are no local axioms or proof placeholders.

The final replay used wrapper PID 68708 and Lean PID 68723, exited with code zero, and consumed 1.710 CPU seconds and 1.741 wall seconds. The wrapper limits were one worker, 55 CPU seconds, 75 wall seconds, and 2,200 MB of Lean memory per replay. The first diagnostic attempt using the umbrella Mathlib import hit the memory limit; focused imports succeeded with the same limits. The ledger records all 11 serial attempts, totaling 18.229 Lean CPU seconds, including diagnostics. Every process group was verified gone, and a separate final check reported ESRCH for all 22 recorded wrapper and Lean PIDs. No server or build was launched.
