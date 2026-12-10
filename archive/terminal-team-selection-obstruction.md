# Which departures can support a payoff on a line?

Consider a finite game with one live state, fixed absorbing rewards, public moves, and independent behavioral strategies. Suppose every terminal reward vector has the form $u(t)=(b_i+d_i t)_i$. Live rewards are arbitrary. This note gives an exact scalar test for the sufficient conditions of Solan's 1999 Lemma 5.3 at a prescribed nonabsorbing product $x$. A four-player game realizes a discounted equilibrium limit that fails the test. [Solan, *Three-Player Absorbing Games*, pp. 675–678](https://www.math.tau.ac.il/~eilons/three.pdf)

## An exact test at one base

For an alternative action $a_i$ against $x_{-i}$, let $w$ be its absorption probability and $U_i$ its conditional expected terminal payoff when $w>0$. Let $m_i$ be the physical uniform upper minmax from the live state. Write $E_i(x)=\max_{a_i}[w U_i+(1-w)m_i]$, with zero contribution from the first term when $w=0$. Define the interval, possibly empty,
$$
 I_x=\{t:b_i+d_i t\ge E_i(x)\text{ for all }i\}.
$$
A neighbor is a joint change $e=(S,a_S)$ producing positive absorption against $x_{-S}$ for which changing any proper subset of $S$ produces zero absorption. Write $t_e$ for the resulting conditional mean terminal label. A singleton neighbor has $S=\{i\}$. Call it flat when $d_i=0$.

**Proposition.** For any prescribed set of neighbors $B$, a distribution supported on $B$ meets the two hypotheses of Lemma 5.3 exactly when at least one of the following holds.

1. A singleton in $B$ with nonflat actor has label in $I_x$.
2. $I_x$ intersects the convex hull of the labels of the neighbors in $B$ that have two or more actors or a single flat actor. The convex hull of the empty set is empty.

**Proof.** For a distribution $\nu$ on $B$, let $t=\sum_e\nu(e)t_e$. Its payoff is $u(t)$ by affinity. The first hypothesis of Lemma 5.3 is exactly $t\in I_x$. The second requires $b_i+d_i t=b_i+d_i t_e$ for each positive-weight singleton $e$ with actor $i$. Thus, if any such actor is nonflat, its own label must be $t$, proving necessity of alternative 1. If none is nonflat, the mean belongs to the convex hull in alternative 2. Conversely, a unit mass on the neighbor from alternative 1 meets both hypotheses. For alternative 2 take convex weights realizing the label in the intersection. Every positive-weight singleton has a flat actor and automatically satisfies the required equality. $\square$

The proposition tests the hypotheses of a given sufficient theorem. Other strategy constructions may realize the same payoff or another payoff.

## A discounted branch on which every choice fails

Players $A,B$ receive terminal reward $t$ and players $C,D$ receive $1-t$. Each of $A,C$ can wait or quit. Each of $B,D$ can permit or veto. A veto keeps the state live for the current move. If both permit and both donors wait, the state also stays live. With both permits, a quit by $A$ alone absorbs at $t=0$, a quit by $C$ alone at $t=1$, and two quits at $t=1/2$. Every live move, including an absorbing move, pays $h=(-2,2/5,-2,2/5)$ that period. The terminal rewards start the next period.

The physical uniform upper minmax equals $h$. For each donor all stage payoffs exceed or equal $-2$, and an opposing gate can veto forever. Each gate can guarantee $2/5$ by vetoing forever, and the other gate can impose this payoff by the same strategy. In particular, clipping individual live payoffs at their security levels leaves this game unchanged.

Let $0<\lambda<1$ denote the normalized discount rate, and put $\beta=1-\lambda$. Let both gates permit, and let the donors quit with common, independent probability $p\in(0,1)$ satisfying
$$
             4\lambda=\beta p+\frac{p}{1-p}.
$$
The right side is strictly increasing from zero to infinity, so $p$ exists uniquely. Given the described opponents, a donor's one-stage quit and wait values, with live continuation value $v$, are respectively
$$
       -2\lambda+\beta p/2,\qquad
       -2\lambda+\beta[(1-p)v+p].
$$
They both equal $v=-p/[2(1-p)]$ by the displayed equation. With $a=2p-p^2$ the absorption probability, the conditional mean terminal label is $1/2$ by symmetry. Each gate's value under permit is
$$
      z=\frac{(2/5)\lambda+\beta a/2}{\lambda+\beta a}>2/5 .
$$
Veto has value $(2/5)\lambda+\beta z<z$. These Bellman best responses prove discounted Nash equilibrium against arbitrary behavioral deviations, by the discounted one-player dynamic programming inequality. The limit satisfies $p\to0$ and $p/\lambda=4/[\beta+1/(1-p)]\to2$. Thus $a/\lambda\to4$ and
$$
         x=(\mathrm{wait},\mathrm{permit},\mathrm{wait},\mathrm{permit}),
         \qquad g=(0,12/25,0,12/25).
$$
The conditional probability of simultaneous quitting tends to zero, while the two single quits have limiting weights $1/2$ each. Both vanishing actions have asymptotic degree one. Their owners are indifferent at the limit between the singleton payoff and $g_i=0$. The conditional average terminal vector is $(1/2,1/2,1/2,1/2)>g$ coordinatewise. This realizes the exceptional data of Theorem 4.5 of the 1999 paper on an actual discounted equilibrium branch.

At $x$, exactly two neighbors exist. One is $A$'s quit at $t=0$ and the other is $C$'s quit at $t=1$. A move involving both quits has an absorbing proper subset. A gate cannot initiate absorption from $x$. The true one-stage caps are $E(x)=(0,2/5,0,2/5)$, so $I_x=[2/5,3/5]$. Neither singleton has label in $I_x$, and there are no remaining neighbors. The proposition rules out every mixture at this base under Lemma 5.3. The conclusion persists under small approximate errors: if both singletons have positive weight, the two required donor discrepancies are $t$ and $1-t$, at least one of which is at least $1/2$. A single volunteer instead violates a gate's cap by $2/5$.

## The precise break in the team proof

In Case 4 of Solan's proof of Theorem 3.5, a singleton owner's indifference implies indifference for everyone on its team. If this singleton falls below the promised payoff of anyone, then everyone on the other team loses. This yields inequality (11) and lets the proof remove all singleton mass. The argument uses a team-common discounted payoff vector, obtained from common live as well as terminal rewards. Here a singleton can hurt its own teammate and benefit both opponents. Choosing the maximal observed $g_i=12/25$ as the team payoff destroys the volunteer's equality. Choosing the minimal $g_i=0$ puts the gate below its true security level. [Solan, *Absorbing Team Games*, proof of Theorem 3.5, pp. 258–259](https://www.math.tau.ac.il/~eilons/team.pdf)

The same calculation rules out playing the discounted profile itself at all sufficiently large horizons. Fix any one $p>0$ from the branch. Honest Cesàro payoffs for the donors tend to $1/2$ by eventual absorption and symmetry. A donor who waits forever is eventually rewarded with $1$ when the other donor quits, almost surely. The gain tends to $1/2$, however small the fixed discount rate.

There is an exact uniform Nash payoff in this example. Both gates always veto, and one unilateral deviation leaves the other gate in place. Donor deviations cannot affect the transition either. All horizons yield $h$ from the live state and the fixed terminal vector from each absorbing state. The outstanding selection problem is to find a different base or a strategy with varying continuation payoffs whenever this scalar test fails. The example shows that inspecting every singleton and every mixture at an arbitrarily chosen discounted limit cannot establish that selection.

**Verification.** An independent reviewer reconstructed the two donor values, the absorption scale and gate limit, the physical floors, the list of all minimal exits, and both directions of the scalar criterion against the hypotheses printed on p. 678 of Solan (1999). These are pen-and-paper results. No Lean or numerical claim is made here.
