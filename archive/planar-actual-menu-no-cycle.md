# A planar tested product whose actual exit menu has no stationary mixture or boundary cycle

The [segment existence proof](segment-terminal-ir-uniform.md) uses its scalar order to find a physical unilateral exit affordable to all players. On a plane even an exact tested product with a strictly interior individually rational mean may have no stationary mixture or directed cycle among its actual minimal exits. The following finite game gives this obstruction with a positive weight on a genuine two-person exit, a square individually rational absorbing polygon, and no safe square of actions.

## Physical game

Four principals $L,R,B,T$ value a label $(x,y)$ by $\ell_i(x,y)=x,-x,y,-y$, respectively. Their proposed floors are $m=(0,-1,0,-1)$ in this order. They each have three actions: wait, main quit, and an extra quit. Two donors $X,Y$ are always paid zero. $X$ can wait or mark with any sign label in $\{-1,1\}^4$; $Y$ can wait or mark. If any principal quits, absorption is certain and the donors' marks affect only the specified coordinates of extra solo payoffs. The four main solo rewards, in principal order, are

$$R_L=(0,5/4),\quad R_R=(1,5/4),\quad R_B=(5/4,0),\quad R_T=(5/4,1).$$

Write $c=1/16$ and $F=(3,1/2)$. Set

$$D_i=\sum_{j=L,R,B,T}(\ell_i(R_j)-m_i)+c(\ell_i(F)-m_i).$$

These constants are $(7/2+3c,\,1/2-2c,\,7/2+c/2,\,1/2+c/2)$. Choose $e=1/20$. Write $s_i$ for the $i$th coordinate of $X$'s mark label or zero when $X$ waits. The extra solos of $B,L,T,R$, respectively, pay

$$(-D_L+s_L,-e),\quad(-e,-D_B+s_B),\quad
  (1+D_R+s_R,1+e),\quad(1+e,1+D_T+s_T).$$

Each extra has own payoff $m_i-e$, independent of the donor's label. Whenever two or more principals quit give $(1/2,1/2)$, with four exceptions: when exactly two principals quit, both by their extra actions, assign four distinct such pairs the four corners of $[0,1]^2$ (and the remaining two pairs the midpoint). If no principal quits, both donors marking causes certain absorption at $F$, and all other cells stay live. Principals receive $m_i-1$ as current flow everywhere in the live state.

The physical minmax values equal $m$. An immediate main quit guarantees each principal its floor because every multi-quit receipt is inside the square. All waiting rivals cap it at its floor. The donors' floors are zero. The true individually rational absorbing polygon is exactly $P=[0,1]^2$: the floors impose those inequalities and the four corners are true absorbing labels. The four principals' true one-step deviation caps at the all-wait product also equal their floors. That product has four main singleton exits, four extra singletons, and a two-donor composite exit. All its two-donor sign variants lead to $F$. There is no two-player safe square: all safe pure cells have every principal waiting, and $Y$ can change safely between wait and mark only when $X$ takes its unique wait. The original physical game admits an exact pure equilibrium with all four principals taking their main quits and the donors waiting. Every unilateral change leaves three other main quitters, hence all terminal receipts unchanged; current payoffs are constant as well.

## Calibration of the actual ratio fixed points

Use the [robust ratio matrices](robust-ratio-hazard-alternative.md) for all four moving principals, with common rival override probability $t$ and $\alpha=\beta=t^{3/2}$. In the binding-player tests the donors are indifferent because their rewards vanish everywhere. Prescribe for every principal main quit with probability $t$, otherwise wait. Both donors mark with probability $\sqrt{ct}$, independently. The distribution of $X$'s sign given its mark will be chosen to make four scalar mean adjustments $v_i=\mathbb E s_i$. Every vector in $[-\sqrt{ct},\sqrt{ct}]^4$ is possible by a joint distribution on the sixteen actions. Coordinates can, for example, be conditionally independent. The physical game itself is fixed for all $t$.

For each $i$, call its distinguished column the $t$-test replacing the indicated rival action by the particular extra whose label depends on $s_i$. In that column the unit-hazard own main row has ratio

$$W_i=\frac{m_i(1-t)^4+\ell_i(1/2,1/2)[1-(1-t)^4]+\beta m_i}{1+\beta}=m_i+O(t).$$

Indeed the other three principals all wait with probability $(1-t)^4$: the targeted rival must avoid the forced replacement and wait in its ordinary draw. The other two are unchanged. Any remaining rival departure accompanying the own main quit pays the midpoint. This pure-row ratio is independent of the signed adjustments.

At $v=0$, the incumbent-price score of pure waiting in the ordinary base column is $tD_i+O(t^2)$. The three possible other main quits have their listed solo mark to first order, and the two-donor exit contributes $ct(\ell_i(F)-m_i)+O(t^2)$. One may include the missing own main in the first-order sum since its centered reward is zero. $W_i-m_i=O(t)$ times a waiting hazard $O(t)$ costs $O(t^2)$, and the regulator contributes $O(\beta t)$. The distinguished column is the convex mixture of the ordinary rivals with weight $1-t$ and the forced extra solo test with weight $t$. Forced replacement has conditional centered score $-D_i+O(t)$, so the resulting wait-row score is $O(t^2)$. Its dependence on $v_i$ has exact coefficient $\pm t(1-t)^2$: if the distinguished extra is forced and the two other rival principals wait, its target coordinate carries the signed mark, regardless of $Y$. All its other cells have constant labels. It involves no other $v_j$. Hence there is an exact $v_i(t)=O(t)$ making the wait row zero in the distinguished column. These four values fit inside the attainable donor-mean cube for sufficiently small $t$.

Every other column evaluated on the selected own mixture has strictly positive centered score there. To check this, its base score is $tD_i+O(t^2)$ also on the selected mixture, because the base main row differs from its distinguished main-row score by $O(t)$ and has prescribed probability $t$. A rival principal's forced replacement changes the mixture score to first order by $t$ times its conditional solo score at the all-wait limit. Among the rival moves only the distinguished one has score $-D_i$. For $L,B$ no main receipt is negative; for $R,T$ the most costly main receipt is $-1/4$ centered. The other relevant centered extra receipts are either favorable or have magnitude of loss at most $e$. Since $\min_i D_i=3/8$, the desired strict gap follows. An override to a pure wait is negligible to first order. Forcing either donor to mark can cause the physical composite only if its mate marks, at probability $O(\sqrt t)$, and signs do not affect ordinary main solos. Its effect on the incumbent mixed-row score is $O(t\sqrt t)$. The additional flow column costs only $O(\alpha)$. Finally, in the distinguished column the remaining own extra row has score $-e+o(1)<0$. Both supported rows have zero score there. This establishes an exact primal response and a matching dual column at price $W_i$ for each principal, hence a joint robust equilibrium.

The original public-state hazard satisfies $h/t\to4+c$. The limiting positive-absorption-weight marks are the four listed main solos with weights $1/(4+c)$ each, and the genuine two-donor exit at $F$ with weight $c/(4+c)$. Their physical mean is

$$\frac{1}{4+c}(7/2+3c,\,7/2+c/2)\in\operatorname{int}P.$$

Each retained singleton pays its owner exactly its limiting price $m_i$. The untested extra solo marks at the limiting base cost their owner $e$ relative to its physical floor. They cannot supply an indifferent singleton at any feasible price. This example therefore also covers searching the entire actual pure unilateral menu at this base.

## Separation of all admissible directions

Let $z\in P$ be a continuation price. A main solo of $i$ is indifferent for its owner exactly when $\ell_i(z)=m_i$; its admissible price lies on its corresponding facet. Consider the linear functional $l(x,y)=x+y$. At every feasible point of its own facet,

$$l(R_i)-l(z)\ge1/4.$$

The free composite also satisfies $l(F)-l(z)\ge3/2$ everywhere on $P$. Thus every conic or convex combination of admissible actual exit directions $R_i-z$ and $F-z$ having positive total weight strictly increases $l$. There is no stationary balance, and backward continuation along positive hazard cannot form a directed cycle. More quantitatively, for each exact backward step replacing continuation $z$ by $(1-p)z+pR$ with such a mark, the gain in $l$ is at least $p/4$. All square-valued paths have $l$-range at most 2, so their cumulative sum of these hazard increments is at most 8. Infinitesimal log-hazard paths have total clock length at most 8 and survival at least $e^{-8}$. For a calendar of discrete steps with maximal physical hazard $\eta<1$, $-\log(1-p)\le p/(1-\eta)$ gives survival at least $\exp[-8/(1-\eta)]$. These estimates concern the rare exit menus used by the local reduction; an arbitrarily large simultaneous physical atom, live payoff, or changing underlying safe product requires a separate comparison.

The separating direction persists for small approximate indifferent marks and prices by compactness and the strict margins. In this particular game it also persists at **every safe product**. Every such product prescribes waiting surely to all principals, and at least one donor must wait surely. At any of these products each main solo has the same award, each extra solo still pays its own owner exactly $m_i-e$, and every donor-only minimal exit, whether unary or composite there, pays $F$. The square still bounds all feasible continuation prices. Switching among safe bases while using only these rare physical exits preserves the signed inequality. The auxiliary fixed points themselves were constructed only along the displayed branch.

This shows why an actual marked mean above the tested prices does not by itself yield a fixed-price mixture or closed boundary path in dimension two. A general existence argument must allow the physical game outside these rare minimal exits, as the pure equilibrium here illustrates. An independent reader reconstructed the exact ratio corrections, opposite-coordinate inequalities, and quantitative obstruction. Paper only; no numerical search or Lean build was run.
