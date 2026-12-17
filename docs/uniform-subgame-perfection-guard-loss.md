# A uniform core hazard when the guard loses by joining

**Theorem.** In the five-player game below, suppose $0<N<b$ and $L\ge892800000$. This includes $b=1/100000$ and $L=10^9$. The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds with the guard always waiting, a periodic calendar at each tolerance and a common cutoff at every feasible history. At every live date the probability of a core quit is at least $1/248000$. A single, possibly nonperiodic, profile also gives exact terminal incentives and $O(1/n)$ regret for expected $n$-stage averages uniformly over histories.

This paper proof gives a quantitative selection for the [repaired four-player table](../archive/four-player-test.md#the-repaired-table-is-also-positive). A weighted sum of negative core quotes stays above a fixed threshold under selected backward Nash steps. It forces enough exit probability to deter the guard at every step. Compactness then supplies periods with arbitrarily small errors at the join.

## The game

There is one live state. Each player independently chooses Quit or Wait conditional on the public history. Unanimous Wait keeps play live, with stage rewards $(-1,-1,-1,-1,1)$. Any quit gives permanent absorption at the coalition's prize. The core consists of four cyclically ordered players with successor $i+1$ and opposite $i+2$. Player 5 is the guard.

- A sole core quitter earns zero if the guard waits and $N$ if the guard quits. Its opposite earns four and both neighbors earn $-1$.
- A core player waiting against at least two core quitters earns $3600$. When a core player joins a nonempty set of core rivals, add $10$ for its predecessor in that set and subtract $30$ for each other rival in the set, starting from its receipt for waiting. These receipts are independent of the guard's action.
- A waiting guard receives one on a core singleton and $-M$ on a core collision, where $M=3600$. A guard who joins any nonempty core set receives $-L$. A guard-only exit pays $(b,b,b,b,0)$.

In the [original benchmark](uniform-subgame-perfection-safe-degree.md#the-one-stage-relation), at a zero guard timeout one can mix toward the guard-only prize until the smallest current core quote is zero. Here a core player facing a sole guard hazard $f>0$ could quit for $fN>0$. The construction below uses only products with the guard waiting.

## 1. The invariant set

Pay $w$ to the core on unanimous Wait in a one-stage game with the guard waiting. Write $p_i$ for the core quit probabilities and put
$$
s=\prod_i(1-p_i),\qquad H=1-s,\qquad P_i=\prod_{j\ne i}(1-p_j),\qquad
S_i=10p_{i-1}-30p_{i+1}-30p_{i+2}.
$$
The gain from quitting over waiting is $S_i-P_iw_i$. Write $Y$ for the expected current core payoff including the timeout.

Use the negative part $x^-=\max(0,-x)$ and define
$$
\rho(x)=\min\{1,\max\{0,(5x-1)/4\}\},\qquad
\Phi(w)=\sum_{i=1}^4 \big(1+7\rho(w_{i+2})\big)w_i^- .
$$
Thus a negative quote has weight eight when its opposite earns at least one and weight one when its opposite earns at most $1/5$. The function $\rho$ is nondecreasing and $5/4$-Lipschitz. All terminating decimals below are exact.

Let $K_0$ consist of $w\in[-1,3600]^4$ with $\sum_i w_i\ge2$ and no opposite pair of strictly negative entries. Let
$$
K=\{w\in K_0:\Phi(w)\ge .002\}.
$$
Both sets are compact, and $(-1,1,1,1)\in K$. We prove that every $w\in K$ admits a one-stage core Nash product with $Y\in K$.

First take $w\in K_0$ with a negative entry and no zero entries. A core Nash product exists by the finite-game Nash theorem. Each player can wait for at least $-1$ and all receipts are at most $3600$. A core singleton pays the core a total of two, a pair pays at least $7200-52$, and with at least three quitters every receipt is at least $3600-90$. Thus $Y$ is in the required box with sum at least two.

There is no certain quitter. Facing one, its two rivals other than its successor have $P_i=0$ and $S_i\le-20$ and must wait. Its successor then strictly prefers Quit, leaving the original quitter with $S_i=-30$ and $P_i=0$. Thus every positive hazard is mixed, with $P_iw_i=S_i$. All Wait fails at the negative entry, and a single actor would need a zero timeout. A support consisting of two opposite actors would require opposite negative timeouts.

If all four act, let $m$ be the largest hazard. Its owner's opposite has $S_i\le-20m$ and $P_i\le1-m$, so $w_i\ge-1$ implies $m\le1/21$. With $T=\sum_i p_i$ this gives
$$
s\sum_i w_i=\sum_i(1-p_i)S_i
\le -50T+60\sum_{i<j}p_ip_j
\le -50T+30T^2<0,
$$
since each pair coefficient in $-\sum_i p_i S_i$ is at most $60$ and $T\le4/21$. This contradicts the sum bound. The remaining supports are adjacent pairs and triples. We verify for each that
$$
Y\in K_0,\qquad \Phi(Y)\ge\min\{.002,\Phi(w)\}. \tag{1}
$$

## 2. Adjacent pairs

Use cyclic order $D,A,B,C$ and suppose $A,B$ act with hazards $a,c$. Put $k=3597$. Mixing and the waiting receipts give
$$
\begin{aligned}
x=-w_A&=\frac{30c}{1-c}, & w_B&=\frac{10a}{1-a},\\
Y_A&=-31c, & Y_B&=9a,\\
Y_C&=4a-c+kac+s w_C, &Y_D&=-a+4c+kac+s w_D .
\end{aligned}
$$
Here $w_C\ge0$ since $w_A<0$. Also $s w_C\ge10c-30a$ by the waiting comparison. If $a\ge c/4$ then $4a-c\ge0$. Otherwise $Y_C\ge9c-26a>0$. Thus $Y_C\ge0$ in both cases and $Y_B>0$, so $Y\in K_0$.

If any $Y_i\le-.002$ then (1) holds. Otherwise $31c<.002$, hence $c<.000065$ and
$$
31c-x=c\,\frac{1-31c}{1-c}>.99c.
$$

If $w_D\ge0$, only $A$ contributes to $\Phi(w)$. With $t=\min(w_C,1)$ the waiting formula gives
$$
Y_C\ge 4a-c+(1-a)(1-c)t\ge t-2c.
$$
Consequently $\rho(Y_C)\ge\rho(w_C)-2.5c$. The change in $A$'s contribution is at least $31c-x-17.5c\cdot31c>0$.

If $y=-w_D>0$, the bound on $Y_D$ gives
$$
s y+(1-kc)a<.002+4c.
$$
Since $1-kc>.766$, this yields $a<.003$ and then $y<.003$ by $s=(1-a)(1-c)$. Thus $w_B,Y_B<.04$ and $Y_D\le4c$ by the same formula. The core sums give $w_C,Y_C>1$. At both ends $A$ has weight eight and $D$ has weight one. Since $1-s\le a+c$,
$$
Y_D^- -y\ge a(1-kc-y)-(4+y)c\ge-4.003c.
$$
The increase of at least $8\cdot .99c$ in $A$'s contribution proves (1).

## 3. Triples

In cyclic order $D,A,B,C$ suppose $D,A,B$ act with hazards $d,a,c$. Write $\ell=3602$. At indifference the actors' timeouts and immediate Quit receipts are
$$
\begin{aligned}
w_D&=\frac{-30(a+c)}{(1-a)(1-c)}, & Y_D&=-31a-26c+kac,\\
w_A&=\frac{10d-30c}{(1-d)(1-c)}, & Y_A&=9d-31c+\ell dc,\\
w_B&=\frac{10a-30d}{(1-a)(1-d)}, & Y_B&=9a-26d+kad .
\end{aligned}
$$
The first row gives $30(a+c)\le1$, then $31(a+c)\le1+ac\le1+1/3600$, so $a+c<.0324$. Since $w_D<0$ we have $w_B\ge0$, hence $a\ge3d$, $d<.0108$ and $Y_B\ge a/3>0$. The displayed bounds imply $w_A<.12$ and $w_B<.36$ using denominators at least $1-.0324-.0108$. Thus $w_C>1.5$ by the sum bound. Since $s\ge1-a-c-d>.9568$, waiting gives $Y_C\ge s w_C-(1-s)>1$. This proves $Y\in K_0$.

Again suppose every $Y_i>-.002$. We first show that the three hazards must be small. The first two current receipts give
$$
31a+26c-kac<.002,\qquad 31c-(9+\ell c)d<.002. \tag{2}
$$
If $c\ge .012$ then
$$
a\ge3d>\frac{3(31c-.002)}{9+\ell c}
\ge\frac{3\cdot .370}{9+\ell\cdot .012}>.02125,
$$
contradicting $a+c<.0324$. The fraction increases since the numerator of its derivative is $3(279+.002\ell)>0$. If $31/k<c<.012$ then
$$
a>\frac{26c-.002}{kc-31}\ge \frac{.310}{12.164}>.025,
$$
again contradictory since $31/k>.008$. Here the derivative has numerator $.002k-806<0$. Thus $c\le31/k$ and the first inequality in (2) gives $c<.002/26$. Now $31-kc>26$, so in fact
$$
a+c<.002/26<.000077,\qquad d\le a/3<.000026 .
$$

These bounds give $w_B,Y_B<.2$, so $D$ has weight one and $A$ has weight eight at both ends. We have $30/((1-a)(1-c))<30.003$ and $kc<.277$. Therefore
$$
Y_D^- -w_D^-\ge (31-kc-30.003)a+(26-30.003)c
\ge .71a-4.01c .
$$
If $w_A\ge0$ then $d\ge3c$ and $a\ge9c$, making the last expression positive. If $w_A<0$, put $P=(1-d)(1-c)>1-.000103$. Then
$$
Y_A^- -w_A^-
\ge (31-30/P)c+(10/P-9-\ell c)d
\ge .99c,
$$
because $30/P<30.01$ and $\ell c<1$. With weight eight this covers the possible loss at $D$, proving (1).

## 4. Selection and the guard's comparison

For any $w\in K$ take $w^{(n)}=(1-\eta_n)w+\eta_n\mathbf 1$ with $\eta_n\downarrow0$ sufficiently small that all negative entries stay negative. These inputs belong to $K_0$ and have no zero coordinates. Take Nash products as above and pass to a convergent subsequence in the product cube. The pure-action Nash inequalities and the expected receipts are continuous. Closedness of $K_0$ and (1) give a Nash product at $w$ with $Y\in K$. This limit argument includes a possible singleton at a boundary input.

Some $Y_i^-\ge .002/16$ since at most two coordinates are negative and each weight is at most eight. Immediate Quit gives zero against no core rival and at least $-31$ otherwise. The Nash comparison therefore gives
$$
-31H\le Y_i\le-.002/16,\qquad H\ge 1/248000.
$$
For any guard timeout in $[-M,1]$, waiting yields a current receipt in $[-M,1]$. Quitting yields $-LH\le-L/248000\le-M$. Thus every input in $K\times[-M,1]$ admits a five-player Nash product with output in that same compact set, the guard waiting and the stated hazard floor.

## 5. A common bound on survival against deviations

Iterate this selection backwards, starting for example at $(-1,1,1,1,0)$. Write $x^{j+1}$ for the output at timeout $x^j$ and index that product by $j+1$. Consecutive products read in decreasing index order form a chronological block whose quoted timeout at each interior date is exactly the following current quote.

Take any such block of length $m=2480000$. Let $h_i(t)$ be the probability that some rival of $i$ quits at date $t$, and put $r_i=\sum_{t=1}^m h_i(t)$. The guard has $r_5=\sum_t H_t\ge10$. For a core player $i$ we compare its successor's starting quote $u_{i+1}$ with the prize $-1$ from a sole quit by $i$.

Immediate Quit by the successor pays zero or nine if no other core player besides $i$ joins. It always pays at least $-31$, giving $u_{i+1}\ge-31h_i(1)$. Under honest play the probability of any rival of $i$ quitting before or together with $i$ in the block is at most $r_i$ by the union bound. The probability of survival is at most $\exp(-\sum_t H_t)\le e^{-10}$. Iterating the honest quote equalities gives the expected exit prize or ending timeout. Both are at most $3600$ for the successor, so
$$
-31r_i\le u_{i+1}\le -1+3601(r_i+e^{-10}).
$$
It follows that every player satisfies
$$
r_i\ge\tau=\frac{1-3601e^{-10}}{3632}>0.
$$
By conditional independence, any unilateral policy survives the block with probability at most $\prod_t(1-h_i(t))\le e^{-\tau}$.

## 6. Periodic calendars and a single limiting profile

For every $\lambda>0$ compactness gives multiples $j>i$ of $m$ with $\|x^j-x^i\|_\infty\le\lambda$. Repeat products $j,j-1,\ldots,i+1$ chronologically. The only discrepancy between a quoted timeout and the next current quote is the wrap of size at most $\lambda$. Every interval of $2m$ dates contains a full aligned block of $m$ consecutive exact steps. Hence from any phase, honest play and every unilateral continuation survive $q$ such intervals with probability at most $e^{-q\tau}$.

Use terminal evaluation, paying the prize on absorption and the live flow on perpetual play. The one-stage Nash inequalities bound each deviating action's expected exit prize or surviving timeout by the current quote, conditionally at each live history. Equality holds under honest play. Replace the timeout on survival by the next current quote, charging at most $\lambda$ at each wrap. There are at most two wraps in $2m$ dates. Iteration cancels the intermediate quotes, and the bounded final quote times survival tends to zero. The deviating terminal payoff is at most the starting quote plus
$$
E_\lambda=\frac{2\lambda}{1-e^{-\tau}},
$$
and the honest terminal payoff is within $E_\lambda$ of that quote. Thus terminal regret is at most $2E_\lambda$ at every phase.

Take $\lambda\downarrow0$ and extract a diagonal subsequence of the periodic products and current quotes converging at every date. The limit has the guard waiting, the same hazard floor and exact one-stage Nash comparisons at the next current quote, by continuity. The survival bound passes to the limit since on each interval of $2m$ dates the product of the rival survival probabilities is a continuous function of finitely many products. The same telescoping with zero join error gives exact terminal incentives and honest payoffs equal to the quotes at every live history.

The expected live duration under every unilateral continuation is bounded by $2m/(1-e^{-\tau})$ for both the periods and the limit. With $B$ bounding absolute rewards, replacing terminal evaluation by the expected $n$-stage average therefore costs at most
$$
\frac{2B}{n}\left(\frac{2m}{1-e^{-\tau}}+1\right)
$$
on each side of the regret comparison. This applies to every extension of a deviation chosen for that horizon. Every feasible live history consists of unanimous waits, so its length determines the prescription even after zero-probability survival. Absorbing histories give constant continuation payoffs.

Fix the root vector to be the limiting initial quote at the live state and the permanent prizes at absorbing states. The single limiting profile gives the claimed uniform rate. For a periodic implementation at tolerance $\varepsilon>0$, choose a period on the subsequence with $E_\lambda$ and the initial quote discrepancy from the limit each below $\varepsilon/5$. Choose a common cutoff making the average correction below $\varepsilon/5$. This gives the root approximation and the unrestricted incentive inequalities at every feasible history. $\square$
