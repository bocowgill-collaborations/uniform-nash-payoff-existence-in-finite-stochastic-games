# Verification of the quit-continuation algebra

[ResonantQuitContinuation.lean](ResonantQuitContinuation.lean) proves an obstruction for the symmetric pair residual

$$
F_t(x,y)=-\frac{x^2+y^2}{5}+\frac{16xy}{5}
 +\frac{2(x+y)xy}{5}
 -\frac{3t}{5}\left(\frac14-\frac{x+y}{2}+xy\right).
$$

* `difference_factorization` gives $F_t(x,y)-F_t(x,z)=(y-z)[(17/5+2S/5-3t/5)x-S/5+3t/10]$, where $S=x+y+z$.
* `diagonal_positive` proves $F_t(a,a)>0$ for $t<0$ and $-1/2<a<1/2$.
* `no_common_zero` proves that the three pair residuals cannot all vanish for $t<0$ and $x,y,z\in(-1/2,1/2)$. The diagonal result rules out repeated entries. For three distinct entries, the factorization makes $x$ and $y$ zeros of the same affine function with positive slope, a contradiction.

For the scalar inverse rule $f(w)=(w/10-9w^2/10)/((1-w)^2/4)$, `inverse_wait_row` proves $9w/10+9w^2/10+((1-w)^2/4)f(w)=w$ for $w\ne1$. The theorem `inverse_contraction` gives $|f(w)|\le (2/3)|w|$ throughout $|w|\le1/20$. Deriving these scalar equations from physical payoffs and interpreting them as incentive conditions are game-theoretic steps.

All five public results have transitive axioms `propext`, `Classical.choice` and `Quot.sound`. The [replay log](resonant_quit_continuation_replay.jsonl) records five serial Lean 4.33.1 invocations on mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, each with one worker, eight soft CPU seconds, twenty wall seconds and a 2200 MB memory cap. The runs used a total of 4.345 CPU seconds. The final replay passed with warnings treated as errors in 1.171 CPU seconds on source SHA-256 `14f5d396c6ce028765a4e19b021cea95d8a86a073556bae192c95783cd5ada14`. Every compiler process group exited. A separate PID and CPU inspection found all ten wrapper and compiler processes gone. No tool server was started.

To replay from this directory, run

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' \
  --project $FC_PROJECT \
  --source ResonantQuitContinuation.lean \
  --log /private/tmp/fc7957-resonant-quit-continuation.jsonl
```
