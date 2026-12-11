# Keeping the entire ordinary top minmax set can lose value

There are two strategic players and three states $S,G,B$. At $S$ the first player's live reward is zero. Its rows are Wait and Risk, and the second player's columns are Left and Right. The next states are

| | Left | Right |
|---|---|---|
| Wait | $S$ | $G$ |
| Risk | $G$ | $B$ |

State $B$ permanently pays zero. At $G$ the first player receives one per date and can stay in $G$ or depart to $B$. The second player can receive the negative of the first player's payoff everywhere. Thus $G$ is live in the physical game and the designated solved set can be $F=\{B\}$.

The physical uniform minmax of the first player is one from $G$ and from $S$. To see the latter directly, use Risk independently with probability $p>0$ at each visit to $S$, and stay forever upon reaching $G$. At each reached date, conditional on the rival playing Right, departure from $S$ is certain and the conditional probability of hitting $B$ is $p$. Only one Right can ever occur in $S$. Thus the unconditional probability of hitting $B$ is at most $p$ for every behavioral rival. The chance of remaining in $S$ for $t$ moves is at most $(1-p)^t$. The expected $N$-date average is at least $1-p-1/(Np)$, since the expected number of dates spent in $S$ is at most $1/p$. This yields the claimed uniform value by first fixing $p$ and then taking all sufficiently large $N$.

The ordinary top set is $C=\{S,G\}$. At $S$, Wait is the only pure move that keeps $C$ against every rival action. After the restriction to such moves, Left at every date keeps $S$ forever and its minmax there is zero. At $G$ the only allowed move is to stay, and the minmax is still one. This shows exactly where restricting *all* states of the ordinary top set can fail. Any fixed fully supported rival policy using Right at $S$ eventually gives the restricted waiter the helpful irreversible transition to $G$; the minimizer instead uses Left surely.

For comparison the discounted physical value from $S$ is exactly $v_\lambda=1-\sqrt\lambda$. The Bellman matrix, divided by $1-\lambda$, has entries $v_\lambda,1,1,0$ in row order. Its value is $1/(2-v_\lambda)$, as equalizing the two opposing choices directly shows. The solution of $v_\lambda(2-v_\lambda)=1-\lambda$ in $[0,1]$ is the displayed value. The highest discounted value is one at $G$. Thus the normalized bias of $S$ is $-1/\sqrt\lambda$, and the [finite-bias top plateau](discount-security-plateau.md) selects $G$ alone, where the restriction does preserve the minmax. The example has uniform equilibrium and does not refute the FC conjecture.
