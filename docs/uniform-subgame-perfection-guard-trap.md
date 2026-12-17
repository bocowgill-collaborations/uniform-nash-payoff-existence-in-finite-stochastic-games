# A forced backward trap at an intermediate guard loss

Use the [guard-loss table](uniform-subgame-perfection-guard-loss.md#the-game) with $M=3600$, $L=1$, $b=1/100000$ and $N=b/2$. A backward Nash step starts with a vector of timeouts at unanimous Wait. It chooses an independent Nash product of that one-stage game and replaces the timeout by the current expected payoff.

**Proposition.** There is a timeout in the convex hull of the four core singleton prizes from which every sequence of exact backward Nash steps enters $(b,b,b,b,0)$ in two steps. At that vector no further step has positive probability of a core quit. This rules out a selection argument that requires unbounded core hazard from every physical-hull timeout. It leaves unrestricted existence at $L=1$ open.

Write the core in cyclic order $A,B,C,D$. If the guard waits with probability $r$, the effective core timeout for the core mixing equations is
$$
 u_i=r w_i+(1-r)N .
$$
Indeed the receipt from joining a sole guard is $N$ and the guard-only receipt is $2N$. Thus the gain of a core player from Quit over Wait equals
$$
 10p_{i-1}-30(p_{i+1}+p_{i+2})-u_i\prod_{j\ne i}(1-p_j)
$$
where the product is over the core. If core exit and collision probabilities are $h$ and $X$, the guard's gain from **Wait over Quit** is
$$
 2h-3601X+(1-h)w_5. \tag{1}
$$

## The initial lottery

Put
$$
 a=3/100,\qquad c=\frac{1+a}{3602a-1}=\frac{103}{10706},
 \qquad H=a+c-ac .
$$
Take
$$
 x_A=-60c/(1-c)-N,\qquad x_B=20a/(1-a)-N .
$$
Use singleton weights
$$
 \lambda_A=1+x_A,\quad\lambda_C=0,\quad
 \lambda_D=(x_B+\lambda_A)/4,\quad \lambda_B=1-\lambda_A-\lambda_D .
$$
They are nonnegative and sum to one. The expected prize is
$$
 x=(x_A,x_B,5\lambda_A-1,5\lambda_B+\lambda_D-1,1).
$$
For use below, direct rational substitution gives the strict intervals
$$
 -.59<x_A<-.58,\quad .61<x_B<.62,\quad
 1.08<x_C<1.09,\quad .87<x_D<.89,\quad .039<H<.04.
$$
All finite decimals here are rational numbers.

At timeout $x$ let $A,B$ quit with probabilities $a,c$, the other two always wait and the guard mix at $r=1/2$. The two core mixing equations hold by definition. The waiting players have strictly positive effective timeouts and negative joining adjustments because $10c<30a$. Equation (1) vanishes by $1+H=3601ac$. The output is
$$
\begin{aligned}
 y_A&=-31c+(1-c)N/2, &y_B&=9a+(1-a)N/2,\\
 y_C&=4a-c+3597ac+(1-H)(x_C/2+N),\\
 y_D&=-a+4c+3597ac+(1-H)(x_D/2+N),& y_5&=-H .
\end{aligned}
$$
In particular
$$
 -.30<y_A<-.298,\quad .27<y_B<.271,\quad
 1.67<y_C<1.68,\quad 1.46<y_D<1.47 .
$$

## All possible supports at the two inputs

For $w=x$ or $w=y$ the three coordinates $u_B,u_C,u_D$ are positive. There is no sure core quitter. Against one, its two rivals other than its successor have strictly negative gains since the joining adjustment is at most $-20$ and the rival survival factor vanishes. Its successor then strictly prefers Quit, making the first player strictly prefer Wait.

Each active player among $B,C,D$ therefore has a strictly positive joining adjustment and an active predecessor. Hence a nonempty support is an initial segment of $A,B,C,D$. All four are impossible since the gains of $B,D$ would require both $p_A>3p_C$ and $p_C>3p_A$. For a triple, indifference of $A$ gives $30(p_B+p_C)\le -u_A\le .59r$, and $C$ requires $p_B>3p_A$. Thus $p_B<.02r$ and $p_A<.007r$. It follows that
$$
 u_C=\frac{10p_B-30p_A}{(1-p_A)(1-p_B)}
 \le\frac{.2r}{.993\cdot .98}<1.08r
$$
for $r>0$, impossible. At $r=0$ every effective timeout is positive, ruling out any nonempty support.

For the remaining pair $A,B$ the hazards are uniquely prescribed by
$$
 \alpha=\frac{u_B}{10+u_B},\qquad
 \gamma=\frac{-u_A}{30-u_A},\qquad
 h=\alpha+\gamma-\alpha\gamma,\quad X=\alpha\gamma . \tag{2}
$$
A singleton would have $u_A=0$ and hazard at most $u_B/(10+u_B)$ by $B$'s Wait constraint. Empty support requires $u_A\ge0$.

At $x$ the guard strictly prefers Wait against a singleton or empty support, requiring $r=1$ and contradicting $u_A<0$ there. On the pair branch, both $\alpha,\gamma$ increase strictly with $r$, and $\alpha\gamma/(1+h)$ is strictly increasing in either positive variable. Indeed its reciprocal is $1/(\alpha\gamma)+1/\alpha+1/\gamma-1$. The guard's gain $1+h-3601\alpha\gamma$ therefore has its only zero at $r=1/2$ and is negative at $r=1$. Thus the specified first step is unique.

## The forced second step

At $y$ every possible core support satisfies
$$
 h\le .038r+10^{-6},\qquad X\ge .026r(.009r-10^{-6}).
$$
For a pair, (2) and the displayed bounds on $y$ give
$$
 .026r\le\alpha\le .028r+10^{-6},\qquad
 .009r-10^{-6}\le\gamma\le .01r .
$$
Use $u_B\le .271$, $u_B\le .271r+N$ and $.298r-N\le -u_A\le .30r$. The collision lower bound when its right side is negative is automatic. For empty or singleton support, $u_A\ge0$ requires $r\le N/.298$, giving a nonpositive collision lower bound. The singleton hazard has the same upper bound as $\alpha$.

Substitution into (1) gives
$$
 (2+H)h-3601X-H
 \le 2.04(.038r+10^{-6})-3601(.026r)(.009r-10^{-6})-.039
 <.078r-.84r^2-.038<0.
$$
The last inequality follows by maximizing the quadratic. Thus the guard must quit surely. At $r=0$ the core must wait, giving $(b,b,b,b,0)$. From there every effective core timeout is strictly positive regardless of $r$, hence the core always waits by the same support argument. Every guard mixture returns that same vector. $\square$

## Uniform exclusion from accurate periodic returns

There are $\varepsilon_0,\delta>0$ such that in every periodic calendar with all-phase terminal regret at most $\varepsilon_0$, the honest terminal quote at every phase has sup distance at least $\delta$ from each of $x,y$. The period and the supports can vary.

First put $\kappa=N/2$ and bound absolute prizes and live rewards by $B\ge1$. For all small enough $\varepsilon$, no such $\varepsilon$-calendar has a phase where every core quote is at least $2\kappa$. We give the [positive-reset argument](uniform-subgame-perfection-positive-reset.md#a-bound-on-fifth-player-quitting) with the changed joining prizes. At a date with every following core quote at least $\kappa$, each effective timeout $u_i$ is at least $\kappa$. Write $P_i$ for the probability no core rival of $i$ quits and $S_i=10p_{i-1}-30(p_{i+1}+p_{i+2})$. Forcing Wait once and then resuming gains $G_i=p_i(P_i u_i-S_i)$. Summation gives
$$
 4\varepsilon\ge\sum_iG_i\ge\kappa\Pr(\text{one core quit})+20X\ge\kappa h
$$
by the pair coefficients in $-\sum_i p_iS_i$. For $\varepsilon\le\kappa^2/88$, this implies $h\le\kappa/22$, whence $P_i u_i-S_i\ge(1-h)\kappa-10h\ge\kappa/2$.

On any interval of those dates the deviation that waits throughout and resumes at the end gains the sum of $G_i$ weighted by the live probabilities under this deviation. Those weights dominate the honest live probabilities because unilateral waiting can only postpone absorption. Since $\sum_i p_i\ge h$, the honest probability of any core exit in the interval is at most $8\varepsilon/\kappa$. Extend the periodic calendar to integer dates. If all core quotes at the end are at least $2\kappa$ and an earlier date has some core quote below $\kappa$, take the last such date as interval start. Suppressing all core quits through the interval would give everyone in the core at least $2\kappa$ in expectation, since guard-only exit pays $b$. The coupling cost is at most $16B\varepsilon/\kappa$, contradicting the low starting quote for sufficiently small $\varepsilon$.

Otherwise all dates satisfy the lower bound $\kappa$ by periodicity. Perpetual unanimous Wait would give a core player gain one by quitting. Thus the calendar absorbs almost surely, and sending the interval end to infinity bounds the guard's honest payoff by $8\varepsilon/\kappa$. A guard who always waits gets one except on a core collision. At each date $X\le6h^2\le (24\varepsilon/\kappa)h$ by independence. Summing with core survival weights gives deviation payoff at least $1-3601(24\varepsilon/\kappa)$, again a contradiction.

Finally, if the asserted exclusion failed, take errors tending to zero and phase quotes converging to $x$ or $y$. Pass to a subsequence of the preceding two phase products and quotes using compactness, going around the calendar if necessary. Honest equalities and the pure one-date comparisons followed by resumption pass to the limit. Thus each predecessor gives an exact backward Nash step. From $x$ the second predecessor, and from $y$ already the first, must have all core quotes $b>2\kappa$. This contradicts the phase bound above. The argument excludes neighborhoods from accurate periodic returns without requiring an exact period bound. $\square$

## Rational replay

All endpoint comparisons used to specify the two inputs also follow by cross multiplication. This optional replay uses only the Python standard library.

~~~sh
python3 -B - <<'PY'
from fractions import Fraction as Q

N = Q(1, 200000)
a = Q(3, 100)
c = (1 + a) / (3602*a - 1)
H = a + c - a*c
assert c == Q(103, 10706) and 3601*a*c == 1 + H

xA = -60*c/(1-c) - N
xB = 20*a/(1-a) - N
A = 1 + xA
D = (xB + A)/4
B = 1 - A - D
assert min(A, B, D) >= 0
xC, xD = 5*A - 1, 5*B + D - 1
yA = -31*c + (1-c)*N/2
yB = 9*a + (1-a)*N/2
yC = 4*a - c + 3597*a*c + (1-H)*(xC/2 + N)
yD = -a + 4*c + 3597*a*c + (1-H)*(xD/2 + N)
for low, value, high in [
    ("-.59", xA, "-.58"), (".61", xB, ".62"), ("1.08", xC, "1.09"),
    (".87", xD, ".89"), (".039", H, ".04"), ("-.30", yA, "-.298"),
    (".27", yB, ".271"), ("1.67", yC, "1.68"), ("1.46", yD, "1.47"),
]:
    assert Q(low) < value < Q(high)
assert Q(".078")**2 < 4*Q(".84")*Q(".038")
print("Rational lottery, guard tie, bounds and discriminant passed.")
PY
~~~
