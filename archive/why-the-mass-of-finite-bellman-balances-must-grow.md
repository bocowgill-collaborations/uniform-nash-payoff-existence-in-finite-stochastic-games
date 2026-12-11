# A uniform equilibrium whose finite Bellman balances require growing mass

Consider two players who independently choose quit or wait at a single public live state. Both receive minus one while it remains live. A single quit leads to a permanent zero reward for both. A joint quit leads to a permanent unit reward for both. Denote the two absorbing states by $a_0,a_1$. Take the specified live-state payoff $v=(0,0)$ and a price box $[-M,M]^2$ with $M>1$.

**Equilibrium and regional leaves.** Each player's live upper minmax is zero. Quitting guarantees at least zero and facing perpetual waiting caps the payoff at zero. The absorbing-state floors are the respective permanent prizes. The live state has no diagonal good leaf in the finite-tree criterion. A closed communicating set containing the live state can contain neither absorbing state, since neither absorber can move back to live. The only product staying live with probability one is unanimous waiting. It earns $(-1,-1)$ and has unilateral successor-floor caps at least zero. Taking the closure of its attainable regional pairs preserves this strict gap.

If each player quits with probability $p\in(0,1)$ at each surviving date, the honest probability of eventual joint quitting is $p/(2-p)$. Under an arbitrary unilateral behavioral deviation, conditioning on the first date the deviator quits before prior absorption gives a total joint-quit probability at most $p$. At every date the faithful rival supplies hazard at least $p$ of absorption, whatever the deviator does. Thus the expected time to absorption is at most $1/p$, uniformly in the deviation. Current $N$-stage average and terminal payoffs differ by at most $2/(pN)$, allowing either convention for the decision date. Choosing a single small $p$ for a requested tolerance gives the specified uniform Nash payoff at all sufficiently large horizons.

**The mass bound.** Give nonnegative finite weights to internal physical Bellman modes and to legal terminal leaves. Each internal mode has parent $(s,w)$, feasible physical product and honest random successor $(t,Z)$, and running cost $l=\sum_i(w_i-EZ_i)$. Each coordinate of the displayed drift is nonnegative by the unilateral constraints. The balance of a feature $f$ says

$$
 f(s_0,w_0)=\int_{\rm int}[f(s,w)-Ef(t,Z)]+\int_{\rm leaf} f(s,w).
$$

Integrals here are sums against the given weights. Take $s_0$ live. Let total charge plus $\|w_0\|_\infty$ be at most $\eta<1/2$ and write $T$ for the total internal weight. Suppose exact feature balance holds for constants, the live state indicator, $S(w)=w_1+w_2$, its product with the live state indicator, and $\|w\|_2^2$. These are all linear combinations of the state-tagged cell polynomial features at any degree at least two, with no continuity requirement on the cell indicators. Then

$$
 \frac{(1-\eta)^2}{T}\ \le\ 2\eta+\sqrt{8MT\eta}. \tag{1}
$$

To prove this, all prices are nonnegative by the physical floors. Constant balance makes total leaf weight one. Every live leaf is a timeout with cost at least one. Absorbers cannot return to live, so live-state indicator balance yields $\int_{\rm int,live} h\ge1-\eta$, where $h$ is the physical chance of leaving live at that mode. In particular $T>0$. Linear balance gives $\int_{\rm leaf}S(w)\le S(w_0)\le2\eta$. Quadratic balance gives the energy estimate

$$
 E_*:=\int_{\rm int}E\|Z-w\|_2^2
 =\int_{\rm leaf}\|w\|_2^2-\|w_0\|_2^2
   +2\int_{\rm int}w\cdot(w-EZ)\ \le\ 4M\eta.
$$

Indeed $\|w\|_2^2\le MS(w)$ and $w\cdot(w-EZ)\le Ml$ because the drift is coordinatewise nonnegative and $0\le w_i\le M$.

At each live mode, an own deviation to quit sends the game to $a_1$ whenever the rival quits, whose probability is the rival's marginal quit probability. Its child ceiling is at least one there and at least zero otherwise. Hence $w_i\ge p_{-i}$, and $S(w)\ge p_1+p_2\ge h$. Apply balance to $S(w)$ restricted to the live state. Dropping its nonnegative live leaf term and estimating $|S(Z)-S(w)|\le\sqrt2\|Z-w\|_2$ on surviving edges yields

$$
 \int_{\rm int,live}hS(w)\le S(w_0)+\sqrt{2T E_*}.
$$

Cauchy–Schwarz gives $(1-\eta)^2/T\le\int_{\rm int,live}h^2\le\int_{\rm int,live}hS(w)$, proving (1). Multiplying by $T$, at least one of $2\eta T$ and $\sqrt{8M\eta}\,T^{3/2}$ is at least $1/8$. In particular $T\ge c_M\eta^{-1/3}$ for a positive constant depending only on the price box. The argument applies to every finite positive measure for which these balances hold.

**Sharp rate for the grid hierarchy.** Take $\eta=1/d$ and the actual nested factorial grids on a rational price box. For all sufficiently large $d$, there exists a positive level-$d$ knot $t$ in $[4\eta,5\eta]$, by the $O(1/d!)$ mesh. For example on $[-2,2]$ with uniform mesh $4/d!$ one may take $t=4/d$ for $d\ge2$. The level-$d$ span contains

$$
 f_i(s,w)=\mathbf1_{\{s=\mathrm{live}\}}\min(w_i,t).
$$

Every internal row has nonnegative $f_i$-balance. At a live row this follows from $w_i\ge EZ_i$, monotonicity and concavity of $z\mapsto\min(z,t)$, and nonnegativity of the quantities discarded on absorption. At an absorbing row the balance is zero. At a live row with $w_i\ge t$ its balance is at least $th$ because surviving children's clipped prices are at most $t$. Leaf values are nonnegative. The root clipped price is at most $\eta$ and consequently

$$
 \int_{\rm int,live,\ w_i\ge t}h\le \eta/t .
$$

The remaining live rows with both coordinates below $t$ have $h\le S(w)<2t$. Thus $1-\eta\le \int_{\rm int,live}h\le2\eta/t+2tT$. For $\eta\le1/4$ this gives $T\ge1/(40\eta)$, so the required growth on the actual hierarchy is at least linear in $d$.

**Explicit upper construction.** Start a tree at ceiling $(p,p)$. At each live node run the independent $(p,p)$ product with ceiling $(p,p)$ on its surviving child and attach a permanent-payoff good leaf at either absorbing outcome. Truncate at depth $L$ by lowering the surviving live ceiling there to $(0,0)$ and declaring timeout. At any internal date an own quit gives comparison payoff $p$ and an own wait gives at most $(1-p)p$, so the rows are feasible even at the last step. The expected total charge telescopes to at most $(1-p)^{2L}+2p$. Including the target penalty gives at most $(1-p)^{2L}+3p$. Its total internal weight is at most $1/(2p-p^2)$. Taking $p=\eta/4$ and $L=\lceil\log(4/\eta)/(2p)\rceil$ gives cost including target penalty at most $\eta$ and total internal weight at most $4/\eta$. This actual tree balances all features simultaneously at its chosen tolerance. Hence the required mass on the grid hierarchy is $\Theta(d)$.

**Scope.** Equality at zero tolerance is impossible with finite total weight, and even the first two global price moments preclude a uniform bound on weights as the target tolerance vanishes. The clipped features available on the grid give the sharp rate. This example permits a finite bound for every fixed positive tolerance. It does not exclude a bound depending on the game and the requested tolerance, or the existence of a free-target equilibrium. Taking $v=(1,1)$ makes immediate joint quitting a separate exact equilibrium. This is a paper proof. No solver or Lean build was run.

[Finite-tree definitions](full-game-ceiling-certificates.md) · [Spline certificate theorem](piecewise-full-game-certificates.md)
