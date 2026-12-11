# Lean verification of the four-coordinate ring obstruction

[RingQuadraticDrift.lean](RingQuadraticDrift.lean) proves nonexistence of a bounded continuation path for the scaled four-coordinate ring with first column $(0,-1,3,-1)$ and its three cyclic shifts. The [paper derivation](ring-quadratic-drift-certificate.md) gives the quadratic and relates this ring to the [ten-player game reduction](bounded-path-tests-after-block-failure.md).

| Declaration in `RingQuadraticDrift` | Verified conclusion |
| --- | --- |
| `face_identity` | Exact identity on each of the four active faces. |
| `mixed_drift_lower` | Every admissible simplex mixture at a nonnegative stock gives directional derivative at least $15/4$. |
| `energy_hasDerivAt` | The polynomial drift equals the derivative of the energy wherever the four coordinate derivatives exist with the specified values. |
| `energy_growth` | Coordinatewise absolute continuity on $[0,T]$ and the conditions almost everywhere there imply $H(y(T))-H(y(0))\ge15T/4$. |
| `no_bounded_path` | Under those hypotheses for each finite $T\ge0$, no finite constant bounds the four coordinates in absolute value for all nonnegative times. |

The integration step uses Mathlib's fundamental theorem for absolutely continuous real functions. Rate choices may vary arbitrarily with time. The hypotheses only test them and the derivatives Lebesgue-almost everywhere. Paths use real arguments and only their nonnegative-time values matter, since the endpoint $0$ has measure zero. The formal proof starts from the displayed scaled matrix. Reduction from the ten-player singleton matrix and the interpretation for simultaneous quitting are on paper.

All five public declarations have transitive axioms `propext`, `Classical.choice`, and `Quot.sound`. Lean 4.33.1 and mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474` verified source SHA-256 `d196414b55f53dc3e88317be93b52bf2f11d950d5a77f5fdcf19f055ef33d9a0`.

From this directory, using the prebuilt cache, run

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' \
  --project $FC_PROJECT \
  --source RingQuadraticDrift.lean \
  --log /private/tmp/fc7957-ring-quadratic.jsonl
```

The [recorded replays](ring_quadratic_drift_replay.jsonl) include all eight serial calls, the compiler and wrapper PIDs, dependency revisions and cleanup of each compiler group. The final passed in 2.42 CPU seconds. Total compiler CPU was 18.80 seconds. Each run used one worker, a 2200 MB memory cap, an eight-second soft CPU limit and a 20-second wall limit. All compiler groups were reaped. No shared server was started or changed.

After the final replay, a signal-zero existence check returned `ProcessLookupError` for all sixteen recorded wrapper and compiler PIDs. There were no surviving owned processes consuming CPU.
