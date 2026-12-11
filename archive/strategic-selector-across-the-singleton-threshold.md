# A selector who changes travel and moves the singleton matrix across its threshold

At each of two live states $A,B$ a different pair of four owners is designated. All four may quit anywhere. Each has a single safe and a single cash action. Add one strategic safe-only selector choosing $L,H$ at $B$ and with no choice at $A$. All-safe travel goes from $A$ to $B$, and from $B$ to $A$ with probability $q=1/4$ at $L$ or $3/4$ at $H$, staying at $B$ otherwise. Own home solo receipts are zero, sibling solo receipts are $-1$, home double receipts are zero for everyone other than the selector. To both absent owners, a home solo pays $a=9/4$ at $A$, or $b=1/16$ at $B$ under $L$ and $27/16$ under $H$. Off-home solo receipts and the receipts of outsiders joining any nonempty subset of a scheduled pair are nonpositive. Assign any bounded remaining rewards. In particular the original live flows may be arbitrary. Any exercise terminates play.

The selector receives $9/5$ on any scheduled exit at $A$. At $B$ its receipts for a home singleton or home double are $(0,-1)$ under $L$ and $(1,-7)$ under $H$. With selector probability $t$ of $H$, $b=(1+26t)/16$ and $q=(1+2t)/4$. The radius of the sibling-ordered singleton matrix is $2\sqrt{ab}$, since its off-diagonal two-by-two blocks are respectively all $a$ and all $b$. It crosses one at $t=7/234$. Hence neither uniform expansion nor uniform nonexpansion over the selector's products holds.

**Exact physical equilibrium.** Both owners exercise with odds $1/2$ at home (probability $1/3$), all four wait off home, and the selector uses $t=1/2$. The home value is zero for every owner. Off-home values are $1/2$ for $A$-owners at $B$ and one for $B$-owners at $A$. At $A$ a waiting $B$-owner earns $4a/9=1$. At $B$ a waiting $A$-owner earns $4b/9+(4/9)(1-q)/2=1/2$. After all-safe play at their own homes the respective values are $1/2$ and $q\cdot 1=1/2$. A home owner who waits receives $-(1/3)+(2/3)(1/2)=0$, exactly its home cash return. Actual off-home values strictly exceed the outside cash returns.

The selector's true values are $1,0$ at $A,B$. At $A$ the terminal contribution is $(5/9)(9/5)=1$. At $B$ the pure label $L$ pays $-1/9+(4/9)(1/4)=0$. The pure label $H$ pays $(4-7)/9+(4/9)(3/4)=0$. A comparison of immediate prizes alone would strictly select $L$: the $2/9$ immediate loss from $H$ is exactly offset by its increase in the probability of returning to $A$. Since each deviating player faces at least one other owner's probability $1/3$ at every surviving date, the Bellman inequalities give terminal optimality and a common $O(1/N)$ upper bound for original horizon-$N$ regret from both states.

**Stability.** Write $x,y$ for possibly different common home odds at $A,B$. When both selector labels are optimal its value difference $D=V(A)-V(B)$ can be calculated by using $L$ at $B$:
\[
 D=\frac{(1-(1+x)^{-2})[(9/5)(2y+y^2)+y^2]}
 {2y+y^2+(1-(1+x)^{-2})/4}.
\]
The two home ties after clearing denominators and the selector's $H-L$ tie are
\[
 x(q+2y+y^2)-2by=0,\quad y(1+x)^2-2aqx=0,\quad
 2y-6y^2+D/2=0.
\]
At the specified point $D_x=24/25,D_y=2/5$. The Jacobian in $(x,y,t)$ is
\[
 \begin{pmatrix}
 7/4&-1/4&-11/8\\
 -3/4&9/4&-9/8\\
 12/25&-19/5&0
 \end{pmatrix},\qquad \det=-489/50 .
\]
The full five-variable system permits four independent home odds. At the stated table and independent odds $x_1,x_2,y_1,y_2$, its two $A$-rows replace the first expression by $x_i(q+y_1+y_2+y_1y_2)-b(y_1+y_2)$, indexed by the sibling whose odds enter the tie. Its two $B$-rows are $y_i(1+x_1)(1+x_2)-aq(x_1+x_2)$. The selector's score is symmetric within each pair. On the two antisymmetric directions the derivative multiplies by $7/4$ and $9/4$, so the full determinant is $-30807/800$.

For a nearby primitive table compute a candidate home value for each owner from its pure cash receipt, then its other-state value from honest play until first return. Impose equality of its home wait receipt to its candidate cash receipt. Multiplying the rows by the positive smooth denominators used above leaves precisely these baseline equations. For the selector use its stationary values under $L$ and impose equality with $H$. All these functions are smooth near the displayed proper profile, and the five ties there imply the true joint Bellman comparisons. The implicit function theorem and the strict off-home margins therefore preserve a uniform equilibrium throughout a relative open neighborhood of actual asymmetric rewards and transition probabilities with the same action and termination structure. The numerical radius comparison refers to the original singleton form; the signs of the fixed-label strict expansion test at the two endpoints persist within the normalized family with a fixed own solo option. This is an exact test case where strategic label selection crosses the threshold. The calculation does not prove equilibrium for every such crossing.

**Checks.** A reviewer independently derived the three-variable and five-variable derivatives. A serial Python rational-arithmetic check of the displayed three-by-three determinant used a three-CPU-second cap, PID 59895, and returned $-489/50$. The equilibrium comparisons and perturbation argument are paper proofs. Reproduce the determinant by evaluating the standard three-term determinant of the displayed rational matrix.
