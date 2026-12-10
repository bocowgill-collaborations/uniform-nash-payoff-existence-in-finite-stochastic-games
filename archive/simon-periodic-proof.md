# A finite certificate for a periodic equilibrium in Simon’s example

**Theorem.** Simon’s four-player quitting game has an exact subgame-perfect equilibrium for the terminal payoff with a period of $1{,}856$ dates. The same strategy profile yields a uniform equilibrium payoff for the Cesàro game from every phase. Its initial payoff, in the order $0,1,2,3$, is approximately $(1.18136,\ 0.99949,\ 24.93493,\ 74.72421)$.

The construction uses $n=450,\ k=12$, giving $464$ dates per block. The proof first derives six active-action equations and the inactive inequalities. A standalone 768-bit dyadic certificate checks their common solution. [Certificate input](simon_certificate_input.json) · [Checker](simon_certificate.py) · Verification log (historical record omitted)

The [independent verification and perturbation proof](simon-independent.md) obtains the same root and payoff enclosures with distinct equations, reverse differentiation and interval Newton. The fixed point of the full 1,856-date map is nondegenerate. The same support therefore yields an equilibrium for every sufficiently small asymmetric perturbation of the terminal payoff table.

## Payoffs and perpetual continuation

Index players modulo four. A sole quitter receives 1. A continuing player receives 100 if her opposite $i+2$ quits and 0 otherwise. A quitting player receives $-1$ whenever her successor $i+1$ quits. If the successor continues and either the predecessor $i-1$ or the opposite quits, she receives 99. Perpetual continuation pays zero. These cases agree with the example on manuscript page 2. [Simon, *A Topological Approach to Quitting Games*](https://doi.org/10.1287/moor.1110.0524) · [Author’s manuscript](https://citeseerx.ist.psu.edu/document?doi=371c8455e3b6005dff0d24cab8f4fb3bfdab1783&repid=rep1&type=pdf)

At a live date $t$, let the four players quit independently with probabilities $p_i(t)$. For fixed opponents, define

$$
 K_i(t)=\prod_{j\ne i}(1-p_j(t)),\qquad
 Q_i(t)=100(1-p_{i+1}(t))-1-98K_i(t).
 \tag{1}
$$

Here $Q_i$ is the payoff from quitting immediately. In fact, a quitting player earns 99 when the successor continues, with a deduction of 98 when all three opponents continue, and earns $-1$ when the successor quits. Write $V_i(t)$ for the payoff from **continuing forever**. Conditioning on the current actions gives

$$
 V_i(t)=100p_{i+2}(t)+K_i(t)V_i(t+1).
 \tag{2}
$$

If the opposite quits, the continuing player receives 100 even when another rival also quits. The only event carrying a future payoff is that all three rivals continue.

On any periodic schedule in which $K_i(t)>0$ at each date and $\prod_{t=0}^{L-1}K_i(t)<1$ over a full period $L$, (2) has a unique periodic solution. Iterating (2) through a period proves uniqueness and identifies the solution with the perpetual-continuation payoff.

## The period and its six free parameters

A base block consists of a triple $T_A=(x_A,y_A,z_A,0)$, then $n$ pair dates supported on $\{0,1\}$, then a triple $T_B=(x_B,y_B,z_B,0)$, then $k$ more pair dates with the same support. Let $d=n+k+2$. Define rotation by $(Rv)_i=v_{i+1}$. Starting with the base block, play its successive copies under $R,R^2,R^3$, then repeat. Thus $p(t+d)=Rp(t)$; in particular the first triple of the second block is $(y_A,z_A,0,x_A)$. The full period used in the proof is $L=4d$.

For a pair run of length $m$, use $X$ for player 0's formal hazard one date past its end and $Y_0$ for player 1's initial hazard. For $0\le j<m$, prescribe $(x_j,y_j,0,0)$, where

$$
 r=\frac{99}{98},\qquad
 x_j=\frac{X}{r^{m-j}+98(r^{m-j}-1)X},\qquad
 y_j=\frac{Y_0\,2^{-j}}{1-2Y_0+2Y_0\,2^{-j}}.
 \tag{3}
$$

Use the same formulas at $j=m$ to define the formal endpoints $x_m=X,\ y_m=Y$. They satisfy $x_{j+1}=99x_j/[98(1-x_j)]$ and $y_{j+1}=y_j/[2(1-y_j)]$. Only the $m$ preceding dates are played.

Choose the six variables $x_A,z_B,X_A,X_B,Y_{A,0},Y_{B,0}$. Apply (3) to runs $A,B$ with lengths $n,k$ and endpoints $(X_A,Y_A),(X_B,Y_B)$. Set

$$
 z_A=\frac{49x_A+Y_B}{1+49x_A},\qquad
 y_A=\frac{X_B-x_A}{1-x_A},\qquad
 x_B=\frac{X_A+z_B/49}{1-z_B},\qquad
 y_B=\frac{Y_A+49z_B}{1+49z_B}.
 \tag{4}
$$

All played nonzero hazards must lie strictly between zero and one, with the listed inactive hazards precisely zero. Under these hypotheses every player faces a positive rival stopping probability somewhere in every full period.

## Computing the continuation values

For a base block, using componentwise operations, define

$$
 D_i=\prod_{t=0}^{d-1}K_i(t),\qquad
 B_i=\sum_{t=0}^{d-1}100p_{i+2}(t)\prod_{s=0}^{t-1}K_i(s).
$$

The block maps a terminal vector $w$ to $B+D w$. Each subsequent block rotates $B,D$ by one more power of $R$. Therefore

$$
 V_i(0)=
 \frac{\displaystyle\sum_{q=0}^3 B_{i+q}
               \prod_{\ell=0}^{q-1}D_{i+\ell}}
      {\displaystyle 1-\prod_{\ell=0}^3 D_{\ell}},
 \qquad V_i(d)=V_{i+1}(0).
 \tag{5}
$$

Equation (2), iterated backward from $V(d)$, gives every base-block value. The block indexing in particular puts the second triple at date $n+1$, with the first triple at date 0. Equations (1)–(5) are rational functions of the six free parameters for fixed $n,k$.

## The indifference equations

For a prescribed action vector at a date define the post-value that makes player $i$ indifferent by

$$
 H_i(t)=\frac{Q_i(t)-100p_{i+2}(t)}{K_i(t)} .
 \tag{6}
$$

At a triple $(x,y,z,0)$, write $a=x/(1-x), b=y/(1-y), c=z/(1-z)$. Substituting in (1) and (6) gives

$$
\begin{aligned}
 H_0&=1-b-c-101bc,\\
 H_1&=1+(99-c)a-c,\\
 H_2&=1+99b-(1+b)a,\qquad Q_2=1+98(x+y-xy).
\end{aligned}
 \tag{7}
$$

At a pair $(x,y,0,0)$, the corresponding formulas are $Q_0=1-2y,\ Q_1=1+98x,\ H_0=1-y/(1-y),\ H_1=1+99x/(1-x)$. Thus (3) gives $H_i(t)=Q_i(t+1)$ for both players on each internal pair-to-pair transition.

The same matching holds at the two transitions out of the pair runs. Immediately before $T_B$, the pair has $H_0=1-2Y_A,\ H_1=1+98X_A$. At $T_B$, the quit values are $1-2y_B+98(1-y_B)z_B$ and $1-2z_B+98(1-z_B)x_B$. Equating them gives the last two formulas in (4). Immediately before the rotated $T_A$, the formal values are $1-2Y_B,1+98X_B$. At $(y_A,z_A,0,x_A)$, the quit values are $1-2z_A+98(1-z_A)x_A$ and $1+98(y_A+x_A-y_Ax_A)$. Equating them gives the first two formulas in (4).

At each triple $T_J$, $J=A,B$, write $x,y,z$ for its hazards, $a,b,c$ for its odds, and $x_{J,0},y_{J,0}$ for the hazards at the first subsequent pair date. Let $t_A=0,\ t_B=n+1$. The six residuals are

$$
\begin{aligned}
 2y_{J,0}-b-c-101bc&=0,\\
 (99-c)a-c-98x_{J,0}&=0,\\
 1+98(x+y-xy)-V_2(t_J)&=0,\qquad J=A,B .
\end{aligned}
 \tag{8}
$$

For players 0 and 1, the first two equations match $H_i(t_J)$ to $Q_i(t_J+1)$. Player 2 leaves the support at the next date, so the third equation matches her current quit payoff directly to the periodic value in (5).

To see that these six equations suffice for all active players and dates, put $e_i(t)=Q_i(t)-V_i(t)$. Wherever $H_i(t)=Q_i(t+1)$, equations (2) and (6) imply $e_i(t)=K_i(t)e_i(t+1)$. For a fixed player, every finite consecutive run of active dates ends in the last role of one of the two triples: the triple-to-pair transition drops exactly that role, and the two pair players both remain active at the next triple even across the block rotation. Each player has inactive dates in every period. Consequently all active runs are finite, and their last-role residuals vanish by (8) and rotation. Backward induction gives $e_i(t)=0$ on every active date, including dates with very small positive quit probabilities.

The remaining inequalities are

$$
 Q_i(t)-V_i(t)\le0\qquad
 (0\le t<d,\ p_i(t)=0).
 \tag{9}
$$

The base block has $2(n+k)+2=926$ inactive comparisons. The checker verifies all four rotations, for $3{,}704$ inactive and $3{,}720$ active player-date pairs. The proof of the active identities uses (8).

## Arbitrary deviations and all sufficiently long horizons

Fix an initial phase $t$ and a player $i$. Set $D_*=\prod_{\ell=0}^3 D_\ell<1$. Even if this player never quits, the probability of no absorption during any $L$ consecutive dates is $D_*$, since it is the product of the rivals' continuation probabilities over a whole period. Under any unilateral behavioral deviation, including one that depends on the horizon and on private randomization, the probability of no absorption after $mL$ dates is at most $D_*^m$. This follows by sampling the rivals' future independent actions on the unabsorbed history. If $\tau$ counts dates through absorption, including the absorbing date, then

$$
 \sup_{i,t,\sigma_i'}\mathbb E_{t,\sigma_i',\sigma_{-i}}\tau
 \le \frac{L}{1-D_*}.
 \tag{10}
$$

Before absorption, quitting pays at most $V_i(t)$ by (8)–(9). Continuing gives exactly $V_i(t)$ if remaining play is valued by $V_i(t+1)$, by (2). These bounds hold conditional on every live history and the deviator's private history, since the other players use fresh, independent draws with the stated hazards. Therefore any conditional mixture of the two actions satisfies the same upper bound. Iterate through $mL$ dates, valuing a surviving history at the corresponding $V_i$. The resulting expected payoff is at most $V_i(t)$. Under prescribed play equality holds, since both actions used with positive probability attain $V_i(t)$. The survival probability tends to zero by (10), and all rewards and continuation values are bounded. Taking $m\to\infty$ gives an exact terminal best reply, with honest payoff $V_i(t)$, at every live history. Absorbed subgames have fixed payoffs.

For the Cesàro evaluation, the live stage reward is zero and the absorbing reward is repeated forever. For either convention about whether the absorbing date itself receives the terminal reward, the absolute difference between the $N$-stage average and the eventual reward on any path is at most $100\min\{\tau,N\}/N$, since each pre-absorption reward is zero and the absolute terminal payoff is at most 100. Thus the honest $N$-stage payoff differs from $V_i(t)$ by at most $100L/[N(1-D_*)]$. Extending any deviation after the horizon gives an $N$-stage payoff at most $V_i(t)+100L/[N(1-D_*)]$ by the terminal bound. The regret of the fixed periodic profile is at most $200L/[N(1-D_*)]$, simultaneously over all players and starting phases.

The [Lean finite-table theorem](SimonPeriodic.lean) proves this transfer directly for the frozen FC trajectory law, including every unilateral behavioral deviation and all absorbing initial states. Its bound sharpens the regret constant from 200 to 100: surviving honest continuation values are nonnegative and at most 100, so the finite-horizon deviation payoff is already bounded above by the target. With the certified rival survival, one may take $N_\varepsilon=\lceil185601/\varepsilon\rceil$. The finite calendar and its Bellman equalities and inequalities are supplied by the analytic and interval proofs. [Reproducible Lean log](simon_periodic_lean_replay.jsonl)

## Verification of the six-dimensional root

The supplied input specifies the six physical parameters in the order stated above. The center $z_0$ has denominator $2^{80}$. Each coordinate of the closed box $X$ has radius $r=2^{-37}$. The checker represents interval endpoints by integer numerators with common denominator $2^{768}$. Addition and subtraction use the exact endpoints. Multiplication takes the smallest and largest of the four endpoint products and rounds outward. Reciprocation excludes zero from the denominator interval and rounds the reversed reciprocal endpoints outward. The probability powers in (3) are obtained from integer powers of 2, 98 and 99. Floating-point values appear in the exploratory seed selection and decimal displays. All certificate decisions use integer bounds. [Certificate input](simon_certificate_input.json) · [Standalone checker](simon_certificate.py)

Let $F$ be the six residuals (8). Forward interval differentiation encloses $F(z_0)$ and each entry of $DF(X)$ using the sum, product and quotient rules. The checker takes an exact rational inverse of the midpoint Jacobian enclosure at $z_0$ and rounds its entries to dyadics with denominator $2^{112}$, obtaining $C$. It bounds the largest row sum $q$ of $I-C\,DF(X)$ in absolute value and, for each row $i$, bounds

$$
 |(CF(z_0))_i|+
 r\sum_j\sup_{z\in X}|(I-CDF(z))_{ij}|.
$$

The recorded upper bound for $q$ is below $10^{-6}$. Every row's image bound is below $0.00041\,r$. The integral mean-value formula therefore shows that $G(z)=z-CF(z)$ is a contraction mapping $X$ into its interior. Its fixed point is unique in $X$. Since $\|I-CDF(z_0)\|_\infty<1$, the product $CDF(z_0)$ is invertible and so is $C$. Hence the fixed point satisfies $F(z)=0$. Verification log (historical record omitted)

On the entire root box the checker independently reconstructs the full four-block schedule and uses (2) over all $1{,}856$ dates to enclose its periodic values. For each quit payoff it enumerates the eight pure action sets of the three rivals and applies Simon’s payoff rule. It checks each expected support against its phase and rotation, including positive lower bounds for every active probability and upper bounds strictly below one. The smallest active lower bound exceeds $5.8\times10^{-136}$. Over all $3{,}704$ inactive comparisons, the smallest certified lower bound for $V_i(t)-Q_i(t)$ exceeds $0.11665$. The full-period rival-survival upper bound satisfies $D_*<1.86\times10^{-8}$. These checks establish every remaining hypothesis of the terminal and uniform equilibrium arguments above. Verification log (historical record omitted)

Running the standalone Python checker with the accompanying input replays the certificate. The larger floating-point search is optional. [Standalone checker](simon_certificate.py) · [Exploratory search](simon_two_bursts.py)
