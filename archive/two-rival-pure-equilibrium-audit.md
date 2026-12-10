# Checking the pair-to-triple minmax comparison

I independently reconstructed the [two-rival multiplier and immediate-coalition theorem](two-rival-security-and-terminal-coalitions.md). With $i$ facing two independent stationary rivals of positive finite quit odds $x,y$ and own solo payoff zero, the signs of the wait and quit alternatives are the signs of
$$
 A_jx+A_ky+cxy,\qquad b_jx+b_ky+dxy .
$$
Uniformly over all behavioral responses in this stationary experiment, the time to absorption has bounded expectation because the rival hazard is fixed and strictly positive. The greater of the two pure terminal ratios thus bounds every limiting response payoff by one-step iteration. If both were strictly negative the true physical upper minmax could not be zero.

Dividing by $xy$ and scaling by positive numbers identifies the possible test vectors with the strictly positive cone in three variables. Write $A=(A_j,A_k,c)$ and $b=(b_j,b_k,d)$. Some $A_j$ or $A_k$ equals $-1$, so a strictly positive vector $v_0$ has $A\cdot v_0<0$. Every $v\ge0$ satisfying $A\cdot v\le0$ is approached by $v+\varepsilon v_0>0$ with strictly negative $A$-score. Hence the sign implication is $b\cdot v\ge0$ on this whole closed cone. Its dual cone gives exactly $b+\lambda A\ge0$ for some finite $\lambda\ge0$. In particular $c\le0$ forces $d\ge-\lambda c\ge0\ge c$. In the elementary boundary proof for $c=0$, choose the rare omission to leave the hostile solo rival in place. Such a member always exists for the two-rival set in the four-partner game.

For any physical four-player table the following is the exact finite test for an immediate equilibrium with three or four quitters (where immediate equilibrium means a Nash product for the true terminal receipts):

* Either $r_i(I)\ge r_i(I\setminus\{i\})$ for every $i$.
* Or for at least one $k$, $r_k(I\setminus\{k\})\ge r_k(I)$ and $r_i(I\setminus\{k\})\ge r_i(I\setminus\{i,k\})$ for every $i\ne k$.

This follows by enumerating the two actions of each player at each of those pure profiles, even in the event of equality. Under the zero-floor hypotheses only the comparisons with strictly positive pair outsider payoff on the right can fail internally. In particular if all those pair receipts are nonpositive every triple is internally stable and either the grand coalition is stable or a strictly departing actor can remain outside its stable complementary triple. Under any unilateral behavioral deviation at least two other players still quit at the first date. Thus each profile's $N$-stage expected averages and every deviator's averages differ from their true terminal receipts by at most $2M/N$ for payoffs bounded by $M$. A horizon threshold chosen from this bound handles both FC inequalities with the same pure profile for all larger horizons. The explicit table in [the period-two construction](generic-partner-pair-cycle.md) has actual zero floors and strictly profitable departures at every triple and at the grand coalition. There the positively paid pair outsiders cannot be left untested.

## A complete sign test for nonnegative upper minmax

For completeness, with any number of rivals, one live state, bounded physical payoffs and own solo payoff zero, $m_i\ge0$ is equivalent to
$$
  \text{for every product }r\text{ of current rival marginals},\qquad
              C_i(r)\ge0\ \text{or}\ Q_i(r)\ge0 .
$$
Here $C_i(r)$ is the unconditional immediate absorbing contribution under Wait, $Q_i(r)$ the expected true receipt under Quit, and $h(r)$ the probability of a rival quit. Necessity follows by repeating a product violating the condition, since $h(r)>0$ then; stationarity bounds the terminal best reply above by $\max\{C_i(r)/h(r),Q_i(r)\}<0$ with uniformly bounded expected duration.

For sufficiency, against any fixed public behavioral rival strategies the player knows the independent rival product prescribed at each public history. For $0<\epsilon<1$, quit immediately if $Q_i(r)\ge-\epsilon$. Otherwise $C_i(r)\ge0$ by the sign test, and $h(r)>\epsilon/M$ since $|Q_i(r)|\le Mh(r)$ from the zero own-solo receipt. Prescribing Wait in that case gives expected true immediate prize plus the reference $-\epsilon$ on survival at least $-\epsilon$. Every date ends with probability at least $\min(1,\epsilon/M)$ when $M>0$, regardless of the sequence of future rival products. Bounded stopping and the uniform geometric tail give terminal receipt at least $-\epsilon$, and the $N$-stage expected average is at least $-\epsilon-O(M(1+M/\epsilon)/N)$. This qualifies as the test of the upper minmax: the deviating reply can depend on the given opponents' strategies. The all-zero physical payoff case is immediate. If the live all-wait flow is $-1$ as in the partner table, rivals always waiting bound the player's upper minmax by zero, giving an exact test for equality. The all-products sign test uses simultaneous independent actions of **all** remaining rivals, a stronger scope than checking the two-rival faces alone.

This audit is on paper. No new computation or build was run.
