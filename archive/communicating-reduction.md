# Reduction to constant-sum games with deterministic cooperative access

**Theorem.** The universal assertion in [FC #7957](https://github.com/google-deepmind/formal-conjectures/issues/7957) is equivalent to its restriction to finite games with rewards in $[0,1]$, constant stage-payoff sum $3/2$, and the following property: from any publicly known state the players acting together can reach any specified state with probability one within two stages. The reduction uses two additional strategic players, one additional state, and independent behavioral strategies throughout. No equilibrium for the general class is inferred.

The word “together” is essential. One player's ability to prevent a transition can coexist with this deterministic access. Irreducibility against unilateral opposition and Solan's strong controllability have additional requirements. Solan's partition uses the vector of players' uniform minmax values. [Fudenberg and Yamamoto, Definition 5](https://economics.mit.edu/sites/default/files/2022-09/The%20Folk%20Theorem%20for%20Irreducible%20Stochastic.pdf) · [Solan, §10](https://arxiv.org/pdf/1703.04026#page=46)

## Construction

Normalize the $n\ge1$ original players' rewards $g_i$ to lie in $[0,1]$ by a fixed positive affine change. Finite bounded rewards make this possible even for constant-reward games. Such changes preserve the uniform predicate after rescaling tolerances and the corresponding payoff vector.

Add players $X,Y$ and state $P$. In each old state the old players have their original actions, $Y$ has a singleton action, and $X$ chooses Safe or Open. Safe uses the original transition and Open goes deterministically to $P$. The original-state rewards in the table below apply also on the stage of Open. In $P$, each old player chooses consent or veto. Player $Y$ can keep $P$ or request any single old state. The requested transition occurs exactly when everyone required to consent does so; otherwise the play stays in $P$. Player $X$ has a single action in $P$.

| Current state | Each old player $i$ | $X$ | $Y$ |
|---|---:|---:|---:|
| Old, current actions $a$ | $g_i(s,a)/(2n)$ | $1$ | $(n-\sum_i g_i(s,a))/(2n)$ |
| $P$ | $1/(2n)$ | $0$ | $1$ |

All rewards lie in $[0,1]$ and sum to $3/2$ in every state and action profile. Cooperating players steer from an old state to $P$, then from $P$ to any old state. There is only one possible pair of added public actions along histories that stay old. In particular no independent public signal is supplied on such histories.

## Equivalence

Suppose first that the old game has a uniform payoff vector. Extend its witnessing profiles by prescribing Safe in every old state, and by prescribing Keep for $Y$ and veto for the old players in $P$. From each old state the old payoffs reproduce their original values up to the fixed scaling. The two new players cannot obtain more: $X$ earns its upper bound 1 and $Y$ has no choice in the visited states. From $P$, $Y$ secures its upper bound 1, the old players obtain their upper bounds, and $X$ cannot alter the play. The expected payoff of $Y$ from an old initial state converges to the appropriate tolerance by the affine relation with the old players' prescribed payoffs. This uses the old profiles at a suitably small tolerance, common to every state and larger horizon.

Conversely let $\widehat v$ be a uniform payoff vector of the new game. Fix $\eta>0$, one witnessing profile and its threshold. Fix temporarily an old initial state. Under that profile let $\kappa$ be the first stage *starting* in $P$ (infinity allowed). Write $B_N$ for the expected fraction of the first $N$ stages in $P$, and $Q_N=\mathbb E[(N-\kappa+1)_+/N]$ for the expected fraction at or after first entry. At every $N$ beyond the threshold,
$$
                B_N\le\eta,\qquad Q_N-B_N\le2\eta.
$$
Indeed $X$ can choose Safe at every old history and thereby earn 1. Its on-path payoff is $1-B_N$. Player $Y$ can keep $P$ forever starting with its first visit. Couple this deviation and the original profile to agree until first entry. While both trajectories are in $P$ the deviating guard earns its maximum, and at each later time the compliant trajectory spends outside $P$ the deviation earns an extra at least $1/2$. This proves the second inequality. Consequently $Q_N\le3\eta$; monotone convergence also gives $\Pr(\kappa<\infty)\le3\eta$.

Restrict each old player's behavioral strategy to the unique canonical lift of every feasible old history (Safe at each previous stage). This defines one old profile even at histories the new equilibrium assigned probability zero. Couple its play to the new profile through the first Open, using identical original action draws and original transitions whenever Safe is chosen. At Open, current old rewards still agree up to scale. Thereafter the per-stage discrepancy for each scaled original payoff is at most $1/(2n)$. Thus
$$
 \left|\gamma_i^N(\sigma)/(2n)-\widehat\gamma_i^N(\widehat\sigma)\right|
 \le Q_N/(2n)\le 3\eta/(2n).
$$
For any old unilateral deviation, prescribe that deviation on canonical old histories in the new game and veto forever at first entry to $P$. Couple through first Open as before. From the next stage on the deviator in the new game attains the upper bound $1/(2n)$. Its new payoff therefore weakly exceeds its old payoff divided by $2n$, even if it induces entry with probability one. This is where an on-path bound on entry alone would be insufficient.

The new game's Nash and payoff bounds now show that the original regret and the original payoff error relative to $v_i(s)=2n\widehat v_i(s)$ are both at most $(2n+3)\eta$. Take $\eta=\varepsilon/(2n+3)$. The common profile and threshold work for every old initial state, all sufficiently large horizons, and every unilateral behavioral deviation. This proves the theorem.

## What this establishes about a proof strategy

In this very class no state-independent target can work for the two new players: $X$ can secure 1 at each old state and $Y$ can secure 1 at $P$. More precisely, from $P$, equilibrium play must give $Y$ approximately 1, hence spend almost every stage in $P$ and give $X$ approximately 0. From original states, the guard calculation gives $X$ approximately 1. Thus a general proof must permit distinct values at distinct initial states even with two-stage cooperative access. The transformation explains why deterministic navigation, constant sum, and perfect public monitoring alone cannot reduce the question to the familiar state-independent folk theorem.

The classical device of adding a passive player turns a general game into a zero-sum game with one extra coordinate. The present construction simultaneously supplies short cooperative navigation and handles possible unilateral threats using the new state. No priority is asserted. [Von Neumann and Morgenstern, §56.2](https://press.princeton.edu/books/ebook/9781400829460/theory-of-games-and-economic-behavior-0)
