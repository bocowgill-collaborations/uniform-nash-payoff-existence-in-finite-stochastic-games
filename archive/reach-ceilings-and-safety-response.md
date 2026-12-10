# Joint upper bounds for reach players and the safety player's response

At each date a finite public stochastic game awards one unit. Player A receives it while the game is live. A terminal state names the permanent winner (possibly A). All actors use independent behavioral strategies. For j other than A let B_j(x) be the largest probability, against the opponents prescribed by x, of eventually reaching a terminal naming j. Write Q(x) for the smallest probability, over unilateral changes by A, of reaching any terminal naming someone else. The total ultimate Nash regret is exactly sum_j B_j(x) − Q(x). The two-deadline theorem identifies its infimum with the relevant uniform existence test. This note constructs both sides of the difference in a single dynamic program with public state and a vector of bounds.

## Feasible bounds

Let C(s) be all c in the unit cube for which one ordinary profile from s satisfies B_j ≤ c_j for every reacher. At a terminal with winner k, the smallest bounds are the indicators j=k. At a live state allow the whole cube at horizon zero. Recursively a one-step feasible choice consists of a product x at the current state and a vector c'(a,s') in the successor menu for each legal observation. For each reach player j and each of its pure actions b, require

$$
\mathbb E_{b,x_{-j}}[c'_j(a,s')]\le c_j.
$$

Projecting these choices onto c defines the next menus. By finite-horizon dynamic programming the menus at step T are exactly the bounds on winning by T, with an initially terminal state already scored. The menus are compact by finite products and continuous projection and decrease with T. Their intersection equals C. Indeed for fixed c the sets of full behavioral profiles meeting its finite-horizon tests are closed and nested. A common profile satisfies every ultimate test, by monotone convergence for each individual deviation. Conversely each ultimate certificate satisfies all cutoffs. Thus the menus converge in Hausdorff distance at all physical states, with no rate asserted. The one-step recursion itself holds for C: use the true best-response caps in the actual continuation after every history, or paste one feasible continuation after each finite first-date observation. The cap vector need not correspond to the honest payoff.

## The safety player's test

Write V_T(s,c) for the greatest probability of reaching any rival terminal by T that the reachers can guarantee against a unilateral change by A, when the full prescribed profile, including A's own prescribed actions for the other players' tests, must respect c at infinity. Set terminal values to the indicator of a rival winner and live V_0 to zero. Then

$$
V_{T+1}(s,c)=
\max_{x,c'\ {\rm feasible\ for}\ C}\
\min_{b_A}\mathbb E_{b_A,x_{-A}}V_T(s',c'(a,s')).
$$

For necessity an admissible full profile provides its actual successor caps. For sufficiency paste one child profile at each branch, feasible both for its reach caps and for its guarantee through the remaining dates. The child profile is the same against every deviation. A's prescribed marginal enters the feasibility inequalities, whereas its actual maximizing safety reply may change that marginal. At any fixed finite T the optimum is attained, directly by compactness of the feasible full profiles and continuity of the worst finite-horizon rival-win probability. Conditional draws of continuations outside the physical history are unnecessary.

For fixed physical opponents of A, the worst rival-win probability through T increases to the worst eventual rival-win probability. The infima commute with this increasing limit because continuous finite-tree probabilities have nested compact sublevel sets on A's mixed-action policy space. Taking the supremum of the two increasing indices (admissible profiles and finite T) therefore gives

$$
\inf_x\sum_i{\rm Regret}^{\rm ultimate}_i(x)
=\inf_{c\in C(s)}\left(\sum_j c_j-\sup_T V_T(s,c)\right).
$$

For each x use its actual caps; conversely any c-certified profile has sum of actual caps at most the sum of c. This is an equality of infima, with no claim of attainment in T or c. One can first compute the decreasing outer reach menus without enforcing incentives for the safety player. The open step is proving that, for arbitrarily small errors, some actual cap vector allows an early rival-win guarantee within that error of its coordinate sum. Maximizing over exact asymmetric finite-game Nash profiles can fail by the full unit. [Two-deadline proof](two-deadline-monotone-prizes.md)

## Independent actions prevent convexifying the cap choices

Even with one live decision followed by a real terminal, C can be nonconvex for exactly two reachers B,C. A chooses a bit and B and C each name a guess of A's bit simultaneously. Given their joint action, the terminal probabilities are

$$
p_B=b\,\mathbf1_{\{A=1\}}+d\,\mathbf1_{\{C\ne A\}},\qquad
p_C=b\,\mathbf1_{\{A=0\}}+d\,\mathbf1_{\{B\ne A\}},
$$

with remaining probability assigned to A, where b,d>0 and b+2d≤1. Each reacher's own action changes only other players' receipts. For A's prescribed probability q of bit 1, the least simultaneous cap vector is

$$
(bq+d\min(q,1-q),\quad b(1-q)+d\min(q,1-q)).
$$

Indeed each other guess is independent of A and can follow its more likely bit. The two endpoint vectors (0,b) and (b,0) are feasible. A cap sum at most b forces q=0 or q=1, excluding their midpoint. Endogenous future mixing cannot supply a lottery over actions before this single decision. Each endpoint in this example does yield a physical equilibrium when both guesses match the prescribed bit. The example rejects convex interpolation between physical caps, not existence. No solver or Lean build was used.
