# Public bits for Simon’s four-player quitting game

For every $0<\varepsilon\le1$, Simon’s example admits a terminal $\varepsilon$-Nash equilibrium with at most one player assigned a positive quitting probability at each public history and at most $\lceil\log(99/\varepsilon)/\log(99/2)\rceil-1$ fair public bits along any live path. The first block has a deterministic label. Each subsequent bit is revealed only after the preceding block survives. The [companion lower bound](public-signal-depth.md) gives the corresponding logarithmic necessity for serial profiles.

## Payoffs and block promises

Index players by $\mathbb Z/4\mathbb Z$. The raw payoff from perpetual continuation is zero. If a single player quits, she receives 1, her opposite receives 100 and the other two receive zero. With two quitters, either quitter receives at most 99. These are the only entries needed below because even a deviating profile has at most two actual quitters. Subtract 1 from every payoff, including perpetual continuation, so that the normalized solo quitting payoff is zero and the normalized perpetual payoff is $-1$. This shift preserves regret. [Simon, *A Topological Approach to Quitting Games*, introduction](https://doi.org/10.1287/moor.1110.0524)

Let $e_i$ be the coordinate vector of player $i$. A block with label $i$ assigns its quitting probability to player $j=i+2$, whose normalized singleton payoff vector is

$$
r^j=99e_i-e_{i-1}-e_{i+1}.
$$

Set $\rho=2/99$, $W_i=97e_i$, and $Y_i=(W_{i-1}+W_{i+1})/2$. Direct substitution gives

$$
W_i=(1-\rho)r^j+\rho Y_i .
$$

Fix integers $K,L\ge1$. Start with a prescribed label $i_0$. During each of the $L$ dates of a block the named player quits independently with probability $h=1-\rho^{1/L}$. Everyone else continues. If a block survives and fewer than $K$ blocks have been played, a fresh fair bit chooses the next label, $i-1$ or $i+1$. If the last block survives, everyone continues forever. The promises specialize the vertex construction in the proof of Solan and Solan’s Theorem 4.1. The finite cutoff and its bounds follow below. [Solan and Solan, *Quitting Games and Linear Complementarity Problems*, §4](https://arxiv.org/pdf/1707.02598)

## Exact payoff after truncation

Assign the comparison payoff $Y_i$ on survival of the last block with label $i$. With $m$ dates left in any current block, the conditional promised payoff vector under prescribed play is

$$
V_i(m)=\bigl[1-(1-h)^m\bigr]r^{i+2}+(1-h)^mY_i,
\qquad 0\le m\le L .
$$

Its endpoints are $V_i(L)=W_i$ and $V_i(0)=Y_i$. Every intermediate vector lies on the segment between those endpoints, so its coordinates are nonnegative. Its coordinate for the named player $i+2$ is identically zero. At a surviving block boundary the public bit gives conditional mean $Y_i$ for the next promise.

Write $P e_i=(e_{i-1}+e_{i+1})/2$. Each block survives with probability $\rho$ independently of its label, so the probability of reaching the cutoff is $\rho^K$. Conditional on reaching it, the expected final comparison promise is $97P^K e_{i_0}$. Replacing this promise by the actual normalized payoff $-\mathbf1$ gives the exact honest **raw** payoff

$$
u^{K,L}=\mathbf1+97e_{i_0}
 -\rho^K\bigl(\mathbf1+97P^K e_{i_0}\bigr).
$$

For $K\ge1$, $P^K e_{i_0}$ is uniform on the two labels of the appropriate parity. The largest coordinate loss from the cutoff is therefore $(99/2)\rho^K$.

## Unilateral deviations

Consider any behavioral deviation, allowing its decisions to depend on every bit revealed so far, the date and its entire private history. At a live date, continuing yields the current comparison promise in conditional expectation for the deviator’s coordinate, using the prescribed continuation values for the next date. For an inactive player this is the defining recursion for $V_i(m)$. For the named player there are no rival quits and her own current and next promises are both zero, with the next promise taken in expectation at a block boundary.

If the deviator quits while named, she receives zero in normalized units. If she quits while inactive, she receives zero unless the named player also quits. In that event she receives at most 98. Conditional on her decision at this date, the named player’s independent hazard is $h$. Thus a quit yields at most the current nonnegative promise plus $98h$. At the cutoff the deviator can receive at most zero in normalized units, even if she waits an arbitrary time before quitting. This is at most her final comparison promise.

Weighting the one-date excess by the probability of the deviator actually quitting at that date and summing over the $KL$ dates gives total excess at most $98h$, since a unilateral quitter acts for the last time when she quits. The continuation terms telescope through the fair bits. Every deviation therefore earns at most its initial raw promise plus $98h$, and its gain over prescribed play is at most

$$
98h+\frac{99}{2}\rho^K.
$$

Taking $L=\lceil196\log(99/2)/\varepsilon\rceil$ gives $98h\le\varepsilon/2$ by $1-e^{-x}\le x$. Taking $K=\lceil\log(99/\varepsilon)/\log(99/2)\rceil$ makes the second term at most $\varepsilon/2$. There are at most $K-1$ public revelations, each a single fair bit. Under prescribed play the $k$-th bit is drawn with probability $\rho^k$, so the expected number of bits is $\sum_{k=1}^{K-1}\rho^k\le2/97$.
