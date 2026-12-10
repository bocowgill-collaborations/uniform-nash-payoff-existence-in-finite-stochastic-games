# Replacing a minmax timeout by another finite prefix

Work in the reduced finite game of the [full-game obstruction theorem](full-game-obstruction.md). Actual live-stage flows may be arbitrary. Each finite test tree pays the true absorbing reward or, at a marked live timeout, the upper minmax vector of its final state. Live-stage flows are omitted from the test. Let $q_s$ be the minimum timeout probability among limiting tree summaries with zero regret from state $s$. These minima exist by boundedness and closure. The premises and quantifiers of the original problem are recorded in [the main handoff](PICKUP.md).

## Single-state obstruction

Suppose finite prefixes from $s$ have regret tending to zero and timeout probability tending to $q_s$. Pass to a subsequence so their honest probabilities of timing out at each state $y$ converge to $p(y)$. Fix a state $y$ with $p(y)>0$. Suppose finite prefixes from $y$ approach a summary $(v,v,r)$, where $r<1$ and the first two entries are the honest and best-response payoffs. Then some player $i$ has $v_i>m_i(y)$. Along a subsequence a unilateral deviation increases the probability of timing out at $y$ in the original prefix by an amount bounded away from zero. Its loss in original payoff is strictly less than the extra continuation value of that probability increase, with a positive margin.

In particular, **no minimizing sequence can put positive limiting timeout mass on a state from which the timeout probability can be made strictly less than one at vanishing regret while preserving the full minmax vector.** When the maximal selected timeout $q_*<1$, every timeout location with positive mass must have strictly positive continuation surplus for a player who can unilaterally make that particular boundary state more likely. This follows by using the selected summary $(w(y),w(y),q_y)$ from that location.

**Proof.** Let a parent prefix have honest payoff $u$, total timeout $q$, and timeout law $p_\sigma(z)$ on live states. Let $g_i(\tau)$ and $p_\tau(z)$ be player $i$'s payoff and the timeout law under a prefix deviation $\tau$. At timeout states $z$ in a chosen set $B$, reset to a child prefix from $z$. Write its honest payoff, best-response ceiling and timeout probability as $U(z),D(z),r(z)$. The composite honest timeout probability is
$$
 q-\sum_{z\in B}p_\sigma(z)(1-r(z)).
$$
The composite gain from a prefix deviation followed by optimal child replies is
$$
 g_i(\tau)-u_i+
 \sum_{z\in B}\left[
 p_\tau(z)(D_i(z)-m_i(z))-p_\sigma(z)(U_i(z)-m_i(z))
 \right].
$$
This expression is maximized over prefix deviations to find the full best-response gain. Given the prefix history, the opponent policies in the child reset, so a conditional deviator faces the child's ordinary best-response problem even at leaves with zero honest probability. A maximizer can choose a pure action at each history by backward induction. Conversely she can paste the maximizing child replies at the corresponding leaves. There is no extra randomization or coordination at a timeout. Using $D_i(z)=U_i(z)=v_i(z)$ in the gain formula changes it by at most twice the maximum child payoff error, because each endpoint law has mass at most one. This bound is independent of the parent length.

For $a>0$, all prefixes from $s$ with timeout at most $q_s-a$ have regret bounded below by some $c_s(a)>0$ if there are any such prefixes. Otherwise a bounded subsequence of their summaries with regret tending to zero would contradict the minimum $q_s$. Take $B=\{y\}$ and $a=p(y)(1-r)/2>0$. Eventually each composite has timeout at most $q_s-a$. Select a deviating player and maximizing prefix plan for that composite. After taking a subsequence the player is fixed. The gain formula shows that
$$
 g_i(\tau)-u_i+(p_\tau(y)-p_\sigma(y))(v_i-m_i(y))\ge c_s(a)-o(1).
$$
The original prefixes have $g_i(\tau)-u_i\le o(1)$ uniformly in $\tau$, and $v_i\ge m_i(y)$ by the prefix ceiling bound. Therefore $v_i>m_i(y)$ and
$$
 p_\tau(y)-p_\sigma(y)\ge \frac{c_s(a)-o(1)}{v_i-m_i(y)}.
$$
Rearranging the preceding gain bound also gives the claim about the original payoff loss. This proves all assertions. ∎

## A finite-state amplification criterion

Let $C$ be a set of live states. For each $s\in C$ suppose there is a sequence of finite prefixes with both honest payoff and best-response ceiling converging to $m(s)$. Suppose their honest timeout laws converge to the rows of a substochastic matrix $P$ supported on $C$. If $e_s^{\mathsf T}P^k\mathbf 1\to0$, where $e_s$ is the unit vector at $s$, then $m(s)$ is an ordinary uniform equilibrium payoff from $s$. Equivalently for this finite matrix, every state reachable from $s$ along positive entries has a path to a row of sum less than one.

**Proof.** For fixed $k$, use the specified prefixes for at most $k$ successive blocks. At a live timeout in $C$ reset to the next block at its actual state. Leave any timeout outside $C$ at its original minmax payoff. Conditional on any reachable history and for any unilateral continuation, the deviation ceiling for $k$ blocks differs from the one-block ceiling by at most the error for $k-1$ blocks. This is the child ceiling substitution in the previous proof. The honest payoff has the same bound using the honest child values. More precisely, if all one-block ceilings and honest payoffs at states in $C$ differ from $m$ by at most $\delta$, the $k$-block values differ by at most $k\delta$. Induct from the minmax boundary and use that timeout laws have mass at most one, even under a deviation.

As the one-block index tends to infinity, fixed-$k$ limiting timeout probability is $e_s^{\mathsf T}P^k\mathbf1$. Write $P_n$ for the actual within-$C$ timeout matrix and $b_n$ for the vector of external timeout masses. The exact probability after at most $k$ blocks is
$$
 e_s^{\mathsf T}P_n^k\mathbf1+
 \sum_{j=0}^{k-1}e_s^{\mathsf T}P_n^j b_n .
$$
The second term is at most $k\|b_n\|_\infty$, which tends to zero, while $P_n^k\to P^k$. In a finite graph with a path from each reachable state to a deficient row, there are common positive constants $L,\kappa$ such that some prescribed path of length at most $L$ loses mass with probability at least $\kappa$ from each reachable state. Thus the surviving mass after $tL$ steps is at most $(1-\kappa)^t$. If a reachable state has no path to a deficient row, its successors stay in complete rows and its positive arrival mass survives forever. This proves the equivalence.

Choose $k$ first to make the limiting timeout small. Then choose the finite blocks long enough to make $k\delta$ and the timeout error small. These are genuine finite prefix trees with simultaneous product actions and arbitrary behavioral deviations. Applying the existing [finite-prefix implementation](fast-exit.md) gives uniform payoff $m(s)$ in the original game. The selected finite deadline then contributes only a bounded error divided by the actual evaluation horizon. ∎

One can also select the rows. Suppose each state of $C$ offers a nonempty menu of limiting timeout rows from minmax-preserving prefixes, all supported in $C$. Draw an edge for a positive entry of any offered row and mark a state if any offered row there is deficient. If every state in $C$ can reach a marked state in this union graph, choose at each marked state one deficient row. At every other state choose one row with a positive edge that reduces shortest-path distance to the marked set. Each chosen row may have additional successors, but all stay in $C$ and all states retain a path to a deficient row. The theorem applies to this one deterministic row choice. Conversely, a state with no such path is in a set closed under all offered rows, all with row sum one. Starting there, no adaptive selection from these limiting rows can lose timeout mass. This converse concerns the limiting matrix model. It supplies no lower bound for profiles using finite blocks with a small probability of exiting that set.

## Why matching the entire minmax vector is restrictive

Take three players with zero live rewards, and write $e_i$ for unit payoff to $i$. A singleton $i$ pays $e_i$. The pair $\{1,2\}$ pays $e_2$, the pair $\{2,3\}$ pays $e_3$, and the pair $\{1,3\}$ pays $e_1$. The triple pays $e_1$. The minmax vector is zero. All payoffs are nonnegative, and the next player in the cycle $1,2,3,1$ can quit surely while the remaining rival waits. Whether the tested player quits or waits, the tested player's reward is then zero.

Every absorbing outcome has total payoff one. Hence for every finite prefix the sum of honest payoffs is exactly $1-q$. A sequence matching the minmax vector must have $q\to1$. Nevertheless players 1 and 2 quitting surely at the first date and player 3 waiting is a uniform equilibrium. A deviation by player 1 leaves the payoff $e_2$ unchanged. A deviation by player 2 that waits yields her zero. A deviation by player 3 that quits yields her zero. At least one other player still quits at the first date against every unilateral deviation, so these checks hold for every horizon. This gives $q_s=0$ in the prefix problem, using the payoff $e_2$. Thus seeking minmax-matched escape blocks can miss a solution even in a three-player ordinary quitting game.

## Scope and remaining obligation

The first result removes specific timeout states from the occupation outer bound. The second provides a way to solve additional states and collapse them in the full-game argument. The missing step is to construct enough minmax-preserving escape blocks or otherwise handle the positive deviation gain from changing an endpoint payoff. A positive continuation surplus cannot be ignored. In the ordinary quitting case a deviator may wait through the entire parent block, suppressing her own quitting hazard. The [single-live-state calculation](prefix-obstruction.md#waiting-through-the-entire-prefix) gives the exact resulting gain. The general case includes $q_*=1$, for which the selected summaries can supply no useful child.

The finite-tree payoff accounting and compactness argument were reconstructed by an independent reviewer. The [Lean file](TimeoutReplacement.lean) checks the scalar strict decrease and gain inequalities. It uses real-valued variables and does not encode the finite trees or the asymptotic argument. For both declarations the reported transitive axioms are `propext`, `Classical.choice` and `Quot.sound`. Replay from this directory with `python3 replay_lean.py --project "/path/to/formal-conjectures" --source TimeoutReplacement.lean --log timeout_replacement_replay.jsonl`. The bounded replay used one Lean worker, a 55-second CPU limit, a 75-second wall limit and a 2,200 MB Lean memory limit. [Replay record](timeout_replacement_replay.jsonl)
