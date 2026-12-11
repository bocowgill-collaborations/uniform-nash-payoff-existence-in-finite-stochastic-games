# Lean verification of the terminal-price obstruction

[AuxiliaryTerminalRank.lean](AuxiliaryTerminalRank.lean) verifies the geometric step in the [one-decision game proof](auxiliary-certificate-full-support-obstruction.md). The public declarations are in the namespace `AuxiliaryTerminalRank`.

| Declaration | Verified conclusion |
| --- | --- |
| `det_zero_of_common_normal` | Two real planar vectors annihilated by one nonzero real linear functional have zero determinant. |
| `exists_null_direction` | For a real two-by-two matrix of zero determinant, an explicit case distinction supplies a nonzero kernel vector. |
| `exists_lottery_same_accounts_different_prize` | Given two arbitrary real account entries at each of three terminals, consider any strictly positive probability lottery attaining a common upper bound on a nonzero linear functional of those accounts. There is a second strictly positive probability lottery with exactly the same two expected accounts and a different expected physical prize. The physical prizes are $(1,0)$, $(0,2)$ and $(0,1)$ in that order. |

The last theorem allows arbitrary signs on the supporting normal and includes the cases of repeated or identical accounts. The paper identifies the game's equilibrium lottery as $(1/2,1/6,1/3)$ and derives the supporting-bound hypotheses from a putative certificate. The connection with the certificate, the mixed Nash calculation, the general dimension bound and the passive-player extension remain paper arguments.

All three public declarations have transitive axioms `propext`, `Classical.choice` and `Quot.sound`. The module contains complete proofs including its private auxiliary lemmas. The final replay used Lean 4.33.1 and mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`. Its source SHA-256 is `fa01bbdd246fc5116a7bf464d924a4012977dd60014437cca975889c95a6f803`.

From this directory, with the project's prebuilt Mathlib cache, run

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' \
  --project $FC_PROJECT \
  --source AuxiliaryTerminalRank.lean \
  --log /private/tmp/fc7957-auxiliary-terminal-rank.jsonl
```

The [replay log](auxiliary_terminal_rank_replay.jsonl) includes the development runs, compiler PIDs, package revisions, resource use, and the final kernel reports. The final compiler invocation used one worker, a 2200 MB memory cap, an eight-second soft CPU limit and a 20-second wall limit. It exited zero after 1.06 CPU seconds. Six serial compiler runs, including a diagnostic step, consumed 6.00 CPU seconds in total. Each process group exited. A separate read-only PID and CPU inspection confirmed that all twelve recorded wrapper and compiler PIDs had exited. No tool server was started.
