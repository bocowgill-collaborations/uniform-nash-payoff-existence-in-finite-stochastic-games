# Opposite negative quotes and persistent adjacent actors

This is a forward exclusion for bounded exact continuation quotes in the repaired four-player quitting table with a fifth quitter. It applies to an infinite sequence of products with at most two active core players on each date. It permits arbitrary fifth hazards below one. The argument uses local incentive comparisons and does not require a periodic sequence or an identification of the quotes with actual terminal values. [Core table](../archive/four-player-test.md#the-repaired-table-is-also-positive) · [Fifth-player extension](uniform-subgame-perfection-positive-reset.md)

## Local equations

Label the four core players $A,B,C,D$ in directed cyclic order, with opposite players paired. A solo core quitter receives zero. A core waiter receives $4$ from a sole partner and $-1$ from a sole nonpartner. A core waiter with at least two core rivals quitting receives $K=3600$. A core player joining nonempty rival quits adds $10$ for its cyclic predecessor and $-30$ for each other rival to its receipt from waiting. A nonempty core quitting set has the same core prizes regardless of the fifth player's action. If only the fifth player quits, each core player receives $b\ge0$.

At each date $t$ suppose all core quit probabilities $p_i(t)$ and the fifth probability $f_t$ are strictly below one. Call a core player active at $t$ if $p_i(t)>0$. Write $U_i(t)$ for its quote, $B_i(t)$ for the expected prize from Wait on nonempty core rival exit, and $P_i(t)=\prod_{j\ne i,\,j\le4}(1-p_j(t))$ for core rival survival. The raw expected joining adjustment is
$$
S_i(t)=10p_{\operatorname{pred}(i)}(t)
       -30\!\!\sum_{j\notin\{i,\operatorname{pred}(i)\},\,j\le4}\!\!p_j(t).
$$
Immediate Quit gives $Q_i(t)=B_i(t)+S_i(t)$. Assume the quotes are bounded and $\sum_{i=1}^4 U_i(t)\ge0$ at every date. Assume also the exact one-stage conditions
$$
\begin{aligned}
U_i(t)&=B_i(t)+P_i(t)\big(f_t b+(1-f_t)U_i(t+1)\big),\\
U_i(t)&\ge Q_i(t),\\
U_i(t)&=Q_i(t) \qquad\text{if }p_i(t)>0.
\end{aligned}
\tag{1}
$$
Wait is supported since $p_i(t)<1$. Consequently an active player has
$$
f_t b+(1-f_t)U_i(t+1)=S_i(t)/P_i(t).
\tag{2}
$$
These equations are necessary for exact terminal continuation equilibrium. For honest terminal quotes with almost-sure exit, the sum condition follows because every core exit pays at least two in total to the core players and a fifth-only exit pays them $4b$.

**Forward exclusion.** Under these assumptions no opposite pair can have two strictly negative quotes at any date. Moreover no adjacent pair $A\to B$ can be active at a date when $U_B(t)>b$. If $f_s=0$ at every date $s$, no adjacent pair can be active at all.

## Opposite negative quotes

Suppose $U_A(t),U_C(t)<0$. A date without core quits gives the deviation to Quit a value of zero, contrary to (1). If one core player is active, it has value zero, so it must be $B$ or $D$. Its successor lies in $\{A,C\}$ and can quit for $9p>0$, where $p$ is the sole active hazard. This too contradicts (1).

There are thus two active core players. If they are opposite, they must be $A,C$. Indeed, two active partners both have negative immediate Quit receipts of the form $-26p$ against their partner's hazard $p$. If the other opposite pair were active, all four quotes would be negative. For active partners $A,C$, (2) gives
$$
|U_i(t+1)|\ge\frac{30}{26}|U_i(t)|,\qquad i=A,C,
$$
and both next quotes are negative. To see this, each current magnitude equals $26p$, and its next quote equals $[-30p/(1-p)-f_t b]/(1-f_t)$.

An adjacent active pair must have its predecessor in $\{A,C\}$, since its successor has a positive Quit value. After exchanging the opposite labels if needed, write it as $A\to B$ with hazards $a,c>0$. Then
$$
U_A(t)=-31c,\qquad U_A(t+1)=
\frac{-30c/(1-c)-f_t b}{1-f_t}.
$$
The next negative magnitude satisfies $|U_A(t+1)|\ge(30/31)|U_A(t)|$. Inactive $C$ receives $4$ when its partner $A$ quits alone and $-1$ when $B$ quits alone. Put $k=K-3=3597$. Its raw Wait and immediate Quit values are
$$
B_C(t)=4a-c+kac,\qquad Q_C(t)=-26a+9c+kac.
$$
Since $Q_C(t)\le U_C(t)<0$, one has $c<(26/9)a<3a$ and $|U_C(t)|\le26a$. Thus $B_C(t)>a$. Equation (1), with $P_C(t)=(1-a)(1-c)$, implies that $U_C(t+1)<0$ and
$$
|U_C(t+1)|\ge |U_C(t)|+B_C(t)>\frac{27}{26}|U_C(t)|.
$$
The product of the two negative magnitudes therefore increases by a factor at least $(30/31)(27/26)=405/403>1$. In the opposite active case it also increases by at least that factor. The pair stays negative, so the same argument applies at each later date. Exponential growth contradicts boundedness of the quotes.

## Persistence after an adjacent phase

Suppose at some date $U_A<0$ and $U_B>b$. These inequalities hold on an active edge $A\to B$ with $9p_A>b$. Consider the support at any date with these inequalities. A zero-core date violates immediate Quit optimality for $A$. An active opposite pair would have two negative quotes, already excluded. Among adjacent edges only $A\to B$ is possible. Edge $B\to C$ would give $B$ a negative quote, edge $D\to A$ would give $A$ a positive quote, and edge $C\to D$ would give $C$ a negative quote opposite to $A$.

If $A\to B$ is active with hazards $a,c$, equation (2) keeps $A$ negative and gives
$$
U_B(t+1)=\frac{10a/(1-a)-f_t b}{1-f_t}
\ge\frac{10}{9}U_B(t)>b,
$$
since $U_B(t)=9a>b$. If a singleton is active, it must be $C$. Neither $A$ nor $B$ has a zero quote and a singleton $D$ would give its successor $A$ a profitable positive immediate Quit. With $C$ the singleton, $A$ receives a positive raw waiting prize from its partner, so (1) keeps $A$ negative at the next date. Equation (2) makes $U_C(t+1)=-f_t b/(1-f_t)$. If $b>0$, the exclusion of opposite negatives forces $f_t=0$ at this singleton phase. For $b=0$, the following comparison applies for any $f_t<1$. Writing $p=p_C(t)>0$, the raw waiting payoff to $B$ is $-p$ and hence
$$
U_B(t+1)=\frac{U_B(t)+p-(1-p)f_t b}{(1-p)(1-f_t)}>U_B(t)>b.
$$
Subtracting $U_B(t)$ from the fraction leaves numerator $p(1+U_B(t))+(1-p)f_t(U_B(t)-b)$, which is positive. Both inequalities persist.

If infinitely many $A\to B$ phases follow, the repeated factor $10/9$ makes $U_B$ unbounded. Otherwise all sufficiently late dates are $C$ singleton phases. At each, (1) gives $|U_A(t)|\le26p_C(t)$ from the immediate Quit value $-26p_C(t)$. Its raw Wait value from $C$ quitting is $4p_C(t)$, so
$$
|U_A(t+1)|\ge |U_A(t)|+4p_C(t)
\ge(30/26)|U_A(t)|.
$$
This again contradicts boundedness. If $f_s=0$ throughout the sequence, all comparisons are unchanged by replacing the threshold $b$ for $U_B$ by zero, so any active adjacent pair gives the prohibited trigger. $\square$
