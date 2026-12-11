# Lean verification of the three constrained exits and one free exit

For weights $b_1,b_2,b_3,f$ summing to one, the [Lean source](ThreeConstrainedExits.lean) forms the centered mean receipt $R$ of the columns $(0,-1,-1),(1,0,-1),(-1,-1,0),(-2,2,3)$. If $b_1\ge0$ and $R_1,R_3\ge-\varepsilon$, Lean proves both
$$ f\ge(1-3\varepsilon)/5,\qquad R_2\ge f-2\varepsilon. $$
They follow respectively from $R_1+2R_3=5f-1-b_1$ and $R_1+R_3=R_2-f$. An actual second receipt at least $R_2-\varepsilon$ therefore reaches $f-3\varepsilon$. With $b_2=0$ and $b_3\ge0$, Lean also proves $R_1\le-2f$. Finally, weights $(0,5/7,0,2/7)$ sum to one and give the strictly positive receipt vector $(1/7,4/7,1/7)$.

These four declarations concern the specified four columns and numerical errors. Identifying these shares or errors in a game, or deducing impossibility of a continuation path from them, needs the corresponding game-theoretic argument.

## Reproduction

Run the following command from this directory with the prebuilt package cache.

~~~sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' --project $FC_PROJECT --source ThreeConstrainedExits.lean --log /private/tmp/three-constrained-exits-replay.jsonl
~~~

The single successful run used Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, flags `-j1 -T350000 -M2200 -DwarningAsError=true`, and limits of 8 CPU seconds and 20 wall seconds. The source SHA-256 is `a5f2c7a766ce18abc2c92b6cde81fd5009a59a5c207ebf387a855147186ea2b4`. All four audited declarations transitively use only `propext`, `Classical.choice`, and `Quot.sound`. The verification note records 0.770 CPU seconds and 0.820 wall seconds, with compiler-group exit confirmed. The original temporary execution log was not available for archive export. Use the command above to reproduce the run.
