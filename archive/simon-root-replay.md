# Lean replay of the six-dimensional certificate

The rational proposal comes from `simon_certificate_input.json` and
`simon_certificate.py`. The box has radius (2^{-37}) in the six parameter
coordinates. `PalomarSimon/RootConstants.lean` records the center and all
36 preconditioner entries. The integer numerator of each center has denominator
(2^{80}), and each preconditioner entry has denominator (2^{112}).

`RootDomain.lean` proves that each point in the closed ball belongs to the six
dyadic intervals. `Guarded.lean` propagates a failed division explicitly.
`GuardedInterval.lean` proves that a successful scalar evaluation encloses the
real result. `GuardedJet.lean` handles exact divided differences between any two
points in the box, including coincident points.

The four local shooting equations have zero-based row indices 0, 1, 3 and 4.
`RootLocal.lean` checks all their center and secant enclosures. Row 2 involves
all 451 dates of the first half and 13 dates of the second half. The direct
test `example : CenterCheck 2 := by decide +kernel` exhausted the 2,200 MB
Lean memory cap in 1.27 CPU seconds. Replacing its tactic with `decide_cbv`
exhausted the same cap in 0.89 CPU seconds. Both processes exited. These
failures measured kernel evaluation cost only.

`FastPair.lean` represents a complete pair run by geometric sums.
`FastPredicates.lean` instantiates the scalar and jet evaluators on the compact
residual. `FastCheck2.lean` proves both enclosures for the third equation in
1.89 CPU seconds, with dependencies `propext`, `Classical.choice`, and
`Quot.sound`. The shared replay log contains source hashes and the exact
toolchain and mathlib revisions.

From this directory, after the imported modules have been compiled into the
shared cache, reproduce that check with `python3 palomar_check.py
FastCheck2.lean`. `python3 PalomarSimon/generate_root_constants.py` regenerates
the proposed preconditioner if needed. It takes the shared compiler lock,
uses one process, and enforces a 2-second soft CPU limit and a 12-second wall
limit.

The other long residual, the proof that both compact residuals compute the
original real-valued equations, and their final assembly are tracked in
`FastCheck5.lean`, `FastReal.lean`, and the campaign handoff.
