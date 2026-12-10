# Tight minmax extensions and continuous payoff selection

The [tight-security theorem](tight-security-regions.md) produces a unique uniform payoff equal to the vector of upper minmax values. A reduction to that theorem might try to decode the original payoff directly from this vector. The following obstruction already occurs in a fixed one-decision game.

## A uniform error bound for a selection obstruction

Two players independently choose $L$ or $R$ once. The game then absorbs at the publicly observed tuple. For each active player $i$, the permanent payoff is zero when $i$ chooses $R$ and $t+\mathbf 1_{a_{-i}=L}$ when $i$ chooses $L$, where $-2\le t\le 1$. A passive player receives $\mathbf 1_{a_1=L}$ and a further passive player receives minus the sum of the other three payoffs. The initial stage has the same payoff as its successor. Transitions are deterministic and independent of $t$. Every behavioral deviation therefore has precisely the ordinary one-decision consequences at every horizon. All stage payoffs sum to zero.

There is no continuous function $f:[-2,1]\to\mathbb R$ such that for each $t$ some profile of regret at most $e=1/100$ pays the first passive player within $e$ of $f(t)$. To see this, write $p,q$ for the probabilities of $L$. The first and second players' gains from switching $R$ to $L$ are $t+q$ and $t+p$ respectively. At $t=-2$, player 1 can gain at least $p$ by choosing $R$, so $f(-2)\le2e$. At $t=1$, choosing $L$ gains at least $1-p$, so $f(1)\ge1-2e$.

If $p\in[1/4,3/4]$, the two first-player deviations imply $|t+q|\le4e$. If $q\le1/8$, then $t+p\ge1/4-1/8-4e$, so player 2 gains more than $e$ by choosing $L$. If $q\ge7/8$, player 2 similarly gains more than $e$ by choosing $R$. Thus $q\in[1/8,7/8]$ and the two second-player deviations imply $|t+p|\le8e$.

Continuity gives $s<u$ with $f(s)=1/3$, $f(u)=2/3$. The corresponding $p$'s lie in $[1/4,3/4]$. Consequently $|s+1/3|\le9e$ and $|u+2/3|\le9e$, contradicting $s<u$. The obstruction allows an entirely different witness profile and common threshold at every $t$. It also applies to any exact equilibrium selector. At $-1<t<0$ the two pure coordination equilibria and the interior equilibrium $p=q=-t$ show how the obstruction arises. The original games all have exact uniform equilibria.

The [same-support continuity of upper minmax](fixed-support-rational-reduction.md) now rules out a fixed finite tight extension with continuous reward and transition parameters, constant support, and a continuous decoder of its minmax prices purporting to satisfy even these approximate requirements uniformly on the interval. This includes continuous, uniformly accurate direct recovery of physical payoffs from those prices. A reduction can still select an equilibrium profile inside a fiber discontinuously, use endogenous prices with multiple solutions, change the transition support, or lack a common precision parameter across input games.

## Joint opt-out

If a constant-sum extension gives **every** player an all-rivals behavioral security strategy guaranteeing its own lower bound $c_i$ with error $\eta$ for every horizon beyond its threshold and $\sum_i c_i=C$, combining these strategies gives a profile with regret at most $n\eta$ at every such horizon. Indeed all players' honest payoffs are bounded below by $c_i-\eta$, and every deviator earns at most $C-\sum_{j\ne i}(c_j-\eta)=c_i+(n-1)\eta$. Taking the maximum threshold works for all players and finitely many starting states. The same calculation works with $c_i(s)$ depending on the initial state. Consequently individually enforceable opt-outs that permanently suppress the original game can themselves form a tight equilibrium. A proof extracting physical play from *every* equilibrium cannot infer that such opt-outs are rare. Upper minmax security against given opponents, with a different response for different opponents, does not by itself supply these jointly playable guarantees.

These obstructions concern proposed reduction methods. They do not resolve FC #7957. Both proofs are algebraic and no search or build is needed.
