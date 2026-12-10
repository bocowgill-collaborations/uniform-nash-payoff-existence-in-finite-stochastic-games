# Which players must break even on a physical exit?

A stationary discounted equilibrium can have a different payoff from the mean of its eventual absorbing payoffs. A finite physical prefix can implement the latter mean if the discrepancy vanishes for the players whose rare actions cause a positive fraction of departures with appreciable conditional probability. The other players can have different discounted and eventual payoffs. The construction also checks their options to force an immediate departure.

## The one-state test

There is one live state. After a simultaneous move the game either returns there or departs to a publicly identified child with a specified payoff vector $W$. A true absorber carries its actual reward. A live child must have a continuation implementing $W$ uniformly against unilateral deviations, and $W_i$ must cover its actual successor minmax. Payoffs are bounded. Write $m_i$ for the independent-opponent upper minmax at the live state. The minmax punishment after an identified deviation is available at every actual successor state. In finite games with perfect monitoring this bound holds uniformly over sufficiently long Cesàro horizons. [Neyman, §1.1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

Take a sequence of stationary products $x$ with honest one-step departure probabilities $a>0$ tending to zero. Write $u=\mathbb E_x[W\mid\mathrm{departure}]$. Given player $i$'s pure action $d$ against $x_{-i}$, write $e_{id}$ for the departure probability and $r_{id}$ for the conditional mean of $W_i$. A term involving $e_{id}r_{id}$ is zero when $e_{id}=0$. Pass to a common subsequence on which supports are fixed and all the bounded quantities used below converge. Use the following two quantities for every supported action:
$$
 k_{id}=e_{id}(r_{id}-u_i),\qquad
 \rho_{id}=\frac{x_i(d)e_{id}}a.
$$
The first is the expected change in player $i$'s continuation payoff after choosing $d$, when a return is priced at $u_i$. The second is the probability that $i$ chose $d$ conditional on honest departure.

**Finite-prefix criterion.** Assume $u_i\ge m_i-o(1)$ for every player. Flag all unsupported actions and all supported actions with $\lim e_{id}>0$ and $\lim\rho_{id}=0$. For each flagged action assume
$$
  \mathbb E[m_i(S')\mid d,x_{-i}]\le u_i+o(1),
\tag{1}
$$
where $S'$ is the actual successor. Suppose that whenever $\lim\rho_{id}>0$ and $\lim e_{id}>0$, one has $r_{id}-u_i\to0$. Then one ordinary behavioral profile per tolerance implements $\lim u$ uniformly at all sufficiently long horizons. Its honest probability of reaching a specified child tends to that child's conditional share of departures. With finitely many children given by finite minmax-timeout summaries, the same argument yields their conditional mean payoff and timeout as a limiting parent summary.

The exact expected sum of honest squared score increments up to and including the first departure is
$$
 {\cal V}=\frac1a\sum_{i,d}x_i(d)k_{id}^2
   =\sum_{i,d}\rho_{id}e_{id}(r_{id}-u_i)^2.
\tag{2}
$$
Indeed the probability of reaching trial $t$ is $(1-a)^{t-1}$, and each trial has the same conditional second moment. The criterion in the preceding paragraph is equivalent to ${\cal V}\to0$ because the summands are bounded, nonnegative, and finite in number. Moreover every unflagged action has $k_{id}\to0$. For the flagged actions the sum $F=\sum_{i,d\text{ flagged}}x_i(d)/a$ tends to zero, since $x_i(d)/a=\rho_{id}/e_{id}$ when $e_{id}>0$. Unsupported actions contribute zero.

### Proof of implementation

Choose $L\to\infty$ slowly enough that $L({\cal V}+F)\to0$, and choose $b\downarrow0$ slowly enough that $L{\cal V}/b^2\to0$. Play the prescribed product until departure, an alarm, or $N=\lceil L/a\rceil$ trials. After seeing each joint action, first flag any designated action. Otherwise check whether a player's cumulative score $\sum k_{id}$ has crossed $b$. An alarm identifies a player who triggered it, breaking ties deterministically. At the actual successor punish that player. A normal departure starts its specified child. A timeout uses the identification rule below.

For each honest player one can sample $N$ independent prescribed actions in advance, using only the ones needed during the prefix. Their scores have mean zero since $\sum_d x_i(d)e_{id}r_{id}=a u_i$. Their total variance is at most $Na{\cal V}$. The martingale maximal inequality and a union bound show that the probability that any given nondeviator crosses the score threshold or uses a flagged action is $o(1)$, even if a deviator keeps the game live for all $N$ trials. In particular honest alarms have probability $o(1)$, and the honest probability of surviving $N$ trials without an alarm or a departure is at most $e^{-L}$.

On a timeout compute $H_i=\sum_{t=1}^N e_{i,d_{it}}$ from each player's observed actions. Blame a player with $H_i<L/2$, breaking ties deterministically and choosing arbitrarily if there is none. For any nondeviator the presampled sum has mean $Na$ and variance at most $Na$, so its probability of falling below $L/2$ is $O(1/L)$. For the actual deviator $i$, in an uninterrupted comparison prefix, the indicator of surviving through date $t$ times $\exp(\sum_{k\le t} e_{i,d_{ik}})$ is a nonnegative supermartingale starting at 1. Conditional on the deviator's present choice before the rivals move, its multiplicative conditional expectation on a live history is $(1-e_{i,d})\exp(e_{i,d})\le1$. Thus survival with $H_i\ge L/2$ has probability at most $e^{-L/2}$. The no-alarm timeout is contained in that comparison's survival event. The probability of misidentifying a unilateral deviator at either kind of stop is consequently $o(1)$.

To bound a deviation, assign reference $u_i$ to a live return and $W_i$ to a departure. At a correctly identified flagged action of the deviator use the actual successor minmax instead. More explicitly, define this last substitution whenever the deviator selects a flagged action. Its conditional expected increment is at most $o(1)$ by (1) and it occurs at most once. At every other trial the conditional expected increment is $k_{id}$. Pathwise the sum of these scores through the stop is at most $b+\max_{\text{unflagged}}|k_{id}|$, since a crossing stops the prefix. Telescoping the stopped references bounds the expected final reference by $u_i+o(1)$. After a correctly identified score alarm or timeout the punishment fits that reference up to $o(1)$. An incorrect identification costs at most the payoff range on its $o(1)$-probability event. These estimates cover every behavioral deviation, including one that prevents all genuine departures.

Honest play agrees with the unmonitored repetition up to an event of probability $o(1)$. Its expected terminal payoff is $u+o(1)$. For each fixed prefix take a common accuracy for the finitely many children and punishments. If their common large-horizon threshold is $K$, an original horizon $T>N+K$ leaves enough time for every reached continuation. The initial $N$ stages affect its average by at most $RN/T$, where $R$ bounds the coordinate payoff range. Choosing the prefix first, and then taking all sufficiently large $T$, proves the uniform claim. For finite child summaries, splice their finite trees and use the actual minmax cutoff on an alarm or timeout. This is a one-state finite-prefix specialization of the continuation-value monitoring argument. [Monitoring finite public plans](monitored-plans.md)

## Reading the test from physical discounted play

In the physical one-state absorbing comparison use discount weights $\delta_i(1-\delta_i)^{t-1}$, with each $\delta_i\to0$. The current move earns its actual stage reward $g_i$; if it departs, the continuation beginning next stage has constant reward $W_i$. In the ordinary quitting convention the current quitting reward is already $W_i$. For a genuine live child, a frozen comparison assigning its promised $W$ still requires the implementation and minmax checks above.

Let $v_i$ be player $i$'s stationary discounted Nash payoff. Write $g_{id}$ for the expected current reward conditional on $d,x_{-i}$, and $g_{ix}$ for its honest mean. For every action, with equality on its support,
$$
 (1-\delta_i)e_{id}(r_{id}-v_i)
       \le \delta_i(v_i-g_{id}),\qquad
 (1-\delta_i)a(u_i-v_i)=\delta_i(v_i-g_{ix}).
\tag{3}
$$
The first relation follows by choosing $d$ once and reverting to the equilibrium. The second follows by averaging. In particular a supported action with $\lim e_{id}>0$ has $r_{id}-v_i\to0$. Consequently (2) vanishes **exactly when** $u_i-v_i\to0$ for every player having an action with both $\lim e_{id}>0$ and $\lim\rho_{id}>0$. Such an action has $x_i(d)=O(a)$. Two different players' actions with positive limiting $e_{id}$ occur together with probability $O(a^2)$ by independence. Their limiting departure shares therefore count distinct departures up to vanishing error. An action with $e_{id}\to0$ needs no tie even if $e_{id}/a\to\infty$.

If $v_i\ge m_i-o(1)$ and $u_i\ge v_i-o(1)$ for every player, (1) and the live minmax condition follow automatically. Indeed on a live return use $m_i\le v_i+o(1)$, and on departure use $m_i(S')\le W_i$. The resulting expected cap is at most $v_i+e_{id}(r_{id}-v_i)+o(1)\le v_i+o(1)$ by (3). In the actual absorbing game the lower bound on $v_i$ follows from the independent upper minmax: against the fixed rival strategy a uniform reply attains $m_i-\varepsilon$ at all sufficiently long horizons, with a threshold independent of the rivals. Discounted averages are convex combinations of finite Cesàro averages with vanishing weight on bounded horizons as $\delta_i\to0$. This lower bound also handles rival profiles varying with the discounts. [Neyman, §1.1, (3) and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

When $\liminf a>0$ there is a direct argument. Choose $N\to\infty$ with $N\max_i\delta_i\to0$. Honest survival is at most $(1-a)^N\to0$. In the finite prefix compare a deviation with the discounted deviation that agrees through exit or date $N$, then resumes the discounted equilibrium on a live cutoff. The first $N$ discounted periods and the discount on the continuation change the comparison by $O(RN\max_i\delta_i)$. At cutoff the resumed payoff covers $m_i-o(1)$ and at departure the frozen payoff is $W_i$. Hence this finite prefix paying minmax at timeout has vanishing terminal regret, and its honest payoff tends to $u$ along any convergent subsequence. For a physical timeout use the $H_i$ identification rule above with $L=Na$; its error vanishes. This argument requires the comparison continuation at a live cutoff to cover the true minmax. A uniform physical witness at every departure child completes the transfer.

## An equilibrium with different discounted and exit payoffs

Sorin's absorbing top row pays $(1,0),(0,2)$. The live bottom row pays $(0,1),(1,0)$. Write $p$ for top probability and $q$ for left probability. Against $q=1/2$, row's two actions both yield $1/2$. With $z=p/[\delta+(1-\delta)p]$, column's values for always choosing left or right are $1-z$ and $2z$. They coincide at $z=1/3$, which gives $p=\delta/(2+\delta)$. Both choices then satisfy the same discounted Bellman equality, so the stationary product is a discounted equilibrium against all behavioral deviations. Its discounted value is $v=(1/2,2/3)$, and its genuine exit mean is $u=(1/2,1)$. [Sorin, §§II–III](https://perso.imj-prg.fr/sylvain-sorin/wp-content/uploads/sorin-pub/Asymptotic%20Properties%20of%20a%20Non-Zero%20Sum%20Stochastic%20Game.pdf)

Every departure occurs when row chooses top, which has $e=1$ and gives row its own exit mean. Both column actions have $e=p\to0$. Since $u\ge v$, the preceding criterion implements $(1/2,1)$. Keeping this product fixed and changing the evaluation to $2\delta$ gives $z\to1/5$, hence column's honest value tends to $1/2+z/2=3/5$. The same branch therefore fails the two-discount test on an active player. Sorin identifies the unrestricted uniform payoff set; this computation illustrates how the exit criterion extracts a member. [Two-discount test](two-discount-test.md) · [Sorin, Theorem 2](https://perso.imj-prg.fr/sylvain-sorin/wp-content/uploads/sorin-pub/Asymptotic%20Properties%20of%20a%20Non-Zero%20Sum%20Stochastic%20Game.pdf)

## A faster discount for one player in an ordinary quitting game

Let $c_i$ be the all-continue reward, $r(S)$ the absorbing reward paid from the first date on which the nonempty coalition $S$ quits, and $s_i=r_i(\{i\})$. Suppose $s_j>c_j$ for some player $j$. Give this player rate $\delta_j=\delta$ and all others rate $\delta_i=\delta^2$. Stationary equilibria exist at each rate vector: the stationary discounted value is continuous in the product since each discount is positive, and the product of the mixed best replies from each one-stage Bellman comparison admits a fixed point by Kakutani. At a fixed point the discounted Bellman equations imply optimality against arbitrary behavioral deviations.

Take any such sequence as $\delta\downarrow0$, and extract limits. A branch with departure probability bounded below gives a uniform payoff by the short-prefix argument. On a branch with $a\to0$, immediate quitting pays player $j$ at least $s_j-o(1)$ because the rivals' quit probabilities tend to zero. Thus $v_j\ge s_j-o(1)$ and $g_{jx}\to c_j$. The branch has $a>0$ eventually: unanimous continuation forever gives $c_j<s_j$. Equation (3) gives
$$
 (1-\delta)a(u_j-v_j)=\delta(v_j-g_{jx})
       \ge \tfrac12\delta(s_j-c_j)
$$
eventually. In particular $a\ge C\delta$ for a constant $C>0$, and $u_j\ge v_j$. For $i\ne j$, (3) now gives $|u_i-v_i|=O(\delta^2/a)=O(\delta)$. All minmax and flagged-action checks follow. The only action of player $j$ with positive limiting conditional departure probability is Quit, which has $e=1$. If $p_j$ is its honest probability, its departure share is $p_j/a$. The criterion yields a uniform payoff unless, on this convergent branch, **both** $\lim p_j/a>0$ and $\lim(u_j-v_j)>0$. This is an obstruction for the selected discounted branch. The argument leaves open whether another selection or another physical strategy succeeds when both limits are positive.

There is a payoff-table consequence in the surviving case. Write $\theta_i=\lim p_i/a$. Since $p_i\le a$, all joint quits have probability $O(a^2)$ in one period and $\sum_i\theta_i=1$. Therefore
$$
 u^*=\sum_i\theta_i r(\{i\}),\qquad u^*_i\ge s_i\ \text{for all }i,\qquad
 u^*_i=s_i\ \text{for }i\ne j\text{ with }\theta_i>0.
$$
Here $u^*=\lim u$. Immediate quit guarantees $v_i\ge s_i-o(1)$ for each player. If $\theta_i>0$, quitting is supported and its discounted payoff is exactly the expected quitting reward, which tends to $s_i$. In particular $v_j\to s_j$ and $u^*_j>s_j$. The honest equation also gives
$$
 \frac{a}{\delta}\longrightarrow\frac{s_j-c_j}{u^*_j-s_j}\in(0,\infty).
$$
Thus a bad branch for a specified pivot requires an explicit mixture of singleton columns. If any player with $s_j>c_j$ admits no such mixture with $\theta_j>0$, this pivot gives a uniform payoff. The criterion places no restrictions on the rewards of multiple quitters beyond boundedness.
