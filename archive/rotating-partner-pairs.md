# Rotating the three hostile partner pairs

Consider the six-player, one-live-state quitting game with three disjoint partner pairs. Write $R_k(H)$ for player $k$'s absorbing reward if exactly $H$ quit. A solo quitter $i$ earns zero, its partner earns $-1$, and the four outsiders receive $A_{ki}>0$, with $\sum_{k\text{ outside }i\text{'s pair}}A_{ki}>1$ for each $i$. In a joint quit by the two partners $i,j$, they earn $c_i,c_j\ge0$, which can differ, and each outsider earns $V_k(ij)\ge0$. Live rewards are arbitrary bounded vectors. These singleton assumptions include the three-pair table with partner payoff $-3$ and outsider payoff one after dividing rewards by three. The restrictions below on simultaneous quits are additional hypotheses. [One harmed recipient per singleton](single-negative-recipients.md)

For $k\notin H$ put $d_k(H)=R_k(H\cup\{k\})-R_k(H)$. Choose $B>0$ bounding all $A_{ki},c_i,V_k(ij)$ above. Suppose some $d>0$ satisfies, for every partner pair $i,j$ and every outsider $k$,
$$
  d_k(\{i\})\le-d,\qquad d_k(\{j\})\le-d,\qquad
  d_k(\{i,j\})\le 2d/B .
$$
Then this game has an ordinary uniform Nash payoff. In a three-date periodic calendar each pair in turn has both partners independently mix between quitting and waiting, while the other four wait. This criterion uses finite hazards. The [near-certain pair argument](near-certain-pair.md) concerns a different regime.

## Constructing the calendar

Work backwards from a vector $z\in[0,B]^6$ paid upon unanimous waiting. At the phase of pair $i,j$, take the respective quit odds
$$
             x=z_j/(1+c_j),\qquad y=z_i/(1+c_i).
$$
Odds $x$ mean quit probability $x/(1+x)$. Player $i$'s payoff from waiting is $(z_i-y)/(1+y)$, equal to its payoff $c_i y/(1+y)$ from quitting. The analogous equality holds for $j$. The resulting before-phase value $T_{ij}z$ has these two coordinates and, for each outsider $k$, coordinate
$$
     \frac{z_k+x A_{ki}+y A_{kj}+xy V_k(ij)}{(1+x)(1+y)} .
$$
This map preserves the cube. When $c_i=c_j=0$ it resets both partner coordinates to zero.

Compose the three maps once each in any fixed backward order, giving $F$. Every derivative $D_{ij}=DT_{ij}(0)$ is nonnegative. Each unprocessed outsider coordinate retains its input and may increase. The column for $z_i$ retains $c_i/(1+c_i)$ at $i$ and contributes $A_{kj}/(1+c_i)$ at each outsider $k$. Its column sum exceeds one by $(\sum_k A_{kj}-1)/(1+c_i)$, with the sum over outsiders. The same calculation holds for $z_j$. Let $\beta>0$ be the smallest of the six excesses. Processing a pair in the linearized cycle increases total mass by at least $\beta$ times that pair's current mass. Before a pair is first processed its coordinates have never decreased. Consequently
$$
                 \|DF(0)z\|_1\ge(1+\beta)\|z\|_1\qquad(z\ge0).
$$
For small nonnegative $z$ the differentiable map $F$ therefore has $\|F(z)\|_1\ge(1+\beta/2)\|z\|_1$. Choose a strictly positive $e$ in the cube. By Brouwer the cube map $(1-\eta)F+\eta e$ has a fixed point for every $0<\eta<1$. These fixed points cannot approach zero as $\eta\downarrow0$: in the displayed neighborhood their norm would be at least $(1-\eta)(1+\beta/2)$ times itself plus $\eta\|e\|_1$. A convergent subsequence yields a nonzero fixed point of $F$.

Its cycle has some positive processed coordinate, since zero odds leave the other coordinates unchanged and every coordinate is processed once. At that update every member of the next pair gets positive value from an outsider singleton. Successive updates and periodicity then give strictly positive odds to both partners at every phase. Read the phases in reverse of the construction order. Their continuation vectors equal their actual expected terminal rewards by the recursion and geometric decay of survival.

## Incentives and scope

For outsider $k$, the gain from quitting now relative to waiting has numerator
$$
      -z_k+x d_k(\{i\})+y d_k(\{j\})+xy d_k(\{i,j\})
$$
over the positive denominator $(1+x)(1+y)$. It is nonpositive, since $x,y\le B$ give $2xy/B\le x+y$. The partners' equalities were proved above. Every deviator faces positive rival quit probability in each period, including when the deviator always waits. Thus time to absorption has uniformly bounded mean against all unilateral behavioral deviations. Iterating the one-step upper comparisons proves terminal Nash optimality, and bounded live rewards change each horizon-$N$ expected average from the corresponding terminal evaluation by $O(1/N)$, uniformly in deviations. The statement also holds if absorbing payments begin on the date after quitting, at the cost of one additional date in this bound.

**Why arbitrary outsider joining gains cannot be admitted here.** Set all participating partners' joint receipts to zero. Give every outsider a premium $\epsilon>0$ for joining either solo quitter from the active pair, and zero premium for joining the pair together. This is consistent across the table: cross-pair doubles specify a separate receipt for each of their two quitters, and a triple containing a full partner pair has a unique outsider. These changes affect no reward observed on the proposed calendar. At every phase the two members of the *next chronological pair* have zero continuation value because their own phase resets them. Either can join the current trial for a strictly positive gain $\epsilon(x+y)/[(1+x)(1+y)]$. Hence even arbitrarily small such premiums exclude every nonzero fixed point of this three-pair calendar as a terminal Nash equilibrium. Other calendar designs remain possible. For instance, setting all rewards on coalitions of size at least four to zero gives an immediate all-quit equilibrium in this counterexample to the construction.
