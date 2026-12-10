# Static Nash play in a one-winner-or-draw game

In this finite simultaneous-move game a pure tuple either awards one unit to its single winner or gives zero to every player. At least one tuple awards a unit. If each player has at most two actions, then some Nash product awards a unit with positive probability. Indeed either a winning pure tuple is a Nash equilibrium or independent fair choices among the two-action players are a Nash equilibrium.

To prove this, consider the directed graph on winning tuples. A strict unilateral improvement is precisely a change by a losing player to a tuple that it wins. If there is no winning pure Nash equilibrium, every vertex has at least one outgoing edge. Each vertex has at most one incoming edge because the mover must be its winner, and that player has at most one other action. Counting edges forces both degrees to equal one everywhere. Thus the winning tuples are disjoint directed cycles. For every two-action player each cycle contains equally many of its action changes from zero to one and from one to zero. The profiles reached by its changes are exactly its winning vertices. Thus the player wins at equally many tuples of its rivals' actions when choosing either pure action. Under independent fair choices the two pure payoffs are equal for every player. The product has full support, giving strictly positive probability to a prize.

**Weighted extension.** For each player $i$ and pure rival tuple $b$, write $W_i(b)$ for the set of actions of $i$ that win against $b$. Suppose there are full-support marginals $\pi_i$ such that $\pi_i(W_i(b))\ge1/2$ whenever this set is nonempty. Either a winning pure Nash equilibrium exists or $\pi=\bigotimes_i\pi_i$ is a Nash equilibrium.

In the absence of a winning pure equilibrium, send flow along every strict improvement edge $(u,b)\to(r,b)$ by $i$, of weight $\pi(u,b)\pi_i(r)/\pi_i(W_i(b))$. Every winning tuple emits at least its own probability because it admits a strictly improving player. The total incoming weight at a winning tuple $(r,b)$ is at most its probability times $(1-\pi_i(W_i(b)))/\pi_i(W_i(b))$, which is at most its probability. Summing forces equality at every vertex. Thus every nonempty winning fiber has prior mass exactly $1/2$, and every action outside that fiber at the same rivals' tuple must itself give a winning profile, since full support makes omitting a predecessor a strict loss of incoming mass. Every vertex has total outgoing flow equal to its mass and every improving player's entire group of outgoing edges carries its mass.

Now balance flow on the subset of winning vertices at which player $i$ uses its action $r$. Moves by other players do not cross this subset's boundary. Incoming moves by $i$ at $(r,b)$ contribute exactly $\pi(r,b)$ if $r\in W_i(b)$. Outgoing moves by $i$ from $(r,b)$ contribute exactly $\pi(r,b)$ if $r\notin W_i(b)$ and $W_i(b)\ne\varnothing$. No move by $i$ preserves $r$. Dividing by $\pi_i(r)>0$ gives
$$
\sum_{b:\,r\in W_i(b)}\pi_{-i}(b)
=\sum_{b:\,r\notin W_i(b),\,W_i(b)\ne\varnothing}\pi_{-i}(b).
$$
Every $r$ therefore wins with probability exactly half the probability of a winnable rival tuple, independent of $r$. This proves the extension.

**Two strategic players.** Arbitrarily many actions are allowed. Make vertices for the row actions and column actions. For a winning matrix entry draw the arc from the loser's chosen action to the winner's chosen action. From an arc follow directed paths to a sink strongly connected component. If the sink is a singleton, its terminal vertex has no outgoing arc and it is reached by an incoming arc. The tuple on that incoming arc is a Nash equilibrium, since its winner already earns one and the opponent cannot win against the terminal action. Otherwise restrict each player to its actions in the sink. Each action has some outgoing arc to a rival action in the same component. Consequently each player has a positive-payoff best response to every opponent distribution on the restricted simplex, by choosing a winning response to one action of positive probability. A restricted Nash equilibrium exists, earns strictly positive payoffs, and is a full Nash equilibrium because no arc exits this component.

## Counterexample with three players and four actions each

**Proposition.** Some deterministic one-winner-or-draw games have a winning pure profile and give zero to every player at every Nash equilibrium in independent mixed strategies.

Index three players cyclically by $\mathbb Z/3\mathbb Z$. Player $i$ chooses one of four actions $(f_i,b_i)$, where $f_i$ is an active or inactive flag and $b_i\in\{0,1\}$. The following rules specify every pure outcome.

- If zero or three players are active, the outcome is a draw.
- If $i$ alone is active, give the prize to $i+1$.
- If exactly two are active, their set has a unique representation $\{i,i+1\}$. Give the prize to $i$ if $b_i=b_{i-1}$ and to the inactive player $i-1$ otherwise.

**Proof.** Take any Nash product and let $p_i$ be the probability that player $i$ is active. Allow each player's bit to depend arbitrarily on its own flag. In a two-active flag tuple $\{i,i+1\}$ occurring with positive probability, the conditional bit distributions of $i$ and $i-1$ are independent, since each player's flag restricts only its own draw. Given its active flag, player $i$'s bit affects its own payoff only in this tuple. Given its inactive flag, player $i-1$'s bit also affects its own payoff only in this tuple. Either player can change its bit distribution at the specified own flag while fixing its flag probabilities and its bit distribution at its other flag. Such a deviation changes its payoff by the probability of this flag tuple times its gain in the matching-pennies game. Hence the two conditional distributions must be mutual best responses there. If the player who wants equality faced an unfair bit, it would choose the more frequent bit with certainty. Its opponent would then choose the opposite bit with certainty, contradicting mutual best response. The same reasoning with equality reversed treats a biased distribution of the player seeking equality. Thus both bits are fair, and each competitor's conditional payoff is $1/2$.

For any $i$, committing to active with a fair bit gives expected payoff
$$
U_i^A=\tfrac12 p_{i+1}(1-p_{i-1}).
$$
The only chance to win is when $i+1$ joins and $i-1$ stays inactive. Committing to inactive with a fair bit gives
$$
U_i^I=p_{i-1}(1-p_{i+1})+\tfrac12 p_{i-1}p_{i+1}.
$$
A lone active predecessor gives $i$ the prize, and with both opponents active $i$ can win the unequal-bit contest. For each flag used with positive probability, its actual conditional payoff equals the displayed value because every reached contest divides the prize equally. For an unused flag these formulas still describe a feasible fair-bit deviation, regardless of the opponents' conditional bits.

Write $\Delta_i=U_i^A-U_i^I=\tfrac12p_{i+1}-p_{i-1}$. Nash implies $\Delta_i\ge0$ whenever $p_i>0$, and $\Delta_i\le0$ whenever $p_i<1$. If $i$ alone has $p_i>0$, its predecessor $i-1$ has $\Delta_{i-1}=p_i/2>0$ despite using only inactive. If precisely $i,i+1$ have positive probabilities, then $\Delta_{i+1}=-p_i<0$ despite $i+1$ using active. If all probabilities are positive, summing their three required nonnegative differences gives $-\tfrac12\sum_i p_i<0$. Therefore all three probabilities vanish. Conversely any profile with every player inactive is a Nash equilibrium, since a sole activator awards a rival the prize. Each such equilibrium draws, while every pure tuple with one or two active players awards a prize. $\square$

This settles the arbitrary-menu static test negatively. The example also explains why assigning zero to live continuation leaves can lose the information needed for the dynamic question. To check the distinction directly, use one live state with flow $e_1$, let draw tuples return to that state, and let winning tuples lead to an absorbing state paying the indicated winner forever. Choose inactive at every live history. The honest payoff is $e_1$ at every horizon. Against the two inactive opponents, the first unilateral activation, whenever it occurs, leads to an absorbing prize for the deviator's successor. A deviation therefore cannot increase the deviator's payoff for any horizon. This particular dynamic game satisfies the full uniform equilibrium inequalities exactly.

An independent mathematical reviewer reconstructed the conditional matching-pennies argument and verified the support contradiction by choosing a largest positive activation probability. The reviewer also checked the dynamic example with zero live flow, where always inactive gives an exact uniform equilibrium at zero. All results in this note are paper proofs.
