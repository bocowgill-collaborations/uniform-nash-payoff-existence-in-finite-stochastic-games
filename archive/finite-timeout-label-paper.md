# Finite public identification on a timeout event

Fix a finite public prefix tree of a finite stochastic game, with a fixed initial state and fixed independent behavioral prescriptions. The tree may stop early. Let $D$ denote its timeout leaves and $q$ their total honest probability. If $n$ is the positive number of players, there exists a deterministic label at every timeout leaf such that, under any unilateral behavioral deviation, the unconditional probability of entering $D$ and assigning a wrong label is at most $2n^2\sqrt q$. This weaker constant than the published theorem suffices for nominal stopping-tree implementation. The finite proof below uses raw path masses, including outcomes of zero honest probability. [Alon, Gunby, He, Shmaya and Solan, Theorem 2.6 and Remark 2.10](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

At a fixed leaf $a$, let $c(a)$ be the product of physical chance probabilities and $p_k(a)$ the product of player $k$'s prescribed probabilities along that history. The honest mass is $P(a)=c(a)\prod_k p_k(a)$. For a pure plan $u$ of player $i$ on the prefix, replace only $p_i(a)$ by the indicator that $u$ is consistent with the player's choices on that leaf. Write $L_i^u$ for this law. For another player $j\ne i$ and plan $v$, write $L_{ij}^{u,v}$ for the law where both prescriptions are replaced. For every leaf, including null honest leaves,
$$
L_i^u(a)L_j^v(a)=P(a)L_{ij}^{u,v}(a).
$$
Each $L_{ij}^{u,v}$ is the law of actual play with two deterministic overrides, so its total mass on $D$ is at most one. Early stopping is harmless because the leaves are disjoint terminal prefixes.

The statistical adversary chooses a pair consisting of a player and one of that player's finite pure plans. Given an adversary mixture $\lambda$, put $m_i(a)=\sum_u\lambda(i,u)L_i^u(a)$. For $i\ne j$, define $B_{ij}=\sum_{u,v}\lambda(i,u)\lambda(j,v)L_{ij}^{u,v}$. Then $m_i m_j=P B_{ij}$ pointwise and $B_{ij}(D)\le1$. The product identity gives
$$
\Big(\sum_{a\in D}\min(m_i(a),m_j(a))\Big)^2
\le P(D) B_{ij}(D)\le q
$$
by Cauchy–Schwarz, because $\min(x,y)^2\le xy$ for nonnegative $x,y$. Label each timeout leaf with a player attaining the largest $m_i(a)$. Each unselected mass is at most the overlap of this player with the selected one, so the total Bayesian error is bounded by the sum of the ordered pair overlaps. It is at most $n^2\sqrt q$ for every adversary mixture.

There are finitely many deterministic label maps. The finite matrix minimax theorem supplies a mixture of them with error at most $n^2\sqrt q$ against every pure adversary choice. At each leaf choose a label of largest marginal probability under that mixture. If the rounded label differs from the true deviator, the true label had marginal probability at most one half, so rounding costs at most twice the mixed error on every leaf. This produces one deterministic labeling with the claimed bound simultaneously for all pure adversary choices. A behavioral deviation on a finite tree has the same leaf law as the mixture of pure plans obtained by independently drawing its action at every prefix where it may move. Consequently the bound holds for every behavioral deviation. The mixture is used only in the proof of a deterministic label's existence.

A predetermined player label has no vanishing bound. In a one-stage two-player game let timeout require both players to choose 1. Prescribe 1 with probabilities 1 and $q$ for players 1 and 2 respectively. A labeling that blames player 1 on timeout fails with probability one when player 2 deviates to 1. Interchanging the players covers the other predetermined label. In the symmetric variant with both prescribed probabilities $\sqrt q$, each can raise the probability of timeout to $\sqrt q$, so even the best deterministic label cannot in general replace the square-root rate with a rate linear in $q$.

This step addresses timeout identification. Implementing the nominal tree in Lean still requires instantiating the finite leaf and pure-plan spaces, matching their history laws, installing coercion-free continuation profiles and uniform minmax punishments, and bounding the finite prefix contribution for every sufficiently large horizon. The endpoint comparisons concern the actual state at a leaf, including leaves attainable only under a deviation.
