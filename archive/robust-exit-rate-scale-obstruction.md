# Actual composite absorption can coexist with a persistent price error

This note tests the ratios and the physical Bellman floor in [the selector definition](robust-ratio-hazard-alternative.md). It extends the [four-player table](asymmetric-robust-quitting-obstruction.md). The auxiliary rates may vary by player, by candidate product, and from one public history to the next.

## Physical game

There are four original players, grouped into partner pairs 12 and 34. Let $A$ have zero diagonal, partner entries 4, and all remaining entries $-1$. Every original player chooses wait or quit. Two further players choose wait or mark. If the nonempty set $S$ of original players quits, absorption is certain. Original $i$'s receipt is zero when $i\in S$ and $\sum_{j\in S}A_{ij}$ otherwise. If all originals wait and both marks occur, absorption is certain with receipt $-1$ to each original. All remaining cells are safe. Both marking players have zero reward throughout. Original players receive current flow $-1$ at safe cells and zero at absorbing cells.

Every physical minmax is zero. For an original player, quitting immediately guarantees limiting payoff zero, and independently waiting rivals cap all payoffs at zero. At the all-wait product the four single quits and the pair of marks are all minimal exits. This game admits a pure physical equilibrium. Nonpartners 1 and 3 quit with certainty and everyone else waits. Either quitter would lose by waiting, and either waiting original receives 3 and would lose by quitting.

## Explicit branch for arbitrarily separated rates

Let $t_i>0$ be player $i$'s single-opponent override rate, $T=\max_{1\le i\le4}t_i$. Set $\alpha=\beta$ with $\max_i t_i^2\ll\alpha\ll\min_i t_i$. Both mark probabilities will be $\sqrt T$, so their joint absorption probability conditional on all originals waiting is $q=T$. For original quit probabilities $p=(p_i)$ write $P_i=\prod_{k\ne i}(1-p_k)$ and $P_{ij}=\prod_{k\notin\{i,j\}}(1-p_k)$, using only original indices. The unconditioned terminal contribution from pure waiting by $i$ equals

$$F_i=(Ap)_i-qP_i.$$

Forcing a nonpartner $j$ to quit changes this score by $-(1-p_j)(1-qP_{ij})$. Let $D_i$ be the maximum of $(1-p_j)(1-qP_{ij})$ over the two nonpartners. For $p\in[0,T]^4$ and small $T$, one has $1/2\le D_i\le1$. The matrix $A^{-1}$ has diagonal entries $1/24$, partner entries $7/24$ and other entries $1/12$. Its row sums are $1/2$. Hence the map

$$p\longmapsto A^{-1}\big((qP_i+t_iD_i)_{i=1}^4\big)$$

is continuous and maps $[0,T]^4$ into itself. A Brouwer fixed point satisfies $T/4\le p_i\le T$ for all $i$, by $qP_i\ge T/2$. It satisfies $F_i=t_iD_i$.

At price zero, the quit row has zero score in all columns: the artificial contribution uses $m_i=0$, and quit-cell current flows vanish. All override tests in the wait row have nonnegative score. Indeed, the most harmful nonpartner quit replacement exactly subtracts $t_iD_i$. A partner forced to wait can cost at most $t_i(4+q)p_j$, forcing a partner to quit or a nonpartner to wait improves, and forcing a donor to mark can cost at most $t_i\sqrt T$. The base with the live flow has score $F_i-\alpha P_i(1-q)>0$ for small rates. The harmful nonpartner column makes both quit and wait score zero. Every own mixture is therefore a maximizing response, with exact ratio value zero. The two donors are indifferent at zero. This is an exact robust product.

The physical hazard satisfies $T\le h=1-(1-T)\prod_i(1-p_i)\le5T$. Each original single quit has an absorption share bounded away from zero and the mark pair has share at least $1/10$ for small $T$. For an original with maximal $t_i$, $F_i\ge T/2$. Let $h_{-i}=1-(1-T)P_i$. Honest stationary terminal payoff is $(1-p_i)F_i/h$. Waiting forever gives $F_i/h_{-i}$. Its gain is $F_i p_i/(h h_{-i})\ge1/200$.

The construction survives continuous feedback in the rates, including feedback through $h$, when the resulting $t_i$ are uniformly positive and small and $\alpha/\min_i t_i\to0$ uniformly. In the Brouwer map, use a uniform upper bound $\bar T$ for the four original rates. On $[0,\bar T]^4\times[0,\sqrt{\bar T}]^2$, compute $T$ at the input candidate product, use $q=T$ in the preceding original-coordinate formulas, and output both donor coordinates as $\sqrt T$. At a fixed point $p_i\le T$ follows from the row-sum bound. This constructs a bad fixed point even for such feedback. The result makes no assertion about other fixed points.

## Why changing rates after a public survival cannot cancel these errors

At each public surviving history $H$, prescribe any product just constructed, with rates selected from that history. All rates are positive and uniformly small. Let $p_i(H),T(H),F_i(H),h(H)$ be its data. Conditional on survival, a primary actor always waited, while zero or one of the donors may have marked. Let $\mu(H)$ be the honest probability of reaching $H$. An original $i$ who always waits reaches that history with probability $\mu(H)L_i(H)$, where

$$ L_i(H)=\prod_{H'\prec H}(1-p_i(H'))^{-1}. $$

This follows by multiplying the cylinder probabilities, because all other conditional marginals at a given history are shared. Sums below run over surviving histories of all finite lengths. Write $d$ for the honest probability of perpetual survival. Bounded convergence gives honest limiting Cesàro reward $\sum_H\mu(H)(1-p_i(H))F_i(H)-d$. Quit for certain at date $K$ after waiting up to that date. The limit of these deviations' limiting Cesàro rewards as $K\to\infty$ equals $\sum_H\mu(H)L_i(H)F_i(H)$. At each finite $K$ the contribution after the forced quit is zero. The expected one-step terms of the displayed series are nonnegative, their absolute sum is bounded by the maximum physical receipt, and the value is the increasing limit of its partial sums.

The supremum limiting gain for $i$ therefore exceeds or equals

$$d+\sum_H\mu(H)[L_i(H)-(1-p_i(H))]F_i(H).$$

If $d\ge1/4$, every original has gain at least $1/4$ in supremum. Otherwise let $C=5$, $a=1/(8C)$ and assume $C(a+\sup_H T(H))\le1/4$. Call $H$ late if $\sum_{H'\prec H}T(H')\ge a$. On any realized path the sum of $T$ across early surviving prefixes is at most $a+\sup T$. Consequently the honest absorption probability on early prefixes is at most $1/4$, using $h(H)\le CT(H)$. Honest absorption probability on late prefixes is at least $1/2$, so $\sum_{H\text{ late}}\mu(H)T(H)\ge1/(2C)$. There $L_i(H)\ge\exp(a/4)$ for every original because $p_i(H')\ge T(H')/4$. Also $\sum_iF_i(H)\ge T(H)/2$. Summing the four gains yields at least $(\exp(a/4)-1)/(4C)$, uniformly over all such history-dependent prescriptions. Some original can select a finite $K$ giving at least half its corresponding positive lower bound, and that single deviation realizes a positive gap for all sufficiently large evaluation horizons. Thus even switching arbitrarily among these particular bad products after publicly observed outcomes cannot establish the desired uniform approximation.

## A limitation of choosing a single guardian at all safe products

Fix a player $j$ and a rival product $x_{-j}$ such that every own pure action yields zero hazard. For each rival-action override $(k,a)$ and own action $b$ let $d_b(k,a)$ be unconditional terminal reward minus $m_j$ times hazard at $(b,a,x_{-j,-k})$. Given any lottery $\lambda$ over these overrides, independently tremble each rival's marginal by $u$ times the lottery mass on that rival, using its conditional replacement mixture. The base score is zero for every $b$. For every perturbed opponent product the physical Bellman floor at discount odds tending to zero gives a pure $b$ with nonnegative price-$m_j$ terminal score. Expanding the products yields $\max_b\sum_{k,a}\lambda(k,a)d_b(k,a)\ge0$ after division by $u$ and taking $u\downarrow0$. Finite minimax supplies a common own mixture $x_j^*$ with nonnegative score against every singleton override. The new product $(x_j^*,x_{-j})$ remains safe. Thus the two global assumptions that player $j$ cannot cause absorption alone at any safe product, and that some rival singleton pays $j$ strictly below $m_j$ at every safe product, cannot both hold if a safe product exists.

## What a component index can see in this example

For fixed donor marginals and fixed exogenous rates, the local equilibrium residual in the original four coordinates is $Ap-(qP_i+t_iD_i)_i$. A positive coordinate indicates a strict preference to lower one's quit probability. Its correction to $Ap$ is $O(T)$-Lipschitz. Thus the root is locally isolated in these coordinates with positive degree, since $A$ has eigenvalues $2,6,-4,-4$. A constant best-response choice for the two indifferent donors retains this positive-degree root. The full donor correspondence has a continuum of equilibria.

Indeed at equal rates $t$, vary the common donor mark probability $r$ from $\sqrt t$ to $1$. Write $q=r^2$, and use common original quit probability $p$. All robust indifferences reduce to

$$2p-q(1-p)^3=\max\{t(1-p)[1-q(1-p)^2],\;tp[4+q(1-p)^2],\;t(1-p)^3r(1-r),\;\alpha(1-p)^3(1-q)\}.$$

The terms on the right are the losses from a nonpartner quitting test, a partner waiting test, a donor marking test, and the added true flow. The left side has derivative at least 2. The right side has Lipschitz constant $O(t+\alpha)$ uniformly in $r$. The endpoint signs at $p=0,1$ imply a unique interior solution, continuous in $r$. The connected family therefore reaches $r=1$ and honest hazard one. There the limiting equation $2p=(1-p)^3$ makes every original indifferent in the physical game, and the donors are indifferent throughout. The full component contains both the bad choices and a valid physical solution. An [eight-player variant](positive-index-composite-exit-obstruction.md) removes this donor indifference and gives a single isolated positive-index bad solution for equal rates.

This is a paper argument. It uses the independent physical Bellman floor from [the selector definition](robust-ratio-hazard-alternative.md). Independent review reconstructed the rates, adaptive occupations, degree and guardian minimax. No solver, build or Lean process was started. To challenge further, select an alternative branch, or allow the continuation payoffs to change after histories and verify incentives in the physical game.
