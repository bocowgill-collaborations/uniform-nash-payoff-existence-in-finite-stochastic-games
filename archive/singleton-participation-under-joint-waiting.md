# When accurate quitting-game equilibria must use singleton exits

## Finite tests and a pointwise Nash restriction

There are $n\ge2$ players. In the single live state of an ordinary quitting game, each simultaneously chooses quit or continue. A nonempty quit set $J$ gives a permanent prize $r(J)$. Perpetual unanimous continuation pays $g$. Strategies have independent private randomization, states and actual actions are public, and there is no device. Let $R$ be the maximum, over players, of the difference between that player's highest and lowest entries in the list consisting of $g$ and the $r(J)$. The constant game $R=0$ is immediate.

Let $G$ be the one-date normal form with $G(\varnothing)=g$ and $G(J)=r(J)$. Let $L(p)$ be its largest unilateral deviation gain at product $p$. Define
$$
 \Delta_0=\max_i(r_i(\{i\})-g_i)_+,\qquad
 \Delta_2=\min_{p:\,\#\{i:p_i=1\}\ge2} L(p).
$$
The second minimum is attained on a finite union of compact faces. If $\Delta_0=0$, perpetual continuation is an exact equilibrium at all horizons. If $\Delta_2=0$, a minimizing product played on the first date is an exact equilibrium at all horizons with immediate permanent payment, since at least one rival still quits after any unilateral deviation. More generally a uniform shift of the timing of the first permanent payment by one bounded date gives the same uniform equilibrium payoffs.

Let a fixed profile have terminal Nash regret at most $e$, where its terminal evaluation uses the first nonempty quit set or $g$ at infinity. Write $S_t$ for the probability of reaching date $t$ and $p_i(t)$ for player $i$'s prescribed quit probability there. The all-continue transcript is the only live history of each length. Thus all $S_t,p_i(t)$ are deterministic quantities and the reached-date move law is a product. Let $h_t$ and $s_t$ be the conditional probabilities of an absorption and a singleton absorption at that date. Let $\sigma=\sum_t S_t s_t$.

**Theorem.** Suppose $\Delta_2>0$ and set $d=\Delta_2/(8R)$. On every date with $S_t>2e/\Delta_2$ the second highest $p_i(t)$ is strictly below $1-d$. Consequently,
$$
 s_t\ \ge\ (d^{n-1}/n) h_t
$$
at every such date. If also $\Delta_0>0$, then
$$
 \sigma\ \ge\ \frac{d^{n-1}}{n}\left(1-\frac{e}{\Delta_0}-\frac{2e}{\Delta_2}\right)_+ .
$$
Both constants are determined by the finite prize table. Each assertion applies to uniform witnesses by taking horizons to infinity for the fixed profile and each fixed deviation separately, before varying $e$. Bounded convergence is valid since every realized trajectory's average tends to its permanent prize or to $g$.

**Proof.** At a reached date a unilateral probe can follow the original strategy through earlier dates, change just the action at that date, then follow the specified continuation. The expected gain conditional on reaching the date is at most $e/S_t$. Suppose two probabilities are at least $1-d$. Round those two probabilities up to one, giving a product $y$ in the minimization defining $\Delta_2$. Couple the current moves by the same independent uniforms before and after rounding. The probability of any current move changing is at most $2d$. If no move changes both systems give the same terminal prize immediately. The honest continuation price therefore differs from the one-date payoff at $y$ by at most $2Rd$. For any pure unilateral probe at this date use the same action in the rounded game. At least one rounded rival still quits surely; the identical coupling again costs at most $2Rd$. Thus
$$
 L(y)\le e/S_t+4Rd<\Delta_2,
$$
a contradiction. The player with the largest quit probability $p_{(1)}$ quits alone with probability at least $p_{(1)}d^{n-1}$. Since $h_t\le n p_{(1)}$, the per-date bound follows.

To bound perpetual play, choose an $i$ attaining $\Delta_0>0$. Along the all-continue transcript one can pre-sample each player's private first quit date, possibly infinity. These dates are independent. Against fixed rivals let $i$ follow honestly through date $k-1$ and force quit at $k$ if still live. Almost surely on every sample with a finite original first quit, the override is eventually irrelevant as $k$ increases. On the perpetual event every pre-sampled date is infinite, so the deviation eventually yields the solo prize, increasing $i$'s reward by $\Delta_0$. Bounded convergence gives $\Pr(\text{perpetual})\Delta_0\le e$. The absorption probability on or after the first date with $S_t\le2e/\Delta_2$ is at most $2e/\Delta_2$. Sum the pointwise bound on the earlier dates.

## Limiting classification

Suppose a sequence of profiles has terminal regrets and total singleton absorption probabilities tending to zero. Every accumulation point of its expected payoff is either the payoff from perpetual continuation in an all-wait equilibrium or the payoff of a product Nash equilibrium of $G$ with at least two sure quitters.

To prove the claim pass to a subsequence with a limiting expected payoff and limiting absorption probability. If absorption tends to zero then all first-date quit probabilities tend to zero. The honest expected payoff tends to $g$. Immediate solo probes therefore imply $r_i(\{i\})\le g_i$ for all $i$, as required.

Otherwise choose $b_k\downarrow0$ with $\sigma_k/b_k^{n-1}\to0$. Before the first date with any $p_i\ge1-b_k$, each solo probability $p_i\prod_{j\ne i}(1-p_j)$ is at least $b_k^{n-1} p_i$. Therefore the total absorption mass at these earlier dates is bounded by $\sigma_k/b_k^{n-1}$. Since limiting absorption is positive, the crossing date exists for all large $k$, has reach tending to one, and absorbs the play with probability tending to one. Take a convergent subsequence of its products. The limit has some sure quitter and zero singleton probability. With exactly one sure quitter, it would quit alone with positive probability, so at least two players quit surely. For each unilateral action at the crossing date some rival still quits with probability tending to one. Following to that date and overriding proves the static Nash inequality in the limit, coordinate by coordinate. The physical payoff before the crossing from earlier absorbed histories and after a failed crossing has vanishing total weight in the terminal criterion. Thus the specified limiting payoff is the product's payoff.

In particular, selecting a public lottery over multiple-quitter outcomes at different dates, with no singleton or perpetual outcome, can asymptotically preserve Nash incentives only if its payoff is already attained at an immediate static Nash product with two sure quitters. The argument applies to the endogenous schedule chosen by any behavioral profile.

## Why sequential personal vetoes cannot generate a live common bit

A public stopping time based on the physical actions, when reached while the game is still live, has one possible date and transcript, namely its first stopping date along the infinite all-continue path. Even allowing players to retain independent private seeds and decode a binary label privately cannot simulate a fair public signal upon survival. Conditioning on survival to this date merely restricts each seed to its own no-earlier-quit set, hence preserves independence. For $k\ge2$ designated decoders let $a,b$ be the unconditional masses of live unanimous zero and one labels and $s$ the probability of reaching the live stopping line. Conditional independence and Hölder's inequality give
$$
 a^{1/k}+b^{1/k}\le s^{1/k}.
$$
Indeed, after factoring out $s^{1/k}$ the left hand side is the sum over labels of the geometric means of their $k$ individual probabilities and is at most one. The total variation distance of the resulting outcome to a uniformly distributed live common bit is at least
$$
 \tfrac12-(1-2^{-1/k})^k.
$$
The overlap with the target is $\min(a,1/2)+\min(b,1/2)$. Set $x=a^{1/k}$ and bound $b\le(1-x)^k$. On the interval where both summands are below the cap the bound is convex and maximized at an endpoint. On the outer intervals one term is capped and the other increases toward this same boundary. The maximum overlap is $1/2+(1-2^{-1/k})^k$, attained by identically distributed independent bits with $a=1/2$ and certain survival. This establishes the exact communication obstruction. A fair mixture of terminal labels has a separate incentive constraint. For example, the two-player role-lottery game has exact combined payoff-and-regret error $1/8$ for the public midpoint. [Two-player frontier](public-role-frontier.md)

## Use in the full conjecture

The finite tests give two exact equilibrium leaves. In the remaining games a well-reached date with a sizable collision hazard also has an explicit positive conditional singleton hazard. This applies at the recurring collision dates of the four-player Luce example, using its separate exclusion of certain-absorbing products and its negative centered perpetual payoff. [Four-player instance and collision dates](recurrent-collision-dates.md)

The theorem does not construct profiles with the required mixture of exits. Which singleton labels can occur at each such date and what payoff the surviving players can be promised remain the strategic constraints. An independent reviewer reconstructed the limiting classification and checked the direct rounding estimate. These are paper arguments. No computation or Lean replay is claimed.
