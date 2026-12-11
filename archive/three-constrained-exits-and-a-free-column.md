# Three constrained exercise columns and a free fourth column

A strictly positive attainable average of the exit columns need not give a bounded complementary continuation. This already fails when one of four actors has zero continuation value and can exercise at any rate. The other three have the following payoff columns, written in order:

$$
r_1=(0,-1,-1),\quad r_2=(1,0,-1),\quad r_3=(-1,-1,0),\quad f=(-2,2,3).
$$

Add a fourth coordinate equal to zero on every column. The lottery with weights $5/7$ on $r_2$ and $2/7$ on $f$ earns $(1,4,1)/7$ in the three constrained coordinates.

Suppose a bounded nonnegative path satisfies $v'=v-Aq$, with $q$ a measurable simplex vector and $v_iq_i=0$ almost everywhere. Integrating the equation to infinity shows that $v(t)=Ab(t)$ for every $t$, where $b_j(t)=\int_0^\infty e^{-u}q_j(t+u)\,du$. Thus $b$ is a simplex vector at every time. Nonnegativity of coordinates 1 and 3 yields $b_1+b_3\le b_f$ by adding their receipts. Coordinate 3 also gives $b_2\le3b_f-b_1$. Hence $1\le5b_f$. Coordinate 2 now gives $v_2=2b_f-b_1-b_3\ge b_f\ge1/5$ at every time. Complementarity implies $q_2=0$ almost everywhere, hence $b_2=0$ everywhere. But then $v_1=-b_3-2b_f<0$.

The contradiction is stable. Change each of the first three coordinates of every column by at most $\eta\le1/25$. The nominal means are at least $-\eta$ for any hypothetical nonnegative path. Therefore $b_1+b_3\le b_f+2\eta$, $b_2\le3b_f-b_1+\eta$, and $b_f\ge(1-3\eta)/5$. The actual second price is at least $b_f-3\eta>0$. Eliminating its rate gives an actual first price at most $-2b_f+\eta<0$. The same lottery remains strictly positive in the constrained coordinates.

This failure is sharp for the number of constrained rows when free columns always have zero price in their own coordinates. With two constrained rows, if either constrained column's off-diagonal receipt is nonnegative, that column is by itself a constant admissible solution. Otherwise both constrained columns are componentwise nonpositive, each with one strictly negative entry. A feasible average must assign some mass to the free columns. Removing the two constrained columns and renormalizing leaves a nonnegative average using only free columns, hence a constant admissible solution. The cases of zero or one constrained row follow directly.

This example rules out extracting a complementary path solely from feasible prices and the presence of a free actor. No inference about all behavioral strategies follows. In a physical game one may reselect the safe play or implement other outcomes. The [generic protection argument](generic-protection-with-three-nonflat-owners.md) uses that freedom.
