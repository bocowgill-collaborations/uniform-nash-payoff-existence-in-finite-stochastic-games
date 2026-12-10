# Rival products on the equilibrium path can matter even when every action is indispensable somewhere

A four-player deterministic unit-prize game shows that the [retained-menu test](efficient-port-action-menus.md) need not remove even one action from a single live state with zero original floors and precisely two non-unit efficient marked vectors. The full table also fails the [unprotected-cycle test](efficient-ports-and-protected-coordinate-prices.md) for every eligible price box. A mixed first date nevertheless gives a uniform payoff in the actual game.

Number players $0,1,2,3$. Each chooses a bit at the live state. Read the bit tuple as the integer $j=\sum_i2^i a_i$. Only $j=0$ returns, paying $e_3$ at that stage. On another row use the indicated permanent reward, starting the following stage. The initial stage may pay $e_3$ throughout. Realize each fractional receipt as a forced periodic cycle of four unit prizes. Write $w=(3,0,1,0)/4$, $z=(0,3,1,0)/4$.

| Row | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Successor value | live | $w$ | $z$ | $z$ | $e_0$ | $w$ | $e_2$ | $e_3$ | $e_1$ | $e_0$ | $w$ | $e_3$ | $e_3$ | $w$ | $e_3$ | $z$ |

The rival tuples with mask $2,4,8,1$ respectively cap players $0,1,2,3$ at zero. In each case either the current mask or that mask plus the player's own bit absorbs at a receipt paying the player zero. Nonnegativity proves all four live floors vanish. Each marked state has efficient floor equal to its forced payoff.

All four coordinate units appear, so every admissible capped box has $U_i=1$ for all $i$. The four one-bit changes from row zero pay the movers respectively $3/4,3/4,0,0$. The wait loop is unprotected. Its mean fails both of the first two players' demands. No accessible receipt covers both, since their required shares sum to $3/2$. This defeats both cycle tests.

**Every action is required by the successor-floor menu test.** From any row put an arrow to a row one bit away whenever that actor's own coordinate of the successor floor strictly increases. Any nonempty binary product rectangle satisfying the menu identity contains the ends of all arrows from its rows. Indeed, if the changing player's alternate bit is absent, the corresponding pure rival tuple gives an immediate strict violation of the max identity. Direct substitution in the displayed table gives the cycle
$$
 3\to11\to10\to8\to9\to13\to15\to7\to3 .
$$
Its rows exhibit both bits of every player. From the remaining eight rows there are the paths $0\to1\to3$, $2\to6\to14\to10$, $5\to4\to12\to13$. These paths cover every remaining row. A nonempty admissible rectangle must therefore contain the cycle and hence the entire action cube. This is a finite pure-rival obstruction to the product condition. It does not presume that every actual Nash profile needs every action.

**Actual equilibrium.** On the first date let player zero choose a fair bit. Players one, two, and three play $1,1,0$. Honest play visits rows 6 and 7 and pays $(0,0,1/2,1/2)$ on average over the permanent rewards. Player zero earns zero with either bit. Player one's change leads to rows 4 and 5, both paying it zero. Player two's change leads to rows 2 and 3, paying it $1/4$. Player three's change leads to rows 14 and 15, paying it an average $1/2$. Every unilateral move still absorbs immediately. Independent randomization and the four-date bound on a terminal cycle give the uniform Cesàro conclusions from the live state, and the forced cycles give them from all marked starts. The fair bit is an endogenous payoff lottery chosen simultaneously with the other moves.

**How it was found.** A fixed-seed search of 30,000 four-bit tables found no example. The exact finite search imposed the four original zero-floor witnesses, strict improvement out of each of the 80 proper nonempty binary rectangles, the two solo demands, and unprotected waiting. A satisfiable assignment was extracted and the displayed arrows and equilibrium rechecked directly. From this directory the commands are

```sh
python3 -B two_port_menu_smt.py > /tmp/port-menu.smt2
z3 -T:15 /tmp/port-menu.smt2
python3 -B two_port_menu_witness.py
```

The SMT file has a 12-second internal timeout and 320 MB cap. The fixed-table Python certificate is exact and uses only integer arithmetic. The auxiliary existential first-stage Nash query in `two-port-one-step-nash.smt2` gave the rational mixer $5/8$; the proof above uses $1/2$. The table defeats a universal menu-selection implication. It leaves the original existence question open.
