# Independent interval certificate for Simon's periodic equilibrium

The calendar with pair runs of 450 and 12 dates, two triples per quarter, and period 1,856 passes a second interval verification. It gives an exact terminal subgame-perfect equilibrium and a uniform Cesàro equilibrium payoff. The quarter shooting map also passes all three tests for invertibility of the full-period fixed-point derivative. The verification uses the six rational seed coordinates and the box radius from the original certificate. Its equations, their derivatives, the root test, and the evaluation of pair runs are implemented separately. [Independent verifier](simon_independent.py) · [Shared seed](simon_certificate_input.json) · [Calendar and equilibrium proof](simon-periodic-proof.md)

| Certified quantity | Bound |
|---|---:|
| Interval Newton displacement relative to the input box radius | $<0.001$ |
| Active player-date pairs over the full period | 3,720 |
| Positive hazards on the whole box | $5\cdot10^{-136}<p<0.339$ |
| Inactive player-date pairs over the full period | 3,704 |
| Waiting payoff minus quitting payoff at every inactive player-date pair | $>0.1166$ |
| Probability all rivals survive a full period when one player always continues | $<2\cdot10^{-8}$ |

## Transfer through any pair run

Put $r=99/98$, $t=1/2$, and $G_q(j)=(q^j-1)/(q-1)$. If the first hazards at a pair date are $x,y$, the first-quit masses at the successive dates $j\ge0$ in this run are $xr^j,yt^j$ for players 0 and 1 considered separately. Indeed each new conditional hazard equals $r$ or $t$ times the previous hazard divided by its survival probability. Thus their survival probabilities through the first $m$ dates are
$$
 S_x=1-xG_r(m),\qquad S_y=1-yG_t(m).
$$
For a player committed to continue, the map from a vector of end values $w$ to start values is $C+D w$, with componentwise multiplication. Its coefficients on the pair run are
$$
\begin{aligned}
D&=(S_y,S_x,S_xS_y,S_xS_y),\\
C_0&=C_1=0,\\
C_2&=100x\{(1-2y)G_r(m)+2yG_{rt}(m)\},\\
C_3&=100y\{(1+98x)G_t(m)-98xG_{rt}(m)\}.
\end{aligned}
$$
For example, the chance that player 0 quits on date $j$ before player 1 has quit on an earlier date is $xr^j[1-yG_t(j)]$. Summing counts a simultaneous quit, as required for player 2. The identical argument with players exchanged gives $C_3$. All geometric coefficients use exact rational powers before the single conversion to an interval. This formula also evaluates every suffix of every run.

## Finite shooting equations

At one date with hazards $p$, let $Q_i(p)$ be the immediate quit payoff, $c_i=100p_{i+2}$, and $d_i=\prod_{j\ne i}(1-p_j)$. With successor $s=i+1$, predecessor $h=i-1$, and opposite $o=i+2$, direct conditioning gives
$$
 Q_i(p)=1-2p_s+98(1-p_s)\{p_h+(1-p_h)p_o\}.
$$
Let $C_i^J,D_i^J$ denote the transfer through triple $J$ and its entire following pair run for $J=A,B$. Compute these by composing the one-date transfer with the geometric formula. At each triple write $q^J_i=Q_i(p^J)$ and $V^J_i=q^J_i$ for the three active players $i=0,1,2$. The inactive player's two values are determined without solving any periodic equations. Rotation means that player 3 of block $B$ becomes player 0 at the next $A$, giving
$$
 V^B_3=C^B_3+D^B_3q^A_0,\qquad
 V^A_3=C^A_3+D^A_3V^B_3.
$$

For each $J=A,B$, impose two equations for the transition to its first pair date with hazards $\pi^J$,
$$
 q^J_i=c^J_i+d^J_iQ_i(\pi^J),\qquad i=0,1.
$$
Complete this six-dimensional system with
$$
 q^A_2=C^A_2+D^A_2q^B_2,\qquad
 q^B_2=C^B_2+D^B_2V^A_3.
$$
The pair-to-pair equations for the two active players hold identically by the assignment of the hazards. At a pair with hazards $x,y$, the active values $1-2y,1+98x$ propagate to $1-2y',1+98x'$, where $y'=ty/(1-y)$, $x'=rx/(1-x)$. The prescribed triple parameters match those two formal end values to the subsequent triple's quit payoffs, including rotation. Hence at a zero of the six equations the candidate values satisfy the waiting recursion on all four roles through both half-blocks. They are periodic under quarter rotation. The strict rival survival bound makes this bounded periodic solution unique and equal to the actual always-continue value. Active indifference follows from the equations and recurrences. The inactive inequalities are checked over the entire parameter box by evaluating the closed transfer separately from every pair date to the end of its run. [Parameter definitions and boundary matching](simon-periodic-proof.md)

## Existence and uniqueness of the zero in the box

SageMath's 192-bit real interval field encloses all operations. Reverse differentiation traverses a scalar computational graph of the compressed equations. Interval Gaussian elimination encloses solutions of $A\delta=F(z)$ for every $A$ in the componentwise enclosure of $DF(X)$, taking $z$ to be the exact center of the box $X$. Every pivot interval excludes zero. The entire enclosure of $z-\delta$ lies at relative distance less than $0.001$ of the box radius from $z$.

For completeness, let $A(u)=\int_0^1DF(z+\theta(u-z))\,d\theta$. The pivot check makes every such $A(u)$ invertible. The continuous map $u\mapsto z-A(u)^{-1}F(z)$ maps $X$ into itself. Its Brouwer fixed point satisfies $F(u)=F(z)+A(u)(u-z)=0$. For two putative zeros the mean Jacobian on their connecting segment is again in the same interval matrix, so the zero is unique in $X$. A second interval Newton enclosure around the midpoint of the first image tightens the location for the derivative check below.

## The transverse derivative

To allow perturbations without cyclic symmetry, use the shooting map of the entire period. Its state at a live date is the vector $v$ of four pre-values. The active indifference equations $v_i=Q_i(p)$ determine local hazards. At triples, the interval Gaussian pivot test verifies invertibility of the active $3\times3$ Jacobian at the enclosed root. At pairs,
$$
 dx=dv_1/98,\qquad dy=-dv_0/2.
$$
At any unchanged support, write the forward value update implicitly as $v=C(p)+D(p)w$ and use
$$
 dw_i=\frac{dv_i-(dC_i+w_i\,dD_i)}{D_i}.
$$
Here $dC_i,dD_i$ include the dependence of $p$ on $v$. For the inactive rows of a pair run this derivative acts on the geometric formulas for the entire run. For the two active rows the only nonzero entries are $t^m/S_y^2$ in row 0, column 0, and $r^m/S_x^2$ in row 1, column 1. This follows by differentiating the formal end hazards $yt^m/S_y,xr^m/S_x$.

Let $F_{\mathrm q}$ be the forward composition for the base quarter, $R v=(v_1,v_2,v_3,v_0)$, and $M=R^{-1}DF_{\mathrm q}$ at the root. Rotating the stage maps shows that the derivative for all four quarters at the periodic solution is $M^4$. Direct interval evaluation gives the following open integer bounds.

| Determinant | Lower bound | Upper bound |
|---|---:|---:|
| $\det(I-M)$ | −2,075,729,172 | −2,075,729,171 |
| $\det(I+M)$ | 2,084,101,728 | 2,084,101,729 |
| $\det(I+M^2)$ | 4,326,111,934,188,366,595 | 4,326,111,934,188,366,596 |

For the third row the computation uses $\det(I+M^2)=|\det(I+\mathrm iM)|^2$, expanding the real and imaginary parts with principal minors. The factorization $I-M^4=(I-M)(I+M)(I+M^2)$ proves that $I-M^4$ is invertible. The implicit-function theorem therefore continues the full-period solution to an open neighborhood of the original terminal payoff table, allowing separate perturbations of every coalition payoff for every player. For this application one uses the individual one-date stage maps at perturbed payoffs. The compressed pair formula computes their derivative at the original table. The positive hazards, the strict inactive margins and the positive rival absorption probability persist by continuity on the finite period. This is a qualitative neighborhood assertion.

## Reproduction

Run the following command from this directory using a Python interpreter with SageMath installed. A writable Sage cache directory can be assigned through $\texttt{DOT_SAGE}$. The program reads the seed in its own directory and prints the phase-zero value enclosures, the bounds above and a final verification marker. The separate numerical reconstruction and full derivative test exited successfully with process 31519. [Source](simon_independent.py)

~~~sh
python simon_independent.py
~~~
