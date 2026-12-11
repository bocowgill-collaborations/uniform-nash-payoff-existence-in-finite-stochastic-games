# Lean verification of discounted self-loop redirection

Fix a stationary policy and write $A=1-b>0$ for the original renewal denominator. Let $c$ be its numerator, $R$ a fixed terminal reward, and $d\ge0$ the discounted return weight redirected to that reward. The [Lean source](DiscountedSelfLoopRedirection.lean) defines $v'=(c+dR)/(A+d)$ and sets the original value to $v=c/A$. It proves
$$
(A+d)(v'-R)=A(v-R),\qquad
v'\le R\iff v\le R,\qquad
\min(v,R)\le v'\le\max(v,R).
$$

Changing only the redirected reward from $R$ to $R'$ changes the value by exactly $d|R'-R|/(A+d)$ in absolute value. In particular a success-date flow $g$ followed next date by the permanent reward $R$ has effective reward $\lambda g+(1-\lambda)R$. If $|g-R|\le M$ and $\lambda\ge0$, Lean proves that the resulting value error is at most $\lambda M$. The bound remains valid for arbitrarily small positive $A$ because the change enters the numerator multiplied by $d$.

These are fixed-policy real-valued identities. Applying them to the game requires identifying the folded numerator and denominator and preserving incentives when selecting strategies.

## Replay

From this directory use the existing package cache.

~~~sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' --project $FC_PROJECT --source DiscountedSelfLoopRedirection.lean --log /private/tmp/discounted-self-loop-replay.jsonl
~~~

The [serial replay log](discounted_self_loop_redirection_replay.jsonl) records Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, one compiler worker, the Lean flag `-T350000`, a 2,200 MB compiler memory limit, 8 CPU seconds, 20 wall seconds, and warnings treated as errors. Source SHA-256 `456eabac39579248d712e3763e63530cc63a009aecd9cf6926723be5f9891afa`. The six audited declarations transitively use only `propext`, `Classical.choice`, and `Quot.sound`. There are no placeholders.

Three serial attempts consumed 2.109 CPU seconds. The accepted final compile took 0.707 CPU seconds and 0.738 wall seconds. Each process group exited. A scoped PID and CPU inspection then found all six wrapper/compiler PIDs gone (`51009/51024`, `51026/51041`, `51043/51058`). No proof server was started.
