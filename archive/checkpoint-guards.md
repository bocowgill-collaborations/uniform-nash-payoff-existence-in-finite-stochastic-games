# Alternating protection in two quitting games

Each game has two live states, $A,B$, and switches to the other state after unanimous continuation. The live payoff is zero. A singleton quitter earns 1. A protected quitter earns 1 against every set of rival quitters. An unprotected quitter facing at least one rival quitter earns one less than she would earn by continuing against the same rivals. All players observe the calendar. The following equilibria use independent behavioral strategies.

## Four players in opposite pairs

Number the players $0,1,2,3$ in cyclic order. A continuing player earns 100 if her opposite player quits and zero otherwise. State $A$ protects players $1,3$, and $B$ protects $0,2$.

At $A$, only player 1 quits, with certainty. At $B$, only player 0 quits, with certainty. At either state, the protected partner of the designated quitter receives 100. Joining would pay 1. Each unprotected player receives zero. Joining would pay $-1$, because her opposite player continues. If the designated quitter waits, her designated neighbor quits at the next state. The original quitter then earns zero by continuing or $-1$ by joining. Quitting immediately earns 1.

These comparisons hold at both states, so the profile is an exact pure positional subgame-perfect equilibrium. From $A$ the payoff vector is $(0,1,0,100)$, and from $B$ it is $(1,0,100,0)$. They are also equilibrium payoffs for every finite Cesàro horizon with zero live flow. At a one-period horizon the prescribed quitter who waits receives zero, and at any longer horizon the next designated neighbor stops for certain.

The placement of protected players matters. In the same opposite-partner table, if two adjacent players in one state are both protected, those two can quit together with certainty. Each receives 1 and would receive zero by withdrawing. Each remaining player receives 100 because her opposite quits and can receive at most 99 by joining if unprotected, or 1 if protected. This simultaneous pair therefore implements an equilibrium at that state independently of its continuation.

## Six players in directed three-cycles

Name the teams $a_0,a_1,a_2$ and $b_0,b_1,b_2$. Each continuing player earns 100 if her own team's predecessor, with index one smaller modulo three, quits. She earns zero upon any other absorbing outcome. State $A$ protects all three $a$-players. State $B$ protects all three $b$-players.

At either state every pure action profile with immediate absorption admits a profitable unilateral change that still results in absorption. An unprotected quitter facing a fellow quitter strictly benefits from withdrawing. If the sole quitter is unprotected, each protected player prefers joining to continuing. When only protected players quit, a single quitter leaves one of her two protected teammates without a quitting predecessor, and that teammate prefers joining. A pair or triple of protected quitters contains a player whose predecessor also quits. That player prefers withdrawing for 100. A period-six equilibrium uses a single randomizing player at each date.

Let $0<r<1/2$ solve
$$
 100r^3=1+r+r^2+r^3+r^4.
$$
The difference of the two sides is negative at zero and positive at one half. Existence follows by continuity. At successive dates designate
$$
 a_0,\ b_0,\ a_1,\ b_1,\ a_2,\ b_2
$$
and repeat, starting in $A$. The designated player quits with probability $1-r$. Every other player continues. If the initial state is $B$, start at a $b$-phase. Each designated player belongs to the team protected at her date.

Fix a player $i$. Count phases $0,\ldots,5$ starting at her own designation. Her predecessor is designated at phase 4. In the other four phases some player other than herself or her predecessor may quit. Conditional on reaching each phase, the continuation payoffs to $i$ are
$$
 (V_0,V_1,V_2,V_3,V_4,V_5)=(1,1,r^{-1},r^{-2},r^{-3},r).
$$
Indeed, $V_0=(1-r)+rV_1$, and $V_s=rV_{s+1}$ for $s=1,2,3,5$, with indices modulo six. At the predecessor's phase $V_4=100(1-r)+rV_5$. The defining polynomial, multiplied by $1-r$, gives $100r^3(1-r)=1-r^5$, which verifies this last equation. The actual expected payoffs solve the same equations, whose bounded solution is unique because survival for one full cycle under the profile has probability $r^6<1$.

At phase 0 the designated player receives 1 by quitting alone, and $V_1=1$ by continuing. At phases 2 and 4 she is protected, and her prescribed continuation gives $r^{-1}$ and $r^{-3}$, respectively, both exceeding her quitting reward of 1. At phases 1, 3 and 5 the designated rival is from the other team. If $i$ quits, she receives 1 when that rival continues and $-1$ when the rival quits, so her quitting payoff is $2r-1$. Her continuation payoffs $1,r^{-2},r$, respectively, all exceed $2r-1$. These inequalities verify the two actions in every role and phase.

For an arbitrary history-dependent unilateral deviation, each complete block of six stages contains five designated opponents. Survival through $k$ blocks has probability at most $r^{5k}$, because at the five opponents' dates fresh independent quit trials retain their prescribed probabilities. Iterating the verified one-step inequalities bounds the deviator's expected reward up to any finite truncation, assigning $V$ on survival. The survival term tends to zero because $V$ is bounded. Thus the profile is an exact subgame-perfect equilibrium for the terminal reward, from every phase.

The same tail estimate is uniform over deviations and gives $\mathbb E[\tau]\le6/(1-r^5)$, where $\tau$ is the first quitting stage. If absorption occurs at $\tau$, the $N$-stage Cesàro payoff with zero live flow differs from the terminal payoff by at most $100\min\{1,(\tau-1)/N\}$. For both the prescribed profile and any unilateral deviation, the expected difference is at most $600/[N(1-r^5)]$. Hence the finite-horizon deviation gain is at most $1200/[N(1-r^5)]$ at every phase, giving a uniform equilibrium payoff.
