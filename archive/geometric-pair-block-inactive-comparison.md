# Inactive-player comparisons inside a geometric pair block

December 1, 2026. This is a local result for a quitting-game block with two active players $i,j$ and an inactive player $k$. The selected active players have zero solo quitter payoffs, own reward $-b_i,-b_j<0$ when only their partner quits, and reward $c_i,c_j\ge0$ when both quit. The announced post-block vector is $w$. Write $u=w_j/(b_j+w_j)$ and $v=w_i/(b_i+w_i)$ for the respective aggregate probabilities that $i,j$ are marked. The retention parameters for their backward geometric dates are $a=c_j/(b_j+c_j)$ and $b=c_i/(b_i+c_i)$, with the opposite subscripts intentional. The formulas below concerning $k$ apply to any $u,v\in[0,1)$ and $a,b\in[0,1)$.

Independently, $i$ has no mark with probability $1-u$ and has mark on date $n\ge1$ with mass $u(1-a)a^{n-1}$. Player $j$ uses $v,b$ similarly. Larger $n$ is earlier in physical time. A marked player quits if its date is reached; the earlier quit wins and equal dates give a joint quit. The infinite-backward specification describes the limit of finite calendars starting at date $N$ conditional on no dates larger than $N$, and the comparisons below apply directly to the conditional finite suffixes. At date $n$, $j$'s quit probability is $v(1-b)b^{n-1}/(1-vb^n)$. An active $i$'s honest pre-value is this probability times $c_i$. The equality between waiting and quitting follows because the next price is $(b_i+c_i)$ times $j$'s current odds, also at the last date where the next price is $w_i$. Player $j$ has the symmetric comparison.

## Formula and finite test

For the inactive player let $R_i,R_j,R_{ij}$ be its rewards from singleton or pair absorption while it waits. Let $J_0,J_i,J_j,J_{ij}$ be its rewards from quitting immediately against the indicated subset of current quitters. Write $w_k$ for its post-block price. The probability of reaching date $n$ from the left limit is $d_n=(1-u a^n)(1-vb^n)$. Write $W_n$ for the expected honest payoff conditional on reaching it. Summing the possible actual first exits gives

$$
 H_n:=d_nW_n=(1-u)(1-v)w_k+uR_i(1-a^n)+vR_j(1-b^n)+E(1-(ab)^n),
$$

$$
 E=\frac{uv}{1-ab}\left[-(1-a)R_i-(1-b)R_j+(1-a)(1-b)R_{ij}\right].
$$

For example, at each date $\ell\le n$ the unconditional mass of a true singleton $i$ is $u(1-a)a^{\ell-1}(1-vb^{\ell-1})$. A mark of $j$ on an earlier (larger) date would already have stopped the game, and one on the same date would give a collision. This accounts for the negative cross terms in $E$.

For $t=n-1$, $X=a^t,Y=b^t$, the corresponding numerator of an immediate quit is

$$
 K_n=(1-uX)(1-vY)J_0+u(1-a)X(1-vY)J_i+v(1-b)Y(1-uX)J_j+uv(1-a)(1-b)XYJ_{ij}.
$$

The unprescribed quit is unprofitable exactly when $H_n-K_n\ge0$. If this holds at every date and $w_k$ really caps the prescribed post continuation, the one-step inequalities iterate against every behavioral stopping deviation. A failing comparison at a reached date gives a deviation by playing honestly until then and quitting. For multiple quit labels one tests each of their own reward tuples $(J_0,J_i,J_j,J_{ij})$.

There is a finite exact test for all integers $n\ge1$. After inserting $n=t+1$, the difference is a linear combination of $1,a^t,b^t,(ab)^t$. Combine coinciding bases and remove zero coefficients. If a base is zero, evaluate $t=0$ separately ($0^0=1$) and discard that base for $t\ge1$. If the remaining expression is identically zero the comparisons hold. Otherwise let $R$ be its largest remaining positive base and $c$ the corresponding coefficient. A negative $c$ implies failure eventually. For positive $c$ with negative lower coefficients, let $S<R$ be the largest base with negative coefficient and $L$ the sum of absolute values of all negative coefficients. Find an integer $m$ with $LS^m\le cR^m$, which exists since $S/R<1$. For all $t\ge m$ the expression is nonnegative, so only the preceding integer dates require checking. With no negative lower coefficients it is already nonnegative. This calculation uses just finitely many powers and sign tests; it also handles a zero pre-block comparison.

## A strictly safe pair of endpoints and a profitable interior quit

Set $b_i=b_j=c_i=c_j=1$, $w_i=1/3$ and $w_j=1$. Then $a=b=1/2$, $u=1/2$ and $v=1/4$. The physical effective collision reward for either active player, conditional on both being marked, is zero: with probabilities $1/3$ each, it quits first for zero, the rival quits first for $-1$, or both quit for $1$. Thus the neutralized macro prescription really does leave both active players indifferent. For $k$ set

$$R_i=-16,\qquad R_j=34,\qquad R_{ij}=12,\qquad w_k=35/24,\qquad J_0=J_i=J_j=J_{ij}=0.$$

Writing $z=2^{-n}$, substitution gives

$$H_n=z^2-z/2+3/64,\qquad d_n=(1-z/2)(1-z/4).$$

Indeed the no-mark term is $35/64$, the sum of the single-mark coefficients is $1/2$ and $E=-1$. At the pre-endpoint the conditional wait price is $3/64>0$. At the post-endpoint it is $35/24>0$, and even the last active date has wait price $1/14>0$. Immediate joining gives zero at every date, including in a comparison using redistributed marked-pair rewards, because every relevant $k$-quit coalition pays it zero. The unredistributed one-shot macro also favors waiting: using the original $R_{ij}$ the wait payoff is $19/64>0$.

At $n=2$, however, $H_2=-1/64$ and $d_2=105/128$. The conditional wait payoff is $-2/105$. The physical deviation which waits until that date and quits gains exactly $1/64$ from the left limit. In the calendar starting at $N\ge2$ the gain is $1/(64d_N)$, which tends to $1/64$. Thus endpoint and macro checks do not suffice even asymptotically.

The post vector can be an actual continuation in a single-live-state game. Add a player who waits throughout the block and quits for sure beginning on the first post date. On every coalition containing that player, pay $(w_i,w_j,w_k)$ to the three original players and zero to the added player. Give the added player zero throughout, use zero running payoffs, and prescribe the original players to wait at each post date. This post profile is a genuine Nash equilibrium, and the inactive player's profitable interior deviation remains. This example refutes only the proposed endpoint test.

An independent reader reconstructed the suffix formula, the sign-test principle and the exact gain. The formulas and witness are paper calculations. No solver, Lean session or build was launched for this check.
