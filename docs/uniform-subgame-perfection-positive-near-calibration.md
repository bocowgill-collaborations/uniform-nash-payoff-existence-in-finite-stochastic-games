# No return with small nonnegative fifth exit receipts

Consider the [positive fifth-only receipt game](uniform-subgame-perfection-positive-reset.md) at $b=1/100000$ and $M=3600$. Write $H_t$ for the probability that at least one core player quits, $X_t$ for the probability of a core collision, and $Z_t=H_t-3601X_t$ for the fifth player's expected receipt from core exits at phase $t$. Put $\kappa=1/3601$, $\lambda=3/100$, and $\ell=3602$.

**Theorem.** No exact forward limit of vanishing-regret periodic calendars can start at a phase with three positive core hazards and satisfy
$$
0\le Z_t\le \lambda H_t
$$
at every subsequent date, including the initial phase. Moreover, for every $\alpha>0$ there are $J\in\mathbb N$ and $\delta,\varepsilon_0>0$ with the following property. A periodic calendar with terminal regret at most $\varepsilon_0$ at every phase and third largest core hazard at least $\alpha$ at a phase $t$ has a phase $s\in[t,t+J]$ with $Z_s<-\delta$ or $Z_s>\lambda H_s+\delta$. In particular a departure of this size from the indicated interval is necessary independently of the period, by the [third-hazard theorem](uniform-subgame-perfection-triple-hazards.md).

## Positive absorption and the fifth player's action

Let $U_i$ denote a current quote and $U_i^+$ its successor. Write $C=1-H$, $f$ for the fifth hazard, and $P_i$ for the probability that every other core player waits. At an active core coordinate the [local equations](uniform-subgame-perfection-negative-pairs.md#local-equations) give $U_i=Q_i$ and
$$
P_i(fb+(1-f)U_i^+)=S_i,
$$
where $Q_i$ is immediate Quit and $S_i$ is the linear joining adjustment. The quote of any core player is at least $-1$. The aggregate core quote is initially known to be at least $4b$, since all the original periodic calendars absorb and every terminal outcome gives at least $4b$ to the core in aggregate. The core hazards are strictly below one and there are at most three active core players. The [opposite-negative theorem](uniform-subgame-perfection-triple-transitions.md#opposite-negative-quotes-cannot-persist-in-the-limit) implies that every active pair is adjacent.

At a nonempty phase the conditional collision share $\chi=X/H$ obeys
$$
(1-\lambda)\kappa\le\chi\le\kappa.
$$
Thus a nonempty phase has at least two active core players. At an adjacent pair its first actor has a strictly negative next quote, since its joining adjustment is negative. At a triple the same holds for its first actor. A negative quote at the next date rules out empty core support there, since immediate Quit would give zero. Induction from the initial triple gives nonempty support at every date.

In fact $P_i\le1-\chi$ for every core player $i$. To see this, remove player $i$ and write $h=1-P_i$ and $w$ for the remaining exit and collision probabilities. The probability of exactly one quit among these rivals is $(1-h)$ times the sum of their odds, which is at least $(1-h)h$. Hence $w\le h^2$. If $p$ is the hazard of $i$, reintroducing $i$ gives $X=ph+(1-p)w$ and $H=p+(1-p)h$, so $X/H\le h$. This argument also gives $X\le H^2$ by applying the exactly-one bound to the whole core. In particular both core survival and every rival survival factor are at most $1-(1-\lambda)\kappa$. Iterating the exact honest recursion makes the bounded quote remaining after $n$ dates vanish as $n\to\infty$.

The fifth quote is nonnegative and its one-stage optimality gives $f U_5^+=0$. Thus
$$
U_5=Z+C U_5^+.
$$
If $U_5$ were zero at some date, $Z\ge0$ and $C>0$ would give $Z=0$ and $U_5^+=0$. The entire tail would then be calibrated at $Z=0$ with nonempty core support, contrary to the [calibrated forward exclusion](uniform-subgame-perfection-calibrated-return.md). Consequently the fifth quote is positive at every date and $f=0$ everywhere. The core now exits almost surely without fifth-only outcomes. Each core exit pays at least two in aggregate, so $\sum_{i\le4}U_i\ge2$ at every date.

## A fixed spectator between triples

At a triple write $L,J,R$ for the actors in cyclic order, $W$ for the spectator, and $x,y,w$ for the hazards of $L,J,R$. Write $k=3597$. The immediate Quit values are
$$
Q_L=-31y-26w+kyw,\qquad
Q_J=9x-31w+\ell xw,\qquad
Q_R=9y-26x+kxy .
$$
The collision share is nondecreasing when a hazard is added. Indeed, the derivative of $[ph+(1-p)w_0]/[p+(1-p)h]$ in $p$ has the sign of $h^2-w_0$, which is nonnegative by the preceding exactly-one bound. Applying $\chi\le\kappa$ to each pair of hazards $u,v$ gives $\ell uv\le u+v$. Consequently
$$
Q_L\le-30y-25w,\qquad Q_J\le10x-30w,\qquad Q_R\le10y-25x .
$$
The next first-actor quote is negative. Its opposite partner $R$ cannot be negative next, so $10y-30x\ge0$ and $y\ge3x$. In particular $Q_R=9y-26x+kxy>0$. The largest hazard at a triple is at most $1/21$ by the [active comparisons](uniform-subgame-perfection-triple-transitions.md#opposite-negative-quotes-cannot-persist-in-the-limit).

The three active quotes sum to at most $-15x-20y-55w$. The spectator's raw waiting receipt on core exits is $5y(1-x)(1-w)-Z\le5y$. Hence
$$
C U_W^+\ge2+15x+15y+55w
\qquad\text{and}\qquad
U_W>2.
$$
In particular $U_W^+>2$, whereas $0\le U_R^+\le (10/21)/(20/21)^2=21/40$. Consecutive triples keep the same lead. Moving the lead from $L$ to $J$ would make the negative $L$ the spectator. Moving it to $R$ would make $L$ the positive tail. Moving it to $W$ would make the positive $W$ the negative lead.

At an adjacent pair with head hazard $a$ and tail hazard $c$, the head is negative and the tail's quote $9a>0$ grows to $10a/(1-a)$. The head's next quote remains negative. Thus successive pairs use the same directed edge, by the [adjacent lock argument](uniform-subgame-perfection-negative-pairs.md#persistence-after-an-adjacent-phase). A run of pairs cannot be infinite, since the positive tail quote grows by a factor of at least $10/9$ at each date and quotes are bounded. There are therefore infinitely many triples.

A pair run following a triple $L,J,R$ can use only $L\to J$ or $J\to R$. A pair $W\to L$ would make $L$ positive, and a pair $R\to W$ would make $R$ negative opposite $L$.

- Suppose the run uses $J\to R$. At the next triple $J$ is still negative, while $R$ is strictly positive. Among possible leads only $L,J$ remain, since lead $R$ would make $J$ the spectator and lead $W$ would make $J$ the positive tail. If the next lead were $J$, the quote of the middle $R$ would be at most $40/(3\ell)$. Indeed the lead hazard $x'$ and middle hazard $y'$ there would satisfy $y'\ge3x'$ and $\ell x'y'\le x'+y'$, so $x'\le4/(3\ell)$ and $Q_R\le10x'$. At each pair of the run the quote of $R$ grows by at least the head hazard $a$ of $J$. The sum of these hazards is therefore at most $40/(3\ell)<1/250$. During the run $W$ is inactive, with raw receipt at most $5a$ since its partner is $J$ and $Z\ge0$. At the proposed triple with lead $J$, player $W$ would have tail quote at most $10/21$. Iterating the recursion for $W$ over the intervening pairs, with survival weights at most one, bounds its quote at the start of the run by $5/250+10/21<2$. This contradicts $U_W^+>2$ at the preceding triple.
- Suppose the run uses $L\to J$. Since $L$ stays negative, the next lead is $L$ or $W$. The difference $U_W-U_R$ starts above $2-21/40>1$. At a pair the difference of their raw waiting receipts is $5(c-a)$, as the two inactive players receive the same collision receipt and have different singleton partners. If the run has only one pair, its raw difference is at most $5c\le5/31$, since the head's negative quote is $-31c\ge-1$. The quote difference stays positive. If the run has at least two pairs, write $u=1/a$, $v=1/c$ at the first pair and $u',v'$ at the second. The two active equalities with $f=0$ give
  $$
  u'=\frac9{10}(u-1),\qquad v'=\frac{31}{30}(v-1).
  $$
  At a pair $\chi=1/(u+v-1)$. Therefore $u+v\le\ell+3601\lambda/(1-\lambda)$ and $u'+v'\ge\ell$. Substitution yields
  $$
  u\le 886+\frac{31}{4}\frac{3601\lambda}{1-\lambda}<1801\le\frac{u+v}{2}.
  $$
  Thus $a>c$ at the first pair. The head hazard grows and the tail hazard cannot grow, since the latter has successor hazard $(30/31)c/(1-c)\le c$ for $c\le1/31$. As a result the raw difference $5(c-a)$ is negative throughout the run. Iterating the difference recursion keeps $U_W-U_R$ positive at the next triple. Lead $W$ would give it a negative quote and give its spectator $R$ a positive quote.

All triples thus have the same spectator. Every pair lies within the same triple and contains its middle actor $J$.

## The two active comparisons are incompatible on the fixed support

On a triple let $A=x/(1-x)$, $D=y/(1-y)$ and $E=w/(1-w)$ be the odds. Since $D\ge3A$,
$$
\frac{AE+D(A+E)}{A+D+E}\ge\frac{27}{10}\frac{AE}{A+E}.
$$
After cross multiplication this is $D(10A^2-7AE+10E^2)\ge17AE(A+E)$, which follows from $D\ge3A$ and $30A^2-38AE+13E^2>0$. The left side of the first inequality is $e_2/e_1$, the ratio of the second to the first elementary symmetric sums of the odds. The collision share bound gives $3600(e_2+e_3)\le e_1$, so $3600AE\le(10/27)(A+E)$. The middle actor's raw waiting receipt at a triple is therefore bounded by
$$
B_J=-(1-x)(1-w)(A+E-3600AE)
\le-\frac{17}{27}(x+w-2xw)
\le-\frac58(1-P_J).
$$
The last step uses $\ell xw\le x+w$ to get $xw\le(1-P_J)/3601$. At either pair, $J$'s sole rival is a nonpartner, so $B_J=-(1-P_J)$. The exact Wait recursion and the uniform bound $P_J\le1-(1-\lambda)\kappa$ now imply $U_J\le-5/8$ throughout. This excludes $L\to J$, where $J$ has positive quote.

At every triple, $Q_J\ge-31w$ gives $w\ge(5/8)/31>1/50$. The lead's raw waiting receipt $4w-y+kyw$ is positive, because $y\le1/21$ and $kw>1$. At a remaining pair $J\to R$, the tail hazard is $c=-U_J/31>1/50$. The inactive lead again has positive raw receipt $4c-a+kac$. Its own Wait recursion with uniformly bounded rival survival now implies $U_L\ge0$. This contradicts the negative active lead at a triple.

## Approximate calendars

If the finite-window assertion failed for a fixed $\alpha$, there would be periodic calendars with all-phase regret at most $1/n$ and a marked phase with third largest core hazard at least $\alpha$, followed by $n$ dates satisfying
$$
-\frac1n\le Z_s\le \lambda H_s+\frac1n.
$$
Shift to the marked phases and take a diagonal limit of the bounded products and quotes on each fixed finite interval. The [period-independent estimates](uniform-subgame-perfection-positive-reset.md) and the [fourth-hazard exclusion](uniform-subgame-perfection-triple-hazards.md#a-fourth-hazard-cannot-have-a-positive-limit) preserve the exact local hypotheses. One-stage deviation gains and the honest recursions pass to the limit. The initial triple persists and $0\le Z\le\lambda H$ holds throughout the forward limit. This is the case just excluded. The result leaves open calendars with larger positive fifth exit receipts or negative fifth exit receipts. It does not settle the unrestricted benchmark or FC #7960.
