# Lean verification of the observer stock section

The file [ObserverSectionSeries.lean](ObserverSectionSeries.lean) defines the function that appears in the integer example of [the paper proof](semialgebraic-continuation-counterexample.md). The dyadic lamp is the indicator of the union of the intervals from half of `(1/8)^m` to `(1/8)^m`. Its interval integral is the cumulative mass `primitive`. The definition `stockSection` clips the first upper endpoint at 1 and includes all subsequent triadic windows.

## Verified results

- `ObserverSectionSeries.stockSection_coincidence_slopes` proves that whenever `1 < z` and `z (1/27)^k = (1/8)^m`, the left derivative exceeds the right derivative by exactly `(1/27)^k`.
- `ObserverSectionSeries.rational_example` verifies the difference of `1/729` at `z = 729/512`.
- `ObserverSectionSeries.stockSection_infinitely_many_corners` proves that the set of points of nondifferentiability in the open interval from 1 to 3 is infinite.

The proof bounds every secant of the rescaled primitive by the corresponding geometric scale. Dominated convergence differentiates the full background series at each coincidence. The integer grids have unique coincidences by prime factorization. For infinitude, start at `729/512`. For `z < 2`, multiply by `729/512` and add `(2,3)` to the triadic and dyadic exponents. For `z ≥ 2`, multiply by `19683/32768` and add `(3,5)`. Both updates keep the stock strictly between 1 and 3 and increase the triadic exponent. Thus the interval contains infinitely many distinct coincidence stocks.

The game-to-section identification, uniqueness of the viable graph, and finiteness of the nondifferentiability set of any continuous univariate semialgebraic function are paper arguments. The Lean source also does not formalize the general positive observer-table classification or the full uniform Nash existence question.

## Replay

From this directory with the prebuilt package cache specified below, run

```sh
python3 -B -c 'import sys,replay_lean as r; r.CPU_SECONDS=5; r.WALL_SECONDS=16; sys.argv=["replay_lean.py","--project","$FC_PROJECT","--source","ObserverSectionSeries.lean","--log","/private/tmp/observer-section-series-replay.jsonl"]; r.main()'
```

The [recorded replays](observer_section_series_replay.jsonl) use Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, one thread and a 2200 MB Lean memory limit. The final source SHA-256 is `50ab9c44f9d86a249252f2054b059a19e20ac58be17227c39575f57c1bf81f39`. The final replay exited zero in 2.114 CPU seconds, 2.144 wall seconds, with warnings treated as errors. All six declarations audited by `#print axioms` use only `propext`, `Classical.choice` and `Quot.sound`. Thirteen serial attempts used 32.523 CPU seconds. All recorded Lean process groups exited. A separate PID check found that all 26 wrapper and compiler PIDs had exited. The run launched no backend server.
