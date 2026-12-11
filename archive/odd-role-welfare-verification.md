# Lean verification of the welfare and postponement identity

The [Lean source](OddRoleWelfare.lean) verifies the coalition calculation in [the payoff-separation proof](odd-role-horizon-payoff-separation.md#uniform-incentives-put-a-lower-bound-on-welfare). Each role has two members. If $m_j$ of them quit, set $a_j=-m_j+m_{\sigma(j)}-c\mathbf1_{\{m_{\sigma^{-1}(j)}=2\}}$. The $2-m_j$ waiting members receive $a_j$ each. The $m_j$ quitters receive zero and have counterfactual postponement gains $1+a_j$ in that proof's coalition accounting.

For any permutation of a finite role set, `OddRoleWelfare.aggregate` proves the exact identity
$$
\sum_j[(2-m_j)a_j+m_j(1+a_j)]
=\sum_j[m_j-2c\mathbf1_{\{m_j=2\}}].
$$
The reindexing uses the permutation and its inverse separately. For counts in $\{0,1,2\}$ with at least one positive count, `OddRoleWelfare.coalition_lower_bound` bounds this sum below by $\kappa=\min(1,2(1-c))$ and proves $\kappa>0$ for $c<1$. A role's reduced contribution is respectively $0$, $1$ or $2(1-c)$.

The formal results verify the deterministic payoff arithmetic for every coalition. The coupling of the actual postponement deviation, its incentive bound, and the finite-horizon and uniform equilibrium conclusions remain paper arguments.

## Replay

Run from the research directory using the existing prebuilt Mathlib cache.

~~~sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' --project $FC_PROJECT --source OddRoleWelfare.lean --log /private/tmp/odd-role-welfare-replay.jsonl
~~~

The [replay log](odd_role_welfare_replay.jsonl) records Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Source SHA-256 is `a1f5db0198f45e6388b408be63c02d36d2bff15acfad635cc8805b3232d079fd`. The compiler used one worker, `-T350000 -M2200 -DwarningAsError=true` and 8 CPU-second and 20 wall-second limits. Both declarations transitively use only `propext`, `Classical.choice` and `Quot.sound`.

Two serial compiler runs consumed 1.401 CPU seconds. The first identified a namespace ambiguity for `Equiv.sum_comp`. The corrected run passed in 0.710 CPU seconds and 0.728 seconds wall time. Both process groups exited, and a scoped CPU/PID check found all four wrapper/compiler PIDs gone (`56722/56737`, `56783/56798`). No compiler server or LeanProbe process was started.
