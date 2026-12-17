# An exact rotating equilibrium with a guard who loses by joining

**Theorem (computer-assisted).** Use the [four-core and guard table](uniform-subgame-perfection-guard-loss.md#the-game), with guard collision penalty $M=3600$. For every $L\ge258$ the [unrestricted target](uniform-subgame-perfection.md#exact-target) holds. This includes $L=M=3600$, $b=1/100000$ and $N=b/2$. A single independent calendar of period $932$ gives exact terminal equilibrium after every feasible history. Its expected $n$-stage regret is uniformly $O(1/n)$. The guard always waits. The same calendar gives an exact terminal equilibrium in the four-player game by deleting the guard.

The proof certifies a zero of a four-dimensional return map. A block of $233$ stages rotates the core labels by one place, and its collision budget makes waiting optimal for the guard at each date. The guard's $-L$ on joining any core exit applies also on a core singleton. The [original strict benchmark](uniform-subgame-perfection-safe-degree.md) pays the guard one on joining a singleton and has a separate degree proof.

## Replay

Run from the repository root using Python 3.10 or later. Only the standard library is needed.

~~~sh
python3 -B verification/fc7960/guard_rotation.py
~~~

The [verifier](../verification/fc7960/guard_rotation.py) contains the full input in the constants WORD and CENTER. The word has length 233 in **backward** order, with dots denoting pairs and T denoting triples. The center consists of four exact terminating decimals. The arithmetic checks below use integers and rational numbers. The only square roots in the return map are enclosed using integer square roots. All inequalities are strict and executed even if Python disables assertions.

## One step of the return map

Write the cyclic order as $D,A,B,C$ and the vector of promised receipts on survival as $w=(w_D,w_A,w_B,w_C)$. A live date has independent core hazards $(d,a,c,0)$ and guard hazard zero. The pair case uses $d=0$, and in the triple case $d$ is positive. Write
$$
 S=(1-d)(1-a)(1-c),\quad H=1-S,\quad X=ac+d(a+c-2ac).
$$
Here $X$ is the probability of at least two core quits. A core player acting alone earns zero. When its rival set of quitters is nonempty it adds $10$ for its predecessor and $-30$ for each other rival to its receipt from waiting. Thus its Quit gain against the timeout $w$ is the expected joining adjustment minus its timeout times the probability of no rival quit.

Indifference for the active players in a triple requires
$$
 w_D=\frac{-30(a+c)}{(1-a)(1-c)},\qquad
 w_A=\frac{10d-30c}{(1-d)(1-c)},\qquad
 w_B=\frac{10a-30d}{(1-a)(1-d)}. \tag{1}
$$
For a pair the last two equations give $a=w_B/(10+w_B)$, $c=-w_A/(30-w_A)$. For a triple put $x=-w_D$. The first two equations of (1) give
$$
 a=\frac{x-(x+30)c}{30+x-xc},\qquad
 d=\frac{w_A+(30-w_A)c}{10+w_A-w_Ac}.
$$
Substitution in the third equation gives the polynomial $f_0+f_1c+f_2c^2$ equal to
$$
\begin{aligned}
 &10(x-(x+30)c)(10+w_A-w_Ac)\\
 &\quad -30(w_A+(30-w_A)c)(30+x-xc)
 -300w_B(1+c)(1-3c).
\end{aligned}
$$
Use $c=2f_0/(-f_1+\sqrt{f_1^2-4 f_2 f_0})$. Multiplication by the square of the denominator verifies the equation directly, including when $f_2=0$.

In each case the verifier proves the active probabilities are strictly between zero and one. It also proves
$$
 Sw_C>10c-30(a+d),\qquad Sw_D>-30(a+c)\ \text{in the pair case},
$$
where the $C$ inequality is checked in both cases. These are exactly the incentives of the inactive core players. All divisors and radicands in the branch formulas are certified positive.

Using immediate Quit for active rows and Wait for inactive rows gives the current expected core vector $Y$. Its four entries are
$$
\begin{aligned}
Y_D&=
\begin{cases}
 -31a-26c+3597ac &\text{triple},\\
 -a+4c+3597ac+Sw_D &\text{pair},
\end{cases}\\
Y_A&=9d-31c+3602dc,\\
Y_B&=9a-26d+3597ad,\\
Y_C&=Sw_C-d(1-a)(1-c)+4a(1-d)(1-c)-c(1-d)(1-a)+3600X.
\end{aligned} \tag{2}
$$
For example, $D$ waiting earns $-1$ on a sole $A$ quit, four on a sole $B$ quit and $3600$ on their collision. In the triple its joining adjustment is $-30(a+c)$. The guard transmits no incentives to these rows when it always waits. In particular the theorem allows arbitrary finite core receipts on sets containing the guard, including changes to $b$ and $N$.

## The certified return

Let $P$ be the composition of (2) along the word, applying its first symbol first. Put $R(v_D,v_A,v_B,v_C)=(v_A,v_B,v_C,v_D)$ and
$$
 F(x)=R P(x)-x.
$$
Let $x_0$ be the supplied center and let $E$ be the closed sup-norm ball of radius $r=10^{-185}$ about $x_0$. On $E$ the verifier checks every indicated branch formula and sign, so $F$ is continuously differentiable in a neighborhood of $E$.

All interval endpoints are integers divided by $10^{380}$. Products take the minimum and maximum of the four endpoint products and round outwards. Quotients use the appropriate endpoints of the strictly positive denominator and round outwards. At a positive lower endpoint the integer square root rounds down, and at the upper endpoint adding one integer unit gives an upper bound. In a second evaluation each interval carries enclosures of the four partial derivatives, starting from the identity matrix. The chain rule gives in particular the derivative $(u'-(u/v)v')/v$ for a quotient and $u'/(2\sqrt u)$ for a square root. Induction through the word encloses $F(x_0)$ in the first evaluation and all $DF(x)$ for $x\in E$ in the interval matrix $J$ from the second evaluation.

Let $A$ be the inverse of the exact rational midpoint matrix of $J$. The code checks every pivot is nonzero, computes $A$ by exact row operations, then rounds its entries outwards for the following two interval bounds:
$$
 \|A F(x_0)\|_\infty<r/2,\qquad
 \sup_{x\in E}\|I-A DF(x)\|_{\infty\to\infty}<1/2.
$$
The matrix bound uses sums of entrywise magnitude bounds in each row. Thus $x\mapsto x-AF(x)$ is a contraction mapping $E$ into itself by integration on segments. Its fixed point $x_*$ satisfies $F(x_*)=0$ since $A$ is invertible. All strict incentives and branch conditions hold there. This is an existence certificate at the exact zero. Using the printed center itself as the starting quote could introduce a join error.

Starting at $x_*$, the resulting sequence of backward steps ends at $R^{-1}x_*$. Append the same block with every position moved one step forward cyclically, acting on the timeout $R^{-1}x_*$. Rotation symmetry gives the next endpoint $R^{-2}x_*$. Continue for four blocks. Reading the resulting list in reverse chronological construction order, namely last constructed stage first, gives the physical calendar repeated forever. Each timeout is exactly the next date's current quote, including at the wrap.

## Guard and physical horizons

Write $K$ for the probability that the first core exit is a collision. Waiting by the guard gives the recursion $K_{\rm current}=X+SK_{\rm next}$. The scalar data $X,S$ repeat every 233 dates. In backward order compose the affine recursions, obtaining $k\mapsto e+\lambda k$ with $\lambda$ equal to the product of the survivals. The verifier checks $1-\lambda>0$, uses $e/(1-\lambda)$ as the final timeout and performs a further pass through all 233 steps. It proves at every step
$$
 H>1/640,\qquad 1-3601K_{\rm current}>-258H. \tag{3}
$$
The honest guard value is $1-3601K_{\rm current}$ because core exit occurs almost surely. Quitting gives $-LH$ since a solo guard quit earns zero. Thus (3) deters immediate Quit for every $L\ge258$. In particular the comparison uses the current collision probability, with its whole future survival weight.

For any player $i$ write $h_i$ for a date's probability of a rival quit. At a given position of the 233-step word, the four rotations have total $h_i$ at least $3H$. Indeed, conditional on a set of core quitters in the original labels, each nonempty set contains a rival in at least three rotations. For the guard the sum is $4H$. Consequently, from any phase, a unilateral behavioral deviation survives a full 932 dates with conditional probability at most
$$
 \exp(-699/640),
$$
by (3), independence at each date and $1-h_i\le e^{-h_i}$. The bound also applies to honest survival. The expected number of live dates, including the exit date, is at most $T=932/(1-\exp(-699/640))$.

At each date (1)–(3) and the inactive inequalities bound the deviator's conditional expected absorbing prize or next quote by the current quote. Under honesty they give equality. Telescoping these comparisons with survival weights and letting the number of full periods go to infinity removes the bounded terminal remainder by the preceding geometric bound. This proves exact terminal incentives even for deviations that change the planned quit date or try to wait forever. If absolute stage rewards and permanent receipts are bounded by $B$, replacing terminal evaluation on each side by the first $n$ physical stages costs at most $2BT/n$. Extend any deviation chosen for that horizon arbitrarily to apply the estimate. The instantaneous live and exit-date rewards may be any bounded values.

Use as $v$ the honest terminal vector at the initial phase and the permanent vectors at the absorbing starts. At every feasible live history, including any zero-probability one, the recorded live date determines the phase. The bounds give root payoff error at most $2BT/n$ and regret at most $4BT/n$ at all histories. After absorption the comparisons are exact. Thus one may use cutoff $\lceil4BT/\varepsilon\rceil$ simultaneously everywhere, with the same profile and the same root vector across tolerances.
